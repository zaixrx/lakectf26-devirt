#include <llvm/IR/Dominators.h>
#include <llvm/IR/InstIterator.h>
#include <llvm/IR/Instructions.h>
#include <llvm/ADT/SmallPtrSet.h>
#include <llvm/Support/raw_ostream.h>

#include <deque>
#include <ranges>

#include "utils.hpp"
#include "ArgumentRecovery.hpp"

using namespace llvm;

llvm::AnalysisKey ArgumentRecoveryAnalysis::Key;

std::vector<GetElementPtrInst *> FindSlotGEPs(Function &Function, X86RegisterNumber TargetRegister, const DataLayout &DL)
{
    std::vector<GetElementPtrInst *> Result;
    for (auto &I : instructions(Function))
    {
        if (auto GEP = dyn_cast<GetElementPtrInst>(&I))
        {
            if (GetRegisterByGetElementPtr(GEP) == TargetRegister)
            {
                Result.push_back(GEP);
            }
        }
    }
    return Result;
}

GetElementPtrInst *FindDominatingGEP(std::vector<GetElementPtrInst *> &Candidates, DominatorTree &DT)
{
    for (auto *Cand : Candidates) {
        bool DominatesAll = true;
        for (auto *Other : Candidates)
        {
            if (Other != Cand && !DT.dominates(Cand, Other)) {
                DominatesAll = false;
                break;
            }
        }
        if (DominatesAll)
            return Cand;
    }
    return nullptr;
}

std::vector<Instruction *> ForwardSlice(GetElementPtrInst *Root)
{
    std::vector<Instruction *> Slice;
    std::deque<Instruction *> Worklist{Root};
    SmallPtrSet<Instruction *, 16> Seen{Root};

    while (!Worklist.empty()) {
        Instruction *Cur = Worklist.front();
        Worklist.pop_front();
        Slice.push_back(Cur);
        for (User *U : Cur->users()) {
            auto *UI = dyn_cast<Instruction>(U);
            if (!UI || Seen.count(UI))
                continue;
            Slice.push_back(UI);
            if (isa<GetElementPtrInst>(UI) || isa<BitCastInst>(UI) || isa<PHINode>(UI)) {
                Seen.insert(UI);
                Worklist.push_back(UI);
            }
        }
    }

    return Slice;
}

void SortByDomTreeOrder(std::vector<Instruction *> &Slice, DominatorTree &DT)
{
    llvm::sort(Slice, [&](Instruction *A, Instruction *B) -> bool {
        if (A->getParent() == B->getParent())
        {
            return A->comesBefore(B);
        }

        return DT.getNode(A->getParent())->getDFSNumIn() < DT.getNode(B->getParent())->getDFSNumIn();
    });
}

enum class SlotLiveness { Unused, LiveIn, DeadOnEntry };

SlotLiveness ClassifyFirstMemOp(std::vector<Instruction *> &Slice)
{
    for (auto *I : Slice)
    {
        if (isa<LoadInst>(I))  return SlotLiveness::LiveIn;
        if (isa<StoreInst>(I)) return SlotLiveness::DeadOnEntry;
    }
    return SlotLiveness::Unused;
}

ArgumentRecoveryAnalysis::Result ArgumentRecoveryAnalysis::run(Function &Function, FunctionAnalysisManager &AM)
{
    auto &DT = AM.getResult<DominatorTreeAnalysis>(Function);
    auto DL = Function.getParent()->getDataLayout();

    auto RecoveredArgCount = SYSV_Args.size();
    for (auto &Register: SYSV_Args | std::views::reverse)
    {
        RecoveredArgCount -= 1;

        auto Candidates = FindSlotGEPs(Function, Register, DL);
        if (Candidates.empty()) continue;

        auto DomGEP = FindDominatingGEP(Candidates, DT);
        if (!DomGEP) continue;

        auto Slice = ForwardSlice(DomGEP);
        SortByDomTreeOrder(Slice, DT);

        if (ClassifyFirstMemOp(Slice) == SlotLiveness::LiveIn) break;
    }

    return ArgumentRecoveryAnalysis::Result  { RecoveredArgCount + 1 };
}
