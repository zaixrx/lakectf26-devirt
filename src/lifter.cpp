#include "utils.hpp"
#include "lifter.hpp"

#include <cstdio>
#include <llvm/IR/Instruction.h>
#include <llvm/IR/Instructions.h>
#include <llvm/Linker/Linker.h>
#include <llvm/IR/InstIterator.h>
#include <llvm/IRReader/IRReader.h>
#include <llvm/Transforms/Utils/Cloning.h>
#include <remill/BC/ABI.h>
#include <remill/BC/Util.h>

#include <llvm/ADT/Statistic.h>

#include <llvm/Support/Error.h>
#include <llvm/Support/SourceMgr.h>
#include <llvm/Support/CommandLine.h>

#include <remill/BC/Util.h>
#include <remill/BC/Optimizer.h>
#include <remill/Arch/Instruction.h>

static size_t LiftedFunctions;

LeImage::LeImage(const std::filesystem::path& Binary)
{
    auto ObjectOrError = llvm::object::ObjectFile::createObjectFile(Binary.string());
    if (!ObjectOrError)
    {
        LOG_ERROR("Failed to create object file from {}", Binary.string());
    }

    std::tie(ObjectFile, MemoryBuffer) = ObjectOrError->takeBinary();

    for (const auto& Section : ObjectFile->sections())
    {

        auto SectionName           = Section.getName();
        auto SectionVirtualAddress = Section.getAddress();
        auto SectionSize           = Section.getSize();
        auto SectionContents       = Section.getContents();

        if (!SectionContents)
        {
            LOG_ERROR("Section at 0x{:x} has no data", SectionVirtualAddress);
        }
        if (!SectionName)
        {
            LOG_ERROR("Section at 0x{:x} has no name", SectionVirtualAddress);
        }

        /*
        // Section.getSize() returns the number of valid bytes in the section.
        // Not to be confused with sections raw size which is aligned.
        // This is why we align this number by page size to get sections virtual size.
        //
        constexpr auto Alignment = 4096;
        if ((SectionSize & (Alignment - 1)) != 0)
        {
            SectionSize = (SectionSize + Alignment) & ~(Alignment - 1);
        }
        */

        assert(SectionSize == SectionContents->size());

        Sections.emplace_back(LeImage::Section{
            .Name       = SectionName.get(),
            .Contents   = SectionContents.get(),
            .Address    = SectionVirtualAddress,
            .Executable = Section.isText(),
        });

        LOG_INFO("{:<10} 0x{:08x} 0x{:06x}", SectionName->str(), SectionVirtualAddress, SectionSize);
    }
}

std::optional<uint8_t> LeImage::getByte(uint64_t Address) const
{
    auto Section = getSection(Address);
    if (!Section.has_value())
    {
        LOG_WARN("Failed to getBytes @ address {}", Address);
        return {};
    }

    return Section->Contents[Address - Section->Address];
}

std::optional<std::string> LeImage::getBytes(uint64_t Address, uint64_t Size) const
{
    auto Section = getSection(Address);
    if (!Section.has_value())
    {
        LOG_WARN("Failed to getBytes @ address {}", Address);
        return {};
    }

    auto Contents = Section->Contents;
    auto Start = Address - Section->Address;
    auto ContentsSize = Contents.size() - Start;
    auto End = std::min<size_t>(ContentsSize, Size);

    auto Result = Contents.substr(Start, End).str();
    Result.resize(Size, '\0');

    return Result;
}

std::optional<uint64_t> LeImage::getPointer(uint64_t Address) const
{
    auto Section = getSection(Address);
    if (!Section.has_value())
    {
        LOG_WARN("Failed to getPointer @ address {}", Address);
        return {};
    }

    auto Contents = Section->Contents;
    auto Start = Address - Section->Address;
    if (Contents.size() > Start + sizeof(uint64_t))
    {
        return *reinterpret_cast<const uint64_t*>(Contents.substr(Start, 8).data());
    }

    auto Data = Contents.substr(Start).str();
    for (unsigned i = Data.size(); i < sizeof(uint64_t); i++)
        Data += "\x00";
    return *reinterpret_cast<const uint64_t*>(Data.data());
}

std::optional<LeImage::Section> LeImage::getSection(uint64_t Address) const
{
    for (const auto& Section : Sections)
    {
        auto Size = Section.Contents.size();
        if (Address >= Section.Address && Address < Section.Address + Size)
        {
            return Section;
        }
    }
    LOG_WARN("Failed to getSection @ address {}", Address);
    return {};
}


bool LeImage::isExecutable(uint64_t Addr) {
    auto Section = getSection(Addr);
    return Section.has_value() && Section->Executable;
}

llvm::Triple::ArchType LeImage::getArchType() const
{
    return ObjectFile->getArch();
}

