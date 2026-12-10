#include "passes/ArgumentRecovery.hpp"
#include <print>
#include <memory>
#include <unordered_map>

#include <llvm/IR/IRBuilder.h>
#include <llvm/ADT/Statistic.h>
#include <llvm/Linker/Linker.h>
#include <llvm/IR/InstIterator.h>
#include <llvm/IR/PatternMatch.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Support/raw_ostream.h>
#include <llvm/Support/CommandLine.h>
#include <llvm/Transforms/Utils/Cloning.h>
#include <llvm/Transforms/Utils/ValueMapper.h>
#include <llvm/Transforms/IPO/AlwaysInliner.h>
#include <llvm/Transforms/Utils/BasicBlockUtils.h>

#include <nlohmann/json.hpp>
using nlohmann::json;

#include <remill/BC/Util.h>
#include <remill/BC/Optimizer.h>
#include <remill/Arch/X86/Runtime/State.h>

#include "utils.hpp"
#include "lifter.hpp"
#include "optimizer.hpp"

typedef uint64_t pip_t;
typedef uint32_t vip_t;

llvm::cl::opt<std::string> Binary(llvm::cl::Positional,
    llvm::cl::desc("<binary>"),
    llvm::cl::value_desc("Binary to lift"),
    llvm::cl::Required);

llvm::cl::opt<vip_t> VEntry("ventry",
    llvm::cl::desc("Virtual entry point to start devirt"),
    llvm::cl::value_desc("Virtual entry point"),
    llvm::cl::Required);

llvm::cl::opt<std::string> Intrinsics("intrinsics",
    llvm::cl::desc("Path to the intrinsics.ll file"),
    llvm::cl::value_desc("Intrinsics filepath"),
    llvm::cl::Required);

class BlockTrace
{
public:
    vip_t VIP;

    struct State
    {
        std::optional<uint16_t> r1, r2, r3, r4, r5;
    } State;

    struct Instruction
    {
        pip_t PIP;
        uint8_t byte_0, byte_1, byte_2, byte_3;
        uint16_t word_4;
    };

    std::vector<vip_t> Successors;
    std::vector<Instruction> Instructions;
};

typedef std::unordered_map<vip_t, BlockTrace> LeMetaCFG;

struct Handler
{
    llvm::Function *Function;
    std::vector<vip_t> Successors;
};

class LeDevirt
{
public:
    LeDevirt(std::filesystem::path &Binary, LeMetaCFG MetaCFG) : MetaCFG(MetaCFG) 
    {
        Image  = std::make_unique<LeImage>(Binary);
        assert(Image->getArchType() == llvm::Triple::ArchType::x86_64);
        assert(Image->getObjectFormatType() == llvm::Triple::ObjectFormatType::ELF);
        Arch   = remill::Arch::Get(Context, remill::OSName::kOSLinux, remill::ArchName::kArchAMD64);
        Lifter = std::make_unique<LeLifter>();

        OutputModule    = std::make_unique<llvm::Module>("OutputModule", Context);
        HandlersModule  = std::make_unique<llvm::Module>("HandlersModule", Context);
        HelperModule    = std::make_unique<llvm::Module>("HelperModule", Context);
        SemanticsModule = remill::LoadArchSemantics(Arch.get());

        llvm::SMDiagnostic Error;
        if (auto IntrinsicsModule = llvm::parseIRFile(Intrinsics, Error, Context))
        {
            llvm::Linker::linkModules(*HandlersModule, std::move(IntrinsicsModule));
        }
        else
        {
            Error.print("ERROR", llvm::errs());
            LOG_ERROR("Failed to parse intrinsics file");
        }

        HelperVirtualStub     = HandlersModule->getFunction("__handler_stub");
        HelperVirtualBlock_0  = HandlersModule->getFunction("__block_stub_0");
        HelperVirtualBlock_1  = HandlersModule->getFunction("__block_stub_1");
        HelperVirtualFunction = HandlersModule->getFunction("__vm_stub");
        if (HelperVirtualFunction == nullptr)
        {
            LOG_ERROR("No __handler_stub function found");
        }
        if (HelperVirtualBlock_0 == nullptr || HelperVirtualBlock_1 == nullptr)
        {
            LOG_ERROR("No __block_stub_0 and __block_stub_1 functions found");
        }
        if (HelperVirtualStub == nullptr)
        {
            LOG_ERROR("No __vm_stub function found");
        }
    }

