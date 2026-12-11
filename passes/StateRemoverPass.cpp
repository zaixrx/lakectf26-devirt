#include "StateRemoverPass.hpp"
#include "utils.hpp"

#include <llvm/IR/InstIterator.h>
#include <llvm/IR/PatternMatch.h>
#include <llvm/Transforms/Utils/Cloning.h>

#include <remill/BC/Util.h>
#include <remill/Arch/X86/Runtime/State.h>

StateRemoverPass::StateRemoverPass(StateRemoveStrategy Strategy, size_t ArgsPreserveUntil, bool Returns)
    : Strategy(Strategy), ArgsPreserveUntil(ArgsPreserveUntil), Returns(Returns)
{
}

llvm::PreservedAnalyses StateRemoverPass::run(llvm::Function& Function, llvm::FunctionAnalysisManager& AM)
{
    auto Undef = GetGlobalUndefVariable(Function.getParent());
    auto StateArgument = remill::NthArgument(&Function, remill::kStatePointerArgNum);

    if (Strategy == StateRemoveStrategy::CreateStore)
    {
        for (auto& Block : Function)
        {
            llvm::Instruction *Terminating = nullptr;
            auto Terminator = Block.getTerminator();

            if (auto Unreachable = llvm::dyn_cast<llvm::UnreachableInst>(Terminator))
            {
                auto PrevNode = Terminator->getPrevNode();
                if (!PrevNode) continue;

                if (auto Prev = llvm::dyn_cast<llvm::CallInst>(PrevNode))
                {
                    auto Called = Prev->getCalledFunction();
                    assert(Called);

                    if (Called->hasFnAttribute(llvm::Attribute::NoReturn))
                    {
                        Terminating = Unreachable;
                    }
                }
            }

            if (auto Ret = llvm::dyn_cast<llvm::ReturnInst>(Terminator); Ret)
            {
                Terminating = Ret;
            }

            if (Terminating == nullptr)
            {
                continue;
            }

            llvm::IRBuilder<> IR(Terminating);
            auto ClearRegister = [&](X86RegisterNumber Register, llvm::Type* Type)
            {
                IR.CreateStore(IR.CreateLoad(Type, Undef), IR.CreateInBoundsGEP(IR.getInt8Ty(), StateArgument, { IR.getInt64(Register) }));
            };

            ClearRegister(X86RegisterNumber::CF, IR.getInt8Ty());
            ClearRegister(X86RegisterNumber::PF, IR.getInt8Ty());
            ClearRegister(X86RegisterNumber::AF, IR.getInt8Ty());
            ClearRegister(X86RegisterNumber::ZF, IR.getInt8Ty());
            ClearRegister(X86RegisterNumber::SF, IR.getInt8Ty());
            ClearRegister(X86RegisterNumber::DF, IR.getInt8Ty());
            ClearRegister(X86RegisterNumber::OF, IR.getInt8Ty());
            ClearRegister(X86RegisterNumber::RIP, IR.getInt64Ty());
            ClearRegister(X86RegisterNumber::RFLAGS, IR.getInt64Ty());

            std::vector<X86RegisterNumber> Included = {
                X86RegisterNumber::RAX,
                X86RegisterNumber::RBX,
                X86RegisterNumber::RCX,
                X86RegisterNumber::RDX,
                X86RegisterNumber::RSI,
                X86RegisterNumber::RDI,
                X86RegisterNumber::RSP,
                X86RegisterNumber::RBP,
                X86RegisterNumber::R8 ,
                X86RegisterNumber::R9 ,
                X86RegisterNumber::R10,
                X86RegisterNumber::R11,
                X86RegisterNumber::R12,
                X86RegisterNumber::R13,
                X86RegisterNumber::R14,
                X86RegisterNumber::R15,
            };

            for (auto &Register : Included)
            {
                bool DOIT = true;

                if (Register == X86RegisterNumber::RAX && Returns)
                {
                    DOIT = false;
                }

                for (size_t i = 0; i < ArgsPreserveUntil && !DOIT; ++i)
                {
                    if (Register == SYSV_Args[i])
                    {
                        DOIT = false;
                        break;
                    }
                }

                if (DOIT)
                {
                    ClearRegister(Register, IR.getInt64Ty());
                }
            }
        }
    }
    else if (Strategy == StateRemoveStrategy::RemoveStore)
    {
        llvm::SmallVector<llvm::StoreInst*> ToRemove;

        auto IsOperandRegister = [&](llvm::Value* Operand)
        {
            auto Register = GetRegisterByGetElementPtr(Operand);

            if (Register == X86RegisterNumber::RAX && Returns)
            {
                return false;
            }

            for (size_t i = 0; i < ArgsPreserveUntil; ++i)
            {
                if (Register == SYSV_Args[i])
                {
                    return false;
                }
            }

            return Register != X86RegisterNumber::INVALID;
        };

        for (auto& Instruction : llvm::instructions(Function))
        {
            if (auto Store = llvm::dyn_cast<llvm::StoreInst>(&Instruction))
            {
                auto Where = Store->getPointerOperand();
                if (IsOperandRegister(Where))
                {
                    ToRemove.push_back(Store);
                }
                else if (auto PHI = llvm::dyn_cast<llvm::PHINode>(Where))
                {
                    bool AllOperandsAreRegisters = true;
                    // Make sure all phi operands are X86 registers.
                    //
                    for (unsigned int OpIndex = 0; OpIndex < PHI->getNumIncomingValues(); OpIndex++)
                    {
                        if (!IsOperandRegister(PHI->getOperand(OpIndex)))
                        {
                            AllOperandsAreRegisters = false;
                        }
                    }
                    if (AllOperandsAreRegisters)
                    {
                        ToRemove.push_back(Store);
                    }
                }
                else if (auto Select = llvm::dyn_cast<llvm::SelectInst>(Where))
                {
                    if (IsOperandRegister(Select->getOperand(1)) && IsOperandRegister(Select->getOperand(2)))
                    {
                        ToRemove.push_back(Store);
                    }
                }
            }
        }

        for (auto Store : ToRemove)
        {
            // logger::warn("Removing {} with argument {}", ValueToString(Store), ValueToString(Store->getPointerOperand()));
            Store->eraseFromParent();
        }
    }

    return llvm::PreservedAnalyses::none();
}
