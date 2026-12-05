#include <print>
#include <memory>
#include <remill/Arch/X86/Runtime/State.h>
#include <unordered_map>

#include <llvm/Linker/Linker.h>
#include <llvm/ADT/Statistic.h>
#include <llvm/IR/IRBuilder.h>
#include <llvm/IR/InstIterator.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Support/raw_ostream.h>
#include <llvm/Support/CommandLine.h>
#include <llvm/Transforms/Utils/Cloning.h>
#include <llvm/Transforms/Utils/ValueMapper.h>
#include <llvm/Transforms/IPO/AlwaysInliner.h>

#include <nlohmann/json.hpp>
using nlohmann::json;

#include <remill/BC/Util.h>
#include <remill/BC/Optimizer.h>

#include "utils.hpp"
#include "lifter.hpp"
#include "optimizer.hpp"

typedef uint64_t pip_t;
typedef uint32_t vip_t;

llvm::cl::opt<std::string> Binary(llvm::cl::Positional,
    llvm::cl::desc("<binary>"),
    llvm::cl::value_desc("Binary to lift"),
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
        uint8_t doword_0[0x20];
        uint8_t r1, r2, r3, r4, r5;
        uint8_t memory[0x400];
        uint8_t f1, f2, f3, f4, f5, f6, f7;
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
    LeDevirt(std::filesystem::path &Binary) {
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
            LOG_ERROR("Failed to parse intrinsics file");
        }

        HelperVirtualStub     = HandlersModule->getFunction("__handler_stub");
        HelperVirtualFunction = HandlersModule->getFunction("__vm_stub");
        if (HelperVirtualFunction == nullptr)
        {
            LOG_ERROR("No __handler_stub function found");
        }
        if (HelperVirtualStub == nullptr)
        {
            LOG_ERROR("No __vm_stub function found");
        }
    }

    std::shared_ptr<Handler> BuildVirtualBlock(BlockTrace &Trace) {
        auto Name     = std::format("VirtualBlock_{:x}", Trace.VIP);
        auto Function = CreateStubFunction(Name);
        auto Entry    = llvm::BasicBlock::Create(Context, "entry", Function);

        llvm::IRBuilder<> IR(Context);

        std::unordered_map<vip_t, llvm::BasicBlock*> Blocks;
        for (vip_t i = 0; i < Trace.Instructions.size(); ++i)
        {
            auto Instruction = Trace.Instructions[i];

            auto ContextPtr = GetFunctionArgument(Function, HandlerFunctionArgument::Context);
            IR.CreateStore(IR.getInt8 (Instruction.byte_0), IR.CreateGEP(IR.getPtrTy(), ContextPtr, { 0, 0 }));
            IR.CreateStore(IR.getInt8 (Instruction.byte_1), IR.CreateGEP(IR.getPtrTy(), ContextPtr, { 0, 1 }));
            IR.CreateStore(IR.getInt8 (Instruction.byte_2), IR.CreateGEP(IR.getPtrTy(), ContextPtr, { 0, 2 }));
            IR.CreateStore(IR.getInt8 (Instruction.byte_3), IR.CreateGEP(IR.getPtrTy(), ContextPtr, { 0, 3 }));
            IR.CreateStore(IR.getInt16(Instruction.word_4), IR.CreateGEP(IR.getPtrTy(), ContextPtr, { 0, 4 }));

            Blocks.emplace(i, llvm::BasicBlock::Create(
                Context,
                std::format("VirtualInstruction_{:x}_{:x}", Instruction.PIP, i),
                Function
            ));
        }

        for (vip_t i = 0; i < Trace.Instructions.size(); ++i)
        {
            auto PIP   = Trace.Instructions[i].PIP;
            auto Block = Blocks.at(i);
            
            if (!LiftedVInstruction.count(PIP))
            {
                LiftedVInstruction[PIP] = LiftVirtualInstruction(PIP);
            }
            const auto& Handler = LiftedVInstruction.at(PIP);
            IR.SetInsertPoint(Block);
            auto Call = IR.CreateCall(Handler, { Function->getArg(0), Function->getArg(1) });

            if (i + 1 == Blocks.size()) 
            {
                IR.CreateRet(Call);
            } 
            else 
            {
                IR.CreateBr(Blocks[i + 1]);
            }
        }

        llvm::BranchInst::Create(Blocks.at(0), Entry);

        llvm::ValueToValueMapTy Vm;
        auto VirtualFunction = llvm::CloneFunction(HelperVirtualFunction, Vm);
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
            .run();

        LiftedVBlocks[Trace.VIP] = VirtualFunction;

        Optimizer(VirtualFunction)
            .stripSymbolNames(true)
            .inlineFunctionCalls(true).inlineMemoryIntrinsics(true)
            // .enableInstCombineSpecificPass(true)
            // .enableMemoryConcretizationPass(true, Image.get()) TODO ELF Support
            .exhaustOptimizations(true)
            .run();

        /*
        Optimizer(VirtualFunction)
            .enableVirtualStackLifterPass(true)
            // .enableMemoryConcretizationPass(true, Image.get()) TODO ELF Support
            .exhaustOptimizations(true)
            .run();
        */

        Optimizer(VirtualFunction)
            .enableMemoryRemoverPass(true)
            .run();

        return std::make_shared<struct Handler>((struct Handler) {
            .Function = VirtualFunction,
            .Successors = Trace.Successors,
        });
    }

    llvm::Function *BuildVirtualFunction(std::unique_ptr<LeMetaCFG> MetaCFG) {
    {
        auto Function = createStubFunction("VM");
        auto Entry    = llvm::BasicBlock::Create(Context, "entry", Function);

        std::unordered_map<vip_t, llvm::BasicBlock*> Blocks;
        for (const auto& [VIP, VBlockTrace] : MetaCFG)
        {
            LiftedVBlocks[VIP] = BuildVirtualBlock(VBlockTrace);
            Blocks.emplace(VIP, llvm::BasicBlock::Create(Context, std::format("block_0x{:x}", VIP), Function));
        }

        llvm::IRBuilder<> IR(Context);
        for (auto& [VIP, VBlockBlock] : Blocks)
        {
            IR.SetInsertPoint(Block);
            // TODO: add state store
            const auto& Handler = LiftedVBlocks.at(VIP);
            auto Call = IR.CreateCall(Handler->Function, { Function->getArg(0), Function->getArg(1) });
            const auto& Successors = Handler->GetSuccessors();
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

                llvm::BasicBlock* Block0 = nullptr;
                llvm::BasicBlock* Block1 = nullptr;

                auto key0 = Successors[0];
                auto key1 = Successors[1];
                if (Blocks.contains(key0))
                {
                    Block0 = Blocks.at(key0);
                }
                if (Blocks.contains(key1))
                {
                    Block1 = Blocks.at(key1);
                }
                if (Block0 != nullptr && Block1 != nullptr)
                {
                    IR.CreateCondBr(IR.CreateICmpEQ(Call, IR.getInt64(key0)), Block0, Block1);
                }
                else
                {
                    fassert(Target != 0);
                    IR.CreateBr(Block0 != nullptr ? Block0 : Block1);
                }
                break;
            }
            default:
                logger::error("Invalid number of successors: {} for handler 0x{:x}", Successors.size(), Handler->Function->getName());
                break;
            }
        }

        llvm::BranchInst::Create(Blocks.at(EntryKey), Entry);

        llvm::ValueToValueMapTy Vm;
        auto VirtualFunction = llvm::CloneFunction(HelperVirtualFunction, Vm);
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
            .run();

        return VirtualFunction;
    }

    llvm::Function *Devirt(std::unique_ptr<LeMetaCFG> MetaCFG) {
        auto VirtualFunction = BuildVirtualFunction(MetaCFG);

        SaveIR(VirtualFunction->getParent(), "pre-result.ll");

        LOG_INFO("Optimizing end result...");

        Optimizer(VirtualFunction)
            .stripSymbolNames(true)
            .inlineFunctionCalls(true).inlineMemoryIntrinsics(true)
            .exhaustOptimizations(true)
            // .enableInstCombineSpecificPass(true)
            .enableMemoryConcretizationPass(true, Image.get())
            .run();

        Optimizer(VirtualFunction)
            .exhaustOptimizations(true)
            .enableVirtualStackLifterPass(true)
            .enableMemoryConcretizationPass(true, Image.get())
            .run();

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
    llvm::Function *HelperVirtualFunction;

    std::unordered_map<vip_t, std::shared_ptr<Handler>> LiftedVBlocks;
    std::unordered_map<pip_t, llvm::Function*> LiftedVInstruction;

    llvm::Function* CreateStubFunction(const std::string& Name)
    {
        auto function = llvm::Function::Create(HelperVirtualStub->getFunctionType(), llvm::GlobalValue::LinkageTypes::ExternalLinkage, Name, HandlersModule.get());
        function->setAttributes(llvm::AttributeList());
        function->addFnAttr(llvm::Attribute::AlwaysInline);
        function->addParamAttr(0, llvm::Attribute::NoAlias);
        function->addParamAttr(1, llvm::Attribute::NoAlias);
        return function;
    }

    llvm::Function *LiftVirtualInstruction(pip_t PIP) {
        // 1. Lift handler to LLVM function
        llvm::Function *LiftedFunction = Lifter->lift(Arch.get(), SemanticsModule.get(), Image.get(), PIP);
        remill::OptimizeModule(Arch.get(), SemanticsModule.get(), { LiftedFunction });
        remill::MoveFunctionIntoModule(LiftedFunction, HandlersModule.get());

        Optimizer(LiftedFunction)
            .run();

        Optimizer(LiftedFunction)
            .inlineFunctionCalls(true)
            .exhaustOptimizations(true)
            .enableStackLifterPass(true)
            .enableStateRemoverPass(true, StateRemoveStrategy::CreateStore)
            .run();

        Optimizer(LiftedFunction)
            .exhaustOptimizations(true)
            .enableUndefRemoverPass(true)
            .run();

        Optimizer(LiftedFunction)
            .exhaustOptimizations(true)
            .enableStateRemoverPass(true, StateRemoveStrategy::RemoveStore)
            .run();

        auto Org_State = remill::NthArgument(LiftedFunction, remill::kStatePointerArgNum);
        auto Org_Memory = remill::NthArgument(LiftedFunction, remill::kMemoryPointerArgNum);

        // 2. Rebuild function
        auto HandlerFunction = CreateStubFunction(std::format("Handler_0x{:x}", PIP));

        llvm::ValueToValueMapTy VMap;

        VMap[Org_Memory] = GetFunctionArgument(HandlerFunction, HandlerFunctionArgument::Memory);
        // We are rebuilding to omit bullshit
        for (auto &Block : *LiftedFunction)
        {
            auto NewBlock = llvm::BasicBlock::Create(LiftedFunction->getContext(), Block.getName(), HandlerFunction);
            for (auto &Instruction : Block)
            {
                auto GEP  = llvm::dyn_cast<llvm::GetElementPtrInst>(&Instruction);
                auto Load = llvm::dyn_cast<llvm::LoadInst>(&Instruction);

                if (GEP && GEP->getPointerOperand() == Org_State)
                {
                    continue;
                }

                if (Load && GetRegisterByGetElementPtr(Load->getPointerOperand()) == X86RegisterNumber::RDI)
                {
                    Load->replaceAllUsesWith(GetFunctionArgument(HandlerFunction, HandlerFunctionArgument::Context));
                    continue;
                }

                auto Copy = Instruction.clone();
                Copy->insertInto(NewBlock, NewBlock->end());
                VMap[&Instruction] = Copy;
            }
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
        }

        HandlerFunction->print(llvm::outs()); 

        return HandlerFunction;
    }
};