llvm::Triple::ObjectFormatType LeImage::getObjectFormatType() const
{
    return ObjectFile->getTripleObjectFormat();
}

llvm::FunctionCallee LeLifter::GetExternalFunction(const char* Name)
{
    auto Signature = CurrentIntrinsicsModule->getFunction(Name);
    if (!Signature)
    {
        LOG_ERROR("Missing external function signature for {} in intrinsics module", Name);
    }
    return CurrentModule->getOrInsertFunction(Name, Signature->getFunctionType());
}

llvm::Function* LeLifter::lift(const remill::Arch* Arch, llvm::Module* SemanticsModule, llvm::Module* IntrinsicsModule, const LeImage* Image, uint64_t Address)
{
    LiftedFunctions++;

    CurrentContext = &SemanticsModule->getContext();
    CurrentArch = Arch;
    CurrentModule = SemanticsModule;
    CurrentIntrinsicsModule = IntrinsicsModule;

    const auto FunctionName = std::format("sub_0x{:x}", Address);
    CurrentFunction = CurrentModule->getFunction(FunctionName);
    if (CurrentFunction != nullptr)
    {
        return CurrentFunction;
    }

    CurrentFunction = Arch->DefineLiftedFunction(std::format("sub_0x{:x}.{}", Address, LiftedFunctions), CurrentModule);
    CurrentFunction->addFnAttr(llvm::Attribute::AlwaysInline);
    CurrentFunction->addFnAttr(llvm::Attribute::InlineHint);
    // Clear cache from previous runs.
    //
    Edges.clear();
    Worklist.clear();
    CurrentStack.clear();
    // Branch to the first basic block.
    //
    llvm::BranchInst::Create(getOrCreateBlock(Address, 0), &CurrentFunction->getEntryBlock());

    Worklist.emplace(Address, 0);
    while (!Worklist.empty())
    {
        auto [InstructionAddress, FromAddress] = *Worklist.begin();
        Worklist.erase(Worklist.begin());

        CurrentBlock = Edges[{InstructionAddress, FromAddress}];
        if (!CurrentBlock->empty())
        {
            // LOG_ERROR("Populated by external entity");
            continue;
        }

        CurrentAddress = InstructionAddress;
        CurrentInstruction.Reset();
        if (auto Raw = Image->getBytes(InstructionAddress, 15); Raw.has_value())
        {
            /*
            auto Bytes = Raw.value();
            for (size_t i = 0; i < Bytes.size(); ++i) {
                std::print(stdout, "{:02X} ", Bytes[i]);
                if (i + 1 == Bytes.size()) {
                    std::print(stdout, "\n");
                }
            }
            */

            if (!Arch->DecodeInstruction(InstructionAddress, Raw.value(), CurrentInstruction, Arch->CreateInitialContext()))
            {
                LOG_ERROR("Failed to decode instruction at 0x{:x}", InstructionAddress);
            }
        }
        else
        {
            LOG_WARN("Failed to read 0x{:x}", InstructionAddress);
            remill::AddTerminatingTailCall(CurrentBlock, Arch->GetInstrinsicTable()->error, *Arch->GetInstrinsicTable());
            continue;
        }

        // 1. Lift current instruction
        // NOTE: We don't lift call or return, as they're just control flow primitives
        // maybe not lol
        // if (true)
        // if (!CurrentInstruction.IsFunctionCall() && !CurrentInstruction.IsFunctionReturn())
        if (!CurrentInstruction.IsFunctionReturn())
        {
            if (CurrentInstruction.GetLifter()->LiftIntoBlock(CurrentInstruction, CurrentBlock) != remill::kLiftedInstruction)
            {
                LOG_WARN("Failed to lift instruction at 0x{:x}", InstructionAddress);
                AddTerminatingTailCall(CurrentBlock, Arch->GetInstrinsicTable()->error, *Arch->GetInstrinsicTable());
                continue;
            }
        }

        // 2. Go to next instruction
        LOG_INFO("{}", CurrentInstruction.Serialize());
        std::visit(*this, CurrentInstruction.flows);
    }

    // Terminate every block.
    //
    for (auto& Block : *CurrentFunction)
    {
        if (!Block.getTerminator())
        {
            remill::AddTerminatingTailCall(&Block, Arch->GetInstrinsicTable()->missing_block, *Arch->GetInstrinsicTable());
        }
    }

    auto ProgramCounter = remill::NthArgument(CurrentFunction, remill::kPCArgNum);
    ProgramCounter->replaceAllUsesWith(llvm::ConstantInt::get(ProgramCounter->getType(), Address));
    remill::OptimizeBareModule(CurrentModule, {});
    return CurrentFunction;
}

