/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_C30_Data
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
def BrouwerCwcMultiD_C30_B0 : List Nat := (code_A_30_10_15.drop 0).take 127
def BrouwerCwcMultiD_C30_B1 : List Nat := (code_A_30_10_15.drop 127).take 127
def BrouwerCwcMultiD_C30_B2 : List Nat := (code_A_30_10_15.drop 254).take 127
def BrouwerCwcMultiD_C30_B3 : List Nat := (code_A_30_10_15.drop 381).take 127
def BrouwerCwcMultiD_C30_B4 : List Nat := (code_A_30_10_15.drop 508).take 127
def BrouwerCwcMultiD_C30_B5 : List Nat := (code_A_30_10_15.drop 635).take 127
def BrouwerCwcMultiD_C30_B6 : List Nat := (code_A_30_10_15.drop 762).take 127
def BrouwerCwcMultiD_C30_B7 : List Nat := (code_A_30_10_15.drop 889).take 127
def BrouwerCwcMultiD_C30_B8 : List Nat := (code_A_30_10_15.drop 1016).take 127
def BrouwerCwcMultiD_C30_B9 : List Nat := (code_A_30_10_15.drop 1143).take 127
def BrouwerCwcMultiD_C30_B10 : List Nat := (code_A_30_10_15.drop 1270).take 127
def BrouwerCwcMultiD_C30_B11 : List Nat := (code_A_30_10_15.drop 1397).take 126
theorem BrouwerCwcMultiD_C30_eq_blocks : code_A_30_10_15 = BrouwerCwcMultiD_C30_B0 ++ BrouwerCwcMultiD_C30_B1 ++ BrouwerCwcMultiD_C30_B2 ++ BrouwerCwcMultiD_C30_B3 ++ BrouwerCwcMultiD_C30_B4 ++ BrouwerCwcMultiD_C30_B5 ++ BrouwerCwcMultiD_C30_B6 ++ BrouwerCwcMultiD_C30_B7 ++ BrouwerCwcMultiD_C30_B8 ++ BrouwerCwcMultiD_C30_B9 ++ BrouwerCwcMultiD_C30_B10 ++ BrouwerCwcMultiD_C30_B11 := rfl
end BrouwerCwcMultiD