template <size_t N>
void HexStringToBytes(const std::string& Hex, uint8_t (&Out)[N])
{
    std::memset(Out, 0, N);
    assert(Hex.size() % 2 == 0);
    size_t ByteCount = std::min(Hex.size() / 2, N);
    for (size_t i = 0; i < ByteCount; ++i)
    {
        Out[i] = static_cast<uint8_t>(std::stoul(Hex.substr(i * 2, 2), nullptr, 16));
    }
}

inline void from_json(const json& j, struct BlockTrace::Instruction& I)
{
    j.at("byte_0").get_to(I.byte_0);
    j.at("byte_1").get_to(I.byte_1);
    j.at("byte_2").get_to(I.byte_2);
    j.at("byte_3").get_to(I.byte_3);
    j.at("word_4").get_to(I.word_4);
}

inline void from_json(const json& j, struct BlockTrace::State& S)
{
    HexStringToBytes(j.at("doword_0").get<std::string>(), S.doword_0);
    j.at("r1").get_to(S.r1);
    j.at("r2").get_to(S.r2);
    j.at("r3").get_to(S.r3);
    j.at("r4").get_to(S.r4);
    j.at("r5").get_to(S.r5);
    HexStringToBytes(j.at("memory").get<std::string>(), S.memory);
    j.at("f1").get_to(S.f1);
    j.at("f2").get_to(S.f2);
    j.at("f3").get_to(S.f3);
    j.at("f4").get_to(S.f4);
    j.at("f5").get_to(S.f5);
    j.at("f6").get_to(S.f6);
    j.at("f7").get_to(S.f7);
}

