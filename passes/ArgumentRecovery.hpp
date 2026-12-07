#pragma once

#include <cstddef>
#include <llvm/IR/PassManager.h>

struct ArgumentRecoveryResult {
    size_t RecoveredArgCount = 0;
};

class ArgumentRecoveryAnalysis : public llvm::AnalysisInfoMixin<ArgumentRecoveryAnalysis> {
    friend llvm::AnalysisInfoMixin<ArgumentRecoveryAnalysis>;
    static llvm::AnalysisKey Key;

public:
    using Result = ArgumentRecoveryResult;
    Result run(llvm::Function &F, llvm::FunctionAnalysisManager &AM);
};
