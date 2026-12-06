/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_R28_Blocks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
theorem BrouwerCwcMultiD_R28_C_4_8 : checkCross 8 BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B4 = true := rfl
theorem BrouwerCwcMultiD_R28_C_3_4 : checkCross 8 BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B3 = true := rfl
theorem BrouwerCwcMultiD_R28_C_1_7 : checkCross 8 BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B1 = true := rfl
theorem BrouwerCwcMultiD_R28_C_0_6 : checkCross 8 BrouwerCwcMultiD_R28_B6 BrouwerCwcMultiD_R28_B0 = true := rfl
theorem BrouwerCwcMultiD_R28_C_6_9 : checkCross 8 BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B6 = true := rfl
theorem BrouwerCwcMultiD_R28_C_2_9 : checkCross 8 BrouwerCwcMultiD_R28_B9 BrouwerCwcMultiD_R28_B2 = true := rfl
theorem BrouwerCwcMultiD_R28_P_0 : checkPairs 8 BrouwerCwcMultiD_R28_B0 = true := rfl
end BrouwerCwcMultiD
