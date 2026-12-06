/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
All 17 Phase 4 d=4 Brouwer Constant-Weight Code World Records (7,149,269 codewords)
proved in zero-Mathlib Lean 4.36.0 with 0 sorry, 0 native_decide, and 6 negative controls.
-/
import BrouwerCwcD4Base
import BrouwerCwcD4_S00
import BrouwerCwcD4_S01
import BrouwerCwcD4_S02
import BrouwerCwcD4_S03
import BrouwerCwcD4_S04
import BrouwerCwcD4_S05
import BrouwerCwcD4_S06
import BrouwerCwcD4_S07
import BrouwerCwcD4_S08
import BrouwerCwcD4_S09
import BrouwerCwcD4_S10
import BrouwerCwcD4_S11
set_option maxRecDepth 65536
set_option maxHeartbeats 0

namespace BrouwerCwcD4

def layers_A_25_4_9 : List (LayerSpec 12 13 9 0) := [
  ⟨0, 9, part_triv0_12, compPartition 13 part_B13_4_bo, by decide, by decide, part_triv0_12_valid, complement_partition_sound 13 4 (by decide) part_B13_4_bo part_B13_4_bo_valid⟩,
  ⟨2, 7, part_K2_12, compPartition 13 part_P4W2_J13_6_K11_unif, by decide, by decide, part_K2_12_valid, complement_partition_sound 13 6 (by decide) part_P4W2_J13_6_K11_unif part_P4W2_J13_6_K11_unif_valid⟩,
  ⟨4, 5, part_B12_4_b, part_B13_5_aro, by decide, by decide, part_B12_4_b_valid, part_B13_5_aro_valid⟩,
  ⟨6, 3, part_B12_6_e, part_LS13, by decide, by decide, part_B12_6_e_valid, part_LS13_valid⟩,
  ⟨8, 1, compPartition 12 part_B12_4_ad, part_triv1_13, by decide, by decide, complement_partition_sound 12 4 (by decide) part_B12_4_ad part_B12_4_ad_valid, part_triv1_13_valid⟩
]

theorem world_record_A_25_4_9 :
    ∃ C : List Nat, IsValidCWC 25 4 9 C ∧ C.length = 89760 := by
  refine ⟨productCode 12 13 9 0 layers_A_25_4_9, ?_, ?_⟩
  · exact brouwer_etzion_sound 12 13 9 0 layers_A_25_4_9 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_25_4_9, part_triv0_12_sizes, compPartition_sizes 13 part_B13_4_bo, part_B13_4_bo_sizes, part_K2_12_sizes, compPartition_sizes 13 part_P4W2_J13_6_K11_unif, part_P4W2_J13_6_K11_unif_sizes, part_B12_4_b_sizes, part_B13_5_aro_sizes, part_B12_6_e_sizes, part_LS13_sizes, compPartition_sizes 12 part_B12_4_ad, part_B12_4_ad_sizes, part_triv1_13_sizes, dotLen]

def layers_A_25_4_10 : List (LayerSpec 12 13 10 0) := [
  ⟨0, 10, part_triv0_12, compPartition 13 part_LS13, by decide, by decide, part_triv0_12_valid, complement_partition_sound 13 3 (by decide) part_LS13 part_LS13_valid⟩,
  ⟨2, 8, part_K2_12, compPartition 13 part_P4_J13_5_K11_unif, by decide, by decide, part_K2_12_valid, complement_partition_sound 13 5 (by decide) part_P4_J13_5_K11_unif part_P4_J13_5_K11_unif_valid⟩,
  ⟨4, 6, part_B12_4_b, part_P4W2_J13_6_K11_B12_4ag, by decide, by decide, part_B12_4_b_valid, part_P4W2_J13_6_K11_B12_4ag_valid⟩,
  ⟨6, 4, part_B12_6_j, part_B13_4_fv, by decide, by decide, part_B12_6_j_valid, part_B13_4_fv_valid⟩,
  ⟨8, 2, compPartition 12 part_B12_4_ad, part_K2_13, by decide, by decide, complement_partition_sound 12 4 (by decide) part_B12_4_ad part_B12_4_ad_valid, part_K2_13_valid⟩,
  ⟨10, 0, compPartition 12 part_K2_12, part_triv0_13, by decide, by decide, complement_partition_sound 12 2 (by decide) part_K2_12 part_K2_12_valid, part_triv0_13_valid⟩
]

theorem world_record_A_25_4_10 :
    ∃ C : List Nat, IsValidCWC 25 4 10 C ∧ C.length = 142424 := by
  refine ⟨productCode 12 13 10 0 layers_A_25_4_10, ?_, ?_⟩
  · exact brouwer_etzion_sound 12 13 10 0 layers_A_25_4_10 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_25_4_10, part_triv0_12_sizes, compPartition_sizes 13 part_LS13, part_LS13_sizes, part_K2_12_sizes, compPartition_sizes 13 part_P4_J13_5_K11_unif, part_P4_J13_5_K11_unif_sizes, part_B12_4_b_sizes, part_P4W2_J13_6_K11_B12_4ag_sizes, part_B12_6_j_sizes, part_B13_4_fv_sizes, compPartition_sizes 12 part_B12_4_ad, part_B12_4_ad_sizes, part_K2_13_sizes, compPartition_sizes 12 part_K2_12, part_triv0_13_sizes, dotLen]

