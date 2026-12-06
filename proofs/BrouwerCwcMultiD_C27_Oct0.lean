/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_C27_Data
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
def octEntries_BrouwerCwcMultiD_C27_Oct0 : List (Nat × List Nat) := [
  (0x47, [788, 1285, 1666, 2048, 3976]),
  (0x53, [902, 1680, 1760, 2048, 3309]),
  (0x164, [80, 384, 1797, 3218, 3420]),
  (0x261, [677, 1104, 1408, 2354, 3420]),
  (0x40d, [258, 692, 1024, 2632, 2789]),
  (0x464, [80, 256, 404, 567, 1512]),
  (0x528, [80, 1457, 1554, 2816, 4072]),
  (0x829, [1280, 1445, 1748, 2778, 2992]),
  (0x911, [84, 1330, 1808, 2432, 3309]),
  (0x912, [20, 992, 1282, 3309, 3328]),
  (0x928, [772, 992, 1261, 1280, 1554]),
  (0x988, [1261, 2388, 2432, 3122, 3856]),
  (0xc14, [146, 348, 869, 944, 1536]),
  (0xc28, [1509, 1536, 1554, 2396, 2992]),
  (0x1068, [1408, 1456, 1713, 2258, 2376]),
  (0x1190, [749, 2064, 2432, 2866, 3924]),
  (0x1241, [520, 914, 1285, 1408, 1540]),
  (0x1281, [520, 2228, 3202, 3621, 3840]),
  (0x140c, [1200, 1536, 1938, 2268, 2789]),
  (0x1604, [421, 852, 1200, 3290, 3456]),
  (0x1828, [772, 1445, 1536, 2258, 3944]),
  (0x1841, [101, 914, 1204, 3584, 3672]),
  (0x2051, [896, 1079, 1760, 2136, 3604]),
  (0x2502, [1205, 1504, 1920, 3164, 3474]),
  (0x2520, [390, 576, 1205, 3968, 4072]),
  (0x2602, [48, 256, 1969, 3080, 3474]),
  (0x2e00, [128, 532, 642, 2821, 3080]),
  (0x3050, [1079, 1616, 1696, 3200, 3932]),
  (0x4013, [640, 1170, 1760, 2392, 3761]),
  (0x40c1, [493, 2946, 3156, 3712, 4000]),
  (0x4844, [788, 1461, 1586, 2688, 3336]),
  (0x500c, [1088, 1152, 1200, 1498, 1713]),
  (0x10045, [320, 788, 1061, 2682, 2832]),
  (0x10061, [150, 200, 320, 677, 1184]),
  (0x1010c, [1061, 1088, 1556, 3232, 3530]),
  (0x10218, [784, 1044, 1957, 2578, 3496]),
  (0x10308, [288, 1812, 1957, 2880, 3530]),
  (0x10310, [832, 1830, 1957, 2064, 3272]),
  (0x10920, [753, 1554, 1808, 2720, 3656]),
  (0x11082, [328, 2368, 3092, 3346, 3605]),
  (0x120a0, [840, 2576, 2720, 2981, 3910]),
  (0x12810, [402, 1524, 1957, 2192, 3144]),
  (0x13001, [272, 320, 1318, 3144, 3621]),
  (0x14802, [416, 788, 1781, 3346, 3656]),
  (0x14900, [1088, 1430, 1568, 3656, 3749]),
  (0x18003, [192, 530, 1680, 2452, 2765]),
  (0x18208, [288, 400, 1216, 2425, 2578]),
  (0x18220, [530, 704, 1168, 2425, 2592]),
  (0x1c008, [400, 422, 1472, 1480, 1829]),
  (0x1c010, [148, 1568, 1829, 2890, 3520]),
  (0x1e000, [112, 148, 293, 786, 1480]),
  (0x21802, [210, 464, 596, 2728, 3813]),
  (0x22048, [626, 1253, 1364, 2824, 4048]),
  (0x23400, [212, 887, 1504, 2640, 2824]),
  (0x240a0, [173, 2768, 3156, 3808, 4050]),
  (0x26001, [1360, 1760, 2033, 3538, 3720]),
  (0x44021, [304, 948, 1029, 1768, 1906]),
  (0x47000, [112, 436, 1029, 1256, 1586]),
  (0x48041, [304, 690, 1652, 2181, 2664]),
  (0x70800, [240, 1524, 1906, 2728, 4037])
]
def checkOct_BrouwerCwcMultiD_C27_Oct0 : List (Nat × List Nat) → Bool
  | [] => true
  | (e, hits) :: rest => if checkOctadHits basis27 e hits octads27 then checkOct_BrouwerCwcMultiD_C27_Oct0 rest else false
theorem octEntries_BrouwerCwcMultiD_C27_Oct0_ok : checkOct_BrouwerCwcMultiD_C27_Oct0 octEntries_BrouwerCwcMultiD_C27_Oct0 = true := rfl
theorem octEntries_BrouwerCwcMultiD_C27_Oct0_sound :
    ∀ eh ∈ octEntries_BrouwerCwcMultiD_C27_Oct0, ∀ k ∈ octads27, (eh.1 &&& linComb k basis27) = eh.1 → k ∈ eh.2 := by
  have h : ∀ L, checkOct_BrouwerCwcMultiD_C27_Oct0 L = true → ∀ eh ∈ L, ∀ k ∈ octads27, (eh.1 &&& linComb k basis27) = eh.1 → k ∈ eh.2 := by
    intro L hL
    induction L with
    | nil => intro _ hm; cases hm
    | cons hd tl ih =>
      rcases hd with ⟨e, hits⟩; unfold checkOct_BrouwerCwcMultiD_C27_Oct0 at hL
      split at hL
      · next hok =>
        intro eh heh
        rcases List.mem_cons.mp heh with rfl | htl
        · exact checkOctadHits_sound basis27 e hits octads27 hok
        · exact ih hL eh htl
      · cases hL
  exact h octEntries_BrouwerCwcMultiD_C27_Oct0 octEntries_BrouwerCwcMultiD_C27_Oct0_ok
end BrouwerCwcMultiD