llvm::BasicBlock* LeLifter::getOrCreateBlock(uint64_t To, uint64_t From)
{
    auto& Block = Edges[{ To, From }];
    if (Block)
    {
        // LOG_ERROR("Populated by external entity");
        return Block;
    }
    Block = llvm::BasicBlock::Create(*CurrentContext, std::format("inst_0x{:x}", To), CurrentFunction);
    Worklist.emplace(To, From);
    return Block;
}

llvm::BasicBlock* LeLifter::getOrCreateNextBlock()
{
    return getOrCreateBlock(CurrentInstruction.next_pc, CurrentInstruction.pc);
}

llvm::BasicBlock* LeLifter::getOrCreateTakenBlock()
{
    return getOrCreateBlock(CurrentInstruction.branch_taken_pc, CurrentInstruction.pc);
}

llvm::BasicBlock* LeLifter::getOrCreateNotTakenBlock()
{
    return getOrCreateBlock(CurrentInstruction.branch_not_taken_pc, CurrentInstruction.pc);
}

void LeLifter::operator()(const remill::Instruction::NormalInsn&)
{
    llvm::BranchInst::Create(getOrCreateNextBlock(), CurrentBlock);
}

void LeLifter::operator()(const remill::Instruction::NoOp&)
{
    llvm::BranchInst::Create(getOrCreateNextBlock(), CurrentBlock);
}

void LeLifter::operator()(const remill::Instruction::InvalidInsn&)
{
    remill::AddTerminatingTailCall(CurrentBlock, CurrentArch->GetInstrinsicTable()->error, *CurrentArch->GetInstrinsicTable());
}

void LeLifter::operator()(const remill::Instruction::ErrorInsn&)
{
    remill::AddTerminatingTailCall(CurrentBlock, CurrentArch->GetInstrinsicTable()->error, *CurrentArch->GetInstrinsicTable());
}

void LeLifter::operator()(const remill::Instruction::DirectJump&)
{
    llvm::BranchInst::Create(getOrCreateTakenBlock(), CurrentBlock);
}

void LeLifter::operator()(const remill::Instruction::IndirectJump &)
{
    if (CurrentAddress == 0x1060) // putc@plt
    {
        llvm::IRBuilder<> IR(CurrentBlock);
        auto Character = IR.CreateTrunc(LoadRegister(X86RegisterNumber::RDI, CurrentBlock), IR.getInt32Ty());
        auto File = IR.CreateIntToPtr(LoadRegister(X86RegisterNumber::RSI, CurrentBlock), IR.getPtrTy());
        auto Result = IR.CreateCall(GetExternalFunction("putc"), { Character, File });
        StoreRegister(X86RegisterNumber::RAX, IR.CreateZExt(Result, IR.getInt64Ty()), CurrentBlock);
        remill::AddTerminatingTailCall(CurrentBlock, CurrentArch->GetInstrinsicTable()->function_return, *CurrentArch->GetInstrinsicTable());
        return;
    }

    if (CurrentAddress == 0x1040) // fclose@plt tail calls
    {
        llvm::IRBuilder<> IR(CurrentBlock);
        auto File = IR.CreateIntToPtr(LoadRegister(X86RegisterNumber::RDI, CurrentBlock), IR.getPtrTy());
        auto Result = IR.CreateCall(GetExternalFunction("fclose"), { File });
        StoreRegister(X86RegisterNumber::RAX, IR.CreateZExt(Result, IR.getInt64Ty()), CurrentBlock);
        remill::AddTerminatingTailCall(CurrentBlock, CurrentArch->GetInstrinsicTable()->function_return, *CurrentArch->GetInstrinsicTable());
        return;
    }

    auto Call = remill::AddCall(CurrentBlock, CurrentArch->GetInstrinsicTable()->function_call, *CurrentArch->GetInstrinsicTable());
    llvm::ReturnInst::Create(*CurrentContext, Call, CurrentBlock);
}

void LeLifter::operator()(const remill::Instruction::IndirectFunctionCall&)
{
    const auto FallThroughBlock = llvm::BasicBlock::Create(*CurrentContext, "", CurrentFunction);
    const auto RetPCRef = remill::LoadReturnProgramCounterRef(FallThroughBlock);
    const auto NextPCRef = remill::LoadNextProgramCounterRef(FallThroughBlock);
    llvm::IRBuilder<> ir(FallThroughBlock);
    ir.CreateStore(ir.CreateLoad(ir.getInt64Ty(), RetPCRef), NextPCRef);
    ir.CreateBr(getOrCreateNotTakenBlock());
    remill::AddCall(CurrentBlock, CurrentArch->GetInstrinsicTable()->function_call, *CurrentArch->GetInstrinsicTable());
    llvm::BranchInst::Create(FallThroughBlock, CurrentBlock);
    CurrentBlock = FallThroughBlock;
}