def layers_A_25_4_11 : List (LayerSpec 12 13 11 0) := [
  ⟨0, 11, part_triv0_12, compPartition 13 part_K2_13, by decide, by decide, part_triv0_12_valid, complement_partition_sound 13 2 (by decide) part_K2_13 part_K2_13_valid⟩,
  ⟨2, 9, part_K2_12, compPartition 13 part_B13_4_jp, by decide, by decide, part_K2_12_valid, complement_partition_sound 13 4 (by decide) part_B13_4_jp part_B13_4_jp_valid⟩,
  ⟨4, 7, part_B12_4_b, compPartition 13 part_P4W2_J13_6_K11_B12_4ag, by decide, by decide, part_B12_4_b_valid, complement_partition_sound 13 6 (by decide) part_P4W2_J13_6_K11_B12_4ag part_P4W2_J13_6_K11_B12_4ag_valid⟩,
  ⟨6, 5, part_B12_6_j, part_B13_5_ast, by decide, by decide, part_B12_6_j_valid, part_B13_5_ast_valid⟩,
  ⟨8, 3, compPartition 12 part_B12_4_ag, part_LS13, by decide, by decide, complement_partition_sound 12 4 (by decide) part_B12_4_ag part_B12_4_ag_valid, part_LS13_valid⟩,
  ⟨10, 1, compPartition 12 part_K2_12, part_triv1_13, by decide, by decide, complement_partition_sound 12 2 (by decide) part_K2_12 part_K2_12_valid, part_triv1_13_valid⟩
]

theorem world_record_A_25_4_11 :
    ∃ C : List Nat, IsValidCWC 25 4 11 C ∧ C.length = 198452 := by
  refine ⟨productCode 12 13 11 0 layers_A_25_4_11, ?_, ?_⟩
  · exact brouwer_etzion_sound 12 13 11 0 layers_A_25_4_11 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_25_4_11, part_triv0_12_sizes, compPartition_sizes 13 part_K2_13, part_K2_13_sizes, part_K2_12_sizes, compPartition_sizes 13 part_B13_4_jp, part_B13_4_jp_sizes, part_B12_4_b_sizes, compPartition_sizes 13 part_P4W2_J13_6_K11_B12_4ag, part_P4W2_J13_6_K11_B12_4ag_sizes, part_B12_6_j_sizes, part_B13_5_ast_sizes, compPartition_sizes 12 part_B12_4_ag, part_B12_4_ag_sizes, part_LS13_sizes, compPartition_sizes 12 part_K2_12, part_triv1_13_sizes, dotLen]

def layers_A_26_4_9 : List (LayerSpec 13 13 9 0) := [
  ⟨0, 9, part_triv0_13, compPartition 13 part_B13_4_bo, by decide, by decide, part_triv0_13_valid, complement_partition_sound 13 4 (by decide) part_B13_4_bo part_B13_4_bo_valid⟩,
  ⟨2, 7, part_K2_13, compPartition 13 part_B13_6_ahp, by decide, by decide, part_K2_13_valid, complement_partition_sound 13 6 (by decide) part_B13_6_ahp part_B13_6_ahp_valid⟩,
  ⟨4, 5, part_B13_4_bo, part_B13_5_rw, by decide, by decide, part_B13_4_bo_valid, part_B13_5_rw_valid⟩,
  ⟨6, 3, part_P4W2_J13_6_K11_unif, part_LS13, by decide, by decide, part_P4W2_J13_6_K11_unif_valid, part_LS13_valid⟩,
  ⟨8, 1, compPartition 13 part_B13_5_aqh, part_triv1_13, by decide, by decide, complement_partition_sound 13 5 (by decide) part_B13_5_aqh part_B13_5_aqh_valid, part_triv1_13_valid⟩
]

theorem world_record_A_26_4_9 :
    ∃ C : List Nat, IsValidCWC 26 4 9 C ∧ C.length = 129786 := by
  refine ⟨productCode 13 13 9 0 layers_A_26_4_9, ?_, ?_⟩
  · exact brouwer_etzion_sound 13 13 9 0 layers_A_26_4_9 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_26_4_9, part_triv0_13_sizes, compPartition_sizes 13 part_B13_4_bo, part_B13_4_bo_sizes, part_K2_13_sizes, compPartition_sizes 13 part_B13_6_ahp, part_B13_6_ahp_sizes, part_B13_5_rw_sizes, part_P4W2_J13_6_K11_unif_sizes, part_LS13_sizes, compPartition_sizes 13 part_B13_5_aqh, part_B13_5_aqh_sizes, part_triv1_13_sizes, dotLen]

def layers_A_26_4_10 : List (LayerSpec 13 13 10 1) := [
  ⟨1, 9, part_triv1_13, compPartition 13 part_B13_4_bo, by decide, by decide, part_triv1_13_valid, complement_partition_sound 13 4 (by decide) part_B13_4_bo part_B13_4_bo_valid⟩,
  ⟨3, 7, part_LS13, compPartition 13 part_P4W2_J13_6_K11_unif, by decide, by decide, part_LS13_valid, complement_partition_sound 13 6 (by decide) part_P4W2_J13_6_K11_unif part_P4W2_J13_6_K11_unif_valid⟩,
  ⟨5, 5, part_B13_5_aty, part_B13_5_aty, by decide, by decide, part_B13_5_aty_valid, part_B13_5_aty_valid⟩,
  ⟨7, 3, compPartition 13 part_P4W2_J13_6_K11_unif, part_LS13, by decide, by decide, complement_partition_sound 13 6 (by decide) part_P4W2_J13_6_K11_unif part_P4W2_J13_6_K11_unif_valid, part_LS13_valid⟩,
  ⟨9, 1, compPartition 13 part_B13_4_bo, part_triv1_13, by decide, by decide, complement_partition_sound 13 4 (by decide) part_B13_4_bo part_B13_4_bo_valid, part_triv1_13_valid⟩
]

