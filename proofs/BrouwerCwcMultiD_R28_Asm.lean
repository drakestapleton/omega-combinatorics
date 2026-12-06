/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_R28_Blocks
import BrouwerCwcMultiD_R28_S00
import BrouwerCwcMultiD_R28_S01
import BrouwerCwcMultiD_R28_S02
import BrouwerCwcMultiD_R28_S03
import BrouwerCwcMultiD_R28_S04
import BrouwerCwcMultiD_R28_S05
import BrouwerCwcMultiD_R28_S06
import BrouwerCwcMultiD_R28_S07
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
private theorem BrouwerCwcMultiD_R28_all_lt : ∀ x ∈ words28R, x < 2 ^ 28 := fun x hx =>
  (checkValidList_sound 28 14 (by decide) words28R words28R_valid x hx).1

private theorem BrouwerCwcMultiD_R28_B0_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B0, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B1_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B1, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B2_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B2, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B3_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B3, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B4_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B4, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B5_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B5, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B6_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B6, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B7_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B7, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B8_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B8, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_B9_lt : ∀ x ∈ BrouwerCwcMultiD_R28_B9, x < 2 ^ 28 := by
  intro x hx; apply BrouwerCwcMultiD_R28_all_lt; rw [BrouwerCwcMultiD_R28_eq_blocks]; simp [hx]
private theorem BrouwerCwcMultiD_R28_pw_0 : BrouwerCwcMultiD_R28_B0.Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) :=
  checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_P_0
private theorem BrouwerCwcMultiD_R28_pw_1 : (BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_0, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_P_1, ?_⟩
  intro x hx y hy
  exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_1 x hx y hy
private theorem BrouwerCwcMultiD_R28_pw_2 : ((BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1) ++ BrouwerCwcMultiD_R28_B2).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_1, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_P_2, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (h0 | h1)
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_2 x h0 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_C_1_2 x h1 y hy
private theorem BrouwerCwcMultiD_R28_pw_3 : (((BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1) ++ BrouwerCwcMultiD_R28_B2) ++ BrouwerCwcMultiD_R28_B3).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_2, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_P_3, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((h0 | h1) | h2)
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_3 x h0 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_C_1_3 x h1 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_C_2_3 x h2 y hy
private theorem BrouwerCwcMultiD_R28_pw_4 : ((((BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1) ++ BrouwerCwcMultiD_R28_B2) ++ BrouwerCwcMultiD_R28_B3) ++ BrouwerCwcMultiD_R28_B4).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_3, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_P_4, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (((h0 | h1) | h2) | h3)
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_4 x h0 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_C_1_4 x h1 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_C_2_4 x h2 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_C_3_4 x h3 y hy
private theorem BrouwerCwcMultiD_R28_pw_5 : (((((BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1) ++ BrouwerCwcMultiD_R28_B2) ++ BrouwerCwcMultiD_R28_B3) ++ BrouwerCwcMultiD_R28_B4) ++ BrouwerCwcMultiD_R28_B5).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_4, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_P_5, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((((h0 | h1) | h2) | h3) | h4)
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_5 x h0 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_C_1_5 x h1 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_C_2_5 x h2 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_C_3_5 x h3 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_C_4_5 x h4 y hy
private theorem BrouwerCwcMultiD_R28_pw_6 : ((((((BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1) ++ BrouwerCwcMultiD_R28_B2) ++ BrouwerCwcMultiD_R28_B3) ++ BrouwerCwcMultiD_R28_B4) ++ BrouwerCwcMultiD_R28_B5) ++ BrouwerCwcMultiD_R28_B6).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_5, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_P_6, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (((((h0 | h1) | h2) | h3) | h4) | h5)
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_6 x h0 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_C_1_6 x h1 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_C_2_6 x h2 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_C_3_6 x h3 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_C_4_6 x h4 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_C_5_6 x h5 y hy
private theorem BrouwerCwcMultiD_R28_pw_7 : (((((((BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1) ++ BrouwerCwcMultiD_R28_B2) ++ BrouwerCwcMultiD_R28_B3) ++ BrouwerCwcMultiD_R28_B4) ++ BrouwerCwcMultiD_R28_B5) ++ BrouwerCwcMultiD_R28_B6) ++ BrouwerCwcMultiD_R28_B7).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_6, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_P_7, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((((((h0 | h1) | h2) | h3) | h4) | h5) | h6)
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_7 x h0 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_C_1_7 x h1 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_C_2_7 x h2 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_C_3_7 x h3 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_C_4_7 x h4 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_C_5_7 x h5 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_C_6_7 x h6 y hy
private theorem BrouwerCwcMultiD_R28_pw_8 : ((((((((BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1) ++ BrouwerCwcMultiD_R28_B2) ++ BrouwerCwcMultiD_R28_B3) ++ BrouwerCwcMultiD_R28_B4) ++ BrouwerCwcMultiD_R28_B5) ++ BrouwerCwcMultiD_R28_B6) ++ BrouwerCwcMultiD_R28_B7) ++ BrouwerCwcMultiD_R28_B8).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_7, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_P_8, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with (((((((h0 | h1) | h2) | h3) | h4) | h5) | h6) | h7)
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_8 x h0 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_C_1_8 x h1 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_C_2_8 x h2 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_C_3_8 x h3 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_C_4_8 x h4 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_C_5_8 x h5 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_C_6_8 x h6 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_C_7_8 x h7 y hy
private theorem BrouwerCwcMultiD_R28_pw_9 : (((((((((BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1) ++ BrouwerCwcMultiD_R28_B2) ++ BrouwerCwcMultiD_R28_B3) ++ BrouwerCwcMultiD_R28_B4) ++ BrouwerCwcMultiD_R28_B5) ++ BrouwerCwcMultiD_R28_B6) ++ BrouwerCwcMultiD_R28_B7) ++ BrouwerCwcMultiD_R28_B8) ++ BrouwerCwcMultiD_R28_B9).Pairwise (fun x y => x ≠ y ∧ 8 ≤ hammingDistN 28 x y) := by
  refine List.pairwise_append.mpr ⟨BrouwerCwcMultiD_R28_pw_8, checkPairs_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_P_9, ?_⟩
  intro x hx y hy
  simp only [List.mem_append] at hx
  rcases hx with ((((((((h0 | h1) | h2) | h3) | h4) | h5) | h6) | h7) | h8)
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B0 BrouwerCwcMultiD_R28_B0_lt BrouwerCwcMultiD_R28_C_0_9 x h0 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B1_lt BrouwerCwcMultiD_R28_C_1_9 x h1 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B2_lt BrouwerCwcMultiD_R28_C_2_9 x h2 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B3_lt BrouwerCwcMultiD_R28_C_3_9 x h3 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B4_lt BrouwerCwcMultiD_R28_C_4_9 x h4 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B5_lt BrouwerCwcMultiD_R28_C_5_9 x h5 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B6_lt BrouwerCwcMultiD_R28_C_6_9 x h6 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B7_lt BrouwerCwcMultiD_R28_C_7_9 x h7 y hy
  · exact checkCross_sound 28 8 (by decide) (by decide) BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B9_lt BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B8_lt BrouwerCwcMultiD_R28_C_8_9 x h8 y hy

theorem BrouwerCwcMultiD_R28_cwc : IsConstantWeightCode 28 8 14 words28R := by
  refine ⟨checkValidList_sound 28 14 (by decide) words28R words28R_valid, ?_⟩
  rw [BrouwerCwcMultiD_R28_eq_blocks]; exact BrouwerCwcMultiD_R28_pw_9
end BrouwerCwcMultiD
