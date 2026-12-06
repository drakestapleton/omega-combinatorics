/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_R27_Blocks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
theorem BrouwerCwcMultiD_R27_C_3_5 : checkCross 8 BrouwerCwcMultiD_R27_B5 BrouwerCwcMultiD_R27_B3 = true := rfl
theorem BrouwerCwcMultiD_R27_C_1_6 : checkCross 8 BrouwerCwcMultiD_R27_B6 BrouwerCwcMultiD_R27_B1 = true := rfl
theorem BrouwerCwcMultiD_R27_C_0_5 : checkCross 8 BrouwerCwcMultiD_R27_B5 BrouwerCwcMultiD_R27_B0 = true := rfl
theorem BrouwerCwcMultiD_R27_C_5_7 : checkCross 8 BrouwerCwcMultiD_R27_B7 BrouwerCwcMultiD_R27_B5 = true := rfl
theorem BrouwerCwcMultiD_R27_C_2_7 : checkCross 8 BrouwerCwcMultiD_R27_B7 BrouwerCwcMultiD_R27_B2 = true := rfl
theorem BrouwerCwcMultiD_R27_P_1 : checkPairs 8 BrouwerCwcMultiD_R27_B1 = true := rfl
end BrouwerCwcMultiD