theorem world_record_A_26_4_10 :
    ∃ C : List Nat, IsValidCWC 26 4 10 C ∧ C.length = 222931 := by
  refine ⟨productCode 13 13 10 1 layers_A_26_4_10, ?_, ?_⟩
  · exact brouwer_etzion_sound 13 13 10 1 layers_A_26_4_10 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_26_4_10, part_triv1_13_sizes, compPartition_sizes 13 part_B13_4_bo, part_B13_4_bo_sizes, part_LS13_sizes, compPartition_sizes 13 part_P4W2_J13_6_K11_unif, part_P4W2_J13_6_K11_unif_sizes, part_B13_5_aty_sizes, dotLen]

def layers_A_26_4_12 : List (LayerSpec 12 14 12 0) := [
  ⟨0, 12, part_triv0_12, compPartition 14 part_K2_14, by decide, by decide, part_triv0_12_valid, complement_partition_sound 14 2 (by decide) part_K2_14 part_K2_14_valid⟩,
  ⟨2, 10, part_K2_12, compPartition 14 part_P4W3_J14_4_K11_B12_4b, by decide, by decide, part_K2_12_valid, complement_partition_sound 14 4 (by decide) part_P4W3_J14_4_K11_B12_4b part_P4W3_J14_4_K11_B12_4b_valid⟩,
  ⟨4, 8, part_B12_4_b, compPartition 14 part_P4W4_J14_6_K12_B12_4ad_r1, by decide, by decide, part_B12_4_b_valid, complement_partition_sound 14 6 (by decide) part_P4W4_J14_6_K12_B12_4ad_r1 part_P4W4_J14_6_K12_B12_4ad_r1_valid⟩,
  ⟨6, 6, part_B12_6_j, part_P4W4_J14_6_K9_B12_6j_r1, by decide, by decide, part_B12_6_j_valid, part_P4W4_J14_6_K9_B12_6j_r1_valid⟩,
  ⟨8, 4, compPartition 12 part_B12_4_ag, part_P4W3_J14_4_K11_B12_4b, by decide, by decide, complement_partition_sound 12 4 (by decide) part_B12_4_ag part_B12_4_ag_valid, part_P4W3_J14_4_K11_B12_4b_valid⟩,
  ⟨10, 2, compPartition 12 part_K2_12, part_K2_14, by decide, by decide, complement_partition_sound 12 2 (by decide) part_K2_12 part_K2_12_valid, part_K2_14_valid⟩,
  ⟨12, 0, compPartition 12 part_triv0_12, part_triv0_14, by decide, by decide, complement_partition_sound 12 0 (by decide) part_triv0_12 part_triv0_12_valid, part_triv0_14_valid⟩
]

theorem world_record_A_26_4_12 :
    ∃ C : List Nat, IsValidCWC 26 4 12 C ∧ C.length = 402916 := by
  refine ⟨productCode 12 14 12 0 layers_A_26_4_12, ?_, ?_⟩
  · exact brouwer_etzion_sound 12 14 12 0 layers_A_26_4_12 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_26_4_12, part_triv0_12_sizes, compPartition_sizes 14 part_K2_14, part_K2_14_sizes, part_K2_12_sizes, compPartition_sizes 14 part_P4W3_J14_4_K11_B12_4b, part_P4W3_J14_4_K11_B12_4b_sizes, part_B12_4_b_sizes, compPartition_sizes 14 part_P4W4_J14_6_K12_B12_4ad_r1, part_P4W4_J14_6_K12_B12_4ad_r1_sizes, part_B12_6_j_sizes, part_P4W4_J14_6_K9_B12_6j_r1_sizes, compPartition_sizes 12 part_B12_4_ag, part_B12_4_ag_sizes, compPartition_sizes 12 part_K2_12, compPartition_sizes 12 part_triv0_12, part_triv0_14_sizes, dotLen]

def layers_A_27_4_7 : List (LayerSpec 13 14 7 1) := [
  ⟨1, 6, part_triv1_13, part_B14_6_aqc, by decide, by decide, part_triv1_13_valid, part_B14_6_aqc_valid⟩,
  ⟨3, 4, part_LS13, part_P4W3_J14_4_K11_B12_4b, by decide, by decide, part_LS13_valid, part_P4W3_J14_4_K11_B12_4b_valid⟩,
  ⟨5, 2, part_B13_5_aqh, part_K2_14, by decide, by decide, part_B13_5_aqh_valid, part_K2_14_valid⟩,
  ⟨7, 0, compPartition 13 part_B13_6_ahp, part_triv0_14, by decide, by decide, complement_partition_sound 13 6 (by decide) part_B13_6_ahp part_B13_6_ahp_valid, part_triv0_14_valid⟩
]

theorem world_record_A_27_4_7 :
    ∃ C : List Nat, IsValidCWC 27 4 7 C ∧ C.length = 35926 := by
  refine ⟨productCode 13 14 7 1 layers_A_27_4_7, ?_, ?_⟩
  · exact brouwer_etzion_sound 13 14 7 1 layers_A_27_4_7 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_27_4_7, part_triv1_13_sizes, part_B14_6_aqc_sizes, part_LS13_sizes, part_P4W3_J14_4_K11_B12_4b_sizes, part_B13_5_aqh_sizes, part_K2_14_sizes, compPartition_sizes 13 part_B13_6_ahp, part_B13_6_ahp_sizes, part_triv0_14_sizes, dotLen]

