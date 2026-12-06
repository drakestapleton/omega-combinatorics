/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-/
import BrouwerCwcMultiD_C28_Data
set_option maxRecDepth 65536
set_option maxHeartbeats 0
namespace BrouwerCwcMultiD
def octEntries_BrouwerCwcMultiD_C28_OctB0 : List (Nat × List Nat) := [
  (0xac, [20, 1824, 1984, 3075, 3592]),
  (0x143, [1928, 2052, 3088, 3651, 3872]),
  (0x1a1, [20, 1024, 1928, 3648, 3875]),
  (0x1c1, [1, 96, 1928, 2066, 3332]),
  (0x305, [2, 113, 1028, 2432, 3848]),
  (0x413, [6, 1792, 1921, 3080, 3696]),
  (0x41c, [18, 97, 512, 3844, 3976]),
  (0x590, [6, 9, 288, 2128, 2944]),
  (0x81c, [1044, 1600, 1824, 2051, 3976]),
  (0x3003, [769, 1072, 1408, 3084, 3138]),
  (0x3014, [544, 832, 1044, 2945, 3082]),
  (0x3018, [513, 1044, 1152, 3112, 3138]),
  (0x3060, [520, 769, 1120, 2948, 3090]),
  (0x3084, [528, 832, 928, 3075, 3084]),
  (0x30c0, [520, 832, 1029, 2960, 3106]),
  (0x3300, [528, 772, 898, 3105, 3144]),
  (0x3420, [520, 1030, 1152, 3105, 3152]),
  (0x3500, [1408, 2832, 3082, 3105, 3140]),
  (0x3808, [898, 1033, 1044, 1120, 1280]),
  (0x3a00, [898, 1029, 1072, 2624, 2824]),
  (0x5005, [1664, 2562, 3601, 3624, 3652]),
  (0x500a, [1280, 2434, 3596, 3601, 3680]),
  (0x5018, [258, 416, 513, 3596, 3664]),
  (0x50a0, [520, 1570, 1664, 3589, 3664]),
  (0x5110, [288, 513, 1554, 2440, 3652]),
  (0x5140, [264, 448, 513, 3590, 3632]),
  (0x5220, [272, 516, 1570, 2440, 3649]),
  (0x5402, [272, 1408, 1569, 3596, 3650]),
  (0x5600, [272, 2433, 2624, 3590, 3624]),
  (0x5840, [448, 1560, 1569, 2308, 2562]),
  (0x5880, [448, 1280, 1545, 1556, 1570]),
  (0x6006, [518, 544, 1409, 2584, 3392]),
  (0x6028, [516, 577, 1440, 2570, 3344]),
  (0x6030, [532, 544, 1472, 2570, 3329]),
  (0x6041, [529, 552, 1472, 2562, 3332]),
  (0x60c0, [520, 578, 1409, 2608, 3332]),
  (0x6108, [513, 518, 1440, 2640, 3336]),
  (0x6180, [528, 584, 1440, 2563, 3332]),
  (0x6201, [516, 529, 546, 3392, 3464]),
  (0x6600, [529, 548, 1410, 2624, 3336]),
  (0x6810, [640, 2565, 2570, 2608, 2624]),
  (0x6c00, [1312, 2563, 2584, 2624, 3460]),
  (0x9009, [320, 800, 1810, 2184, 3845]),
  (0x9024, [1664, 2824, 3857, 3874, 3908]),
  (0x9042, [264, 769, 1858, 2180, 3888]),
  (0x9090, [144, 288, 832, 3845, 3850]),
  (0x9104, [264, 800, 1798, 2240, 3857]),
  (0x9110, [288, 772, 1864, 2178, 3857]),
  (0x9202, [272, 772, 1858, 2184, 3873]),
  (0x9440, [320, 2180, 2832, 3849, 3874]),
  (0x9480, [288, 770, 1857, 2180, 3864]),
  (0x9820, [160, 1810, 1857, 2308, 2824]),
  (0x9a00, [144, 1828, 1858, 2305, 2824]),
  (0xa005, [774, 800, 1160, 2833, 3392]),
  (0xa014, [640, 774, 777, 816, 832]),
  (0xa030, [774, 808, 1152, 2896, 3329]),
  (0xa140, [771, 808, 1216, 2832, 3332]),
  (0xa220, [802, 836, 1168, 2824, 3329]),
  (0xa280, [770, 792, 1156, 2912, 3329]),
  (0xa401, [770, 788, 833, 1160, 1312]),
  (0xa440, [801, 836, 1160, 2832, 3330]),
  (0xa900, [640, 2821, 2826, 2832, 2912]),
  (0xc00c, [258, 321, 1696, 2316, 3344]),
  (0xc050, [289, 336, 1672, 2308, 3330]),
  (0xc060, [266, 352, 1665, 2308, 3344])
]
def checkOct_BrouwerCwcMultiD_C28_OctB0 : List (Nat × List Nat) → Bool
  | [] => true
  | (e, hits) :: rest => if checkOctadHits basis28B e hits octads28B then checkOct_BrouwerCwcMultiD_C28_OctB0 rest else false
theorem octEntries_BrouwerCwcMultiD_C28_OctB0_ok : checkOct_BrouwerCwcMultiD_C28_OctB0 octEntries_BrouwerCwcMultiD_C28_OctB0 = true := rfl
theorem octEntries_BrouwerCwcMultiD_C28_OctB0_sound :
    ∀ eh ∈ octEntries_BrouwerCwcMultiD_C28_OctB0, ∀ k ∈ octads28B, (eh.1 &&& linComb k basis28B) = eh.1 → k ∈ eh.2 := by
  have h : ∀ L, checkOct_BrouwerCwcMultiD_C28_OctB0 L = true → ∀ eh ∈ L, ∀ k ∈ octads28B, (eh.1 &&& linComb k basis28B) = eh.1 → k ∈ eh.2 := by
    intro L hL
    induction L with
    | nil => intro _ hm; cases hm
    | cons hd tl ih =>
      rcases hd with ⟨e, hits⟩; unfold checkOct_BrouwerCwcMultiD_C28_OctB0 at hL
      split at hL
      · next hok =>
        intro eh heh
        rcases List.mem_cons.mp heh with rfl | htl
        · exact checkOctadHits_sound basis28B e hits octads28B hok
        · exact ih hL eh htl
      · cases hL
  exact h octEntries_BrouwerCwcMultiD_C28_OctB0 octEntries_BrouwerCwcMultiD_C28_OctB0_ok
end BrouwerCwcMultiD
