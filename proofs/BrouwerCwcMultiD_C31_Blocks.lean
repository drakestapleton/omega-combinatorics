/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_C31_Data
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
def BrouwerCwcMultiD_C31_B0 : List Nat := (code_A_31_10_14.drop 0).take 128
def BrouwerCwcMultiD_C31_B1 : List Nat := (code_A_31_10_14.drop 128).take 128
def BrouwerCwcMultiD_C31_B2 : List Nat := (code_A_31_10_14.drop 256).take 128
def BrouwerCwcMultiD_C31_B3 : List Nat := (code_A_31_10_14.drop 384).take 128
def BrouwerCwcMultiD_C31_B4 : List Nat := (code_A_31_10_14.drop 512).take 128
def BrouwerCwcMultiD_C31_B5 : List Nat := (code_A_31_10_14.drop 640).take 128
def BrouwerCwcMultiD_C31_B6 : List Nat := (code_A_31_10_14.drop 768).take 128
def BrouwerCwcMultiD_C31_B7 : List Nat := (code_A_31_10_14.drop 896).take 128
def BrouwerCwcMultiD_C31_B8 : List Nat := (code_A_31_10_14.drop 1024).take 128
def BrouwerCwcMultiD_C31_B9 : List Nat := (code_A_31_10_14.drop 1152).take 128
def BrouwerCwcMultiD_C31_B10 : List Nat := (code_A_31_10_14.drop 1280).take 128
def BrouwerCwcMultiD_C31_B11 : List Nat := (code_A_31_10_14.drop 1408).take 128
def BrouwerCwcMultiD_C31_B12 : List Nat := (code_A_31_10_14.drop 1536).take 128
def BrouwerCwcMultiD_C31_B13 : List Nat := (code_A_31_10_14.drop 1664).take 117
theorem BrouwerCwcMultiD_C31_eq_blocks : code_A_31_10_14 = BrouwerCwcMultiD_C31_B0 ++ BrouwerCwcMultiD_C31_B1 ++ BrouwerCwcMultiD_C31_B2 ++ BrouwerCwcMultiD_C31_B3 ++ BrouwerCwcMultiD_C31_B4 ++ BrouwerCwcMultiD_C31_B5 ++ BrouwerCwcMultiD_C31_B6 ++ BrouwerCwcMultiD_C31_B7 ++ BrouwerCwcMultiD_C31_B8 ++ BrouwerCwcMultiD_C31_B9 ++ BrouwerCwcMultiD_C31_B10 ++ BrouwerCwcMultiD_C31_B11 ++ BrouwerCwcMultiD_C31_B12 ++ BrouwerCwcMultiD_C31_B13 := rfl
end BrouwerCwcMultiD