def layers_A_27_4_9 : List (LayerSpec 13 14 9 1) := [
  ⟨1, 8, part_triv1_13, compPartition 14 part_B14_6_aqc, by decide, by decide, part_triv1_13_valid, complement_partition_sound 14 6 (by decide) part_B14_6_aqc part_B14_6_aqc_valid⟩,
  ⟨3, 6, part_LS13, part_P4W5_J14_6_K11_tilt_r1, by decide, by decide, part_LS13_valid, part_P4W5_J14_6_K11_tilt_r1_valid⟩,
  ⟨5, 4, part_B13_5_aty, part_B14_4_dh, by decide, by decide, part_B13_5_aty_valid, part_B14_4_dh_valid⟩,
  ⟨7, 2, compPartition 13 part_B13_6_ahp, part_K2_14, by decide, by decide, complement_partition_sound 13 6 (by decide) part_B13_6_ahp part_B13_6_ahp_valid, part_K2_14_valid⟩,
  ⟨9, 0, compPartition 13 part_B13_4_bo, part_triv0_14, by decide, by decide, complement_partition_sound 13 4 (by decide) part_B13_4_bo part_B13_4_bo_valid, part_triv0_14_valid⟩
]

theorem world_record_A_27_4_9 :
    ∃ C : List Nat, IsValidCWC 27 4 9 C ∧ C.length = 188847 := by
  refine ⟨productCode 13 14 9 1 layers_A_27_4_9, ?_, ?_⟩
  · exact brouwer_etzion_sound 13 14 9 1 layers_A_27_4_9 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_27_4_9, part_triv1_13_sizes, compPartition_sizes 14 part_B14_6_aqc, part_B14_6_aqc_sizes, part_LS13_sizes, part_P4W5_J14_6_K11_tilt_r1_sizes, part_B13_5_aty_sizes, part_B14_4_dh_sizes, compPartition_sizes 13 part_B13_6_ahp, part_B13_6_ahp_sizes, part_K2_14_sizes, compPartition_sizes 13 part_B13_4_bo, part_B13_4_bo_sizes, part_triv0_14_sizes, dotLen]

def layers_A_27_4_10 : List (LayerSpec 13 14 10 0) := [
  ⟨0, 10, part_triv0_13, compPartition 14 part_B14_4_dd, by decide, by decide, part_triv0_13_valid, complement_partition_sound 14 4 (by decide) part_B14_4_dd part_B14_4_dd_valid⟩,
  ⟨2, 8, part_K2_13, compPartition 14 part_B14_6_aqc, by decide, by decide, part_K2_13_valid, complement_partition_sound 14 6 (by decide) part_B14_6_aqc part_B14_6_aqc_valid⟩,
  ⟨4, 6, part_B13_4_bo, part_P4W4_J14_6_K13_B13_5aty_r2, by decide, by decide, part_B13_4_bo_valid, part_P4W4_J14_6_K13_B13_5aty_r2_valid⟩,
  ⟨6, 4, part_B13_6_zj, part_B14_4_dh, by decide, by decide, part_B13_6_zj_valid, part_B14_4_dh_valid⟩,
  ⟨8, 2, compPartition 13 part_B13_5_aqh, part_K2_14, by decide, by decide, complement_partition_sound 13 5 (by decide) part_B13_5_aqh part_B13_5_aqh_valid, part_K2_14_valid⟩,
  ⟨10, 0, compPartition 13 part_LS13, part_triv0_14, by decide, by decide, complement_partition_sound 13 3 (by decide) part_LS13 part_LS13_valid, part_triv0_14_valid⟩
]

theorem world_record_A_27_4_10 :
    ∃ C : List Nat, IsValidCWC 27 4 10 C ∧ C.length = 335012 := by
  refine ⟨productCode 13 14 10 0 layers_A_27_4_10, ?_, ?_⟩
  · exact brouwer_etzion_sound 13 14 10 0 layers_A_27_4_10 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_27_4_10, part_triv0_13_sizes, compPartition_sizes 14 part_B14_4_dd, part_B14_4_dd_sizes, part_K2_13_sizes, compPartition_sizes 14 part_B14_6_aqc, part_B14_6_aqc_sizes, part_B13_4_bo_sizes, part_P4W4_J14_6_K13_B13_5aty_r2_sizes, part_B13_6_zj_sizes, part_B14_4_dh_sizes, compPartition_sizes 13 part_B13_5_aqh, part_B13_5_aqh_sizes, part_K2_14_sizes, compPartition_sizes 13 part_LS13, part_LS13_sizes, part_triv0_14_sizes, dotLen]

def layers_A_27_4_11 : List (LayerSpec 13 14 11 1) := [
  ⟨1, 10, part_triv1_13, compPartition 14 part_B14_4_dt, by decide, by decide, part_triv1_13_valid, complement_partition_sound 14 4 (by decide) part_B14_4_dt part_B14_4_dt_valid⟩,
  ⟨3, 8, part_LS13, compPartition 14 part_P4W5_J14_6_K11_tilt_r1, by decide, by decide, part_LS13_valid, complement_partition_sound 14 6 (by decide) part_P4W5_J14_6_K11_tilt_r1 part_P4W5_J14_6_K11_tilt_r1_valid⟩,
  ⟨5, 6, part_B13_5_aty, part_P4W4_J14_6_K13_B13_5aty_r2, by decide, by decide, part_B13_5_aty_valid, part_P4W4_J14_6_K13_B13_5aty_r2_valid⟩,
  ⟨7, 4, compPartition 13 part_B13_6_zj, part_B14_4_dh, by decide, by decide, complement_partition_sound 13 6 (by decide) part_B13_6_zj part_B13_6_zj_valid, part_B14_4_dh_valid⟩,
  ⟨9, 2, compPartition 13 part_B13_4_bo, part_K2_14, by decide, by decide, complement_partition_sound 13 4 (by decide) part_B13_4_bo part_B13_4_bo_valid, part_K2_14_valid⟩,
  ⟨11, 0, compPartition 13 part_K2_13, part_triv0_14, by decide, by decide, complement_partition_sound 13 2 (by decide) part_K2_13 part_K2_13_valid, part_triv0_14_valid⟩
]

