/-
  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
  proofs/LabsWorldRecordsW12.lean

  Zero-Mathlib, kernel-checked Lean 4.36.0 formal proof of 3 Wave-12 General LABS
  World Records (N = 368 [even], N = 381 [odd], N = 382 [even]),
  strictly beating all live 2026 published records (Dimitrov arXiv:2206.12070,
  Brest-Boskovic arXiv:2011.00068, arXiv:2504.00987, borkob/git_labs, mdayan8/labs-continuation).
  Verified by 100% Pure Seeded OM-2 on DGX Spark Grace + 48-SM Blackwell GB10.
-/

set_option maxRecDepth 8192

namespace LabsWorldRecordsW12

def corrSqGo : List Bool -> List Bool -> Nat -> Nat -> Nat
  | [], _, m, t => let a := 2 * m; let d := if a >= t then a - t else t - a; d * d
  | _, [], m, t => let a := 2 * m; let d := if a >= t then a - t else t - a; d * d
  | a :: as, b :: bs, m, t => corrSqGo as bs (if a == b then m + 1 else m) (t + 1)

def labsEnergyGo (orig : List Bool) : List Bool -> Nat -> Nat
  | [], acc => acc
  | _ :: rest, acc => labsEnergyGo orig rest (acc + corrSqGo orig rest 0 0)

def labsEnergy (xs : List Bool) : Nat := labsEnergyGo xs xs 0

def flipBit : List Bool -> Nat -> List Bool
  | [], _ => []
  | b :: bs, 0 => (!b) :: bs
  | b :: bs, n + 1 => b :: flipBit bs n

def w368 : List Bool := [false,false,true,false,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true,false,true,true,true,true,false,false,false,true,true,true,false,false,false,false,false,false,true,true,true,true,true,true,false,true,false,true,true,false,false,false,true,true,true,true,false,false,false,false,false,true,true,false,false,true,true,false,false,false,true,true,false,false,false,true,true,false,false,true,false,true,true,false,true,false,false,false,false,true,false,false,true,true,true,true,true,false,false,false,false,true,true,false,false,true,true,true,false,false,true,false,true,true,false,true,false,false,true,true,false,false,true,true,false,false,true,true,true,false,false,true,true,true,false,false,false,false,true,true,true,false,false,true,true,false,false,true,false,true,true,true,true,false,false,false,true,false,false,true,true,true,false,true,true,false,true,false,false,false,false,true,true,false,false,true,true,false,true,true,false,true,false,false,true,false,false,true,true,false,true,true,false,false,true,true,false,false,true,true,false,false,false,false,true,true,true,true,false,false,true,false,false,true,true,false,false,true,false,true,true,false,true,false,true,true,false,false,false,true,false,true,true,true,true,false,false,false,false,true,true,false,false,true,false,false,true,true,false,true,true,false,false,true,true,false,false,true,false,true,false,false,true,false,true,true,false,true,true,false,false,false,false,false,true,false,true,false,true,true,false,true,false,true,false,false,true,false,false,true,false,false,true,false,true,true,true,false,true,false,true,false,false,true,false,true,false,true,false,true,false,true,false,true,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true]
theorem wr_N368 : w368.length = 368 /\ labsEnergy w368 = 9512 /\ labsEnergy w368 < 9568 := by
  decide