    std::shared_ptr<Handler> BuildVirtualBlock(const BlockTrace &Trace)
    {
        auto Name     = std::format("VirtualBlock_{:x}", Trace.VIP);
        auto Function = CreateFunctionFromSig(Name, HelperVirtualStub);
        auto Entry    = llvm::BasicBlock::Create(Context, "entry", Function);

        std::unordered_map<vip_t, llvm::BasicBlock*> Blocks;
        for (vip_t i = 0; i < Trace.Instructions.size(); ++i)
        {
            auto Instruction = Trace.Instructions[i];

            Blocks.emplace(i, llvm::BasicBlock::Create(
                Context,
                std::format("VirtualInstruction_{:x}_{:x}", Instruction.PIP, i),
                Function
            ));
        }

        for (vip_t i = 0; i < Trace.Instructions.size(); ++i)
        {
            auto Instruction = Trace.Instructions[i];

            auto PIP   = Instruction.PIP;
            auto Block = Blocks.at(i);

            if (!LiftedVInstruction.count(PIP))
            {
                LiftedVInstruction[PIP] = LiftVirtualInstruction(PIP);
            }
            const auto& Function = LiftedVInstruction.at(PIP);

            llvm::IRBuilder<> IR(Context);
            IR.SetInsertPoint(Block);
            IR.CreateCall(Function, { 
                IR.getInt8(Instruction.byte_1),
                IR.getInt8(Instruction.byte_2),
                IR.getInt8(Instruction.byte_3),
                IR.getInt8(Instruction.word_4),
                GetFunctionArgument(Function, HandlerFunctionArgument::Memory),
            });

            if (i + 1 == Blocks.size()) 
            {
                IR.CreateRetVoid();
            } 
            else 
            {
                IR.CreateBr(Blocks[i + 1]);
            }
        }

        llvm::BranchInst::Create(Blocks.at(0), Entry);

        llvm::ValueToValueMapTy Vm;
        auto VirtualFunction = llvm::CloneFunction(HelperVirtualBlock_0, Vm);
        for (auto& Instruction : llvm::instructions(VirtualFunction))
        {
            if (auto Call = llvm::dyn_cast<llvm::CallInst>(&Instruction))
            {
                if (Call->getCalledFunction() == HelperVirtualStub)
                {
                    Call->setCalledFunction(Function);
                }
            }
        }

        Optimizer(VirtualFunction)
            .stripSymbolNames(true)
            .inlineFunctionCalls(true).inlineMemoryIntrinsics(true)
            .exhaustOptimizations(true)
            .run();

        // VirtualFunction->print(llvm::outs());

        return std::make_shared<struct Handler>((struct Handler) {
            .Function = VirtualFunction,
            .Successors = Trace.Successors,
        });
    }

