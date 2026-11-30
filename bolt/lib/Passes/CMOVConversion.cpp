//===- bolt/Passes/CMOVConversion.cpp ------------------------------------===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file implements the CMOV conversion pass.
//
//===----------------------------------------------------------------------===//

#include "bolt/Passes/CMOVConversion.h"
#include "bolt/Core/BinaryBasicBlock.h"
#include "bolt/Core/BinaryContext.h"
#include "bolt/Utils/CommandLineOpts.h"
#include "llvm/ADT/PostOrderIterator.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/ErrorHandling.h"

#define DEBUG_TYPE "cmov"

using namespace llvm;

namespace opts {

extern cl::OptionCategory BoltOptCategory;

static cl::opt<int> BiasThreshold(
    "cmov-conversion-bias-threshold",
    cl::desc("minimum condition bias (pct) to perform a CMOV conversion, "
             "-1 to not account bias"),
    cl::ReallyHidden, cl::init(1), cl::cat(BoltOptCategory));

static cl::opt<int> MispredictionThreshold(
    "cmov-conversion-misprediction-threshold",
    cl::desc("minimum misprediction rate (pct) to perform a CMOV conversion, "
             "-1 to not account misprediction rate"),
    cl::ReallyHidden, cl::init(5), cl::cat(BoltOptCategory));

static cl::opt<bool> ConvertDiamond(
    "cmov-conversion-diamond",
    cl::desc("extend --cmov-conversion to profiled register-only diamonds"),
    cl::Hidden, cl::cat(BoltOptCategory));

static cl::opt<unsigned> DiamondMinBranchCount(
    "cmov-conversion-diamond-min-branch-count",
    cl::desc("minimum combined edge count for diamond conversion"),
    cl::Hidden, cl::init(1000), cl::cat(BoltOptCategory));

static cl::opt<unsigned> DiamondMispredictionThreshold(
    "cmov-conversion-diamond-misprediction-threshold",
    cl::desc("minimum observed mispredictions as a percentage of diamond edge "
             "counts"),
    cl::Hidden, cl::init(15), cl::cat(BoltOptCategory));

static cl::opt<bool> ConvertStackMemOperand(
    "cmov-conversion-convert-stack-mem-operand",
    cl::desc("convert moves with stack memory operand (potentially unsafe)"),
    cl::ReallyHidden, cl::init(false), cl::cat(BoltOptCategory));

static cl::opt<bool> ConvertBasePtrStackMemOperand(
    "cmov-conversion-convert-rbp-stack-mem-operand",
    cl::desc("convert moves with rbp stack memory operand (unsafe, must be off "
             "for binaries compiled with -fomit-frame-pointer)"),
    cl::ReallyHidden, cl::init(false), cl::cat(BoltOptCategory));

} // namespace opts

