import HECArbitraryGraph
import HEC7WitnessGraphs

namespace NewHEC7Facet_5
open HECArbitraryGraph
open HEC7WitnessGraphs

/-! # Brand-New N=7 (8-Party) Holographic Entropy Cone Facet Orbit #5 (`0x6f0295df2a97469d`)
    - Genuine 8-party non-lift facet (`0` unseparated party pairs / 28, superbalanced `0` / 28).
    - Symmetry orbit size `|S_8 · F| = 40320` (`|Stab| = 1`).
    - Strictly outside ALL `2,880` `C_7` permutations, toric `I_{3,5}`, icosahedral `I_{RP^2}`,
      all 23 `N=7` entries in `ahippelainen/unscaled-contraction-public`, and all `N<=6` lifts.
    - Contraction map dimensions: `m = 11`, `n_split = 13` (`11264` hypercube edges).
    - Certified with ZERO `sorry`, ZERO `native_decide`, standard core axioms only, ZERO semantic gap. -/

def facetVec (s : Fin 127) : Int :=
  match s.val with
  | 9 => -1
  | 41 => -1
  | 43 => -1
  | 45 => -1
  | 48 => -1
  | 52 => -1
  | 59 => -1
  | 62 => -1
  | 63 => 1
  | 68 => 1
  | 79 => 1
  | 80 => 1
  | 82 => 1
  | 84 => 2
  | 88 => 1
  | 89 => 1
  | 91 => 1
  | 92 => 1
  | 97 => 1
  | 99 => -1
  | 104 => -1
  | 112 => -1
  | 115 => -1
  | 117 => -1
  | _ => 0

def I_idx (i : Fin 11) : Fin 127 :=
  match i.val with
  | 0 => f127 63
  | 1 => f127 68
  | 2 => f127 79
  | 3 => f127 80
  | 4 => f127 82
  | 5 => f127 84
  | 6 => f127 88
  | 7 => f127 89
  | 8 => f127 91
  | 9 => f127 92
  | 10 => f127 97
  | _ => f127 0

def alpha_lhs (i : Fin 11) : Nat :=
  match i.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 1
  | 5 => 2
  | 6 => 1
  | 7 => 1
  | 8 => 1
  | 9 => 1
  | 10 => 1
  | _ => 0

def J_idx (j : Fin 13) : Fin 127 :=
  match j.val with
  | 0 => f127 9
  | 1 => f127 41
  | 2 => f127 43
  | 3 => f127 45
  | 4 => f127 48
  | 5 => f127 52
  | 6 => f127 59
  | 7 => f127 62
  | 8 => f127 99
  | 9 => f127 104
  | 10 => f127 112
  | 11 => f127 115
  | 12 => f127 117
  | _ => f127 0

theorem h_split_ok : checkFacetSplit127 facetVec I_idx alpha_lhs J_idx = true := rfl

def blk_0 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 256)) (.node (.leaf 512) (.leaf 768))) (.node (.node (.leaf 1024) (.leaf 1280)) (.node (.leaf 1536) (.leaf 1792)))) (.node (.node (.node (.leaf 1024) (.leaf 1280)) (.node (.leaf 1536) (.leaf 1792))) (.node (.node (.leaf 1536) (.leaf 1792)) (.node (.leaf 1792) (.leaf 1793))))) (.node (.node (.node (.node (.leaf 1024) (.leaf 1280)) (.node (.leaf 1536) (.leaf 1792))) (.node (.node (.leaf 1536) (.leaf 1792)) (.node (.leaf 1792) (.leaf 1794)))) (.node (.node (.node (.leaf 1026) (.leaf 1282)) (.node (.leaf 1538) (.leaf 1794))) (.node (.node (.leaf 1538) (.leaf 1794)) (.node (.leaf 1794) (.leaf 1795)))))) (.node (.node (.node (.node (.node (.leaf 2304) (.leaf 2308)) (.node (.leaf 2816) (.leaf 2820))) (.node (.node (.leaf 3328) (.leaf 3332)) (.node (.leaf 3840) (.leaf 3844)))) (.node (.node (.node (.leaf 3328) (.leaf 3332)) (.node (.leaf 3840) (.leaf 3844))) (.node (.node (.leaf 3840) (.leaf 3844)) (.node (.leaf 3844) (.leaf 3845))))) (.node (.node (.node (.node (.leaf 3328) (.leaf 2304)) (.node (.leaf 3840) (.leaf 2816))) (.node (.node (.leaf 3840) (.leaf 3328)) (.node (.leaf 7936) (.leaf 3840)))) (.node (.node (.node (.leaf 3072) (.leaf 3328)) (.node (.leaf 3584) (.leaf 3840))) (.node (.node (.leaf 3584) (.leaf 3840)) (.node (.leaf 3840) (.leaf 3841)))))))
def blk_1 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 2048) (.leaf 2304)) (.node (.leaf 2560) (.leaf 2816))) (.node (.node (.leaf 3072) (.leaf 3328)) (.node (.leaf 3584) (.leaf 3840)))) (.node (.node (.node (.leaf 3072) (.leaf 3328)) (.node (.leaf 3584) (.leaf 3840))) (.node (.node (.leaf 3584) (.leaf 3840)) (.node (.leaf 3840) (.leaf 1792))))) (.node (.node (.node (.node (.leaf 3072) (.leaf 3328)) (.node (.leaf 3584) (.leaf 3840))) (.node (.node (.leaf 3584) (.leaf 3840)) (.node (.leaf 3840) (.leaf 1792)))) (.node (.node (.node (.leaf 3074) (.leaf 3330)) (.node (.leaf 3586) (.leaf 3842))) (.node (.node (.leaf 3586) (.leaf 3842)) (.node (.leaf 3842) (.leaf 1794)))))) (.node (.node (.node (.node (.node (.leaf 2312) (.leaf 2316)) (.node (.leaf 2824) (.leaf 2828))) (.node (.node (.leaf 3336) (.leaf 3340)) (.node (.leaf 3848) (.leaf 3852)))) (.node (.node (.node (.leaf 2304) (.leaf 2308)) (.node (.leaf 2816) (.leaf 2820))) (.node (.node (.leaf 3328) (.leaf 3332)) (.node (.leaf 3840) (.leaf 3844))))) (.node (.node (.node (.node (.leaf 3336) (.leaf 2312)) (.node (.leaf 3848) (.leaf 2824))) (.node (.node (.leaf 3848) (.leaf 3336)) (.node (.leaf 7944) (.leaf 3848)))) (.node (.node (.node (.leaf 3328) (.leaf 2304)) (.node (.leaf 3840) (.leaf 2816))) (.node (.node (.leaf 3840) (.leaf 3328)) (.node (.leaf 7936) (.leaf 3840)))))))
def blk_2 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 4352)) (.node (.leaf 4608) (.leaf 4864))) (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888)))) (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 5889))))) (.node (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 5890)))) (.node (.node (.node (.leaf 5122) (.leaf 5378)) (.node (.leaf 5634) (.leaf 5890))) (.node (.node (.leaf 5634) (.leaf 5890)) (.node (.leaf 5890) (.leaf 5891)))))) (.node (.node (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940)))) (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7940) (.leaf 7941))))) (.node (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 7944) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7937)))))))
def blk_3 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 6400)) (.node (.leaf 6656) (.leaf 6912))) (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888)))) (.node (.node (.node (.leaf 7170) (.leaf 7426)) (.node (.leaf 7682) (.leaf 7938))) (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 5890)))))) (.node (.node (.node (.node (.node (.leaf 6408) (.leaf 6412)) (.node (.leaf 6920) (.leaf 6924))) (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948)))) (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))))) (.node (.node (.node (.node (.leaf 7432) (.leaf 6408)) (.node (.leaf 7944) (.leaf 6920))) (.node (.node (.leaf 7944) (.leaf 7432)) (.node (.leaf 7976) (.leaf 7944)))) (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 7968) (.leaf 7936)))))))
def blk_4 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 4352)) (.node (.leaf 4608) (.leaf 4864))) (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888)))) (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 5889))))) (.node (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 5890)))) (.node (.node (.node (.leaf 5122) (.leaf 5378)) (.node (.leaf 5634) (.leaf 5890))) (.node (.node (.leaf 5634) (.leaf 5890)) (.node (.leaf 5890) (.leaf 5891)))))) (.node (.node (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940)))) (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7940) (.leaf 7941))))) (.node (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 7944) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7937)))))))
def blk_5 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 6400)) (.node (.leaf 6656) (.leaf 6912))) (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888)))) (.node (.node (.node (.leaf 7170) (.leaf 7426)) (.node (.leaf 7682) (.leaf 7938))) (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 5890)))))) (.node (.node (.node (.node (.node (.leaf 6408) (.leaf 6412)) (.node (.leaf 6920) (.leaf 6924))) (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948)))) (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))))) (.node (.node (.node (.node (.leaf 7432) (.leaf 6408)) (.node (.leaf 7944) (.leaf 6920))) (.node (.node (.leaf 7944) (.leaf 7432)) (.node (.leaf 7976) (.leaf 7944)))) (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 7968) (.leaf 7936)))))))
def blk_6 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 6400)) (.node (.leaf 6656) (.leaf 6912))) (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7937))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7938)))) (.node (.node (.node (.leaf 7170) (.leaf 7426)) (.node (.leaf 7682) (.leaf 7938))) (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 7939)))))) (.node (.node (.node (.node (.node (.leaf 6912) (.leaf 6916)) (.node (.leaf 6928) (.leaf 6932))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7952) (.leaf 7956)))) (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7952) (.leaf 7956))) (.node (.node (.leaf 7940) (.leaf 7941)) (.node (.leaf 7956) (.leaf 7957))))) (.node (.node (.node (.node (.leaf 7936) (.leaf 6912)) (.node (.leaf 7952) (.leaf 6928))) (.node (.node (.leaf 7944) (.leaf 7936)) (.node (.leaf 7960) (.leaf 7952)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7952))) (.node (.node (.leaf 7936) (.leaf 7937)) (.node (.leaf 7952) (.leaf 7953)))))))
def blk_7 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6656) (.leaf 6912)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7940)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7712) (.leaf 7680)) (.node (.leaf 7968) (.leaf 7936))))) (.node (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7712) (.leaf 7680)) (.node (.leaf 7968) (.leaf 7936)))) (.node (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 7936))) (.node (.node (.leaf 7714) (.leaf 7682)) (.node (.leaf 7970) (.leaf 7938)))))) (.node (.node (.node (.node (.node (.leaf 6920) (.leaf 6924)) (.node (.leaf 6936) (.leaf 6940))) (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 7960) (.leaf 7964)))) (.node (.node (.node (.leaf 6912) (.leaf 6916)) (.node (.leaf 6928) (.leaf 6932))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7952) (.leaf 7956))))) (.node (.node (.node (.node (.leaf 7944) (.leaf 6920)) (.node (.leaf 7960) (.leaf 6936))) (.node (.node (.leaf 7976) (.leaf 7944)) (.node (.leaf 7992) (.leaf 7960)))) (.node (.node (.node (.leaf 7936) (.leaf 6912)) (.node (.leaf 7952) (.leaf 6928))) (.node (.node (.leaf 7968) (.leaf 7936)) (.node (.leaf 7984) (.leaf 7952)))))))
def blk_8 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 4352)) (.node (.leaf 4608) (.leaf 4864))) (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888)))) (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 1792))))) (.node (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 1792)))) (.node (.node (.node (.leaf 5122) (.leaf 5378)) (.node (.leaf 5634) (.leaf 5890))) (.node (.node (.leaf 5634) (.leaf 5890)) (.node (.leaf 5890) (.leaf 1794)))))) (.node (.node (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940)))) (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7940) (.leaf 3844))))) (.node (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 8064) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 3840)))))))
def blk_9 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 6400)) (.node (.leaf 6656) (.leaf 6912))) (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888)))) (.node (.node (.node (.leaf 7170) (.leaf 7426)) (.node (.leaf 7682) (.leaf 7938))) (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 5890)))))) (.node (.node (.node (.node (.node (.leaf 6408) (.leaf 6412)) (.node (.leaf 6920) (.leaf 6924))) (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948)))) (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))))) (.node (.node (.node (.node (.leaf 7432) (.leaf 6408)) (.node (.leaf 7944) (.leaf 6920))) (.node (.node (.leaf 7944) (.leaf 7432)) (.node (.leaf 8072) (.leaf 7944)))) (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 8064) (.leaf 7936)))))))
def blk_10 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4608) (.leaf 4864)) (.node (.leaf 4864) (.leaf 6912))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 7936)))) (.node (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 4864))) (.node (.node (.leaf 5760) (.leaf 5632)) (.node (.leaf 6016) (.leaf 5888))))) (.node (.node (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 4864))) (.node (.node (.leaf 5760) (.leaf 5632)) (.node (.leaf 6016) (.leaf 5888)))) (.node (.node (.node (.leaf 5634) (.leaf 5890)) (.node (.leaf 5890) (.leaf 5888))) (.node (.node (.leaf 5762) (.leaf 5634)) (.node (.leaf 6018) (.leaf 5890)))))) (.node (.node (.node (.node (.node (.leaf 6912) (.leaf 6916)) (.node (.leaf 6920) (.leaf 6924))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7944) (.leaf 7948)))) (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7940))))) (.node (.node (.node (.node (.leaf 7936) (.leaf 6912)) (.node (.leaf 7944) (.leaf 6920))) (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8072) (.leaf 7944)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936)))))))
def blk_11 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6656) (.leaf 6912)) (.node (.leaf 6912) (.leaf 6944))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7968)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))))) (.node (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936)))) (.node (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 7936))) (.node (.node (.leaf 7810) (.leaf 7682)) (.node (.leaf 8066) (.leaf 7938)))))) (.node (.node (.node (.node (.node (.leaf 6920) (.leaf 6924)) (.node (.leaf 6952) (.leaf 6956))) (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 7976) (.leaf 7980)))) (.node (.node (.node (.leaf 6912) (.leaf 6916)) (.node (.leaf 6944) (.leaf 6948))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7968) (.leaf 7972))))) (.node (.node (.node (.node (.leaf 7944) (.leaf 6920)) (.node (.leaf 7976) (.leaf 6952))) (.node (.node (.leaf 8072) (.leaf 7944)) (.node (.leaf 8104) (.leaf 7976)))) (.node (.node (.node (.leaf 7936) (.leaf 6912)) (.node (.leaf 7968) (.leaf 6944))) (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8096) (.leaf 7968)))))))
def blk_12 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 6400)) (.node (.leaf 6656) (.leaf 6912))) (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888)))) (.node (.node (.node (.leaf 7170) (.leaf 7426)) (.node (.leaf 7682) (.leaf 7938))) (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 5890)))))) (.node (.node (.node (.node (.node (.leaf 6408) (.leaf 6412)) (.node (.leaf 6920) (.leaf 6924))) (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948)))) (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))))) (.node (.node (.node (.node (.leaf 7432) (.leaf 6408)) (.node (.leaf 7944) (.leaf 6920))) (.node (.node (.leaf 7944) (.leaf 7432)) (.node (.leaf 8072) (.leaf 7944)))) (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 8064) (.leaf 7936)))))))
def blk_13 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6176) (.leaf 6432)) (.node (.leaf 6688) (.leaf 6944))) (.node (.node (.leaf 7200) (.leaf 7456)) (.node (.leaf 7712) (.leaf 7968)))) (.node (.node (.node (.leaf 7200) (.leaf 7456)) (.node (.leaf 7712) (.leaf 7968))) (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 7968) (.leaf 7936))))) (.node (.node (.node (.node (.leaf 7200) (.leaf 7456)) (.node (.leaf 7712) (.leaf 7968))) (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 7968) (.leaf 7936)))) (.node (.node (.node (.leaf 7202) (.leaf 7458)) (.node (.leaf 7714) (.leaf 7970))) (.node (.node (.leaf 7714) (.leaf 7970)) (.node (.leaf 7970) (.leaf 7938)))))) (.node (.node (.node (.node (.node (.leaf 6440) (.leaf 6444)) (.node (.leaf 6952) (.leaf 6956))) (.node (.node (.leaf 7464) (.leaf 7468)) (.node (.leaf 7976) (.leaf 7980)))) (.node (.node (.node (.leaf 6432) (.leaf 6436)) (.node (.leaf 6944) (.leaf 6948))) (.node (.node (.leaf 7456) (.leaf 7460)) (.node (.leaf 7968) (.leaf 7972))))) (.node (.node (.node (.node (.leaf 7464) (.leaf 6440)) (.node (.leaf 7976) (.leaf 6952))) (.node (.node (.leaf 7976) (.leaf 7464)) (.node (.leaf 8104) (.leaf 7976)))) (.node (.node (.node (.leaf 7456) (.leaf 6432)) (.node (.leaf 7968) (.leaf 6944))) (.node (.node (.leaf 7968) (.leaf 7456)) (.node (.leaf 8096) (.leaf 7968)))))))
def blk_14 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6656) (.leaf 6912)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7940)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))))) (.node (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936)))) (.node (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 7936))) (.node (.node (.leaf 7810) (.leaf 7682)) (.node (.leaf 8066) (.leaf 7938)))))) (.node (.node (.node (.node (.node (.leaf 6920) (.leaf 6924)) (.node (.leaf 6936) (.leaf 6940))) (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 7960) (.leaf 7964)))) (.node (.node (.node (.leaf 6912) (.leaf 6916)) (.node (.leaf 6928) (.leaf 6932))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7952) (.leaf 7956))))) (.node (.node (.node (.node (.leaf 7944) (.leaf 6920)) (.node (.leaf 7960) (.leaf 6936))) (.node (.node (.leaf 8072) (.leaf 7944)) (.node (.leaf 8088) (.leaf 7960)))) (.node (.node (.node (.leaf 7936) (.leaf 6912)) (.node (.leaf 7952) (.leaf 6928))) (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8080) (.leaf 7952)))))))
def blk_15 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6688) (.leaf 6944)) (.node (.leaf 6944) (.leaf 6948))) (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 7968) (.leaf 7972)))) (.node (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 7968) (.leaf 6944))) (.node (.node (.leaf 7840) (.leaf 7712)) (.node (.leaf 8096) (.leaf 7968))))) (.node (.node (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 7968) (.leaf 6944))) (.node (.node (.leaf 7840) (.leaf 7712)) (.node (.leaf 8096) (.leaf 7968)))) (.node (.node (.node (.leaf 7714) (.leaf 7970)) (.node (.leaf 7970) (.leaf 7968))) (.node (.node (.leaf 7842) (.leaf 7714)) (.node (.leaf 8098) (.leaf 7970)))))) (.node (.node (.node (.node (.node (.leaf 6952) (.leaf 6956)) (.node (.leaf 6968) (.leaf 6972))) (.node (.node (.leaf 7976) (.leaf 7980)) (.node (.leaf 7992) (.leaf 7996)))) (.node (.node (.node (.leaf 6944) (.leaf 6948)) (.node (.leaf 6960) (.leaf 6964))) (.node (.node (.leaf 7968) (.leaf 7972)) (.node (.leaf 7984) (.leaf 7988))))) (.node (.node (.node (.node (.leaf 7976) (.leaf 6952)) (.node (.leaf 7992) (.leaf 6968))) (.node (.node (.leaf 8104) (.leaf 7976)) (.node (.leaf 8120) (.leaf 7992)))) (.node (.node (.node (.leaf 7968) (.leaf 6944)) (.node (.leaf 7984) (.leaf 6960))) (.node (.node (.leaf 8096) (.leaf 7968)) (.node (.leaf 8112) (.leaf 7984)))))))
def blk_16 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 4352)) (.node (.leaf 4608) (.leaf 4864))) (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888)))) (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 5889))))) (.node (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 5890)))) (.node (.node (.node (.leaf 5122) (.leaf 5378)) (.node (.leaf 5634) (.leaf 5890))) (.node (.node (.leaf 5634) (.leaf 5890)) (.node (.leaf 5890) (.leaf 5891)))))) (.node (.node (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940)))) (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7940) (.leaf 7941))))) (.node (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 7944) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7937)))))))
def blk_17 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 6400)) (.node (.leaf 6656) (.leaf 6912))) (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888)))) (.node (.node (.node (.leaf 7170) (.leaf 7426)) (.node (.leaf 7682) (.leaf 7938))) (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 5890)))))) (.node (.node (.node (.node (.node (.leaf 6408) (.leaf 6412)) (.node (.leaf 6920) (.leaf 6924))) (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948)))) (.node (.node (.node (.leaf 6400) (.leaf 6404)) (.node (.leaf 6912) (.leaf 6916))) (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))))) (.node (.node (.node (.node (.leaf 7432) (.leaf 6408)) (.node (.leaf 7944) (.leaf 6920))) (.node (.node (.leaf 7944) (.leaf 7432)) (.node (.leaf 7976) (.leaf 7944)))) (.node (.node (.node (.leaf 7424) (.leaf 6400)) (.node (.leaf 7936) (.leaf 6912))) (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 7968) (.leaf 7936)))))))
def blk_18 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5696) (.leaf 5952)))) (.node (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 5889))) (.node (.node (.leaf 5696) (.leaf 5952)) (.node (.leaf 5952) (.leaf 5953))))) (.node (.node (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 5890))) (.node (.node (.leaf 5696) (.leaf 5952)) (.node (.leaf 5952) (.leaf 5954)))) (.node (.node (.node (.leaf 5634) (.leaf 5890)) (.node (.leaf 5890) (.leaf 5891))) (.node (.node (.leaf 5698) (.leaf 5954)) (.node (.leaf 5954) (.leaf 5955)))))) (.node (.node (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 8000) (.leaf 8004)))) (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7940) (.leaf 7941))) (.node (.node (.leaf 8000) (.leaf 8004)) (.node (.leaf 8004) (.leaf 8005))))) (.node (.node (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 7944) (.leaf 7936))) (.node (.node (.leaf 8000) (.leaf 7936)) (.node (.leaf 8008) (.leaf 8000)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7937))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 8001)))))))
def blk_19 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7744) (.leaf 8000)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 5952))))) (.node (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 5888))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 5952)))) (.node (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 5890))) (.node (.node (.leaf 7746) (.leaf 8002)) (.node (.leaf 8002) (.leaf 5954)))))) (.node (.node (.node (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948))) (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 8008) (.leaf 8012)))) (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 8000) (.leaf 8004))))) (.node (.node (.node (.node (.leaf 7944) (.leaf 7432)) (.node (.leaf 7976) (.leaf 7944))) (.node (.node (.leaf 8008) (.leaf 7944)) (.node (.leaf 8040) (.leaf 8008)))) (.node (.node (.node (.leaf 7936) (.leaf 7424)) (.node (.leaf 7968) (.leaf 7936))) (.node (.node (.leaf 8000) (.leaf 7936)) (.node (.leaf 8032) (.leaf 8000)))))))
def blk_20 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 6400)) (.node (.leaf 6656) (.leaf 6912))) (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7937))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7938)))) (.node (.node (.node (.leaf 7170) (.leaf 7426)) (.node (.leaf 7682) (.leaf 7938))) (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 7939)))))) (.node (.node (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 8000) (.leaf 8004)))) (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7940) (.leaf 7941))) (.node (.node (.leaf 8000) (.leaf 8004)) (.node (.leaf 8004) (.leaf 8005))))) (.node (.node (.node (.node (.leaf 7432) (.leaf 7424)) (.node (.leaf 7944) (.leaf 7936))) (.node (.node (.leaf 7944) (.leaf 7936)) (.node (.leaf 8008) (.leaf 8000)))) (.node (.node (.node (.leaf 7424) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7937))) (.node (.node (.leaf 7936) (.leaf 8000)) (.node (.leaf 8000) (.leaf 8001)))))))
def blk_21 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 8000)))) (.node (.node (.node (.leaf 7200) (.leaf 7168)) (.node (.leaf 7712) (.leaf 7680))) (.node (.node (.leaf 7712) (.leaf 7680)) (.node (.leaf 7968) (.leaf 7936))))) (.node (.node (.node (.node (.leaf 7200) (.leaf 7168)) (.node (.leaf 7712) (.leaf 7680))) (.node (.node (.leaf 7712) (.leaf 7680)) (.node (.leaf 7968) (.leaf 7936)))) (.node (.node (.node (.leaf 7202) (.leaf 7170)) (.node (.leaf 7714) (.leaf 7682))) (.node (.node (.leaf 7714) (.leaf 7682)) (.node (.leaf 7970) (.leaf 7938)))))) (.node (.node (.node (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948))) (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 8008) (.leaf 8012)))) (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 8000) (.leaf 8004))))) (.node (.node (.node (.node (.leaf 7464) (.leaf 7432)) (.node (.leaf 7976) (.leaf 7944))) (.node (.node (.leaf 7976) (.leaf 7944)) (.node (.leaf 8040) (.leaf 8008)))) (.node (.node (.node (.leaf 7456) (.leaf 7424)) (.node (.leaf 7968) (.leaf 7936))) (.node (.node (.leaf 7968) (.leaf 7936)) (.node (.leaf 8032) (.leaf 8000)))))))
def blk_22 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7744) (.leaf 8000)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7937))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 8001))))) (.node (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7938))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 8002)))) (.node (.node (.node (.leaf 7682) (.leaf 7938)) (.node (.leaf 7938) (.leaf 7939))) (.node (.node (.leaf 7746) (.leaf 8002)) (.node (.leaf 8002) (.leaf 8003)))))) (.node (.node (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7952) (.leaf 7956))) (.node (.node (.leaf 8000) (.leaf 8004)) (.node (.leaf 8016) (.leaf 8020)))) (.node (.node (.node (.leaf 7940) (.leaf 7941)) (.node (.leaf 7956) (.leaf 7957))) (.node (.node (.leaf 8004) (.leaf 8005)) (.node (.leaf 8020) (.leaf 8021))))) (.node (.node (.node (.node (.leaf 7944) (.leaf 7936)) (.node (.leaf 7960) (.leaf 7952))) (.node (.node (.leaf 8008) (.leaf 8000)) (.node (.leaf 8024) (.leaf 8016)))) (.node (.node (.node (.leaf 7936) (.leaf 7937)) (.node (.leaf 7952) (.leaf 7953))) (.node (.node (.leaf 8000) (.leaf 8001)) (.node (.leaf 8016) (.leaf 8017)))))))
def blk_23 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 8004)))) (.node (.node (.node (.leaf 7712) (.leaf 7680)) (.node (.leaf 7968) (.leaf 7936))) (.node (.node (.leaf 7776) (.leaf 7744)) (.node (.leaf 8032) (.leaf 8000))))) (.node (.node (.node (.node (.leaf 7712) (.leaf 7680)) (.node (.leaf 7968) (.leaf 7936))) (.node (.node (.leaf 7776) (.leaf 7744)) (.node (.leaf 8032) (.leaf 8000)))) (.node (.node (.node (.leaf 7714) (.leaf 7682)) (.node (.leaf 7970) (.leaf 7938))) (.node (.node (.leaf 7778) (.leaf 7746)) (.node (.leaf 8034) (.leaf 8002)))))) (.node (.node (.node (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 7960) (.leaf 7964))) (.node (.node (.leaf 8008) (.leaf 8012)) (.node (.leaf 8024) (.leaf 8028)))) (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7952) (.leaf 7956))) (.node (.node (.leaf 8000) (.leaf 8004)) (.node (.leaf 8016) (.leaf 8020))))) (.node (.node (.node (.node (.leaf 7976) (.leaf 7944)) (.node (.leaf 7992) (.leaf 7960))) (.node (.node (.leaf 8040) (.leaf 8008)) (.node (.leaf 8056) (.leaf 8024)))) (.node (.node (.node (.leaf 7968) (.leaf 7936)) (.node (.leaf 7984) (.leaf 7952))) (.node (.node (.leaf 8032) (.leaf 8000)) (.node (.leaf 8048) (.leaf 8016)))))))
def blk_24 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 5120) (.leaf 5376)) (.node (.leaf 5632) (.leaf 5888))) (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 7936)))) (.node (.node (.node (.leaf 5248) (.leaf 5120)) (.node (.leaf 5760) (.leaf 5632))) (.node (.node (.leaf 5760) (.leaf 5632)) (.node (.leaf 6016) (.leaf 5888))))) (.node (.node (.node (.node (.leaf 5248) (.leaf 5120)) (.node (.leaf 5760) (.leaf 5632))) (.node (.node (.leaf 5760) (.leaf 5632)) (.node (.leaf 6016) (.leaf 5888)))) (.node (.node (.node (.leaf 5250) (.leaf 5122)) (.node (.leaf 5762) (.leaf 5634))) (.node (.node (.leaf 5762) (.leaf 5634)) (.node (.leaf 6018) (.leaf 5890)))))) (.node (.node (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7944) (.leaf 7948)))) (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7940))))) (.node (.node (.node (.node (.leaf 7552) (.leaf 7424)) (.node (.leaf 8064) (.leaf 7936))) (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8072) (.leaf 7944)))) (.node (.node (.node (.leaf 7296) (.leaf 7168)) (.node (.leaf 7808) (.leaf 7680))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936)))))))
def blk_25 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7968)))) (.node (.node (.node (.leaf 7296) (.leaf 7168)) (.node (.leaf 7808) (.leaf 7680))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))))) (.node (.node (.node (.node (.leaf 7296) (.leaf 7168)) (.node (.leaf 7808) (.leaf 7680))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936)))) (.node (.node (.node (.leaf 7298) (.leaf 7170)) (.node (.leaf 7810) (.leaf 7682))) (.node (.node (.leaf 7810) (.leaf 7682)) (.node (.leaf 8066) (.leaf 7938)))))) (.node (.node (.node (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948))) (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 7976) (.leaf 7980)))) (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7968) (.leaf 7972))))) (.node (.node (.node (.node (.leaf 7560) (.leaf 7432)) (.node (.leaf 8072) (.leaf 7944))) (.node (.node (.leaf 8072) (.leaf 7944)) (.node (.leaf 8104) (.leaf 7976)))) (.node (.node (.node (.leaf 7552) (.leaf 7424)) (.node (.leaf 8064) (.leaf 7936))) (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8096) (.leaf 7968)))))))
def blk_26 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 5632) (.leaf 5888)) (.node (.leaf 5888) (.leaf 7936))) (.node (.node (.leaf 5696) (.leaf 5952)) (.node (.leaf 5952) (.leaf 8000)))) (.node (.node (.node (.leaf 5760) (.leaf 5632)) (.node (.leaf 6016) (.leaf 5888))) (.node (.node (.leaf 5824) (.leaf 5696)) (.node (.leaf 6080) (.leaf 5952))))) (.node (.node (.node (.node (.leaf 5760) (.leaf 5632)) (.node (.leaf 6016) (.leaf 5888))) (.node (.node (.leaf 5824) (.leaf 5696)) (.node (.leaf 6080) (.leaf 5952)))) (.node (.node (.node (.leaf 5762) (.leaf 5634)) (.node (.leaf 6018) (.leaf 5890))) (.node (.node (.leaf 5826) (.leaf 5698)) (.node (.leaf 6082) (.leaf 5954)))))) (.node (.node (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7944) (.leaf 7948))) (.node (.node (.leaf 8000) (.leaf 8004)) (.node (.leaf 8008) (.leaf 8012)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 8004))))) (.node (.node (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8072) (.leaf 7944))) (.node (.node (.leaf 8128) (.leaf 8000)) (.node (.leaf 8136) (.leaf 8008)))) (.node (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))) (.node (.node (.leaf 7872) (.leaf 7744)) (.node (.leaf 8128) (.leaf 8000)))))))
def blk_27 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7968))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 8032)))) (.node (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))) (.node (.node (.leaf 7872) (.leaf 7744)) (.node (.leaf 8128) (.leaf 8000))))) (.node (.node (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))) (.node (.node (.leaf 7872) (.leaf 7744)) (.node (.leaf 8128) (.leaf 8000)))) (.node (.node (.node (.leaf 7810) (.leaf 7682)) (.node (.leaf 8066) (.leaf 7938))) (.node (.node (.leaf 7874) (.leaf 7746)) (.node (.leaf 8130) (.leaf 8002)))))) (.node (.node (.node (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 7976) (.leaf 7980))) (.node (.node (.leaf 8008) (.leaf 8012)) (.node (.leaf 8040) (.leaf 8044)))) (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7968) (.leaf 7972))) (.node (.node (.leaf 8000) (.leaf 8004)) (.node (.leaf 8032) (.leaf 8036))))) (.node (.node (.node (.node (.leaf 8072) (.leaf 7944)) (.node (.leaf 8104) (.leaf 7976))) (.node (.node (.leaf 8136) (.leaf 8008)) (.node (.leaf 8168) (.leaf 8040)))) (.node (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8096) (.leaf 7968))) (.node (.node (.leaf 8128) (.leaf 8000)) (.node (.leaf 8160) (.leaf 8032)))))))
def blk_28 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7168) (.leaf 7424)) (.node (.leaf 7680) (.leaf 7936))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 8000)))) (.node (.node (.node (.leaf 7296) (.leaf 7168)) (.node (.leaf 7808) (.leaf 7680))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))))) (.node (.node (.node (.node (.leaf 7296) (.leaf 7168)) (.node (.leaf 7808) (.leaf 7680))) (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936)))) (.node (.node (.node (.leaf 7298) (.leaf 7170)) (.node (.leaf 7810) (.leaf 7682))) (.node (.node (.leaf 7810) (.leaf 7682)) (.node (.leaf 8066) (.leaf 7938)))))) (.node (.node (.node (.node (.node (.leaf 7432) (.leaf 7436)) (.node (.leaf 7944) (.leaf 7948))) (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 8008) (.leaf 8012)))) (.node (.node (.node (.leaf 7424) (.leaf 7428)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 8000) (.leaf 8004))))) (.node (.node (.node (.node (.leaf 7560) (.leaf 7432)) (.node (.leaf 8072) (.leaf 7944))) (.node (.node (.leaf 8072) (.leaf 7944)) (.node (.leaf 8136) (.leaf 8008)))) (.node (.node (.node (.leaf 7552) (.leaf 7424)) (.node (.leaf 8064) (.leaf 7936))) (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8128) (.leaf 8000)))))))
def blk_29 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7200) (.leaf 7456)) (.node (.leaf 7712) (.leaf 7968))) (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 7968) (.leaf 8032)))) (.node (.node (.node (.leaf 7328) (.leaf 7200)) (.node (.leaf 7840) (.leaf 7712))) (.node (.node (.leaf 7840) (.leaf 7712)) (.node (.leaf 8096) (.leaf 7968))))) (.node (.node (.node (.node (.leaf 7328) (.leaf 7200)) (.node (.leaf 7840) (.leaf 7712))) (.node (.node (.leaf 7840) (.leaf 7712)) (.node (.leaf 8096) (.leaf 7968)))) (.node (.node (.node (.leaf 7330) (.leaf 7202)) (.node (.leaf 7842) (.leaf 7714))) (.node (.node (.leaf 7842) (.leaf 7714)) (.node (.leaf 8098) (.leaf 7970)))))) (.node (.node (.node (.node (.node (.leaf 7464) (.leaf 7468)) (.node (.leaf 7976) (.leaf 7980))) (.node (.node (.leaf 7976) (.leaf 7980)) (.node (.leaf 8040) (.leaf 8044)))) (.node (.node (.node (.leaf 7456) (.leaf 7460)) (.node (.leaf 7968) (.leaf 7972))) (.node (.node (.leaf 7968) (.leaf 7972)) (.node (.leaf 8032) (.leaf 8036))))) (.node (.node (.node (.node (.leaf 7592) (.leaf 7464)) (.node (.leaf 8104) (.leaf 7976))) (.node (.node (.leaf 8104) (.leaf 7976)) (.node (.leaf 8168) (.leaf 8040)))) (.node (.node (.node (.leaf 7584) (.leaf 7456)) (.node (.leaf 8096) (.leaf 7968))) (.node (.node (.leaf 8096) (.leaf 7968)) (.node (.leaf 8160) (.leaf 8032)))))))
def blk_30 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 7936) (.leaf 7940))) (.node (.node (.leaf 7744) (.leaf 8000)) (.node (.leaf 8000) (.leaf 8004)))) (.node (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))) (.node (.node (.leaf 7872) (.leaf 7744)) (.node (.leaf 8128) (.leaf 8000))))) (.node (.node (.node (.node (.leaf 7808) (.leaf 7680)) (.node (.leaf 8064) (.leaf 7936))) (.node (.node (.leaf 7872) (.leaf 7744)) (.node (.leaf 8128) (.leaf 8000)))) (.node (.node (.node (.leaf 7810) (.leaf 7682)) (.node (.leaf 8066) (.leaf 7938))) (.node (.node (.leaf 7874) (.leaf 7746)) (.node (.leaf 8130) (.leaf 8002)))))) (.node (.node (.node (.node (.node (.leaf 7944) (.leaf 7948)) (.node (.leaf 7960) (.leaf 7964))) (.node (.node (.leaf 8008) (.leaf 8012)) (.node (.leaf 8024) (.leaf 8028)))) (.node (.node (.node (.leaf 7936) (.leaf 7940)) (.node (.leaf 7952) (.leaf 7956))) (.node (.node (.leaf 8000) (.leaf 8004)) (.node (.leaf 8016) (.leaf 8020))))) (.node (.node (.node (.node (.leaf 8072) (.leaf 7944)) (.node (.leaf 8088) (.leaf 7960))) (.node (.node (.leaf 8136) (.leaf 8008)) (.node (.leaf 8152) (.leaf 8024)))) (.node (.node (.node (.leaf 8064) (.leaf 7936)) (.node (.leaf 8080) (.leaf 7952))) (.node (.node (.leaf 8128) (.leaf 8000)) (.node (.leaf 8144) (.leaf 8016)))))))
def blk_31 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 7968) (.leaf 7972))) (.node (.node (.leaf 7776) (.leaf 8032)) (.node (.leaf 8032) (.leaf 8036)))) (.node (.node (.node (.leaf 7840) (.leaf 7712)) (.node (.leaf 8096) (.leaf 7968))) (.node (.node (.leaf 7904) (.leaf 7776)) (.node (.leaf 8160) (.leaf 8032))))) (.node (.node (.node (.node (.leaf 7840) (.leaf 7712)) (.node (.leaf 8096) (.leaf 7968))) (.node (.node (.leaf 7904) (.leaf 7776)) (.node (.leaf 8160) (.leaf 8032)))) (.node (.node (.node (.leaf 7842) (.leaf 7714)) (.node (.leaf 8098) (.leaf 7970))) (.node (.node (.leaf 7906) (.leaf 7778)) (.node (.leaf 8162) (.leaf 8034)))))) (.node (.node (.node (.node (.node (.leaf 7976) (.leaf 7980)) (.node (.leaf 7992) (.leaf 7996))) (.node (.node (.leaf 8040) (.leaf 8044)) (.node (.leaf 8056) (.leaf 8060)))) (.node (.node (.node (.leaf 7968) (.leaf 7972)) (.node (.leaf 7984) (.leaf 7988))) (.node (.node (.leaf 8032) (.leaf 8036)) (.node (.leaf 8048) (.leaf 8052))))) (.node (.node (.node (.node (.leaf 8104) (.leaf 7976)) (.node (.leaf 8120) (.leaf 7992))) (.node (.node (.leaf 8168) (.leaf 8040)) (.node (.leaf 8184) (.leaf 8056)))) (.node (.node (.node (.leaf 8096) (.leaf 7968)) (.node (.leaf 8112) (.leaf 7984))) (.node (.node (.leaf 8160) (.leaf 8032)) (.node (.leaf 8176) (.leaf 8048)))))))
def lvl_7_0 : BTree 7 := .node blk_0 blk_1
def lvl_7_1 : BTree 7 := .node blk_2 blk_3
def lvl_7_2 : BTree 7 := .node blk_4 blk_5
def lvl_7_3 : BTree 7 := .node blk_6 blk_7
def lvl_7_4 : BTree 7 := .node blk_8 blk_9
def lvl_7_5 : BTree 7 := .node blk_10 blk_11
def lvl_7_6 : BTree 7 := .node blk_12 blk_13
def lvl_7_7 : BTree 7 := .node blk_14 blk_15
def lvl_7_8 : BTree 7 := .node blk_16 blk_17
def lvl_7_9 : BTree 7 := .node blk_18 blk_19
def lvl_7_10 : BTree 7 := .node blk_20 blk_21
def lvl_7_11 : BTree 7 := .node blk_22 blk_23
def lvl_7_12 : BTree 7 := .node blk_24 blk_25
def lvl_7_13 : BTree 7 := .node blk_26 blk_27
def lvl_7_14 : BTree 7 := .node blk_28 blk_29
def lvl_7_15 : BTree 7 := .node blk_30 blk_31
def lvl_8_0 : BTree 8 := .node lvl_7_0 lvl_7_1
def lvl_8_1 : BTree 8 := .node lvl_7_2 lvl_7_3
def lvl_8_2 : BTree 8 := .node lvl_7_4 lvl_7_5
def lvl_8_3 : BTree 8 := .node lvl_7_6 lvl_7_7
def lvl_8_4 : BTree 8 := .node lvl_7_8 lvl_7_9
def lvl_8_5 : BTree 8 := .node lvl_7_10 lvl_7_11
def lvl_8_6 : BTree 8 := .node lvl_7_12 lvl_7_13
def lvl_8_7 : BTree 8 := .node lvl_7_14 lvl_7_15
def lvl_9_0 : BTree 9 := .node lvl_8_0 lvl_8_1
def lvl_9_1 : BTree 9 := .node lvl_8_2 lvl_8_3
def lvl_9_2 : BTree 9 := .node lvl_8_4 lvl_8_5
def lvl_9_3 : BTree 9 := .node lvl_8_6 lvl_8_7
def lvl_10_0 : BTree 10 := .node lvl_9_0 lvl_9_1
def lvl_10_1 : BTree 10 := .node lvl_9_2 lvl_9_3
def lvl_11_0 : BTree 11 := .node lvl_10_0 lvl_10_1
def mapTree : BTree 11 := lvl_11_0

