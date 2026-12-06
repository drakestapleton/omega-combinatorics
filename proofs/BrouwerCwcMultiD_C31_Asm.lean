/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_C31_Blocks
import BrouwerCwcMultiD_C31_S00
import BrouwerCwcMultiD_C31_S01
import BrouwerCwcMultiD_C31_S02
import BrouwerCwcMultiD_C31_S03
import BrouwerCwcMultiD_C31_S04
import BrouwerCwcMultiD_C31_S05
import BrouwerCwcMultiD_C31_S06
import BrouwerCwcMultiD_C31_S07
import BrouwerCwcMultiD_C31_S08
import BrouwerCwcMultiD_C31_S09
import BrouwerCwcMultiD_C31_S10
import BrouwerCwcMultiD_C31_S11
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
private theorem BrouwerCwcMultiD_C31_all_lt : ∀ x ∈ code_A_31_10_14, x < 2 ^ 31 := fun x hx =>
  (checkValidList_sound 31 14 (by decide) code_A_31_10_14 C31_valid x hx).1

private theorem BrouwerCwcMultiD_C31_B0_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B0, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B1_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B1, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B2_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B2, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B3_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B3, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B4_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B4, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B5_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B5, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B6_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B6, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B7_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B7, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B8_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B8, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B9_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B9, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B10_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B10, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B11_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B11, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B12_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B12, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_B13_lt : ∀ x ∈ BrouwerCwcMultiD_C31_B13, x < 2 ^ 31 := by
  intro x hx; apply BrouwerCwcMultiD_C31_all_lt; rw [BrouwerCwcMultiD_C31_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_C31_pw_0 : BrouwerCwcMultiD_C31_B0.Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) :=
  checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_P_0
