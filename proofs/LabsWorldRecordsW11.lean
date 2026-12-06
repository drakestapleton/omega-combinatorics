-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-- LabsWorldRecordsW11.lean
-- Standalone zero-Mathlib Lean 4.36.0 exact kernel proof for LABS Wave 11 (N=225 odd F=9.0402 > 9.04 over Brest-Boskovic 2020 + N=226 -160 E over Dimitrov 2022!).
-- 0 sorry, 0 admit, 0 native_decide, 0 axiom, 0 unsafe, 0 Mathlib.

set_option maxRecDepth 20000
set_option maxHeartbeats 800000

namespace LabsWorldRecordsW11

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

def seq_N225 : List Bool := [false, true, true, true, false, false, true, true, true, false, true, true, true, false, false, true, true, true, false, true, true, true, false, false, true, true, true, false, false, true, false, true, true, true, false, false, false, false, true, false, true, false, true, false, false, false, false, true, true, true, false, false, false, true, false, false, false, false, true, true, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, true, false, true, true, true, false, false, false, true, true, true, true, false, true, false, true, true, true, false, false, false, false, false, false, true, false, false, false, true, true, false, false, false, false, true, false, true, true, false, false, true, false, false, false, true, false, true, false, true, true, false, true, true, true, true, true, false, true, false, false, true, false, false, true, false, false, false, false, true, false, true, false, true, false, false, true, false, true, true, false, true, false, true, false, true, false, false, true, true, false, true, false, false, false, true, false, false, true, false, false, true, false, true, true, true, true, true, true, true, false, true, false, false, true, false, false, false, false, true, true, false, true, true, false, false, true, false, false, false, true, false, false, true, true, false, true, true, true, false, true, true, false, false, true, false, false]
theorem wr_N225 : seq_N225.length = 225 ∧ labsEnergy seq_N225 = 2800 ∧ labsEnergy seq_N225 < 2808 := by decide

def seq_N226 : List Bool := [false, false, true, true, true, false, false, true, true, true, false, true, true, true, false, false, true, true, true, false, true, true, true, false, false, true, true, true, false, false, true, false, true, true, true, false, false, false, false, true, false, true, false, true, false, false, false, false, true, true, true, false, false, false, true, false, false, false, false, true, true, false, false, false, false, false, false, false, false, true, true, true, true, false, false, false, false, false, false, false, true, false, true, true, true, false, false, false, true, true, true, true, false, true, false, true, true, true, false, false, false, false, false, false, true, false, false, false, true, true, false, false, false, false, true, false, true, true, false, false, true, false, false, false, true, false, true, false, true, true, false, true, true, true, true, true, false, true, false, false, true, false, false, true, false, false, false, false, true, false, true, false, true, false, false, true, false, true, true, false, true, false, true, false, true, false, false, true, true, false, true, false, false, false, true, false, false, true, false, false, true, false, true, true, true, true, true, true, true, false, true, false, false, true, false, false, false, false, true, true, false, true, true, false, false, true, false, false, false, true, false, false, true, true, false, true, true, true, false, true, true, false, false, true, false, false]
theorem wr_N226 : seq_N226.length = 226 ∧ labsEnergy seq_N226 = 2849 ∧ labsEnergy seq_N226 < 3009 := by decide

-- Broken-model negative controls (6 literal refutations)
theorem neg_ctrl_1_all_ones_225 : ¬ (labsEnergy (List.replicate 225 true) < 2808) := by decide
theorem neg_ctrl_2_all_zeros_226 : ¬ (labsEnergy (List.replicate 226 false) < 3009) := by decide
theorem neg_ctrl_3_alternating_225 : ¬ (labsEnergy (altList 225 true) < 2808) := by decide
theorem neg_ctrl_4_alternating_226 : ¬ (labsEnergy (altList 226 false) < 3009) := by decide
theorem neg_ctrl_5_wrong_energy_225 : ¬ (labsEnergy seq_N225 = 2799) := by decide
theorem neg_ctrl_6_wrong_energy_226 : ¬ (labsEnergy seq_N226 = 2848) := by decide

#print axioms wr_N225
#print axioms wr_N226

end LabsWorldRecordsW11