def alphaNat (i : Nat) : Nat :=
  if hi : i < 11 then alpha_lhs ⟨i, hi⟩ else 0

/-- **THEOREM 1A (UNIVERSAL VALIDITY OVER ANY `OrderedAddCommMonoid W`, INCL. `ℝ≥0`, `ℚ≥0`, `ℕ`):**
    Holds on EVERY finite 8-party graph `(V, verts, w, bdry)` with arbitrary nonnegative weights `w : V → V → W`. -/
theorem valid_all_finite_graphs_general
    {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin 8 → V)
    (U : Fin 11 → (V → Bool)) (hU : ∀ i, Admissible bdry (subset7 (I_idx i)) (U i))
    (M : Fin 13 → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (subset7 (J_idx j)) (M j)) :
    ole (listSum (fun j : Fin 13 => nsmul 1 (cutWeight verts w (M j))) (List.finRange 13))
        (listSum (fun i : Fin 11 => nsmul (alpha_lhs i) (cutWeight verts w (U i))) (List.finRange 11)) := by
  have h_bdry : allFinAux 7 (fun p => decide (mapTree.get (occBitVec (fun i => subset7 (I_idx i)) p) =
      (occBitVec (fun j => subset7 (J_idx j)) p).toNat)) 7 (Nat.le_refl 7) = true := rfl
  exact btree_contraction_soundness (nibs := 4) (by omega) verts w hw bdry
    (fun i => subset7 (I_idx i)) alpha_lhs (fun j => subset7 (J_idx j)) mapTree
    rfl rfl rfl
    (fun p => of_decide_eq_true (allFinAux_sound 7 _ 7 (Nat.le_refl 7) h_bdry p p.isLt))
    U hU M hM

/-- **THEOREM 1B (EXPLICIT `ℚ≥0` WEIGHTS INSTANTIATION).** -/
theorem valid_all_finite_graphs_QNonneg
    {V : Type u} (verts : List V) (w : V → V → QNonneg) (bdry : Fin 8 → V)
    (U : Fin 11 → (V → Bool)) (hU : ∀ i, Admissible bdry (subset7 (I_idx i)) (U i))
    (M : Fin 13 → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (subset7 (J_idx j)) (M j)) :
    ole (listSum (fun j : Fin 13 => nsmul 1 (cutWeight verts w (M j))) (List.finRange 13))
        (listSum (fun i : Fin 11 => nsmul (alpha_lhs i) (cutWeight verts w (U i))) (List.finRange 11)) :=
  valid_all_finite_graphs_general verts w (fun u v => qnonneg_zero_le (w u v)) bdry U hU M hM

/-- **THEOREM 1C (DIRECT 127-VECTOR FORM ON ALL FINITE WEIGHTED GRAPHS — ZERO SEMANTIC GAP).** -/
theorem valid_all_finite_graphs_127vec
    {V : Type u} (verts : List V) (w : V → V → Nat) (bdry : Fin 8 → V)
    (M : Fin 127 → (V → Bool))
    (hM : ∀ s : Fin 127, IsMinCut verts w bdry (subset7 s) (M s)) :
    0 ≤ intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (cutWeight verts w (M s))) (List.finRange 127) :=
  facetVec127_valid_all_finite_graphs_nat (nibs := 4) (by omega)
    facetVec I_idx alpha_lhs J_idx h_split_ok mapTree rfl rfl rfl rfl verts w bdry M hM

/-! ### Exact Rank-126 Realized-Graph Facetness (126 Certified Tight Graphs + Interior Witness) -/

def R_pk_0 : Nat := 3477977521702606088533064317883182827193572964288285057550845952889432555289531445075239143644488908281875218552149179450552911892076630665854841782289
theorem realized_r_0 : RealizedHEC7Vector (rayOf R_pk_0) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_0 1985229328 1985229328 346970412401428223516405027362436176388960870557221788947642437855439803258058225471620931125746811612274614261725538085605251374605824182049734182707111696350760804008524556447178610003870852434394710097530946651948826369243859928805949294055545841913043574453640016829540625285792411882332225797439488256 rfl rfl rfl rfl
def R_pk_1 : Nat := 3286177302203376109887397139902123679712098608421392683902343895604180625738041361489603527256215501801936292155465559296185079035697992121534835065089
theorem realized_r_1 : RealizedHEC7Vector (rayOf R_pk_1) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_1 1985229088 1985229088 346970370709122493459773928960604845954060087044377011293261263600719705745684411343683827361162100226397040383981879649993974524604902974706729303380216286286036290935289502416999020558081986577851965367492951170581569702015853610172417651725430330323242367658379927246303189027722267481475901426812125696 rfl rfl rfl rfl
def R_pk_2 : Nat := 3274189788484673557839094988493586552832844250302120682807077121469278924225307691321198506992611117800494017821848017235531670571036576126443341221889
theorem realized_r_2 : RealizedHEC7Vector (rayOf R_pk_2) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_2 1985221408 1985225008 346970370383401354943706498504340536053947763532911664978675640981940595324447526758096305755386326543294908677573292206376628702696396515859244582586144932039314667218160120214455020323617423610402396627362400927586157281653787589474075209128344515882864967625625477970301832365680876467659079118651326976 rfl rfl rfl rfl
def R_pk_3 : Nat := 3273440568877254648335429145658882549164720690013014304172919190048995263463896435022253430818975144105253122660566050872791088179133175728630925426689
theorem realized_r_3 : RealizedHEC7Vector (rayOf R_pk_3) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_3 1985037088 1985159488 346970370381492832647713915904010862366210176949660747786670217833209392750210478254065989118177782251966937710708175785891083520628222176167074806304575072298771344007170640080955108412899556688271381618612674130811036116846053054718906033667451010218868182116966644878351261193251465587190974543158247936 rfl rfl rfl rfl
def R_pk_4 : Nat := 3273393742651790966491450020609449483774450574229483288474999426144677184968749275603944490967110238281449669893386316451927003935063995593687315775489
theorem realized_r_4 : RealizedHEC7Vector (rayOf R_pk_4) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_4 1981104928 1984110928 346970370381482892427422287869634145315761239998881704836289178740680131663390437564199411000334815101005910118357016226964596367472376621734323636800551412984144985000896872859594341027700132159207923588891570327303083115388514646604034779423288588117418568115508464144349235803259996257517590372015079936 rfl rfl rfl rfl
def R_pk_5 : Nat := 3273390816012699486376201325291448514408339349867312681245322504626974951544897560584853338019398010820948931910607414856973181725016901891543204364289
theorem realized_r_5 : RealizedHEC7Vector (rayOf R_pk_5) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_5 1902461728 1967333728 346970370381482843891190395154622540252038368323280270219084186796867286389331409650639203922192299678000026753723855676491151980277512866951182631863019406269254609436755302655509767794621635995265972798896358367593217062983704498142111162156677262057463860362280731222074793965182232329644239484728050176 rfl rfl rfl rfl
def R_pk_6 : Nat := 52592475753857394527189919413587453834960345261211807360849528484989497523358162611107675530872745503754699600635526732121467988322374570365968940269569
theorem realized_r_6 : RealizedHEC7Vector (rayOf R_pk_6) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_6 392512288 1698898288 2818614060973924716510312960899114400836746758293995287874914697413755711280817662524355531742586859442575911851059954417365381000306771507725407181693415615269267792831219198137205004192346279315999382389807089116120153470185809154307321687916590050605791189090274380387955529427660206715526298642612736 rfl rfl rfl rfl
def R_pk_7 : Nat := 217373608012079136350313264762407240891565547104377374084769500513726387579595137347893349307632630926166027234485651312782177072528167817618802082064
theorem realized_r_7 : RealizedHEC7Vector (rayOf R_pk_7) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_7 1985229058 1985228833 346949024248588704540485903858299136036357672192310024413112803065838242575996392763455448716810747430824578374338528279049913713422034826610890261155193089915011409981008712800007069856002605496451738373864514571968647447056584473660528626523061962277831691150804631597610176842959022983411691212282855426 rfl rfl rfl rfl
def R_pk_8 : Nat := 205386092864354868061512372245575341781922899642373063126089632558204281256258239309899302986479630351695314111932261094659735423617531212682600910864
theorem realized_r_8 : RealizedHEC7Vector (rayOf R_pk_8) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_8 1985221378 1985224753 346949023922867566024416737611118406962919190932852328523474895239618721952350794865590940778946377540741892578418127469150021572857678115219639670032789634460306929205841652138846767396756718006960985977023337426691862310421623684178841055542365513867932132244536176393667456141139286464098606280234696706 rfl rfl rfl rfl
def R_pk_9 : Nat := 204636873167622101292815358091602914848277777394030506815917467059859175758912348330525605098093494029294689371420452969540906196991696355362301083664
theorem realized_r_9 : RealizedHEC7Vector (rayOf R_pk_9) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_9 1985037058 1985159233 346949023920959043728424148230355466012785799045898316215941924101795955275760587324464429678970080396279140461323022781485909453150015697713539604980800512139861370672660234295851254433207047511308103521159057383197561342473279942879233022507446663709103152461293439072606388223840917161013872275862257666 rfl rfl rfl rfl
def R_pk_10 : Nat := 204590046936576303369771784834715573003912546862398995151787054884866783408432315502057432981928318304426992312567436355674820894288708809048691048464
theorem realized_r_10 : RealizedHEC7Vector (rayOf R_pk_10) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_10 1981104898 1984110673 346949023920949103508132520169492681512093128480651683050265855524934305266665729607109194551339262457253964789732942331455195085538556207112983027150295996812866519611850455399997419377191977946150220474209241889565053774581210361572572775048182210874125912640413536682190126863261843904255584892728049666 rfl rfl rfl rfl
def R_pk_11 : Nat := 204587120297135940999581561503748711359420377824288989913078262067643529727072333707791714472917574201280117130706971786793366822765873210276339253264
theorem realized_r_11 : RealizedHEC7Vector (rayOf R_pk_11) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_11 1902461698 1967333473 346949023920949054971900627454377615247392742220618734408782367372198286598379065689535359906752263232113636385019517583852051181004188391407266703192526806081136895418173667970343204106971743672439922527144510963231961569815711818671486513743119340299767155979388605524377395975736497620165224940276219906 rfl rfl rfl rfl
def R_pk_12 : Nat := 55661279449572981331383535279242684697494489629566577843388173100483181761431132781101773010114610945220259381082473781396657094877065723778308251844624
theorem realized_r_12 : RealizedHEC7Vector (rayOf R_pk_12) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_12 392512258 1698898033 2882653442575291474372035191118607221086739586533484841482252325372287061877538254178304341818379945103860389226944998424967430448551542892278885924391560244321333119469096159524154387599487236056740479448800731606401091048064943371879640806685031331943713333278696880139041024952752155879790352212885506 rfl rfl rfl rfl
def R_pk_13 : Nat := 13585850500755715259590670428884264884729979470772784002099406723010299727354949005993913826712539535599722508511055069560559133499047667942568235264
theorem realized_r_13 : RealizedHEC7Vector (rayOf R_pk_13) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_13 1985220658 1985220658 346948898845950375853486596631549086462638787656597500260185231599470710204422395030481764600914927847586468397084985724290191615580616489093899487257291189965737558586149835845656104956406644018453565287250896650913106433950925689009240911053728035392282015860814423726331033762863908299503240980123878146 rfl rfl rfl rfl
def R_pk_14 : Nat := 12836630804022863315780341802598409789994184195798845535649059671961898236546043198196102684991634058401049965664118893420673739180505248818079531264
theorem realized_r_14 : RealizedHEC7Vector (rayOf R_pk_14) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_14 1985036338 1985155138 346948898844041853557494007250786145502227448884860404371838134487457373796374459023578125060586613024325463726232576141272948921209623437235757759563698419974235340639607544680908997103105885173956262580278895635258896775955888596015818098848244655924496315183064313040793314292598720982513597822414095106 rfl rfl rfl rfl
def R_pk_15 : Nat := 12789804572977060069292186391191478685560786600002872471175575744261236723155762996417196251476546634179903928756890721791167623244660098701546488064
theorem realized_r_15 : RealizedHEC7Vector (rayOf R_pk_15) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_15 1981104178 1984106578 346948898844031913337202379189923361001494630089595087285924510731009041874266094554403448024985670016242482380604381080306141489143377289091657538631684831475795357326666380307411408342375207705327847506553845291837683437547971492520843550528191988849118819926138310908804894388580156128205974510120207106 rfl rfl rfl rfl
def R_pk_16 : Nat := 12786877933536697366386676675567142712314357120382588394941536419961948578863762101091727806946326605373058465193378156776201404300998902945947844864
theorem realized_r_16 : RealizedHEC7Vector (rayOf R_pk_16) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_16 1902460978 1967329378 346948898844031864800970486474808294736794087000538628160377594628352762729756721626080318685445662490051146922476744947504020204589074087682403984368152442072689311255008328412603503395527075990480405064405730635383007658741062281376300772714190743191023614371251049836965071980396355603073525781759001346 rfl rfl rfl rfl
def R_pk_17 : Nat := 55853079691936580575038911183163176764430179267633251596828811525145677694754581004193182508283381781852546700803938590182068195373250515222753829716224
theorem realized_r_17 : RealizedHEC7Vector (rayOf R_pk_17) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_17 392511538 1698893938 2882945288715401871974690602881153620770251435285380883533409521406846079474393083447488562774685454615757536553256319619348756393365238806423256072047838828115371107983405633034119394138571526753614578642105739895308765243937511251223942475189552434739357535351986478880364662175155651360604735013913346 rfl rfl rfl rfl
def R_pk_18 : Nat := 849115656297232204458019796995822814507648887540697650130079568298330568920463098357887948967304496272484226418577567757359655412154104068421259264
theorem realized_r_18 : RealizedHEC7Vector (rayOf R_pk_18) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_18 1985020978 1985089603 346948898192599576525355096159452542368599627549126617504357296855429256443009802039203320833304183182334596413093247836251516478611296070005548326762049947704565696107093283495934697726664714181288995903519811003106445982372610628895215080501186039782962011402999638243710228726054881976924537240475140866 rfl rfl rfl rfl
def R_pk_19 : Nat := 802289425251428957888653659823009669622569419909239528146687459480697996246530324493539120870244970701910181236611639648870633683089894888642187264
theorem realized_r_19 : RealizedHEC7Vector (rayOf R_pk_19) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_19 1981088818 1984041043 346948898192589636305063468098589757867866808753850083133225487166802395390060624474725329227708325107476922218864762281979056969035670675306885810112639321691449953086356693132050269461057472880958541557217408630130935171664404775908841047760359259261840075079577843325621869775763669127283657437402628866 rfl rfl rfl rfl
def R_pk_20 : Nat := 799362785811066254978068273838306068847909823299237635818278873634887296279607698101145816983185640476250005029593018145439918030000540431750795264
theorem realized_r_20 : RealizedHEC7Vector (rayOf R_pk_20) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_20 1902445618 1967263843 346948898192589587768831575383474691603166265664793580190158187525348543866133904620248671315629274944305998116797281264437460481053596461201094267198315830013132226549857800652705914799966256817419848168719613856847217975559175139316440627787326154082579902848918803819868522712134703032997677247540495106 rfl rfl rfl rfl
def R_pk_21 : Nat := 55865067207084306206150320129942929625582147596938134262109007740642775472544754340331218070977787046079818188835113803090533312877083174363033478631424
theorem realized_r_21 : RealizedHEC7Vector (rayOf R_pk_21) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_21 392496178 1698828403 2882946591599955936249041203715514174141249882942063317781924072806267043288197644634539245015984650526822910647704272371568049552816622432626842914240716699731225373463400247544366187423632803713710000757127700891192179089582466562251502801351429200499899651796813730815793529425491207759107555372303106 rfl rfl rfl rfl
def R_pk_22 : Nat := 53069728518577012778637431365460432655473923174361585801409442557395971605790846306052930143593544711375860652942914182420940441592898354993496064
theorem realized_r_22 : RealizedHEC7Vector (rayOf R_pk_22) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_22 1980781618 1982992468 346948898189408765811742481277029344753435802253872895493270585962070930963274358091106074263921491314808101691703166483531207279931997912375248062168330046358418823524806684160598909300389623998237920663584695465243165436055856105153744178497796528119321021507062516437283944733208525372234901339758658306 rfl rfl rfl rfl
def R_pk_23 : Nat := 50143089078214309868050810742533871577643826450050724796352385806576262417684768347605434899407669650122193215316481383319610408013070495098404864
theorem realized_r_23 : RealizedHEC7Vector (rayOf R_pk_23) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_23 1902138418 1966215268 346948898189408717275510588561914278488735259164816392550200674632575814067034070700210390867569335449524866517866903899167645034972975480352702123577833312122998704607603971160441036210948782129713812100307655727963765899028814690961492105097783007742746852009948689816100349808818859460786558678054732546 rfl rfl rfl rfl
def R_pk_24 : Nat := 55865816426781039058095430147488334612643438074301657736284608110361997451063007842811043881391823742300911045489246625356126005631192282288483842719744
theorem realized_r_24 : RealizedHEC7Vector (rayOf R_pk_24) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_24 392188978 1697779828 2882946597325522824226807085859914622243128170905639969848792738659375704651259289933426475690069016104836357691884055174174665500662229189900529589707553274939544843737624243732967055677605514021729177315289673122082770549789315279754178500519996182875153274625395388990370026713474984225424162865545986 rfl rfl rfl rfl
def R_pk_25 : Nat := 3316858032411063298664842193264426822888200732504793444294213077236479128492803703511158128503017657827695141712584338121345192320632279572414464
theorem realized_r_25 : RealizedHEC7Vector (rayOf R_pk_25) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_25 1896240178 1949438053 346948898189393806945073146448548378862400801042487637605213730590771760461227124491472371884487030609604628827573933494303466630580462443473253458296117492756536171129474565883521496041591207203608081057750546646562615572358027174291425842460740859486208676242461758408124674526774798832686664442301383426 rfl rfl rfl rfl
def R_pk_26 : Nat := 55865863253012084861341999533457186489495781139527988055330903471634842212214424717087196281036068089546244612425116869103934024108052511316444131098624
theorem realized_r_26 : RealizedHEC7Vector (rayOf R_pk_26) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_26 386290738 1681002613 2882946597350373374955877242431220449099738136156216747471449153215657782362941308219769492483499164478730370288278041085163976067750083195969948118202056584299184154842293552973638472990184369670224372746405514126671403225732637527920706636522153381222541625865191386336829343765141549687633189978505986 rfl rfl rfl rfl
def R_pk_27 : Nat := 55865866179651525224044910120082651134578271923234516736031001378293439773813655740149287614410887356914766225097300733148938248824398676580220224405504
theorem realized_r_27 : RealizedHEC7Vector (rayOf R_pk_27) :=
  realized7_permute_pack ⟨0, by omega⟩ R_pk_27 276190258 1412567158 2882946597351509122782166772564705729457940162271168830043692447795318674146432397380604960700614654048159300163771146339805386847080288519546059239772079458568213473401691133406852796106460359944985321061437348428477281830658582025099692659861609618448954345804161149229611092231546220988797906218910466 rfl rfl rfl rfl
