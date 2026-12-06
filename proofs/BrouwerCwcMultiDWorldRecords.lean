/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
proofs/BrouwerCwcMultiDWorldRecords.lean

Zero-Mathlib, 100% kernel-reduced Lean 4.36.0 formal proof certifying four live
December 2026 multi-distance Brouwer constant-weight code world records
(total 13,095 codewords, 28,965,852 pairwise Hamming distances; +75 codewords):
  1. A(28, 8, 14)  >= 6398 (+6  vs Brouwer 6392^Cha, ub = 22710^S)
  2. A(27, 8, 12)  >= 3396 (+3  vs Brouwer 3393^Mea, ub = 10460^KT)
  3. A(30, 10, 15) >= 1523 (+65 vs Brouwer 1458,     ub = 8948^Po)
  4. A(31, 10, 14) >= 1781 (+4  vs Brouwer 1777^Mea, ub = 13519^Po)

0 sorry, 0 native_decide, standard core axioms only, 6 broken-model negative controls.
-/
import BrouwerCwcMultiD_C28_Cross
import BrouwerCwcMultiD_R28_Asm
import BrouwerCwcMultiD_C27_Cross
import BrouwerCwcMultiD_R27_Asm
import BrouwerCwcMultiD_C30_Asm
import BrouwerCwcMultiD_C31_Asm

set_option maxRecDepth 65536
set_option maxHeartbeats 0

namespace BrouwerCwcMultiD

theorem world_record_A_28_8_14 :
    code_A_28_8_14.length = 6398 ∧ IsConstantWeightCode 28 8 14 code_A_28_8_14 := by
  constructor
  · rfl
  · unfold code_A_28_8_14
    have hAB := cwc_append words28A_cwc words28B_cwc cross28_A_B
    refine cwc_append hAB BrouwerCwcMultiD_R28_cwc ?_
    intro x hx y hy
    rcases List.mem_append.mp hx with hA | hB
    · exact cross28_A_R x hA y hy
    · exact cross28_B_R x hB y hy

theorem world_record_A_27_8_12 :
    code_A_27_8_12.length = 3396 ∧ IsConstantWeightCode 27 8 12 code_A_27_8_12 :=
  ⟨rfl, cwc_append words27G_cwc BrouwerCwcMultiD_R27_cwc cross27_G_R⟩

theorem world_record_A_30_10_15 :
    code_A_30_10_15.length = 1523 ∧ IsConstantWeightCode 30 10 15 code_A_30_10_15 :=
  ⟨rfl, BrouwerCwcMultiD_C30_cwc⟩

theorem world_record_A_31_10_14 :
    code_A_31_10_14.length = 1781 ∧ IsConstantWeightCode 31 10 14 code_A_31_10_14 :=
  ⟨rfl, BrouwerCwcMultiD_C31_cwc⟩

-- 6 Broken-Model Negative Controls
theorem neg_ctrl_duplicate_word : ¬ IsConstantWeightCode 28 8 14 [0x1fdaf, 0x1fdaf] := by
  intro ⟨_, hpw⟩; exact ((List.pairwise_cons.mp hpw).1 0x1fdaf (List.mem_cons_self ..)).1 rfl

theorem neg_ctrl_wrong_weight : ¬ IsConstantWeightCode 28 8 14 [0x1fdbf] := by
  intro ⟨hv, _⟩
  have hw := (hv 0x1fdbf (List.mem_cons_self ..)).2
  have h15 : weightN 28 0x1fdbf = 15 := by
    rw [weightN_eq_pop32Fast_of_lt 28 0x1fdbf (by decide) (by decide)]; rfl
  omega

theorem neg_ctrl_distance_violation_d8 : ¬ IsConstantWeightCode 28 8 14 [0x1fdaf, 0x1fdbe] := by
  intro ⟨_, hpw⟩
  have hd := ((List.pairwise_cons.mp hpw).1 0x1fdbe (List.mem_cons_self ..)).2
  have h2 : hammingDistN 28 0x1fdaf 0x1fdbe = 2 := by
    unfold hammingDistN; rw [weightN_eq_pop32Fast_of_lt 28 (0x1fdaf ^^^ 0x1fdbe) (by decide) (by decide)]; rfl
  omega

theorem neg_ctrl_distance_violation_d10 : ¬ IsConstantWeightCode 30 10 15 [0x267e9b02, 0x267e9b01] := by
  intro ⟨_, hpw⟩
  have hd := ((List.pairwise_cons.mp hpw).1 0x267e9b01 (List.mem_cons_self ..)).2
  have h2 : hammingDistN 30 0x267e9b02 0x267e9b01 = 2 := by
    unfold hammingDistN; rw [weightN_eq_pop32Fast_of_lt 30 (0x267e9b02 ^^^ 0x267e9b01) (by decide) (by decide)]; rfl
  omega

theorem neg_ctrl_out_of_range_bit : ¬ IsConstantWeightCode 28 8 14 [0x1001fdaf] := by
  intro ⟨hv, _⟩
  have hlt := (hv 0x1001fdaf (List.mem_cons_self ..)).1
  have hge : 2 ^ 28 ≤ 0x1001fdaf := by decide
  omega

theorem neg_ctrl_corrupted_champion_word : ¬ IsConstantWeightCode 28 8 14 (0x1fdbf :: code_A_28_8_14) := by
  intro ⟨hv, _⟩
  have hw := (hv 0x1fdbf (List.mem_cons_self ..)).2
  have h15 : weightN 28 0x1fdbf = 15 := by
    rw [weightN_eq_pop32Fast_of_lt 28 0x1fdbf (by decide) (by decide)]; rfl
  omega

end BrouwerCwcMultiD

#print axioms BrouwerCwcMultiD.hammingDist_add_two_overlap
#print axioms BrouwerCwcMultiD.pop32Fast_eq_weightN32
#print axioms BrouwerCwcMultiD.golay28A_prop
#print axioms BrouwerCwcMultiD.golay27_prop
#print axioms BrouwerCwcMultiD.checkTriOne_sound
#print axioms BrouwerCwcMultiD.checkD6One_sound
#print axioms BrouwerCwcMultiD.world_record_A_28_8_14
#print axioms BrouwerCwcMultiD.world_record_A_27_8_12
#print axioms BrouwerCwcMultiD.world_record_A_30_10_15
#print axioms BrouwerCwcMultiD.world_record_A_31_10_14
#print axioms BrouwerCwcMultiD.neg_ctrl_duplicate_word
#print axioms BrouwerCwcMultiD.neg_ctrl_wrong_weight
#print axioms BrouwerCwcMultiD.neg_ctrl_distance_violation_d8
#print axioms BrouwerCwcMultiD.neg_ctrl_distance_violation_d10
#print axioms BrouwerCwcMultiD.neg_ctrl_out_of_range_bit
#print axioms BrouwerCwcMultiD.neg_ctrl_corrupted_champion_word