    llvm::Function *BuildVirtualFunction(vip_t VEntry)
    {
        auto Function = CreateFunctionFromSig("VM", HelperVirtualBlock_1);
        auto Entry    = llvm::BasicBlock::Create(Context, "entry", Function);

        llvm::IRBuilder<> IR(Context);
        std::unordered_map<vip_t, llvm::BasicBlock*> Blocks;
        for (const auto& [VIP, VBlockTrace] : MetaCFG)
        {
            LiftedVBlocks[VIP] = BuildVirtualBlock(VBlockTrace);
            auto Block = llvm::BasicBlock::Create(Context, std::format("block_0x{:x}", VIP), Function);
            IR.SetInsertPoint(Block);

            if (VBlockTrace.State.r1.has_value())
            {
                auto GEP = IR.CreateGEP(IR.getInt16Ty(), Function->getArg(0), { IR.getInt64(0xC2A0) });
                IR.CreateStore(IR.getInt16(VBlockTrace.State.r1.value()), GEP);
            }

            if (VBlockTrace.State.r2.has_value())
            {
                auto GEP = IR.CreateGEP(IR.getInt16Ty(), Function->getArg(0), { IR.getInt64(0xC2A2) });
                IR.CreateStore(IR.getInt16(VBlockTrace.State.r2.value()), GEP);
            }

            if (VBlockTrace.State.r3.has_value())
            {
                auto GEP = IR.CreateGEP(IR.getInt16Ty(), Function->getArg(0), { IR.getInt64(0xC2A4) });
                IR.CreateStore(IR.getInt16(VBlockTrace.State.r3.value()), GEP);
            }

            if (VBlockTrace.State.r4.has_value())
            {
                auto GEP = IR.CreateGEP(IR.getInt16Ty(), Function->getArg(0), { IR.getInt64(0xC2A6) });
                IR.CreateStore(IR.getInt16(VBlockTrace.State.r4.value()), GEP);
            }

            if (VBlockTrace.State.r5.has_value())
            {
                auto GEP = IR.CreateGEP(IR.getInt16Ty(), Function->getArg(0), { IR.getInt64(0xC2A8) });
                IR.CreateStore(IR.getInt16(VBlockTrace.State.r5.value()), GEP);
            }

            Blocks.emplace(VIP, Block);
        }

        for (auto& [VIP, Block] : Blocks)
        {
            IR.SetInsertPoint(Block);
            const auto& Handler = LiftedVBlocks.at(VIP);
            auto Call = IR.CreateCall(Handler->Function, { Function->getArg(0) });
            const auto& Successors = Handler->Successors;
            switch (Successors.size())
            {
            case 0:
            {
                IR.CreateRet(Call);
                break;
            }
            case 1:
            {
                IR.CreateBr(Blocks.at(Successors[0]));
                break;
            }
            case 2:
            {
                LOG_ERROR("TODO: Prolly constrain VIP, I'm too lazy to do it now");
                break;
            }
            default:
                LOG_ERROR("Unhandled number of successors: {} for handler 0x{}", Successors.size(), Handler->Function->getName());
                break;
            }
        }

        llvm::BranchInst::Create(Blocks.at(VEntry), Entry);

        llvm::ValueToValueMapTy Vm;
        auto VirtualFunction = llvm::CloneFunction(HelperVirtualFunction, Vm);
        for (auto& Instruction : llvm::instructions(VirtualFunction))
        {
            if (auto Call = llvm::dyn_cast<llvm::CallInst>(&Instruction))
            {
                if (Call->getCalledFunction() == HelperVirtualBlock_1)
                {
                    Call->setCalledFunction(Function);
                }
            }
        }

        // TODO: redudent?
        Optimizer(VirtualFunction)
            .stripSymbolNames(true)
            .inlineFunctionCalls(true).inlineMemoryIntrinsics(true)
            .exhaustOptimizations(true)
            .run();

        // VirtualFunction->print(llvm::outs());

        return VirtualFunction;
    }

    llvm::Function *Devirt(vip_t VEntry)
    {
        auto VirtualFunction = BuildVirtualFunction(VEntry);

        SaveIR(VirtualFunction, "pre-result.ll");

        LOG_INFO("Optimizing end result...");

        // TODO: add appropriate memory recovery pass
        Optimizer(VirtualFunction)
            .enableMemoryRemoverPass(true)
            .run();

        LOG_INFO("End Result Optimized!");

        remill::MoveFunctionIntoModule(VirtualFunction, OutputModule.get());

        return VirtualFunction;
    }

private:
    llvm::LLVMContext Context;

    std::unique_ptr<LeLifter> Lifter;
    std::unique_ptr<LeImage> Image;
    remill::Arch::ArchPtr Arch;

    std::unique_ptr<llvm::Module> OutputModule;
    std::unique_ptr<llvm::Module> HandlersModule;
    std::unique_ptr<llvm::Module> HelperModule;
    std::unique_ptr<llvm::Module> SemanticsModule;

    llvm::Function *HelperVirtualStub;
    llvm::Function *HelperVirtualBlock_0;
    llvm::Function *HelperVirtualBlock_1;
    llvm::Function *HelperVirtualFunction;

    std::unordered_map<vip_t, std::shared_ptr<Handler>> LiftedVBlocks;
    std::unordered_map<pip_t, llvm::Function*> LiftedVInstruction;
    std::unordered_map<pip_t, llvm::Function*> LiftedGenericFunctions;
    LeMetaCFG MetaCFG;

    llvm::Function* CreateFunctionFromSig(const std::string& Name, llvm::Function *Sig)
    {
        auto function = llvm::Function::Create(Sig->getFunctionType(), llvm::GlobalValue::LinkageTypes::ExternalLinkage, Name, HandlersModule.get());
        function->setAttributes(llvm::AttributeList());
        function->addFnAttr(llvm::Attribute::AlwaysInline);
        function->addParamAttr(0, llvm::Attribute::NoAlias);
        function->addParamAttr(1, llvm::Attribute::NoAlias);
        return function;
    }