def R_pk_28 : Nat := 3491563396592022353137730630827855862519522123308777385158431333647213682948350879425928350361543373225523318878471550984533702097450263638269614887185
theorem realized_r_28 : RealizedHEC7Vector (rayOf R_pk_28) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_28 1985229328 1985229328 346970412401428223516405027362436176388960870557221788947642437855439803258058225471620931125746811612274614261725538085605251374605824182049734182707111696350760804008524556447178610003870852434394710097530946651948826369243859928805949294055545841913043574453640016829540625285792411882332225797439488256 rfl rfl rfl rfl
def R_pk_29 : Nat := 3490767350664243697946051227313599077103270556815765891948297756928507153931906430978921095938037009502551812358782572835295236745485427210134578266385
theorem realized_r_29 : RealizedHEC7Vector (rayOf R_pk_29) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_29 1983201808 1984123408 346970412400787079307595019145137926636558173734661273019062166371515754595876256250744963001739143405637790755785498887273824050766982376245339124087713303829314585408631593329929053208551856998430716007268615280111224977029657565014675241457844406608836139435414612909989555697010618180505590223631155456 rfl rfl rfl rfl
def R_pk_30 : Nat := 3490764424024803335243140640688134432309373089197828543233537211131208710754194621649577802887206470304290505665611364292715367075634794482150945063185
theorem realized_r_30 : RealizedHEC7Vector (rayOf R_pk_30) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_30 1936015888 1967350288 346970412400787050185855883516130963598324507187748911077021533246574634747282474177125315404739373136083856792814479440192592884295078771318404613126299653960441770609349252061156266873088539477541695523357783320543269874446232242887788887777215942737153983838878301721854848097564089096749517703078871296 rfl rfl rfl rfl
def R_pk_31 : Nat := 59356630577763375271932932280158979243218401057912415228504076966539971393424107774547293387575595988631240983195184920570438650067552559375259430551825
theorem realized_r_31 : RealizedHEC7Vector (rayOf R_pk_31) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_31 929382928 1698918928 8326210816201473625369486506981228959414398575067342772012578855110359615208845249884587531818813855563052384127609702618576777119455266892818878391296760007922453518871205511681247080504329433387502772688806888888336241731936833207395186090085543942667432645942211154597715367412069550176807259060961536 rfl rfl rfl rfl
def R_pk_32 : Nat := 3478826661747563870081211666502699270246413262168788505397820254475403017931244928158039645203318527328860531684667581613254205772442156210062503251985
theorem realized_r_32 : RealizedHEC7Vector (rayOf R_pk_32) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_32 1985160208 1985102608 346970412075070910901673402706061976840350916099827672121791338073384507420770244502792320847559354373022361004003453913664614371189183815302715606939229097965173667939864820638826766271170328673896441573522005099484664021226380749897705061234710971705779474270428280012064172846258592542992601361307402496 rfl rfl rfl rfl
def R_pk_33 : Nat := 3478779835516518066834642280533847398011492815283675838981655678317543567470856736853694203637585782225083468495353990586349554155628409681208669114385
theorem realized_r_33 : RealizedHEC7Vector (rayOf R_pk_33) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_33 1983194128 1984058128 346970412075065940791527588688873618315138492093449364465949780387763054006242303469770856770705184114779494801250254474000367517065150509162120407902829900716054359025228584036197034688857769689353086864579254713222866938733579832975235771881583069007638839168126264450919118899468963634303818665554084096 rfl rfl rfl rfl
def R_pk_34 : Nat := 59344643064044674082707238183013361896321286489801645213359123535638231210985972149579575163135444038771923724272236593689871307559781756529320617054225
theorem realized_r_34 : RealizedHEC7Vector (rayOf R_pk_34) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_34 929375248 1698853648 8326211467643750657504347419509845602253761857481753087139169175211696161678969074419658426238620030564381101905907170196747029129612008276335997083440242267528784522362670938988997476585536818545718003430807902341593039911620107920688331854202842035086795313066058337293175353810720004153676769637171456 rfl rfl rfl rfl
def R_pk_35 : Nat := 3478030615819785214889532262988442484828963957302070706340974532099823624471865943143860126544147862507010496257519540054954556921941476224123385479185
theorem realized_r_35 : RealizedHEC7Vector (rayOf R_pk_35) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_35 1983009808 1983009808 346970412073157418495535006088543944633567673643461318411616084096109878569843518805836029654783432832036512106321217191991017004031748106580777215480410438663892460449322493475767965657926586718643434111324983178389170526358956315252924857209625370418174544136817037484499916488757070617888365496611635456 rfl rfl rfl rfl
def R_pk_36 : Nat := 59343844091572700102077003699209118657685630261894260429751141610717701426813156144061684935777158690938943878036134800802939934536624546693683135643665
theorem realized_r_36 : RealizedHEC7Vector (rayOf R_pk_36) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_36 846615568 1412593168 8326211470840541034886128943141534232431781642417715936944113627512875078197814927681307483768283670632029643336967248420036678906507580567293289912319951939127605599076476171991916097694614072835629994148244318886436431405261908314071983348463916372868714962322559248285260275892244665566462114839920896 rfl rfl rfl rfl
def R_pk_37 : Nat := 3287026419383964626425835762582207287038709184275354112790857562896918658258488120991493940596085005134299408816233133458846657945330947921032402505985
theorem realized_r_37 : RealizedHEC7Vector (rayOf R_pk_37) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_37 1985159488 1985037088 346970286998153720731780107500567985548062808006582025666621663897178723288350109705504823059593157944288404670603706422081027498662866885396421922712937314407673437550890507159839460303502980703078477668231129411731789948515222410464169916624128609433347019131230850357250674261833236440487292215415079936 rfl rfl rfl rfl
def R_pk_38 : Nat := 3286979593152918823179266376613355410186436592527746628666935224055615360251947545560106447689587664403415111657441545704947493150420339801851174064385
theorem realized_r_38 : RealizedHEC7Vector (rayOf R_pk_38) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_38 1983193408 1983992608 346970286998148750621634293483379627022842354354199981226732595175639933491218259155269359196839387862814856485755954859439887001386494866991551726420446492134587419881482821268025634636319143244176584449582282047709397636943696964341265242378109111948469617342618888475565807389862378026873901431941825536 rfl rfl rfl rfl
def R_pk_39 : Nat := 59152842844545444194915025207136103660075498912843248092081868890958609763627564792595461376757312540114657682418618103459236384188529077362014155706625
theorem realized_r_39 : RealizedHEC7Vector (rayOf R_pk_39) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_39 929374528 1698788128 8326545006089591110553134634160489035889768685204598428831873088370577092124414771354916606749584082840631812120292648166344471356761895596809730670853936663263668315704185636015777785006691919480112846873571572511486674205559136157855976833692789378357475335731455970143294004342937481756883014528336896 rfl rfl rfl rfl
def R_pk_40 : Nat := 3286227446816745608531245772442485778043787036561237954580189721481614676731856308962865867690894444273992380177276363679226338783132759624523335139585
theorem realized_r_40 : RealizedHEC7Vector (rayOf R_pk_40) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_40 1935823168 1966171168 346970286996240199203902575254042990296871069860625013682136605380074104645890150932049338467875049293654649464093883448673959547813507944744796575843856118370581505814544504735336806571852440233964344432847060093538224251253804325495170799013445350101127572573485237906075214577892182472078221412113908736 rfl rfl rfl rfl
def R_pk_41 : Nat := 59152093624938025285412659053220518788372802734202959809207474031520040798119609718753974627417380828894096687692675519609186148367452329351949836157185
theorem realized_r_41 : RealizedHEC7Vector (rayOf R_pk_41) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_41 929190208 1697739808 8326545009270461603874105634709945173896722143560208444204614966442949442821519024493239646716205893950938943849811238158499286111305122529585818150872536715010550226385724561958168068963705411548223782162487134637662602006886712193946241863555911466034607284610394410863015521448089033892824544597574656 rfl rfl rfl rfl
def R_pk_42 : Nat := 59152043872073470123453517540320370008473500556119875012951424113583440199175772542426276809323952550362574939611999838951856400203016023028296117649665
theorem realized_r_42 : RealizedHEC7Vector (rayOf R_pk_42) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_42 846614848 1412527648 8326545009286381487934916157792177668130842908616277036218813151714268623446169160685401280530336680622642424985207104147921561386656905122334743289379958495364963235558796841004529620984171528170260431860018929075077398764548845099641349877235578965808335612976945605647513674292698329769187806990631936 rfl rfl rfl rfl
def R_pk_43 : Nat := 3274242858308460340122747412288197561974384918394417822085346130620528621464341179191584928071489678928142443845725978668942293922299162854503195152385
theorem realized_r_43 : RealizedHEC7Vector (rayOf R_pk_43) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_43 1982993728 1981895728 346970286344797951293506849970521333534880120750424567320756930777129886312176274871028044071879685176732511466666180860949745529284121490805597495033035557752779958985208600378450945151059027589193464243120823393511200408342680923809457608507882455051110097787632607532002984841426519553347947090361517056 rfl rfl rfl rfl
def R_pk_44 : Nat := 3274239931669019977419836825662732916891894135767166139022177627924298614394232077373093139151766224498231549865383475298025883742261057792747767926785
theorem realized_r_44 : RealizedHEC7Vector (rayOf R_pk_44) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_44 1935807808 1965122608 346970286344797922171767714341514370496646422837707488676063048934598646013146569377735763685288851862821754504785419018144650008750754804140730083854741101529390970575612674976598514872853132947762931086016662386036155766924762243498001052494426706768786821848182361592135892259837113053997501060525392896 rfl rfl rfl rfl
def R_pk_45 : Nat := 59140106111219322733364443526586131935669955035065652490764164122286043210361186783852141587291755291342149265469878759196234227672066424651897794269185
theorem realized_r_45 : RealizedHEC7Vector (rayOf R_pk_45) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_45 929174848 1696691248 8326546475015584926177542687899334198977931399241829883462708068521007278709330828943073016389993158716427740828312943529600547464856976350196048772676574080408710602406231897186638391742532314178471036154838517342132714847780841729523764382330538480986454040308947391277815548160405511509374001702306816 rfl rfl rfl rfl
def R_pk_46 : Nat := 3274193105437974174173267439693881040039551087742337909988392565163535271749484063695479033429686370701369857202647448177804037027272708571307455811585
theorem realized_r_46 : RealizedHEC7Vector (rayOf R_pk_46) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_46 1931875648 1948345648 346970286344787981951476086307137653446197485886932184821646208273734032203418197586218512948040710648810785098877516772780877280756417110113842017511819591356570342392294690371822320881958243914432805934269798981762268884291548598965919932041262541909001647257888251619225279322451446254470186939955086336 rfl rfl rfl rfl
def R_pk_47 : Nat := 59140056358354767571405215727289856906102747786512251311397766545952072768481689628130527608159239733371409635254004667087640127789871919602915782692865
theorem realized_r_47 : RealizedHEC7Vector (rayOf R_pk_47) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_47 846599488 1411479088 8326546475031504810238353210981566693212052164299621964611992113163506716416293393840907938258947348509723787680347448701003635971135952061145656097014937292629058848064404702208439449553898325701217656175302208746607111854222916086138534417887514065623871383653883382235682362059121208550647548338308096 rfl rfl rfl rfl
def R_pk_48 : Nat := 3273443885741241322228157422148476052978260611592476117980389852040127329231366472655845366437734022158291139716556132107591982916221166081253072502785
theorem realized_r_48 : RealizedHEC7Vector (rayOf R_pk_48) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_48 1931568448 1931568448 346970286341607111458155115306588197297912585538528845049259144803767379935277482769771693075493934837713377681720257008931662626993408528094067129381005292141764144270339121216467439030110434991950815865020960235311942954596231712790149259166741092679810412082288690591491030259059701436830756080758096896 rfl rfl rfl rfl
def R_pk_49 : Nat := 59139310065386440142016798579850621368143342708274993115153437003362314998321425421022413801154783850522773536399219585187969919135247647655935316393985
theorem realized_r_49 : RealizedHEC7Vector (rayOf R_pk_49) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_49 924935488 1663137088 8326546481392236243256926740563322052692729359960873625640601625071605523740679893438463848852730623457205127743153367115822792421698347513053538156391464888106685374697492658642611909024236005534419871589336194790738385589278578622405433958545905060571982467900786304484472667858036434918228204466799616 rfl rfl rfl rfl
def R_pk_50 : Nat := 59139307138747348661901549884537462117298644437518427356371269548551664302511550789962818079840915994149031737445545265369998474845286058850532812980225
theorem realized_r_50 : RealizedHEC7Vector (rayOf R_pk_50) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_50 846292288 1394701888 8326546481393245796880295212080478971281548459881875502855923433304370878283117841106484914783471747961589772793944351726807958771339564995686103596875101805311440674206251560984342702848850626443207957245943842357229029984994818918816195446252182810824173634980254291680893623827001325680421117301687296 rfl rfl rfl rfl
def R_pk_51 : Nat := 59139260312521884980057570759488331659315962631335246643701319126316536945117277198291977604466166361518150718367684567310195789221222222771635553828865
theorem realized_r_51 : RealizedHEC7Vector (rayOf R_pk_51) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_51 840394048 1126266448 8326546481661631744754251954849367180460145344426184045274791699914623983377226008871166141234882768940314027631575743316023545252996166883340398686576746688025874894661519804496361632826400734580459678205388313519726536614068297147119256165783780090332381968136105094408992908089279372638672345599640576 rfl rfl rfl rfl
def R_pk_52 : Nat := 218175897437332018985650510958124547653499376207270106504082131626425681144765531452178709626696778508011136245353955967812417089613734418920470745360
theorem realized_r_52 : RealizedHEC7Vector (rayOf R_pk_52) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_52 1983193348 1983927073 346927594077081172783060582661368737146658414304713051648807707273308097103843634666161270243313882687189567466119090310345354403930704663862689070770353583884114123456433719100832178173494255578785425993718026198157610839389755237070268289048879110664835410146368007477732160235644681296551551231596756996 rfl rfl rfl rfl
def R_pk_53 : Nat := 218172970797891656282739924332659902571008592500741429809937694646455144124384247163062857547237252922994294294998586071924500032052734129240792895760
theorem realized_r_53 : RealizedHEC7Vector (rayOf R_pk_53) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_53 1936007428 1967153953 346927594077081143661321447032327287041432211530518808965608159232275605298693202915293205428359012603610083373489982282053557318445684925451185637280647667210361353560909959818807630480354042420038420592233754703542408286014967264439544931727419809901401679786410113237670629777536644774433336930175352836 rfl rfl rfl rfl
def R_pk_54 : Nat := 56084039150449415335793974581403606872736986415418876536134634599891171166266136495782190213467204772273731664170484589128027780973046400523381959037200
theorem realized_r_54 : RealizedHEC7Vector (rayOf R_pk_54) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_54 929374468 1698722593 8465296999559219085913011923090317041388986624002325925270909192711190731628818777219056004524530218853536350905012677268950518974214070719639467780603825844983711276596580838466655087100879953622071376637924958210367252599931244901694877473981422506328350618173044213931114666403976471370302961039245316 rfl rfl rfl rfl
def R_pk_55 : Nat := 217426677740599167040540493412719560592208898843747657603297892353896411081471099244456515367743514570423889486574597746578262334155200649375175999760
theorem realized_r_55 : RealizedHEC7Vector (rayOf R_pk_55) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_55 1983009028 1982878753 346927594075172650487067993280605796196525022420152060330457987408049015725289181744418351313996749185344233723177444208367335980067165854231070107136030317250314428581835405404190964366761932947753756995767908374946663761992344401889548355392436959469614581624611153811339708530369943885023392302750564356 rfl rfl rfl rfl
def R_pk_56 : Nat := 217423751101158804337629906787254915509718115137218980908179497489688537645128544052845367308240815635104718522403165382739543195024153041474789900560
theorem realized_r_56 : RealizedHEC7Vector (rayOf R_pk_56) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_56 1935823108 1966105633 346927594075172621365328857651564346091298819645957817647258004085676313024753155404147115584996961845100249665698324641162997598468578867278572215269143577451769297326557202580337140371733126476145235190124934754842638580432002797882456795919860946243855728395845134098390207774128076210060147859868680196 rfl rfl rfl rfl
def R_pk_57 : Nat := 56083289930752682569026577256168753577769895975259082490259835215024160088184968153498735881074763712652042098090647031438359969315923269908648482111760
theorem realized_r_57 : RealizedHEC7Vector (rayOf R_pk_57) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_57 929190148 1697674273 8465297002740089579233985183784195600194541850258967645819500400480751116443642709509464458657627988223224834519297842615832411749447669888430900196320695310879124660968618629070569423595273545825650315025539761609702640060455379506451535723677812067168057803182112020592347157126073066038451090317443076 rfl rfl rfl rfl
def R_pk_58 : Nat := 217376924870113001091060520818403038657375049910888725941495452559313953573929576272969976710308864983886045719912204220799125454779549773969503551760
theorem realized_r_58 : RealizedHEC7Vector (rayOf R_pk_58) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_58 1931890948 1949328673 346927594075162681145037229590701561590606149080720532220155226906568574858170373132792161877504465412878727685380099278343925019958481568053254728921005040691198905258585713626938701666827158678114703013183470304795401608810638722300829433205264557668067236756297364074675112131469339747004954167891525636 rfl rfl rfl rfl
def R_pk_59 : Nat := 56083243104521636771103614913469311181673440412357985260497915602567009323621810524246134412558304626422149945687505275171816124877753043613442116682000
theorem realized_r_59 : RealizedHEC7Vector (rayOf R_pk_59) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_59 925257988 1680897313 8465297002754999909671427244177960325921088053549751707305865286820220286743223186482085862117815388620244881872396294004037625970572843813124777697609968228512086558275033718054502316679894848750255709893894405807951453733042084954117609000772373669301480555409613693743056179279055294627610635677007876 rfl rfl rfl rfl
def R_pk_60 : Nat := 56083240177882196408733429767048184629138192597546783647878094984732377938904720552712477884628893981513163682248293168113939691570001644566310413140240
theorem realized_r_60 : RealizedHEC7Vector (rayOf R_pk_60) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_60 846614788 1412462113 8465297002756009463294795714557044033757246724724245375868583449041292601322569144048322789266190542988161727233575297767796582311629688028377518833720733647373201807849195376023554997830700842146928363253634474651863904663851866443180851643023303827587291805742358106270491084864020315802279624694628356 rfl rfl rfl rfl
def R_pk_61 : Nat := 205439162592873535929131546632966699440240569538865064928930537029968842153193806361241975859584644477429650146809695937999176075578368829327081017360
theorem realized_r_61 : RealizedHEC7Vector (rayOf R_pk_61) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_61 1982993668 1981830193 346927593423730373454929660786244338049648059901249843477199924470825665417631064719908319785067558123965090736953341470947766846564902193093676312864167738399277000984038480686843079467270531045392020708117100998469061919506461237081176196064896845076172419263521496942851946342569385085878235463871168516 rfl rfl rfl rfl
def R_pk_62 : Nat := 205436235953433173226220960007502054357749785832336384229814227082467516616986225288984483664816741962491910839430624621904823977615332760945910943760
theorem realized_r_62 : RealizedHEC7Vector (rayOf R_pk_62) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_62 1935807748 1965057073 346927593423730344333190525157202887944421857127055593491079877225320033987192147225278172699839698464992173113067999963845384035153355018290094305865494039701424162890990737456323934613060219692161875287876188696280560062074857248408970527275025264409072657394228296652082837119945085607090231416478564356 rfl rfl rfl rfl
def R_pk_63 : Nat := 205389409722387369979651574038650177505406720606006065199163540823025088779461938543752942257768990755998807136326029062206620386399794001268412780560
theorem realized_r_63 : RealizedHEC7Vector (rayOf R_pk_63) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_63 1931875588 1948280113 346927593423720404112898897096340103443729186561812699421368007080123031255188958406276484426701146067289174886928841545809233323818617134624790576634706814905706577185743489335019733354730657921803961352689833139599531095894706788624134580894845670302305112820831619534821186679670830549475676892390817796 rfl rfl rfl rfl
def R_pk_64 : Nat := 56071255589373912502814819435000863674699827877020769977605471952401867548447860228696202380794161202349883786709648086714133115849997168406799332675600
theorem realized_r_64 : RealizedHEC7Vector (rayOf R_pk_64) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_64 925242628 1679848753 8465298468500123231976600088283768524328455057225592269152607918368443180179883819083125037803504223241161619941657788264603499216643258682714834751452656423303096296762626403719066678550827657157690111814343414082305457592106821094553116658166950517098515417534899855377236452779505629820971282021548036 rfl rfl rfl rfl
def R_pk_65 : Nat := 204640190025654518034541556493245190444116243242482591024666989973479360126315318304359398820338644171780952298041840866872289176981305748899478175760
theorem realized_r_65 : RealizedHEC7Vector (rayOf R_pk_65) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_65 1931568388 1931502913 346927593420539533619577912534924112770652675606003169417925847631973250782341925516717460967824430273221119200431167365551365316822329058354541893085667226880945420374949561016382764578209103769637177751805693614094615927557426035512379385539137003654561845180103549638348220507042224764394275883735908356 rfl rfl rfl rfl
def R_pk_66 : Nat := 56070506369677179736046122422163838685590506136639216017527515990257890531540130192558029924251522218440219386062852206097586537223681755443424692076560
theorem realized_r_66 : RealizedHEC7Vector (rayOf R_pk_66) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_66 924935428 1663071553 8465298474861864218618548869815948064793756656510940922933663417085511142882948267794224127950292973522449487573596586295628440854449785547493441494135687203256787259270583877467897345550767925379372450555451125307411235973343594732313376505044134690498134711264820856379293219654419317376221106355372036 rfl rfl rfl rfl
def R_pk_67 : Nat := 56070503443037739373675932198837713542467426921210910382127896227600058392587401374409071955287977868726185893887735960977206840443223440454942613110800
theorem realized_r_67 : RealizedHEC7Vector (rayOf R_pk_67) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_67 846292228 1394636353 8465298474862873772241917340195031772629915327685288533085526927163369160921390171312243069064381571127624567706542428429072639367489475411895992013380659533763393773007869004656634171004010602823082107081652317815499449765001781821577861859167568907546166378201381528393966906951191214634278692986355716 rfl rfl rfl rfl
def R_pk_68 : Nat := 56070456616806693575752888625581128808030650000279891643578708879810027944907460789308435517518404342650637783266804458078872114971211985446772145127440
theorem realized_r_68 : RealizedHEC7Vector (rayOf R_pk_68) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_68 840393988 1126200913 8465298475131259720115873809274556329289931529397831517455757189005603402509055721664130044274946764301253649627235577017220294551418072941662743937527687449062433244192285108621291716836812883556443288532159354474955429457585894505060220554649137727307217881925769920024429425084972407448518291003604996 rfl rfl rfl rfl
def R_pk_69 : Nat := 55879502173241359153614282174240868437816948246490544441380627225427000702435179786933138532768722492458839257668274454733394930700725294057401270472960
theorem realized_r_69 : RealizedHEC7Vector (rayOf R_pk_69) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_69 929173588 1695577138 8465882160765433695559502252471863188741796203455336387205298626352336354891659678250491773414431843243320933899972249332640149713970772905259016783289749009787381641188693351504917405178602814847223134151195045019147241016576664416157255666663432138222119738087443042124102212023647870149723016912700676 rfl rfl rfl rfl
def R_pk_70 : Nat := 13589167358788126324275670118158110569717082539332311759633279579946990095646479290186767864270382291702712498255632399669362896925385803753673724160
theorem realized_r_70 : RealizedHEC7Vector (rayOf R_pk_70) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_70 1931874388 1947231538 346927384962191753828262196838504409569256975383062402219368735698714361411042765231345752375845592825278360782267086358103548945666961668165554790876159371513478195257920755352818618463206789392307378440634034821638779213417209857393598767756855021671380488065319596473154880311585934396899509784440472836 rfl rfl rfl rfl
def R_pk_71 : Nat := 55879455347010313350367794038661140570419972834653447329240465709730846101232182494192305190545804372549172775716350932236431231418221877043807097196800
theorem realized_r_71 : RealizedHEC7Vector (rayOf R_pk_71) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_71 925241428 1678800178 8465882160780344025996944312865627914476372052751726780275538870638896762911121851313379088562721291435101771759373040429172051308390263164910873087405111509048333405508752964031461175332171602677451652582021605227691894365726425901947501866862275948409096722490255395313405418221788947411239100525577476 rfl rfl rfl rfl
def R_pk_72 : Nat := 12839947662055274379165652572753123508426605175808837584032909926517743417929202899359092089401152624293438762490768046383842400812845873622934421760
theorem realized_r_72 : RealizedHEC7Vector (rayOf R_pk_72) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_72 1931567188 1930454338 346927384959010883334941212277088418883846928165513171918949625081535897266322981741796045330862328831256203234884076566147386972626238197801207913972719327332252641836579137129115619538975567362925104821415778084135444943361848417657242865122429860285660805461193241037331114819243196854564808925340763396 rfl rfl rfl rfl
def R_pk_73 : Nat := 55878706127313580498423983711351802153149560421245261987007270454320173805295291237250587804126243685915949309922299486125317199486752754843800665391360
theorem realized_r_73 : RealizedHEC7Vector (rayOf R_pk_73) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_73 924934228 1662022978 8465882167142085012638893094397807461108441782906925582545069953870306553045066975235533660516125831082675669852698998910076145326687884620077933300312317428154623045804461581599406629302608021328433870700333470434912992773002774400541949908926224608946926233682816899226330847838729620557653698456585476 rfl rfl rfl rfl
def R_pk_74 : Nat := 55878703200674140135721078201641019535697726945375446072770129264597493602530234450713896846930769614196958973773194361252278360663689322615852454969600
theorem realized_r_74 : RealizedHEC7Vector (rayOf R_pk_74) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_74 846291028 1393587778 8465882167143094566262261564776891168943502650916699804252937814506341237524215445385412399844350709380260519406145445101969714174384341085034400946809536041425361563982617991569795175386157553104833021223199220650772781342840859947473403308049548379326859174283713275733556533287655703879172900123575556 rfl rfl rfl rfl
def R_pk_75 : Nat := 55878656374443094332474590046229915212000881857380262872820599083769894133853046371409532597450320536042101359568440782311397362509995991776223883690240
theorem realized_r_75 : RealizedHEC7Vector (rayOf R_pk_75) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_75 840392788 1125152338 8465882167411480514136218033856415725338540534505928915055303891076474853116417750919179203561507217889737591425514017618777554255463945580140615963675532922887155324945815238422491876747999054403475390180969704696670969828386919657139057684106807859548990446037428651119106569807581579946805188678911236 rfl rfl rfl rfl
def R_pk_76 : Nat := 852432514329643267756705793000262356458275870926172303836694429678861686318904923185229267401063739487045847281156932242219657716428316895402332160
theorem realized_r_76 : RealizedHEC7Vector (rayOf R_pk_76) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_76 1931544148 1913677123 346927383981847467786733134938574086150549744946914578397836716620280706073139957002314141648511752691747123704656345468966936072715698362284726400875349696653514824435712454760566203571713808788774959813084360800107390293279195800192942014905345468929861680966483062938389428242510035318313572309177599236 rfl rfl rfl rfl
def R_pk_77 : Nat := 55866715685526414504609756218013440973230742292074987239405683242444585577974824394434855308144760730954056950162266146372940409118754315185682265477120
theorem realized_r_77 : RealizedHEC7Vector (rayOf R_pk_77) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_77 846267988 1376810563 8465884610051633436772618762536329794821625595950634144925838694012573331056292103927302169337184804686800922936058229970923498779405077865957861300705815354679294361969318842931446948936520686522080318243977480005265395728641176504739642766941426236199641367552881288865140544175965806445935788783174916 rfl rfl rfl rfl
def R_pk_78 : Nat := 55865919639598635849418076835730422433120498638077907963720876318650353728539156139604930319399035180675716458713928442094974224834598919151350950461440
theorem realized_r_78 : RealizedHEC7Vector (rayOf R_pk_78) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_78 839939668 839939668 8465884682207692533700413617245709048846628358736710806143911086010717403490637379679558445458287018684564955281933888812215688869590299332053606352017817548927484725215409783111392229075442352468508749771002575034469726924550233163371047521258267037542879905124369065348957539722316115006244984262624516 rfl rfl rfl rfl
def R_pk_79 : Nat := 3492412512248319585342188671778643947486183223280942732786517892320103693916827314177364025926201142380266508302402229776042367387968316824231570645265
theorem realized_r_79 : RealizedHEC7Vector (rayOf R_pk_79) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_79 1985167888 1985167888 346970412400792049417740833162326285161770597741037711127367359735107453155264061767882306901720284887613166712703398499519740836301991270182689429946136479609803723041077231675408727445376768282009567733122439946386443430446309566598377962457836943920630481577045445602606154946415580193830281111591321856 rfl rfl rfl rfl
def R_pk_80 : Nat := 3490820420392762274958829864750130298156298132541586884807388394715365783341755870958788053297729377961256335020243429181548393002354285756865321173265
theorem realized_r_80 : RealizedHEC7Vector (rayOf R_pk_80) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_80 1984123408 1983201808 346970412400153390264003731953622214671974112921665414252995840490022567834204001706881705212480229779865860229867880241746070773614048926305169949839137945019510610853085108487222269282212115897930345476319835567864256834372564306460475753121223869402115736110845627450713920498619748812417551248683827456 rfl rfl rfl rfl
def R_pk_81 : Nat := 3490814567113881549553008691499201008279909881221320376784117144596948266513101640391401482614686103109270320822328546231634584421280791011799183982865
theorem realized_r_81 : RealizedHEC7Vector (rayOf R_pk_81) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_81 1952666128 1966490128 346970412400153370849510974867617572646485001890390506291635708603144585200733766508499690583395768248813759957127459522640408788046547443095102173217648292432659429603812292532912044624548550862651394013060249066521791209962395334233833103046397629877442001104085175359876815905893760153347596387098951936 rfl rfl rfl rfl
def R_pk_82 : Nat := 115222546900498024441779766659917945519462512934568946929154692244666577399054889523186382553526914176286285857751400577961372343088199813296786952487185
theorem realized_r_82 : RealizedHEC7Vector (rayOf R_pk_82) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_82 1197691408 1698120208 11080029957887918360334502319258079350291569142224721220555274805870461946176917041212344659866916376737140083791930367601819364339755320166582475526627453272927028595159801300228798050456008138455882555576637680357180476887232867730748047167836430271107360852969609336663321685703003859179830867308708096 rfl rfl rfl rfl
def R_pk_83 : Nat := 3504350274525559050504117645964079104643131536598756110890225462497617045068193016466947049680445919525404467964785625483684723921444149344897272386065
theorem realized_r_83 : RealizedHEC7Vector (rayOf R_pk_83) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_83 1936008208 1967285008 346970412075065911669788453059866655276904825546536995220989083339689005427745630241792286829264503576568265954506440886968283498762821027639701201260584802110739685897857450444743757064355990746529244919429981126609105171238325839909080772313889236145189208891228922281531665507444872195185667507315015936 rfl rfl rfl rfl
def R_pk_84 : Nat := 3503554228597780395312438242449822240730695750726118061967941686277939277960111902387001075126102891278424451812756198596943060404379320578496382632465
theorem realized_r_84 : RealizedHEC7Vector (rayOf R_pk_84) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_84 1931891728 1949459728 346970412073147449153504242425160264544909159083790464306989737179672278999465014296231397950366924683076092152924681272046497091254485808997487875576154524290066036788363215883442597580120168482460034720776679104300707028773682265670420442366333469475916518050614532713682315306762346779280848639372820736 rfl rfl rfl rfl
def R_pk_85 : Nat := 59369420406725012881345913774218899163411576036349692658441170496225473961943187802110483828286687545942144123358858639416519498681205284136745436185105
theorem realized_r_85 : RealizedHEC7Vector (rayOf R_pk_85) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_85 925258768 1681028368 8326211470839531481262760471624377313842397958011930258689596547423957712712635538035970060070683265290595638580077838222131919260279916902574524707557250951052387192852735404055972601749904536296945411150375723086954895581971507992797879748145194828313727481969534384720633867640242372386359838419190016 rfl rfl rfl rfl
def R_pk_86 : Nat := 3478876804836642084391079717313764664156764162357903970577197183632743594693343958019300327804032878059975291371453689021198133420638257575181869518865
theorem realized_r_86 : RealizedHEC7Vector (rayOf R_pk_86) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_86 1935942928 1965318928 346970411911569168313090543631624609889004711909749785817318566059521831353420389440992254887848407004284664352144467555097907568926072160399276909627382500885860942462028065813720396844106820269132616329971228474462909829540376655027876930828561477610439572474451626420730996715379255090858076140428656896 rfl rfl rfl rfl
def R_pk_87 : Nat := 3478783152374550477897940945376060915069500650246723455201711446348117563520143931646581700897853855031051067060277842574203209767589434987927255912465
theorem realized_r_87 : RealizedHEC7Vector (rayOf R_pk_87) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_87 1933976848 1948607248 346970411911564198202944729614436251363792287903373347709124806419393747582660378612926222114992236087722250299189581327398124382733775202934732305710279635435269199865363174810820879397373509967622793480148689266091524175102676776885071159540950052439800226286243309434463196640860691686584710283594629376 rfl rfl rfl rfl
def R_pk_88 : Nat := 115210509633914768096251177564256665730714562712538631172055322813484064155417679203944850287643752569415779784838744601926560713228011119713521439346705
theorem realized_r_88 : RealizedHEC7Vector (rayOf R_pk_88) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_88 1131816208 1411867408 11080030935062235146219897478933273219842068184812996277621013884145616854256151566477688203023756991995364678968100671939782434940121246444707023147901146497286328935065922751482905829206298568828890455140693672001945605376645974656212185421677319945043799558280774358930908604817248325523250581319516416 rfl rfl rfl rfl
def R_pk_89 : Nat := 59345492204089631864255385510479087338086171621220858804157424561720605282960216786142839409197030813329811797224410058377987983761468874841185834835985
theorem realized_r_89 : RealizedHEC7Vector (rayOf R_pk_89) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_89 929187088 1696822288 8326211633685190408859033648191455898914966759483877912467159290665752430068243536140922739261297074154016336894603755441192097104835863806685563779508549448262663291256611735988380729200272279327254610724095936607752922112767511897702265442738306971473790250514881989898077844813978420042135520967721216 rfl rfl rfl rfl
def R_pk_90 : Nat := 59345445377858586061008816144341914529558709142893205378724391181347367393170377804538785403845890430764367627133939167552502302906980180410735128485905
theorem realized_r_90 : RealizedHEC7Vector (rayOf R_pk_90) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_90 925254928 1680045328 8326211633700100739296475699756531474552238778615061784807669979643755577005642153402856523424293244824511158044581562325977592432055108200693512981892470184487857986148247854022753370049088626728895925154654750807435668052564959766449480424616642997284662966141581099500377235891862529175653978713948416 rfl rfl rfl rfl
def R_pk_91 : Nat := 59343900112328970708215999976332717001781548959993734799008611349588991850928188137321547197958702209383186095052647512498332220423978877732938613587985
theorem realized_r_91 : RealizedHEC7Vector (rayOf R_pk_91) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_91 927098128 1663398928 8326211634962508716333236065599596878507936398228471661210190952789150786520375077416988113252441390834792336577167983405841048599215157602086786318512894634769730754394543886289571396182822867850708028281202371312289556203454100563319986282907882481105359832029320462639877402069075928687616735240847616 rfl rfl rfl rfl
def R_pk_92 : Nat := 3287076562473042840735703813393272602146250145477891356024833960462069630129165228571528598023334695901830515537105575187643096129621510592197495492865
theorem realized_r_92 : RealizedHEC7Vector (rayOf R_pk_92) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_92 1935941968 1964270368 346970245142346248086566150024299288168022989067023380884962888905039227969063436389734266137781697762022006046218139144528337991930091215595602060168383133671191815541526268048650523543479536583253691097671434667024647755347340644897022390892637047699682530225442345344496693741662930825182341847391995136 rfl rfl rfl rfl
def R_pk_93 : Nat := 115018709414415538208481145607471717992738119785672741007626787543808076044203069196790773814913181727486771231713986164619342674151880083574891481141505
theorem realized_r_93 : RealizedHEC7Vector (rayOf R_pk_93) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_93 1131815248 1410818848 11080447858119535712530881497246577510832338189733364962072036135011978834922675598444024652427481539225748203948805102107941311338916081128527818883872945753202079525463217863042079934847252912714556422764931842711471557885500849408334429039556769660510793679124137011757643431660379973743056502642509056 rfl rfl rfl rfl
def R_pk_94 : Nat := 3287828708809216055383724417564142234288904104961742731048881755812189238075983273500021037278330656714442951497920136884113257398965455208490892075265
theorem realized_r_94 : RealizedHEC7Vector (rayOf R_pk_94) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_94 1983005008 1980978208 346970245141073929010976897253086468745709373215066633844188739091950654802283416901945375881883602737602084257267570248429048516868312103884906623553068757484468344819546710583889821388706655473028394576478838869575708195542375235297639499038279816317486164017320850306719749976720171478444389920386647296 rfl rfl rfl rfl
def R_pk_95 : Nat := 59140159181043109515648095950375578445055321885978637791698423033616437993416387060516960413734931141299377700179900327359079354992306481534666445819905
theorem realized_r_95 : RealizedHEC7Vector (rayOf R_pk_95) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_95 925111888 1645507888 8326588494329712026641901997779830979109013829619046987503710055615250536358469135252568136058687985355806961241012920537562851192367575589362658456703418731515118006716462353805800970951439359634178927942686015487233759538076529777856612777881911294920951735377398240209972276845052575586105334400681216 rfl rfl rfl rfl
def R_pk_96 : Nat := 59140059675308068187739388178490131219482282069979111851710550700201716401482917929974944770050369564950713806443735411945127017758438838666428943437825
theorem realized_r_96 : RealizedHEC7Vector (rayOf R_pk_96) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_96 874976848 1108768048 8326588494579188258570456971303157955008269398577259549204260863175994511265697749063527897490863670701208905609486739432144543179590692067540849114552198872587764353493942164546827786334954900599700101907544427645198263845287319174378094190658924260846031444926431930508604272618939340460583874441118976 rfl rfl rfl rfl
def R_pk_97 : Nat := 3491622709818013703916718519732065245406417899865326740401077161831655847498205557433284482113099840941980525950904910516618884737109142158267496075537
theorem realized_r_97 : RealizedHEC7Vector (rayOf R_pk_97) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_97 1985229328 1985229328 346970412401428223516405027362436176388960870557221788947642437855439803258058225471620931125746811612274614261725538085605251374605824182049734182707111696350760804008524556447178610003870852434394710097530946651948826369243859928805949294055545841913043574453640016829540625285792411882332225797439488256 rfl rfl rfl rfl
def R_pk_98 : Nat := 3491613929899692615807986759855671310447538865913609027924031803449133739411557118080789026986658648191685078154553239370884039155863281144813565579537
theorem realized_r_98 : RealizedHEC7Vector (rayOf R_pk_98) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_98 1969500688 1969500688 346970412401428213809158648819433855376216315041584334966962371912000811941323107872429923811204580846748564125355327726052420381822073440444700294396366870057335213383888148470023497675039069916755234365901153401277593557038775442692627969018132722150706706950259790784122072989429417552797248366647050496 rfl rfl rfl rfl
def R_pk_99 : Nat := 171089212442840092435952554169047273179872482086528945686062578333308041013460601352969613302034724006649875303560315582758504233708877276830898147365137
theorem realized_r_99 : RealizedHEC7Vector (rayOf R_pk_99) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_99 1466184208 1702113808 13833849096390988056277617322323889015061310982111230972140332729722222534874191584400669561533953632415805461601581968560370734769235597356980281094058758720905594697674504197906514471165815600330652506278757365196781445322445436529722686558186837410203678519446471573275603438748488218248553936336322816 rfl rfl rfl rfl
def R_pk_100 : Nat := 3491572956947527537967238547137748723471584050936929732133245296383784477246576290673714611154226428980440301967967434231038616672193151305096251838737
theorem realized_r_100 : RealizedHEC7Vector (rayOf R_pk_100) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_100 1951805968 1951805968 346970412401423233991766456259243175838259335519570442878088546328433736853827979445172883723806179164660099936030231138799806202846025741375121802168519178313317880162586849489968867899473977097605935784448820942234975090395991078436500872693108177217730493258671247752435720618547859818988905079020585216 rfl rfl rfl rfl
def R_pk_101 : Nat := 171089162689975537279649658853224745718702318935690052088378063215393004066727922401561748371109894151022663087867513949112973909911795180458125933154577
theorem realized_r_101 : RealizedHEC7Vector (rayOf R_pk_101) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_101 1417032208 1417032208 13833849096396880354829392924008515344162119032156427355833750793092124178658218847652002727432082195334552837198699402573864153139228496065130647830981750543597181249013606592246737433001747192748861177530245038813097084992256972319255712439309908011398018099218614186175664482077737440720778689268285696 rfl rfl rfl rfl
def R_pk_102 : Nat := 59359031228359341776268406814770798794751267295773310031572420588852749675749918216598673777135801412143307667621610093161981322105955004687263508476177
theorem realized_r_102 : RealizedHEC7Vector (rayOf R_pk_102) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_102 1194742288 1681347088 11080029957897858580626130353634796400716417154977597436831360362481398400199964627791645595690044401393925590000685702092671472120070070582809602053690872338319449914679384281498308442192926169636839561824043050610270976565003771353801359886212803847350528873516201304476152896905358352005340200716861696 rfl rfl rfl rfl
def R_pk_103 : Nat := 3490817883971913960616307356341414446533905323395409568446092712340293704050377329084504282444726215473874744188349752385313462045709717618189457752337
theorem realized_r_103 : RealizedHEC7Vector (rayOf R_pk_103) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_103 1967350288 1936015888 346970412399514721403020252201915823169433072586655663397944255301498691196408824046690096208697943906592503610662151624419569718142355840822616581421394584135791908040456577321880698790215680996211647487887437938670837426093734560209252218747197675121264123141265583253403133754460923101469843954983895296 rfl rfl rfl rfl
def R_pk_104 : Nat := 171088416397007209935106228957891723706698575323170407617361970787802416428999444975157443046097364919116018303759131124193586356943109368249205709144337
theorem realized_r_104 : RealizedHEC7Vector (rayOf R_pk_104) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_104 1464033808 1668629008 13833849098940654561080208139951812449034826253223980361432199425618857437979551661789064609181002852889517712161165142107789318578991912697088430360822650411270937108293459687929569959525965925902649797650879356416045318731383275717481857851905183991693443499966930692807635211461853581300917677062226176 rfl rfl rfl rfl
def R_pk_105 : Nat := 171088413470368118455323705702782902548112526705220577598679715133863455912468638425000280162758730083869010218333589366026706493605267612300528056336657
theorem realized_r_105 : RealizedHEC7Vector (rayOf R_pk_105) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_105 1416847888 1400259088 13833849098941576749486169724448080252923210296892738636928810879582979785515365617141570594054951271505299916060307207882250370841158794261048425089773528408129252321187585477121429971269144404480919050681041362738666563591802292220336437190700710341325711485195101505858808067683103304546503683607757056 rfl rfl rfl rfl
def R_pk_106 : Nat := 171088366644142654778803333621003181566268239343945168727608353525575371423539454127768365094987708789265868615705849654384369103215121101929228406882577
theorem realized_r_106 : RealizedHEC7Vector (rayOf R_pk_106) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_106 1412915728 1131827728 13833849099182627091558149372680996573561949482471295272143595897322320631323435500696959010435152250651722256073165058520827491351922457616023322569916734690547312805653969965744032351386164740555604851596790678479042389432660898503493468539343869849672738438029566188039235131440892848638266541351239936 rfl rfl rfl rfl
def R_pk_107 : Nat := 3478836222103069054910719582812590875258329941349209655131518879539577204688936385706333898613732963272460456339110854984911972967657801031079022366737
theorem realized_r_107 : RealizedHEC7Vector (rayOf R_pk_107) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_107 1951606288 1918255888 346970411748072434663639012746384885513849153788601907244896411986044092867889516874744209562786528780840643473584200303118417339755887640147254643134231977477973257222268344419570303726275112382314410081522374085478422058982613529765848956901617789940967120241904919213357930594882806270994097909115781376 rfl rfl rfl rfl
def R_pk_108 : Nat := 59344702401754222137173888629992540016376422303962953940071638049566424274559458615560505103454992909778022836118909270914112086436051695391804933345297
theorem realized_r_108 : RealizedHEC7Vector (rayOf R_pk_108) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_108 1196631568 1649885968 11080031098550562320307610124887228965056939705818931446194338527874551057375048195826880158271589651515848522842247178438834806922355524098249709135002686929709603348529453549098006946246804732562253593241609521002706370974923718932900075269443834032257077170547735557205202888497114117695517003302174976 rfl rfl rfl rfl
def R_pk_109 : Nat := 171076425956649417266098098568789459499900320384603420497126496829276277357841490019902158477198177504367851927234118674803151668883856852468350884843537
theorem realized_r_109 : RealizedHEC7Vector (rayOf R_pk_109) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_109 1416832528 1383482128 13833850238965561555722176321373159377892096041114557050235527769797296229749845994452082927732218895398786866223018085375854263881032955201287113574782764053733518384361341748640308161000604023557794988201706652521096306619922892536934330466741437415508544826222565842890045704874254823794057720117985536 rfl rfl rfl rfl
def R_pk_110 : Nat := 171076379130423953589577645276283972636015651780532419800132892301472890706964516603565743948675702828915875700111876444138070751913313067977483557539857
theorem realized_r_110 : RealizedHEC7Vector (rayOf R_pk_110) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_110 1412900368 1115050768 13833850239206611897794155969606075698530835226666940019941212279120069103596018655629788867890017006800345764541678352157810424145454847709456839024187236213437850384200473177367758686262946924271567582922238028363764523870632409724459979567295606155428665925984298334848458378358164475893072889060393216 rfl rfl rfl rfl
def R_pk_111 : Nat := 171075629910816534765250392438239957771284755549138647017670094445972410093028525456244498908422235161980011851836209675797440477508957959601692070707217
theorem realized_r_111 : RealizedHEC7Vector (rayOf R_pk_111) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_111 1412593168 846615568 13833850302824021764213528517562327463618885176629212270561405927352658282460975396165479601197023552472499437647231938792960029973309205015117692171773935948926760365477725678905944319957301107708641064355511130348264836878344174380710552915964291479214948846608842501308949616806622573830505883945533696 rfl rfl rfl rfl
def R_pk_112 : Nat := 3287030126460589085849522505641169518465486616790264560045437612521829114388755918840477842735647545833290000041987908297009272383669750741669378068737
theorem realized_r_112 : RealizedHEC7Vector (rayOf R_pk_112) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_112 1967333728 1902461728 346970203286543794087729899280230554376934493735649075577755191048526438504027775246237971110288077760655686998675719267530232052478889617446839396731618389913693517486443633318561533484267509280345125602354134585854049039467529984291995435698533501645166175237488715757982240630781397270486135936966002176 rfl rfl rfl rfl
def R_pk_113 : Nat := 170884628663789278864121651116799838319129850078431470146503238778688865658661929250789645071091427227141169230363875831882418168156696613232837817078017
theorem realized_r_113 : RealizedHEC7Vector (rayOf R_pk_113) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_113 1464017248 1635074848 13834308854327669990258297157021526293688255187739453518408560636624549646080675135097715617234055757993692041189864745627351588348585345294743123878851638368756267719874563477341150740469176983636016122934838165333143982919934206012972604405251624160699352322755398006615165134780818434120914284287428096 rfl rfl rfl rfl
def R_pk_114 : Nat := 170884625737150187384006407499635999318876107881419311285970056375383065933668692437117444121955628175697447989628067093918317518592719951211602062151937
theorem realized_r_114 : RealizedHEC7Vector (rayOf R_pk_114) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_114 1416831328 1366704928 13834308854328592178664258741517794097575917817899968629252572520227400314254334088097035831111753512446259171713875574741933477675657604170427203784252743377794719730658564477455948641500013873327817366499568720955535217755497560665572855124038799921189066686713485005507219726898243085784971307022091776 rfl rfl rfl rfl
def R_pk_115 : Nat := 170884578910924723702162509624975992870348723255146640945283866777225554109340623923644920001429979421946895902036055705520447548584414943679372778803457
theorem realized_r_115 : RealizedHEC7Vector (rayOf R_pk_115) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_115 1412899168 1098273568 13834308854569642520736238389750710418021945499362668781817992167534100005606678336138746909679155866311450499763284890078441491871891643110905613063595772980037872010318097909715363501068143716260661305096166778699540657275639791454227261392803332011434274832873141265152563121512904506163450600839251456 rfl rfl rfl rfl
def R_pk_116 : Nat := 170883829691317304792660143472459664651334370668526153863739707796059070720187111222145921489125726502233818286244082413455192425575880266641789995254017
theorem realized_r_116 : RealizedHEC7Vector (rayOf R_pk_116) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_116 1412591968 829838368 13834308918187052387155610937706962133775850402366139844530381139651954466051561313859753075844848482673506183941020958121300799715381767445771115436637306902407715781678166716299175043722167866928937235113402694125494547174634691875783086390961575026653921505515495412514718259675716140522244755490407936 rfl rfl rfl rfl
def R_pk_117 : Nat := 59140109818397146402049256229300873753353859714952311210430382808392933425396379086004293214840247424206191648457827302984909462842953589584567645310977
theorem realized_r_117 : RealizedHEC7Vector (rayOf R_pk_117) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_117 1160910688 560419888 11080507042270644706429250931721126766887056763116010541823105997453882670594004675511107944359188892881172311655673859187312589199762693880875215252663549024652353003272884085850120438815577105955531200763111890712193173716247773768384387137140769882054771193749030671451887634843575194772185799156696576 rfl rfl rfl rfl
def R_pk_118 : Nat := 218226430745002281655906639985938655931342542075286221817142872387575217485920748151113560918065676084318140076822637450917186652006372775190942781712
theorem realized_r_118 : RealizedHEC7Vector (rayOf R_pk_118) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_118 1967333638 1885684513 346906163904942427329870502774002758424756295807150797436367915922623272252580100875948676406948419258128076266106884942057957331105468495942490478695722849207002994180914008738963952702754926066437105232535919202363633544840387038961180201935423997228272068824463857449182994540331793534627615961067356166 rfl rfl rfl rfl
def R_pk_119 : Nat := 167815824969699576403223540199035789711772565507783539501864661581427376553391124686565308468951120940819513432886382920239412647857850010137565817016592
theorem realized_r_119 : RealizedHEC7Vector (rayOf R_pk_119) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_119 1464017158 1618297633 14005080538597981344546702976586379596642232164001427255673282404486659232619946647568214107097471313778533317117665542307802676436636084185786905192139883131088436494950367009769402694263440640019144168082585609251445992380294339212377979862351161895475246320623258914113321272645812839680896669742858246 rfl rfl rfl rfl
def R_pk_120 : Nat := 167815822043060136040853355053858984819240446770692060937890721714497739702122738715708567645748800392436246514371601765636627935843833680127025225994512
theorem realized_r_120 : RealizedHEC7Vector (rayOf R_pk_120) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_120 1416831238 1349927713 14005080538598903532952664559772138854814710058029431392323008975062646907243549549728154750120068180615483150697019003088389825126976978175839416361271743786150892087597705082853786118547972662253721668963767834833824592588869645143526227402374552007195447296754513400196890534214324762977478593042513926 rfl rfl rfl rfl
def R_pk_121 : Nat := 56084048710804922064802250823185109815281699930611031667275457083936528166821387818713867960548471702470288243268157714566444333738572265873872937554192
theorem realized_r_121 : RealizedHEC7Vector (rayOf R_pk_121) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_121 1129783558 1079468833 11251261398430885767147367440859671222343538301430869769302309707268397599589539322385001910032910040966998703776773863595760507610821986178456851285586003385535273261805443558592987754995557892640969334437326272954992261238168988372191542132427459946634753301674863156034479665314618145490154041118883846 rfl rfl rfl rfl
def R_pk_122 : Nat := 167815025997132357476162995407155927451980290656223944179774343029490046141800586746542199266825051551416192455107119759451437856416204302466297740984592
theorem realized_r_122 : RealizedHEC7Vector (rayOf R_pk_122) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_122 1412591878 813061153 14005080602457363741443928266009955626700636706276693306907310439975811738877087929381373970992378941341968792314626591467280748498731372373730239115975039689338739099706521836603074205594255365128806668876922426902619977118224371511211552061667866748773325087912787032621675985383693013910215282386862086 rfl rfl rfl rfl
def R_pk_123 : Nat := 56071306122681582856672636465513173950304940742909287519098138565833602003578553859127231591293816027443830497519903929958352174763732110505896395739152
theorem realized_r_123 : RealizedHEC7Vector (rayOf R_pk_123) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_123 1160910598 543642673 11251278726540956060696160172054950455455897508454252578555184406012680780378733772919656512862041747124302052813673911706984288053939814919919593454450654307834676565211803974421610962884266083295309045096823608633404623222264217319712838857280709809108079494270413100380327187038714646595961929221406726 rfl rfl rfl rfl
def R_pk_124 : Nat := 167611238239621034061127783402223729199577796416755039455896927173711003055007687749650917548288577223736747652111581298306071665814950811831659773628672
theorem realized_r_124 : RealizedHEC7Vector (rayOf R_pk_124) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_124 1412567158 276190258 14009642001281142741856075448985938282724107162263308581584562824788463444481991354847149517993061604857318878659559233033439813716470562791044371323369579289560546043026797237465757135330307525850759951072423277058905947010193810686001921578484274361074556141785331655709858090525861220762966679883906566 rfl rfl rfl rfl
def R_pk_125 : Nat := 171089215785712300699006015784945836807533778128670900035201790925286738150495339630665828292270060398286372803731302197668545494574263257315821784994065
theorem realized_r_125 : RealizedHEC7Vector (rayOf R_pk_125) :=
  realized7_permute_pack ⟨5, by omega⟩ R_pk_125 1985229328 1985229328 346970412401428223516405027362436176388960870557221788947642437855439803258058225471620931125746811612274614261725538085605251374605824182049734182707111696350760804008524556447178610003870852434394710097530946651948826369243859928805949294055545841913043574453640016829540625285792411882332225797439488256 rfl rfl rfl rfl