namespace llvm {
namespace bolt {

// Return true if the CFG conforms to the following subgraph:
// Predecessor
//   /     \
//  |     RHS
//   \     /
//     LHS
// Caller guarantees that LHS and RHS share the same predecessor.
bool isIfThenSubgraph(const BinaryBasicBlock &LHS,
                      const BinaryBasicBlock &RHS) {
  if (LHS.pred_size() != 2 || RHS.pred_size() != 1)
    return false;

  // Sanity check
  BinaryBasicBlock *Predecessor = *RHS.pred_begin();
  assert(Predecessor && LHS.isPredecessor(Predecessor) && "invalid subgraph");
  (void)Predecessor;

  if (!LHS.isPredecessor(&RHS))
    return false;
  if (RHS.succ_size() != 1)
    return false;
  return true;
}

bool matchCFGSubgraph(BinaryBasicBlock &BB, BinaryBasicBlock *&ConditionalSucc,
                      BinaryBasicBlock *&UnconditionalSucc,
                      bool &IsConditionalTaken) {
  BinaryBasicBlock *TakenSucc = BB.getConditionalSuccessor(true);
  BinaryBasicBlock *FallthroughSucc = BB.getConditionalSuccessor(false);
  bool IsIfThenTaken = isIfThenSubgraph(*FallthroughSucc, *TakenSucc);
  bool IsIfThenFallthrough = isIfThenSubgraph(*TakenSucc, *FallthroughSucc);
  if (!IsIfThenFallthrough && !IsIfThenTaken)
    return false;
  assert((!IsIfThenFallthrough || !IsIfThenTaken) && "Invalid subgraph");

  // Output parameters
  ConditionalSucc = IsIfThenTaken ? TakenSucc : FallthroughSucc;
  UnconditionalSucc = IsIfThenTaken ? FallthroughSucc : TakenSucc;
  IsConditionalTaken = IsIfThenTaken;
  return true;
}

// Return true if basic block instructions can be converted into cmov(s).
bool canConvertInstructions(const BinaryContext &BC, const BinaryBasicBlock &BB,
                            unsigned CC) {
  if (BB.empty())
    return false;
  const MCInst *LastInst = BB.getLastNonPseudoInstr();
  // Only pseudo instructions, can't be converted into CMOV
  if (LastInst == nullptr)
    return false;
  for (const MCInst &Inst : BB) {
    if (BC.MIB->isPseudo(Inst))
      continue;
    // Unconditional branch as a last instruction is OK
    if (&Inst == LastInst && BC.MIB->isUnconditionalBranch(Inst))
      continue;
    MCInst Cmov(Inst);
    // GPR move is OK
    if (!BC.MIB->convertMoveToConditionalMove(
            Cmov, CC, opts::ConvertStackMemOperand,
            opts::ConvertBasePtrStackMemOperand)) {
      LLVM_DEBUG({
        dbgs() << BB.getName() << ": can't convert instruction ";
        BC.printInstruction(dbgs(), Cmov);
      });
      return false;
    }
  }
  return true;
}

void convertMoves(const BinaryContext &BC, BinaryBasicBlock &BB, unsigned CC) {
  for (auto II = BB.begin(), IE = BB.end(); II != IE; ++II) {
    if (BC.MIB->isPseudo(*II))
      continue;
    if (BC.MIB->isUnconditionalBranch(*II)) {
      // XXX: this invalidates II but we return immediately
      BB.eraseInstruction(II);
      return;
    }
    bool Result = BC.MIB->convertMoveToConditionalMove(
        *II, CC, opts::ConvertStackMemOperand,
        opts::ConvertBasePtrStackMemOperand);
    assert(Result && "unexpected instruction");
    (void)Result;
  }
}

// Returns misprediction rate if the profile data is available, -1 otherwise.
std::pair<int, uint64_t>
calculateMispredictionRate(const BinaryBasicBlock &BB) {
  uint64_t TotalExecCount = 0;
  uint64_t TotalMispredictionCount = 0;
  for (auto BI : BB.branch_info()) {
    TotalExecCount += BI.Count;
    if (BI.MispredictedCount != BinaryBasicBlock::COUNT_INFERRED)
      TotalMispredictionCount += BI.MispredictedCount;
  }
  if (!TotalExecCount)
    return {-1, TotalMispredictionCount};
  return {100.0f * TotalMispredictionCount / TotalExecCount,
          TotalMispredictionCount};
}

// Returns conditional succ bias if the profile is available, -1 otherwise.
int calculateConditionBias(const BinaryBasicBlock &BB,
                           const BinaryBasicBlock &ConditionalSucc) {
  if (auto BranchStats = BB.getBranchStats(&ConditionalSucc))
    return BranchStats->first;
  return -1;
}

void CMOVConversion::Stats::dumpTo(raw_ostream &OS) {
  OS << "converted static " << StaticPerformed << "/" << StaticPossible
     << formatv(" ({0:P}) ", getStaticRatio())
     << "hammock(s) into CMOV sequences, with dynamic execution count "
     << DynamicPerformed << "/" << DynamicPossible
     << formatv(" ({0:P}), ", getDynamicRatio()) << "saving " << RemovedMP
     << "/" << PossibleMP << formatv(" ({0:P}) ", getMPRatio())
     << "mispredictions\n";
}

static const MCInst *getDiamondMove(const BinaryBasicBlock &Arm) {
  const BinaryContext &BC = Arm.getFunction()->getBinaryContext();
  const MCPlusBuilder &MIB = *BC.MIB;
  if (Arm.empty() || !Arm.isValid() || Arm.isEntryPoint() ||
      Arm.isLandingPad() || !Arm.lp_empty() || Arm.pred_size() != 1 ||
      Arm.succ_size() != 1)
    return nullptr;

  const MCInst &Move = *Arm.begin();
  if (!BC.MII->get(Move.getOpcode()).isMoveReg() ||
      MCPlus::getNumPrimeOperands(Move) != 2 || !Move.getOperand(0).isReg() ||
      !Move.getOperand(1).isReg())
    return nullptr;

  const MCPhysReg Dst = Move.getOperand(0).getReg();
  const unsigned Size = MIB.getRegSize(Dst);
  if ((Size != 4 && Size != 8) || MIB.getAliases(MIB.getStackPointer())[Dst])
    return nullptr;

  auto Next = std::next(Arm.begin());
  if (Next != Arm.end() &&
      (std::next(Next) != Arm.end() || !MIB.isUnconditionalBranch(*Next) ||
       MIB.isTailCall(*Next) ||
       MIB.isDynamicBranch(*Next) ||
       MIB.getTargetSymbol(*Next) != Arm.getSuccessor()->getLabel()))
    return nullptr;

  return &Move;
}

// With two output instructions an asynchronous unwinder could observe the
// default value before CMOV selects the final value. Consider every CFI rule
// in the function so that remembered, restored and initial rules are covered.
static bool mayClobberUnwindRegister(const BinaryFunction &BF, MCPhysReg Dst) {
  const BinaryContext &BC = BF.getBinaryContext();
  if (BC.MIB->getAliases(BC.MIB->getFramePointer())[Dst])
    return true;
  if (!BF.hasCFI())
    return false;

  BitVector Preserved(BC.MRI->getNumRegs());
  BC.MIB->getCalleeSavedRegs(Preserved);
  if (Preserved[Dst])
    return true;

  // x86-64 EH registers describe the full GPR, including for a 32-bit write.
  const int Reg = BC.MRI->getDwarfRegNum(BC.MIB->getAliasSized(Dst, 8),
                                         /*isEH=*/true);
  if (Reg < 0)
    return true;
  const unsigned DwarfReg = static_cast<unsigned>(Reg);
  const auto ReadsDst = [DwarfReg](const MCCFIInstruction &CFI) {
    switch (CFI.getOperation()) {
    case MCCFIInstruction::OpDefCfa:
    case MCCFIInstruction::OpDefCfaRegister:
    case MCCFIInstruction::OpSameValue:
      return CFI.getRegister() == DwarfReg;
    case MCCFIInstruction::OpRegister:
      return CFI.getRegister2() == DwarfReg;
    case MCCFIInstruction::OpDefCfaOffset:
    case MCCFIInstruction::OpAdjustCfaOffset:
    case MCCFIInstruction::OpOffset:
    case MCCFIInstruction::OpRelOffset:
    case MCCFIInstruction::OpValOffset:
    case MCCFIInstruction::OpRestore:
    case MCCFIInstruction::OpUndefined:
    case MCCFIInstruction::OpRememberState:
    case MCCFIInstruction::OpRestoreState:
    case MCCFIInstruction::OpGnuArgsSize:
      return false;
    default:
      // Expressions and target-specific rules may read arbitrary registers.
      return true;
    }
  };
  return llvm::any_of(BF.cie(), ReadsDst) ||
         llvm::any_of(BF.getFDEProgram(), ReadsDst);
}

bool CMOVConversion::tryConvertDiamond(BinaryBasicBlock &BB, Stats &Local) {
  BinaryFunction &Function = *BB.getFunction();
  const MCPlusBuilder &MIB = *Function.getBinaryContext().MIB;
  BinaryBasicBlock *Taken = BB.getConditionalSuccessor(true);
  BinaryBasicBlock *Fallthrough = BB.getConditionalSuccessor(false);
  const FragmentNum Fragment = BB.getFragmentNum();
  if (Taken == Fallthrough || Taken == &BB || Fallthrough == &BB ||
      Taken->getFragmentNum() != Fragment ||
      Fallthrough->getFragmentNum() != Fragment)
    return false;

  const MCInst *ConditionalMove = getDiamondMove(*Taken);
  const MCInst *DefaultMove = getDiamondMove(*Fallthrough);
  if (!ConditionalMove || !DefaultMove ||
      ConditionalMove->getOpcode() != DefaultMove->getOpcode() ||
      ConditionalMove->getOperand(0).getReg() !=
          DefaultMove->getOperand(0).getReg())
    return false;

  BinaryBasicBlock *Join = Taken->getSuccessor();
  if (Join != Fallthrough->getSuccessor() || Join == &BB || Join == Taken ||
      Join == Fallthrough || !Join->isValid() || Join->isLandingPad() ||
      Join->getFragmentNum() != Fragment)
    return false;

  const MCSymbol *TrueLabel = nullptr, *FalseLabel = nullptr;
  MCInst *CondBranch = nullptr, *UncondBranch = nullptr;
  if (!BB.analyzeBranch(TrueLabel, FalseLabel, CondBranch, UncondBranch) ||
      !CondBranch || TrueLabel != Taken->getLabel() ||
      (UncondBranch && FalseLabel != Fallthrough->getLabel()) ||
      MIB.isDynamicBranch(*CondBranch) ||
      (UncondBranch && MIB.isDynamicBranch(*UncondBranch)))
    return false;

  if (Function.hasCFI()) {
    const int32_t State = BB.getCFIStateAtExit();
    if (Taken->getCFIState() != State || Fallthrough->getCFIState() != State ||
        Join->getCFIState() != State)
      return false;
  }

  uint64_t Count = 0;
  uint64_t Mispredictions = 0;
  for (const auto &Edge : BB.branch_info()) {
    if (Edge.Count == 0 ||
        Edge.Count >= BinaryBasicBlock::COUNT_NO_PROFILE - Count)
      return false;
    Count += Edge.Count;
    // A fall-through trace can contribute to the denominator even when it
    // has no observed misprediction count.
    if (Edge.MispredictedCount != BinaryBasicBlock::COUNT_INFERRED) {
      if (Edge.MispredictedCount > Edge.Count)
        return false;
      Mispredictions += Edge.MispredictedCount;
    }
  }

  // A taken self-copy needs the original destination. Keep that value and
  // predicate the other arm on the inverse condition.
  const MCPhysReg Dst = ConditionalMove->getOperand(0).getReg();
  unsigned CC = MIB.getCondCode(*CondBranch);
  if (ConditionalMove->getOperand(1).getReg() == Dst) {
    std::swap(ConditionalMove, DefaultMove);
    CC = MIB.getInvertedCondCode(CC);
  }
  // Both moves have the same opcode, so this check also validates the
  // unconditional arm, including when both arms pick the same source.
  MCInst Cmov(*ConditionalMove);
  if (!MIB.convertMoveToConditionalMove(Cmov, CC, /*AllowStackMemOp=*/false,
                                        /*AllowBasePtrStackMemOp=*/false))
    return false;

  ++Local.StaticPossible;
  Local.DynamicPossible += Count;
  Local.PossibleMP += Mispredictions;
  if (Count < opts::DiamondMinBranchCount || Mispredictions == 0 ||
      100.0 * Mispredictions / Count < opts::DiamondMispredictionThreshold)
    return false;

  const MCPhysReg DefaultSrc = DefaultMove->getOperand(1).getReg();
  const bool SameSource = DefaultSrc == ConditionalMove->getOperand(1).getReg();
  if (!SameSource && DefaultSrc != Dst &&
      mayClobberUnwindRegister(Function, Dst))
    return false;

  // Erase from the end so the pointer to the conditional branch stays valid.
  if (UncondBranch)
    BB.eraseInstruction(BB.findInstruction(UncondBranch));
  BB.eraseInstruction(BB.findInstruction(CondBranch));
  if (SameSource) {
    // A 64-bit self-copy is a no-op. Its 32-bit counterpart zero-extends.
    if (DefaultSrc != Dst || MIB.getRegSize(Dst) == 4)
      BB.addInstruction(*DefaultMove);
  } else {
    // CMOV32rr zeroes the high half even if its condition is false, matching
    // the original MOV32rr on both paths (including a 32-bit self-copy).
    if (DefaultSrc != Dst)
      BB.addInstruction(*DefaultMove);
    BB.addInstruction(Cmov);
  }
  BB.removeAllSuccessors();
  BB.addSuccessor(Join, Count, BinaryBasicBlock::COUNT_INFERRED);
  Taken->markValid(false);
  Fallthrough->markValid(false);

  ++Local.StaticPerformed;
  Local.DynamicPerformed += Count;
  Local.RemovedMP += Mispredictions;
  return true;
}

void CMOVConversion::runOnFunction(BinaryFunction &Function) {
  BinaryContext &BC = Function.getBinaryContext();
  bool Modified = false;
  // The kernel rewriter tracks instruction-level patch sites and unwind data.
  const bool TryDiamonds =
      opts::ConvertDiamond && !BC.IsLinuxKernel && BC.HasRelocations &&
      Function.hasValidProfile() &&
      (Function.getProfileFlags() & BinaryFunction::PF_BRANCH) &&
      !Function.hasInferredProfile() && !Function.hasEHRanges() &&
      Function.getInternalRefDataRelocations().empty() &&
      !Function.hasJumpTables() && !Function.hasUnknownControlFlow();
  // Function-local stats
  Stats Local;
  Stats LocalDiamond;
  // Traverse blocks in RPO, merging block with a converted cmov with its
  // successor.
  for (BinaryBasicBlock *BB : post_order(&Function)) {
    uint64_t BBExecCount = BB->getKnownExecutionCount();
    if (BB->empty() ||          // The block must have instructions
        BBExecCount == 0 ||     // must be hot
        BB->succ_size() != 2 || // with two successors
        BB->hasJumpTable())     // no jump table
      continue;

    assert(BB->isValid() && "traversal internal error");

    if (TryDiamonds && tryConvertDiamond(*BB, LocalDiamond)) {
      Modified = true;
      continue;
    }

    // Check branch instruction
    auto BranchInstrIter = BB->getLastNonPseudo();
    if (BranchInstrIter == BB->rend() ||
        !BC.MIB->isConditionalBranch(*BranchInstrIter))
      continue;

    // Check successors
    BinaryBasicBlock *ConditionalSucc, *UnconditionalSucc;
    bool IsConditionalTaken;
    if (!matchCFGSubgraph(*BB, ConditionalSucc, UnconditionalSucc,
                          IsConditionalTaken)) {
      LLVM_DEBUG(dbgs() << BB->getName() << ": couldn't match hammock\n");
      continue;
    }

    unsigned CC = BC.MIB->getCondCode(*BranchInstrIter);
    if (!IsConditionalTaken)
      CC = BC.MIB->getInvertedCondCode(CC);
    // Check contents of the conditional block
    if (!canConvertInstructions(BC, *ConditionalSucc, CC))
      continue;

    int ConditionBias = calculateConditionBias(*BB, *ConditionalSucc);
    int MispredictionRate = 0;
    uint64_t MispredictionCount = 0;
    std::tie(MispredictionRate, MispredictionCount) =
        calculateMispredictionRate(*BB);

    Local.StaticPossible++;
    Local.DynamicPossible += BBExecCount;
    Local.PossibleMP += MispredictionCount;

    // If the conditional successor is never executed, don't convert it
    if (ConditionBias < opts::BiasThreshold) {
      LLVM_DEBUG(dbgs() << BB->getName() << "->" << ConditionalSucc->getName()
                        << " bias = " << ConditionBias
                        << ", less than threshold " << opts::BiasThreshold
                        << '\n');
      continue;
    }

    // Check the misprediction rate of a branch
    if (MispredictionRate < opts::MispredictionThreshold) {
      LLVM_DEBUG(dbgs() << BB->getName() << " misprediction rate = "
                        << MispredictionRate << ", less than threshold "
                        << opts::MispredictionThreshold << '\n');
      continue;
    }

    // remove conditional branch
    BB->eraseInstruction(std::prev(BranchInstrIter.base()));
    BB->removeAllSuccessors();
    // Convert instructions from the conditional successor into cmov's in BB.
    convertMoves(BC, *ConditionalSucc, CC);
    BB->addInstructions(ConditionalSucc->begin(), ConditionalSucc->end());
    ConditionalSucc->markValid(false);

    // RPO traversal guarantees that the successor is visited and merged if
    // necessary. Merge the unconditional successor into the current block.
    BB->addInstructions(UnconditionalSucc->begin(), UnconditionalSucc->end());
    UnconditionalSucc->moveAllSuccessorsTo(BB);
    UnconditionalSucc->markValid(false);
    Local.StaticPerformed++;
    Local.DynamicPerformed += BBExecCount;
    Local.RemovedMP += MispredictionCount;
    Modified = true;
  }
  if (Modified)
    Function.eraseInvalidBBs();
  if (opts::Verbosity > 1) {
    BC.outs() << "BOLT-INFO: CMOVConversion: " << Function << ", ";
    Local.dumpTo(BC.outs());
    if (opts::ConvertDiamond && LocalDiamond.StaticPossible) {
      BC.outs() << "BOLT-INFO: CMOVDiamond: " << Function << ", ";
      LocalDiamond.dumpTo(BC.outs());
    }
  }
  Global = Global + Local;
  GlobalDiamond = GlobalDiamond + LocalDiamond;
}

Error CMOVConversion::runOnFunctions(BinaryContext &BC) {
  if (!BC.isX86()) {
    BC.errs() << "BOLT-ERROR: " << getName() << " is specific to X86\n";
    exit(1);
  }

  for (auto &It : BC.getBinaryFunctions()) {
    BinaryFunction &Function = It.second;
    if (!shouldOptimize(Function))
      continue;
    runOnFunction(Function);
  }

  BC.outs() << "BOLT-INFO: CMOVConversion total: ";
  Global.dumpTo(BC.outs());
  if (opts::ConvertDiamond) {
    BC.outs() << "BOLT-INFO: CMOVDiamond total: ";
    GlobalDiamond.dumpTo(BC.outs());
  }
  return Error::success();
}

} // end namespace bolt
} // end namespace llvm