    llvm::Function *LiftGenericFunction(pip_t PIP, bool Returns = true)
    {
        LOG_INFO("Lifting @ 0x{:x}", PIP);

        llvm::Function *LiftedFunction = Lifter->lift(Arch.get(), SemanticsModule.get(), Image.get(), PIP);
        remill::OptimizeModule(Arch.get(), SemanticsModule.get(), { LiftedFunction });
        remill::MoveFunctionIntoModule(LiftedFunction, HandlersModule.get());
        LiftedFunction->addFnAttr(llvm::Attribute::AttrKind::AlwaysInline);

        Optimizer(LiftedFunction)
            .run();

        Optimizer(LiftedFunction)
            .enableStackLifterPass(true)
            .run();

        auto GetArgumentCount = [&](llvm::Function &Function) -> size_t // TODO: move to utils.hpp
        {
            llvm::FunctionAnalysisManager FAM;
            llvm::PassBuilder PB;
            PB.registerFunctionAnalyses(FAM);
            FAM.registerPass([] { return ArgumentRecoveryAnalysis(); });
            return FAM.getResult<ArgumentRecoveryAnalysis>(Function).RecoveredArgCount;
        };

        auto Build_JT_0x7D20_LiftedFunctionWrapper = [&](llvm::Function *LiftedFunction, pip_t PIP) -> llvm::Function*
        {
            auto Org_State = remill::NthArgument(LiftedFunction, remill::kStatePointerArgNum);
            auto Org_Memory = remill::NthArgument(LiftedFunction, remill::kMemoryPointerArgNum);

            auto Signature = llvm::FunctionType::get(llvm::IntegerType::getInt64Ty(Context), { Org_Memory->getType() }, false);
            auto NewFunction = llvm::Function::Create(Signature, llvm::Function::LinkageTypes::InternalLinkage, std::format("JT_0x7D20_0x{:x}", PIP), HandlersModule.get());
            NewFunction->addFnAttr(llvm::Attribute::AttrKind::AlwaysInline);

            llvm::ValueToValueMapTy VMap;
            llvm::Value *RetVal = nullptr;
            VMap[Org_Memory] = NewFunction->getArg(0);
            for (auto &Block : *LiftedFunction)
            {
                auto NewBlock = llvm::BasicBlock::Create(LiftedFunction->getContext(), Block.getName(), NewFunction);
                for (auto &Instruction : Block)
                {
                    auto GEP   = llvm::dyn_cast<llvm::GetElementPtrInst>(&Instruction);
                    auto Store = llvm::dyn_cast<llvm::StoreInst>(&Instruction);

                    if (GEP && GEP->getPointerOperand() == Org_State)
                    {
                        continue;
                    }

                    // this function doesn't return, so retvoid
                    if (llvm::isa<llvm::ReturnInst>(&Instruction))
                    {
                        if (RetVal == nullptr)
                        {
                            LiftedFunction->print(llvm::errs());
                            LOG_ERROR("Jump table entry 0x7D20_0x{:x} must have return value", PIP);
                        }

                        VMap[&Instruction] = llvm::ReturnInst::Create(Context, RetVal, NewBlock);
                        continue;
                    }

                    if (Store && GetRegisterByGetElementPtr(Store->getPointerOperand()) == X86RegisterNumber::RAX)
                    {
                        RetVal = Store->getOperand(0);
                        continue;
                    }

                    auto Copy = Instruction.clone();
                    Copy->insertInto(NewBlock, NewBlock->end());
                    VMap[&Instruction] = Copy;
                }
                VMap[&Block] = NewBlock;
            }

            for (auto& Instruction : llvm::instructions(*LiftedFunction))
            {
                if (!VMap.count(&Instruction))
                    continue;

                auto NewInstruction = llvm::dyn_cast<llvm::Instruction>(VMap[&Instruction]);

                for (auto& Operand : NewInstruction->operands())
                {
                    if (VMap.count(Operand.get()))
                    {
                        Operand.set(VMap[Operand.get()]);
                    }
                }

                if (auto PHI = llvm::dyn_cast<llvm::PHINode>(NewInstruction))
                {
                    for (unsigned i = 0; i < PHI->getNumIncomingValues(); i++)
                    {
                        PHI->setIncomingBlock(i, llvm::dyn_cast<llvm::BasicBlock>(VMap[PHI->getIncomingBlock(i)]));
                    }
                }
            }

            Optimizer(NewFunction).run();

            return NewFunction;
        };

        auto Build_JT_0x7D60_LiftedFunctionWrapper = [&](llvm::Function *LiftedFunction, pip_t PIP) -> llvm::Function*
        {
            auto Org_State = remill::NthArgument(LiftedFunction, remill::kStatePointerArgNum);
            auto Org_Memory = remill::NthArgument(LiftedFunction, remill::kMemoryPointerArgNum);

            auto Signature = llvm::FunctionType::get(
                llvm::IntegerType::getInt64Ty(Context),
                { llvm::IntegerType::getInt32Ty(Context), llvm::IntegerType::getInt32Ty(Context), Org_Memory->getType() }, false
            );
            auto NewFunction = llvm::Function::Create(Signature, llvm::Function::LinkageTypes::InternalLinkage, std::format("JT_0x7D60_0x{:x}", PIP), HandlersModule.get());
            NewFunction->addFnAttr(llvm::Attribute::AttrKind::AlwaysInline);

            llvm::ValueToValueMapTy VMap;
            llvm::Value *RetVal = nullptr;
            VMap[Org_Memory] = NewFunction->getArg(2);
            for (auto &Block : *LiftedFunction)
            {
                auto NewBlock = llvm::BasicBlock::Create(LiftedFunction->getContext(), Block.getName(), NewFunction);
                for (auto &Instruction : Block)
                {
                    auto GEP   = llvm::dyn_cast<llvm::GetElementPtrInst>(&Instruction);
                    auto Load  = llvm::dyn_cast<llvm::LoadInst>(&Instruction);
                    auto Store = llvm::dyn_cast<llvm::StoreInst>(&Instruction);

                    if (GEP && GEP->getPointerOperand() == Org_State)
                    {
                        continue;
                    }

                    // this function doesn't return, so retvoid
                    if (llvm::isa<llvm::ReturnInst>(&Instruction))
                    {
                        if (RetVal == nullptr)
                        {
                            LiftedFunction->print(llvm::errs());
                            LOG_ERROR("Jump table entry 0x7D60_0x{:x} must have return value", PIP);
                        }

                        VMap[&Instruction] = llvm::ReturnInst::Create(Context, RetVal, NewBlock);
                        continue;
                    }

                    // replace all uses of rdi or rsi with %0 and %1 (fn params)
                    if (Load)
                    {
                        const auto Register = GetRegisterByGetElementPtr(Load->getPointerOperand());

                        if (Register == X86RegisterNumber::RDI)
                        {
                            Load->replaceAllUsesWith(NewFunction->getArg(0));
                        }

                        if (Register == X86RegisterNumber::RSI)
                        {
                            Load->replaceAllUsesWith(NewFunction->getArg(1));
                        }
                        continue;
                    }

                    if (Store && GetRegisterByGetElementPtr(Store->getPointerOperand()) == X86RegisterNumber::RAX)
                    {
                        RetVal = Store->getOperand(0);
                        continue;
                    }

                    auto Copy = Instruction.clone();
                    Copy->insertInto(NewBlock, NewBlock->end());
                    VMap[&Instruction] = Copy;
                }
                VMap[&Block] = NewBlock;
            }

            for (auto& Instruction : llvm::instructions(*LiftedFunction))
            {
                if (!VMap.count(&Instruction))
                    continue;

                auto NewInstruction = llvm::dyn_cast<llvm::Instruction>(VMap[&Instruction]);

                for (auto& Operand : NewInstruction->operands())
                {
                    if (VMap.count(Operand.get()))
                    {
                        Operand.set(VMap[Operand.get()]);
                    }
                }

                if (auto PHI = llvm::dyn_cast<llvm::PHINode>(NewInstruction))
                {
                    for (unsigned i = 0; i < PHI->getNumIncomingValues(); i++)
                    {
                        PHI->setIncomingBlock(i, llvm::dyn_cast<llvm::BasicBlock>(VMap[PHI->getIncomingBlock(i)]));
                    }
                }
            }

            Optimizer(NewFunction).run();

            return NewFunction;
        };

        llvm::StoreInst *LastStore = nullptr;
        llvm::SmallVector<llvm::CallInst*> FunctionCalls;
        do
        {
            FunctionCalls.clear();

            for (auto &Instruction : llvm::instructions(LiftedFunction))
            {
                if (auto Call = dyn_cast<llvm::CallInst>(&Instruction))
                {
                    if (Call->getCalledFunction()->getName() == "__remill_function_call")
                    {
                        FunctionCalls.push_back(Call);
                    }
                }
            }

            LOG_INFO("Found {} Indirect Function Calls", FunctionCalls.size());

            for (auto &Call : FunctionCalls)
            {
                assert(Call);

                for (auto &Instruction : llvm::instructions(LiftedFunction))
                {
                    if (auto Store = dyn_cast<llvm::StoreInst>(&Instruction))
                    {
                        LastStore = Store;
                        continue;
                    }

                    if (&Instruction == Call) break;
                }

                assert(LastStore->getPointerOperand()->getName() == "PC");

                auto Memory = llvm::dyn_cast<llvm::CallInst>(LastStore->getOperand(0));
                if (!Memory || !Memory->getCalledFunction()->getName().starts_with("__remill_read"))
                {
                    LOG_ERROR("Failed to find jump table memory read");
                }

                auto Target = Memory->getOperand(1);
                llvm::ConstantInt *TableAddr = nullptr;
                llvm::Value *Index = nullptr;
                auto Pattern = llvm::PatternMatch::m_c_Add(
                    llvm::PatternMatch::m_ConstantInt(TableAddr),
                    llvm::PatternMatch::m_Value(Index)
                );
                if (!llvm::PatternMatch::match(Target, Pattern))
                {
                    Target->print(llvm::errs());
                    LOG_ERROR("\nFailed to pattern match jump table base");
                }

                auto Addr = TableAddr->getZExtValue();
                std::vector<pip_t> Casses{};
                for (;;)
                {
                    auto Ptr = Image->getPointer(Addr);
                    if (!Ptr.has_value() || !Image->isExecutable(Ptr.value())) break;
                    Casses.push_back(Ptr.value());
                    LOG_INFO("To Merge: {:x}", Ptr.value());
                    Addr += 8;
                }

                auto CallGenericFunction = [&](llvm::IRBuilder<> &IR, llvm::BasicBlock *BB, pip_t Addr) -> llvm::CallInst*
                {
                    if (!LiftedGenericFunctions.count(Addr))
                    {
                        LiftedGenericFunctions[Addr] = LiftGenericFunction(Addr);
                    }
                    auto RDI = LoadRegister(X86RegisterNumber::RDI, BB);
                    auto RSI = LoadRegister(X86RegisterNumber::RSI, BB);
                    auto Memory = remill::NthArgument(LiftedFunction, remill::kMemoryPointerArgNum);
                    return IR.CreateCall(LiftedGenericFunctions[Addr], { RDI, RSI, Memory }); // TODO: make this handler neutral
                };

                llvm::IRBuilder<> IR(Context);

                auto UpperHalf = Call->getParent();
                auto LowerHalf = llvm::BasicBlock::Create(Context, "", LiftedFunction, UpperHalf->getNextNode());
                LowerHalf->splice(LowerHalf->begin(), UpperHalf, std::next(Call->getIterator()), UpperHalf->end());
                for (auto *Succ : successors(LowerHalf)) {
                    Succ->replacePhiUsesWith(UpperHalf, LowerHalf);
                }

                // generate unreacheable @ SwitchDefault
                auto SwitchDefault = llvm::BasicBlock::Create(Context, "", LiftedFunction, LowerHalf);
                IR.SetInsertPoint(SwitchDefault);
                IR.CreateUnreachable();
                auto SwitchMerge = llvm::BasicBlock::Create(Context, "", LiftedFunction, SwitchDefault->getNextNode());

                // replace call to `__remill_function_call` with a swtich statement
                IR.SetInsertPoint(Call);
                auto Switch = IR.CreateSwitch(Memory, SwitchDefault, Casses.size());

                // generate switch merge point
                IR.SetInsertPoint(SwitchMerge);
                auto PHI = IR.CreatePHI(IR.getInt64Ty(), Casses.size() + 1);
                PHI->addIncoming(llvm::PoisonValue::get(IR.getInt64Ty()), SwitchDefault);
                // TODO:
                // For some odd reason remill when lifting indirect calls it's not using the returned value
                // from the function, idk if it's my responsibility or remill's to store retval in rax.
                // I'll do it here for now
                StoreRegister(X86RegisterNumber::RAX, PHI, SwitchMerge);
                IR.CreateBr(LowerHalf);
                Call->replaceAllUsesWith(PHI);
                Call->eraseFromParent();

                for (auto Case : Casses)
                {
                    LOG_INFO("Merging: {:x}", Case);
                    auto CaseBB = llvm::BasicBlock::Create(Context, "", LiftedFunction, SwitchDefault);

                    IR.SetInsertPoint(CaseBB);
                    auto Call = CallGenericFunction(IR, CaseBB, Case);
                    IR.CreateBr(SwitchMerge);

                    Switch->addCase(IR.getInt64(Case), CaseBB);
                    PHI->addIncoming(Call, CaseBB);
                }

                Optimizer(LiftedFunction)
                    .inlineFunctionCalls(true)
                    .run();
            }
        } while (!FunctionCalls.empty());

        auto Args = GetArgumentCount(*LiftedFunction);

        Optimizer(LiftedFunction)
            .exhaustOptimizations(true)
            .enableStateRemoverPass(true, StateRemoveStrategy::CreateStore, Args, Returns)
            .run();

        Optimizer(LiftedFunction)
            .exhaustOptimizations(true)
            .enableUndefRemoverPass(true)
            .run();

        Optimizer(LiftedFunction)
            .exhaustOptimizations(true)
            .enableStateRemoverPass(true, StateRemoveStrategy::RemoveStore, Args, Returns)
            .run();

        if (0x18E0 <= PIP && PIP < 0x1960)
        {
            LiftedFunction = Build_JT_0x7D60_LiftedFunctionWrapper(LiftedFunction, PIP);
        }

        if (0x1960 <= PIP && PIP < 0x19C8)
        {
            LiftedFunction = Build_JT_0x7D20_LiftedFunctionWrapper(LiftedFunction, PIP);
        }

        return LiftedFunction;
    }