def R_mat (r : Fin 126) (s : Fin 127) : Nat :=
  match r.val with
  | 0 => rayOf R_pk_0 s
  | 1 => rayOf R_pk_1 s
  | 2 => rayOf R_pk_2 s
  | 3 => rayOf R_pk_3 s
  | 4 => rayOf R_pk_4 s
  | 5 => rayOf R_pk_5 s
  | 6 => rayOf R_pk_6 s
  | 7 => rayOf R_pk_7 s
  | 8 => rayOf R_pk_8 s
  | 9 => rayOf R_pk_9 s
  | 10 => rayOf R_pk_10 s
  | 11 => rayOf R_pk_11 s
  | 12 => rayOf R_pk_12 s
  | 13 => rayOf R_pk_13 s
  | 14 => rayOf R_pk_14 s
  | 15 => rayOf R_pk_15 s
  | 16 => rayOf R_pk_16 s
  | 17 => rayOf R_pk_17 s
  | 18 => rayOf R_pk_18 s
  | 19 => rayOf R_pk_19 s
  | 20 => rayOf R_pk_20 s
  | 21 => rayOf R_pk_21 s
  | 22 => rayOf R_pk_22 s
  | 23 => rayOf R_pk_23 s
  | 24 => rayOf R_pk_24 s
  | 25 => rayOf R_pk_25 s
  | 26 => rayOf R_pk_26 s
  | 27 => rayOf R_pk_27 s
  | 28 => rayOf R_pk_28 s
  | 29 => rayOf R_pk_29 s
  | 30 => rayOf R_pk_30 s
  | 31 => rayOf R_pk_31 s
  | 32 => rayOf R_pk_32 s
  | 33 => rayOf R_pk_33 s
  | 34 => rayOf R_pk_34 s
  | 35 => rayOf R_pk_35 s
  | 36 => rayOf R_pk_36 s
  | 37 => rayOf R_pk_37 s
  | 38 => rayOf R_pk_38 s
  | 39 => rayOf R_pk_39 s
  | 40 => rayOf R_pk_40 s
  | 41 => rayOf R_pk_41 s
  | 42 => rayOf R_pk_42 s
  | 43 => rayOf R_pk_43 s
  | 44 => rayOf R_pk_44 s
  | 45 => rayOf R_pk_45 s
  | 46 => rayOf R_pk_46 s
  | 47 => rayOf R_pk_47 s
  | 48 => rayOf R_pk_48 s
  | 49 => rayOf R_pk_49 s
  | 50 => rayOf R_pk_50 s
  | 51 => rayOf R_pk_51 s
  | 52 => rayOf R_pk_52 s
  | 53 => rayOf R_pk_53 s
  | 54 => rayOf R_pk_54 s
  | 55 => rayOf R_pk_55 s
  | 56 => rayOf R_pk_56 s
  | 57 => rayOf R_pk_57 s
  | 58 => rayOf R_pk_58 s
  | 59 => rayOf R_pk_59 s
  | 60 => rayOf R_pk_60 s
  | 61 => rayOf R_pk_61 s
  | 62 => rayOf R_pk_62 s
  | 63 => rayOf R_pk_63 s
  | 64 => rayOf R_pk_64 s
  | 65 => rayOf R_pk_65 s
  | 66 => rayOf R_pk_66 s
  | 67 => rayOf R_pk_67 s
  | 68 => rayOf R_pk_68 s
  | 69 => rayOf R_pk_69 s
  | 70 => rayOf R_pk_70 s
  | 71 => rayOf R_pk_71 s
  | 72 => rayOf R_pk_72 s
  | 73 => rayOf R_pk_73 s
  | 74 => rayOf R_pk_74 s
  | 75 => rayOf R_pk_75 s
  | 76 => rayOf R_pk_76 s
  | 77 => rayOf R_pk_77 s
  | 78 => rayOf R_pk_78 s
  | 79 => rayOf R_pk_79 s
  | 80 => rayOf R_pk_80 s
  | 81 => rayOf R_pk_81 s
  | 82 => rayOf R_pk_82 s
  | 83 => rayOf R_pk_83 s
  | 84 => rayOf R_pk_84 s
  | 85 => rayOf R_pk_85 s
  | 86 => rayOf R_pk_86 s
  | 87 => rayOf R_pk_87 s
  | 88 => rayOf R_pk_88 s
  | 89 => rayOf R_pk_89 s
  | 90 => rayOf R_pk_90 s
  | 91 => rayOf R_pk_91 s
  | 92 => rayOf R_pk_92 s
  | 93 => rayOf R_pk_93 s
  | 94 => rayOf R_pk_94 s
  | 95 => rayOf R_pk_95 s
  | 96 => rayOf R_pk_96 s
  | 97 => rayOf R_pk_97 s
  | 98 => rayOf R_pk_98 s
  | 99 => rayOf R_pk_99 s
  | 100 => rayOf R_pk_100 s
  | 101 => rayOf R_pk_101 s
  | 102 => rayOf R_pk_102 s
  | 103 => rayOf R_pk_103 s
  | 104 => rayOf R_pk_104 s
  | 105 => rayOf R_pk_105 s
  | 106 => rayOf R_pk_106 s
  | 107 => rayOf R_pk_107 s
  | 108 => rayOf R_pk_108 s
  | 109 => rayOf R_pk_109 s
  | 110 => rayOf R_pk_110 s
  | 111 => rayOf R_pk_111 s
  | 112 => rayOf R_pk_112 s
  | 113 => rayOf R_pk_113 s
  | 114 => rayOf R_pk_114 s
  | 115 => rayOf R_pk_115 s
  | 116 => rayOf R_pk_116 s
  | 117 => rayOf R_pk_117 s
  | 118 => rayOf R_pk_118 s
  | 119 => rayOf R_pk_119 s
  | 120 => rayOf R_pk_120 s
  | 121 => rayOf R_pk_121 s
  | 122 => rayOf R_pk_122 s
  | 123 => rayOf R_pk_123 s
  | 124 => rayOf R_pk_124 s
  | 125 => rayOf R_pk_125 s
  | _ => 0

theorem all_126_rows_realized : ∀ r : Fin 126, RealizedHEC7Vector (R_mat r) := by
  intro ⟨rv, hlt⟩
  match rv with
  | 0 => exact realized_r_0
  | 1 => exact realized_r_1
  | 2 => exact realized_r_2
  | 3 => exact realized_r_3
  | 4 => exact realized_r_4
  | 5 => exact realized_r_5
  | 6 => exact realized_r_6
  | 7 => exact realized_r_7
  | 8 => exact realized_r_8
  | 9 => exact realized_r_9
  | 10 => exact realized_r_10
  | 11 => exact realized_r_11
  | 12 => exact realized_r_12
  | 13 => exact realized_r_13
  | 14 => exact realized_r_14
  | 15 => exact realized_r_15
  | 16 => exact realized_r_16
  | 17 => exact realized_r_17
  | 18 => exact realized_r_18
  | 19 => exact realized_r_19
  | 20 => exact realized_r_20
  | 21 => exact realized_r_21
  | 22 => exact realized_r_22
  | 23 => exact realized_r_23
  | 24 => exact realized_r_24
  | 25 => exact realized_r_25
  | 26 => exact realized_r_26
  | 27 => exact realized_r_27
  | 28 => exact realized_r_28
  | 29 => exact realized_r_29
  | 30 => exact realized_r_30
  | 31 => exact realized_r_31
  | 32 => exact realized_r_32
  | 33 => exact realized_r_33
  | 34 => exact realized_r_34
  | 35 => exact realized_r_35
  | 36 => exact realized_r_36
  | 37 => exact realized_r_37
  | 38 => exact realized_r_38
  | 39 => exact realized_r_39
  | 40 => exact realized_r_40
  | 41 => exact realized_r_41
  | 42 => exact realized_r_42
  | 43 => exact realized_r_43
  | 44 => exact realized_r_44
  | 45 => exact realized_r_45
  | 46 => exact realized_r_46
  | 47 => exact realized_r_47
  | 48 => exact realized_r_48
  | 49 => exact realized_r_49
  | 50 => exact realized_r_50
  | 51 => exact realized_r_51
  | 52 => exact realized_r_52
  | 53 => exact realized_r_53
  | 54 => exact realized_r_54
  | 55 => exact realized_r_55
  | 56 => exact realized_r_56
  | 57 => exact realized_r_57
  | 58 => exact realized_r_58
  | 59 => exact realized_r_59
  | 60 => exact realized_r_60
  | 61 => exact realized_r_61
  | 62 => exact realized_r_62
  | 63 => exact realized_r_63
  | 64 => exact realized_r_64
  | 65 => exact realized_r_65
  | 66 => exact realized_r_66
  | 67 => exact realized_r_67
  | 68 => exact realized_r_68
  | 69 => exact realized_r_69
  | 70 => exact realized_r_70
  | 71 => exact realized_r_71
  | 72 => exact realized_r_72
  | 73 => exact realized_r_73
  | 74 => exact realized_r_74
  | 75 => exact realized_r_75
  | 76 => exact realized_r_76
  | 77 => exact realized_r_77
  | 78 => exact realized_r_78
  | 79 => exact realized_r_79
  | 80 => exact realized_r_80
  | 81 => exact realized_r_81
  | 82 => exact realized_r_82
  | 83 => exact realized_r_83
  | 84 => exact realized_r_84
  | 85 => exact realized_r_85
  | 86 => exact realized_r_86
  | 87 => exact realized_r_87
  | 88 => exact realized_r_88
  | 89 => exact realized_r_89
  | 90 => exact realized_r_90
  | 91 => exact realized_r_91
  | 92 => exact realized_r_92
  | 93 => exact realized_r_93
  | 94 => exact realized_r_94
  | 95 => exact realized_r_95
  | 96 => exact realized_r_96
  | 97 => exact realized_r_97
  | 98 => exact realized_r_98
  | 99 => exact realized_r_99
  | 100 => exact realized_r_100
  | 101 => exact realized_r_101
  | 102 => exact realized_r_102
  | 103 => exact realized_r_103
  | 104 => exact realized_r_104
  | 105 => exact realized_r_105
  | 106 => exact realized_r_106
  | 107 => exact realized_r_107
  | 108 => exact realized_r_108
  | 109 => exact realized_r_109
  | 110 => exact realized_r_110
  | 111 => exact realized_r_111
  | 112 => exact realized_r_112
  | 113 => exact realized_r_113
  | 114 => exact realized_r_114
  | 115 => exact realized_r_115
  | 116 => exact realized_r_116
  | 117 => exact realized_r_117
  | 118 => exact realized_r_118
  | 119 => exact realized_r_119
  | 120 => exact realized_r_120
  | 121 => exact realized_r_121
  | 122 => exact realized_r_122
  | 123 => exact realized_r_123
  | 124 => exact realized_r_124
  | 125 => exact realized_r_125
  | _ + 126 => omega

theorem tight_r_0 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_0 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_1 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_1 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_2 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_2 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_3 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_3 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_4 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_4 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_5 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_5 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_6 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_6 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_7 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_7 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_8 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_8 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_9 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_9 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_10 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_10 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_11 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_11 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_12 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_12 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_13 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_13 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_14 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_14 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_15 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_15 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_16 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_16 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_17 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_17 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_18 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_18 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_19 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_19 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_20 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_20 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_21 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_21 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_22 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_22 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_23 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_23 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_24 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_24 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_25 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_25 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_26 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_26 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_27 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_27 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_28 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_28 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_29 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_29 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_30 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_30 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_31 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_31 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_32 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_32 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_33 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_33 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_34 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_34 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_35 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_35 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_36 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_36 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_37 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_37 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_38 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_38 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_39 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_39 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_40 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_40 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_41 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_41 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_42 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_42 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_43 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_43 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_44 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_44 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_45 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_45 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_46 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_46 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_47 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_47 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_48 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_48 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_49 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_49 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_50 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_50 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_51 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_51 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_52 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_52 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_53 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_53 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_54 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_54 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_55 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_55 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_56 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_56 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_57 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_57 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_58 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_58 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_59 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_59 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_60 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_60 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_61 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_61 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_62 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_62 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_63 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_63 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_64 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_64 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_65 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_65 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_66 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_66 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_67 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_67 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_68 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_68 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_69 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_69 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_70 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_70 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_71 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_71 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_72 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_72 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_73 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_73 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_74 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_74 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_75 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_75 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_76 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_76 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_77 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_77 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_78 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_78 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_79 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_79 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_80 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_80 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_81 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_81 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_82 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_82 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_83 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_83 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_84 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_84 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_85 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_85 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_86 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_86 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_87 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_87 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_88 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_88 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_89 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_89 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_90 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_90 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_91 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_91 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_92 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_92 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_93 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_93 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_94 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_94 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_95 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_95 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_96 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_96 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_97 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_97 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_98 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_98 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_99 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_99 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_100 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_100 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_101 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_101 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_102 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_102 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_103 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_103 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_104 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_104 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_105 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_105 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_106 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_106 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_107 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_107 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_108 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_108 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_109 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_109 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_110 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_110 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_111 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_111 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_112 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_112 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_113 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_113 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_114 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_114 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_115 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_115 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_116 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_116 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_117 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_117 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_118 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_118 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_119 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_119 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_120 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_120 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_121 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_121 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_122 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_122 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_123 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_123 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_124 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_124 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem tight_r_125 : intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (rayOf R_pk_125 s)) (List.finRange 127) = 0 := by
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; rfl
theorem all_126_rows_tight : ∀ r : Fin 126,
    intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (R_mat r s)) (List.finRange 127) = 0 := by
  intro ⟨rv, hlt⟩
  match rv with
  | 0 => exact tight_r_0
  | 1 => exact tight_r_1
  | 2 => exact tight_r_2
  | 3 => exact tight_r_3
  | 4 => exact tight_r_4
  | 5 => exact tight_r_5
  | 6 => exact tight_r_6
  | 7 => exact tight_r_7
  | 8 => exact tight_r_8
  | 9 => exact tight_r_9
  | 10 => exact tight_r_10
  | 11 => exact tight_r_11
  | 12 => exact tight_r_12
  | 13 => exact tight_r_13
  | 14 => exact tight_r_14
  | 15 => exact tight_r_15
  | 16 => exact tight_r_16
  | 17 => exact tight_r_17
  | 18 => exact tight_r_18
  | 19 => exact tight_r_19
  | 20 => exact tight_r_20
  | 21 => exact tight_r_21
  | 22 => exact tight_r_22
  | 23 => exact tight_r_23
  | 24 => exact tight_r_24
  | 25 => exact tight_r_25
  | 26 => exact tight_r_26
  | 27 => exact tight_r_27
  | 28 => exact tight_r_28
  | 29 => exact tight_r_29
  | 30 => exact tight_r_30
  | 31 => exact tight_r_31
  | 32 => exact tight_r_32
  | 33 => exact tight_r_33
  | 34 => exact tight_r_34
  | 35 => exact tight_r_35
  | 36 => exact tight_r_36
  | 37 => exact tight_r_37
  | 38 => exact tight_r_38
  | 39 => exact tight_r_39
  | 40 => exact tight_r_40
  | 41 => exact tight_r_41
  | 42 => exact tight_r_42
  | 43 => exact tight_r_43
  | 44 => exact tight_r_44
  | 45 => exact tight_r_45
  | 46 => exact tight_r_46
  | 47 => exact tight_r_47
  | 48 => exact tight_r_48
  | 49 => exact tight_r_49
  | 50 => exact tight_r_50
  | 51 => exact tight_r_51
  | 52 => exact tight_r_52
  | 53 => exact tight_r_53
  | 54 => exact tight_r_54
  | 55 => exact tight_r_55
  | 56 => exact tight_r_56
  | 57 => exact tight_r_57
  | 58 => exact tight_r_58
  | 59 => exact tight_r_59
  | 60 => exact tight_r_60
  | 61 => exact tight_r_61
  | 62 => exact tight_r_62
  | 63 => exact tight_r_63
  | 64 => exact tight_r_64
  | 65 => exact tight_r_65
  | 66 => exact tight_r_66
  | 67 => exact tight_r_67
  | 68 => exact tight_r_68
  | 69 => exact tight_r_69
  | 70 => exact tight_r_70
  | 71 => exact tight_r_71
  | 72 => exact tight_r_72
  | 73 => exact tight_r_73
  | 74 => exact tight_r_74
  | 75 => exact tight_r_75
  | 76 => exact tight_r_76
  | 77 => exact tight_r_77
  | 78 => exact tight_r_78
  | 79 => exact tight_r_79
  | 80 => exact tight_r_80
  | 81 => exact tight_r_81
  | 82 => exact tight_r_82
  | 83 => exact tight_r_83
  | 84 => exact tight_r_84
  | 85 => exact tight_r_85
  | 86 => exact tight_r_86
  | 87 => exact tight_r_87
  | 88 => exact tight_r_88
  | 89 => exact tight_r_89
  | 90 => exact tight_r_90
  | 91 => exact tight_r_91
  | 92 => exact tight_r_92
  | 93 => exact tight_r_93
  | 94 => exact tight_r_94
  | 95 => exact tight_r_95
  | 96 => exact tight_r_96
  | 97 => exact tight_r_97
  | 98 => exact tight_r_98
  | 99 => exact tight_r_99
  | 100 => exact tight_r_100
  | 101 => exact tight_r_101
  | 102 => exact tight_r_102
  | 103 => exact tight_r_103
  | 104 => exact tight_r_104
  | 105 => exact tight_r_105
  | 106 => exact tight_r_106
  | 107 => exact tight_r_107
  | 108 => exact tight_r_108
  | 109 => exact tight_r_109
  | 110 => exact tight_r_110
  | 111 => exact tight_r_111
  | 112 => exact tight_r_112
  | 113 => exact tight_r_113
  | 114 => exact tight_r_114
  | 115 => exact tight_r_115
  | 116 => exact tight_r_116
  | 117 => exact tight_r_117
  | 118 => exact tight_r_118
  | 119 => exact tight_r_119
  | 120 => exact tight_r_120
  | 121 => exact tight_r_121
  | 122 => exact tight_r_122
  | 123 => exact tight_r_123
  | 124 => exact tight_r_124
  | 125 => exact tight_r_125
  | _ + 126 => omega