theorem world_record_A_27_4_11 :
    ∃ C : List Nat, IsValidCWC 27 4 11 C ∧ C.length = 518518 := by
  refine ⟨productCode 13 14 11 1 layers_A_27_4_11, ?_, ?_⟩
  · exact brouwer_etzion_sound 13 14 11 1 layers_A_27_4_11 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_27_4_11, part_triv1_13_sizes, compPartition_sizes 14 part_B14_4_dt, part_B14_4_dt_sizes, part_LS13_sizes, compPartition_sizes 14 part_P4W5_J14_6_K11_tilt_r1, part_P4W5_J14_6_K11_tilt_r1_sizes, part_B13_5_aty_sizes, part_P4W4_J14_6_K13_B13_5aty_r2_sizes, compPartition_sizes 13 part_B13_6_zj, part_B13_6_zj_sizes, part_B14_4_dh_sizes, compPartition_sizes 13 part_B13_4_bo, part_B13_4_bo_sizes, part_K2_14_sizes, compPartition_sizes 13 part_K2_13, part_K2_13_sizes, part_triv0_14_sizes, dotLen]

def layers_A_27_4_12 : List (LayerSpec 13 14 12 0) := [
  ⟨0, 12, part_triv0_13, compPartition 14 part_K2_14, by decide, by decide, part_triv0_13_valid, complement_partition_sound 14 2 (by decide) part_K2_14 part_K2_14_valid⟩,
  ⟨2, 10, part_K2_13, compPartition 14 part_B14_4_dt, by decide, by decide, part_K2_13_valid, complement_partition_sound 14 4 (by decide) part_B14_4_dt part_B14_4_dt_valid⟩,
  ⟨4, 8, part_B13_4_bo, compPartition 14 part_P4W4_J14_6_K13_B13_5aty_r2, by decide, by decide, part_B13_4_bo_valid, complement_partition_sound 14 6 (by decide) part_P4W4_J14_6_K13_B13_5aty_r2 part_P4W4_J14_6_K13_B13_5aty_r2_valid⟩,
  ⟨6, 6, part_B13_6_ahp, part_P4W2_J14_6_K13_B13_6ahp, by decide, by decide, part_B13_6_ahp_valid, part_P4W2_J14_6_K13_B13_6ahp_valid⟩,
  ⟨8, 4, compPartition 13 part_B13_5_aty, part_B14_4_dh, by decide, by decide, complement_partition_sound 13 5 (by decide) part_B13_5_aty part_B13_5_aty_valid, part_B14_4_dh_valid⟩,
  ⟨10, 2, compPartition 13 part_LS13, part_K2_14, by decide, by decide, complement_partition_sound 13 3 (by decide) part_LS13 part_LS13_valid, part_K2_14_valid⟩,
  ⟨12, 0, compPartition 13 part_triv1_13, part_triv0_14, by decide, by decide, complement_partition_sound 13 1 (by decide) part_triv1_13 part_triv1_13_valid, part_triv0_14_valid⟩
]

theorem world_record_A_27_4_12 :
    ∃ C : List Nat, IsValidCWC 27 4 12 C ∧ C.length = 686466 := by
  refine ⟨productCode 13 14 12 0 layers_A_27_4_12, ?_, ?_⟩
  · exact brouwer_etzion_sound 13 14 12 0 layers_A_27_4_12 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_27_4_12, part_triv0_13_sizes, compPartition_sizes 14 part_K2_14, part_K2_14_sizes, part_K2_13_sizes, compPartition_sizes 14 part_B14_4_dt, part_B14_4_dt_sizes, part_B13_4_bo_sizes, compPartition_sizes 14 part_P4W4_J14_6_K13_B13_5aty_r2, part_P4W4_J14_6_K13_B13_5aty_r2_sizes, part_B13_6_ahp_sizes, part_P4W2_J14_6_K13_B13_6ahp_sizes, compPartition_sizes 13 part_B13_5_aty, part_B13_5_aty_sizes, part_B14_4_dh_sizes, compPartition_sizes 13 part_LS13, part_LS13_sizes, compPartition_sizes 13 part_triv1_13, part_triv1_13_sizes, part_triv0_14_sizes, dotLen]

def layers_A_27_4_13 : List (LayerSpec 13 14 13 1) := [
  ⟨1, 12, part_triv1_13, compPartition 14 part_K2_14, by decide, by decide, part_triv1_13_valid, complement_partition_sound 14 2 (by decide) part_K2_14 part_K2_14_valid⟩,
  ⟨3, 10, part_LS13, compPartition 14 part_P4W3_J14_4_K11_B12_4b, by decide, by decide, part_LS13_valid, complement_partition_sound 14 4 (by decide) part_P4W3_J14_4_K11_B12_4b part_P4W3_J14_4_K11_B12_4b_valid⟩,
  ⟨5, 8, part_B13_5_aty, compPartition 14 part_P4W4_J14_6_K13_B13_5aty_r2, by decide, by decide, part_B13_5_aty_valid, complement_partition_sound 14 6 (by decide) part_P4W4_J14_6_K13_B13_5aty_r2 part_P4W4_J14_6_K13_B13_5aty_r2_valid⟩,
  ⟨7, 6, compPartition 13 part_B13_6_ahp, part_P4W2_J14_6_K13_B13_6ahp, by decide, by decide, complement_partition_sound 13 6 (by decide) part_B13_6_ahp part_B13_6_ahp_valid, part_P4W2_J14_6_K13_B13_6ahp_valid⟩,
  ⟨9, 4, compPartition 13 part_B13_4_bo, part_B14_4_dh, by decide, by decide, complement_partition_sound 13 4 (by decide) part_B13_4_bo part_B13_4_bo_valid, part_B14_4_dh_valid⟩,
  ⟨11, 2, compPartition 13 part_K2_13, part_K2_14, by decide, by decide, complement_partition_sound 13 2 (by decide) part_K2_13 part_K2_13_valid, part_K2_14_valid⟩,
  ⟨13, 0, compPartition 13 part_triv0_13, part_triv0_14, by decide, by decide, complement_partition_sound 13 0 (by decide) part_triv0_13 part_triv0_13_valid, part_triv0_14_valid⟩
]

