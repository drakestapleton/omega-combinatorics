-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-- Axiom-free standalone Lean 4.36.0 proof of the new LABS N=324 world record
-- E(seq_N324) = 6794 < 6830 (Dimitrov 2022, arXiv:2206.12070, F = 7.725640 > 7.684919, delta_E = -36)
-- Zero Mathlib, zero sorry, zero native_decide, strictly empty #print axioms [].

set_option maxRecDepth 40000
set_option maxHeartbeats 2000000

namespace OmegaUndeniable.LabsN324

def corrSqGo : List Bool → List Bool → Nat → Nat → Nat
  | [], _, m, len =>
    let twoM := 2 * m
    let d := if twoM ≥ len then twoM - len else len - twoM
    d * d
  | _, [], m, len =>
    let twoM := 2 * m
    let d := if twoM ≥ len then twoM - len else len - twoM
    d * d
  | a :: as, b :: bs, m, len =>
    corrSqGo as bs (if a == b then m + 1 else m) (len + 1)

def energyGo (orig : List Bool) : List Bool → Nat → Nat
  | [], acc => acc
  | _ :: tl, acc => energyGo orig tl (acc + corrSqGo orig tl 0 0)

def labsEnergy (xs : List Bool) : Nat :=
  energyGo xs xs 0

def altList : Nat → Bool → List Bool
  | 0, _ => []
  | n + 1, b => b :: altList n (!b)

def seq_N324 : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, false, false, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, false, false, false, true, true, false, false, true, true, false, false, false, false, true, true, true, false, false, false, false, true, true, true, false, false, true, true, true, false, true, false, false, true, true, true, false, false, false, true, true, false, false, false, true, true, true, true, false, true, false, false, false, false, true, true, true, false, false, true, true, false, false, false, false, true, true, true, true, false, false, false, false, false, true, true, false, false, true, true, false, true, true, false, false, false, false, false, true, true, true, true, false, false, true, false, false, true, true, false, false, false, true, false, false, true, true, false, false, false, true, true, false, true, false, false, true, false, true, false, false, true, true, true, false, false, true, true, false, false, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, false, false, true, false, false, true, false, true, true, true, true, false, true, false, false, true, false, false, true, true, false, true, true, false, true, true, false, false, false, false, true, false, false, true, true, false, true, true, false, true, false, false, true, false, false, true, false, true, true, false, false, true, true, false, false, true, false, false, true, false, true, false, true, true, false, true, false, true, false, true, false, false, true, true, false, false, true, false, true, false, true, false, false, true, false, true, false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, false]

def flip0_N324 : List Bool := [false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, false, false, true, true, false, false, false, false, false, false, false, false, true, true, true, true, true, true, false, false, false, true, true, false, false, true, true, false, false, false, false, true, true, true, false, false, false, false, true, true, true, false, false, true, true, true, false, true, false, false, true, true, true, false, false, false, true, true, false, false, false, true, true, true, true, false, true, false, false, false, false, true, true, true, false, false, true, true, false, false, false, false, true, true, true, true, false, false, false, false, false, true, true, false, false, true, true, false, true, true, false, false, false, false, false, true, true, true, true, false, false, true, false, false, true, true, false, false, false, true, false, false, true, true, false, false, false, true, true, false, true, false, false, true, false, true, false, false, true, true, true, false, false, true, true, false, false, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, false, false, true, false, false, true, false, true, true, true, true, false, true, false, false, true, false, false, true, true, false, true, true, false, true, true, false, false, false, false, true, false, false, true, true, false, true, true, false, true, false, false, true, false, false, true, false, true, true, false, false, true, true, false, false, true, false, false, true, false, true, false, true, true, false, true, false, true, false, true, false, false, true, true, false, false, true, false, true, false, true, false, false, true, false, true, false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, false]

theorem wr_N324_exact : seq_N324.length = 324 ∧ labsEnergy seq_N324 = 6794 ∧ labsEnergy seq_N324 < 6830 := by decide

-- Scaled merit factor: 10000 * 324^2 / (2 * 6794) = 77256 > 76849 (Dimitrov 2022)
theorem wr_N324_merit_gt_dimitrov : 10000 * (324 * 324) > 76849 * (2 * labsEnergy seq_N324) := by decide

-- Broken-model negative controls (4 literal refutations)
theorem neg_ctrl_1_all_ones_324 : ¬ (labsEnergy (List.replicate 324 true) < 6830) := by decide
theorem neg_ctrl_2_alternating_324 : ¬ (labsEnergy (altList 324 true) < 6830) := by decide
theorem neg_ctrl_3_wrong_energy_324 : ¬ (labsEnergy seq_N324 = 6793) := by decide
theorem neg_ctrl_4_bit0_flip_not_6794 : ¬ (labsEnergy flip0_N324 = 6794) := by decide

#print axioms wr_N324_exact
#print axioms wr_N324_merit_gt_dimitrov
#print axioms neg_ctrl_1_all_ones_324
#print axioms neg_ctrl_2_alternating_324
#print axioms neg_ctrl_3_wrong_energy_324
#print axioms neg_ctrl_4_bit0_flip_not_6794

end OmegaUndeniable.LabsN324
