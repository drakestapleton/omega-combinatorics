/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_R27_Blocks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
theorem BrouwerCwcMultiD_R27_C_3_6 : checkCross 8 BrouwerCwcMultiD_R27_B6 BrouwerCwcMultiD_R27_B3 = true := rfl
theorem BrouwerCwcMultiD_R27_C_2_3 : checkCross 8 BrouwerCwcMultiD_R27_B3 BrouwerCwcMultiD_R27_B2 = true := rfl
theorem BrouwerCwcMultiD_R27_C_0_6 : checkCross 8 BrouwerCwcMultiD_R27_B6 BrouwerCwcMultiD_R27_B0 = true := rfl
theorem BrouwerCwcMultiD_R27_C_6_7 : checkCross 8 BrouwerCwcMultiD_R27_B7 BrouwerCwcMultiD_R27_B6 = true := rfl
theorem BrouwerCwcMultiD_R27_C_3_7 : checkCross 8 BrouwerCwcMultiD_R27_B7 BrouwerCwcMultiD_R27_B3 = true := rfl
theorem BrouwerCwcMultiD_R27_P_2 : checkPairs 8 BrouwerCwcMultiD_R27_B2 = true := rfl
end BrouwerCwcMultiD