theorem world_record_A_27_4_13 :
    ∃ C : List Nat, IsValidCWC 27 4 13 C ∧ C.length = 791880 := by
  refine ⟨productCode 13 14 13 1 layers_A_27_4_13, ?_, ?_⟩
  · exact brouwer_etzion_sound 13 14 13 1 layers_A_27_4_13 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_27_4_13, part_triv1_13_sizes, compPartition_sizes 14 part_K2_14, part_K2_14_sizes, part_LS13_sizes, compPartition_sizes 14 part_P4W3_J14_4_K11_B12_4b, part_P4W3_J14_4_K11_B12_4b_sizes, part_B13_5_aty_sizes, compPartition_sizes 14 part_P4W4_J14_6_K13_B13_5aty_r2, part_P4W4_J14_6_K13_B13_5aty_r2_sizes, compPartition_sizes 13 part_B13_6_ahp, part_B13_6_ahp_sizes, part_P4W2_J14_6_K13_B13_6ahp_sizes, compPartition_sizes 13 part_B13_4_bo, part_B13_4_bo_sizes, part_B14_4_dh_sizes, compPartition_sizes 13 part_K2_13, part_K2_13_sizes, compPartition_sizes 13 part_triv0_13, part_triv0_13_sizes, part_triv0_14_sizes, dotLen]

def layers_A_28_4_7 : List (LayerSpec 14 14 7 0) := [
  ⟨0, 7, part_triv0_14, part_B14_7_ajr, by decide, by decide, part_triv0_14_valid, part_B14_7_ajr_valid⟩,
  ⟨2, 5, part_K2_14, part_P4W4_J14_5_K13_unif_r1, by decide, by decide, part_K2_14_valid, part_P4W4_J14_5_K13_unif_r1_valid⟩,
  ⟨4, 3, part_B14_4_dt, part_LS15m1, by decide, by decide, part_B14_4_dt_valid, part_LS15m1_valid⟩,
  ⟨6, 1, part_B14_6_agn, part_triv1_14, by decide, by decide, part_B14_6_agn_valid, part_triv1_14_valid⟩
]

theorem world_record_A_28_4_7 :
    ∃ C : List Nat, IsValidCWC 28 4 7 C ∧ C.length = 44936 := by
  refine ⟨productCode 14 14 7 0 layers_A_28_4_7, ?_, ?_⟩
  · exact brouwer_etzion_sound 14 14 7 0 layers_A_28_4_7 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_28_4_7, part_triv0_14_sizes, part_B14_7_ajr_sizes, part_K2_14_sizes, part_P4W4_J14_5_K13_unif_r1_sizes, part_B14_4_dt_sizes, part_LS15m1_sizes, part_B14_6_agn_sizes, part_triv1_14_sizes, dotLen]

def layers_A_28_4_9 : List (LayerSpec 14 14 9 0) := [
  ⟨0, 9, part_triv0_14, compPartition 14 part_B14_5_ahx, by decide, by decide, part_triv0_14_valid, complement_partition_sound 14 5 (by decide) part_B14_5_ahx part_B14_5_ahx_valid⟩,
  ⟨2, 7, part_K2_14, part_B14_7_avx, by decide, by decide, part_K2_14_valid, part_B14_7_avx_valid⟩,
  ⟨4, 5, part_B14_4_eu, part_P4W4_J14_5_K13_B14_4eu_r1, by decide, by decide, part_B14_4_eu_valid, part_P4W4_J14_5_K13_B14_4eu_r1_valid⟩,
  ⟨6, 3, part_B14_6_aqc, part_LS15m1, by decide, by decide, part_B14_6_aqc_valid, part_LS15m1_valid⟩,
  ⟨8, 1, compPartition 14 part_B14_6_agn, part_triv1_14, by decide, by decide, complement_partition_sound 14 6 (by decide) part_B14_6_agn part_B14_6_agn_valid, part_triv1_14_valid⟩
]

theorem world_record_A_28_4_9 :
    ∃ C : List Nat, IsValidCWC 28 4 9 C ∧ C.length = 263093 := by
  refine ⟨productCode 14 14 9 0 layers_A_28_4_9, ?_, ?_⟩
  · exact brouwer_etzion_sound 14 14 9 0 layers_A_28_4_9 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_28_4_9, part_triv0_14_sizes, compPartition_sizes 14 part_B14_5_ahx, part_B14_5_ahx_sizes, part_K2_14_sizes, part_B14_7_avx_sizes, part_B14_4_eu_sizes, part_P4W4_J14_5_K13_B14_4eu_r1_sizes, part_B14_6_aqc_sizes, part_LS15m1_sizes, compPartition_sizes 14 part_B14_6_agn, part_B14_6_agn_sizes, part_triv1_14_sizes, dotLen]

