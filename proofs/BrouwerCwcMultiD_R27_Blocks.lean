/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_C27_Data
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
def BrouwerCwcMultiD_R27_B0 : List Nat := (words27R.drop 0).take 166
def BrouwerCwcMultiD_R27_B1 : List Nat := (words27R.drop 166).take 166
def BrouwerCwcMultiD_R27_B2 : List Nat := (words27R.drop 332).take 166
def BrouwerCwcMultiD_R27_B3 : List Nat := (words27R.drop 498).take 166
def BrouwerCwcMultiD_R27_B4 : List Nat := (words27R.drop 664).take 166
def BrouwerCwcMultiD_R27_B5 : List Nat := (words27R.drop 830).take 166
def BrouwerCwcMultiD_R27_B6 : List Nat := (words27R.drop 996).take 166
def BrouwerCwcMultiD_R27_B7 : List Nat := (words27R.drop 1162).take 161
theorem BrouwerCwcMultiD_R27_eq_blocks : words27R = BrouwerCwcMultiD_R27_B0 ++ BrouwerCwcMultiD_R27_B1 ++ BrouwerCwcMultiD_R27_B2 ++ BrouwerCwcMultiD_R27_B3 ++ BrouwerCwcMultiD_R27_B4 ++ BrouwerCwcMultiD_R27_B5 ++ BrouwerCwcMultiD_R27_B6 ++ BrouwerCwcMultiD_R27_B7 := rfl
end BrouwerCwcMultiD