def pivCols_pk : Nat := 1355353173443078998110954860228712886042872888876252162861409444349218503237728889676430849310657489593944119483893422123074144005087410341994135587190394118855288387547727506963357341511994831874743517252288724976612495408051563215407421311416873497239848280879046713016613943679021440190003602968936704
def pivCols (c : Fin 126) : Fin 127 := f127 ((pivCols_pk >>> (8 * c.val)) % 256)
def Rp_0 : Nat := 18950406576456318424159128994736755575954362919191754283794113000222994014213612491841942934108073414522304247275781844870692967743315711357966110432823229286777273199147663814400515862959800765606387584938023773254664351014150007898689607113149055062880994262069960699000842437860586693625545000331999391121658718036370730512552518084220506426315007113735215349349981619201
def Rp_1 : Nat := 18931936429802626719003752250491419019784275405667759462025169549975718644355530027088448172131868050283768128755650113232269267797952963890283411257872992767002099611071424505442470323050474859941978782395552130261765927407866703612784919785752630127979874880880707667483660782552346447882829153011094910153619305847485620213289236249557144102979354490341411572682431922177
def Rp_2 : Nat := 18931918392550035223197905132657940581375201063230217936905472044686490748345749394972961890955277316586584084530406765310471400265280440484804976541808140189280701715668917311912650944154262957621055006565824901441969966862719316166624750278359945919337659295269375099492503863180156725276704477847500297784932284521218322061655602947336838360682562691191233978595276750849
def Rp_3 : Nat := 18931918374935530739315297895197769493937477041860460754150807835164528354861059106620612936667389252880403192436436360026645655273631173330171261223403953947293196946585732048087307744537205827206250135511524331436567333372094173068160800454634049791789798093013684878874959367071687634733368890746435029484596416561842593031539130054635870868569602308775827924521112829953
def Rp_4 : Nat := 18931918374918329074780256286567437295609901139495841850652023971903427565377535135472581720028869534902354918136675652938739891685731407263604724615507430893977321602954246359446662618491326732817745427517540371731859132177467429638043304176735342733829778173701835784779450079447139555290426557380051804340938105031340135530539705699082925317335684769411850580818707611649
def Rp_5 : Nat := 18931918374918312276279733784996509236822471866153688902504075940786961635933193219697070923207594075606402638365285837195575379944002298744320565223099679043531017762565944952076025350049538664782002883498510163793834283538549235089038522751216872047461280909128324281936379013305837874312455739089533407649300537772178034035648314806587170601710368781282589587453564157953
def Rp_6 : Nat := 19386302922190423032976687831470018207205193079648576582485942715130998357671025882574057353083544754432666753290773415323703109859600902708413555846112614338039970515920434305849308922380914915167773828821835699834816379323669383430056579708319652268256790640902830399392841404990332686505535821019648670562945761826522602591748351025033491168508938973004333273071726285029377
def Rp_7 : Nat := 18506256422320623477128842719176392706050093768614846090339907762811257474769709543070180005150217640645773066276209809524300425005033489393777764862416148226113829029981710822053492078640857541584295426053039935585746915384127524624821568087003997120873595484051802987355696652159759319742750234056953001397322582320270069717219656209010329287529719890535234416751412224
def Rp_8 : Nat := 18488219169729127671313045117374320454312245971502457946529549622352652347046504291997541277056606952246588217311677361492373962515281093565583172231624121566789035871955703088648987672957830657712722081781736124310847782186978802222895745123890306840530357312375757412829110408564219321941789852335945498046786212781397888577277824354851612026153507445997732321422214144
def Rp_9 : Nat := 18488201555224643788674518011690641768344067936708335938817077355891087183869525102014555051582845340249390695624227842703251543997168330058187864533355867073824832260870729333199472641721107796012111769829581880883991178477335229354959338464713361702691129725749821539196615429247718238762424553254531106287591240649194790873797860832365189049239077519972785829051368448
def Rp_10 : Nat := 18488201538022979253632878825063997550877302137846232304043909150703872728003281794962211428749078829089951553584433198611898847565866837068977454930831410161451122427980188720441825357512626500355067325348630061190260085406047807030228933360482766089359284584181933854159694018449991666227241261749453996840449456111768516484339584220161034979681938820773273707814585344
def Rp_11 : Nat := 18488201538006180753110377224295807468633682249370781030963075978628483884274313019296120538153000345117055410278314283649566281451111722317037334357085127894232320400234390511238503008259518200790898882794664015202475194837629311472798382975704922340415009570450304811671077864210964847571107905225929216462068805035417786475027187249710864473118188754688374649099650048
def Rp_12 : Nat := 19405216352363803339072214454877790449803785720192545950776040583746346334625087899610796711615729414785170646909521552774575139726655612923382041806052882082609033211480412535684975630602579285947335289619204785454027441405920357919113605702591283035195937667824268960145821913786762427818645717090885647826012687557417234342857868651507776824247544121002858276856355251815424
def Rp_13 : Nat := 18072516037422483864383635467959952689766684158825991814645284659914543994884258602314158071031001846820346488286217767498887155200959785477669596349346998988837802276359858302764775224965835710802208853729018395273215792117968099541664271076281514014646657551995689346020176130431593103039734990933125977099550028801772280816340839602354828192077985945553773108658176
def Rp_14 : Nat := 18054901532938601225856529784281238930800745039545082244664693696096151588156830220101621776078324396315110897813649098050791574290829948444843091548658011404965077673962065651623343950076445997586312561765680096471848889090974555061326148044035808516382386476460764361258688244346059760704982887426112469482049565168793077845053623565591241701717727523178741345812480
def Rp_15 : Nat := 18054884331274066184217343157637021436895504864623909481401265535734964052743847153696254498150493837019223043660584059549339598982686200382220329797602534272820990088691927637434888490150853173999859606983898924516422934427383992222613238118827902379737702823703801224965961449336081051302456916747107512714379586665375386360455437796752970399074129811298969663307776
def Rp_16 : Nat := 18054884314475565661715742389446939193249113028515588023624641094161406718629397975872881729763258575646657134207334701760573527641627453560396308443416175580817527433010390926118272062553083832865258465498527287393514566712520179948683982630893390681449672995558516332009038583714965690672291543984202806552347139014742399353757155663439683227266113261581630130094080
def Rp_17 : Nat := 19405234822510457030777401903539272356164315160625708200529906835394109531084598410920171378404668811797730063478075696493776613823132060300208033332728666266025316096128180178123279184633853956043368919994829856300376539994601489143054775999893774410902831286810907997625547870696198636761542440161916340592596092435074272496313550275116935766193383520517513587223453263462400
def Rp_18 : Nat := 17648941442795410058927982180529426138893082278001979725858198432450619714658356555104375458141705077760087195544655876189232752460425641432356598615192636923984820072732915822683529521170905819859157401344533358806043793890167422963321445028346481075024123050070522757558810820602544381927334791601009085127414703666445299656360769694884528513146503527976979660800
def Rp_19 : Nat := 17631739778260368419741355536311932233652907332146038402310715079852975341162325886462119080001890985834617213916682864781477079385176432020649316688596113398121674274083952529876244943144207876913940473226384973510057133681428343912804242382111324072464129633983300412132170851232192645929580981617928060921777607857455019457767682825016882388003297489915159248896
def Rp_20 : Nat := 17631722979759845918140587346229688587261071223800475959611938229936842292181397121425996221623749481631952276459744085283027046563801191107966882882246093853749093174784444790835674826030481982789652856035179403437064072039284082685946718602683579088858812089080744909693130537306240161549821089053668286871019651711489320641601659811934898312351921632475453849600
def Rp_21 : Nat := 19405234840547709622273207719336874158265024665287560157821694406621862122338919077872182220842284529068075684247335127452495371675344097922340857381801063213733849680186328918690589485185720007976492503832017191656282133890093845623582215685911909131555474181704726332383785806148414854135339496429466816145198250910496588693889360791206664640511657027876188416109653224587264
def Rp_22 : Nat := 17235294377729892635671857598173267713762775662111319842494059155177682965917708458780951379948283883830905244523110962916642890655861301057054693964717890112365002096546035340468567086688425182178341937524814121651335865730955337356480534302432503695061327141360581000362230662000232945741786287248686124427172757735928634758691983211941330170643830149428019200
def Rp_23 : Nat := 17218495877207391034903667515929621321926667316548877121268010958785101134345287639027087129245415864770647801008961064853655450430981773466152001107359266254798268925100221033205353598760585995442409292380893377932765941733745364851334717785089685547799692032248569535694213293392619276678965948039758521153161797838594237085926217922216842973380449675828527104
def Rp_24 : Nat := 19405234840565324126757090357863979841943738424253499302378178333704352814502372482335499898916204229024667815450310340748133565817519651189265194208573115174789853035828641869496384197559738313352829107393558452971063354102600358775713978926887421013594466522968962549556821235778923408098616024525527111306076065072366312804089843159181208228574119008627699867536068890853376
def Rp_25 : Nat := 16831342165751848277023298435716081751721460607530585783696330183522629161639863519493332422352743641051365182270443276580647156860345276858739348638524446553829128469790605562458412342967516175409158300934588448744736393653750909744585906154801651763037155568641525440579090045273133030529526620272756309807563074248462715695908859436423345700544122244300800
def Rp_26 : Nat := 19405234840565341328421625399503166468587955918158739477324034275050888298817021991379084419712061139183947510176567081251611758151680688970413624399900901874255146603049700356713110799115009824908077577890106129501601976429279821523607288943775338749776506901945821132715519393705131574500535269636067105303512021565932448411632442042101557635304680780316250666207525344378880
def Rp_27 : Nat := 19405234840565341345220125922004767236778038161805131313432379837493609524886627628202157231768237120102658796095451710320437691285986515255293664856616236729367686756425806527022572676769438596025107652871344224568498505069361756222012489634299417450958342995957616014263821975871258916658983187991594022602737126482058989809814905413981907056684937564180721545872537106251776
def Rp_28 : Nat := 18950424648972355846675065295608793340266405605514193342164899256850869080328376085365607841787774357400117459566486733551251740626900664051753151162272060292113710460711787331550012571252977968156867016223647398014286363802151785574033784692370432930922835598998974673154400026242241497764249367649400076372043498875146626897648739118323691441063759268250166973133040387073
def Rp_29 : Nat := 18950424631340649698257385129316483017335152734334873839825030827824692602225462578482899581446270610322725548700444289132939733113395354214994345102274329058992179206142775139620334919851117398422035957819257289231306460841316588035208173141983415364740040373127502287946649128034161429337726013197678543126117784271701086524303339515360989936698044119927220167815277315073
def Rp_30 : Nat := 18950424631340632899756862627715714827252909087943037731479468385103466532619825755410087543839848985729550142805543084170721059625470005963896567510617103368069106789822817484908676960197763476472336222712648216640572150291017610378235964071792584248380107250157894538337989684729934594625010934547180010294376454184455682082152006194818477622601960917197688928662115582977
def Rp_31 : Nat := 19424185265196681978119850712715246381772446133205506319905925036654332139896776281812181724729842620673382598835847409266526309663061760025847935825417685194296449136345879579539727967655320849923330486191978055526757553872162374054284491865505437122666857175433960500031604081457306717984810331031488642271719484091842432032221569656748872578771519340534737591063803436467201
def Rp_32 : Nat := 18950406594105259866986610970901307560843141977723091493893400946607585662554304689995471391783144458025809749940265687032087430924393398384950426763475183092957151043780086557689893592691291520837139988761729338742052461264093918952635073665708141013825753801493593691303802582055477178206222373850241557810018185487650968050557622913715593797772620971704557603714364343297
def Rp_33 : Nat := 18950406594088058202451569331714680916625648072482916548037459600072101347904795646410969611154951458397030570014245498417655469961400526187910732439322366143629865720231483681784162667514096697629718508338817387406681598554888136884592979059277693436366939326132655317458992498747690990869760129602013180815197835901363390687193505801150961450224248117778420355292534408193
def Rp_34 : Nat := 19424185247159429386624044865597412903362494825677123623284449100018655044649959444906887095780229255480939616010439997060822477570639249972207716633723693476092494192070819362111182053948911139811272126770312365276247581083364552135485865629372088111274383936517062626524368555174846509346163301975686516233533602006893847658353399877044676128738235107170069626917781283800065
def Rp_35 : Nat := 18950406576473553718568930804608997237911889106543771991553532517581409184451391183112763131441622984342402316630550649591571878457740047429383462861490647688775530804396506567813588414585363628074147360884654276838028026762174445491280658029044807853234257850744668847107946439987436716484055638253956647632228736564956114955479860890403560812022194155999187543410786436097
def Rp_36 : Nat := 19424185247141797663677126694249751472017969914433896118183817568312859193916792666870294023689690611731645776802586971922304674802886049776378592868485628746784916466661893639089489731836965401833797900167671800402555232866646258207761662742330668446132008741738948394701046319380963117683723249309741029413246477867791989424517846140053480079731917799903506033756809096856577
def Rp_37 : Nat := 18931936447451568161799162309419401200313701544560841740027149298844389203043793380640314264682958215316227601546086377872711520267150807045579814673255532442401686518505945511582725571255981808664481411367767312042266226185196066549542752044983393044463382895090642979417049840135377398750544774293612965579546795125429837152683160974064482911821452424345416184774370787329
def Rp_38 : Nat := 18931936447434366497264120670232774556096207639320666794171207952308904888394284337055793468826048073330782662653008601995062079841416846330175201717536859368604016855527990509092646504767552694769473001411809013717177746832645268746826790803096284385418097560859830125665237929274170654863840841821723208749245830692033013666198106985815202284642252349089029869260975898625
def Rp_39 : Nat := 19424166777012775694918889488853167566806352556117474534584591693311833273001808822131455381952050679281772310891389718773453404514261934813797829403676624229985810958043159370015973139588480450297107044239994590409320987456679286275590833099949362096048905858873732407482997405000824468756513283295543878530337600308248667475150464125448897703704473404965330303089492171423745
def Rp_40 : Nat := 18931936429819845214880959641526322687300205026989686129341718427096986655335243050665303338730384907356020223909958640153043285487246622966968211673067407122374716426520520111861318328695666141448093594560107292247662531465007195686845530476123257967960928716946326910320068072015057510459754866467673336781239871643890882927100319424500064796920453991494485601352844050433
def Rp_41 : Nat := 19424166776995161190435006881615707395718914832096104802677411386204211038953385129578992328859146178512669044929726566490879219659612523758427964800986239262046946031114065457888470108989594061920972914728255540763260477163175275261845391794449677063941374024053246930804479542349529592042700007018973496576563429332559601545734904630293284912573753124360656768876319479955457
def Rp_42 : Nat := 19424166776995143971971971317505506135461799826920398030850471937059037580683967540031293875468979228081009065665293641131103357001005574779402454403009582028187731733765766731947667282693888716021761024041727227017654815579742870418191970857174519412768298361972138108051772841331719135430319409388357225122004185212970603786504369749399555098112804437241668463533779248480257
def Rp_43 : Nat := 18931918392567270517575666345525288776672944011529564945899709642065621470620212921727272957290648573032857062854719486396796047439003673423129767858080538586877989284931491319905159354026806917342987311959549542721769216469353100706910040198652537197874555881176929430846275050960028077182114528895417615819306151808233996207620506756677250572437474864099311811911376437249
def Rp_44 : Nat := 18931918392567253719075143843924520586590700365137728837554147199344395401014576098654460901114667654321571143985819461109329494606932160721234510874379601562091431609389034005911181002390430787639085396154150330683196605223488389188469116574778047495434358445522951908548967039571818573415952305557584485866088137610063310963726119985445352576177809154372681780475306442753
def Rp_45 : Nat := 19424166758957908598939201034497873917280505757753667261176998994987838904647995047456715821469067904411823635237278734318041176526950031819111690574679013927300608059383625583046071189277686975111716918336462892286425025175878775854664038622484088224830077057545662769847079300077586474531347208458705730964361184827850306084888729319192829779705339934785874382238544056811521
def Rp_46 : Nat := 18931918392550052054540102204737893942373206459897553891698205852808911086365067055069940105257757495041876433835604180656133654508410511660904040782261459984355629067901890146780111590032779607935691327981937276187229746742868311376620551728705867333683286914630637707157024095946806502218007586678135283933438145618689039666515865427511853100587862113126177882485133672449
def Rp_47 : Nat := 19424166758957891380476165470387672657023390752577960489325352263116471788110808550013972652873962621076022659716098564196880876191802231622853154337056685900470695523575820658264338666757003836972793615706993083681550492614068363378007875228700224214251546833715624360457727031494856158218177773321075183973255019231355229538625640525554151642945647114133299891101830658129921
def Rp_48 : Nat := 18931918374935547570657463677632210263659447493958409335214278770318218922911662591752262031338057538449745230876150649315269562639953058892002437620919904736362673694624738291201520735388593836815275684566613592183127726469509425489371371047050925032842354676219709586489308627117929724223472394727721913474243932977634496934851899036990298088843287589540517120969751396353
def Rp_49 : Nat := 19424166758940276892790783385651783413994740457829932885090745546938066313569834304672425201321272512239249475190118431102557823257685257521600310809440958499974207746665459783749375396445745776962702828001379669141435653567664500339384465802405110450050447238063171250079489948054816979353725493059994289479841759345940133270612215383600255971815754581734731200657965478576129
def Rp_50 : Nat := 19424166758940276875992282863150212485935953028556590732142597598906949847661799206997890930159807463834414105961212610083196707191548150430715189253591822495227174580934464386657570431739745636330486503634176379087366362561171746201238897844460543754917564888278501022165680798041964532340216159474502790058431501404075652975854159510493944685889847797992049962324265785098241
def Rp_51 : Nat := 19424166758940259674327747821541582153737625452654226113239098815043688746872336590491822236091250346681918929350048460283136518272145411428337718578901448698489389382483517854977050456215811516657422041326745691748905666795369840321145111829455575664827918819675087516121965204692868586657909416982184062125255891314835575012305051527073729811108916339956831930315191959420929
def Rp_52 : Nat := 18506274054060401737497262460531957503567095351298504073339336960927934332267300316434936641405447466715432479240335772222382499016803521334515676400753925947433591777775170279594686856301566062030630091807810003311418148238224927185097998089798537849222109541762038515141355499566725399265957298047101518267917740466724598254818532493757071460086935486809424870790661120
def Rp_53 : Nat := 18506274054043603236974760859763767421323448959462395727776894239701864726630477243622880465424528755429513594611266946289248193203841646706537466839489026981592201369273708442907784505494790951925632278897786339737381826808860479073882695788038538610994386158390188713188147564446052263809331303298769864053929241503662322701706439096058063138406267941389840809590785024
def Rp_54 : Nat := 19405253346839395388823362896765627000516946082532286042779795789789904204472991375959968398142430383365375823694573103740120356525742621435497718626480256245330141279623373886359206915524472235411128466554483925441420015482463773215699762130204844110181604017980712427468603036640911235731047302192022538570165457686751089306342407570426852140924033726339709903909008958292992
def Rp_55 : Nat := 18506256439555917854858735354848278789808129412153947589412254470235770878862836998756862721705490874584229504027040134028254293647246981324318079036231645640426882273297625212310955008992907974514215050880310911399370040639951297062012165791479200628208271932648166548534834272687401669444760385786523999781302968048919766241802347043641769458401727549390906870648013824
def Rp_56 : Nat := 18506256439539119354336233754080088707564483020317839243849811749009701273226013925944806545724572163298310619397971308095119987834285106683931865617363056362029901024583267206976922699827680567811020361247121684602445514688006159705097047505692730024110307195765950340214431573206720139295233579073828476510814432543241984069874854197055433073184409920168453323074044928
def Rp_57 : Nat := 19405253346821780884339480258238521316838260114354251273933362434419537471252889196716667711017588314607678507194791039113671092083433891969144396816076311331295393991360179409676105076763178009050465758345273367886015969455710662164438729491972289490226983308331494137636344533285989799754254524469703532592634364094033755343219229690417469143873200143550990105642820694967296
def Rp_58 : Nat := 18506256422337454819294594567453444490070577780142893387908465213525386623716970341424010688814412883603584362657467829902785840439261487925922382609596220003190158931810446574629723441897140225979052761895899984886513309802375455716754187806073948691580833687182235810883071475062581509315293066020819135725353746171298870377140711733853628000604571338477017100635341824
def Rp_59 : Nat := 19405253346821763682674945216599334690194042647588452411854410839334439607991895304103962113064455113072616483186017885669440154563432880383126417552526966378484482359274359245554622558386539100226047674091837140348234386700772183910994126174642131264128237134974232153604088887683086997059029062600214136413181557638473726304238537741302017856428249872013392585266802415633408
def Rp_60 : Nat := 19405253346821763665876444694097733922003960403968563936403161863167364317099099877843810081206367729525608534836193299166101767576406507248827559176807623352487025688081837359916049987858939523887035427682024619584480166078177156191811124127712839170423924625247890043457882787676634777453127237798086157757531224629435414320698683197388299211414481961637463542667805822288896
def Rp_61 : Nat := 18488219186964422049042937753046178080303467560196655801841026717644516558195884987914425105988220528963460244596081415270402095279054423173321911637166839863789513152493588686692331800802201970369271975145729459492453730004305951575642318060307779583171578313659654051752784177348120881974618297597769332911499509995875239230033227484196197405636115454203951848326431744
def Rp_62 : Nat := 18488219186947623548520436152277987998059821168360547456278583996418446952559061915102368930007301817677541359967012589337267789452769543145273223826327181407114743007901159401013718867437597264900343256437870533768689389975980510649341262647265469284782177580537985783592888844294784100144291544700059162853614643415003009190959289715546937708380747827021712249505973248
def Rp_63 : Nat := 18488219169745959013478796965651343780565915928185601600337237460934132303050018330581573073097142537982815103226509111144933628414988407420889963440185506491829681524050608288403418399459859203076125094001714034082254277200023345388551191515094596695458703973425305536635572576555759793580467734058563230590574167417245898656123575395834815023298496313928188325443666944
def Rp_64 : Nat := 19405253328784511091179139400801732888121790909740655299466291157205096919985977170448037055053550357661781758737039925649043503804624293013533536117243242299220318208436794956200153192800803364973544973444530200162144315266915751347624825592252266889431049234836684533977735340632946945137005059823056041594594182377022971905257579652891737166600350708936912636834925026214912
def Rp_65 : Nat := 18488201555241475130840269859967665066806949989041045116410154970241968849645555012903499153397185945851612128013213472950791452861721483096495453317886017017641387329914873125058571415990929527283677741489919728292155570349227109818551281505733084264902686563648441895703772882562207292179016891401490506023967204344908858783735720029376380688759063778550177908941390848
def Rp_66 : Nat := 19405253328766896586695256762274627204443104941562620505344283444732852929563569600273968341963241245728139950040542665186490749070562767731199832557855110097398781724011903447753057233542883760795967963538084162560982721921981048158968917250862868000740142783408706217973076560207997399896318989812618240087868109160726715077619617881351634342244350382374051430780435116852224
def Rp_67 : Nat := 19405253328766896569896756239773026436253022697942732029893010363899680854196135115546433915507706876704116560195264927878958205722404416273524896194910447097654306457340668174067661892750618265618938771555144372127449713358594719640771541769703369485194037345517829911150439229591106665581756975338880303111899250375792958155158465218528980724862788210305592868620898878358528
def Rp_68 : Nat := 19405253328766879368232221198133839809608805231176933167789375590731475666981700156768206200312165445503088272419258498991356480013247445678377063054400430423535809896084088010550596804890961092057497870733537296218142239333772648587626851982608217291963949056159391602466666697706804523621505003282209519310716376983613613423638244565574218439490739106674395238955202956493824
def Rp_69 : Nat := 19405234858637874601138486993779437608405506781193137398900980894681077414969056350342325094378349142316746201266949288835701519855216106626145433603743734101910736315724243546227509373471427406695807585659804037786724468504159201762538369191765953008278999721018317036470112369345863423258753557814714702577812003100591269673217987693883524130531234631952630003687159730536448
def Rp_70 : Nat := 18072516054253826030135483744983251125482765935847734085589697737672792538708955914784133700129978566246549082789909670837151967611581441795561442015157023744275338165636707020894250407306201299103788911507452918592386958252889910468816427988025593893867335936582272532404283228300518972949210051682090529870031143729110940687762536659995535350120744471882085539250176
def Rp_71 : Nat := 19405234858637857399473951952140250981761289287287897223979808131440637255569920679599430518100196518170055522605392705204486700676517413426074866523037051768382935695507473698846934370677854484659727355504699499761633477318880054009597529640043025814085201877553463280641618173448619468682661761429817963552077371755439665269246787260599541287735090048286240599247551430918144
def Rp_72 : Nat := 18054901549769943391608378061304537366516826791291250158507207045509339134245638236710214000173386435043573869494271476694976414344657104968789390054101031171901339653150870268421821297044103839126965041849203117129145921993323256760275734687242231926734417455112124071759120836209565841106468234431528505947664826264734211727571517269142011848981164649803288364974080
def Rp_73 : Nat := 19405234858620242894990069313613145298082575528321958104698898561460068762894283879677123405783576585045348260601181541718884065616778825346374845746263006666755309299021000069846717862874955658632109930602599532549112297528970455890643900576807841464058053391461757503835047842250446343735560717491111640788936750005226623662645422419283742818858355358939483710901957040275456
def Rp_74 : Nat := 19405234858620242878191568791111544529892493284675566268590577103683444321342135789803915467595560043712573582279481201077017126812420517302755914501626729264988633401759522347721780142629441549770504555868056804301293843262556324063405302572158784438953191644227857838569943711899295411712116063601312860016456337084890892336549150820479152773449657808088592840012764214722560
def Rp_75 : Nat := 19405234858620225676527033749472357903248275790770326093669404340420016160980969161856011738338274168350225894646728957830994453954508002700957322508903564920136691116094674982113318494643203963203052517405041406563689969337263664552048748731755718457556642587613500484800168252132550815856041329498338028587442029041089758282667139722021488188290980831246711071178723144237056
def Rp_76 : Nat := 17648958274137575810776259203827861854974833999462587279454454255018467293627394272598282903040814274314438535552718842764376722524280919716993106392497587853474658217480997958887299121941395233840721546042394434333488799679615280749033248820239872448949225050766749273966810796200926998356891368099399105772692153017339506974747556454146504941985287459648936345600
def Rp_77 : Nat := 19405234840582990286695762975313942727791783780013714311323496862307332259001285611976537867735202626821101685646364639486756484814739712791455563378000049702120418730812789861651140343694284814479485403617860335316314337805422571615814125621165223400548751122159955755957075549903660194829263956309308198053733027881424497114460830178643855233535188178828084251213698867134464
def Rp_78 : Nat := 19405234840565358580547345295147650417468852527142534991821156993901316576572486424682195392276771165701920427652832025770478176711010237264041916285205898794577590279312986305257359968966527584664853694182958880751100293493024781607993889404788774502213073926444527050315482800473938254461664559217667033186795210274580024817772193992378423346114039580299114739207129823969280
def Rp_79 : Nat := 18950424666621297289470428374189261014204750292716464186456394198278738718810294302539031626676136963178146320182251739363925789851103884203505192993376469861927708303869532082060202492174937598423986049802323026285251954175259327420787521616769847418893625831543280771653066339054929780002749841129549851384288242921958299975328918847687041457803382948086029877105260495873
def Rp_80 : Nat := 18950424631357884992635115021907350924132900862543773171338664869449133858027985848956891438926540643460853371047966093874892766257740031429189282515644918470418648044402360942398922059307165193904091357509009918180048144476896432180198652659032061266098499823902749678227873822236721287746667427416723197399808167479590378998403654748436492159073925053098997359645371139073
def Rp_81 : Nat := 18950424631357851395634070018750574740910635169089666680588841014882724726387836770000248928634755046170941895857528143423957129780993449880648102520127625163129741175499210952528457991425718059147554702936889123853622509289577892292716202021080400104747047348610445495589305015611356199197889435102489324458461541861421556789388174819439231937364584055339685104093685089281
def Rp_82 : Nat := 38772568831867966987747572777618421230224724221579912063166435624702173036158998852005471781509400638118589838992122345185861358836793822912388990681346085927217561359520189455654866168029165940591739698385400733584267713013904514823265641950399435527270509630929528448793674750303688087643540436499973764260465126138512644379536377905797179914842593724562153215609020378776577
def Rp_83 : Nat := 18950442703856670322240727011351182744477221702732519418574974439091897865955937101775239063893438151223187398552405339294597033987196446798912007965194728503563483165089037557369967263376702466795692396301889585799678864832595748869329763670271611399554452242890177011746965617115005946344711967880071882358944534339054311870998517708093419494890207019674375834208934298625
def Rp_84 : Nat := 18950442686224964173823046845058872421545968831553237866621408787576299835637480644638401486078981398467682304051307678215740101309685012218006519814703239135577722561259944910480987856325127562057262788896372798409774811393556988524233547662961729499551383938922396615227850305770283040556601618101395428712297488581910799331388492275396602142402710234257206125870605927425
def Rp_85 : Nat := 19424185229086913366016466340702070545508222554010777645981373638975082965387516269697333557620339351071093875855613014245530665449744554019085128603602410214639188776627706891388035814072549452335128981654044704299393166254039947403619013793883181614655506565948454383122622549575980978278009009022725227922222101748708164464092668063639620919824516324758205325094365587047425
def Rp_86 : Nat := 18950406594122478362863818316056965608723728746064851390230176361818434398562203019013402179901865775807423805762994383929385233125464672591580004612664241776641556250625192030833438665530223708097039312393992765605988732919554872495512105392711671947826011639436644056414941337544514955383200391066993486746741897872964939612991607375355168379576084766478837920691730252801
def Rp_87 : Nat := 18950406594088075033793735083518153989123658649059804825385782195636488150411784943667000517853395908985604315395915648391640997194430370813280743166277369051761614133010113470147733654674917910937597542170441911243179961403348287863784745194822430644156006100073136639420173135659449997840400666270029093464485722861845791696991546585804912783036179885607646785970339054593
def Rp_88 : Nat := 38772568867942506607665255600074490707558856792656201653064679049562668376983855022402628625300882944235086253650775667024434420620800170974826449306714100313216866102894671544123066272351371508695193543018682185276399547561982816402731140931821937231180687529297255796005157974931833519828108517349684580500525088718874943065063074477243364147414753183428858148918108409037825
def Rp_89 : Nat := 19424185247124183159176807213753140370738935536297659844556981781658021387196116226410911725131966071000882396892814153757743554805110639908922203712538393193717222221988267736472775506969123832589074956085246588473011149295591008335225365980956593206962049907380610479640407024411485023652917808354910104799945567809405982946626604911445791743790893196986414685081644725961729
def Rp_90 : Nat := 19424185247124165957512272172159788185763552960105894972937993328792398923338480226841353829766380024143359830102214615929689889762915177297569881868820399803544081425654346994913934118190773496453622132731576690885072772583572617118612692489663547372658431249879726306930751402320181899108476983860087557501345518738325309177996016275841429684122124659026035483703166871012353
def Rp_91 : Nat := 19424185247141814865325224878259331777543269903731443860712929748503143507125006119414305552870787920851231055226665034181602733941402751663409553522375924386420542079086597568230250132642139645314804877199588647434590805922546671086834514905275542218795922345958042077771687156891582009382325655771539236426694643283429076570488603031324634539754079063431746358522651393131521
def Rp_92 : Nat := 18931936447468786657676369654575059248194329061858473080878443566706740141769036621322241768655398635052509208451479903138043720067737684861000898657498566439459304599632218737133267820073512486194308554321201945815957698432753250921459097186730368912897456549280217114790177562311791707772717806661966801339806396829222860291034003381351726804686621948042066892810571743233
def Rp_93 : Nat := 38772605808235813991075566353562981380671141331775448015487547238583460596006090356702014595816771854706330467896104120051704083393230039586474134993988248268948457004238390277945710185715021658725543107480581595848325399829289842296725674480122388540019973799111035695068800231349761515766711428912678535126736779031715259157813488279074966399703368324883333689987834473086977
def Rp_94 : Nat := 18931936465083307940059483748813242230076279257335334771752503129582264456036233471887030130319432824074669301468993352091699303245519549968257299367461099658685220880131245715996056736763022600252188418754764652224570664162525250509047940676602410763979159183616387704395686909362580362552570664487436375443640287788917349897039567007504494723583143302941115247396702388225
def Rp_95 : Nat := 19424166758957874178795209591478494744885365522425970659317253700428739689556425412813612027511248670368943265369641719568080141226531450025163080031925865383166764712050514943096719714853611175699164868616408192038660752493459434733796966977280229703541472059932902689892676285783807772646603444540722137616325363795424283446724833093870356409024995155884612920509438822973441
def Rp_96 : Nat := 19424166758957891397258245155603989072431072893789640050770177818259051603006431158615151989843098942765867516087740772429825739945675755313511831781544541699173510252561893276917089390084296248346145104150889567062808832452446599636127394991872152809074903574331058195031173770018971098972424756217137336490465433252600919383213302275172526188450330333576394704888871822295041
def Rp_97 : Nat := 18950424648989574326131451061519942591174239191991162202923925590039858277945805510514524872432508327265547389546156756490702602858693659151474099063145797074577818709478168421644241286662585592384246218536194636714574950178414186455656084086416431763108392502766430335955849069532553607099503421790276808664792040325240194057970956185524989950286066458698010552766273946625
def Rp_98 : Nat := 18950424648989574326131451061519942591174239191991162202923925590039858277945805510514524891002067621383657902551613663892883645150349367958574385945981360038042736224107909934367027572302634489805450862841014252981430469809759895676386084156451694241940518570728526118150412348437044373783022255377269923108532383496819618951739185995739873595045747138475089616418190132225
def Rp_99 : Nat := 18950424648989574326099347793465532674178351967975812117155511230507766368090422943708826993647072473346498547028600886732996273852421673681353108842670365765195960308960668763263645386770694607379140610794474118538043350318978683954309814639293841285718858305473502262334914562870912288258622881249614280838275599338855136437660429728152577782060423469146242019573294433281
def Rp_100 : Nat := 18950424648972355863095886920732547756874501640359151148722421800783147893690659643857220571097031955869480490294759266985245586140205405309960718448524228603570845082857006665876973591816248248177907550717799447014040158719549928508400634817862434822286886547928653229713958181176742400181787983725150696567457500301818010454550730566421391708618200605947183248662619751425
def Rp_101 : Nat := 18950424648972355863063783683264272417063373958213713789509711896224206061369752494765313854858403955808341752031027862216525448218362269265313728686867764288401243047796304424847456391004286762193786057426474599655669714537493855868663891193715898895964182360385097177035026186352571287666977128729463246323230122487529782818522270009543042363903049450035734806988619514881
def Rp_102 : Nat := 19424185265196681994934755989563076139174186191268993693791905519901937966574452015752831454336045348984129577297700401149482876140214387095077907759951040377176456324797453024706262517467324207373384433658294682709734156824100042325227041406869591072219565203557386430462275014082242921518895329611001553711956039982972548153894852977625595544103168199018154398771029627372545
def Rp_103 : Nat := 18950424631357868177713770895227632268242986320811842700584057161013681799842892003641561935378117058703483025051946690109873152315748974899020360821901511110451814986463554105622373631916201101241593163652916088833953088428343081163386214628861681164941202907727062963576089696583145326051245665646252598412661847503957280758845313765255963829115599409691533225701592269825
def Rp_104 : Nat := 18950424631357868177681698947375029388440869971587124607856981154296755286936521810265394114065254201898738850446850595048828152847359189973844451116975253446566973200121706848370493766689606756558977948094384746457327612940601422644469253208936393442956467083001061704555534204575383771066957691379956950661345526574607904624040292073753287223028120695233063883191788504065
def Rp_105 : Nat := 18950424631357851379181176445804101329653440724748332316805619398826224555711634698651903104264904933471430908126752459015416273740254311394468888448428462222813909472799664659860656379480646118069440738370890287181393023558648959444393864874507196891156254559914899275868666232045054536229439854447623021853641002545399800111703797256058773358930950852164631049177043829761
def Rp_106 : Nat := 18950424631340649714646134837173769131325891961825026280211181797002744819904634623462084340359703462831011760742858227071489275653336577599772454793391560068695243112478455116676975571576629524378808920896311018664027595722609205988203136530015134818121006221980855555645534319623081219147592662731434847606582589798143881514845051102841049925773033861204341342196533822465
def Rp_107 : Nat := 18950406594105259883407432596025061977451238012568049300450923490539864475916588258466276151857795720293825100775238081539644422006210569879626031618925305019235493285933794167632888490402237288338067693151607586098420929214112734328282917388894943854598573308716476865842105235977511445765628402978491593186425029938101582408034782234799828753905604805294814422774080078849
def Rp_108 : Nat := 19424185247159446605103485199698680814622190329373901131117675512283766672197840485647043036160809873746870453620162868449389169278300642315894098379899252892642792619744923697598612457297636107695036705057577730358172130628236839211420471566625182631058722656966219611877963467457303367544375440094847274355729172127178894878143158769555493401168094399228616681703858130387969
def Rp_109 : Nat := 18950406594105259883375329327970622919702133196365635720037012614789658222365286888082148030923242899019712447135027246502949656526451102488178358252826961942443749489344897429472595549574228937849595296220920840619708558194731767710505479497559565965342958572319038641390418424591998801851990717495660451659396289766902127087204100321020431083163553477372892989946171753473
def Rp_110 : Nat := 18950406594088058218840287719340290721374584433442329658759396952846855495148177852379365003743063021305662891590047889945706909315038501476763091914491141967017244056202870454398883109956461748688493460507525747898921727732398609351912230034370277302404514292597880892845636295037295354485010152183134479348166761924303553961516171266636501509771947250276039119008086098945
def Rp_111 : Nat := 18950406576473553734957680481880119633964651199976922910480947353571616787184669125497928287682565096303674269203227429246997530665535622323472794282284775973624795299682683460890602333998608890320959097040836808315219286219133207008935674725341009688738577591599631383051891169929470945595566080506987943609171283950465926930613137609169511333673330225502523429804956451841
def Rp_112 : Nat := 18931936447451584976720506436143923807004041225797635654930234285497894086011713772193685930468135229973959751282421821999466984156872548635424819616309510180348838426325846502366277282838636547332019431788585628180290121201894807378189582904435906690216098446290434057860643609919339383664578943339831608735437244233219307586366492860740411814947619635916079763341234405377
def Rp_113 : Nat := 18931936447451584976720475085296214422347320076055188419736440704491782372023140871296123190438583726172842842658293167661032105086467974760701288734790074649880209910587254120599123191751646160107641449393038905289004725207565369290119278775286285542611755412932258504520384968074917348887253914987646776398002881653890616699492458519995985086255431969610584886701036929025
def Rp_114 : Nat := 18931936447451568178219952583725286363559890802713035471612597339494550179725849679477369552916605913104420285233225055538873918167621703454205056759464252455756791362878579353317821545545076626282286122834615718167325717352321163759336860000936548237322118359447018669917073968358502877336083675122142405582214483412703075343349926939472258623203693840437992864886006218753
def Rp_115 : Nat := 18931936447434366513684910975094954165232314900348416592796991582328774305777071474098620002063774729962635270360075308718727720857517817087943234786912735855739073409023969560501463954511239815258053367023856580914988467964825582344019147456901006188632461569013752623975948177362294272172381339854158276610353668843792092323767754614421009755381363410413504315366256410625
def Rp_116 : Nat := 18931936429819862029802303737634783077794590878978684685616684474729033344584332999027463045208340046959536295926775218806885441148138715055677424583470769537217977931278148783786303329055932978412957008075138897365044737769994706811142073254685492157726846386217213774918233491850791248810730724749787028466198191314522578110648256062497030362688686000820546667957447557121
def Rp_117 : Nat := 19424166758957908615754122362949144686725095317766801245662517934730272124761973498048363934650252940888725512094248335871477614654258000572693111935927713760064634652052296817523160370234080202302890419318591084398346688631238092174611180071407389885454638481847888015068779583766124423013249416820035483663785971148201743429268837551950831262178133294226814226841874013880321
def Rp_118 : Nat := 18506274071278881193883028371681208411400681828267364832365670149917131949696735454327398283501493396555043163574164696433001290787405849330627517709020479900807397211581717431941957584846549233329620869230404161399091361122251735403386027610917416946789500936259736498007960222255369616041286528167350310251997374339326181532016635704527919634692213221288775832696783872
def Rp_119 : Nat := 18506274071278881193883028371681179897970767523685158576303592697306791003007338091638554971655017916191076201039129279819743863657575257916778696570920640484033291627935501513165679933627540189080994600616591972358242707961207472625041933761222145685090385555514804709474737495784475562234349196959327099786454408092601508869247463746690870770332393747777615837394895872
def Rp_120 : Nat := 18506274071262082693360526770912989815727147635209707327327425644465139306329093272729623380356585701970191923985568692846096052404005949408070163690058771608317902682221266801959403712338922293949707570608547361308307115745768281979120019989485438871826189433245287480623344694279921515063485067182259272657728453239150355531005338225814124935291888128567034553085985792
def Rp_121 : Nat := 19405253346839395388839783718390750754919297477179660504684042415454514091210114077445300113912049292208488155069457598390280257600437061814743337210901694481849334409137545935281118217188076593949340116131442029075883540855315001892818615339051749510279319385441605171933649763757760394529016866678852948969677602232158562117143950955127739859614719493497350677665824264684544
def Rp_122 : Nat := 18506256439555934275680360478602666912292203801578781942376993190362707513983449826167956750235289633197619068107580850722485374038772334451734362920622117942273634301796873828834080091927745842089335102168570537022697930582549126691356902031374107108036392133847083074080919828328387529305101107123048788698635394204137310604155482039977476246996695577786851950079247360
def Rp_123 : Nat := 19405253328784528309658595786567644037372684793587948389573206860661091439318715519318197499882573250039860113350290360953781307952049973312252199312170163887835141112855940818862084231484308841900581675589187609246964978312375137534462667592653975529842846289259071024576298850175477470905133321413770408968684192868234981143490903982467445651689160392603761149333180298298368
def Rp_124 : Nat := 18072533272733282415901394894234158959069242879383479990382555202804521033636784034446542504786962399827356213401615779639448193061674075747188885907665961304151933824762927571623196731076548653527061872932652559589251115834258548023711925482183296156674671096529382235912921728466079331966998629688377368772666878991505913599691790809038819838216654530888331955273728
def Rp_125 : Nat := 18950424648989591157473616813368219614472674908072913924384533120625641974276009480537412526401969307124324985675376446390929722429326463467210577905114046664298531247886405590784819554796000028681517503481466214094570441392352679955780006828446401984754352903406275802036775269854109024300145794206942015473199013138685200499998702052866036936436214703461559232211503285249
def Rp (i : Fin 126) : Nat :=
  match i.val with
  | 0 => Rp_0
  | 1 => Rp_1
  | 2 => Rp_2
  | 3 => Rp_3
  | 4 => Rp_4
  | 5 => Rp_5
  | 6 => Rp_6
  | 7 => Rp_7
  | 8 => Rp_8
  | 9 => Rp_9
  | 10 => Rp_10
  | 11 => Rp_11
  | 12 => Rp_12
  | 13 => Rp_13
  | 14 => Rp_14
  | 15 => Rp_15
  | 16 => Rp_16
  | 17 => Rp_17
  | 18 => Rp_18
  | 19 => Rp_19
  | 20 => Rp_20
  | 21 => Rp_21
  | 22 => Rp_22
  | 23 => Rp_23
  | 24 => Rp_24
  | 25 => Rp_25
  | 26 => Rp_26
  | 27 => Rp_27
  | 28 => Rp_28
  | 29 => Rp_29
  | 30 => Rp_30
  | 31 => Rp_31
  | 32 => Rp_32
  | 33 => Rp_33
  | 34 => Rp_34
  | 35 => Rp_35
  | 36 => Rp_36
  | 37 => Rp_37
  | 38 => Rp_38
  | 39 => Rp_39
  | 40 => Rp_40
  | 41 => Rp_41
  | 42 => Rp_42
  | 43 => Rp_43
  | 44 => Rp_44
  | 45 => Rp_45
  | 46 => Rp_46
  | 47 => Rp_47
  | 48 => Rp_48
  | 49 => Rp_49
  | 50 => Rp_50
  | 51 => Rp_51
  | 52 => Rp_52
  | 53 => Rp_53
  | 54 => Rp_54
  | 55 => Rp_55
  | 56 => Rp_56
  | 57 => Rp_57
  | 58 => Rp_58
  | 59 => Rp_59
  | 60 => Rp_60
  | 61 => Rp_61
  | 62 => Rp_62
  | 63 => Rp_63
  | 64 => Rp_64
  | 65 => Rp_65
  | 66 => Rp_66
  | 67 => Rp_67
  | 68 => Rp_68
  | 69 => Rp_69
  | 70 => Rp_70
  | 71 => Rp_71
  | 72 => Rp_72
  | 73 => Rp_73
  | 74 => Rp_74
  | 75 => Rp_75
  | 76 => Rp_76
  | 77 => Rp_77
  | 78 => Rp_78
  | 79 => Rp_79
  | 80 => Rp_80
  | 81 => Rp_81
  | 82 => Rp_82
  | 83 => Rp_83
  | 84 => Rp_84
  | 85 => Rp_85
  | 86 => Rp_86
  | 87 => Rp_87
  | 88 => Rp_88
  | 89 => Rp_89
  | 90 => Rp_90
  | 91 => Rp_91
  | 92 => Rp_92
  | 93 => Rp_93
  | 94 => Rp_94
  | 95 => Rp_95
  | 96 => Rp_96
  | 97 => Rp_97
  | 98 => Rp_98
  | 99 => Rp_99
  | 100 => Rp_100
  | 101 => Rp_101
  | 102 => Rp_102
  | 103 => Rp_103
  | 104 => Rp_104
  | 105 => Rp_105
  | 106 => Rp_106
  | 107 => Rp_107
  | 108 => Rp_108
  | 109 => Rp_109
  | 110 => Rp_110
  | 111 => Rp_111
  | 112 => Rp_112
  | 113 => Rp_113
  | 114 => Rp_114
  | 115 => Rp_115
  | 116 => Rp_116
  | 117 => Rp_117
  | 118 => Rp_118
  | 119 => Rp_119
  | 120 => Rp_120
  | 121 => Rp_121
  | 122 => Rp_122
  | 123 => Rp_123
  | 124 => Rp_124
  | 125 => Rp_125
  | _ => 0