def layers_A_28_4_10 : List (LayerSpec 14 14 10 0) := [
  ⟨0, 10, part_triv0_14, compPartition 14 part_B14_4_dd, by decide, by decide, part_triv0_14_valid, complement_partition_sound 14 4 (by decide) part_B14_4_dd part_B14_4_dd_valid⟩,
  ⟨2, 8, part_K2_14, compPartition 14 part_B14_6_aqc, by decide, by decide, part_K2_14_valid, complement_partition_sound 14 6 (by decide) part_B14_6_aqc part_B14_6_aqc_valid⟩,
  ⟨4, 6, part_B14_4_eu, part_P4W2_J14_6_K13_B13_6ahp, by decide, by decide, part_B14_4_eu_valid, part_P4W2_J14_6_K13_B13_6ahp_valid⟩,
  ⟨6, 4, part_P4W2_J14_6_K13_B13_6ahp, part_B14_4_eu, by decide, by decide, part_P4W2_J14_6_K13_B13_6ahp_valid, part_B14_4_eu_valid⟩,
  ⟨8, 2, compPartition 14 part_B14_6_aqc, part_K2_14, by decide, by decide, complement_partition_sound 14 6 (by decide) part_B14_6_aqc part_B14_6_aqc_valid, part_K2_14_valid⟩,
  ⟨10, 0, compPartition 14 part_B14_4_dd, part_triv0_14, by decide, by decide, complement_partition_sound 14 4 (by decide) part_B14_4_dd part_B14_4_dd_valid, part_triv0_14_valid⟩
]

theorem world_record_A_28_4_10 :
    ∃ C : List Nat, IsValidCWC 28 4 10 C ∧ C.length = 509180 := by
  refine ⟨productCode 14 14 10 0 layers_A_28_4_10, ?_, ?_⟩
  · exact brouwer_etzion_sound 14 14 10 0 layers_A_28_4_10 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_28_4_10, part_triv0_14_sizes, compPartition_sizes 14 part_B14_4_dd, part_B14_4_dd_sizes, part_K2_14_sizes, compPartition_sizes 14 part_B14_6_aqc, part_B14_6_aqc_sizes, part_B14_4_eu_sizes, part_P4W2_J14_6_K13_B13_6ahp_sizes, dotLen]

def layers_A_28_4_12 : List (LayerSpec 14 14 12 0) := [
  ⟨0, 12, part_triv0_14, compPartition 14 part_K2_14, by decide, by decide, part_triv0_14_valid, complement_partition_sound 14 2 (by decide) part_K2_14 part_K2_14_valid⟩,
  ⟨2, 10, part_K2_14, compPartition 14 part_B14_4_dt, by decide, by decide, part_K2_14_valid, complement_partition_sound 14 4 (by decide) part_B14_4_dt part_B14_4_dt_valid⟩,
  ⟨4, 8, part_B14_4_eu, compPartition 14 part_P4W2_J14_6_K13_B13_6ahp, by decide, by decide, part_B14_4_eu_valid, complement_partition_sound 14 6 (by decide) part_P4W2_J14_6_K13_B13_6ahp part_P4W2_J14_6_K13_B13_6ahp_valid⟩,
  ⟨6, 6, part_B14_6_aau, part_B14_6_aau, by decide, by decide, part_B14_6_aau_valid, part_B14_6_aau_valid⟩,
  ⟨8, 4, compPartition 14 part_P4W2_J14_6_K13_B13_6ahp, part_B14_4_eu, by decide, by decide, complement_partition_sound 14 6 (by decide) part_P4W2_J14_6_K13_B13_6ahp part_P4W2_J14_6_K13_B13_6ahp_valid, part_B14_4_eu_valid⟩,
  ⟨10, 2, compPartition 14 part_B14_4_dt, part_K2_14, by decide, by decide, complement_partition_sound 14 4 (by decide) part_B14_4_dt part_B14_4_dt_valid, part_K2_14_valid⟩,
  ⟨12, 0, compPartition 14 part_K2_14, part_triv0_14, by decide, by decide, complement_partition_sound 14 2 (by decide) part_K2_14 part_K2_14_valid, part_triv0_14_valid⟩
]

theorem world_record_A_28_4_12 :
    ∃ C : List Nat, IsValidCWC 28 4 12 C ∧ C.length = 1168137 := by
  refine ⟨productCode 14 14 12 0 layers_A_28_4_12, ?_, ?_⟩
  · exact brouwer_etzion_sound 14 14 12 0 layers_A_28_4_12 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_28_4_12, part_triv0_14_sizes, compPartition_sizes 14 part_K2_14, part_K2_14_sizes, compPartition_sizes 14 part_B14_4_dt, part_B14_4_dt_sizes, part_B14_4_eu_sizes, compPartition_sizes 14 part_P4W2_J14_6_K13_B13_6ahp, part_P4W2_J14_6_K13_B13_6ahp_sizes, part_B14_6_aau_sizes, dotLen]

def layers_A_28_4_13 : List (LayerSpec 14 14 13 0) := [
  ⟨0, 13, part_triv0_14, compPartition 14 part_triv1_14, by decide, by decide, part_triv0_14_valid, complement_partition_sound 14 1 (by decide) part_triv1_14 part_triv1_14_valid⟩,
  ⟨2, 11, part_K2_14, compPartition 14 part_LS15m1, by decide, by decide, part_K2_14_valid, complement_partition_sound 14 3 (by decide) part_LS15m1 part_LS15m1_valid⟩,
  ⟨4, 9, part_B14_4_eu, compPartition 14 part_P4W4_J14_5_K13_B14_4eu_r1, by decide, by decide, part_B14_4_eu_valid, complement_partition_sound 14 5 (by decide) part_P4W4_J14_5_K13_B14_4eu_r1 part_P4W4_J14_5_K13_B14_4eu_r1_valid⟩,
  ⟨6, 7, part_B14_6_aau, part_B14_7_bda, by decide, by decide, part_B14_6_aau_valid, part_B14_7_bda_valid⟩,
  ⟨8, 5, compPartition 14 part_B14_6_aau, part_B14_5_aum, by decide, by decide, complement_partition_sound 14 6 (by decide) part_B14_6_aau part_B14_6_aau_valid, part_B14_5_aum_valid⟩,
  ⟨10, 3, compPartition 14 part_B14_4_dt, part_LS15m1, by decide, by decide, complement_partition_sound 14 4 (by decide) part_B14_4_dt part_B14_4_dt_valid, part_LS15m1_valid⟩,
  ⟨12, 1, compPartition 14 part_K2_14, part_triv1_14, by decide, by decide, complement_partition_sound 14 2 (by decide) part_K2_14 part_K2_14_valid, part_triv1_14_valid⟩
]

