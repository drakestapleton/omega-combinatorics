/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_R28_Blocks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
theorem BrouwerCwcMultiD_R28_C_6_8 : checkCross 8 BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B6 = true := rfl
theorem BrouwerCwcMultiD_R28_C_4_5 : checkCross 8 BrouwerCwcMultiD_R28_B5 BrouwerCwcMultiD_R28_B4 = true := rfl
theorem BrouwerCwcMultiD_R28_C_2_6 : checkCross 8 BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B2 = true := rfl
theorem BrouwerCwcMultiD_R28_C_1_4 : checkCross 8 BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B1 = true := rfl
theorem BrouwerCwcMultiD_R28_C_0_3 : checkCross 8 BrouwerCwcMultiD_R28_B3 BrouwerCwcMultiD_R28_B0 = true := rfl
theorem BrouwerCwcMultiD_R28_P_8 : checkPairs 8 BrouwerCwcMultiD_R28_B8 = true := rfl
theorem BrouwerCwcMultiD_R28_P_5 : checkPairs 8 BrouwerCwcMultiD_R28_B5 = true := rfl
end BrouwerCwcMultiD
