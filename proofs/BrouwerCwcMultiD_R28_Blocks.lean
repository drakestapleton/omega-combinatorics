/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_C28_Data
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
def BrouwerCwcMultiD_R28_B0 : List Nat := (words28R.drop 0).take 129
def BrouwerCwcMultiD_R28_B1 : List Nat := (words28R.drop 129).take 129
def BrouwerCwcMultiD_R28_B2 : List Nat := (words28R.drop 258).take 129
def BrouwerCwcMultiD_R28_B3 : List Nat := (words28R.drop 387).take 129
def BrouwerCwcMultiD_R28_B4 : List Nat := (words28R.drop 516).take 129
def BrouwerCwcMultiD_R28_B5 : List Nat := (words28R.drop 645).take 129
def BrouwerCwcMultiD_R28_B6 : List Nat := (words28R.drop 774).take 129
def BrouwerCwcMultiD_R28_B7 : List Nat := (words28R.drop 903).take 129
def BrouwerCwcMultiD_R28_B8 : List Nat := (words28R.drop 1032).take 129
def BrouwerCwcMultiD_R28_B9 : List Nat := (words28R.drop 1161).take 126
theorem BrouwerCwcMultiD_R28_eq_blocks : words28R = BrouwerCwcMultiD_R28_B0 ++ BrouwerCwcMultiD_R28_B1 ++ BrouwerCwcMultiD_R28_B2 ++ BrouwerCwcMultiD_R28_B3 ++ BrouwerCwcMultiD_R28_B4 ++ BrouwerCwcMultiD_R28_B5 ++ BrouwerCwcMultiD_R28_B6 ++ BrouwerCwcMultiD_R28_B7 ++ BrouwerCwcMultiD_R28_B8 ++ BrouwerCwcMultiD_R28_B9 := rfl
end BrouwerCwcMultiD
