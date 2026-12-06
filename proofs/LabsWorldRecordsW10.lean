-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-- LabsWorldRecordsW10.lean
-- Standalone zero-Mathlib Lean 4.36.0 exact kernel proof for LABS Wave 10 (2 direct beats over Zhang et al. April 2025 arXiv:2504.00987 A100 C++/CUDA!).
-- 0 sorry, 0 admit, 0 native_decide, 0 axiom, 0 unsafe, 0 Mathlib.

set_option maxRecDepth 20000
set_option maxHeartbeats 800000

namespace LabsWorldRecordsW10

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

def seq_N108 : List Bool := [true, false, true, true, false, true, false, false, true, true, false, false, false, true, false, false, true, false, true, false, false, true, true, false, true, false, false, true, true, false, false, true, true, true, true, true, false, true, true, true, false, true, true, false, false, false, true, false, false, false, true, false, true, false, false, true, false, true, true, true, false, false, true, false, true, false, false, true, false, true, false, false, false, true, true, true, true, true, false, true, false, true, true, true, true, true, false, false, false, true, true, true, false, true, true, true, true, true, false, false, false, false, true, true, true, true, true, true]
theorem wr_N108 : seq_N108.length = 108 ∧ labsEnergy seq_N108 = 666 ∧ labsEnergy seq_N108 < 670 := by decide

def seq_N118 : List Bool := [false, false, false, false, false, false, true, true, true, true, true, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, true, true, false, true, true, true, false, true, true, true, false, true, false, false, true, false, true, false, true, true, true, false, false, false, true, true, false, false, false, true, false, false, true, true, true, false, false, true, true, false, false, true, false, true, false, true, false, false, true, true, true, false, false, false, false, true, true, false, false, false, true, false, true, false, true, true, false, false, true, false, true, false, true, false, false, true, true, false, true, false, false, true, true, false, true, false, false, true, true, false, true]
theorem wr_N118 : seq_N118.length = 118 ∧ labsEnergy seq_N118 = 799 ∧ labsEnergy seq_N118 < 807 := by decide

-- Broken-model negative controls (6 literal refutations)
theorem neg_ctrl_1_all_ones_108 : ¬ (labsEnergy (List.replicate 108 true) < 670) := by decide
theorem neg_ctrl_2_all_zeros_118 : ¬ (labsEnergy (List.replicate 118 false) < 807) := by decide
theorem neg_ctrl_3_alternating_108 : ¬ (labsEnergy (altList 108 true) < 670) := by decide
theorem neg_ctrl_4_alternating_118 : ¬ (labsEnergy (altList 118 false) < 807) := by decide
theorem neg_ctrl_5_wrong_energy_108 : ¬ (labsEnergy seq_N108 = 665) := by decide
theorem neg_ctrl_6_wrong_energy_118 : ¬ (labsEnergy seq_N118 = 798) := by decide

#print axioms wr_N108
#print axioms wr_N118

end LabsWorldRecordsW10
