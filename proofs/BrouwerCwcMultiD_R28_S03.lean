/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_R28_Blocks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
theorem BrouwerCwcMultiD_R28_C_5_8 : checkCross 8 BrouwerCwcMultiD_R28_B8 BrouwerCwcMultiD_R28_B5 = true := rfl
theorem BrouwerCwcMultiD_R28_C_3_7 : checkCross 8 BrouwerCwcMultiD_R28_B7 BrouwerCwcMultiD_R28_B3 = true := rfl
theorem BrouwerCwcMultiD_R28_C_2_4 : checkCross 8 BrouwerCwcMultiD_R28_B4 BrouwerCwcMultiD_R28_B2 = true := rfl
theorem BrouwerCwcMultiD_R28_C_1_2 : checkCross 8 BrouwerCwcMultiD_R28_B2 BrouwerCwcMultiD_R28_B1 = true := rfl
theorem BrouwerCwcMultiD_R28_C_0_1 : checkCross 8 BrouwerCwcMultiD_R28_B1 BrouwerCwcMultiD_R28_B0 = true := rfl
theorem BrouwerCwcMultiD_R28_P_6 : checkPairs 8 BrouwerCwcMultiD_R28_B6 = true := rfl
theorem BrouwerCwcMultiD_R28_P_3 : checkPairs 8 BrouwerCwcMultiD_R28_B3 = true := rfl
end BrouwerCwcMultiD