    llvm::Function *LiftVirtualInstruction(pip_t PIP)
    {
        // 1. Lift handler to LLVM function
        //
        auto LiftedFunction = LiftGenericFunction(PIP, false);

        auto Org_State = remill::NthArgument(LiftedFunction, remill::kStatePointerArgNum);
        auto Org_Memory = remill::NthArgument(LiftedFunction, remill::kMemoryPointerArgNum);

        // 2. Rebuild function
        // We are rebuilding to comply to a more optimized signature
        //
        auto HandlerFunction = CreateFunctionFromSig(std::format("Handler_0x{:x}", PIP), HelperVirtualStub);
        
        llvm::ConstantInt* Constant = nullptr;
        auto Pattern = llvm::PatternMatch::m_c_Add(
            llvm::PatternMatch::m_ConstantInt(Constant),
            llvm::PatternMatch::m_Load(
                llvm::PatternMatch::m_GEP(
                    llvm::PatternMatch::m_Specific(Org_State),
                    llvm::PatternMatch::m_SpecificInt(X86RegisterNumber::RDI)
                )
            )
        );

        llvm::ValueToValueMapTy VMap;
        VMap[Org_Memory] = GetFunctionArgument(HandlerFunction, HandlerFunctionArgument::Memory);
        for (auto &Block : *LiftedFunction)
        {
            auto NewBlock = llvm::BasicBlock::Create(LiftedFunction->getContext(), Block.getName(), HandlerFunction);
            for (auto &Instruction : Block)
            {
                auto GEP  = llvm::dyn_cast<llvm::GetElementPtrInst>(&Instruction);
                auto Call = llvm::dyn_cast<llvm::CallInst>(&Instruction);

                if (GEP && GEP->getPointerOperand() == Org_State)
                {
                    continue;
                }

                // this function doesn't return, so retvoid
                if (llvm::isa<llvm::ReturnInst>(&Instruction) && HandlerFunction->getReturnType()->isVoidTy())
                {
                    auto Copy = llvm::ReturnInst::Create(Context);
                    Copy->insertInto(NewBlock, NewBlock->end());
                    VMap[&Instruction] = Copy;
                    continue;
                }

                // replace instructions like movzx   eax, byte ptr [rdi+3] by %a2 directly (from the function's signature)
                if (Call)
                {
                    auto Called = Call->getCalledFunction();
                    if (Called->getName().starts_with("__remill_read") || Called->getName().starts_with("__remill_write"))
                    {
                        auto Target = Call->getOperand(1);
                        Constant = nullptr;
                        if (llvm::PatternMatch::match(Target, Pattern))
                        {
                            auto index = Constant->getZExtValue();
                            switch (index)
                            {
                            case 1: {
                                Call->replaceAllUsesWith(GetFunctionArgument(HandlerFunction, HandlerFunctionArgument::Arg1));
                            } break;

                            case 2: {
                                Call->replaceAllUsesWith(GetFunctionArgument(HandlerFunction, HandlerFunctionArgument::Arg2));
                            } break;

                            case 3: {
                                Call->replaceAllUsesWith(GetFunctionArgument(HandlerFunction, HandlerFunctionArgument::Arg3));
                            } break;

                            case 4: {
                                Call->replaceAllUsesWith(GetFunctionArgument(HandlerFunction, HandlerFunctionArgument::Arg4));
                            } break;

                            default: {
                                LOG_ERROR("rigl rigl a za3im (we are evidently out of indices), {}", index);
                            } break;
                            }

                            continue;
                        }
                    }
                }

                auto Copy = Instruction.clone();
                Copy->insertInto(NewBlock, NewBlock->end());
                VMap[&Instruction] = Copy;
            }
            VMap[&Block] = NewBlock;
        }

        for (auto& Instruction : llvm::instructions(*LiftedFunction))
        {
            if (!VMap.count(&Instruction))
                continue;

            auto NewInstruction = llvm::dyn_cast<llvm::Instruction>(VMap[&Instruction]);

            for (auto& Operand : NewInstruction->operands())
            {
                if (VMap.count(Operand.get()))
                {
                    Operand.set(VMap[Operand.get()]);
                }
            }

            if (auto PHI = llvm::dyn_cast<llvm::PHINode>(NewInstruction))
            {
                for (unsigned i = 0; i < PHI->getNumIncomingValues(); i++)
                {
                    PHI->setIncomingBlock(i, llvm::dyn_cast<llvm::BasicBlock>(VMap[PHI->getIncomingBlock(i)]));
                }
            }
        }

        Optimizer(HandlerFunction).run();

        return HandlerFunction;
    }
};