private theorem BrouwerCwcMultiD_C31_pw_1 : (BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_0, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_P_1, ?_⟩
  intro x hx y hy
  exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_1 x hx y hy
private theorem BrouwerCwcMultiD_C31_pw_2 : ((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_1, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_P_2, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (h0 | h1)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_2 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_2 x h1 y hy
private theorem BrouwerCwcMultiD_C31_pw_3 : (((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_2, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_P_3, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((h0 | h1) | h2)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_3 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_3 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_3 x h2 y hy
private theorem BrouwerCwcMultiD_C31_pw_4 : ((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_3, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_P_4, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (((h0 | h1) | h2) | h3)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_4 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_4 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_4 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_4 x h3 y hy
private theorem BrouwerCwcMultiD_C31_pw_5 : (((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_4, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_P_5, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((((h0 | h1) | h2) | h3) | h4)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_5 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_5 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_5 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_5 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_5 x h4 y hy
private theorem BrouwerCwcMultiD_C31_pw_6 : ((((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5) ++ BrouwerCwcMultiD_C31_B6).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_5, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_P_6, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (((((h0 | h1) | h2) | h3) | h4) | h5)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_6 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_6 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_6 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_6 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_6 x h4 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_C_5_6 x h5 y hy
private theorem BrouwerCwcMultiD_C31_pw_7 : (((((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5) ++ BrouwerCwcMultiD_C31_B6) ++ BrouwerCwcMultiD_C31_B7).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_6, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_P_7, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((((((h0 | h1) | h2) | h3) | h4) | h5) | h6)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_7 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_7 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_7 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_7 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_7 x h4 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_C_5_7 x h5 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_C_6_7 x h6 y hy
private theorem BrouwerCwcMultiD_C31_pw_8 : ((((((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5) ++ BrouwerCwcMultiD_C31_B6) ++ BrouwerCwcMultiD_C31_B7) ++ BrouwerCwcMultiD_C31_B8).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_7, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_P_8, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (((((((h0 | h1) | h2) | h3) | h4) | h5) | h6) | h7)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_8 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_8 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_8 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_8 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_8 x h4 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_C_5_8 x h5 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_C_6_8 x h6 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_C_7_8 x h7 y hy
private theorem BrouwerCwcMultiD_C31_pw_9 : (((((((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5) ++ BrouwerCwcMultiD_C31_B6) ++ BrouwerCwcMultiD_C31_B7) ++ BrouwerCwcMultiD_C31_B8) ++ BrouwerCwcMultiD_C31_B9).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_8, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_P_9, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((((((((h0 | h1) | h2) | h3) | h4) | h5) | h6) | h7) | h8)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_9 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_9 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_9 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_9 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_9 x h4 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_C_5_9 x h5 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_C_6_9 x h6 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_C_7_9 x h7 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_C_8_9 x h8 y hy
private theorem BrouwerCwcMultiD_C31_pw_10 : ((((((((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5) ++ BrouwerCwcMultiD_C31_B6) ++ BrouwerCwcMultiD_C31_B7) ++ BrouwerCwcMultiD_C31_B8) ++ BrouwerCwcMultiD_C31_B9) ++ BrouwerCwcMultiD_C31_B10).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_9, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_P_10, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (((((((((h0 | h1) | h2) | h3) | h4) | h5) | h6) | h7) | h8) | h9)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_10 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_10 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_10 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_10 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_10 x h4 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_C_5_10 x h5 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_C_6_10 x h6 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_C_7_10 x h7 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_C_8_10 x h8 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_C_9_10 x h9 y hy
private theorem BrouwerCwcMultiD_C31_pw_11 : (((((((((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5) ++ BrouwerCwcMultiD_C31_B6) ++ BrouwerCwcMultiD_C31_B7) ++ BrouwerCwcMultiD_C31_B8) ++ BrouwerCwcMultiD_C31_B9) ++ BrouwerCwcMultiD_C31_B10) ++ BrouwerCwcMultiD_C31_B11).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_10, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_P_11, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((((((((((h0 | h1) | h2) | h3) | h4) | h5) | h6) | h7) | h8) | h9) | h10)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_11 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_11 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_11 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_11 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_11 x h4 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_C_5_11 x h5 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_C_6_11 x h6 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_C_7_11 x h7 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_C_8_11 x h8 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_C_9_11 x h9 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_C_10_11 x h10 y hy
private theorem BrouwerCwcMultiD_C31_pw_12 : ((((((((((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5) ++ BrouwerCwcMultiD_C31_B6) ++ BrouwerCwcMultiD_C31_B7) ++ BrouwerCwcMultiD_C31_B8) ++ BrouwerCwcMultiD_C31_B9) ++ BrouwerCwcMultiD_C31_B10) ++ BrouwerCwcMultiD_C31_B11) ++ BrouwerCwcMultiD_C31_B12).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_11, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_P_12, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (((((((((((h0 | h1) | h2) | h3) | h4) | h5) | h6) | h7) | h8) | h9) | h10) | h11)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_12 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_12 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_12 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_12 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_12 x h4 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_C_5_12 x h5 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_C_6_12 x h6 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_C_7_12 x h7 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_C_8_12 x h8 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_C_9_12 x h9 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_C_10_12 x h10 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_C_11_12 x h11 y hy
private theorem BrouwerCwcMultiD_C31_pw_13 : (((((((((((((BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1) ++ BrouwerCwcMultiD_C31_B2) ++ BrouwerCwcMultiD_C31_B3) ++ BrouwerCwcMultiD_C31_B4) ++ BrouwerCwcMultiD_C31_B5) ++ BrouwerCwcMultiD_C31_B6) ++ BrouwerCwcMultiD_C31_B7) ++ BrouwerCwcMultiD_C31_B8) ++ BrouwerCwcMultiD_C31_B9) ++ BrouwerCwcMultiD_C31_B10) ++ BrouwerCwcMultiD_C31_B11) ++ BrouwerCwcMultiD_C31_B12) ++ BrouwerCwcMultiD_C31_B13).Pairwise (fun x y => x ≠ y ∧ 10 ≤ hammingDistN 31 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_C31_pw_12, checkPairs_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_P_13, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((((((((((((h0 | h1) | h2) | h3) | h4) | h5) | h6) | h7) | h8) | h9) | h10) | h11) | h12)
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B0 BrouwerCwcMultiD_C31_B0_lt BrouwerCwcMultiD_C31_C_0_13 x h0 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B1 BrouwerCwcMultiD_C31_B1_lt BrouwerCwcMultiD_C31_C_1_13 x h1 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B2 BrouwerCwcMultiD_C31_B2_lt BrouwerCwcMultiD_C31_C_2_13 x h2 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B3 BrouwerCwcMultiD_C31_B3_lt BrouwerCwcMultiD_C31_C_3_13 x h3 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B4 BrouwerCwcMultiD_C31_B4_lt BrouwerCwcMultiD_C31_C_4_13 x h4 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B5 BrouwerCwcMultiD_C31_B5_lt BrouwerCwcMultiD_C31_C_5_13 x h5 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B6 BrouwerCwcMultiD_C31_B6_lt BrouwerCwcMultiD_C31_C_6_13 x h6 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B7 BrouwerCwcMultiD_C31_B7_lt BrouwerCwcMultiD_C31_C_7_13 x h7 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B8 BrouwerCwcMultiD_C31_B8_lt BrouwerCwcMultiD_C31_C_8_13 x h8 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B9 BrouwerCwcMultiD_C31_B9_lt BrouwerCwcMultiD_C31_C_9_13 x h9 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B10 BrouwerCwcMultiD_C31_B10_lt BrouwerCwcMultiD_C31_C_10_13 x h10 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B11 BrouwerCwcMultiD_C31_B11_lt BrouwerCwcMultiD_C31_C_11_13 x h11 y hy
  · exact checkCross_sound 31 10 (by decide) (by decide) BrouwerCwcMultiD_C31_B13 BrouwerCwcMultiD_C31_B13_lt BrouwerCwcMultiD_C31_B12 BrouwerCwcMultiD_C31_B12_lt BrouwerCwcMultiD_C31_C_12_13 x h12 y hy

theorem BrouwerCwcMultiD_C31_cwc : IsConstantWeightCode 31 10 14 code_A_31_10_14 := by
  refine ⟨checkValidList_sound 31 14 (by decide) code_A_31_10_14 C31_valid, ?_⟩
  rw [BrouwerCwcMultiD_C31_eq_blocks]; exact BrouwerCwcMultiD_C31_pw_13
end BrouwerCwcMultiD
