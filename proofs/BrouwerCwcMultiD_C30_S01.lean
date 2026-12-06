/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_C30_Blocks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
theorem BrouwerCwcMultiD_C30_C_8_10 : checkCross 10 BrouwerCwcMultiD_C30_B10 BrouwerCwcMultiD_C30_B8 = true := rfl
theorem BrouwerCwcMultiD_C30_C_5_9 : checkCross 10 BrouwerCwcMultiD_C30_B9 BrouwerCwcMultiD_C30_B5 = true := rfl
theorem BrouwerCwcMultiD_C30_C_3_10 : checkCross 10 BrouwerCwcMultiD_C30_B10 BrouwerCwcMultiD_C30_B3 = true := rfl
theorem BrouwerCwcMultiD_C30_C_2_7 : checkCross 10 BrouwerCwcMultiD_C30_B7 BrouwerCwcMultiD_C30_B2 = true := rfl
theorem BrouwerCwcMultiD_C30_C_1_5 : checkCross 10 BrouwerCwcMultiD_C30_B5 BrouwerCwcMultiD_C30_B1 = true := rfl
theorem BrouwerCwcMultiD_C30_C_0_4 : checkCross 10 BrouwerCwcMultiD_C30_B4 BrouwerCwcMultiD_C30_B0 = true := rfl
theorem BrouwerCwcMultiD_C30_P_10 : checkPairs 10 BrouwerCwcMultiD_C30_B10 = true := rfl
theorem BrouwerCwcMultiD_C30_P_6 : checkPairs 10 BrouwerCwcMultiD_C30_B6 = true := rfl
end BrouwerCwcMultiD