def WTree : BTree 7 := (.node (.node (.node (.node (.node (.node (.node (.leaf 38810432668582540132694284899577914850999755647015723107063596162174396022368590431486314568404476324311448437546158817255557143008373772570167257355929823915303015920308276295316723387372610622363070577514646756107640088806409985382375284834299871198893436253642954783442349506620919539141310841578187975261289974308163126176781592063989375818906491009284650116527616191102976) (.leaf 38772605808235779520486826898446712649398143441128319887913189769168399576278304025032682018722322900024137411028578432283188901864386624316413645273614774913069008320460545748697309689344238735459519236859057871400063256712254671732995885250522280143952990823634431238399996417950848427168882010477706786108115092819259709589860538138061816545157306162129521634484225908408320)) (.node (.leaf 38772568867942472137076468052742482959748141866708507970706988200425229657873918979713879643185523922070731833854244857688489323503894449366947089011815639123027764172413819449335376668154757903538714987502948897879841013712162723184510163180616247340188400544894188539625540995012694060848596435447335222446832695474055702347099873046337277913054035473802221704325980410085376) (.leaf 38772568831867966954084856374182224922941843037045988623131591519205753906000477197443060500240663766818824211220285547557049187196901781227348000577966225904482802019925492568183656030438752551163792327103187072710387671677982945891005782592657354730028474187200106271365019065888731019475236781565469625216694724382898276558776864584333640668296122123520652075487935248465920))) (.node (.node (.leaf 38772568831832737945117091128402380920952774385845146319081224920884250511711538289452561653421381676823461020182557071668248952688789483699867923343167544836886566705323453186463781303253483014686863691692640430302995627398652692202242594720989426123963864884116420644149920899942320899317645610028475615844399667770504568135155455396382465241299288223764517730147273094987776) (.leaf 38772568831832703541788021045154549042044581935990457996518675734753077168553052997550227181891284721657449923316309289953513796209777655284313743580242936749906492256774037132380070488090216149905147941072122318347519658605411158751374661920333500412434504914093877982404593655639638858184679212400021520132122035879281527404273012613972356671546361628159287130200651354603520)) (.node (.leaf 38772568831832703508158178356901129851547115472207608838823111170543760283564628280744848555819407794037541799076948343930332236917031798169538030794550928335354214569141046500851151904693184608492849098696149182363203455312358136724540968926393465294436920006987306581953229699389098602034989118169690675463781588536279354343930019023764722156815420350939731675068738723382274) (.leaf 37900813152912636848318226638625772583742564798184552793611619541797938287177483811350532627419475292183205784609685244258486386768156218750130612254457470045334227104233093624819790256878941307394032047001303820950783925084247905955735038985125312297670576496089158240407838422389518100694646193552388158508563233731865705780359334414662105721822030369709225541280282443776)))) (.node (.node (.node (.leaf 37863872859605253437975401232898529652841998590871548484970761323811595782177624201416781442655307498931504119090231393366671150613950845237195529222273029457467826607500100382082504142498180284869152180464067410154543626331165927624610980884190829578401359403114328318954784020442557083527474580373564917062531789611773691155013558788062977564507790353879859686421957705728) (.leaf 37863836785100070446363738317463249142167291006684719379200604235708093494575085276016455513763936241320906754182497551715409612297394004052124303555249411839706238325765009568368893511527105322933092727469402140222125422914414871005146992546201635747620823058296970086609615022003155754409147264345069972490807149529625163796980994554052626853416663166364401321329322622976)) (.node (.leaf 37863836749871061478598492552897394376043585237559536928902000566676742418122348421597119257974003261577146405193329842885672052201381741511904507436433959088126393024708627643746126313645297632540577044409837037419457045762640700051417047245090318175520451440772734385210840442903117276548680147825510895396498824685794940625732915878042851120300363237470343256519661846528) (.leaf 37863836749836658149528409305080435533498542556144375617915380836531203989336750045762725374911708405151615389227520108795018011615350479536767574041786678372548678332031814770772861892553616179717928103313099180873751314925578420587595045345382201654453947171614995873783693202103214895222644535407034763485273914212314637673417243926210810323685991850821032652940746162176))) (.node (.node (.leaf 37863836749836624519685721051661259620651479953327743006663194502484140901918582305414891167792390423864786913161082367119465075114288865399939483197803640952494350165176803223487453031926938094231297947945458185901565874328474742895059539967181118451598554694323541583938700878309666603549794060712588550257599207554960306976494159202895236481265058936464581713934316208130) (.leaf 37012512844641246922185768201782981024902121498274041381742975496035188254841916873631537620149748804407162164106173611670856328054483034840770105045953094779226851944666925248611407012009685646787258754377661901918882440800731959088537072651386390521492870695586118551226510106052440920023309929766420928838379985871521031676416644474904041817572889400814371291449524224)) (.node (.leaf 36976438339458255310522852766502470364089931263607515062514641554784027266917865582769424781012200113667859979839164717999995926591725635463538207911415272391753815188758095387537233860436969364643981889450727891888491463715943919666054316853352836456183748390088332391515490479335199961598914330937441732353834619936234313557996917255882385882525777750730229386861084672) (.leaf 36976403110449287545277088200647704240397731859081473532906020134919524180015596001430692248942729851274559880049841467127270476980922161440708879886869825299578548551301153170876028613218636633899701345637322682894321160027384556346305798537143819313541844950336869709718897686730983905975453007110460307357267681102313135122334397991020060046651708305759444092032385024))))) (.node (.node (.node (.node (.leaf 36976403076045958475193840383688861695355063695600491070474761715564187751219793003792666142954380759221441422921140956140090081034036611173108460621220855136402596142475511625742570404969399980842333884168754904369912790590188697593063856624725646445238483716508987421943705701581956351233633220661410520809419471201108133971518321312050467931577612534817089809517903872) (.leaf 36976403076012328632505586964512948848292460891921624029944525881332168849529865532631729656047256273305455969883869499140102612416297720117128401560355118117670263833180471897936965851491150482647751902290486509669497924148901116108456581999200310987889213568675333578065137576474283792529095762414637256110936726127890924781732577346577379376235409117641193081087721474)) (.node (.leaf 36145032074844967697447039259553692407130978025645889883713915961051553680864139957460249298861063179627980595297393290279892370620434396464155730014458205755260916976012025232043282583979022379943997897189409803825018007694281993943089832904146649478321095090965660177323285015143364362983898268659691361446381740080786368070720625758268167027379105392359270225281024) (.leaf 36109803065877202451682473404787568714931573499616701864122555758044171833074815100859354718607308288848324307747633961057254392899883167745401048911836710965223376350714739861895683658067170584359848832979097037344945139736370836773632819532466663655926195413711562239057745728100489735474548794533997952418908467989611760418526501222920537667202815753239361203732480))) (.node (.node (.leaf 36109768662548132368434656445945023672263410018634251485197173570345922436739083338304080407493779231337797299654323649212310410499765441936105390043572432161717480314947847981651398893491084791590723687408579153783929443576255689159209521667845882419771512894495493784039908287390486928221121695438172079949155076122335222715741155398178987247905768595388658167578624) (.leaf 36109768628918289680181237270032176609660606339767210966742701055988446142119009309210673492233648704399859345589716307754006457437790742301883204648784295036787367024590304587829068214346826643210695217080553232099119066551661246199664630858594053699110560125659505447329235914525667766141695080483044195420836646609268481232160720065016972047104891716447577128828930)) (.node (.leaf 35297882885590788767038124276907902741338845728169814339553135484336604488908251729249093791933912760851108501070857329404102984649684666350594025191577658713510563392841510481345062039737565860931397918043643453472833458734460941704510761641452436561078268618220021809411361088536479098033111142744722088916835675701052771615608575881333606246247084676330003890176) (.leaf 35263479556520705519221165434362860073175364745719435414182172385227337919601811001866598181341135932224433560984970417726190955557957846139115835797789105744510756762571479129869493605428214000173697432080729148229365335983365576616823517215979160527447364001860362410498281072916430930480327580589604194006506661618423017824778365905966613785728894463189419294720)))) (.node (.node (.node (.leaf 35263445926678017265801989521515797470371685878678916959709668999988716935663095028526048332259422562890487642177457331791021931091592521779182817039828413121862663109951469324051824428073072893760444547930227765721795963429356685741859991072845755565537656372714360788407456947778972427872749102034222847090660787704363751203281953188493136764750871942742170140674) (.leaf 34470588755459754655310668239167873770838716531415834315969858860968732781530890538643535414749630112713207131718587018165812476399026723227416752520328623998705089825607493196800853259112139862977389146866291081847705304450059099827032777628982519206751316951666044225950898977715519599759070012230152094091419573127311746083307785211435217872164027189350629376)) (.node (.leaf 34436958912771501236134755392105270967159849490897379843466473632801481382483491238794969074472092346572741838063923175577169854581633322049983219765457434689319006943311981761769359793040110247812934128838113052462691370536481138419785147532075933169470367551478867957429157175565402761594481544955295749111973425492542725784455032410637828872979943786679369730) (.leaf 33629842688253419175912847062602803678867040518454472503385228157032696662581534412885711986789152682199943201234299976149579936114876291064436738052204526063788092718078107189227890422890732663879818485193469777795597041539532361738071433136792903485810905811991081989676911304263088634369610883745406004992161548332561255648881867588514685349264293858639874))) (.node (.node (.leaf 18931918392567270533980420676476116223536488799922165955553142792429610818505974081719526291157097847880388720695297388554882757311883441622752486364344226711033746201773976378072102353029245644179567501209738398591284698326847240150426883289878698225391520798213158586730237363761938769750082832840583257709859222812082600931881288743030215236363480338000161253398102933506) (.leaf 38791500750207621837265800240777843879601224786127206346642742282040869323099518297557368945156061710035867299382350917585057291617580311951792140729651114654391484331315275010409770380428659783591673559978853386347630038039631158653794839099297615667349688816386502167472491425489267542268066397766459600549768351343616844554345206643927798892094703828468524778375589717346305)) (.node (.leaf 38791519238426825986521010071979703621778866250866223741811190966430989534743541953148465910190886282165815304173653076611261881637976953516973865906512168219612569797811713456166910553047638306426149170099729979220996522184479010375729235938935249895303830371224101391714718693300880123297296936094103385167975183717978963808474298751471570076358650689974575387642468195371010) (.leaf 38772568831850369684911804374704366747970813491585955112765152677830974581669218623262563332746191917784248089992322184107975444749947645130752045479829287145756416556980259512978769097851163091278890395921615015901434135203033582020527668666259974576515724339366366569561678002509048979697727894443507735007914688106531683718434599494795090458771175290718658902385615297315840)))))) (.node (.node (.node (.node (.node (.leaf 36976438339491885185283054038310403766486462188564346373214944635882036185432904300732927370355263932362589072264973332318892525176676553835350546509037170652647489711720017390487392597267116494793344113681183297978998927762469022977871215421402048143841449726604661127017668415593539166807282641984113079790794846177602212277498748763875734019176451262467439940978343937) (.leaf 19424148270756370592791273531427571883537669982323391593159858900250378460551666502093500779273259488688861670632366218327301155595494804269533614834019364705034290792097905159331553117121923740666911267532808599406310906185069669920720715999662711925156807372714266490266566890022505526859008353953134217572481609607162881150542648877298121140768062321805772595067269372968961)) (.node (.leaf 38810432668617838032411249926029345824071680033871404402820764583556262426522657364018249408932995048156271218651345009647526169223684013643195345804221485001991601402453201085424030640619050917560399126424982738020919813488587196307008330800543787517214385587772541838253343494869773536968197885050775049878653574166700922055526966718724281059735160542683085694171000479941632) (.leaf 18950406576490789012914604424786066220593766851052881896793325580282280085604297320670144637326039374198955028798449749895037865478016359139866658382813342633605136905447680995987235951699021859396089453422707956477647106587419646824687893098971299700552635962868986089500134601625876515139917208975963981595441668052690048706690101200585564709579790032544878725387911168001))) (.node (.node (.leaf 38810469644985650615611688916568869910683425105330372259063512134888317135012945075646669875593676308784159522418653249457029845401204848897170011125827737510081126292585498371467315976152113073783854275761532106204806279082541308200727814841998745792388027177468655333021036710261252169874614383272307345972016568261564030019871102816390668269587444654981693124989559476585474) (.leaf 37882343023925138695241297983434294723267497407214017167695206599836033346607469423091181577438337653274073877824026187044101218070253489171778711465560226477763162682474889055642397644410729253594177897276808695372217033475122732820177400011954843077214701101793093380734091085042457299136232741576625758624011364557503469550545359814928511291059008665707584034354444108801)) (.node (.leaf 38772568831832703524973115737001765770098436071646510380200434312137760856326511196972174546522818069426217193475670723558376493718664212293003596226970595917775577576366726523024523232268215325610304895625181561845561017689261419538447765618131025010481687231151427545897675832671874295106566362730089178103947950218867235596904960638659072071470823185264382308538907600357377) (.leaf 38810469681095419210900135924156803828386998945025346757868850352662074145376595747456510343351850493759558070407032601263531180298911098421046629563039184502597660897799452247496369659335424733866759377677552217504561676755830773768139973398314647262894941565293715383865402142912927886363773115419790584752211010543214578674514637360188669725098519038195172520343897021350914)))) (.node (.node (.node (.leaf 38810451192893881204719382813779564627098530164039461780984225009859614642264913689411310561989319805868827340546291293582276935849490509167196920411255799601649457641354264351652688635332336781848209188704077824605195519106614608407179335032932124828887490267651399134935784908390459284247473821964467468820590854202511291818824898186337356109996303072690858969822309543575553) (.leaf 18524346570081025720807854864653757865306475749636306807808738219176251228902364118508583858528051258339340541266314288610868141051355414304290851820510635962595206980329626981210227255403757438800549646785363520842293928556391334693585730866987590904213702519196150119355128032750937473839904019379545603832358807251846346617564762824683088659790756018421202276887560193)) (.node (.leaf 38810469644985650615611688916568869910683425105330372259063512134888317135012945075646669866067474238857025806679190280724407754532950054363589719270960089636863436764042863437306442020220042577501666353009322185235426462447388150514528339633373384117140032614096061141272177152059587358935304424666787964600626399045118931393890611600381279121906286215247383356982843036140546) (.leaf 38772587320034241514322526697287272532546712916700494067173163881350079393411024297933062090877687661635432316625102361653244890923692947496617557843592171912396628308776416812430111740227186363771036581053315810734654923031743488060485772104130656597646300436729769931919451152174020632635220088087775428443783932395495444481416951182410369581333580076932148779121379664463873))) (.node (.node (.leaf 37863854804755375954164154299240867635067629386151056957489052226459784394271326145304639749489804132381506748064545262202451343942693076099124506940011144630869478125929489672843940232159005656291052696096600054758260998584324116208064869707392888126696693500899173501470603941628099609687495512193328106335365193040067774910095751127417387955468730093575569509748983203841) (.leaf 18488201538039794158941046901447000376194781237873902641263333272153722287897995492438309519535483576237180086841213601354188050410927358168731286598413099816462548283779425212469251676288664807771655747415214503632572398902143458479754719436705997333565364874325212496739082254602078355292034901057479188532795975971916115395143568082139721004870331620026400645266276352)) (.node (.leaf 19424185247159446621934859437398366745247690190108094124102041814443159706994380203593228185189803623944175902462759824817339699536063969766755094450922502354778143622412127943455133977772229966135000997610468552049792187965166340744170498740100569710293314907612550380911352540129474269488740256383745179753799834016441366889514689473115289972955598441001355119310293679734785) (.leaf 19405234858637857399457515094541186020409509361840727523278280738183529759416717382241559645519555552446172489641204043810267756172051717415852314883517967360037132418329938442124711319979719260407723592474472322130736385395233128961859046215870105356936892009392627688631702483937028424018934551137771760559248016552666963253054884808281432254346221333140451871293239011051522))))) (.node (.node (.node (.node (.leaf 19405234822510457030793838761138322412035067107219130418208252937201965524185874322927635396964404613873345386906258573794549842308914708861881259136089667492141395967308034574072894969723582854538302791664130090726128603832366063388542826226090774918917410115383509563504847254336842726332847691545165533626865174422939352338157900107674560110742838109954814804534183930627074) (.leaf 37882324986655328752836775674666382755166914573586907005974243474006286273065164994520924131114737192109235967181349302069194960692456884732934685501815815297404358402407887819642728681381061214959229203966207929354710566614392700484552730082457453451130766728740550445326292966132517717821798317612343281079674730094630889444367583362915271180200204476094907534365881794561)) (.node (.leaf 19424185265196699196599307098465849514485604753527052222140710517111150452180782240274776506634595903666820900012617396182843463615932528754924817599018633987888187946391594501389103658734612052429399473431158961573485624653969265365103492085056244183435260442267434952745611116749350305300460880632543120198672161625572050276511307209289977440904877830134788286994961868523521) (.leaf 38772568849887587822633760070250914380574347728061309307912676362292676842119363495445452578351407032625863066292885559699894364025789917241306970235671899044523318656921606500110113291634154750130020098546624261800330006520226741394961255296598664453225894039886517949746806671037964671868132129785466179009507406620455723215751253585481790158708837096796109437994982090736640))) (.node (.node (.leaf 19424185265179067490467326291528121956037511683837526845747238837990875172971887317934948832030915855640937875042015057189334836692236136888321565077372234307802100492896192216541848547810164263936766667975644783106548884306116690064256580348356675720203869679202368876218864458996946136639570466137489105010808143927285493231846566813838453095161238780300111975219789518864386) (.leaf 38772605844380846065953391698913962730392150409936500928133174448380748027902871950203417764884002067574554856396355779218438281332720660204831857234470099205534723070742129538317025153074996732921460202814084413281324785544217620555140259155393174800171807632983977580354283345577540407275503458492679609530431665715823426854661474541066720508650582470067097733536748454021121)) (.node (.leaf 38810469681130648219867901169921354748502855842427901619922867692423506397237507288769864710115290437934430145558392261995704180207396193505149567875248380436021438605742059042724453560363317598659473548793974273621950607548528405691513885105771923963912845070008246075244402535673685227860076922437296289607198509297063999356409259120901657780997267585969371309642054559073282) (.leaf 18931918374918329091185026277663986796476289430336192486291468459409448463363512787218715809278882195808967595382851936617438216645597540709221825088910380743049088066973808333481256690903662465405391774478775000531472650116478370149051715727051972465453498499928411228456525201335571147678696032831753318882305946964488062236087458630824482722447311029500769573129854912513)))) (.node (.node (.node (.leaf 38791500768297769614450107616012741876322894187903580050642714669513970564360896005839927713921574246202272381320057172022053897554010586877955453152163564058709875211184000571240735400775231158929545776179138066011122643593462638319391996582021450386453563219207470688714704015689585571750951531847049767378607623420328909381515143779234840682093715452508909172633804751243265) (.leaf 19424166777012758459624479687043280361324861601276128529278663538507893514991354976067109022840959790332086362200234409605748517856385604840058979522266330496528869491223205276773426226185519314168920980341080166188619043517822701389348304348019022608143010986732741493419334818541107724752750965610424551864384620682219751614412030941028760748853092327058362543860739705145345)) (.node (.leaf 38772605844345582619993872038382620179333473259746173100200283650994371569879049902610402265997165561672389536662583367843854825870482106866765930690136337258655591261996162688019881911430663220405037151123867307293158126250551510171723798731038675645341062104005682218642770669884026906193484048906212925700431499408043877530005328592014178451739907622603938291395378936808450) (.leaf 19424148252666188378598806987110194655597871022603476236985711961875695557965048674690370439903205786477797433557644239330587213717824235105791580322197622711746813456229706716990733226254237240347195359838669756768969722039279348594706307303675645978886476243054921608019368947975592485836767910957288417824591771320789127962536473207808764206911250452062318881383336635271168))) (.node (.node (.leaf 38810469645020879624579454162333420830799282002732927121117529474615267385430810181152510503362214306208412368381825459049777375807326711934100082706976972009246624261240526867937612355336565086507277403663307958209110262702645520373050306415610150807457919188815230336134283910165429124097587428809720688965289361481624996692039742035712189510668800801031447031212404621968386) (.leaf 19386284415916351754111930853051660114822191846963119891789379875131581404446365204922338758902284942784550840033409793163551439428604551334864849051938977035253191131845983955189883073170333055861684410838292569516728155164121443752524935890056206393619596393711486355525705829327061574318210299758520600012693653301595630302138427004417004193171774139891381319730299511242752)) (.node (.leaf 19386321392354691245997116136059759441005255797855002879211857383126778379481861209633670487189937462078062949543101764553129319988617573735374110198138000099579311021312063123383331897950207866286949723756870650898180833237548924292408439852473390000737360340621528401462713563913819581986712480879016064864191966221837525400598015513843702575373556649483366874958340625006593) (.leaf 18072550508044113023660952071815119466204409031707209306035980845167177554083810063408309880979245991467816299185868423374308983160931024601193553123654565248653154567086558520293975944450799880954510350959075468274375129099542479680179846908895826885694952430092683577668817089458283256030772030100841340138010359221700466141065014462892887130770674092082463845123073))))))) (.node (.node (.node (.node (.node (.node (.leaf 19405253346821780884323059436582826333311252485982997294637037029381164504253747733895089708086345228315024317957164850256305982643604191881651040592839270017739247972000388100987596165648837810962063632978645175099578758123497699117219171085456115646468464082944898860021456783282953423739092967480894725656643566631504447372783984955431112861163638791336809398379728787736578) (.leaf 19405234822510457030793838761138322412035053198242192952497156337123339125294061423150642815900215189031927374116326799764281548398129863982652020387963115450179376601085759037464231682807786412477239325654158947619216894451237366853407563918205467834796853429624381269229123038082187646146646515429978385456859008008569706378827083327966350947552627601024178860114436210820098)) (.node (.leaf 37863836785117288958677834627764935754790719792387932323451438368090101325510822112138200490045734562782501228643766593098222825516253071005553649878860191359568569046925370566316166521863094990561848149256016237167742104302840568076445329311353311605440526990072289886589257808443093236214727087114605982643060081834516400732369445634537833144838679217591772002312789164033) (.leaf 38791537762738132638418537349096425818115116241556329392867438544267215672058938827405372500818585448756391770053332738987888374765823668836346909072056806401423543033181036754132425055027017594851956240054174364910604979232951594470719371603870827195173940814775120840209212552782481838070550983400613402985433201729026620430229595970599233500978644101892721224569861751964673))) (.node (.node (.leaf 38791537762755747142902419971963430598275233115084873221427401802173298770551669598313271186738609997766501710129878297750994094082082223966751303764950138143128041251859746222069577632135885496478237999810749384394607954786336887329666379293281380389805722543221279342186702896571956716676177776163727586337560770668514673378774401042334668228192425188229522981832776851915777) (.leaf 38810451174856628646853435706518591351214624198282942874003322526083406549212766721202811196118277768413636575584254490665963867838211083526766401216415991248903278761262833923278640651397564265564216469521348306163626606581810231940917972791811885419887040044649573359991437583804184087797851364031080645982390611586023307065621814307266364138546007762592761881252681326003201)) (.node (.leaf 19386302922190423032976719903417870839211491685023282703723468587778247675365307465455568161574398676218427258759816933031167834079980561476326658533471685509327355152836667409521639491022621610696632222066568495310734794136167687550408578155018693536786153842282344681312233286214561679451720640641299732101230190252606275012936859314787511115180526954524426355216706248377346) (.leaf 38810451174874243151337318329385596131374741071811486702563285783989489647705497492110709920068759751708459847146521114157582629644477879566381844624053651973652806221043006421420457106242683216188356880921254994144353347513711669773345123818248649108447575392442683338381227968163927179367352380439443628831352750108093260861415422959530840896128615414330441107898617042043905)))) (.node (.node (.node (.leaf 19405253328784528309658595786567644051957318130937457090722097927922097237994101404293521043635306112605926653751490873340862859576677861535445083068308531102896815770322111403983176688973907486384633820987417730944186907505778010360016486227667005076037034495310074947017188660598317302201975229229142212863637599694020332386898079477396866393152571254525979827389088792577024) (.leaf 38810451192911495742833124145198491015334419565040367147965661891588427750299450757966234862245866948753305203638003696891178423889711944838565718184595063272217029215394344073239955531664424598055947116866226404353199745182713913113747400369349142677570997059830092336788849035661383917469068938613598411709877055361370574836062732095685905496412476670780588825273499040875521)) (.node (.leaf 38810451192911512944497659186822384574690044679174672366548239980707476659564617953447802170545888564410232690147166661969557964783389927414281213390767356265750397407971244102573955243047128122273847176165660996068708550358591181364519122546385447066112401350711312111796908349246372073697222939767486048063977385043470423846804144119963479808268657282977195543638902611903489) (.leaf 38810451192929127448981541809689389354850161552703216195108203238613559758057348724355700894496370547705055961741646335907212113736783333487884051537639150013874798011705223231010737586868064163457961002228056770178748361560902413922879484300814578945970180817379556902176813605724148624447582373057172885355436143448081408165533314488850847510300369168947477534774074620773377))) (.node (.node (.leaf 18488201538006180769146335842566139257778772800542628784160132771674318457621785382924497075299252279498981870863408291346307147109795560792337538986530485987338553768497628829503065074221513234303889790465686086545900615246930775432517046446388202188414382903028528366760461866757655330735355797842540844988764648730321239011017447973965129226433931722776382731741825025) (.leaf 38810469663058166636202814563566629911231971960707968607546413206025283621029056921718311855831122749241004676792541758834884096103721690534770077046591316841965498694444638188962250082112288620509616278592173922500690549121168099464911090170645741943726921377473726733633161342050542096594035931008008199095975796093411378449450854672076859004148403782330382015730521608291329)) (.node (.leaf 38810469681113033732182503002246529575351767327465392881508752571530304822115740958481735521958711965033885335923422818719209908022595885145647104291695408192928521364383226212634353326375423168317465301844156489733640159392116829380460835205750032832108745541735570442102943629108904138792797899280965130574945817039212827505131329845501294673120668781120019806189485948929025) (.leaf 18950424648972355846642962042832516090109519660374159199027627845299726336394926129850656761414479331579536290669512573309020121268768817032203701241977691259643025201761749407675316345630043332952191425710680570137211699901392688198329195714906339931981561763083246277098082337901388986920635566690398916994573008804226411428681019959216056722638434880307764723408231727104))))) (.node (.node (.node (.node (.leaf 38791500786317390482999011265085790723005233357446016327836930307244223149921724269865453066683897819660958649167167741881074185121497023537851190234099827601975769069136914331108484732019227438180023140087658612440152069188464089561996462511748657364588587645968752937750436279741746335740651728283430253095765149779679900514834156131956309362407476753890874037358832886219778) (.leaf 19424166740867760821754861603005840239659954979987152594219651436318433799265270511392452807792629486539417910571576726999546192193452410983335982313849561208562310079014643947640221553098116703348672639836191453536573414561097509102074549809953590050712270043396442734512073644284505127190764049350882983971452388197574955895661656239695345785124296307957286615810095630517249)) (.node (.leaf 38791500750225270778675770027854425701256705879326120037313887946448002643381627831980894071942962246080866622858605558400458302397189013461275231310147228927969173347794916777902000002367280443118041444024585128359065099523735070010406553704710358088150129611904861519643561916213582310294230567118651286448097296422114258637327083115698438726393415227955641301732629204173824) (.leaf 38810451174838996907108016965689026455708873606201806365302796310041567323639884487970376072650738330683003792777624000299680862125895675584109590417023024455924195275129266394941938398193057761659601181369993478223494614366201604404979702259123759639906830291350370930896689148557176055196831936680297200203922128767678631487400491334756528863772604759265914638231754485270528))) (.node (.node (.leaf 19424166777012775694918889488837874484918898009948486838473376620713656108529437348865935851659412202531693363795466648104965105454171655168192715202990812541681243565653557571662225755887884359018590574880929638048537712817036305240437091386375099620487895260494680579516179063751821180199250845563660223543986294237121765280795305278400501796813773408073081910999007048499200) (.leaf 19386302904135538718501154273022360140701128150412730742756329877424534042113026551823709741094528748664071353345358621351866155856297642592406899248988828035836756732935530224436988976939556927191735046566302516285537967923896767369993027328923786664364422956055281996608925327141116449733800775841458748230815943433891383146473051925656030451334050634104830545131962940524545)) (.node (.leaf 19386284415951632452147923964604693807041826489850718067966136538180096013207098979311609263064753700426558534104501927183094723582723660625915101920222529611918366843205671021181187180747693635628893153710883658734592755438124953603719733435034455656494307107229545564374628938719201743611085383293059084850014236735986984085085615095870931223096613657546958260853909090205697) (.leaf 38772568849905254016169417681070021743170845957537723254901840314526501644012816121649161920141402370148012745649137481378804865355672467861304322171320910628248893122962722642357653394863624115816752622649818789385131277087375895171321743071042044980839495951221330586931009300492522068057687420816425715744754137312318525453074759474350076903074054905367403403031356899328000)))) (.node (.node (.node (.leaf 19405216352363786120609178906412397040361308585185488253857523212948227474833928433433309302505907029333511760831126942114614007901022115465631377705306416358889275715893353315748393384757382911341240339326374022468296196263482217191534716313068813363739058383566860615262513178959253866021084703449190853952814070662446562355474213960118247251007179314729615685952587509532673) (.leaf 18488201572443123245075913467448979598105949289796376417291059299062577652453501566521035747086808631757723268866259895899622408741573026307632807743110448446933449283857053166661770498344176488912438991578780629891168331231387944289511008060679944119829655363878083103011132667149219602482108406202554906161569781938412656377278697909813800144860896338324506137849757696)) (.node (.leaf 38810432668600171872488966089622779946396541858872092303329955392796555767900945791939849554906857332749068828103899054634497701732600169089028108969518736995162965793202687212742510113324906333374385372665679559717749215121406605661128554772681051140521941144858208516069640866669796682500112964836204013550312700049237640714915032866316898990317917617238245325003931297776640) (.leaf 19386302904117924197218771096302966592426600250548637747201240851005118960881029675578402489783653569054755135778582567997057186130054663671276242587985444385089870263068021129559725489669655996238571934985916256328455672211946943268808355368045552594333869927775636124752565279244419632031247611026283857616944405369551458816255849667584712391400294370202404438795486433904642))) (.node (.node (.leaf 38810451174856628630071355974321927450469631504950256842339590983540709331025565724723200663322853796457982829631817905729508213060209170834422820454910858403169433717184565712378381174682494760916305460585208755946142720249327689963519222967923914690573743951667727682252511050304194833179415631129962381208630235701446240830076638611294308940064179794760464892642707399247872) (.leaf 19386302922190405814480842711686921918996911324702435995013385555157357324265769277465371498155652124461926643958867698753637128644384080071430089095408769413928794657796695543971072816524947197318033323925974497095668412444466816216453520119310640477076250157768874482842888352080553292898304300535919240835486159914727889575980221287155166903998261327157799984269558535948289)) (.node (.leaf 38810432668582540149509222279678550769565332947828791636387682293044804594281266583785813788242947589492921567746235311325870344447170949378402567734321925149861212950773930662424590843754139987026448967553942816878552842442750905692687418585498261440905742843830750301710096037772783993486208919021510738681276774734241802357530641109390265882234213272231568898788696111712257) (.leaf 18488201538039794174992665635570057162863697384905322437500057365967371549297627412037908250210145328836797521257143051944638568745197713439070260951358313848379582247973000902805784858210133748000376206542831797812544107328595529219337683899670203011284034638151380654425513008505812920688135641950792435622902354080171845221599730845650692465123940634073603849840492544)))))) (.node (.node (.node (.node (.node (.leaf 19405234858620242894973632471658932962326981105334724588214028088064946560927474608603785587290149496712780965807882858492573602280233466087681514440431799495818044945738673690757392479754740167115401624217159560253495831770260280234362890273826438570963619106208745519875984242022550820655396988822862068008053531262203219737026389604981525062534090735943014265822629729404930) (.leaf 19405234840565341362067904929695534782254123666307421681197214323054576315798239967972888148640949027963684484507389780860525685139911030154530780496100505133104346688851495480139124369412421688319219755450090256054567089904454212767935696617429208126592820879121167956261737841455366317612402028978505520563684457773343925352263970677803135738540516855992089663013762370634754)) (.node (.leaf 19405234840565358563732439971319428341609748780441726899779792412173625225063407163454455456931685863973586693591634504111937518671466331394317520421029071321467127524862284796426401710202511650114404565105967868004759249770708620306244529888892713224867875305534880517254718024086639767668433317901219364613801588023566905283500379818187860088766970222001960261337500645065730) (.leaf 38810469681130648219867901169906061666629644075059893521493066260721222443801647078788613485421703292071246044743119950114886008270614568918086387952952497722732663559309816834202108911025985401811848916688112263525669687292318295902610956352432260138427386330720980860552803065067161491554868840371561480670832452248053480828800913330345402743123654961942336465128905902130178))) (.node (.node (.leaf 19405234840582973068216322594186433121769865653970270728339755670079708323556137934362354171374553488714525882069834524149023064079434522977901351028820559730774030027620340878859469922367739951087369025196323361690773384330319774757081430153156575363997718742151401495078314389774106632082743556830184078274003145680886164028195228296023664179305222719916556526379661947569154) (.leaf 38810469681095384807571065840878385785732382960421390558118150009988498703158834357029950407717560514565614829613069192883165628909179061872018344845796251887489744102407186848717918578302777205310762500931975327517159276298437635903039927989084509313030876571428492301658269593035607619244250118204162246790430567337000274431056360998427401208069337608686168499774767519237122)) (.node (.leaf 38810469681095419210900135924126217664640575410289330561009247489257506238504864883980170591183878363567472931202257921979316571451163701140522120538456668362003670553432256954586999258298654969604191067520608991516101545213081489356369339545245408062284556989516661952014316717694567178107793151643363610135554504873218966586018482737624496200780560151815990387915805623845890) (.leaf 19405234858620225659712128456979675520236093501720029550092129967094951381112624870767934712220885433980694126869827540305220119650076242632444891497691482641626541661017553475604059279524336607933324548971400834565447104200591004698230808696550433824612173673392070078898936144479868351392007899966151330533374275653598098461749140940100642811418661257777698149275732961920002)))) (.node (.node (.node (.leaf 38810469645020914027908524245565959627834262685232859025578825522181957282560607359332907895139484382617256986176343685967414581260642963678064618250497298358329287940760813291804244685498175238775401413705420817370388399394383142971192113227196560933080994390661039895660877299135011259122368680789549732844481837442679070697875543088666539084040851964009073127813782325691394) (.leaf 38810469645020879624579454162318127748926070235364919022687728042912972196412857091915538355328950164621271445950987081204743950236506632036336519344341997694911203499944743476583115951860051873360278971121601433082606641666353003741063566828629291993594258536978012349487180459370229350172692323629465852600462334861654334190834411781043221804351242760429467246988523025204226)) (.node (.leaf 38810469644985650615611688916538283746937001570594356062203909271472243992078105854312104614070258487333155341397427237907022055348042279447698986467757886724748107525042583905958464761937735926282217621792569711588644689847711491023434462237155709237984612914360087082162080965321081612316469927936281952231972778033194264008455170350801517698041752865224991434142139232027650) (.leaf 19405253328766879351417283818063805018609170998413032998973637129273990024256219282178453163117014783978681577776481790587586975211411174271602220853906070187193155134239762821581436693668842056063106512564014387011044839079211346589839159748543079196844241203190933260311244111770485203995340984723491610648596095077415868202451095421956462462955447082750649891129553425794050))) (.node (.node (.leaf 38810432704727606644498165384201614100001182442565726893791770304387717265077292036558549035397755922405963030769844842719025805497250078854591855844903847592996033795594669811982416567312648842400208921334736980736571522347875966591639734385553939077572844507405308222176570044234635412080430323446572738721197175044290706344273901844601633114313701059944351351481504501859330) (.leaf 38810432704727572241169095300953782221092989992697786890900696929784806514205900568075711246528885058881137259591901507710390980461883944391685643811394003172318887184632091444760166285569817334357104854857416271240736260023479417353494189408387129715012625118756741188873385749633862980740540007775355775599930159505897137033516225959373832391804578162321035646250024942175234)) (.node (.leaf 38810432704692343232201330055173938219103921327927223930441561336404197632862559439432790469533468360060624659589529892522789872909498517600903811390525748750278195054619897136699020296689576514618358575015663252126568713142404403808621958135408004185950952277753448033654411346392121227777902229447431397942702189661178902220920976446573168237071892532758927209900407499260930) (.leaf 38810432668617838049209718376613680182297608602870752420286713726430548383318887565249146443110325071001537533891456036991936035240403330197910298689549816048502528978115745238727778705838626963933177860346935830432579379186567948731253892770262815444123271775956938049595320299379885361867109324517266041300417478497745635539820587115300728027561886615223280288708212844135426))))) (.node (.node (.node (.node (.leaf 19424166758940259657496405624469532098846399866350790388421106439436714375120209294520829559760879252059967900981125968118118573434750180553255061664473434687393039244832005845829530427838157281256349322129415382782160694948112364363058336793755026968589213896838795780853434455635590229976964808810971952087467781897152803231209954114230357443644251971969622386172225122206722) (.leaf 38772605844380846032290707398730527736568406098945442042887045178059499701620400539566869681215934661890774316693881352592797088005032150020245638773695814432114116381487929100375662381989895629868812345989783852458301469798266675695496013923323782089030196079013297682981616513705786838626489534502838245637658614067100172056745325133236045870557555198350279800365711246754818)) (.node (.leaf 38772605844380811628961637315482695857660213649104005400653020180400041316933722676229705404098115529968784166673765862185649725483476351202129366941801109839730855392236204533023321987780961553004174314620504054574598006476673387350385158472572412456912791558430016825784340863685827389778182597258483886971048892319050353303061622659886136514086408318342418989198503525221378) (.leaf 38772605844345582619993872069702851855671145011472883753011422577114655408737113216756460660179671992451947632287107118943754777237518618280764969187618584197245869438484466791599308416953622723835702279402498412117927744345323987338394898618113810609387026711091274450850350208909946271363855757717360521861179100415959826359104021731970406427112633080467379028221905178985474))) (.node (.node (.leaf 38772605808271077437002260391142593818864860077204316568015476824649330661446670572321074504577045878357151697079014135793463524164762219828813437291969652502358347439693908645592984894835875075297712236586102170439669335697384019055819323068968520679032360027219239685019260432555628174406544577495018573571949165408123517162172582422737772902414978280796459972561177684214786) (.leaf 38772568867977770053591901529778248291060237601351239281132065344161979341289697402698620063415369456195207172509080062613431945881443321489417907257021728406264034066994147612709468193785138690510216365190308218030949504497177877806190681303141020819151468346078827914189460597507362406927276409217603397879615028442113177787779121620408004314491270447335828421218552560747522)) (.node (.leaf 38791519256481693099315635906420340078813610924060653143381166592870316231640054995351469110255754059911268276164798255366760377220964551964852052709523496926945649644257693919650095726793544575802511054706464565597892983018750516247370454896564021883721100930182025251375622958033454369858413780163564046086907863211742706147648353449096979733262737622775029406656972870125570) (.leaf 37900849297979148652198695586901181477460400953362620057725996904190351306505677168376762152016285383792640256764307976610661747731964375593909084579397302576860977154004460112030827991455569283381177386769559675235891381371848430578098802333432197945936814148260749098973653051529593112567387347639970242249332959712701127475538764981572148066830399841758546190937938198530)))) (.node (.node (.node (.leaf 37900849297944745323128612339099142700562765458472300326826132046787576079227200884212640328266474081007399768828706214539884669182751317758798050922095210551716597323560344553781330934856109209618921576778251473865992320779945666052376213066823233035231173812179133644596666400310263294467258561748091091682851702847330443751881234432772070078778066055957155111595408359426) (.leaf 37900849262715736355363366589811435157384018690784895885364518066345754307590083683126917536807250629998226334375904787794319027200102163119219871142258200217060702241474386100313948219389814844885489325093743898983466964959348387706472791364835777854264856682234600143274099050968696122154521889756870278067598489522457830768546368661365769674979815589425615604435127369730)) (.node (.leaf 37900813188210553363751719319198910942347328578882747828671813863765506188825925938578395966118739942419873199035203146417237871130367281676691401277969365890245425041463377753287846166361140360373557092519892928107765337216944985455853655467139317311871088837255898774678282842669385725436532259238182882950115778660623447639626486350938709145857233501572233855321863356418) (.leaf 37863872894903169953424929872089952913626438831388870973713880704317974472312241433904759819397209734521914630235485118126926935282155008202323397395927530703898628531108993489162632382702848940710425402188296855258967340026052294760162421743781711334356921287450958367243110211761107096099289519252001298329027617789533205442631967458215566892182107900816119818547543146498))) (.node (.node (.leaf 37012548142557778776484413782823002768562320427323882779601960925386951133383143968102634313862397698239499228039362125875718152647505782596207304059994008341805436574526339674752843082808538847215156863277921700552991073476325075118621165444769640064536232930061198663826666589025019292808401558949792626912295939663250343854977967596710374067190322458278347626537549826) (.leaf 19405234840565341345252983601228941047051169321026371066453095852381889063337789161438991033697939370376395745702761771201214378797921661163793000764068945296151940634615932945064716805997920335108721872498193323775498189311520327754767678559033556214581264022227326360223121815170028573597938292018979488540410032438957139133004557827232020178881197787915363089399403696359425)) (.node (.leaf 0) (.leaf 0))))))))
theorem hW_valid : checkWTreeValid 7 WTree 0 = true := rfl
theorem match_r_0 : checkPackPow2 7 Rp_0 0 (fun c => if hc : c < 126 then rayOf R_pk_0 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_1 : checkPackPow2 7 Rp_1 0 (fun c => if hc : c < 126 then rayOf R_pk_1 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_2 : checkPackPow2 7 Rp_2 0 (fun c => if hc : c < 126 then rayOf R_pk_2 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_3 : checkPackPow2 7 Rp_3 0 (fun c => if hc : c < 126 then rayOf R_pk_3 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_4 : checkPackPow2 7 Rp_4 0 (fun c => if hc : c < 126 then rayOf R_pk_4 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_5 : checkPackPow2 7 Rp_5 0 (fun c => if hc : c < 126 then rayOf R_pk_5 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_6 : checkPackPow2 7 Rp_6 0 (fun c => if hc : c < 126 then rayOf R_pk_6 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_7 : checkPackPow2 7 Rp_7 0 (fun c => if hc : c < 126 then rayOf R_pk_7 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_8 : checkPackPow2 7 Rp_8 0 (fun c => if hc : c < 126 then rayOf R_pk_8 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_9 : checkPackPow2 7 Rp_9 0 (fun c => if hc : c < 126 then rayOf R_pk_9 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_10 : checkPackPow2 7 Rp_10 0 (fun c => if hc : c < 126 then rayOf R_pk_10 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_11 : checkPackPow2 7 Rp_11 0 (fun c => if hc : c < 126 then rayOf R_pk_11 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_12 : checkPackPow2 7 Rp_12 0 (fun c => if hc : c < 126 then rayOf R_pk_12 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_13 : checkPackPow2 7 Rp_13 0 (fun c => if hc : c < 126 then rayOf R_pk_13 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_14 : checkPackPow2 7 Rp_14 0 (fun c => if hc : c < 126 then rayOf R_pk_14 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_15 : checkPackPow2 7 Rp_15 0 (fun c => if hc : c < 126 then rayOf R_pk_15 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_16 : checkPackPow2 7 Rp_16 0 (fun c => if hc : c < 126 then rayOf R_pk_16 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_17 : checkPackPow2 7 Rp_17 0 (fun c => if hc : c < 126 then rayOf R_pk_17 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_18 : checkPackPow2 7 Rp_18 0 (fun c => if hc : c < 126 then rayOf R_pk_18 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_19 : checkPackPow2 7 Rp_19 0 (fun c => if hc : c < 126 then rayOf R_pk_19 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_20 : checkPackPow2 7 Rp_20 0 (fun c => if hc : c < 126 then rayOf R_pk_20 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_21 : checkPackPow2 7 Rp_21 0 (fun c => if hc : c < 126 then rayOf R_pk_21 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_22 : checkPackPow2 7 Rp_22 0 (fun c => if hc : c < 126 then rayOf R_pk_22 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_23 : checkPackPow2 7 Rp_23 0 (fun c => if hc : c < 126 then rayOf R_pk_23 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_24 : checkPackPow2 7 Rp_24 0 (fun c => if hc : c < 126 then rayOf R_pk_24 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_25 : checkPackPow2 7 Rp_25 0 (fun c => if hc : c < 126 then rayOf R_pk_25 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_26 : checkPackPow2 7 Rp_26 0 (fun c => if hc : c < 126 then rayOf R_pk_26 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_27 : checkPackPow2 7 Rp_27 0 (fun c => if hc : c < 126 then rayOf R_pk_27 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_28 : checkPackPow2 7 Rp_28 0 (fun c => if hc : c < 126 then rayOf R_pk_28 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_29 : checkPackPow2 7 Rp_29 0 (fun c => if hc : c < 126 then rayOf R_pk_29 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_30 : checkPackPow2 7 Rp_30 0 (fun c => if hc : c < 126 then rayOf R_pk_30 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_31 : checkPackPow2 7 Rp_31 0 (fun c => if hc : c < 126 then rayOf R_pk_31 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_32 : checkPackPow2 7 Rp_32 0 (fun c => if hc : c < 126 then rayOf R_pk_32 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_33 : checkPackPow2 7 Rp_33 0 (fun c => if hc : c < 126 then rayOf R_pk_33 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_34 : checkPackPow2 7 Rp_34 0 (fun c => if hc : c < 126 then rayOf R_pk_34 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_35 : checkPackPow2 7 Rp_35 0 (fun c => if hc : c < 126 then rayOf R_pk_35 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_36 : checkPackPow2 7 Rp_36 0 (fun c => if hc : c < 126 then rayOf R_pk_36 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_37 : checkPackPow2 7 Rp_37 0 (fun c => if hc : c < 126 then rayOf R_pk_37 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_38 : checkPackPow2 7 Rp_38 0 (fun c => if hc : c < 126 then rayOf R_pk_38 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_39 : checkPackPow2 7 Rp_39 0 (fun c => if hc : c < 126 then rayOf R_pk_39 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_40 : checkPackPow2 7 Rp_40 0 (fun c => if hc : c < 126 then rayOf R_pk_40 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_41 : checkPackPow2 7 Rp_41 0 (fun c => if hc : c < 126 then rayOf R_pk_41 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_42 : checkPackPow2 7 Rp_42 0 (fun c => if hc : c < 126 then rayOf R_pk_42 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_43 : checkPackPow2 7 Rp_43 0 (fun c => if hc : c < 126 then rayOf R_pk_43 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_44 : checkPackPow2 7 Rp_44 0 (fun c => if hc : c < 126 then rayOf R_pk_44 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_45 : checkPackPow2 7 Rp_45 0 (fun c => if hc : c < 126 then rayOf R_pk_45 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_46 : checkPackPow2 7 Rp_46 0 (fun c => if hc : c < 126 then rayOf R_pk_46 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_47 : checkPackPow2 7 Rp_47 0 (fun c => if hc : c < 126 then rayOf R_pk_47 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_48 : checkPackPow2 7 Rp_48 0 (fun c => if hc : c < 126 then rayOf R_pk_48 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_49 : checkPackPow2 7 Rp_49 0 (fun c => if hc : c < 126 then rayOf R_pk_49 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_50 : checkPackPow2 7 Rp_50 0 (fun c => if hc : c < 126 then rayOf R_pk_50 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_51 : checkPackPow2 7 Rp_51 0 (fun c => if hc : c < 126 then rayOf R_pk_51 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_52 : checkPackPow2 7 Rp_52 0 (fun c => if hc : c < 126 then rayOf R_pk_52 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_53 : checkPackPow2 7 Rp_53 0 (fun c => if hc : c < 126 then rayOf R_pk_53 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_54 : checkPackPow2 7 Rp_54 0 (fun c => if hc : c < 126 then rayOf R_pk_54 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_55 : checkPackPow2 7 Rp_55 0 (fun c => if hc : c < 126 then rayOf R_pk_55 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_56 : checkPackPow2 7 Rp_56 0 (fun c => if hc : c < 126 then rayOf R_pk_56 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_57 : checkPackPow2 7 Rp_57 0 (fun c => if hc : c < 126 then rayOf R_pk_57 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_58 : checkPackPow2 7 Rp_58 0 (fun c => if hc : c < 126 then rayOf R_pk_58 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_59 : checkPackPow2 7 Rp_59 0 (fun c => if hc : c < 126 then rayOf R_pk_59 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_60 : checkPackPow2 7 Rp_60 0 (fun c => if hc : c < 126 then rayOf R_pk_60 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_61 : checkPackPow2 7 Rp_61 0 (fun c => if hc : c < 126 then rayOf R_pk_61 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_62 : checkPackPow2 7 Rp_62 0 (fun c => if hc : c < 126 then rayOf R_pk_62 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_63 : checkPackPow2 7 Rp_63 0 (fun c => if hc : c < 126 then rayOf R_pk_63 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_64 : checkPackPow2 7 Rp_64 0 (fun c => if hc : c < 126 then rayOf R_pk_64 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_65 : checkPackPow2 7 Rp_65 0 (fun c => if hc : c < 126 then rayOf R_pk_65 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_66 : checkPackPow2 7 Rp_66 0 (fun c => if hc : c < 126 then rayOf R_pk_66 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_67 : checkPackPow2 7 Rp_67 0 (fun c => if hc : c < 126 then rayOf R_pk_67 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_68 : checkPackPow2 7 Rp_68 0 (fun c => if hc : c < 126 then rayOf R_pk_68 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_69 : checkPackPow2 7 Rp_69 0 (fun c => if hc : c < 126 then rayOf R_pk_69 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_70 : checkPackPow2 7 Rp_70 0 (fun c => if hc : c < 126 then rayOf R_pk_70 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_71 : checkPackPow2 7 Rp_71 0 (fun c => if hc : c < 126 then rayOf R_pk_71 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_72 : checkPackPow2 7 Rp_72 0 (fun c => if hc : c < 126 then rayOf R_pk_72 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_73 : checkPackPow2 7 Rp_73 0 (fun c => if hc : c < 126 then rayOf R_pk_73 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_74 : checkPackPow2 7 Rp_74 0 (fun c => if hc : c < 126 then rayOf R_pk_74 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_75 : checkPackPow2 7 Rp_75 0 (fun c => if hc : c < 126 then rayOf R_pk_75 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_76 : checkPackPow2 7 Rp_76 0 (fun c => if hc : c < 126 then rayOf R_pk_76 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_77 : checkPackPow2 7 Rp_77 0 (fun c => if hc : c < 126 then rayOf R_pk_77 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_78 : checkPackPow2 7 Rp_78 0 (fun c => if hc : c < 126 then rayOf R_pk_78 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_79 : checkPackPow2 7 Rp_79 0 (fun c => if hc : c < 126 then rayOf R_pk_79 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_80 : checkPackPow2 7 Rp_80 0 (fun c => if hc : c < 126 then rayOf R_pk_80 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_81 : checkPackPow2 7 Rp_81 0 (fun c => if hc : c < 126 then rayOf R_pk_81 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_82 : checkPackPow2 7 Rp_82 0 (fun c => if hc : c < 126 then rayOf R_pk_82 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_83 : checkPackPow2 7 Rp_83 0 (fun c => if hc : c < 126 then rayOf R_pk_83 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_84 : checkPackPow2 7 Rp_84 0 (fun c => if hc : c < 126 then rayOf R_pk_84 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_85 : checkPackPow2 7 Rp_85 0 (fun c => if hc : c < 126 then rayOf R_pk_85 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_86 : checkPackPow2 7 Rp_86 0 (fun c => if hc : c < 126 then rayOf R_pk_86 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_87 : checkPackPow2 7 Rp_87 0 (fun c => if hc : c < 126 then rayOf R_pk_87 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_88 : checkPackPow2 7 Rp_88 0 (fun c => if hc : c < 126 then rayOf R_pk_88 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_89 : checkPackPow2 7 Rp_89 0 (fun c => if hc : c < 126 then rayOf R_pk_89 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_90 : checkPackPow2 7 Rp_90 0 (fun c => if hc : c < 126 then rayOf R_pk_90 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_91 : checkPackPow2 7 Rp_91 0 (fun c => if hc : c < 126 then rayOf R_pk_91 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_92 : checkPackPow2 7 Rp_92 0 (fun c => if hc : c < 126 then rayOf R_pk_92 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_93 : checkPackPow2 7 Rp_93 0 (fun c => if hc : c < 126 then rayOf R_pk_93 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_94 : checkPackPow2 7 Rp_94 0 (fun c => if hc : c < 126 then rayOf R_pk_94 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_95 : checkPackPow2 7 Rp_95 0 (fun c => if hc : c < 126 then rayOf R_pk_95 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_96 : checkPackPow2 7 Rp_96 0 (fun c => if hc : c < 126 then rayOf R_pk_96 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_97 : checkPackPow2 7 Rp_97 0 (fun c => if hc : c < 126 then rayOf R_pk_97 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_98 : checkPackPow2 7 Rp_98 0 (fun c => if hc : c < 126 then rayOf R_pk_98 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_99 : checkPackPow2 7 Rp_99 0 (fun c => if hc : c < 126 then rayOf R_pk_99 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_100 : checkPackPow2 7 Rp_100 0 (fun c => if hc : c < 126 then rayOf R_pk_100 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_101 : checkPackPow2 7 Rp_101 0 (fun c => if hc : c < 126 then rayOf R_pk_101 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_102 : checkPackPow2 7 Rp_102 0 (fun c => if hc : c < 126 then rayOf R_pk_102 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_103 : checkPackPow2 7 Rp_103 0 (fun c => if hc : c < 126 then rayOf R_pk_103 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_104 : checkPackPow2 7 Rp_104 0 (fun c => if hc : c < 126 then rayOf R_pk_104 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_105 : checkPackPow2 7 Rp_105 0 (fun c => if hc : c < 126 then rayOf R_pk_105 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_106 : checkPackPow2 7 Rp_106 0 (fun c => if hc : c < 126 then rayOf R_pk_106 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_107 : checkPackPow2 7 Rp_107 0 (fun c => if hc : c < 126 then rayOf R_pk_107 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_108 : checkPackPow2 7 Rp_108 0 (fun c => if hc : c < 126 then rayOf R_pk_108 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_109 : checkPackPow2 7 Rp_109 0 (fun c => if hc : c < 126 then rayOf R_pk_109 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_110 : checkPackPow2 7 Rp_110 0 (fun c => if hc : c < 126 then rayOf R_pk_110 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_111 : checkPackPow2 7 Rp_111 0 (fun c => if hc : c < 126 then rayOf R_pk_111 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_112 : checkPackPow2 7 Rp_112 0 (fun c => if hc : c < 126 then rayOf R_pk_112 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_113 : checkPackPow2 7 Rp_113 0 (fun c => if hc : c < 126 then rayOf R_pk_113 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_114 : checkPackPow2 7 Rp_114 0 (fun c => if hc : c < 126 then rayOf R_pk_114 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_115 : checkPackPow2 7 Rp_115 0 (fun c => if hc : c < 126 then rayOf R_pk_115 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_116 : checkPackPow2 7 Rp_116 0 (fun c => if hc : c < 126 then rayOf R_pk_116 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_117 : checkPackPow2 7 Rp_117 0 (fun c => if hc : c < 126 then rayOf R_pk_117 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_118 : checkPackPow2 7 Rp_118 0 (fun c => if hc : c < 126 then rayOf R_pk_118 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_119 : checkPackPow2 7 Rp_119 0 (fun c => if hc : c < 126 then rayOf R_pk_119 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_120 : checkPackPow2 7 Rp_120 0 (fun c => if hc : c < 126 then rayOf R_pk_120 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_121 : checkPackPow2 7 Rp_121 0 (fun c => if hc : c < 126 then rayOf R_pk_121 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_122 : checkPackPow2 7 Rp_122 0 (fun c => if hc : c < 126 then rayOf R_pk_122 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_123 : checkPackPow2 7 Rp_123 0 (fun c => if hc : c < 126 then rayOf R_pk_123 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_124 : checkPackPow2 7 Rp_124 0 (fun c => if hc : c < 126 then rayOf R_pk_124 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem match_r_125 : checkPackPow2 7 Rp_125 0 (fun c => if hc : c < 126 then rayOf R_pk_125 (pivCols ⟨c, hc⟩) % 3 else 0) = true := rfl
theorem inv_r_0 : checkKronWTree Rp_0 0 7 WTree 0 = true := rfl
theorem inv_r_1 : checkKronWTree Rp_1 1 7 WTree 0 = true := rfl
theorem inv_r_2 : checkKronWTree Rp_2 2 7 WTree 0 = true := rfl
theorem inv_r_3 : checkKronWTree Rp_3 3 7 WTree 0 = true := rfl
theorem inv_r_4 : checkKronWTree Rp_4 4 7 WTree 0 = true := rfl
theorem inv_r_5 : checkKronWTree Rp_5 5 7 WTree 0 = true := rfl
theorem inv_r_6 : checkKronWTree Rp_6 6 7 WTree 0 = true := rfl
theorem inv_r_7 : checkKronWTree Rp_7 7 7 WTree 0 = true := rfl
theorem inv_r_8 : checkKronWTree Rp_8 8 7 WTree 0 = true := rfl
theorem inv_r_9 : checkKronWTree Rp_9 9 7 WTree 0 = true := rfl
theorem inv_r_10 : checkKronWTree Rp_10 10 7 WTree 0 = true := rfl
theorem inv_r_11 : checkKronWTree Rp_11 11 7 WTree 0 = true := rfl
theorem inv_r_12 : checkKronWTree Rp_12 12 7 WTree 0 = true := rfl
theorem inv_r_13 : checkKronWTree Rp_13 13 7 WTree 0 = true := rfl
theorem inv_r_14 : checkKronWTree Rp_14 14 7 WTree 0 = true := rfl
theorem inv_r_15 : checkKronWTree Rp_15 15 7 WTree 0 = true := rfl
theorem inv_r_16 : checkKronWTree Rp_16 16 7 WTree 0 = true := rfl
theorem inv_r_17 : checkKronWTree Rp_17 17 7 WTree 0 = true := rfl
theorem inv_r_18 : checkKronWTree Rp_18 18 7 WTree 0 = true := rfl
theorem inv_r_19 : checkKronWTree Rp_19 19 7 WTree 0 = true := rfl
theorem inv_r_20 : checkKronWTree Rp_20 20 7 WTree 0 = true := rfl
theorem inv_r_21 : checkKronWTree Rp_21 21 7 WTree 0 = true := rfl
theorem inv_r_22 : checkKronWTree Rp_22 22 7 WTree 0 = true := rfl
theorem inv_r_23 : checkKronWTree Rp_23 23 7 WTree 0 = true := rfl
theorem inv_r_24 : checkKronWTree Rp_24 24 7 WTree 0 = true := rfl
theorem inv_r_25 : checkKronWTree Rp_25 25 7 WTree 0 = true := rfl
theorem inv_r_26 : checkKronWTree Rp_26 26 7 WTree 0 = true := rfl
theorem inv_r_27 : checkKronWTree Rp_27 27 7 WTree 0 = true := rfl
theorem inv_r_28 : checkKronWTree Rp_28 28 7 WTree 0 = true := rfl
theorem inv_r_29 : checkKronWTree Rp_29 29 7 WTree 0 = true := rfl
theorem inv_r_30 : checkKronWTree Rp_30 30 7 WTree 0 = true := rfl
theorem inv_r_31 : checkKronWTree Rp_31 31 7 WTree 0 = true := rfl
theorem inv_r_32 : checkKronWTree Rp_32 32 7 WTree 0 = true := rfl
theorem inv_r_33 : checkKronWTree Rp_33 33 7 WTree 0 = true := rfl
theorem inv_r_34 : checkKronWTree Rp_34 34 7 WTree 0 = true := rfl
theorem inv_r_35 : checkKronWTree Rp_35 35 7 WTree 0 = true := rfl
theorem inv_r_36 : checkKronWTree Rp_36 36 7 WTree 0 = true := rfl
theorem inv_r_37 : checkKronWTree Rp_37 37 7 WTree 0 = true := rfl
theorem inv_r_38 : checkKronWTree Rp_38 38 7 WTree 0 = true := rfl
theorem inv_r_39 : checkKronWTree Rp_39 39 7 WTree 0 = true := rfl
theorem inv_r_40 : checkKronWTree Rp_40 40 7 WTree 0 = true := rfl
theorem inv_r_41 : checkKronWTree Rp_41 41 7 WTree 0 = true := rfl
theorem inv_r_42 : checkKronWTree Rp_42 42 7 WTree 0 = true := rfl
theorem inv_r_43 : checkKronWTree Rp_43 43 7 WTree 0 = true := rfl
theorem inv_r_44 : checkKronWTree Rp_44 44 7 WTree 0 = true := rfl
theorem inv_r_45 : checkKronWTree Rp_45 45 7 WTree 0 = true := rfl
theorem inv_r_46 : checkKronWTree Rp_46 46 7 WTree 0 = true := rfl
theorem inv_r_47 : checkKronWTree Rp_47 47 7 WTree 0 = true := rfl
theorem inv_r_48 : checkKronWTree Rp_48 48 7 WTree 0 = true := rfl
theorem inv_r_49 : checkKronWTree Rp_49 49 7 WTree 0 = true := rfl
theorem inv_r_50 : checkKronWTree Rp_50 50 7 WTree 0 = true := rfl
theorem inv_r_51 : checkKronWTree Rp_51 51 7 WTree 0 = true := rfl
theorem inv_r_52 : checkKronWTree Rp_52 52 7 WTree 0 = true := rfl
theorem inv_r_53 : checkKronWTree Rp_53 53 7 WTree 0 = true := rfl
theorem inv_r_54 : checkKronWTree Rp_54 54 7 WTree 0 = true := rfl
theorem inv_r_55 : checkKronWTree Rp_55 55 7 WTree 0 = true := rfl
theorem inv_r_56 : checkKronWTree Rp_56 56 7 WTree 0 = true := rfl
theorem inv_r_57 : checkKronWTree Rp_57 57 7 WTree 0 = true := rfl
theorem inv_r_58 : checkKronWTree Rp_58 58 7 WTree 0 = true := rfl
theorem inv_r_59 : checkKronWTree Rp_59 59 7 WTree 0 = true := rfl
theorem inv_r_60 : checkKronWTree Rp_60 60 7 WTree 0 = true := rfl
theorem inv_r_61 : checkKronWTree Rp_61 61 7 WTree 0 = true := rfl
theorem inv_r_62 : checkKronWTree Rp_62 62 7 WTree 0 = true := rfl
theorem inv_r_63 : checkKronWTree Rp_63 63 7 WTree 0 = true := rfl
theorem inv_r_64 : checkKronWTree Rp_64 64 7 WTree 0 = true := rfl
theorem inv_r_65 : checkKronWTree Rp_65 65 7 WTree 0 = true := rfl
theorem inv_r_66 : checkKronWTree Rp_66 66 7 WTree 0 = true := rfl
theorem inv_r_67 : checkKronWTree Rp_67 67 7 WTree 0 = true := rfl
theorem inv_r_68 : checkKronWTree Rp_68 68 7 WTree 0 = true := rfl
theorem inv_r_69 : checkKronWTree Rp_69 69 7 WTree 0 = true := rfl
theorem inv_r_70 : checkKronWTree Rp_70 70 7 WTree 0 = true := rfl
theorem inv_r_71 : checkKronWTree Rp_71 71 7 WTree 0 = true := rfl
theorem inv_r_72 : checkKronWTree Rp_72 72 7 WTree 0 = true := rfl
theorem inv_r_73 : checkKronWTree Rp_73 73 7 WTree 0 = true := rfl
theorem inv_r_74 : checkKronWTree Rp_74 74 7 WTree 0 = true := rfl
theorem inv_r_75 : checkKronWTree Rp_75 75 7 WTree 0 = true := rfl
theorem inv_r_76 : checkKronWTree Rp_76 76 7 WTree 0 = true := rfl
theorem inv_r_77 : checkKronWTree Rp_77 77 7 WTree 0 = true := rfl
theorem inv_r_78 : checkKronWTree Rp_78 78 7 WTree 0 = true := rfl
theorem inv_r_79 : checkKronWTree Rp_79 79 7 WTree 0 = true := rfl
theorem inv_r_80 : checkKronWTree Rp_80 80 7 WTree 0 = true := rfl
theorem inv_r_81 : checkKronWTree Rp_81 81 7 WTree 0 = true := rfl
theorem inv_r_82 : checkKronWTree Rp_82 82 7 WTree 0 = true := rfl
theorem inv_r_83 : checkKronWTree Rp_83 83 7 WTree 0 = true := rfl
theorem inv_r_84 : checkKronWTree Rp_84 84 7 WTree 0 = true := rfl
theorem inv_r_85 : checkKronWTree Rp_85 85 7 WTree 0 = true := rfl
theorem inv_r_86 : checkKronWTree Rp_86 86 7 WTree 0 = true := rfl
theorem inv_r_87 : checkKronWTree Rp_87 87 7 WTree 0 = true := rfl
theorem inv_r_88 : checkKronWTree Rp_88 88 7 WTree 0 = true := rfl
theorem inv_r_89 : checkKronWTree Rp_89 89 7 WTree 0 = true := rfl
theorem inv_r_90 : checkKronWTree Rp_90 90 7 WTree 0 = true := rfl
theorem inv_r_91 : checkKronWTree Rp_91 91 7 WTree 0 = true := rfl
theorem inv_r_92 : checkKronWTree Rp_92 92 7 WTree 0 = true := rfl
theorem inv_r_93 : checkKronWTree Rp_93 93 7 WTree 0 = true := rfl
theorem inv_r_94 : checkKronWTree Rp_94 94 7 WTree 0 = true := rfl
theorem inv_r_95 : checkKronWTree Rp_95 95 7 WTree 0 = true := rfl
theorem inv_r_96 : checkKronWTree Rp_96 96 7 WTree 0 = true := rfl
theorem inv_r_97 : checkKronWTree Rp_97 97 7 WTree 0 = true := rfl
theorem inv_r_98 : checkKronWTree Rp_98 98 7 WTree 0 = true := rfl
theorem inv_r_99 : checkKronWTree Rp_99 99 7 WTree 0 = true := rfl
theorem inv_r_100 : checkKronWTree Rp_100 100 7 WTree 0 = true := rfl
theorem inv_r_101 : checkKronWTree Rp_101 101 7 WTree 0 = true := rfl
theorem inv_r_102 : checkKronWTree Rp_102 102 7 WTree 0 = true := rfl
theorem inv_r_103 : checkKronWTree Rp_103 103 7 WTree 0 = true := rfl
theorem inv_r_104 : checkKronWTree Rp_104 104 7 WTree 0 = true := rfl
theorem inv_r_105 : checkKronWTree Rp_105 105 7 WTree 0 = true := rfl
theorem inv_r_106 : checkKronWTree Rp_106 106 7 WTree 0 = true := rfl
theorem inv_r_107 : checkKronWTree Rp_107 107 7 WTree 0 = true := rfl
theorem inv_r_108 : checkKronWTree Rp_108 108 7 WTree 0 = true := rfl
theorem inv_r_109 : checkKronWTree Rp_109 109 7 WTree 0 = true := rfl
theorem inv_r_110 : checkKronWTree Rp_110 110 7 WTree 0 = true := rfl
theorem inv_r_111 : checkKronWTree Rp_111 111 7 WTree 0 = true := rfl
theorem inv_r_112 : checkKronWTree Rp_112 112 7 WTree 0 = true := rfl
theorem inv_r_113 : checkKronWTree Rp_113 113 7 WTree 0 = true := rfl
theorem inv_r_114 : checkKronWTree Rp_114 114 7 WTree 0 = true := rfl
theorem inv_r_115 : checkKronWTree Rp_115 115 7 WTree 0 = true := rfl
theorem inv_r_116 : checkKronWTree Rp_116 116 7 WTree 0 = true := rfl
theorem inv_r_117 : checkKronWTree Rp_117 117 7 WTree 0 = true := rfl
theorem inv_r_118 : checkKronWTree Rp_118 118 7 WTree 0 = true := rfl
theorem inv_r_119 : checkKronWTree Rp_119 119 7 WTree 0 = true := rfl
theorem inv_r_120 : checkKronWTree Rp_120 120 7 WTree 0 = true := rfl
theorem inv_r_121 : checkKronWTree Rp_121 121 7 WTree 0 = true := rfl
theorem inv_r_122 : checkKronWTree Rp_122 122 7 WTree 0 = true := rfl
theorem inv_r_123 : checkKronWTree Rp_123 123 7 WTree 0 = true := rfl
theorem inv_r_124 : checkKronWTree Rp_124 124 7 WTree 0 = true := rfl
theorem inv_r_125 : checkKronWTree Rp_125 125 7 WTree 0 = true := rfl

/-- **EXACT LINEAR INDEPENDENCE OVER ℤ (HENCE ℚ AND ℝ) OF ALL 126 TIGHT REALIZED GRAPHS.** -/
theorem all_126_rows_linearly_independent :
    ∀ c : Fin 126 → Int,
      (∀ s : Fin 127, intListSum (fun r : Fin 126 => c r * (R_mat r s : Int)) (List.finRange 126) = 0) →
      ∀ r : Fin 126, c r = 0 := by
  apply mod3_kron126_implies_linear_indep R_mat pivCols Rp WTree hW_valid
  · intro ⟨iv, hlt⟩
    match iv with
    | 0 => exact match_r_0
    | 1 => exact match_r_1
    | 2 => exact match_r_2
    | 3 => exact match_r_3
    | 4 => exact match_r_4
    | 5 => exact match_r_5
    | 6 => exact match_r_6
    | 7 => exact match_r_7
    | 8 => exact match_r_8
    | 9 => exact match_r_9
    | 10 => exact match_r_10
    | 11 => exact match_r_11
    | 12 => exact match_r_12
    | 13 => exact match_r_13
    | 14 => exact match_r_14
    | 15 => exact match_r_15
    | 16 => exact match_r_16
    | 17 => exact match_r_17
    | 18 => exact match_r_18
    | 19 => exact match_r_19
    | 20 => exact match_r_20
    | 21 => exact match_r_21
    | 22 => exact match_r_22
    | 23 => exact match_r_23
    | 24 => exact match_r_24
    | 25 => exact match_r_25
    | 26 => exact match_r_26
    | 27 => exact match_r_27
    | 28 => exact match_r_28
    | 29 => exact match_r_29
    | 30 => exact match_r_30
    | 31 => exact match_r_31
    | 32 => exact match_r_32
    | 33 => exact match_r_33
    | 34 => exact match_r_34
    | 35 => exact match_r_35
    | 36 => exact match_r_36
    | 37 => exact match_r_37
    | 38 => exact match_r_38
    | 39 => exact match_r_39
    | 40 => exact match_r_40
    | 41 => exact match_r_41
    | 42 => exact match_r_42
    | 43 => exact match_r_43
    | 44 => exact match_r_44
    | 45 => exact match_r_45
    | 46 => exact match_r_46
    | 47 => exact match_r_47
    | 48 => exact match_r_48
    | 49 => exact match_r_49
    | 50 => exact match_r_50
    | 51 => exact match_r_51
    | 52 => exact match_r_52
    | 53 => exact match_r_53
    | 54 => exact match_r_54
    | 55 => exact match_r_55
    | 56 => exact match_r_56
    | 57 => exact match_r_57
    | 58 => exact match_r_58
    | 59 => exact match_r_59
    | 60 => exact match_r_60
    | 61 => exact match_r_61
    | 62 => exact match_r_62
    | 63 => exact match_r_63
    | 64 => exact match_r_64
    | 65 => exact match_r_65
    | 66 => exact match_r_66
    | 67 => exact match_r_67
    | 68 => exact match_r_68
    | 69 => exact match_r_69
    | 70 => exact match_r_70
    | 71 => exact match_r_71
    | 72 => exact match_r_72
    | 73 => exact match_r_73
    | 74 => exact match_r_74
    | 75 => exact match_r_75
    | 76 => exact match_r_76
    | 77 => exact match_r_77
    | 78 => exact match_r_78
    | 79 => exact match_r_79
    | 80 => exact match_r_80
    | 81 => exact match_r_81
    | 82 => exact match_r_82
    | 83 => exact match_r_83
    | 84 => exact match_r_84
    | 85 => exact match_r_85
    | 86 => exact match_r_86
    | 87 => exact match_r_87
    | 88 => exact match_r_88
    | 89 => exact match_r_89
    | 90 => exact match_r_90
    | 91 => exact match_r_91
    | 92 => exact match_r_92
    | 93 => exact match_r_93
    | 94 => exact match_r_94
    | 95 => exact match_r_95
    | 96 => exact match_r_96
    | 97 => exact match_r_97
    | 98 => exact match_r_98
    | 99 => exact match_r_99
    | 100 => exact match_r_100
    | 101 => exact match_r_101
    | 102 => exact match_r_102
    | 103 => exact match_r_103
    | 104 => exact match_r_104
    | 105 => exact match_r_105
    | 106 => exact match_r_106
    | 107 => exact match_r_107
    | 108 => exact match_r_108
    | 109 => exact match_r_109
    | 110 => exact match_r_110
    | 111 => exact match_r_111
    | 112 => exact match_r_112
    | 113 => exact match_r_113
    | 114 => exact match_r_114
    | 115 => exact match_r_115
    | 116 => exact match_r_116
    | 117 => exact match_r_117
    | 118 => exact match_r_118
    | 119 => exact match_r_119
    | 120 => exact match_r_120
    | 121 => exact match_r_121
    | 122 => exact match_r_122
    | 123 => exact match_r_123
    | 124 => exact match_r_124
    | 125 => exact match_r_125
    | _ + 126 => omega
  · intro ⟨iv, hlt⟩
    match iv with
    | 0 => exact inv_r_0
    | 1 => exact inv_r_1
    | 2 => exact inv_r_2
    | 3 => exact inv_r_3
    | 4 => exact inv_r_4
    | 5 => exact inv_r_5
    | 6 => exact inv_r_6
    | 7 => exact inv_r_7
    | 8 => exact inv_r_8
    | 9 => exact inv_r_9
    | 10 => exact inv_r_10
    | 11 => exact inv_r_11
    | 12 => exact inv_r_12
    | 13 => exact inv_r_13
    | 14 => exact inv_r_14
    | 15 => exact inv_r_15
    | 16 => exact inv_r_16
    | 17 => exact inv_r_17
    | 18 => exact inv_r_18
    | 19 => exact inv_r_19
    | 20 => exact inv_r_20
    | 21 => exact inv_r_21
    | 22 => exact inv_r_22
    | 23 => exact inv_r_23
    | 24 => exact inv_r_24
    | 25 => exact inv_r_25
    | 26 => exact inv_r_26
    | 27 => exact inv_r_27
    | 28 => exact inv_r_28
    | 29 => exact inv_r_29
    | 30 => exact inv_r_30
    | 31 => exact inv_r_31
    | 32 => exact inv_r_32
    | 33 => exact inv_r_33
    | 34 => exact inv_r_34
    | 35 => exact inv_r_35
    | 36 => exact inv_r_36
    | 37 => exact inv_r_37
    | 38 => exact inv_r_38
    | 39 => exact inv_r_39
    | 40 => exact inv_r_40
    | 41 => exact inv_r_41
    | 42 => exact inv_r_42
    | 43 => exact inv_r_43
    | 44 => exact inv_r_44
    | 45 => exact inv_r_45
    | 46 => exact inv_r_46
    | 47 => exact inv_r_47
    | 48 => exact inv_r_48
    | 49 => exact inv_r_49
    | 50 => exact inv_r_50
    | 51 => exact inv_r_51
    | 52 => exact inv_r_52
    | 53 => exact inv_r_53
    | 54 => exact inv_r_54
    | 55 => exact inv_r_55
    | 56 => exact inv_r_56
    | 57 => exact inv_r_57
    | 58 => exact inv_r_58
    | 59 => exact inv_r_59
    | 60 => exact inv_r_60
    | 61 => exact inv_r_61
    | 62 => exact inv_r_62
    | 63 => exact inv_r_63
    | 64 => exact inv_r_64
    | 65 => exact inv_r_65
    | 66 => exact inv_r_66
    | 67 => exact inv_r_67
    | 68 => exact inv_r_68
    | 69 => exact inv_r_69
    | 70 => exact inv_r_70
    | 71 => exact inv_r_71
    | 72 => exact inv_r_72
    | 73 => exact inv_r_73
    | 74 => exact inv_r_74
    | 75 => exact inv_r_75
    | 76 => exact inv_r_76
    | 77 => exact inv_r_77
    | 78 => exact inv_r_78
    | 79 => exact inv_r_79
    | 80 => exact inv_r_80
    | 81 => exact inv_r_81
    | 82 => exact inv_r_82
    | 83 => exact inv_r_83
    | 84 => exact inv_r_84
    | 85 => exact inv_r_85
    | 86 => exact inv_r_86
    | 87 => exact inv_r_87
    | 88 => exact inv_r_88
    | 89 => exact inv_r_89
    | 90 => exact inv_r_90
    | 91 => exact inv_r_91
    | 92 => exact inv_r_92
    | 93 => exact inv_r_93
    | 94 => exact inv_r_94
    | 95 => exact inv_r_95
    | 96 => exact inv_r_96
    | 97 => exact inv_r_97
    | 98 => exact inv_r_98
    | 99 => exact inv_r_99
    | 100 => exact inv_r_100
    | 101 => exact inv_r_101
    | 102 => exact inv_r_102
    | 103 => exact inv_r_103
    | 104 => exact inv_r_104
    | 105 => exact inv_r_105
    | 106 => exact inv_r_106
    | 107 => exact inv_r_107
    | 108 => exact inv_r_108
    | 109 => exact inv_r_109
    | 110 => exact inv_r_110
    | 111 => exact inv_r_111
    | 112 => exact inv_r_112
    | 113 => exact inv_r_113
    | 114 => exact inv_r_114
    | 115 => exact inv_r_115
    | 116 => exact inv_r_116
    | 117 => exact inv_r_117
    | 118 => exact inv_r_118
    | 119 => exact inv_r_119
    | 120 => exact inv_r_120
    | 121 => exact inv_r_121
    | 122 => exact inv_r_122
    | 123 => exact inv_r_123
    | 124 => exact inv_r_124
    | 125 => exact inv_r_125
    | _ + 126 => omega

theorem interior_realized_strictly_positive :
    ∃ v : Fin 127 → Nat, RealizedHEC7Vector v ∧
      0 < intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (v s)) (List.finRange 127) := by
  refine ⟨baseRay7 ⟨2, by omega⟩, baseRay7_realized ⟨2, by omega⟩, ?_⟩
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; decide

/-- **MASTER FACET THEOREM (ZERO SEMANTIC GAP — N = 7 / 8-PARTY HEC):**
    1. Valid on EVERY finite nonnegative-weighted graph (arbitrary `V`, `verts`, `w`, `bdry`).
    2. Tight (`dot = 0`) on 126 linearly independent realized 8-party holographic graphs (exact codim-1 face in `ℝ^{127}`).
    3. Strictly positive (`dot > 0`) on an explicit realized interior graph. -/
theorem master_new_hec7_facet :
    (∀ (V : Type) (verts : List V) (w : V → V → Nat) (bdry : Fin 8 → V) (M : Fin 127 → (V → Bool)),
       (∀ s : Fin 127, IsMinCut verts w bdry (subset7 s) (M s)) →
       0 ≤ intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (cutWeight verts w (M s))) (List.finRange 127)) ∧
    (∃ R : Fin 126 → Fin 127 → Nat,
       (∀ r : Fin 126, RealizedHEC7Vector (R r)) ∧
       (∀ r : Fin 126, intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (R r s)) (List.finRange 127) = 0) ∧
       (∀ c : Fin 126 → Int, (∀ s : Fin 127, intListSum (fun r : Fin 126 => c r * (R r s : Int)) (List.finRange 126) = 0) → ∀ r : Fin 126, c r = 0)) ∧
    (∃ v : Fin 127 → Nat, RealizedHEC7Vector v ∧
       0 < intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (v s)) (List.finRange 127)) :=
  ⟨fun _ verts w bdry M hM => valid_all_finite_graphs_127vec verts w bdry M hM,
   ⟨R_mat, all_126_rows_realized, all_126_rows_tight, all_126_rows_linearly_independent⟩,
   interior_realized_strictly_positive⟩

/-! ### Broken-Model Negative Controls (`neg_ctrl_1`, `neg_ctrl_2`, `neg_ctrl_3`) -/

def tampered_blk : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 257)) (.node (.leaf 512) (.leaf 768))) (.node (.node (.leaf 1024) (.leaf 1280)) (.node (.leaf 1536) (.leaf 1792)))) (.node (.node (.node (.leaf 1024) (.leaf 1280)) (.node (.leaf 1536) (.leaf 1792))) (.node (.node (.leaf 1536) (.leaf 1792)) (.node (.leaf 1792) (.leaf 1793))))) (.node (.node (.node (.node (.leaf 1024) (.leaf 1280)) (.node (.leaf 1536) (.leaf 1792))) (.node (.node (.leaf 1536) (.leaf 1792)) (.node (.leaf 1792) (.leaf 1794)))) (.node (.node (.node (.leaf 1026) (.leaf 1282)) (.node (.leaf 1538) (.leaf 1794))) (.node (.node (.leaf 1538) (.leaf 1794)) (.node (.leaf 1794) (.leaf 1795)))))) (.node (.node (.node (.node (.node (.leaf 2304) (.leaf 2308)) (.node (.leaf 2816) (.leaf 2820))) (.node (.node (.leaf 3328) (.leaf 3332)) (.node (.leaf 3840) (.leaf 3844)))) (.node (.node (.node (.leaf 3328) (.leaf 3332)) (.node (.leaf 3840) (.leaf 3844))) (.node (.node (.leaf 3840) (.leaf 3844)) (.node (.leaf 3844) (.leaf 3845))))) (.node (.node (.node (.node (.leaf 3328) (.leaf 2304)) (.node (.leaf 3840) (.leaf 2816))) (.node (.node (.leaf 3840) (.leaf 3328)) (.node (.leaf 7936) (.leaf 3840)))) (.node (.node (.node (.leaf 3072) (.leaf 3328)) (.node (.leaf 3584) (.leaf 3840))) (.node (.node (.leaf 3584) (.leaf 3840)) (.node (.leaf 3840) (.leaf 3841)))))))
def tampered_lvl_7 : BTree 7 := .node tampered_blk blk_1
def tampered_lvl_8 : BTree 8 := .node tampered_lvl_7 lvl_7_1
def tampered_lvl_9 : BTree 9 := .node tampered_lvl_8 lvl_8_1
def tampered_lvl_10 : BTree 10 := .node tampered_lvl_9 lvl_9_1
def tampered_lvl_11 : BTree 11 := .node tampered_lvl_10 lvl_10_1
def tamperedTree : BTree 11 := tampered_lvl_11

/-- Negative Control 1: Flipping 1 bit (`bit 0`) of leaf `1` breaks contraction verification! -/
theorem neg_ctrl_1_tampered_contraction_fails : tamperedTree.checkAllEdges 4 alphaNat = false := rfl

/-- Negative Control 2: Tightening RHS coordinate `9` by `+1` (`facetVec[9] - 1`) is
    strictly violated (`< 0`) by the certified tight realized graph `R_mat 0`! -/
def tightenedFacet (s : Fin 127) : Int := if s.val = 9 then facetVec s - 1 else facetVec s
theorem neg_ctrl_2_tightened_facet_violated_by_realized_graph :
    RealizedHEC7Vector (R_mat ⟨0, by omega⟩) ∧
    intListSum (fun s : Fin 127 => tightenedFacet s * Int.ofNat (R_mat ⟨0, by omega⟩ s)) (List.finRange 127) < 0 := by
  refine ⟨all_126_rows_realized ⟨0, by omega⟩, ?_⟩
  have hdiff : intListSum (fun s : Fin 127 => tightenedFacet s * Int.ofNat (R_mat ⟨0, by omega⟩ s)) (List.finRange 127) =
      intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (R_mat ⟨0, by omega⟩ s)) (List.finRange 127) -
      intListSum (fun s : Fin 127 => if s = ⟨9, by omega⟩ then Int.ofNat (R_mat ⟨0, by omega⟩ ⟨9, by omega⟩) else 0) (List.finRange 127) := by
    rw [← intListSum_sub]
    apply intListSum_congr; intro s _
    simp only [tightenedFacet]
    by_cases hs : s = ⟨9, by omega⟩
    · subst hs; simp only [↓reduceIte, Int.sub_mul, Int.one_mul]
    · have hne : s.val ≠ 9 := fun hv => hs (Fin.ext hv)
      simp only [hs, hne, ↓reduceIte, Int.sub_zero]
  rw [hdiff, all_126_rows_tight ⟨0, by omega⟩, intListSum_single_fin]
  decide

def v_sep_pk : Nat := 759982840293877630484345097486634625486943769769351881719811276473893854641749059003761968182992146823442651156722114873103646975756378119395452670654738355041934953322130742460157868336719084171466149867582655923903754530497803242553961911937525307349277085088169357748071606452419940402703591729961443329971039582217354898239440369978995421165226539633535568856345564933234941010899001841880486652505505508281343274452230565535179494610647309660645111374624977073965890270697907446324209474237051571586873808140696210194408646865911195819942651379201688193383282782337336177783157803313375224468110137622599
def v_sep (s : Fin 127) : Nat := (v_sep_pk >>> (16 * s.val)) % 65536
/-- Check all 28 SA, 105 singleton SSA, 35 singleton MMI, and canonical cyclic `C_7` inequalities. -/
def check_SA_SSA_MMI_C7 (v : Fin 127 → Nat) : Bool :=
  (((((((decide (v (f127 7) ≤ v (f127 0) + v (f127 1)) && decide (v (f127 8) ≤ v (f127 0) + v (f127 2))) && (decide (v (f127 9) ≤ v (f127 0) + v (f127 3)) && (decide (v (f127 10) ≤ v (f127 0) + v (f127 4)) && decide (v (f127 11) ≤ v (f127 0) + v (f127 5))))) && ((decide (v (f127 12) ≤ v (f127 0) + v (f127 6)) && decide (v (f127 13) ≤ v (f127 1) + v (f127 2))) && (decide (v (f127 14) ≤ v (f127 1) + v (f127 3)) && (decide (v (f127 15) ≤ v (f127 1) + v (f127 4)) && decide (v (f127 16) ≤ v (f127 1) + v (f127 5)))))) && (((decide (v (f127 17) ≤ v (f127 1) + v (f127 6)) && decide (v (f127 18) ≤ v (f127 2) + v (f127 3))) && (decide (v (f127 19) ≤ v (f127 2) + v (f127 4)) && (decide (v (f127 20) ≤ v (f127 2) + v (f127 5)) && decide (v (f127 21) ≤ v (f127 2) + v (f127 6))))) && ((decide (v (f127 22) ≤ v (f127 3) + v (f127 4)) && (decide (v (f127 23) ≤ v (f127 3) + v (f127 5)) && decide (v (f127 24) ≤ v (f127 3) + v (f127 6)))) && (decide (v (f127 25) ≤ v (f127 4) + v (f127 5)) && (decide (v (f127 26) ≤ v (f127 4) + v (f127 6)) && decide (v (f127 27) ≤ v (f127 5) + v (f127 6))))))) && ((((decide (v (f127 125) ≤ v (f127 0) + v (f127 126)) && decide (v (f127 124) ≤ v (f127 1) + v (f127 126))) && (decide (v (f127 123) ≤ v (f127 2) + v (f127 126)) && (decide (v (f127 122) ≤ v (f127 3) + v (f127 126)) && decide (v (f127 121) ≤ v (f127 4) + v (f127 126))))) && ((decide (v (f127 120) ≤ v (f127 5) + v (f127 126)) && decide (v (f127 119) ≤ v (f127 6) + v (f127 126))) && (decide (v (f127 0) + v (f127 28) ≤ v (f127 7) + v (f127 8)) && (decide (v (f127 0) + v (f127 29) ≤ v (f127 7) + v (f127 9)) && decide (v (f127 0) + v (f127 30) ≤ v (f127 7) + v (f127 10)))))) && (((decide (v (f127 0) + v (f127 31) ≤ v (f127 7) + v (f127 11)) && decide (v (f127 0) + v (f127 32) ≤ v (f127 7) + v (f127 12))) && (decide (v (f127 0) + v (f127 33) ≤ v (f127 8) + v (f127 9)) && (decide (v (f127 0) + v (f127 34) ≤ v (f127 8) + v (f127 10)) && decide (v (f127 0) + v (f127 35) ≤ v (f127 8) + v (f127 11))))) && ((decide (v (f127 0) + v (f127 36) ≤ v (f127 8) + v (f127 12)) && (decide (v (f127 0) + v (f127 37) ≤ v (f127 9) + v (f127 10)) && decide (v (f127 0) + v (f127 38) ≤ v (f127 9) + v (f127 11)))) && (decide (v (f127 0) + v (f127 39) ≤ v (f127 9) + v (f127 12)) && (decide (v (f127 0) + v (f127 40) ≤ v (f127 10) + v (f127 11)) && decide (v (f127 0) + v (f127 41) ≤ v (f127 10) + v (f127 12)))))))) && (((((decide (v (f127 0) + v (f127 42) ≤ v (f127 11) + v (f127 12)) && decide (v (f127 1) + v (f127 28) ≤ v (f127 7) + v (f127 13))) && (decide (v (f127 1) + v (f127 29) ≤ v (f127 7) + v (f127 14)) && (decide (v (f127 1) + v (f127 30) ≤ v (f127 7) + v (f127 15)) && decide (v (f127 1) + v (f127 31) ≤ v (f127 7) + v (f127 16))))) && ((decide (v (f127 1) + v (f127 32) ≤ v (f127 7) + v (f127 17)) && decide (v (f127 1) + v (f127 43) ≤ v (f127 13) + v (f127 14))) && (decide (v (f127 1) + v (f127 44) ≤ v (f127 13) + v (f127 15)) && (decide (v (f127 1) + v (f127 45) ≤ v (f127 13) + v (f127 16)) && decide (v (f127 1) + v (f127 46) ≤ v (f127 13) + v (f127 17)))))) && (((decide (v (f127 1) + v (f127 47) ≤ v (f127 14) + v (f127 15)) && decide (v (f127 1) + v (f127 48) ≤ v (f127 14) + v (f127 16))) && (decide (v (f127 1) + v (f127 49) ≤ v (f127 14) + v (f127 17)) && (decide (v (f127 1) + v (f127 50) ≤ v (f127 15) + v (f127 16)) && decide (v (f127 1) + v (f127 51) ≤ v (f127 15) + v (f127 17))))) && ((decide (v (f127 1) + v (f127 52) ≤ v (f127 16) + v (f127 17)) && (decide (v (f127 2) + v (f127 28) ≤ v (f127 8) + v (f127 13)) && decide (v (f127 2) + v (f127 33) ≤ v (f127 8) + v (f127 18)))) && (decide (v (f127 2) + v (f127 34) ≤ v (f127 8) + v (f127 19)) && (decide (v (f127 2) + v (f127 35) ≤ v (f127 8) + v (f127 20)) && decide (v (f127 2) + v (f127 36) ≤ v (f127 8) + v (f127 21))))))) && ((((decide (v (f127 2) + v (f127 43) ≤ v (f127 13) + v (f127 18)) && decide (v (f127 2) + v (f127 44) ≤ v (f127 13) + v (f127 19))) && (decide (v (f127 2) + v (f127 45) ≤ v (f127 13) + v (f127 20)) && (decide (v (f127 2) + v (f127 46) ≤ v (f127 13) + v (f127 21)) && decide (v (f127 2) + v (f127 53) ≤ v (f127 18) + v (f127 19))))) && ((decide (v (f127 2) + v (f127 54) ≤ v (f127 18) + v (f127 20)) && decide (v (f127 2) + v (f127 55) ≤ v (f127 18) + v (f127 21))) && (decide (v (f127 2) + v (f127 56) ≤ v (f127 19) + v (f127 20)) && (decide (v (f127 2) + v (f127 57) ≤ v (f127 19) + v (f127 21)) && decide (v (f127 2) + v (f127 58) ≤ v (f127 20) + v (f127 21)))))) && (((decide (v (f127 3) + v (f127 29) ≤ v (f127 9) + v (f127 14)) && decide (v (f127 3) + v (f127 33) ≤ v (f127 9) + v (f127 18))) && (decide (v (f127 3) + v (f127 37) ≤ v (f127 9) + v (f127 22)) && (decide (v (f127 3) + v (f127 38) ≤ v (f127 9) + v (f127 23)) && decide (v (f127 3) + v (f127 39) ≤ v (f127 9) + v (f127 24))))) && ((decide (v (f127 3) + v (f127 43) ≤ v (f127 14) + v (f127 18)) && (decide (v (f127 3) + v (f127 47) ≤ v (f127 14) + v (f127 22)) && decide (v (f127 3) + v (f127 48) ≤ v (f127 14) + v (f127 23)))) && (decide (v (f127 3) + v (f127 49) ≤ v (f127 14) + v (f127 24)) && (decide (v (f127 3) + v (f127 53) ≤ v (f127 18) + v (f127 22)) && decide (v (f127 3) + v (f127 54) ≤ v (f127 18) + v (f127 23))))))))) && ((((((decide (v (f127 3) + v (f127 55) ≤ v (f127 18) + v (f127 24)) && decide (v (f127 3) + v (f127 59) ≤ v (f127 22) + v (f127 23))) && (decide (v (f127 3) + v (f127 60) ≤ v (f127 22) + v (f127 24)) && (decide (v (f127 3) + v (f127 61) ≤ v (f127 23) + v (f127 24)) && decide (v (f127 4) + v (f127 30) ≤ v (f127 10) + v (f127 15))))) && ((decide (v (f127 4) + v (f127 34) ≤ v (f127 10) + v (f127 19)) && decide (v (f127 4) + v (f127 37) ≤ v (f127 10) + v (f127 22))) && (decide (v (f127 4) + v (f127 40) ≤ v (f127 10) + v (f127 25)) && (decide (v (f127 4) + v (f127 41) ≤ v (f127 10) + v (f127 26)) && decide (v (f127 4) + v (f127 44) ≤ v (f127 15) + v (f127 19)))))) && (((decide (v (f127 4) + v (f127 47) ≤ v (f127 15) + v (f127 22)) && decide (v (f127 4) + v (f127 50) ≤ v (f127 15) + v (f127 25))) && (decide (v (f127 4) + v (f127 51) ≤ v (f127 15) + v (f127 26)) && (decide (v (f127 4) + v (f127 53) ≤ v (f127 19) + v (f127 22)) && decide (v (f127 4) + v (f127 56) ≤ v (f127 19) + v (f127 25))))) && ((decide (v (f127 4) + v (f127 57) ≤ v (f127 19) + v (f127 26)) && (decide (v (f127 4) + v (f127 59) ≤ v (f127 22) + v (f127 25)) && decide (v (f127 4) + v (f127 60) ≤ v (f127 22) + v (f127 26)))) && (decide (v (f127 4) + v (f127 62) ≤ v (f127 25) + v (f127 26)) && (decide (v (f127 5) + v (f127 31) ≤ v (f127 11) + v (f127 16)) && decide (v (f127 5) + v (f127 35) ≤ v (f127 11) + v (f127 20))))))) && ((((decide (v (f127 5) + v (f127 38) ≤ v (f127 11) + v (f127 23)) && decide (v (f127 5) + v (f127 40) ≤ v (f127 11) + v (f127 25))) && (decide (v (f127 5) + v (f127 42) ≤ v (f127 11) + v (f127 27)) && (decide (v (f127 5) + v (f127 45) ≤ v (f127 16) + v (f127 20)) && decide (v (f127 5) + v (f127 48) ≤ v (f127 16) + v (f127 23))))) && ((decide (v (f127 5) + v (f127 50) ≤ v (f127 16) + v (f127 25)) && decide (v (f127 5) + v (f127 52) ≤ v (f127 16) + v (f127 27))) && (decide (v (f127 5) + v (f127 54) ≤ v (f127 20) + v (f127 23)) && (decide (v (f127 5) + v (f127 56) ≤ v (f127 20) + v (f127 25)) && decide (v (f127 5) + v (f127 58) ≤ v (f127 20) + v (f127 27)))))) && (((decide (v (f127 5) + v (f127 59) ≤ v (f127 23) + v (f127 25)) && decide (v (f127 5) + v (f127 61) ≤ v (f127 23) + v (f127 27))) && (decide (v (f127 5) + v (f127 62) ≤ v (f127 25) + v (f127 27)) && (decide (v (f127 6) + v (f127 32) ≤ v (f127 12) + v (f127 17)) && decide (v (f127 6) + v (f127 36) ≤ v (f127 12) + v (f127 21))))) && ((decide (v (f127 6) + v (f127 39) ≤ v (f127 12) + v (f127 24)) && (decide (v (f127 6) + v (f127 41) ≤ v (f127 12) + v (f127 26)) && decide (v (f127 6) + v (f127 42) ≤ v (f127 12) + v (f127 27)))) && (decide (v (f127 6) + v (f127 46) ≤ v (f127 17) + v (f127 21)) && (decide (v (f127 6) + v (f127 49) ≤ v (f127 17) + v (f127 24)) && decide (v (f127 6) + v (f127 51) ≤ v (f127 17) + v (f127 26)))))))) && (((((decide (v (f127 6) + v (f127 52) ≤ v (f127 17) + v (f127 27)) && decide (v (f127 6) + v (f127 55) ≤ v (f127 21) + v (f127 24))) && (decide (v (f127 6) + v (f127 57) ≤ v (f127 21) + v (f127 26)) && (decide (v (f127 6) + v (f127 58) ≤ v (f127 21) + v (f127 27)) && decide (v (f127 6) + v (f127 60) ≤ v (f127 24) + v (f127 26))))) && ((decide (v (f127 6) + v (f127 61) ≤ v (f127 24) + v (f127 27)) && decide (v (f127 6) + v (f127 62) ≤ v (f127 26) + v (f127 27))) && (decide (v (f127 0) + v (f127 1) + v (f127 2) + v (f127 28) ≤ v (f127 7) + v (f127 13) + v (f127 8)) && (decide (v (f127 0) + v (f127 1) + v (f127 3) + v (f127 29) ≤ v (f127 7) + v (f127 14) + v (f127 9)) && decide (v (f127 0) + v (f127 1) + v (f127 4) + v (f127 30) ≤ v (f127 7) + v (f127 15) + v (f127 10)))))) && (((decide (v (f127 0) + v (f127 1) + v (f127 5) + v (f127 31) ≤ v (f127 7) + v (f127 16) + v (f127 11)) && decide (v (f127 0) + v (f127 1) + v (f127 6) + v (f127 32) ≤ v (f127 7) + v (f127 17) + v (f127 12))) && (decide (v (f127 0) + v (f127 2) + v (f127 3) + v (f127 33) ≤ v (f127 8) + v (f127 18) + v (f127 9)) && (decide (v (f127 0) + v (f127 2) + v (f127 4) + v (f127 34) ≤ v (f127 8) + v (f127 19) + v (f127 10)) && decide (v (f127 0) + v (f127 2) + v (f127 5) + v (f127 35) ≤ v (f127 8) + v (f127 20) + v (f127 11))))) && ((decide (v (f127 0) + v (f127 2) + v (f127 6) + v (f127 36) ≤ v (f127 8) + v (f127 21) + v (f127 12)) && (decide (v (f127 0) + v (f127 3) + v (f127 4) + v (f127 37) ≤ v (f127 9) + v (f127 22) + v (f127 10)) && decide (v (f127 0) + v (f127 3) + v (f127 5) + v (f127 38) ≤ v (f127 9) + v (f127 23) + v (f127 11)))) && (decide (v (f127 0) + v (f127 3) + v (f127 6) + v (f127 39) ≤ v (f127 9) + v (f127 24) + v (f127 12)) && (decide (v (f127 0) + v (f127 4) + v (f127 5) + v (f127 40) ≤ v (f127 10) + v (f127 25) + v (f127 11)) && decide (v (f127 0) + v (f127 4) + v (f127 6) + v (f127 41) ≤ v (f127 10) + v (f127 26) + v (f127 12))))))) && ((((decide (v (f127 0) + v (f127 5) + v (f127 6) + v (f127 42) ≤ v (f127 11) + v (f127 27) + v (f127 12)) && decide (v (f127 1) + v (f127 2) + v (f127 3) + v (f127 43) ≤ v (f127 13) + v (f127 18) + v (f127 14))) && (decide (v (f127 1) + v (f127 2) + v (f127 4) + v (f127 44) ≤ v (f127 13) + v (f127 19) + v (f127 15)) && (decide (v (f127 1) + v (f127 2) + v (f127 5) + v (f127 45) ≤ v (f127 13) + v (f127 20) + v (f127 16)) && decide (v (f127 1) + v (f127 2) + v (f127 6) + v (f127 46) ≤ v (f127 13) + v (f127 21) + v (f127 17))))) && ((decide (v (f127 1) + v (f127 3) + v (f127 4) + v (f127 47) ≤ v (f127 14) + v (f127 22) + v (f127 15)) && (decide (v (f127 1) + v (f127 3) + v (f127 5) + v (f127 48) ≤ v (f127 14) + v (f127 23) + v (f127 16)) && decide (v (f127 1) + v (f127 3) + v (f127 6) + v (f127 49) ≤ v (f127 14) + v (f127 24) + v (f127 17)))) && (decide (v (f127 1) + v (f127 4) + v (f127 5) + v (f127 50) ≤ v (f127 15) + v (f127 25) + v (f127 16)) && (decide (v (f127 1) + v (f127 4) + v (f127 6) + v (f127 51) ≤ v (f127 15) + v (f127 26) + v (f127 17)) && decide (v (f127 1) + v (f127 5) + v (f127 6) + v (f127 52) ≤ v (f127 16) + v (f127 27) + v (f127 17)))))) && (((decide (v (f127 2) + v (f127 3) + v (f127 4) + v (f127 53) ≤ v (f127 18) + v (f127 22) + v (f127 19)) && decide (v (f127 2) + v (f127 3) + v (f127 5) + v (f127 54) ≤ v (f127 18) + v (f127 23) + v (f127 20))) && (decide (v (f127 2) + v (f127 3) + v (f127 6) + v (f127 55) ≤ v (f127 18) + v (f127 24) + v (f127 21)) && (decide (v (f127 2) + v (f127 4) + v (f127 5) + v (f127 56) ≤ v (f127 19) + v (f127 25) + v (f127 20)) && decide (v (f127 2) + v (f127 4) + v (f127 6) + v (f127 57) ≤ v (f127 19) + v (f127 26) + v (f127 21))))) && ((decide (v (f127 2) + v (f127 5) + v (f127 6) + v (f127 58) ≤ v (f127 20) + v (f127 27) + v (f127 21)) && (decide (v (f127 3) + v (f127 4) + v (f127 5) + v (f127 59) ≤ v (f127 22) + v (f127 25) + v (f127 23)) && decide (v (f127 3) + v (f127 4) + v (f127 6) + v (f127 60) ≤ v (f127 22) + v (f127 26) + v (f127 24)))) && (decide (v (f127 3) + v (f127 5) + v (f127 6) + v (f127 61) ≤ v (f127 23) + v (f127 27) + v (f127 24)) && (decide (v (f127 4) + v (f127 5) + v (f127 6) + v (f127 62) ≤ v (f127 25) + v (f127 27) + v (f127 26)) && decide (v (f127 7) + v (f127 13) + v (f127 18) + v (f127 22) + v (f127 25) + v (f127 27) + v (f127 12) + v (f127 126) ≤ v (f127 28) + v (f127 43) + v (f127 53) + v (f127 59) + v (f127 62) + v (f127 42) + v (f127 32))))))))))

/-- Negative Control 3: Explicit nonnegative entropy vector `v_sep` satisfies ALL 28 SA, 105 SSA, 35 MMI,
    and `C_7` inside the Lean 4 kernel (and independently satisfies strictly `> 0` ALL `26,335` 8-party
    submodularity pairs, ALL `6,804` coarse-grained MMI triples, ALL `2,880` `S_8`-permutations of `C_7`,
    and ALL `28 pair-merges × 88,058 = 2,465,624` canonical lifted `N=6` `S_7`-orbit reps of `SHC@f0a56ab`),
    yet STRICTLY VIOLATES this brand-new `N=7` facet! -/
theorem neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_violates_facet :
    check_SA_SSA_MMI_C7 v_sep = true ∧
    intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (v_sep s)) (List.finRange 127) < 0 := by
  refine ⟨rfl, ?_⟩
  rw [facetVec127_split_eq facetVec I_idx alpha_lhs J_idx h_split_ok]; decide

end NewHEC7Facet_5

#print axioms NewHEC7Facet_5.valid_all_finite_graphs_general
#print axioms NewHEC7Facet_5.valid_all_finite_graphs_QNonneg
#print axioms NewHEC7Facet_5.master_new_hec7_facet
#print axioms NewHEC7Facet_5.neg_ctrl_1_tampered_contraction_fails
#print axioms NewHEC7Facet_5.neg_ctrl_2_tightened_facet_violated_by_realized_graph
#print axioms NewHEC7Facet_5.neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_violates_facet