theorem world_record_A_28_4_13 :
    ∃ C : List Nat, IsValidCWC 28 4 13 C ∧ C.length = 1421005 := by
  refine ⟨productCode 14 14 13 0 layers_A_28_4_13, ?_, ?_⟩
  · exact brouwer_etzion_sound 14 14 13 0 layers_A_28_4_13 (by decide)
  · rw [productCode_len]
    simp only [productSize, layers_A_28_4_13, part_triv0_14_sizes, compPartition_sizes 14 part_triv1_14, part_triv1_14_sizes, part_K2_14_sizes, compPartition_sizes 14 part_LS15m1, part_LS15m1_sizes, part_B14_4_eu_sizes, compPartition_sizes 14 part_P4W4_J14_5_K13_B14_4eu_r1, part_P4W4_J14_5_K13_B14_4eu_r1_sizes, part_B14_6_aau_sizes, part_B14_7_bda_sizes, compPartition_sizes 14 part_B14_6_aau, part_B14_5_aum_sizes, compPartition_sizes 14 part_B14_4_dt, part_B14_4_dt_sizes, compPartition_sizes 14 part_K2_14, dotLen]


-- 6 Broken-Model Negative Controls (must be refuted by the exact same definitions!)
theorem neg_ctrl_d4_duplicate_word : ¬ IsValidCWC 12 4 4 [0xf, 0xf] := by
  intro h; have hnd := h.1; simp at hnd

theorem neg_ctrl_d4_wrong_weight : ¬ IsValidCWC 12 4 4 [0x7] := by
  intro h
  have hw := (h.2.1 0x7 (by simp)).2
  have : weightN 12 0x7 = 3 := by decide
  omega

theorem neg_ctrl_d4_distance_two : ¬ IsValidCWC 12 4 4 [0x0f, 0x17] := by
  intro h
  have hd := h.2.2 0x0f (by simp) 0x17 (by simp) (by decide)
  have : hammingDistN 12 0x0f 0x17 = 2 := by decide
  omega

theorem neg_ctrl_d4_out_of_range : ¬ IsValidCWC 12 4 4 [0x1007] := by
  intro h
  have hlt := (h.2.1 0x1007 (by simp)).1
  have : ¬ (0x1007 < 2 ^ 12) := by decide
  exact this hlt

theorem neg_ctrl_d4_overlapping_partition : ¬ IsValidPartition 12 4 [[0xf], [0xf]] := by
  intro h
  have hdisj := h.2 0 1 (by simp) (by simp) (by decide) 0xf (by simp) 0xf (by simp)
  exact hdisj rfl

theorem neg_ctrl_d4_mixed_parity_layers :
    ¬ IsValidCWC 6 4 3 [catWord 3 0x1 0x3, catWord 3 0x3 0x1] := by
  intro h
  have hd := h.2.2 (catWord 3 0x1 0x3) (by simp) (catWord 3 0x3 0x1) (by simp) (by decide)
  have : hammingDistN 6 (catWord 3 0x1 0x3) (catWord 3 0x3 0x1) = 2 := by decide
  omega

end BrouwerCwcD4

#print axioms BrouwerCwcD4.checkPart_sound
#print axioms BrouwerCwcD4.complement_partition_sound
#print axioms BrouwerCwcD4.brouwer_etzion_sound
#print axioms BrouwerCwcD4.world_record_A_25_4_9
#print axioms BrouwerCwcD4.world_record_A_25_4_10
#print axioms BrouwerCwcD4.world_record_A_25_4_11
#print axioms BrouwerCwcD4.world_record_A_26_4_9
#print axioms BrouwerCwcD4.world_record_A_26_4_10
#print axioms BrouwerCwcD4.world_record_A_26_4_12
#print axioms BrouwerCwcD4.world_record_A_27_4_7
#print axioms BrouwerCwcD4.world_record_A_27_4_9
#print axioms BrouwerCwcD4.world_record_A_27_4_10
#print axioms BrouwerCwcD4.world_record_A_27_4_11
#print axioms BrouwerCwcD4.world_record_A_27_4_12
#print axioms BrouwerCwcD4.world_record_A_27_4_13
#print axioms BrouwerCwcD4.world_record_A_28_4_7
#print axioms BrouwerCwcD4.world_record_A_28_4_9
#print axioms BrouwerCwcD4.world_record_A_28_4_10
#print axioms BrouwerCwcD4.world_record_A_28_4_12
#print axioms BrouwerCwcD4.world_record_A_28_4_13
#print axioms BrouwerCwcD4.neg_ctrl_d4_duplicate_word
#print axioms BrouwerCwcD4.neg_ctrl_d4_wrong_weight
#print axioms BrouwerCwcD4.neg_ctrl_d4_distance_two
#print axioms BrouwerCwcD4.neg_ctrl_d4_out_of_range
#print axioms BrouwerCwcD4.neg_ctrl_d4_overlapping_partition
#print axioms BrouwerCwcD4.neg_ctrl_d4_mixed_parity_layers