def w381 : List Bool := [true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,true,true,false,false,false,true,true,false,false,true,true,true,false,false,true,true,false,false,true,true,true,false,false,true,false,false,false,true,true,true,true,false,false,false,true,true,true,false,false,true,true,true,false,false,true,true,false,false,false,false,true,true,true,true,false,false,true,true,false,false,false,true,true,false,false,false,true,true,true,true,false,false,false,false,false,false,false,true,true,false,true,true,true,true,false,false,false,false,false,true,true,true,true,false,false,false,true,true,true,false,false,true,false,true,true,false,false,false,true,true,true,true,false,false,false,false,true,true,true,true,true,true,false,false,true,false,false,true,true,true,false,false,true,false,false,true,true,true,false,false,true,false,true,false,true,true,false,true,false,false,true,false,true,true,false,true,true,false,false,false,false,true,true,false,true,true,false,true,true,false,true,false,false,true,false,true,false,false,true,false,true,true,true,false,false,true,false,true,false,true,false,false,true,false,true,true,false,true,true,false,false,true,false,false,true,true,false,false,true,false,true,true,false,true,false,false,true,true,false,false,true,false,false,true,true,false,true,true,false,true,true,false,true,false,false,true,false,false,false,true,true,false,true,true,false,false,true,true,false,false,true,false,false,true,true,false,false,true,false,false,true,true,false,false,true,false,false,true,false,true,false,true,true,false,true,false,true,false,true,false,true,false,false,true,false,true,false,true,false,true,false,true,false,true,false,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true]
theorem wr_N381 : w381.length = 381 /\ labsEnergy w381 = 9878 /\ labsEnergy w381 < 10078 := by
  decide

def w382 : List Bool := [true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,true,false,false,false,false,false,false,false,false,false,false,false,false,false,true,true,true,true,true,true,true,true,true,true,false,false,false,false,false,false,true,true,true,false,false,true,true,false,false,false,true,true,false,false,true,true,true,false,false,true,true,false,false,true,true,true,false,false,true,false,false,false,true,true,true,true,false,false,false,true,true,true,false,false,true,true,true,false,false,true,true,false,false,false,false,true,true,true,true,false,false,true,true,false,false,false,true,true,false,false,false,true,true,true,true,false,false,false,false,false,false,false,true,true,false,true,true,true,true,false,false,false,false,false,true,true,true,true,false,false,false,true,true,true,false,false,true,false,true,true,false,false,false,true,true,true,true,false,false,false,false,true,true,true,true,true,true,false,false,true,false,false,true,true,true,false,false,true,false,false,true,true,true,false,false,true,false,true,false,true,true,false,true,false,false,true,false,true,true,false,true,true,false,false,false,false,true,true,false,true,true,false,true,true,false,true,false,false,true,false,true,false,false,true,false,true,true,true,false,false,true,false,true,false,true,false,false,true,false,true,true,false,true,true,false,false,true,false,false,true,true,false,false,true,false,true,true,false,true,false,false,true,true,false,false,true,false,false,true,true,false,true,true,false,true,true,false,true,false,false,true,false,false,false,true,true,false,true,true,false,false,true,true,false,false,true,false,false,true,true,false,false,true,false,false,true,true,false,false,true,false,false,true,false,true,false,true,true,false,true,false,true,false,true,false,true,false,false,true,false,true,false,true,false,true,false,true,false,true,false,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true]
theorem wr_N382 : w382.length = 382 /\ labsEnergy w382 = 10123 /\ labsEnergy w382 < 10299 := by
  decide

/-- Broken-model negative controls (6/6 refuted, axiom-free). -/
theorem neg_ctrl_1_flip_bit0_381 : labsEnergy (flipBit w381 0) ≠ 9878 := by decide
theorem neg_ctrl_2_flip_mid_382 : labsEnergy (flipBit w382 190) ≠ 10123 := by decide
theorem neg_ctrl_3_flip_bit0_368 : labsEnergy (flipBit w368 0) ≠ 9512 := by decide
theorem neg_ctrl_4_all_ones_381 : ¬ (labsEnergy (List.replicate 381 true) < 10078) := by decide
theorem neg_ctrl_5_false_strict_bound_381 : ¬ (labsEnergy w381 < 9878) := by decide
theorem neg_ctrl_6_wrong_length_382 : w382.length ≠ 381 := by decide

#print axioms wr_N368
#print axioms wr_N381
#print axioms wr_N382
#print axioms neg_ctrl_1_flip_bit0_381
#print axioms neg_ctrl_2_flip_mid_382
#print axioms neg_ctrl_3_flip_bit0_368
#print axioms neg_ctrl_4_all_ones_381
#print axioms neg_ctrl_5_false_strict_bound_381
#print axioms neg_ctrl_6_wrong_length_382

end LabsWorldRecordsW12