std::unique_ptr<LeMetaCFG> ParseMetaCFG(std::string& Path)
{
    std::ifstream File(Path);
    if (!File.is_open()) {
        LOG_ERROR("Failed to open CFG File");
    }

    auto Root = json::parse(File, nullptr, false);
    if (Root.is_discarded()) {
        LOG_ERROR("Failed to parse CFG File");
    }

    auto CFG = std::make_unique<LeMetaCFG>();
    CFG->reserve(Root.size());

    for (auto& [Key, Value] : Root.items())
    {
        auto VIP = static_cast<vip_t>(std::stoul(Key));

        BlockTrace Trace{};
        Value.at("VIP").get_to(Trace.VIP);
        Value.at("PIP").get_to(Trace.PIP);
        Value.at("State").get_to(Trace.State);
        Value.at("Instructions").get_to(Trace.Instructions);
        Value.at("Successors").get_to(Trace.Successors);

        CFG->emplace(VIP, std::move(Trace));
    }

    return CFG;
}

int main(int argc, char **argv) 
{
    if (!llvm::cl::ParseCommandLineOptions(argc, argv)) return 1;

    std::println("Soyez les Bienvenus");

    auto CFGPath = std::string("trace.json");
    auto CFG = ParseMetaCFG(CFGPath);

    auto BinaryPath = std::filesystem::path(Binary.getValue());
    auto Devirt = LeDevirt(BinaryPath, CFG);
    auto Function = Devirt.Devirt(CFG);
    Function->print(llvm::outs());

    return 0;
}
