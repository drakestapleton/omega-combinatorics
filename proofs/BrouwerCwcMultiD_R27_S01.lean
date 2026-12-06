/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_R27_Blocks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
theorem BrouwerCwcMultiD_R27_C_4_6 : checkCross 8 BrouwerCwcMultiD_R27_B6 BrouwerCwcMultiD_R27_B4 = true := rfl
theorem BrouwerCwcMultiD_R27_C_2_5 : checkCross 8 BrouwerCwcMultiD_R27_B5 BrouwerCwcMultiD_R27_B2 = true := rfl
theorem BrouwerCwcMultiD_R27_C_1_3 : checkCross 8 BrouwerCwcMultiD_R27_B3 BrouwerCwcMultiD_R27_B1 = true := rfl
theorem BrouwerCwcMultiD_R27_C_0_2 : checkCross 8 BrouwerCwcMultiD_R27_B2 BrouwerCwcMultiD_R27_B0 = true := rfl
theorem BrouwerCwcMultiD_R27_P_6 : checkPairs 8 BrouwerCwcMultiD_R27_B6 = true := rfl
theorem BrouwerCwcMultiD_R27_P_4 : checkPairs 8 BrouwerCwcMultiD_R27_B4 = true := rfl
end BrouwerCwcMultiD
