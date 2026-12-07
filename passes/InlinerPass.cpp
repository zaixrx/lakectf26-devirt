#include "InlinerPass.hpp"

#include <llvm/ADT/SmallVector.h>
#include <llvm/IR/InstIterator.h>
#include <llvm/Transforms/Utils/Cloning.h>

InlinerPass::InlinerPass(bool InlineIntrinsicFunctions)
    : InlineIntrinsicFunctions(InlineIntrinsicFunctions)
{
}

llvm::PreservedAnalyses InlinerPass::run(llvm::Function& Function, llvm::FunctionAnalysisManager&)
{
    bool Modified{};
    llvm::SmallVector<llvm::CallInst*, 32> Calls;

    for (auto &Instruction : llvm::instructions(Function))
    {
        auto *Call = llvm::dyn_cast<llvm::CallInst>(&Instruction);
        if (!Call) continue;

        auto *Called = Call->getCalledFunction();
        if (!Called) continue;

        auto FunctionName = Called->getName();
        auto IsMemoryIntrinsic = FunctionName.starts_with("__remill_read") || FunctionName.starts_with("__remill_write");
        if (!  ((IsMemoryIntrinsic && InlineIntrinsicFunctions) || Called->hasFnAttribute(llvm::Attribute::AlwaysInline))   ) continue;

        Calls.push_back(Call);
    }

    for (auto *Call : Calls)
    {
        // A previous inline may have removed or replaced this call.
        if (!Call->getParent()) continue;

        auto *Called = Call->getCalledFunction();
        if (!Called) continue;

        LOG_INFO("[{}] Inlining {}", Function.getName().str(), Called->getName().str());
        llvm::InlineFunctionInfo IFI;
        auto InlineResult = llvm::InlineFunction(*Call, IFI);
        if (!InlineResult.isSuccess())
        {
            LOG_ERROR("[{}] Failed to inline {}: {}", Function.getName().str(), Called->getName().str(), InlineResult.getFailureReason());
            continue;
        }

        Modified = true;
    }

    LOG_INFO("Finished inlining, Performing Fix ups...");

    // TODO : really hacky
    for (auto& Instruction : llvm::instructions(Function))
    {
        for (auto& Operand : Instruction.operands())
        {
            auto Argument = llvm::dyn_cast<llvm::Argument>(Operand.get());
            if (!Argument || Argument->getParent() == &Function)
                continue;

            llvm::Argument* Replacement{};
            for (auto& Candidate : Function.args())
            {
                if (Candidate.getType() != Argument->getType())
                    continue;
                if (Replacement)
                {
                    Replacement = nullptr;
                    break;
                }
                Replacement = &Candidate;
            }
            if (Replacement)
            {
                Operand.set(Replacement);
                Modified = true;
            }
        }
    }

    return Modified ? llvm::PreservedAnalyses::none() : llvm::PreservedAnalyses::all();
}