void from_json(const json& j, struct BlockTrace::Instruction& I)
{
    j.at("byte_0").get_to(I.byte_0);
    j.at("byte_1").get_to(I.byte_1);
    j.at("byte_2").get_to(I.byte_2);
    j.at("byte_3").get_to(I.byte_3);
    j.at("word_4").get_to(I.word_4);
    j.at("PIP").get_to(I.PIP);
}

void from_json(const json& j, struct BlockTrace::State& S)
{
    j.at("r1").get_to(S.r1);
    j.at("r2").get_to(S.r2);
    j.at("r3").get_to(S.r3);
    j.at("r4").get_to(S.r4);
    j.at("r5").get_to(S.r5);
}

LeMetaCFG ParseMetaCFG(std::string& Path)
{
    std::ifstream File(Path);
    if (!File.is_open()) {
        LOG_ERROR("Failed to open CFG File");
    }

    auto Root = json::parse(File, nullptr, false);
    if (Root.is_discarded()) {
        LOG_ERROR("Failed to parse CFG File");
    }

    LeMetaCFG CFG{};
    CFG.reserve(Root.size());

    for (auto& [Key, Value] : Root.items())
    {
        auto VIP = static_cast<vip_t>(std::stoul(Key));

        BlockTrace Trace{};
        Value.at("VIP").get_to(Trace.VIP);
        Value.at("State").get_to(Trace.State);
        Value.at("Instructions").get_to(Trace.Instructions);
        Value.at("Successors").get_to(Trace.Successors);

        CFG.emplace(VIP, std::move(Trace));
    }

    return CFG;
}

int main(int argc, char **argv) 
{
    std::setvbuf(stdout, nullptr, _IONBF, 0);
    std::setvbuf(stderr, nullptr, _IONBF, 0);

    if (!llvm::cl::ParseCommandLineOptions(argc, argv)) return 1;

    std::println("Soyez les Bienvenus");

    auto CFG = std::string("trace.json");
    auto BinaryPath = std::filesystem::path(Binary.getValue());
    auto Devirt = LeDevirt(BinaryPath, ParseMetaCFG(CFG));
    auto Function = Devirt.Devirt(VEntry.getValue());
    SaveIR(Function->getParent(), "result.ll");
    // Function->viewCFG("result.cfg");

    return 0;
}