void LeLifter::operator()(const remill::Instruction::DirectFunctionCall&)
{
    auto TargetAddress = CurrentInstruction.branch_taken_pc;
    llvm::IRBuilder<> IR(CurrentBlock);

    auto CallExternal = [&](const char *Name, std::vector<llvm::Value *> Arguments)
    {
        return IR.CreateCall(GetExternalFunction(Name), Arguments);
    };
    auto PointerArgument = [&](X86RegisterNumber Register) -> llvm::Value *
    {
        return IR.CreateIntToPtr(LoadRegister(Register, CurrentBlock), IR.getPtrTy());
    };
    auto ReturnAndContinue = [&](llvm::Value *Result)
    {
        if (Result->getType()->isIntegerTy(32))
        {
            Result = IR.CreateZExt(Result, IR.getInt64Ty());
        }
        else if (Result->getType()->isPointerTy())
        {
            Result = IR.CreatePtrToInt(Result, IR.getInt64Ty());
        }
        StoreRegister(X86RegisterNumber::RAX, Result, CurrentBlock);
        llvm::BranchInst::Create(getOrCreateNotTakenBlock(), CurrentBlock);
    };

    if (TargetAddress == 0x1C00) // local exit(1) helper
    {
        CallExternal("exit", { IR.getInt32(1) });
        IR.CreateRetVoid();
        return;
    }

    if (TargetAddress == 0x1090) // exit@plt
    {
        auto Status = IR.CreateTrunc(LoadRegister(X86RegisterNumber::RDI, CurrentBlock), IR.getInt32Ty());
        CallExternal("exit", { Status });
        IR.CreateRetVoid();
        return;
    }

    if (TargetAddress == 0x1070) // fflush
    {
        auto Result = CallExternal("fflush", { PointerArgument(X86RegisterNumber::RDI) });
        ReturnAndContinue(Result);
        return;
    }

    if (TargetAddress == 0x10b0) // getc
    {
        auto Result = CallExternal("getc", { PointerArgument(X86RegisterNumber::RDI) });
        ReturnAndContinue(Result);
        return;
    }

    if (TargetAddress == 0x1050) // memchr
    {
        auto Result = CallExternal("memchr", {
            PointerArgument(X86RegisterNumber::RDI),
            IR.CreateTrunc(LoadRegister(X86RegisterNumber::RSI, CurrentBlock), IR.getInt32Ty()),
            LoadRegister(X86RegisterNumber::RDX, CurrentBlock)
        });
        ReturnAndContinue(Result);
        return;
    }

    if (TargetAddress == 0x1080) // fopen
    {
        auto Result = CallExternal("fopen", {
            PointerArgument(X86RegisterNumber::RDI),
            PointerArgument(X86RegisterNumber::RSI)
        });
        ReturnAndContinue(Result);
        return;
    }

    if (TargetAddress == 0x1030) // fread
    {
        auto Result = CallExternal("fread", {
            PointerArgument(X86RegisterNumber::RDI),
            LoadRegister(X86RegisterNumber::RSI, CurrentBlock),
            LoadRegister(X86RegisterNumber::RDX, CurrentBlock),
            PointerArgument(X86RegisterNumber::RCX) 
        });
        ReturnAndContinue(Result);
        return;
    }

    if (TargetAddress == 0x10a0) // fwrite
    {
        auto Result = CallExternal("fwrite", { 
            PointerArgument(X86RegisterNumber::RDI),
            LoadRegister(X86RegisterNumber::RSI, CurrentBlock),
            LoadRegister(X86RegisterNumber::RDX, CurrentBlock),
            PointerArgument(X86RegisterNumber::RCX) 
        });
        ReturnAndContinue(Result);
        return;
    }

    LOG_ERROR("Unsupported Function @ {:X}", TargetAddress);

    CurrentStack.push_back(TargetAddress);
    llvm::BranchInst::Create(getOrCreateTakenBlock(), CurrentBlock);
}

void LeLifter::operator()(const remill::Instruction::FunctionReturn&)
{
    if (CurrentStack.empty())
    {
        remill::AddTerminatingTailCall(CurrentBlock, CurrentArch->GetInstrinsicTable()->function_return, *CurrentArch->GetInstrinsicTable());
    }
    else
    {
        auto ReturnAddress = CurrentStack.back(); CurrentStack.pop_back();
        llvm::BranchInst::Create(getOrCreateBlock(ReturnAddress, CurrentInstruction.pc), CurrentBlock);
    }
}

void LeLifter::operator()(const remill::Instruction::AsyncHyperCall&)
{
    LOG_ERROR("AsyncHyperCall");
}

void LeLifter::operator()(const remill::Instruction::ConditionalInstruction&)
{
    auto Taken    = getOrCreateTakenBlock();
    auto NotTaken = getOrCreateNotTakenBlock();
    llvm::BranchInst::Create(Taken, NotTaken, remill::LoadBranchTaken(CurrentBlock), CurrentBlock);
}
