import HECArbitraryGraph
import HEC7WitnessGraphs

namespace NewHEC7Facet_7
open HECArbitraryGraph
open HEC7WitnessGraphs

/-! # Brand-New N=7 (8-Party) Holographic Entropy Cone Facet Orbit #7 (`0x5386316545d68a99`)
    - Genuine 8-party non-lift facet (`0` unseparated party pairs / 28, superbalanced `0` / 28).
    - Symmetry orbit size `|S_8 · F| = 20160` (`|Stab| = 2`).
    - Strictly outside ALL `2,880` `C_7` permutations, toric `I_{3,5}`, icosahedral `I_{RP^2}`,
      all 23 `N=7` entries in `ahippelainen/unscaled-contraction-public`, and all `N<=6` lifts.
    - Contraction map dimensions: `m = 11`, `n_split = 14` (`11264` hypercube edges).
    - Certified with ZERO `sorry`, ZERO `native_decide`, standard core axioms only, ZERO semantic gap. -/

def facetVec (s : Fin 127) : Int :=
  match s.val with
  | 0 => -2
  | 18 => -1
  | 19 => -1
  | 22 => -1
  | 33 => 1
  | 34 => 1
  | 37 => 1
  | 43 => -1
  | 45 => -1
  | 50 => -1
  | 53 => 2
  | 55 => -1
  | 63 => 1
  | 65 => 1
  | 70 => 1
  | 73 => -2
  | 75 => 1
  | 84 => 1
  | 85 => 1
  | 86 => 1
  | 99 => -1
  | 100 => -1
  | 101 => -1
  | _ => 0

def I_idx (i : Fin 11) : Fin 127 :=
  match i.val with
  | 0 => f127 33
  | 1 => f127 34
  | 2 => f127 37
  | 3 => f127 53
  | 4 => f127 63
  | 5 => f127 65
  | 6 => f127 70
  | 7 => f127 75
  | 8 => f127 84
  | 9 => f127 85
  | 10 => f127 86
  | _ => f127 0

def alpha_lhs (i : Fin 11) : Nat :=
  match i.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 2
  | 4 => 1
  | 5 => 1
  | 6 => 1
  | 7 => 1
  | 8 => 1
  | 9 => 1
  | 10 => 1
  | _ => 0

def J_idx (j : Fin 14) : Fin 127 :=
  match j.val with
  | 0 => f127 0
  | 1 => f127 0
  | 2 => f127 18
  | 3 => f127 19
  | 4 => f127 22
  | 5 => f127 43
  | 6 => f127 45
  | 7 => f127 50
  | 8 => f127 55
  | 9 => f127 73
  | 10 => f127 73
  | 11 => f127 99
  | 12 => f127 100
  | 13 => f127 101
  | _ => f127 0

theorem h_split_ok : checkFacetSplit127 facetVec I_idx alpha_lhs J_idx = true := rfl

def blk_0 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 4096)) (.node (.leaf 8192) (.leaf 12288))) (.node (.node (.leaf 1024) (.leaf 5120)) (.node (.leaf 9216) (.leaf 13312)))) (.node (.node (.node (.leaf 1536) (.leaf 5632)) (.node (.leaf 9728) (.leaf 13824))) (.node (.node (.leaf 1552) (.leaf 5648)) (.node (.leaf 9744) (.leaf 13840))))) (.node (.node (.node (.node (.leaf 4096) (.leaf 6144)) (.node (.leaf 12288) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 7168)) (.node (.leaf 13312) (.leaf 15360)))) (.node (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))) (.node (.node (.leaf 5648) (.leaf 7696)) (.node (.leaf 13840) (.leaf 15888)))))) (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 8704) (.leaf 12800))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 9728) (.leaf 13824)))) (.node (.node (.node (.leaf 9728) (.leaf 13824)) (.node (.leaf 9736) (.leaf 13832))) (.node (.node (.leaf 1536) (.leaf 5632)) (.node (.leaf 9728) (.leaf 13824))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872)))))))
def blk_1 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 8704) (.leaf 12800))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 9728) (.leaf 13824)))) (.node (.node (.node (.leaf 9728) (.leaf 13824)) (.node (.leaf 9736) (.leaf 13832))) (.node (.node (.leaf 9744) (.leaf 13840)) (.node (.leaf 9752) (.leaf 13848))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 13824))) (.node (.node (.leaf 13840) (.leaf 15888)) (.node (.leaf 13848) (.leaf 13840)))))) (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 11776) (.leaf 15872)))) (.node (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))) (.node (.node (.leaf 9728) (.leaf 13824)) (.node (.leaf 9736) (.leaf 13832))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15874)))) (.node (.node (.node (.leaf 15872) (.leaf 15360)) (.node (.leaf 15880) (.leaf 15872))) (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 13824)))))))
def blk_2 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 6144)) (.node (.leaf 12288) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 7168)) (.node (.leaf 13312) (.leaf 15360)))) (.node (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))) (.node (.node (.leaf 5648) (.leaf 7696)) (.node (.leaf 13840) (.leaf 15888))))) (.node (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 14336) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 7680)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 7696) (.leaf 7952)) (.node (.leaf 15888) (.leaf 16144)))))) (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15874)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128)))))))
def blk_3 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 13824))) (.node (.node (.leaf 13840) (.leaf 15888)) (.node (.leaf 13848) (.leaf 13840))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15874)))) (.node (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))) (.node (.node (.leaf 15888) (.leaf 7696)) (.node (.leaf 13840) (.leaf 15888)))))) (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15874)))) (.node (.node (.node (.leaf 15872) (.leaf 15360)) (.node (.leaf 15880) (.leaf 15872))) (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 13824))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15874))) (.node (.node (.leaf 15872) (.leaf 15874)) (.node (.leaf 15874) (.leaf 15875)))) (.node (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872)))))))
def blk_4 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 2048) (.leaf 6144)) (.node (.leaf 10240) (.leaf 14336))) (.node (.node (.leaf 3072) (.leaf 7168)) (.node (.leaf 11264) (.leaf 15360)))) (.node (.node (.node (.leaf 3584) (.leaf 7680)) (.node (.leaf 11776) (.leaf 15872))) (.node (.node (.leaf 3600) (.leaf 7696)) (.node (.leaf 11792) (.leaf 15888))))) (.node (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 14336) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 7680)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 7696) (.leaf 7952)) (.node (.leaf 15888) (.leaf 16144)))))) (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 11776) (.leaf 15872)))) (.node (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))) (.node (.node (.leaf 3584) (.leaf 7680)) (.node (.leaf 11776) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128)))))))
def blk_5 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 11776) (.leaf 15872)))) (.node (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))) (.node (.node (.leaf 11792) (.leaf 15888)) (.node (.leaf 11800) (.leaf 15896))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 6144)) (.node (.leaf 14848) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 7168)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 15880) (.leaf 15872))) (.node (.node (.leaf 15888) (.leaf 7696)) (.node (.leaf 15896) (.leaf 15888)))))) (.node (.node (.node (.node (.node (.leaf 10368) (.leaf 10240)) (.node (.leaf 10880) (.leaf 10752))) (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848)))) (.node (.node (.node (.leaf 11904) (.leaf 11776)) (.node (.leaf 11912) (.leaf 11784))) (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))))) (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))) (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 15880) (.leaf 15872)))))))
def blk_6 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 14336) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 7680)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 7696) (.leaf 7952)) (.node (.leaf 15888) (.leaf 16144))))) (.node (.node (.node (.node (.leaf 6176) (.leaf 7200)) (.node (.leaf 14368) (.leaf 15392))) (.node (.node (.leaf 7200) (.leaf 7712)) (.node (.leaf 15392) (.leaf 15904)))) (.node (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 15904) (.leaf 16160))) (.node (.node (.leaf 7728) (.leaf 7984)) (.node (.leaf 15920) (.leaf 16176)))))) (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 15392) (.leaf 15904)) (.node (.leaf 15904) (.leaf 15872)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 15904) (.leaf 16160)))))))
def blk_7 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 6144)) (.node (.leaf 14848) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 7168)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 15880) (.leaf 15872))) (.node (.node (.leaf 15888) (.leaf 7696)) (.node (.leaf 15896) (.leaf 15888))))) (.node (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 14336) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 7680)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 7696) (.leaf 7952)) (.node (.leaf 15888) (.leaf 16144)))))) (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))) (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 15880) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15874)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128)))))))
def blk_8 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 6144)) (.node (.leaf 12288) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 7168)) (.node (.leaf 13312) (.leaf 15360)))) (.node (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))) (.node (.node (.leaf 5648) (.leaf 7696)) (.node (.leaf 13840) (.leaf 15888))))) (.node (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 14336) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 7680)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 7696) (.leaf 7952)) (.node (.leaf 15888) (.leaf 16144)))))) (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128)))))))
def blk_9 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 4096)) (.node (.leaf 12800) (.leaf 12288))) (.node (.node (.leaf 13312) (.leaf 5120)) (.node (.leaf 13824) (.leaf 13312)))) (.node (.node (.node (.leaf 13824) (.leaf 5632)) (.node (.leaf 13832) (.leaf 13824))) (.node (.node (.leaf 13840) (.leaf 5648)) (.node (.leaf 13848) (.leaf 13840))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 6144)) (.node (.leaf 14848) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 7168)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 15880) (.leaf 15872))) (.node (.node (.leaf 15888) (.leaf 7696)) (.node (.leaf 15896) (.leaf 15888)))))) (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 12288)) (.node (.leaf 14848) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 13824)) (.node (.leaf 15880) (.leaf 15872))) (.node (.node (.leaf 13824) (.leaf 5632)) (.node (.leaf 13832) (.leaf 13824))))) (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))) (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 15880) (.leaf 15872)))))))
def blk_10 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4352) (.leaf 6400)) (.node (.leaf 12544) (.leaf 14592))) (.node (.node (.leaf 5376) (.leaf 7424)) (.node (.leaf 13568) (.leaf 15616)))) (.node (.node (.node (.leaf 5888) (.leaf 7936)) (.node (.leaf 14080) (.leaf 16128))) (.node (.node (.leaf 5904) (.leaf 7952)) (.node (.leaf 14096) (.leaf 16144))))) (.node (.node (.node (.node (.leaf 6400) (.leaf 7424)) (.node (.leaf 14592) (.leaf 15616))) (.node (.node (.leaf 7424) (.leaf 7936)) (.node (.leaf 15616) (.leaf 16128)))) (.node (.node (.node (.leaf 7936) (.leaf 7968)) (.node (.leaf 16128) (.leaf 16160))) (.node (.node (.leaf 7952) (.leaf 7984)) (.node (.leaf 16144) (.leaf 16176)))))) (.node (.node (.node (.node (.node (.leaf 12544) (.leaf 14592)) (.node (.leaf 13056) (.leaf 15104))) (.node (.node (.leaf 13568) (.leaf 15616)) (.node (.leaf 14080) (.leaf 16128)))) (.node (.node (.node (.leaf 14080) (.leaf 16128)) (.node (.leaf 14088) (.leaf 16136))) (.node (.node (.leaf 5888) (.leaf 7936)) (.node (.leaf 14080) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 14592) (.leaf 15616)) (.node (.leaf 15104) (.leaf 16128))) (.node (.node (.leaf 15616) (.leaf 16128)) (.node (.leaf 16128) (.leaf 15872)))) (.node (.node (.node (.leaf 16128) (.leaf 16160)) (.node (.leaf 16136) (.leaf 16168))) (.node (.node (.leaf 7936) (.leaf 7968)) (.node (.leaf 16128) (.leaf 16160)))))))
def blk_11 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 6144)) (.node (.leaf 12288) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 7168)) (.node (.leaf 13312) (.leaf 15360)))) (.node (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))) (.node (.node (.leaf 5648) (.leaf 7696)) (.node (.leaf 13840) (.leaf 15888))))) (.node (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 14336) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 7680)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 7696) (.leaf 7952)) (.node (.leaf 15888) (.leaf 16144)))))) (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15874)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128)))))))
def blk_12 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 14336) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 7680)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 7696) (.leaf 7952)) (.node (.leaf 15888) (.leaf 16144))))) (.node (.node (.node (.node (.leaf 6176) (.leaf 7200)) (.node (.leaf 14368) (.leaf 15392))) (.node (.node (.leaf 7200) (.leaf 7712)) (.node (.leaf 15392) (.leaf 15904)))) (.node (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 15904) (.leaf 16160))) (.node (.node (.leaf 7728) (.leaf 7984)) (.node (.leaf 15920) (.leaf 16176)))))) (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 15392) (.leaf 15904)) (.node (.leaf 15904) (.leaf 15872)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 15904) (.leaf 16160)))))))
def blk_13 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 6144)) (.node (.leaf 14848) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 7168)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 15880) (.leaf 15872))) (.node (.node (.leaf 15888) (.leaf 7696)) (.node (.leaf 15896) (.leaf 15888))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 6176)) (.node (.leaf 14880) (.leaf 14368))) (.node (.node (.leaf 15392) (.leaf 7200)) (.node (.leaf 15904) (.leaf 15392)))) (.node (.node (.node (.leaf 15904) (.leaf 7712)) (.node (.leaf 15912) (.leaf 15904))) (.node (.node (.leaf 15920) (.leaf 7728)) (.node (.leaf 15928) (.leaf 15920)))))) (.node (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))) (.node (.node (.leaf 15872) (.leaf 7680)) (.node (.leaf 15880) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 14496) (.leaf 14368)) (.node (.leaf 15008) (.leaf 14880))) (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904)))) (.node (.node (.node (.leaf 16032) (.leaf 15904)) (.node (.leaf 16040) (.leaf 15912))) (.node (.node (.leaf 15904) (.leaf 7712)) (.node (.leaf 15912) (.leaf 15904)))))))
def blk_14 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6400) (.leaf 7424)) (.node (.leaf 14592) (.leaf 15616))) (.node (.node (.leaf 7424) (.leaf 7936)) (.node (.leaf 15616) (.leaf 16128)))) (.node (.node (.node (.leaf 7936) (.leaf 7968)) (.node (.leaf 16128) (.leaf 16160))) (.node (.node (.leaf 7952) (.leaf 7984)) (.node (.leaf 16144) (.leaf 16176))))) (.node (.node (.node (.node (.leaf 6432) (.leaf 7456)) (.node (.leaf 14624) (.leaf 15648))) (.node (.node (.leaf 7456) (.leaf 7968)) (.node (.leaf 15648) (.leaf 16160)))) (.node (.node (.node (.leaf 7968) (.leaf 7972)) (.node (.leaf 16160) (.leaf 16164))) (.node (.node (.leaf 7984) (.leaf 7988)) (.node (.leaf 16176) (.leaf 16180)))))) (.node (.node (.node (.node (.node (.leaf 14592) (.leaf 15616)) (.node (.leaf 15104) (.leaf 16128))) (.node (.node (.leaf 15616) (.leaf 16128)) (.node (.leaf 16128) (.leaf 15872)))) (.node (.node (.node (.leaf 16128) (.leaf 16160)) (.node (.leaf 16136) (.leaf 16168))) (.node (.node (.leaf 7936) (.leaf 7968)) (.node (.leaf 16128) (.leaf 16160))))) (.node (.node (.node (.node (.leaf 14624) (.leaf 15648)) (.node (.leaf 15136) (.leaf 16160))) (.node (.node (.leaf 15648) (.leaf 16160)) (.node (.leaf 16160) (.leaf 16128)))) (.node (.node (.node (.leaf 16160) (.leaf 16164)) (.node (.leaf 16168) (.leaf 16172))) (.node (.node (.leaf 7968) (.leaf 7972)) (.node (.leaf 16160) (.leaf 16164)))))))
def blk_15 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 14336) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 7680)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 7696) (.leaf 7952)) (.node (.leaf 15888) (.leaf 16144))))) (.node (.node (.node (.node (.leaf 6176) (.leaf 7200)) (.node (.leaf 14368) (.leaf 15392))) (.node (.node (.leaf 7200) (.leaf 7712)) (.node (.leaf 15392) (.leaf 15904)))) (.node (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 15904) (.leaf 16160))) (.node (.node (.leaf 7728) (.leaf 7984)) (.node (.leaf 15920) (.leaf 16176)))))) (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 7680) (.leaf 7936)) (.node (.leaf 15872) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 15392) (.leaf 15904)) (.node (.leaf 15904) (.leaf 15872)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 7712) (.leaf 7968)) (.node (.leaf 15904) (.leaf 16160)))))))
def blk_16 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 8704) (.leaf 12800))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 9728) (.leaf 13824)))) (.node (.node (.node (.leaf 9728) (.leaf 13824)) (.node (.leaf 9736) (.leaf 13832))) (.node (.node (.leaf 9744) (.leaf 13840)) (.node (.leaf 9752) (.leaf 13848))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 13840) (.leaf 15888)) (.node (.leaf 13848) (.leaf 15896)))))) (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 11776) (.leaf 15872)))) (.node (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))) (.node (.node (.leaf 9728) (.leaf 13824)) (.node (.leaf 9736) (.leaf 13832))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880)))))))
def blk_17 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8320) (.leaf 8192)) (.node (.leaf 8832) (.leaf 8704))) (.node (.node (.leaf 9344) (.leaf 9216)) (.node (.leaf 9856) (.leaf 9728)))) (.node (.node (.node (.leaf 9856) (.leaf 9728)) (.node (.leaf 9864) (.leaf 9736))) (.node (.node (.leaf 9872) (.leaf 9744)) (.node (.leaf 9880) (.leaf 9752))))) (.node (.node (.node (.node (.leaf 12416) (.leaf 12288)) (.node (.leaf 12928) (.leaf 12800))) (.node (.node (.leaf 13440) (.leaf 13312)) (.node (.leaf 13952) (.leaf 13824)))) (.node (.node (.node (.leaf 13952) (.leaf 13824)) (.node (.leaf 13960) (.leaf 13832))) (.node (.node (.leaf 13968) (.leaf 13840)) (.node (.leaf 13976) (.leaf 13848)))))) (.node (.node (.node (.node (.node (.leaf 10368) (.leaf 10240)) (.node (.leaf 10880) (.leaf 10752))) (.node (.node (.leaf 11392) (.leaf 11264)) (.node (.leaf 11904) (.leaf 11776)))) (.node (.node (.node (.leaf 11904) (.leaf 11776)) (.node (.leaf 11912) (.leaf 11784))) (.node (.node (.leaf 9856) (.leaf 9728)) (.node (.leaf 9864) (.leaf 9736))))) (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848))) (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 16000) (.leaf 15872)))) (.node (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))) (.node (.node (.leaf 13952) (.leaf 13824)) (.node (.leaf 13960) (.leaf 13832)))))))
def blk_18 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 13840) (.leaf 15888)) (.node (.leaf 13848) (.leaf 15896))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 15888) (.leaf 16144)) (.node (.leaf 15896) (.leaf 16152)))))) (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136)))))))
def blk_19 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 8704) (.leaf 12800))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 9728) (.leaf 13824)))) (.node (.node (.node (.leaf 9728) (.leaf 13824)) (.node (.leaf 9736) (.leaf 13832))) (.node (.node (.leaf 9744) (.leaf 13840)) (.node (.leaf 9752) (.leaf 13848))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 13840) (.leaf 15888)) (.node (.leaf 13848) (.leaf 15896)))))) (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 11776) (.leaf 15872)))) (.node (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))) (.node (.node (.leaf 9728) (.leaf 13824)) (.node (.leaf 9736) (.leaf 13832))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 15874)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880)))))))
def blk_20 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 11776) (.leaf 15872)))) (.node (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))) (.node (.node (.leaf 11792) (.leaf 15888)) (.node (.leaf 11800) (.leaf 15896))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 15888) (.leaf 16144)) (.node (.leaf 15896) (.leaf 16152)))))) (.node (.node (.node (.node (.node (.leaf 10304) (.leaf 14400)) (.node (.leaf 10816) (.leaf 14912))) (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848)))) (.node (.node (.node (.leaf 11840) (.leaf 15936)) (.node (.leaf 11848) (.leaf 15944))) (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))))) (.node (.node (.node (.node (.leaf 14400) (.leaf 15424)) (.node (.leaf 14912) (.leaf 15936))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 15936) (.leaf 16192)) (.node (.leaf 15944) (.leaf 16200))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136)))))))
def blk_21 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 10368) (.leaf 10240)) (.node (.leaf 10880) (.leaf 10752))) (.node (.node (.leaf 11392) (.leaf 11264)) (.node (.leaf 11904) (.leaf 11776)))) (.node (.node (.node (.leaf 11904) (.leaf 11776)) (.node (.leaf 11912) (.leaf 11784))) (.node (.node (.leaf 11920) (.leaf 11792)) (.node (.leaf 11928) (.leaf 11800))))) (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848))) (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 16000) (.leaf 15872)))) (.node (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))) (.node (.node (.leaf 16016) (.leaf 15888)) (.node (.leaf 16024) (.leaf 15896)))))) (.node (.node (.node (.node (.node (.leaf 10432) (.leaf 10304)) (.node (.leaf 10944) (.leaf 10816))) (.node (.node (.leaf 10368) (.leaf 10240)) (.node (.leaf 10880) (.leaf 10752)))) (.node (.node (.node (.leaf 11968) (.leaf 11840)) (.node (.leaf 11976) (.leaf 11848))) (.node (.node (.leaf 11904) (.leaf 11776)) (.node (.leaf 11912) (.leaf 11784))))) (.node (.node (.node (.node (.leaf 14528) (.leaf 14400)) (.node (.leaf 15040) (.leaf 14912))) (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848)))) (.node (.node (.node (.leaf 16064) (.leaf 15936)) (.node (.leaf 16072) (.leaf 15944))) (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880)))))))
def blk_22 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 15888) (.leaf 16144)) (.node (.leaf 15896) (.leaf 16152))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 15392) (.leaf 15904)) (.node (.leaf 15904) (.leaf 16160)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 15920) (.leaf 16176)) (.node (.leaf 15928) (.leaf 16184)))))) (.node (.node (.node (.node (.node (.leaf 14400) (.leaf 15424)) (.node (.leaf 14912) (.leaf 15936))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 15936) (.leaf 16192)) (.node (.leaf 15944) (.leaf 16200))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))))) (.node (.node (.node (.node (.leaf 14432) (.leaf 15456)) (.node (.leaf 14944) (.leaf 15968))) (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904)))) (.node (.node (.node (.leaf 15968) (.leaf 16224)) (.node (.leaf 15976) (.leaf 16232))) (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168)))))))
def blk_23 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 11776) (.leaf 15872)))) (.node (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))) (.node (.node (.leaf 11792) (.leaf 15888)) (.node (.leaf 11800) (.leaf 15896))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 15888) (.leaf 16144)) (.node (.leaf 15896) (.leaf 16152)))))) (.node (.node (.node (.node (.node (.leaf 10304) (.leaf 14400)) (.node (.leaf 10816) (.leaf 14912))) (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 10752) (.leaf 14848)))) (.node (.node (.node (.leaf 11840) (.leaf 15936)) (.node (.leaf 11848) (.leaf 15944))) (.node (.node (.leaf 11776) (.leaf 15872)) (.node (.leaf 11784) (.leaf 15880))))) (.node (.node (.node (.node (.leaf 14400) (.leaf 15424)) (.node (.leaf 14912) (.leaf 15936))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 15936) (.leaf 16192)) (.node (.leaf 15944) (.leaf 16200))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136)))))))
def blk_24 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 13840) (.leaf 15888)) (.node (.leaf 13848) (.leaf 15896))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 15888) (.leaf 16144)) (.node (.leaf 15896) (.leaf 16152)))))) (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136)))))))
def blk_25 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12416) (.leaf 12288)) (.node (.leaf 12928) (.leaf 12800))) (.node (.node (.leaf 13440) (.leaf 13312)) (.node (.leaf 13952) (.leaf 13824)))) (.node (.node (.node (.leaf 13952) (.leaf 13824)) (.node (.leaf 13960) (.leaf 13832))) (.node (.node (.leaf 13968) (.leaf 13840)) (.node (.leaf 13976) (.leaf 13848))))) (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848))) (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 16000) (.leaf 15872)))) (.node (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))) (.node (.node (.leaf 16016) (.leaf 15888)) (.node (.leaf 16024) (.leaf 15896)))))) (.node (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848))) (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 16000) (.leaf 15872)))) (.node (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))) (.node (.node (.leaf 13952) (.leaf 13824)) (.node (.leaf 13960) (.leaf 13832))))) (.node (.node (.node (.node (.leaf 14496) (.leaf 14368)) (.node (.leaf 15008) (.leaf 14880))) (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848)))) (.node (.node (.node (.leaf 16032) (.leaf 15904)) (.node (.leaf 16040) (.leaf 15912))) (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880)))))))
def blk_26 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12544) (.leaf 14592)) (.node (.leaf 13056) (.leaf 15104))) (.node (.node (.leaf 13568) (.leaf 15616)) (.node (.leaf 14080) (.leaf 16128)))) (.node (.node (.node (.leaf 14080) (.leaf 16128)) (.node (.leaf 14088) (.leaf 16136))) (.node (.node (.leaf 14096) (.leaf 16144)) (.node (.leaf 14104) (.leaf 16152))))) (.node (.node (.node (.node (.leaf 14592) (.leaf 15616)) (.node (.leaf 15104) (.leaf 16128))) (.node (.node (.leaf 15616) (.leaf 16128)) (.node (.leaf 16128) (.leaf 16160)))) (.node (.node (.node (.leaf 16128) (.leaf 16160)) (.node (.leaf 16136) (.leaf 16168))) (.node (.node (.leaf 16144) (.leaf 16176)) (.node (.leaf 16152) (.leaf 16184)))))) (.node (.node (.node (.node (.node (.leaf 14592) (.leaf 15616)) (.node (.leaf 15104) (.leaf 16128))) (.node (.node (.leaf 15616) (.leaf 15360)) (.node (.leaf 16128) (.leaf 15872)))) (.node (.node (.node (.leaf 16128) (.leaf 16192)) (.node (.leaf 16136) (.leaf 16200))) (.node (.node (.leaf 14080) (.leaf 16128)) (.node (.leaf 14088) (.leaf 16136))))) (.node (.node (.node (.node (.leaf 14624) (.leaf 15648)) (.node (.leaf 15136) (.leaf 16160))) (.node (.node (.leaf 14592) (.leaf 15616)) (.node (.leaf 15104) (.leaf 16128)))) (.node (.node (.node (.leaf 16160) (.leaf 16224)) (.node (.leaf 16168) (.leaf 16232))) (.node (.node (.leaf 16128) (.leaf 16160)) (.node (.leaf 16136) (.leaf 16168)))))))
def blk_27 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 13840) (.leaf 15888)) (.node (.leaf 13848) (.leaf 15896))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 15888) (.leaf 16144)) (.node (.leaf 15896) (.leaf 16152)))))) (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15872) (.leaf 15360)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136)))))))
def blk_28 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 15888) (.leaf 16144)) (.node (.leaf 15896) (.leaf 16152))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 15392) (.leaf 15904)) (.node (.leaf 15904) (.leaf 16160)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 15920) (.leaf 16176)) (.node (.leaf 15928) (.leaf 16184)))))) (.node (.node (.node (.node (.node (.leaf 14400) (.leaf 15424)) (.node (.leaf 14912) (.leaf 15936))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 15936) (.leaf 16192)) (.node (.leaf 15944) (.leaf 16200))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))))) (.node (.node (.node (.node (.leaf 14432) (.leaf 15456)) (.node (.leaf 14944) (.leaf 15968))) (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904)))) (.node (.node (.node (.leaf 15968) (.leaf 16224)) (.node (.leaf 15976) (.leaf 16232))) (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168)))))))
def blk_29 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848))) (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 16000) (.leaf 15872)))) (.node (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))) (.node (.node (.leaf 16016) (.leaf 15888)) (.node (.leaf 16024) (.leaf 15896))))) (.node (.node (.node (.node (.leaf 14496) (.leaf 14368)) (.node (.leaf 15008) (.leaf 14880))) (.node (.node (.leaf 15520) (.leaf 15392)) (.node (.leaf 16032) (.leaf 15904)))) (.node (.node (.node (.leaf 16032) (.leaf 15904)) (.node (.leaf 16040) (.leaf 15912))) (.node (.node (.leaf 16048) (.leaf 15920)) (.node (.leaf 16056) (.leaf 15928)))))) (.node (.node (.node (.node (.node (.leaf 14528) (.leaf 14400)) (.node (.leaf 15040) (.leaf 14912))) (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 14976) (.leaf 14848)))) (.node (.node (.node (.leaf 16064) (.leaf 15936)) (.node (.leaf 16072) (.leaf 15944))) (.node (.node (.leaf 16000) (.leaf 15872)) (.node (.leaf 16008) (.leaf 15880))))) (.node (.node (.node (.node (.leaf 14560) (.leaf 14432)) (.node (.leaf 15072) (.leaf 14944))) (.node (.node (.leaf 14496) (.leaf 14368)) (.node (.leaf 15008) (.leaf 14880)))) (.node (.node (.node (.leaf 16096) (.leaf 15968)) (.node (.leaf 16104) (.leaf 15976))) (.node (.node (.leaf 16032) (.leaf 15904)) (.node (.leaf 16040) (.leaf 15912)))))))
def blk_30 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14592) (.leaf 15616)) (.node (.leaf 15104) (.leaf 16128))) (.node (.node (.leaf 15616) (.leaf 16128)) (.node (.leaf 16128) (.leaf 16144)))) (.node (.node (.node (.leaf 16128) (.leaf 16160)) (.node (.leaf 16136) (.leaf 16168))) (.node (.node (.leaf 16144) (.leaf 16176)) (.node (.leaf 16152) (.leaf 16184))))) (.node (.node (.node (.node (.leaf 14624) (.leaf 15648)) (.node (.leaf 15136) (.leaf 16160))) (.node (.node (.leaf 15648) (.leaf 16160)) (.node (.leaf 16160) (.leaf 16176)))) (.node (.node (.node (.leaf 16160) (.leaf 16164)) (.node (.leaf 16168) (.leaf 16172))) (.node (.node (.leaf 16176) (.leaf 16180)) (.node (.leaf 16184) (.leaf 16188)))))) (.node (.node (.node (.node (.node (.leaf 14656) (.leaf 15680)) (.node (.leaf 15168) (.leaf 16192))) (.node (.node (.leaf 14592) (.leaf 15616)) (.node (.leaf 15104) (.leaf 16128)))) (.node (.node (.node (.leaf 16192) (.leaf 16224)) (.node (.leaf 16200) (.leaf 16232))) (.node (.node (.leaf 16128) (.leaf 16160)) (.node (.leaf 16136) (.leaf 16168))))) (.node (.node (.node (.node (.leaf 14688) (.leaf 15712)) (.node (.leaf 15200) (.leaf 16224))) (.node (.node (.leaf 14624) (.leaf 15648)) (.node (.leaf 15136) (.leaf 16160)))) (.node (.node (.node (.leaf 16224) (.leaf 16228)) (.node (.leaf 16232) (.leaf 16236))) (.node (.node (.leaf 16160) (.leaf 16164)) (.node (.leaf 16168) (.leaf 16172)))))))
def blk_31 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))) (.node (.node (.leaf 15888) (.leaf 16144)) (.node (.leaf 15896) (.leaf 16152))))) (.node (.node (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904))) (.node (.node (.leaf 15392) (.leaf 15904)) (.node (.leaf 15904) (.leaf 16160)))) (.node (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168))) (.node (.node (.leaf 15920) (.leaf 16176)) (.node (.leaf 15928) (.leaf 16184)))))) (.node (.node (.node (.node (.node (.leaf 14400) (.leaf 15424)) (.node (.leaf 14912) (.leaf 15936))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 14848) (.leaf 15872)))) (.node (.node (.node (.leaf 15936) (.leaf 16192)) (.node (.leaf 15944) (.leaf 16200))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15880) (.leaf 16136))))) (.node (.node (.node (.node (.leaf 14432) (.leaf 15456)) (.node (.leaf 14944) (.leaf 15968))) (.node (.node (.leaf 14368) (.leaf 15392)) (.node (.leaf 14880) (.leaf 15904)))) (.node (.node (.node (.leaf 15968) (.leaf 16224)) (.node (.leaf 15976) (.leaf 16232))) (.node (.node (.leaf 15904) (.leaf 16160)) (.node (.leaf 15912) (.leaf 16168)))))))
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
    (M : Fin 14 → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (subset7 (J_idx j)) (M j)) :
    ole (listSum (fun j : Fin 14 => nsmul 1 (cutWeight verts w (M j))) (List.finRange 14))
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
    (M : Fin 14 → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (subset7 (J_idx j)) (M j)) :
    ole (listSum (fun j : Fin 14 => nsmul 1 (cutWeight verts w (M j))) (List.finRange 14))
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
def R_pk_28 : Nat := 3490767350664243697946051227313599077103270556815765891948297756928507153931906430978921095938037009502551812358782572835295236745485427210134578266385
theorem realized_r_28 : RealizedHEC7Vector (rayOf R_pk_28) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_28 1983201808 1984123408 346970412400787079307595019145137926636558173734661273019062166371515754595876256250744963001739143405637790755785498887273824050766982376245339124087713303829314585408631593329929053208551856998430716007268615280111224977029657565014675241457844406608836139435414612909989555697010618180505590223631155456 rfl rfl rfl rfl
def R_pk_29 : Nat := 3490764424024803335243140640688134432309373089197828543233537211131208710754194621649577802887206470304290505665611364292715367075634794482150945063185
theorem realized_r_29 : RealizedHEC7Vector (rayOf R_pk_29) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_29 1936015888 1967350288 346970412400787050185855883516130963598324507187748911077021533246574634747282474177125315404739373136083856792814479440192592884295078771318404613126299653960441770609349252061156266873088539477541695523357783320543269874446232242887788887777215942737153983838878301721854848097564089096749517703078871296 rfl rfl rfl rfl
def R_pk_30 : Nat := 3478779835516518066834642280533847398011492815283675838981655678317543567470856736853694203637585782225083468495353990586349554155628409681208669114385
theorem realized_r_30 : RealizedHEC7Vector (rayOf R_pk_30) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_30 1983194128 1984058128 346970412075065940791527588688873618315138492093449364465949780387763054006242303469770856770705184114779494801250254474000367517065150509162120407902829900716054359025228584036197034688857769689353086864579254713222866938733579832975235771881583069007638839168126264450919118899468963634303818665554084096 rfl rfl rfl rfl
def R_pk_31 : Nat := 3478776908877077704131731693908382753217590945223473261570940945728632587789815006480487832608596091822935338963932722842219473873738093247248751136785
theorem realized_r_31 : RealizedHEC7Vector (rayOf R_pk_31) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_31 1936008208 1967285008 346970412075065911669788453059866655276904825546536995220989083339689005427745630241792286829264503576568265954506440886968283498762821027639701201260584802110739685897857450444743757064355990746529244919429981126609105171238325839909080772313889236145189208891228922281531665507444872195185667507315015936 rfl rfl rfl rfl
def R_pk_32 : Nat := 3478030615819785214889532262988442484828963957302070706340974532099823624471865943143860126544147862507010496257519540054954556921941476224123385479185
theorem realized_r_32 : RealizedHEC7Vector (rayOf R_pk_32) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_32 1983009808 1983009808 346970412073157418495535006088543944633567673643461318411616084096109878569843518805836029654783432832036512106321217191991017004031748106580777215480410438663892460449322493475767965657926586718643434111324983178389170526358956315252924857209625370418174544136817037484499916488757070617888365496611635456 rfl rfl rfl rfl
def R_pk_33 : Nat := 59343893844437255258379985343570090378902046666388071229567193620669548538720109285154218503839817700543340838562285904547602825859397654716123166343185
theorem realized_r_33 : RealizedHEC7Vector (rayOf R_pk_33) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_33 929190928 1697805328 8326211470824621150825318420059301738205125938880746386349085858445954565775236920774036275907687094620100817430100031337346423933060672508566575505173330214827192497961099286021599960901088188895304096719816908887272149642174060124050664766266858802502854766342835275118334476562358263252841380672962816 rfl rfl rfl rfl
def R_pk_34 : Nat := 59343847018211791581859532031232621843902331784159260988562488794127503086243064003073009047806768187839709609947989598203756253426484530858516999569425
theorem realized_r_34 : RealizedHEC7Vector (rayOf R_pk_34) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_34 925258768 1681028368 8326211470839531481262760471624377313842397958011930258689596547423957712712635538035970060070683265290595638580077838222131919260279916902574524707557250951052387192852735404055972601749904536296945411150375723086954895581971507992797879748145194828313727481969534384720633867640242372386359838419190016 rfl rfl rfl rfl
def R_pk_35 : Nat := 3287026419383964626425835762582207287038709184275354112790857562896918658258488120991493940596085005134299408816233133458846657945330947921032402505985
theorem realized_r_35 : RealizedHEC7Vector (rayOf R_pk_35) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_35 1985159488 1985037088 346970286998153720731780107500567985548062808006582025666621663897178723288350109705504823059593157944288404670603706422081027498662866885396421922712937314407673437550890507159839460303502980703078477668231129411731789948515222410464169916624128609433347019131230850357250674261833236440487292215415079936 rfl rfl rfl rfl
def R_pk_36 : Nat := 59152043872073470123453517540320370008473500556119875012951424113583440199175772542426276809323952550362574939611999838951856400203016023028296117649665
theorem realized_r_36 : RealizedHEC7Vector (rayOf R_pk_36) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_36 846614848 1412527648 8326545009286381487934916157792177668130842908616277036218813151714268623446169160685401280530336680622642424985207104147921561386656905122334743289379958495364963235558796841004529620984171528170260431860018929075077398764548845099641349877235578965808335612976945605647513674292698329769187806990631936 rfl rfl rfl rfl
def R_pk_37 : Nat := 59140056358354767571405215727289856906102747786512251311397766545952072768481689628130527608159239733371409635254004667087640127789871919602915782692865
theorem realized_r_37 : RealizedHEC7Vector (rayOf R_pk_37) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_37 846599488 1411479088 8326546475031504810238353210981566693212052164299621964611992113163506716416293393840907938258947348509723787680347448701003635971135952061145656097014937292629058848064404702208439449553898325701217656175302208746607111854222916086138534417887514065623871383653883382235682362059121208550647548338308096 rfl rfl rfl rfl
def R_pk_38 : Nat := 3273443885741241322228157422148476052978260611592476117980389852040127329231366472655845366437734022158291139716556132107591982916221166081253072502785
theorem realized_r_38 : RealizedHEC7Vector (rayOf R_pk_38) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_38 1931568448 1931568448 346970286341607111458155115306588197297912585538528845049259144803767379935277482769771693075493934837713377681720257008931662626993408528094067129381005292141764144270339121216467439030110434991950815865020960235311942954596231712790149259166741092679810412082288690591491030259059701436830756080758096896 rfl rfl rfl rfl
def R_pk_39 : Nat := 59139310065386440142016798579850621368143342708274993115153437003362314998321425421022413801154783850522773536399219585187969919135247647655935316393985
theorem realized_r_39 : RealizedHEC7Vector (rayOf R_pk_39) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_39 924935488 1663137088 8326546481392236243256926740563322052692729359960873625640601625071605523740679893438463848852730623457205127743153367115822792421698347513053538156391464888106685374697492658642611909024236005534419871589336194790738385589278578622405433958545905060571982467900786304484472667858036434918228204466799616 rfl rfl rfl rfl
def R_pk_40 : Nat := 59139307138747348661901549884537462117298644437518427356371269548551664302511550789962818079840915994149031737445545265369998474845286058850532812980225
theorem realized_r_40 : RealizedHEC7Vector (rayOf R_pk_40) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_40 846292288 1394701888 8326546481393245796880295212080478971281548459881875502855923433304370878283117841106484914783471747961589772793944351726807958771339564995686103596875101805311440674206251560984342702848850626443207957245943842357229029984994818918816195446252182810824173634980254291680893623827001325680421117301687296 rfl rfl rfl rfl
def R_pk_41 : Nat := 59139260312521884980057570759488331659315962631335246643701319126316536945117277198291977604466166361518150718367684567310195789221222222771635553828865
theorem realized_r_41 : RealizedHEC7Vector (rayOf R_pk_41) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_41 840394048 1126266448 8326546481661631744754251954849367180460145344426184045274791699914623983377226008871166141234882768940314027631575743316023545252996166883340398686576746688025874894661519804496361632826400734580459678205388313519726536614068297147119256165783780090332381968136105094408992908089279372638672345599640576 rfl rfl rfl rfl
def R_pk_42 : Nat := 218222723668377822232219896926976424505842441433600361455121978041238049034586585360723408545185257219998649263424413738293076394639452637505630834960
theorem realized_r_42 : RealizedHEC7Vector (rayOf R_pk_42) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_42 1985159428 1984971553 346927594077086142893206396687385784821960112495250959493795119156291016541733757558893421939800577838882667706162023499546629179376492604895578130770776226153085217826919538303151442031320721011158158201907939561451685095821072879682897891161800551191068082820421596045977615778916408111798284662243131396 rfl rfl rfl rfl
def R_pk_43 : Nat := 218175897437332018985650510958124547653499376207270106504082131626425681144765531452178709626696778508011136245353955967812417089613734418920470745360
theorem realized_r_43 : RealizedHEC7Vector (rayOf R_pk_43) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_43 1983193348 1983927073 346927594077081172783060582661368737146658414304713051648807707273308097103843634666161270243313882687189567466119090310345354403930704663862689070770353583884114123456433719100832178173494255578785425993718026198157610839389755237070268289048879110664835410146368007477732160235644681296551551231596756996 rfl rfl rfl rfl
def R_pk_44 : Nat := 218172970797891656282739924332659902571008592500741429809937694646455144124384247163062857547237252922994294294998586071924500032052734129240792895760
theorem realized_r_44 : RealizedHEC7Vector (rayOf R_pk_44) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_44 1936007428 1967153953 346927594077081143661321447032327287041432211530518808965608159232275605298693202915293205428359012603610083373489982282053557318445684925451185637280647667210361353560909959818807630480354042420038420592233754703542408286014967264439544931727419809901401679786410113237670629777536644774433336930175352836 rfl rfl rfl rfl
def R_pk_45 : Nat := 56084039150449415335793974581403606872736986415418876536134634599891171166266136495782190213467204772273731664170484589128027780973046400523381959037200
theorem realized_r_45 : RealizedHEC7Vector (rayOf R_pk_45) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_45 929374468 1698722593 8465296999559219085913011923090317041388986624002325925270909192711190731628818777219056004524530218853536350905012677268950518974214070719639467780603825844983711276596580838466655087100879953622071376637924958210367252599931244901694877473981422506328350618173044213931114666403976471370302961039245316 rfl rfl rfl rfl
def R_pk_46 : Nat := 217426677740599167040540493412719560592208898843747657603297892353896411081471099244456515367743514570423889486574597746578262334155200649375175999760
theorem realized_r_46 : RealizedHEC7Vector (rayOf R_pk_46) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_46 1983009028 1982878753 346927594075172650487067993280605796196525022420152060330457987408049015725289181744418351313996749185344233723177444208367335980067165854231070107136030317250314428581835405404190964366761932947753756995767908374946663761992344401889548355392436959469614581624611153811339708530369943885023392302750564356 rfl rfl rfl rfl
def R_pk_47 : Nat := 217423751101158804337629906787254915509718115137218980908179497489688537645128544052845367308240815635104718522403165382739543195024153041474789900560
theorem realized_r_47 : RealizedHEC7Vector (rayOf R_pk_47) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_47 1935823108 1966105633 346927594075172621365328857651564346091298819645957817647258004085676313024753155404147115584996961845100249665698324641162997598468578867278572215269143577451769297326557202580337140371733126476145235190124934754842638580432002797882456795919860946243855728395845134098390207774128076210060147859868680196 rfl rfl rfl rfl
def R_pk_48 : Nat := 56083289930752682569026577256168753577769895975259082490259835215024160088184968153498735881074763712652042098090647031438359969315923269908648482111760
theorem realized_r_48 : RealizedHEC7Vector (rayOf R_pk_48) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_48 929190148 1697674273 8465297002740089579233985183784195600194541850258967645819500400480751116443642709509464458657627988223224834519297842615832411749447669888430900196320695310879124660968618629070569423595273545825650315025539761609702640060455379506451535723677812067168057803182112020592347157126073066038451090317443076 rfl rfl rfl rfl
def R_pk_49 : Nat := 217376924870113001091060520818403038657375049910888725941495452559313953573929576272969976710308864983886045719912204220799125454779549773969503551760
theorem realized_r_49 : RealizedHEC7Vector (rayOf R_pk_49) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_49 1931890948 1949328673 346927594075162681145037229590701561590606149080720532220155226906568574858170373132792161877504465412878727685380099278343925019958481568053254728921005040691198905258585713626938701666827158678114703013183470304795401608810638722300829433205264557668067236756297364074675112131469339747004954167891525636 rfl rfl rfl rfl
def R_pk_50 : Nat := 56083243104521636771103614913469311181673440412357985260497915602567009323621810524246134412558304626422149945687505275171816124877753043613442116682000
theorem realized_r_50 : RealizedHEC7Vector (rayOf R_pk_50) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_50 925257988 1680897313 8465297002754999909671427244177960325921088053549751707305865286820220286743223186482085862117815388620244881872396294004037625970572843813124777697609968228512086558275033718054502316679894848750255709893894405807951453733042084954117609000772373669301480555409613693743056179279055294627610635677007876 rfl rfl rfl rfl
def R_pk_51 : Nat := 56083240177882196408733429767048184629138192597546783647878094984732377938904720552712477884628893981513163682248293168113939691570001644566310413140240
theorem realized_r_51 : RealizedHEC7Vector (rayOf R_pk_51) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_51 846614788 1412462113 8465297002756009463294795714557044033757246724724245375868583449041292601322569144048322789266190542988161727233575297767796582311629688028377518833720733647373201807849195376023554997830700842146928363253634474651863904663851866443180851643023303827587291805742358106270491084864020315802279624694628356 rfl rfl rfl rfl
def R_pk_52 : Nat := 205439162592873535929131546632966699440240569538865064928930537029968842153193806361241975859584644477429650146809695937999176075578368829327081017360
theorem realized_r_52 : RealizedHEC7Vector (rayOf R_pk_52) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_52 1982993668 1981830193 346927593423730373454929660786244338049648059901249843477199924470825665417631064719908319785067558123965090736953341470947766846564902193093676312864167738399277000984038480686843079467270531045392020708117100998469061919506461237081176196064896845076172419263521496942851946342569385085878235463871168516 rfl rfl rfl rfl
def R_pk_53 : Nat := 205436235953433173226220960007502054357749785832336384229814227082467516616986225288984483664816741962491910839430624621904823977615332760945910943760
theorem realized_r_53 : RealizedHEC7Vector (rayOf R_pk_53) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_53 1935807748 1965057073 346927593423730344333190525157202887944421857127055593491079877225320033987192147225278172699839698464992173113067999963845384035153355018290094305865494039701424162890990737456323934613060219692161875287876188696280560062074857248408970527275025264409072657394228296652082837119945085607090231416478564356 rfl rfl rfl rfl
def R_pk_54 : Nat := 56071302415604958300737862988426071952836735121793702628360934831711081665362138995850140926603361469760030911584323086804219052378045067007213921439760
theorem realized_r_54 : RealizedHEC7Vector (rayOf R_pk_54) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_54 929174788 1696625713 8465298468485212901539158027890003798601908853932938660129878709999219154740167826232009422443318409897645818438225936495980289348926324724753945313312477334765171748888128237761877426022195402759524928904248214838302653516864741444616616089270187527848898406717900809306535539176922841906900840378335236 rfl rfl rfl rfl
def R_pk_55 : Nat := 205389409722387369979651574038650177505406720606006065199163540823025088779461938543752942257768990755998807136326029062206620386399794001268412780560
theorem realized_r_55 : RealizedHEC7Vector (rayOf R_pk_55) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_55 1931875588 1948280113 346927593423720404112898897096340103443729186561812699421368007080123031255188958406276484426701146067289174886928841545809233323818617134624790576634706814905706577185743489335019733354730657921803961352689833139599531095894706788624134580894845670302305112820831619534821186679670830549475676892390817796 rfl rfl rfl rfl
def R_pk_56 : Nat := 56071255589373912502814819435000863674699827877020769977605471952401867548447860228696202380794161202349883786709648086714133115849997168406799332675600
theorem realized_r_56 : RealizedHEC7Vector (rayOf R_pk_56) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_56 925242628 1679848753 8465298468500123231976600088283768524328455057225592269152607918368443180179883819083125037803504223241161619941657788264603499216643258682714834751452656423303096296762626403719066678550827657157690111814343414082305457592106821094553116658166950517098515417534899855377236452779505629820971282021548036 rfl rfl rfl rfl
def R_pk_57 : Nat := 56071252662734472140444629212909376754537051832092578651173554880388755492344355492598400700824258767572217671079045865114889530443482109848372094439440
theorem realized_r_57 : RealizedHEC7Vector (rayOf R_pk_57) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_57 846599428 1411413553 8465298468501132785599968558662852232164613728399939879314047617930940896701406689470904087920836054534819472480381792958496996931716881597757116716289138895195096222875201895248650688247950455672700839137173531015643674025464557827830601627516833072253039920854064744981306684221704519425007385242304516 rfl rfl rfl rfl
def R_pk_58 : Nat := 204640190025654518034541556493245190444116243242482591024666989973479360126315318304359398820338644171780952298041840866872289176981305748899478175760
theorem realized_r_58 : RealizedHEC7Vector (rayOf R_pk_58) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_58 1931568388 1931502913 346927593420539533619577912534924112770652675606003169417925847631973250782341925516717460967824430273221119200431167365551365316822329058354541893085667226880945420374949561016382764578209103769637177751805693614094615927557426035512379385539137003654561845180103549638348220507042224764394275883735908356 rfl rfl rfl rfl
def R_pk_59 : Nat := 56070506369677179736046122422163838685590506136639216017527515990257890531540130192558029924251522218440219386062852206097586537223681755443424692076560
theorem realized_r_59 : RealizedHEC7Vector (rayOf R_pk_59) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_59 924935428 1663071553 8465298474861864218618548869815948064793756656510940922933663417085511142882948267794224127950292973522449487573596586295628440854449785547493441494135687203256787259270583877467897345550767925379372450555451125307411235973343594732313376505044134690498134711264820856379293219654419317376221106355372036 rfl rfl rfl rfl
def R_pk_60 : Nat := 56070503443037739373675932198837713542467426921210910382127896227600058392587401374409071955287977868726185893887735960977206840443223440454942613110800
theorem realized_r_60 : RealizedHEC7Vector (rayOf R_pk_60) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_60 846292228 1394636353 8465298474862873772241917340195031772629915327685288533085526927163369160921390171312243069064381571127624567706542428429072639367489475411895992013380659533763393773007869004656634171004010602823082107081652317815499449765001781821577861859167568907546166378201381528393966906951191214634278692986355716 rfl rfl rfl rfl
def R_pk_61 : Nat := 56070456616806693575752888625581128808030650000279891643578708879810027944907460789308435517518404342650637783266804458078872114971211985446772145127440
theorem realized_r_61 : RealizedHEC7Vector (rayOf R_pk_61) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_61 840393988 1126200913 8465298475131259720115873809274556329289931529397831517455757189005603402509055721664130044274946764301253649627235577017220294551418072941662743937527687449062433244192285108621291716836812883556443288532159354474955429457585894505060220554649137727307217881925769920024429425084972407448518291003604996 rfl rfl rfl rfl
def R_pk_62 : Nat := 13638920229274292273755642712474632504550931472191311506026546520386233714473855388652419798759212453704302652041983904601707216933114028099525218560
theorem realized_r_62 : RealizedHEC7Vector (rayOf R_pk_62) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_62 1982992468 1980781618 346927384962201723170292960528408644175199969026315458724155871787153056816516936087151393715732291959080466076232070642473596711457444710011712625744165222656648096746872394271614965696487322565683536595862294098667439487715320443784044308191475389183252199662021956903157524323235865490388117184443319556 rfl rfl rfl rfl
def R_pk_63 : Nat := 13635993589833929570845056087009987422060147765662630805928639920296450973025240991417169781424552318073848269740650399602664300006855533473428476160
theorem realized_r_63 : RealizedHEC7Vector (rayOf R_pk_63) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_63 1935806548 1964008498 346927384962201694048553824899367194069973734886316506641223138951663373290833519264987211920571448504290988008951317961421395699615993965317925970760001615402603150198762355688504222965965324041687176713623982391992122846075852979634166262763097743313055979932997794929072968764325829029585340212143195396 rfl rfl rfl rfl
def R_pk_64 : Nat := 55879502173241359153614282174240868437816948246490544441380627225427000702435179786933138532768722492458839257668274454733394930700725294057401270472960
theorem realized_r_64 : RealizedHEC7Vector (rayOf R_pk_64) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_64 929173588 1695577138 8465882160765433695559502252471863188741796203455336387205298626352336354891659678250491773414431843243320933899972249332640149713970772905259016783289749009787381641188693351504917405178602814847223134151195045019147241016576664416157255666663432138222119738087443042124102212023647870149723016912700676 rfl rfl rfl rfl
def R_pk_65 : Nat := 13589167358788126324275670118158110569717082539332311759633279579946990095646479290186767864270382291702712498255632399669362896925385803753673724160
theorem realized_r_65 : RealizedHEC7Vector (rayOf R_pk_65) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_65 1931874388 1947231538 346927384962191753828262196838504409569256975383062402219368735698714361411042765231345752375845592825278360782267086358103548945666961668165554790876159371513478195257920755352818618463206789392307378440634034821638779213417209857393598767756855021671380488065319596473154880311585934396899509784440472836 rfl rfl rfl rfl
def R_pk_66 : Nat := 55879455347010313350367794038661140570419972834653447329240465709730846101232182494192305190545804372549172775716350932236431231418221877043807097196800
theorem realized_r_66 : RealizedHEC7Vector (rayOf R_pk_66) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_66 925241428 1678800178 8465882160780344025996944312865627914476372052751726780275538870638896762911121851313379088562721291435101771759373040429172051308390263164910873087405111509048333405508752964031461175332171602677451652582021605227691894365726425901947501866862275948409096722490255395313405418221788947411239100525577476 rfl rfl rfl rfl
def R_pk_67 : Nat := 55879452420370872987664888530184996175928442529283745723972001168421018497220382721605094756759359465545836362197772192200367788633831746843938849296640
theorem realized_r_67 : RealizedHEC7Vector (rayOf R_pk_67) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_67 846598228 1410364978 8465882160781353579620312783244711622311432920761501001992982920759571145873351288333017936894189403421169393718597649723267405418173788549259756690159235698934804168907436354597776125793435726944310761786641955788470867990947232149342111336084222384544499098436200052221035822345924683207540306788484356 rfl rfl rfl rfl
def R_pk_68 : Nat := 12839947662055274379165652572753123508426605175808837584032909926517743417929202899359092089401152624293438762490768046383842400812845873622934421760
theorem realized_r_68 : RealizedHEC7Vector (rayOf R_pk_68) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_68 1931567188 1930454338 346927384959010883334941212277088418883846928165513171918949625081535897266322981741796045330862328831256203234884076566147386972626238197801207913972719327332252641836579137129115619538975567362925104821415778084135444943361848417657242865122429860285660805461193241037331114819243196854564808925340763396 rfl rfl rfl rfl
def R_pk_69 : Nat := 55878706127313580498423983711351802153149560421245261987007270454320173805295291237250587804126243685915949309922299486125317199486752754843800665391360
theorem realized_r_69 : RealizedHEC7Vector (rayOf R_pk_69) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_69 924934228 1662022978 8465882167142085012638893094397807461108441782906925582545069953870306553045066975235533660516125831082675669852698998910076145326687884620077933300312317428154623045804461581599406629302608021328433870700333470434912992773002774400541949908926224608946926233682816899226330847838729620557653698456585476 rfl rfl rfl rfl
def R_pk_70 : Nat := 55878703200674140135721078201641019535697726945375446072770129264597493602530234450713896846930769614196958973773194361252278360663689322615852454969600
theorem realized_r_70 : RealizedHEC7Vector (rayOf R_pk_70) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_70 846291028 1393587778 8465882167143094566262261564776891168943502650916699804252937814506341237524215445385412399844350709380260519406145445101969714174384341085034400946809536041425361563982617991569795175386157553104833021223199220650772781342840859947473403308049548379326859174283713275733556533287655703879172900123575556 rfl rfl rfl rfl
def R_pk_71 : Nat := 55878656374443094332474590046229915212000881857380262872820599083769894133853046371409532597450320536042101359568440782311397362509995991776223883690240
theorem realized_r_71 : RealizedHEC7Vector (rayOf R_pk_71) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_71 840392788 1125152338 8465882167411480514136218033856415725338540534505928915055303891076474853116417750919179203561507217889737591425514017618777554255463945580140615963675532922887155324945815238422491876747999054403475390180969704696670969828386919657139057684106807859548990446037428651119106569807581579946805188678911236 rfl rfl rfl rfl
def R_pk_72 : Nat := 852432514329643267756705793000262356458275870926172303836694429678861686318904923185229267401063739487045847281156932242219657716428316895402332160
theorem realized_r_72 : RealizedHEC7Vector (rayOf R_pk_72) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_72 1931544148 1913677123 346927383981847467786733134938574086150549744946914578397836716620280706073139957002314141648511752691747123704656345468966936072715698362284726400875349696653514824435712454760566203571713808788774959813084360800107390293279195800192942014905345468929861680966483062938389428242510035318313572309177599236 rfl rfl rfl rfl
def R_pk_73 : Nat := 55866718612165854867312666803394583958310103998061792871458918801428584702364951233988888618883191487827244039383605593983419150930037284969655223521280
theorem realized_r_73 : RealizedHEC7Vector (rayOf R_pk_73) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_73 924911188 1645245763 8465884610050623883149250292157246086986564727941130131260335989294901652984116345057588633067572691458391383790809990336969549992715906684178962818599519295088379237530897739681641536260226276769117958144860154898392494696491462591441693792407623256269447701290656268787878873509016444341451115500799236 rfl rfl rfl rfl
def R_pk_74 : Nat := 55866715685526414504609756218013440973230742292074987239405683242444585577974824394434855308144760730954056950162266146372940409118754315185682265477120
theorem realized_r_74 : RealizedHEC7Vector (rayOf R_pk_74) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_74 846267988 1376810563 8465884610051633436772618762536329794821625595950634144925838694012573331056292103927302169337184804686800922936058229970923498779405077865957861300705815354679294361969318842931446948936520686522080318243977480005265395728641176504739642766941426236199641367552881288865140544175965806445935788783174916 rfl rfl rfl rfl
def R_pk_75 : Nat := 55866668859295368701363186851876570767493445522207968554398643153435883363296515466853013401977004690332051286801763403633020963153548383449657732239360
theorem realized_r_75 : RealizedHEC7Vector (rayOf R_pk_75) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_75 840369748 1108375123 8465884610320019384646575231615854351216663479474429091955453499541287016743751353501391378822500644701384525788629998860802913092690561825203667093701512805630510241121689566559217711567101976680960761765488958793076661718287660490589254262789745323604060461016575478650326420806569090979014371701032196 rfl rfl rfl rfl
def R_pk_76 : Nat := 55865919639598635849418076835730422433120498638077907963720876318650353728539156139604930319399035180675716458713928442094974224834598919151350950461440
theorem realized_r_76 : RealizedHEC7Vector (rayOf R_pk_76) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_76 839939668 839939668 8465884682207692533700413617245709048846628358736710806143911086010717403490637379679558445458287018684564955281933888812215688869590299332053606352017817548927484725215409783111392229075442352468508749771002575034469726924550233163371047521258267037542879905124369065348957539722316115006244984262624516 rfl rfl rfl rfl
def R_pk_77 : Nat := 3491569640089495126903939882295535285217588608762840540471269728640439039925562682709486053265181930706769104939230257054935499521848823736922638651665
theorem realized_r_77 : RealizedHEC7Vector (rayOf R_pk_77) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_77 1984246288 1984246288 346970412401425738461332120353841997126354658554033569893545558035375761372678220057587914739318726153993407235248094971755359781509675703317461880748560263625464932710192110945728851280504197283639798672619677047763133542025009989734546408411740129327723901359535858336406725248533130180195542869022474496 rfl rfl rfl rfl
def R_pk_78 : Nat := 3491563786810614401498118709044605995341200358513451987302735074579035949909657143521506531927498638122816488050246797341370495697731978953876408635665
theorem realized_r_78 : RealizedHEC7Vector (rayOf R_pk_78) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_78 1952789008 1967534608 346970412401425719046839363267837355100865547522758661932185426148497778739207984859205900110234264622941306962507674252649697795942174220107394104127070611038613751460919294991418626622840632248360847209360090546420667917614841017507903758336913889803050166352775406245569620655807141521125588007437598976 rfl rfl rfl rfl
def R_pk_79 : Nat := 3490820420392762274958829864750130298156298132541586884807388394715365783341755870958788053297729377961256335020243429181548393002354285756865321173265
theorem realized_r_79 : RealizedHEC7Vector (rayOf R_pk_79) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_79 1984123408 1983201808 346970412400153390264003731953622214671974112921665414252995840490022567834204001706881705212480229779865860229867880241746070773614048926305169949839137945019510610853085108487222269282212115897930345476319835567864256834372564306460475753121223869402115736110845627450713920498619748812417551248683827456 rfl rfl rfl rfl
def R_pk_80 : Nat := 59356636847173429191272513525292541764095506762596538418499582323813005654762144030636199488517859745150612750111663317049837102040137255620003005202705
theorem realized_r_80 : RealizedHEC7Vector (rayOf R_pk_80) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_80 927355408 1681224208 8326210816842617834179494724279478711817095397627858700480974506184210307709436611560935610166973402740338640235476720061484084459488470225632826086258364896216524595049916607724638934037087995612809529988233256544626525933651001119703709255557368675979882415818581370281380965313650376159117266290606336 rfl rfl rfl rfl
def R_pk_81 : Nat := 59356630993894897348787079683553414242194147723423166202655060476812378441111868043151362022520807852243866011183427125795506371658862224697590590472465
theorem realized_r_81 : RealizedHEC7Vector (rayOf R_pk_81) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_81 880169488 1412854288 8326210816843588558817349023787351579428257019483886879378786206813873522184941025066183147524455595094235350797788951961883225074441333711299663806354027349861118734090770887197041864689113098197170643079225136721390094831933611121867721951052811269019506223630407805248946235235804057700503712681820416 rfl rfl rfl rfl
def R_pk_82 : Nat := 3504400027396045216453597618558395626577890525736789126617892982265266696324598271600781673576612493199554868655726868405631069049452347372576077582865
theorem realized_r_82 : RealizedHEC7Vector (rayOf R_pk_82) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_82 1985160208 1985102608 346970412075070910901673402706061976840350916099827672121791338073384507420770244502792320847559354373022361004003453913664614371189183815302715606939229097965173667939864820638826766271170328673896441573522005099484664021226380749897705061234710971705779474270428280012064172846258592542992601361307402496 rfl rfl rfl rfl
def R_pk_83 : Nat := 3503554228597780395312438242449822240730695750726118061967941686277939277960111902387001075126102891278424451812756198596943060404379320578496382632465
theorem realized_r_83 : RealizedHEC7Vector (rayOf R_pk_83) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_83 1931891728 1949459728 346970412073147449153504242425160264544909159083790464306989737179672278999465014296231397950366924683076092152924681272046497091254485808997487875576154524290066036788363215883442597580120168482460034720776679104300707028773682265670420442366333469475916518050614532713682315306762346779280848639372820736 rfl rfl rfl rfl
def R_pk_84 : Nat := 3478832905245036643847420917970377437004334499175120463469543311796230818814506368696170794454744720404402763530370811817495687651502630689549913755665
theorem realized_r_84 : RealizedHEC7Vector (rayOf R_pk_84) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_84 1984111888 1982153488 346970411911571682489902586269225752189844590459852243664023940973153291461064998287959272519715172342457552375164037467944346848256286469330019013347475364014999053205702990506353647327554503045744901559151982843152775852309581625945098334105577500585710164759546825658129604016933693736528327066004029696 rfl rfl rfl rfl
def R_pk_85 : Nat := 3478827051966155918441599744719448147127941845412588726750317874885973164551914036341748515209310442554050098650718830250163401521934194612368117403665
theorem realized_r_85 : RealizedHEC7Vector (rayOf R_pk_85) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_85 1952654608 1965441808 346970411911571663075409829183221110164355479428577335702663809086275308827594763089577257890630710811405452102423616748838684862688784986119951236725985711428147871956430174552043422669890938010465950095892396341810310227899412653718455684030751261061036429752786373567292499424207705077458372204419154176 rfl rfl rfl rfl
def R_pk_86 : Nat := 115210559386779323252554159187546478446741805025440141528326797927914750803749081143139018267833529986544292104102028381312336603848424373347246497927185
theorem realized_r_86 : RealizedHEC7Vector (rayOf R_pk_86) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_86 1197679888 1697071888 11080030935051333908536793688051004314550614065843503045704749264593054014855975809821961007922407513641545003536461340352664658003390685902430109591165295103020598823664975023980630844456345347868576370458777275929957281458986972826439614172887598108470356895618469606054559741617945206583482255870853376 rfl rfl rfl rfl
def R_pk_87 : Nat := 59344649332025703560161109992561174477139754437250821153927756439836639268427469658032219288517214579832153512809692172066387248773682954739931511001105
theorem realized_r_87 : RealizedHEC7Vector (rayOf R_pk_87) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_87 927343888 1680175888 8326211631145464124348070864940249515366299500645400541725638258505344718472567051462892967940389557275582877478277911743500009641420402907268933052737066389258326391836894484999170098417479471202975274734513297718364096583927727606648455696146114937370180567114475267756584319963920986925280917161574656 rfl rfl rfl rfl
def R_pk_88 : Nat := 59344643478747171717675671075151686587610867167960459220267140223574465532221522060845762957116904622466791399530440731078908879541967456431449573429265
theorem realized_r_88 : RealizedHEC7Vector (rayOf R_pk_88) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_88 880157968 1411805968 8326211631146434848985925164448122382977461122501348388502746804672791904016268767019994716447858794399235866539854604184517780121688623548915043281140966205225298344007175125525045003756376269491725818147637128795136692985049761991646632072562421921822643440038260999898905468643639288451828013649428736 rfl rfl rfl rfl
def R_pk_89 : Nat := 3479579198302329133089620348890317700486949973385296358967500337955986364479658807446344478427187288651401065774049625252157001801711477265857281794065
theorem realized_r_89 : RealizedHEC7Vector (rayOf R_pk_89) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_89 1931887888 1948476688 346970411910286879895470527197028110384199318263187332723593859324525948360819828142398951311762797760258590006920783084099899631009530806902310762091399324930184534242193508939155936799668995238387716963209261226491005455930628401855715924573813072874361954005932896511639980925233279354229304206976942336 rfl rfl rfl rfl
def R_pk_90 : Nat := 3478033932677817625952830927830655928008210174025469799537830112361121736212904086542909363342361416443182999602460016921126841816031968694869176680465
theorem realized_r_90 : RealizedHEC7Vector (rayOf R_pk_90) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_90 1933731088 1931830288 346970411909019501808287952813996686455031196637201223834516035421379517815195944712620638782212942960280429768021782392705300156833989587860472013566574264547423140946011186538295746138485263137953045279554634921679849511922758079301808642988332941081141415227704642722461126349472875800609397380649124096 rfl rfl rfl rfl
def R_pk_91 : Nat := 115209760414307349271923924724895703428159343100420339611870988902013511016199088950944411127274554950102100209307171756173158624230917819540712710012945
theorem realized_r_91 : RealizedHEC7Vector (rayOf R_pk_91) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_91 1131570448 1395090448 11080030939515453836869256879702511810173977897622936821701072383068836663429893446762630022062561063937227804283038689885063020137861071261167185415761524576630456919781252547724921403069513871984706042022042896901834659883394712503297199407892700539435845181012261818899208985032568853109175184775250176 rfl rfl rfl rfl
def R_pk_92 : Nat := 3695401297192425442214383532339166179574243409284717321433122767535899610120261217009992907777521536983426832683044402795251153072074218145682859032865
theorem realized_r_92 : RealizedHEC7Vector (rayOf R_pk_92) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_92 1935823168 1966171168 346970286996240199203902575254042990296871069860625013682136605380074104645890150932049338467875049293654649464093883448673959547813507944744796575843856118370581505814544504735336806571852440233964344432847060093538224251253804325495170799013445350101127572573485237906075214577892182472078221412113908736 rfl rfl rfl rfl
def R_pk_93 : Nat := 59561267452455288657559728219979877680427830764990622019176413557567102621274295690013865218963263225540338062096717278595029102154673670703244126519585
theorem realized_r_93 : RealizedHEC7Vector (rayOf R_pk_93) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_93 929190208 1697739808 8326545009270461603874105634709945173896722143560208444204614966442949442821519024493239646716205893950938943849811238158499286111305122529585818150872536715010550226385724561958168068963705411548223782162487134637662602006886712193946241863555911466034607284610394410863015521448089033892824544597574656 rfl rfl rfl rfl
def R_pk_94 : Nat := 115018709414415538208481145607471717992738119785672741007626787543808076044203069196790773814913181727486771231713986164619342674151880083574891481141505
theorem realized_r_94 : RealizedHEC7Vector (rayOf R_pk_94) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_94 1131815248 1410818848 11080447858119535712530881497246577510832338189733364962072036135011978834922675598444024652427481539225748203948805102107941311338916081128527818883872945753202079525463217863042079934847252912714556422764931842711471557885500849408334429039556769660510793679124137011757643431660379973743056502642509056 rfl rfl rfl rfl
def R_pk_95 : Nat := 3287825782169775692680813830938677589206413322330291526594129870279444093496580210784475651505941086048774291414251683968832109857977350655056103416065
theorem realized_r_95 : RealizedHEC7Vector (rayOf R_pk_95) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_95 1935819088 1964205088 346970245141073899889237761624079505707475675302349562502414921172552343233156602563012017839733679692348622179150513308948647383801337025450041737115567603860597453282631394991461857489815248165496628522526063684457156798906245615603646430405967430606720329844504101781042508358343591433257861851193083136 rfl rfl rfl rfl
def R_pk_96 : Nat := 3491622709818013703916718519732065245406417899865326740401077161831655847498205557433284482113099840941980525950904910516618884737109142158267496075537
theorem realized_r_96 : RealizedHEC7Vector (rayOf R_pk_96) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_96 1985229328 1985229328 346970412401428223516405027362436176388960870557221788947642437855439803258058225471620931125746811612274614261725538085605251374605824182049734182707111696350760804008524556447178610003870852434394710097530946651948826369243859928805949294055545841913043574453640016829540625285792411882332225797439488256 rfl rfl rfl rfl
def R_pk_97 : Nat := 3491613929899692615807986759855671310447538865913609027924031803449133739411557118080789026986658648191685078154553239370884039155863281144813565579537
theorem realized_r_97 : RealizedHEC7Vector (rayOf R_pk_97) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_97 1969500688 1969500688 346970412401428213809158648819433855376216315041584334966962371912000811941323107872429923811204580846748564125355327726052420381822073440444700294396366870057335213383888148470023497675039069916755234365901153401277593557038775442692627969018132722150706706950259790784122072989429417552797248366647050496 rfl rfl rfl rfl
def R_pk_98 : Nat := 171089212442840092435952554169047273179872482086528945686062578333308041013460601352969613302034724006649875303560315582758504233708877276830898147365137
theorem realized_r_98 : RealizedHEC7Vector (rayOf R_pk_98) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_98 1466184208 1702113808 13833849096390988056277617322323889015061310982111230972140332729722222534874191584400669561533953632415805461601581968560370734769235597356980281094058758720905594697674504197906514471165815600330652506278757365196781445322445436529722686558186837410203678519446471573275603438748488218248553936336322816 rfl rfl rfl rfl
def R_pk_99 : Nat := 59357579615286235903243913012838414309260938374792042090459223906711112119090378506763210375166104670669752017433212153861335596087591751699413839581457
theorem realized_r_99 : RealizedHEC7Vector (rayOf R_pk_99) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_99 1197814288 1699164688 11080029955979396064341919718928405668720750693672487759731803761047677735572148325500297690568026703440714089340214211497308087870032208159288273954825166470855757260719556906249134415628616375109192021503942056794206887680009196455297399039589908422930045642325520432814955510891219322109777133812449536 rfl rfl rfl rfl
def R_pk_100 : Nat := 59357439136598680620230402178952366034629327616639782450957012215868128115310103975816942407580706789416622714460960451866203161770464790968403055612177
theorem realized_r_100 : RealizedHEC7Vector (rayOf R_pk_100) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_100 1196831248 1683436048 11080029955981881119414826727522584931326962696860706813828683581059829249846673916538613081920614092277612345606799114957890919462875764594401610380284598765896294605329301927141930935670099643072772070024815207098228854836380070034797061784976945401426710621444671412127721330165251393769346533905531136 rfl rfl rfl rfl
def R_pk_101 : Nat := 59357430356680708415042057751827253809127193917869800233220161960281655090959864378543959007750385805862464208328734418522824195263797394336149068058897
theorem realized_r_101 : RealizedHEC7Vector (rayOf R_pk_101) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_101 1165373968 1416049168 11080029955982813015067166855021173747959902256166919070008407947844419181816767596904322779655798643048613345040957101603049667430932292037359192577033552291932397092085322256851673186254847217203296375864349830777733372398534344778652087212739061807964587746358738111820803031309430802457409917443768576 rfl rfl rfl rfl
def R_pk_102 : Nat := 3490823737250794686022128529592343736410293574715676076469363962458711220879031559651890853127769490325860758386264635335227270626783212363255594942737
theorem realized_r_102 : RealizedHEC7Vector (rayOf R_pk_102) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_102 1951621648 1935032848 346970412399514711695773873658913502156688517071018209417264189358059699879673706447499088894155713141066453474291941264866738725358605099217582693110649757842366317415820169344725586461383898478572171756257644687999604613888650074095930893709784555358927255637885357207984581458097928771934866524191457536 rfl rfl rfl rfl
def R_pk_103 : Nat := 59356689916901947768285292162723908485392360521143047573014666937851204813286311322929848545868180120790988781027973975413762406857263840709284077830417
theorem realized_r_103 : RealizedHEC7Vector (rayOf R_pk_103) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_103 1196646928 1666662928 11080029958526577514071603527962149840088053961597018094926790636932161124402982811850377346862488535077528083633212481584143840086944967064283086796129625866180562326728767375379393383947283432717609264355190897709448793932576162063556907587921218025923145643726828573034221464330552613502571474445271296 rfl rfl rfl rfl
def R_pk_104 : Nat := 171088413470368118455323705702782902548112526705220577598679715133863455912468638425000280162758730083869010218333589366026706493605267612300528056336657
theorem realized_r_104 : RealizedHEC7Vector (rayOf R_pk_104) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_104 1416847888 1400259088 13833849098941576749486169724448080252923210296892738636928810879582979785515365617141570594054951271505299916060307207882250370841158794261048425089773528408129252321187585477121429971269144404480919050681041362738666563591802292220336437190700710341325711485195101505858808067683103304546503683607757056 rfl rfl rfl rfl
def R_pk_105 : Nat := 171088366644142654778803333621003181566268239343945168727608353525575371423539454127768365094987708789265868615705849654384369103215121101929228406882577
theorem realized_r_105 : RealizedHEC7Vector (rayOf R_pk_105) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_105 1412915728 1131827728 13833849099182627091558149372680996573561949482471295272143595897322320631323435500696959010435152250651722256073165058520827491351922457616023322569916734690547312805653969965744032351386164740555604851596790678479042389432660898503493468539343869849672738438029566188039235131440892848638266541351239936 rfl rfl rfl rfl
def R_pk_106 : Nat := 3478830368824188329504898409561661585381937287586677918412293442629319550426344053351911619368298685422107791459458873417579686838089364953897226014737
theorem realized_r_106 : RealizedHEC7Vector (rayOf R_pk_106) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_106 1967334928 1919238928 346970411748072444370885391289387206526593709304239361225576477929483084184624634473935216877328759546366693609954410662671248332539638381752288531444976803771398847846904752396725416055106894899953885813152167336149654871187698015879170281939030909703303987745285145258776482891245800600529075339908219136 rfl rfl rfl rfl
def R_pk_107 : Nat := 171076428883288508745880626899568641026113892830227975004928892665684944259494033390003352576833778175917912176690566840408953002632973438049501517516817
theorem realized_r_107 : RealizedHEC7Vector (rayOf R_pk_107) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_107 1464018448 1651852048 13833850238964639367316214736876891574003711997445893712699747316561247370951617045765567420590103969327838151370199838962480285414402469731055052699695711474799978130094145861648183521825487225747294126537297979709302895773730832586825025533427799998027375026787837676978616635628415085493863205919129856 rfl rfl rfl rfl
def R_pk_108 : Nat := 171076425956649417266098098568789459499900320384603420497126496829276277357841490019902158477198177504367851927234118674803151668883856852468350884843537
theorem realized_r_108 : RealizedHEC7Vector (rayOf R_pk_108) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_108 1416832528 1383482128 13833850238965561555722176321373159377892096041114557050235527769797296229749845994452082927732218895398786866223018085375854263881032955201287113574782764053733518384361341748640308161000604023557794988201706652521096306619922892536934330466741437415508544826222565842890045704874254823794057720117985536 rfl rfl rfl rfl
def R_pk_109 : Nat := 171076379130423953589577645276283972636015651780532419800132892301472890706964516603565743948675702828915875700111876444138070751913313067977483557539857
theorem realized_r_109 : RealizedHEC7Vector (rayOf R_pk_109) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_109 1412900368 1115050768 13833850239206611897794155969606075698530835226666940019941212279120069103596018655629788867890017006800345764541678352157810424145454847709456839024187236213437850384200473177367758686262946924271567582922238028363764523870632409724459979567295606155428665925984298334848458378358164475893072889060393216 rfl rfl rfl rfl
def R_pk_110 : Nat := 171075629910816534765250392438239957771284755549138647017670094445972410093028525456244498908422235161980011851836209675797440477508957959601692070707217
theorem realized_r_110 : RealizedHEC7Vector (rayOf R_pk_110) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_110 1412593168 846615568 13833850302824021764213528517562327463618885176629212270561405927352658282460975396165479601197023552472499437647231938792960029973309205015117692171773935948926760365477725678905944319957301107708641064355511130348264836878344174380710552915964291479214948846608842501308949616806622573830505883945533696 rfl rfl rfl rfl
def R_pk_111 : Nat := 3900740563825734597884167055566750967786721830841304956503335851532184466761162970483727743466787766435715250124618635180853654988084416635066920210737
theorem realized_r_111 : RealizedHEC7Vector (rayOf R_pk_111) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_111 1949704528 1947620128 346970245142341287683666714550113250655555151942089106157182380016091262238574410112816405863945416164428215418759202628985351196022731641876937329005118357722163202613972326880204244010087078605595783394287825154577985136893374083013793128715386165825554221046573323614669862092532685245434174218111616256 rfl rfl rfl rfl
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
def R_pk_117 : Nat := 170871842177598602240611933698251686215276049974086867637503754397384882615229025294622767888327497911514362215137559797070092490877412366373539281965057
theorem realized_r_117 : RealizedHEC7Vector (rayOf R_pk_117) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_117 1412568928 561402928 13834325855686255222649844127036019062076622259154661969391462479188874665211137325420820413942108276727999655668213876351689403056196713740130477371020621499453517901174859763654689640156192068655878765276152597342919627877234531249920824138021909041632171760798186440721537109407814115459245528246519296 rfl rfl rfl rfl
def R_pk_118 : Nat := 218226430745002281655906639985938655931342542075286221817142872387575217485920748151113560918065676084318140076822637450917186652006372775190942781712
theorem realized_r_118 : RealizedHEC7Vector (rayOf R_pk_118) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_118 1967333638 1885684513 346906163904942427329870502774002758424756295807150797436367915922623272252580100875948676406948419258128076266106884942057957331105468495942490478695722849207002994180914008738963952702754926066437105232535919202363633544840387038961180201935423997228272068824463857449182994540331793534627615961067356166 rfl rfl rfl rfl
def R_pk_119 : Nat := 167815824969699576403223540199035789711772565507783539501864661581427376553391124686565308468951120940819513432886382920239412647857850010137565817016592
theorem realized_r_119 : RealizedHEC7Vector (rayOf R_pk_119) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_119 1464017158 1618297633 14005080538597981344546702976586379596642232164001427255673282404486659232619946647568214107097471313778533317117665542307802676436636084185786905192139883131088436494950367009769402694263440640019144168082585609251445992380294339212377979862351161895475246320623258914113321272645812839680896669742858246 rfl rfl rfl rfl
def R_pk_120 : Nat := 167815822043060136040853355053858984819240446770692060937890721714497739702122738715708567645748800392436246514371601765636627935843833680127025225994512
theorem realized_r_120 : RealizedHEC7Vector (rayOf R_pk_120) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_120 1416831238 1349927713 14005080538598903532952664559772138854814710058029431392323008975062646907243549549728154750120068180615483150697019003088389825126976978175839416361271743786150892087597705082853786118547972662253721668963767834833824592588869645143526227402374552007195447296754513400196890534214324762977478593042513926 rfl rfl rfl rfl
def R_pk_121 : Nat := 167815775216829090242930392730991524094259037503150275342152412698358833857392283687283405540158807687652963582316031711019812966634893984765918565110032
theorem realized_r_121 : RealizedHEC7Vector (rayOf R_pk_121) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_121 1412899078 1081496353 14005080538839953875024643863686178322092200751413458746053045326048290609023272440392007856048770680915629122547588667388519059527791714001880712959640570893476605306025156347195180606593842488830274564230321201357797299587553774030750681054738527142389564511392776571018791450039445060218278328416665606 rfl rfl rfl rfl
def R_pk_122 : Nat := 167815025997132357476162995407155927451980290656223944179774343029490046141800586746542199266825051551416192455107119759451437856416204302466297740984592
theorem realized_r_122 : RealizedHEC7Vector (rayOf R_pk_122) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_122 1412591878 813061153 14005080602457363741443928266009955626700636706276693306907310439975811738877087929381373970992378941341968792314626591467280748498731372373730239115975039689338739099706521836603074205594255365128806668876922426902619977118224371511211552061667866748773325087912787032621675985383693013910215282386862086 rfl rfl rfl rfl
def R_pk_123 : Nat := 167803038481984633207874286891839654243691661796891152660195818627578988813831552991143721489554771496317640201329578591016418126355256318005438378479632
theorem realized_r_123 : RealizedHEC7Vector (rayOf R_pk_123) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_123 1412568838 544625713 14005097539956566576916753367369842750645463004492904006123540887747672774995866422829368982444961130971129396826213928871361101910373834779174855572807726782635841463113779652226180164224881045995656609609864315264131077383250974801249275858161848968685480061319568869649976661602953567283021658311229446 rfl rfl rfl rfl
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

def pivCols_pk : Nat := 1355353173443078998110957138134516314019378400614147613076728266178648222389563691623256287995666145334729553085855622121632768822863675686371733721840269090858792997756114295998616723180431405735354490934091439195675135160308473511260094463049412441347766342650534724418941666295836422272324607852806400
def pivCols (c : Fin 126) : Fin 127 := f127 ((pivCols_pk >>> (8 * c.val)) % 256)
def Rp_0 : Nat := 18950406576456318424159128994736755575954362919191766933934944707136641045172782424173633531398683673404701553610658559266915967452496458881947450253104178479143792999892125677446602475052104953943883881094893868093681636411735287080423487939170382548360898808636745824468556481154250325085273072804270691750190740459467751350965969990628768071784297489126672081083799962625
def Rp_1 : Nat := 18931936429802626719003736590375580850948399542312420406314874794425388247483524831195113704637805128433105916284170732425690950820674250346561540690693193040141758331564599628535846250118663020499111751499811303964511954385531328382799283337301022497572260781220060538161103463437758152711088736885692067891856106159286664197064248712384607364839516179338008652144914202625
def Rp_2 : Nat := 18931918392550035223197920777480696891242115525527611931663298127036105314945043703382587485153646980472212638614530935884881745701924292276607093092835960379200317874544981918076947729991324431636505501014149987189072332700410435997184365818839135270960224010450889017751342710767270649883098984655050881546576674972890941938190917224979374378527541528400363477594177273857
def Rp_3 : Nat := 18931918374935530739315297910475916731125214857542470504795693948021374325999682732758160971278440882897564157986216475305608681474668492348872929389923062338209818992960447739287951322759412568399981912484542396646510443344307979665349260488947162972881757113768961009011452123453310850092959427847278429540327301833489917565482784205827412632167701786166595518556090138625
def Rp_4 : Nat := 18931918374918329074780256286582357375500100696733891265121018553304080653617697061017910335063032160636894161301010931191549891564252371354019181977155031464809093136938246528882787724583168575457317756536153589525968617193799298559810172215803742635755715279899322356505723091760944743254084816625428433957920957954598961589950160258812564102249250250036181110553185353729
def Rp_5 : Nat := 18931918374918312276279733784996523821441873046186226636957273753113927025096063544375241739480575655072679028139805962419390952820251296753364855856084422350523449527762857287438698118039472446078878059258089972119561668831935321621476462067621430363000927384678733634342834892354351850151793890821049248832732854743033722380820755352048604711566480994051316056286767874049
def Rp_6 : Nat := 19386302922190423032976687831470018207190950287264611694323024234617565892454616510933654343353573716820621639875294696316063228650559451652783481845457520864065248309245211195919874522121814403105093742474682144686276830770837759168112012665883707274721706508314633458069950332583829309292183497982571285591950908737071825083869267582399070876647758236980206270437460331724801
def Rp_7 : Nat := 18506256422320623477144502835014561541925957123941251659802979409966749625248592039820492308119470919016009664403007218930005882885502613257589498446363950884546011166921348220940733243238916892282709249394893246510354894424581955658692557201393101548630438572531673722937383756371762867003922548066643860514856756287572874574930000220765547361764674428091615121140352000
def Rp_8 : Nat := 18488219169729127671297400294618010587397783674095837755178049276184645408280773389660240886393317035995079575721967474613763673215172321166621868574243700007383231862681637416177697332744541677284924845546820589485731828162380155549107997927587415483091744136972099003716937235307260200765163303183316766024118035441500915407363200311277459334504483684237748617181398016
def Rp_9 : Nat := 18488201555224643788674502733543404580606252254711210751584565317367231490577530606212600026855478910719454144226682297132963338742593732878317181415235811601614726967828834207209169979750338894828035618452835671995476528068861500227362593274589973088426588331145403962475867477616778892026119022698699399347744934082123504741800099260282348319957227567617291360955008000
def Rp_10 : Nat := 18488201538022979253632878810143917660677744899809467951776368544464099709204805865806669742126120184667969531414449278877603500771160033231114266750820694921861393231739940858751540990267874331047639350973447754693800027132329213175295414125033066740004254184724517465807812854886881104243466753388281519835184401791743795887139864964419830376617309419976580558554661888
def Rp_11 : Nat := 18488201538006180753110377224281222849232502216845696718573430852303040074876575304192610005305043686404612260905162099229426958928360929610598451010124978073425352581444899561475586096162457535745337274514398813876870178801738379861879749690866162941127679994182208712485060125645593192693675891673559545817090663156626001093004857665001551819251415733949725936084583424
def Rp_12 : Nat := 19405216352363803339072214454877790449818028512576510826288818232552865152810538101318868030748409842138333363018665395067818797935987883231488134466887694607391388898354891183751363944249587493821677879670201470507727972673354396901876438864201206701245541895865899116343245272149972141400538312055490761496379008624444914829898538642235788854463255566651593822758887386776576
def Rp_13 : Nat := 18072516037422483864398928549818921678333712659574379605451686648868233937976955868627763538741595480422325945152494463881793594982784927149201712338193973624434395199374368399138782052555845578517869528092671175875333554144365519334594521892035692280534874659215730743115688341945399754355627765230767002053708369234467389754083303954151501405731295203092949577498624
def Rp_14 : Nat := 18054901532938601241501367475212914859662851962129838021872504858307584565564476954346181920111281733516848723738624554442319444856269303260953943142852846126681507343150015089915398845962519398570286067575316240886453428556268783662857197142736244951359239135336575109764432581532350970872362126260190433931701112304469428156358652239995628590977678759094500388241408
def Rp_15 : Nat := 18054884331274066199877444075725994931128993699729989836732279588991089587694063017686755860595532060478251491851183747882638563581201552473456938052255747877501818435029097325804740426336642811289771079175090446754380529703784176361020240711631122781837871776799955554213479216167224113725985760267504681136566215255700566590365966497199045762691774044076484403920896
def Rp_16 : Nat := 18054884314475565677375858213031183485886284853770614984988978587730103000083476331819666362438802328740557169654185327683440624190455970918972545469876134282969292118654767420713059129159169708935264314799028719730429205403551329471970734661609621228455364670345291033381578013677414362465390516043760914626086133480979438603948530379844510095631873042089187010936832
def Rp_17 : Nat := 19405234822510457030777401887879156518009694259192442843515203484385555690056190674056424166291248640732543178351151558545341515683438402550145197373187927261948389511112098265141779857700876118547413382180670155403044689919084408963613432569661868637753469355906121922052149803833097513694187401343220195405838885690333846172406113124464857212349417943337447367156728595480576
def Rp_18 : Nat := 17648941442795394398827078661932540701497766281481310560944616204286959791105672761771279343700985656311272420233884489240906932353207085260933875696112355004146828323315303171222627568528055578524128587403250728872915324179737861172149806444208949958875532583221569020509959713489074960305356641969385977285427033907372349209854214596688175736945416494153071591424
def Rp_19 : Nat := 17631739778260352774903679175012612167639503881609020754645011611433182986159985160681865339531071646703187036811879754323582487334459789874456578467320740007850443214442665643661998810840962137633730436111653852684143606494068222082962665470897264683609364472207003723067967100228698251687213321847333247632976377305641781684375518023792722158358301641459607011328
def Rp_20 : Nat := 17631722979759830273317816480201166924930657922234145471631047153833448379714142049531900044383778228663708287306962565157646524962743987861550633249885958726422348430825996773283020632923239495454121163866770536517837863378799420680298363500896589090233874181533115390323824277068388182193896389317622330103180931862910900117909000942914956642115058804023780966400
def Rp_21 : Nat := 19405234840547709622273207734981696914560676578153797039363584323925913702758697869379121462503482619717271850702710626657363414308503370391979006573395911641119643328348321003356594627080961383477495319850376526992735255478652792176241205260879618421016372577875861357735879724873600285015027145295823182230687456644318573515409690881655840662213861664945963855661739892801536
def Rp_22 : Nat := 17235294377729877342604569005793496778806412384259092355919020387939974109003093387100553387717401163603960894263939693412491694422803878242011759829893651787188040410931996269960908636347780792751938349939302807410543897941146310135877362038754787065704585988258633155648167900800953809211169671557441553591589670850048638323903923092240019694072457350820659200
def Rp_23 : Nat := 17218495877207375756741874194348254069960453009383809341932639701174434149666593848357563863926736403421264905389244256672509600490906258438835915592424391165215580103546243437678689975323314179074486651305936155203363189321901771245446083521907651882773473788340634129113724959212349858908106116497643467000819628988214693625312711726249480520876443667716374528
def Rp_24 : Nat := 19405234840565324126757090357879257989166683396824657736832809085588202817272809215422201831175553888271052249034608401617416166199353770458362699233744786007926003338287222338968351093926575581491612667217807011641574268798781610064470092843418029694227049943439039097169446383480965346830584286049269362380626765398649762206120058906611792836353204446814946705668503792254976
def Rp_25 : Nat := 16831342165751833342387274419720211698053137094003019878827178801320191432849700488064843739959158186462684504146033829821795993777750776165991999484328192733122555094507614064413905684699807498423951469858413981127528419834191300614044546135991510475303008854162358023491931188772063231202180787565698220686367769483783989509900714644124910301430185327591424
def Rp_26 : Nat := 19405234840565341328421625399503181388653603325358515999232681375394524871085352496001239402067783160335555307474989247326679416941116073852512352432152046084053131124829445064202829516787243064427744358710246997234678647244412811026818964836271950672316187159192373941844047347950934349831328207391461384845577012484219834592689112174667407815585715043439480399447889050337280
def Rp_27 : Nat := 19405234840565341345220125922004767251348414770601224845192056250677538857487448505782439978202678130379539681190614998834050710620960577132046099906959593212317051388842315640239427334380196854549947530318912033820628665330403234336008787561362414658960022757521204492869440736104623558415349106737269542388017968270829692749953540046094783062412048093355927211746110317002752
def Rp_28 : Nat := 18950424631340649698257400789417401106308646967823721596022113199655608393261864752406819936435030782784210683537292876896602083080848969703083612212150072530300762243224442494447030792688019563048289247994960548325503006622992543446609591703298593459901618577927553858284475788626172797359555148971815488446865633147838250213483809507997625145098648552155163725910057681921
def Rp_29 : Nat := 18950424631340632899756878287831538411497201725114875636647237916641621991165854971206243820109620032917947480901269233389022864054246626798278816528280573687997579190140079112599432894509646635925492885461409956681279250164204955005015348066722476881542181137922276631585010357760079537073859080040076712399273432577276086689367976640429287384926299297449699853547391157249
def Rp_30 : Nat := 18950406594088058202451553686877004555326328006469525747641273659297595690754669449648436191525449916475464122551456932878177047075923921975014848413610678152218215579239153389106389712131785865297617965995484412715906480260537360195661392420977808921268190455011605962304833571053148411848901580323638853889533206215089408948606734692533021112454638300164704294575978578945
def Rp_31 : Nat := 18950406594088041403951031185291141860514882763760679788266398376283609288658659668447860075200039166592312004138919019564367508220871858172665215888293661101692449888534114348935155000652697224278080194260264530990342789825423275625036249875959922919308176538709331314403462846240326113240350449386475576665357522748551726077991723121499301352789569826398186658410316956673
def Rp_32 : Nat := 18950406576473553718568930789315929949319509335608828278416511997008481176643323406587539113660552845232568740245200419637535706897416643757131745258956553947007226366815791469174060987607160157961303012652097968089459800845518932705224729827845532166450484680682097231422558535436386285182584431589697331645069514417217552707007432800377034397371783220914072902345997419521
def Rp_33 : Nat := 19424185247141814882140162258375230879498029865014816663616259055904025637740647046820986648658365205639648130787520221882779467191649929097928279273490088150782490594111150333970099053533506901369943604657637734562822290356234441008715529887860725600088103405231791574167618437911715430116261164279092962197090053350182634053859470034725351025137135243003231240564476609561601
def Rp_34 : Nat := 19424185247141797680475627216751337320142404750880511445033656862118857494749026969003543543968865622463513552216378854723056991105174016217876786345887264778328384462792688060261002235567675482307479522667863604055991703016461634095965937128880550803176208647609275828360529605375074229247271424768658603764850206151647196177828976831531692179783403142781270966241975158703105
def Rp_35 : Nat := 18931936447451568161799162309434335850580509924395770921128311632929112257645377291149362187526416996967626104275383259797047854008867874002835558102568749972106527589238414284544414501255687727513729730073129350949628569793702666520349733214516189635427629746862086910987122682512508067801996239968525963291700569211199445388657916380802699135677690371516361201243422457857
def Rp_36 : Nat := 19424166776995143971971971301845390311863340559853110341366296383142094735600958455690289592355592581013817319489257148879909260166010594683755819271799148003125538367128425595356420756402413813535905161542851468506443482961621333493135960137724370835486894639424325006770961062227952632549094235806964299808012744358571754093422470491425595871911311795480206010762214404784129
def Rp_37 : Nat := 19424166758957891380476165486032495427903634275836325532891644806497715924794657618181412172578207939456166531542049033214367501349081627241813453782277393650695683510275844978415332587540177299998161306008639046323498646795049014780421108581146221110744416080054257908455666303254169175281086898575212826598239244415151829380778651139781194689772462693733894987032605015146497
def Rp_38 : Nat := 18931918374935547570657463662339128418933251310894809375178493872334776499732918943015610711796404475621742668471354198991872265437838086573408330509841852827585423715013558042095649344660339716205143939762933085004930506945414781469850677392778107393983047984198815562608518852411951118448677406993056482572563989086873481588414829562099796162793793127985282508863886589953
def Rp_39 : Nat := 19424166758940276892790783385667076481297575602818888056092940947118891347412803718583705068240946688882956061983353827488449715074723364749079352934314031734961233933570595389680577764870959313483856045760217745275900157609821421752958854088042546969598381001601927071458461641417009030543696418819263124538519619994684261913326486049676756860503085510668619296147468980322305
def Rp_40 : Nat := 19424166758940276875992282863165490647743517375168340391464777202318701193805691329308303639280720459431852429901058191316059604581583985692112861211736232872950361428070812904754699347826857264790297024239755421812362484503605721832423957201375316432879112361186609766325332674270891292318062765126257764328675811516867378480854192162556177369902121273658082453752868012818433
def Rp_41 : Nat := 19424166758940259674327747821541597088387892261007531812225102526923983900133330251101642725792586453275074631567508596678973262635858730334807103326240987568392491379107475657552414853830792780218678402484370329626485955112847934014654749594375103629510300270668638470723206861177727528608360090356083569625061453395278912018830550979544500592142505281626097984679493687574529
def Rp_42 : Nat := 18506274071262066272538901662093223502284612496638955334313697629851901723786905935674792690309423189979136842716420291211632014407530348475799031438293463772474979454073195949841138183312977087810019805121906663702017413082356024279264910083900745955567426342505176712913631593465071349550988066056681347086083126195066102546223246688704782403881315052911522977388954624
def Rp_43 : Nat := 18506274054060401737497277738693736582356078638376555462023891307798089180506326898103900461037358686920696461870711027960890265746893741200590536334596036740161791644247929666748405351316167005381554754620584104837822539343365735029899155750693637028271555009846933867976884402770000381123189638432990354956943343841558888021755441534078716475318273812310796612949509120
def Rp_44 : Nat := 18506274054043603236974776152831041770910835929530596087148608293811687084496545697527765566067314702546980836119203656667210421256937212865594234561057986394209764471340740694121564475490386722179929514769041387774340309425390502296649287063648175790539514590805606975217688905782901672685573362444415484892084361561737530504143801110554262077371554290958579342244840448
def Rp_45 : Nat := 19405253346839395388823362896780920082390157836317308863353525907269623738488714288555523426148406503976503573462104301243596182706615526605355731041331220749649437691618483294696337556458575193650898473141928026235670698357082456453862021312722740194509993295406821716877090113475648423683505243065945504499031897563015296129522767234414394171860040031462239723233079710450688
def Rp_46 : Nat := 18506256439555917854874380177619130575537407777679086237262229018683575069160283817735228389768804906522364564095750975209013385530537741834559362147668006076500785551385578637710201908114871137121333824469750955132666809440356007782471760552983128122233418459210801370141386319382824370689335340287423774975736109959173546123082274675377337592831948403493698264573674496
def Rp_47 : Nat := 18506256439539119354351878591756435764092165068833126862386946004697172973150502617159093494798760922148648938344243603915333541040581213487155056516526265417993167538265493496436231073930638557321511707895042674846296374999800085803522075881911195518631136686659108071014996058035717267558818252334485035854377091136736681986655234802965555131348578798338611507494913024
def Rp_48 : Nat := 19405253346821780884339480273883359007784151044785889478751205491868772245028258558943341432898036616061844949263093359504601544343687120256251197299703373107078994339470430181163183295074603170744159285728004381629633745851742043702512468015655889428176058953216961300201964581933037247251252077173517444844024320880123406275577754301811455574805763292571442706413058398356480
def Rp_49 : Nat := 18506256422337454819310254668356948844163631210570726990097139682643360429869923579588201265526696419090208557498534340664591792379944593506138494035382767224934104281254655112267726420028717332268548216234758409374245218375954926253203250179050507089264886701813877638877092199054979812902646087253008180778324400828014541839535957074191248109943804233752067356251653120
def Rp_50 : Nat := 19405253346821763682674945232259435608297231116278534577008429788338096126392525488927224661200555099251872283180264161093405733165916928184103780325854196300728528430046269733855937148099451999617072535424575431099875689093700494229764654874393642611776458493270487018907143692482456778628487896322851876477634943570354642516837881454479086227540576537548072636808043458200576
def Rp_51 : Nat := 19405253346821763665876444709757849745602419671035851613237196608940116950474000582867276937408623750062628661800925081116598958470021635950782925659871527370254615749722826044008619251102767720395033886288650323881590038871013236363659484261796435852387105700467526489248937936452013086318371768223070075407167761370264454401227065607782910455823585595828615132616734754735104
def Rp_52 : Nat := 18488219186964422049027277637222579593218446423483237856422688660670872561964961120439016155789820177850013005027638953310388334232125482698412059161171737579630238356583894607622750480711168174622558229698935718254086422777978561963096713206749096816869648919121363381373747937489596540531508199587396861693454089494983591344072053861356219369852086466647124430915896320
def Rp_53 : Nat := 18488219186947623548504776051359884781773203714637278481547405646684470465955179919862881260819776193476297379276131582016708489728845948963345279138058927742844831447585738186004199022327558296057002084049557739040876174261042336414761091408421324518975931150330218022407865042569834185720191165449443475784698739597352279340498569066881513596330666863532251622590645248
def Rp_54 : Nat := 19405253328784528292843674426780818611233196516612439633337324995167436233523251180674017287274438228125109852824026295258488456773450223750330999643247287969971980526250920520729054945014330157046785371500303133186618988032683899574154034302796762330571244159521677857458375244208742186100843733765941490320285032237041698087366214269893580247929971254195102572087380451263488
def Rp_55 : Nat := 18488219169745959013463152127960397861844669856374878609257599324630657922674600882291989031547711690417856998430422318765966727425451812015954939278540590993340448799497169321572593158378439351011788029304338673598322109746870715591995054273008544832815681066956021872644005013994211054480135702779480029231066259662816142351277719481596888962423479367543619769723782144
def Rp_56 : Nat := 19405253328784511091179139385156895211746276588105084731594525186970685779611159311723368764635293356826716945770186243351311447420457231265749552535286017331828377696329533651049089917554364483695104179369536268150418586241203514541830435378230238437979311263263572898419206811223743841108691586614111919431535077349639562242629669514518083918640782180895845803004598482371584
def Rp_57 : Nat := 19405253328784511074380638862655309349051465142862401767823291984032993640496021258667561883599301540499055762710502006821998175734593955783807951284249227009585822107035820390853632948178330265373897488133763547964899607321721858277086617537414588225111845932467413557450807949227874518023101223352289020794795389883655780478244629642954688319251313093127085445419042382808064
def Rp_58 : Nat := 18488201555241475130840254566885791855025998995677409384495937035516143811328557801923316960279157910019525100655462266014075877025385428335726852333835351162497858016976628196473274579016871894475534787569210310015115780591338382897653581364255860717235364715656897700483228463492806272466027474237418243169866835125898592593232882706552377747082929360767029004988318720
def Rp_59 : Nat := 19405253328766896586695256762259334137140269796573665346967521593486726984120307711511614703599210322756228714231112939950269102696342988757904907484818624491410425611051892813676457866602862753149240062084955095686167868214706404949408767882208366093701783391878542312336534845942091919428302864697184436754050485116393508468653558674598818548414729481543433824495349895529472
def Rp_60 : Nat := 19405253328766896569896756239757748274445458351330982383196288390549034823082082627522294329174829728734191033924707999474471873504208909256241102546178794542231369127142034990747974453178052405663715131968381400169740030506362314258873636415934818189095628021688489194834186681188626182852647956565941308580887986618372192779127621189165835962925116507331355320380249901892608
def Rp_61 : Nat := 19405253328766879368232221198133824874958538422823627481453488582352261919950322162262633260392626401940947854103230798148495983787910398528886611413163715977453105186261551628878173665336689958119006107794951325824334948536132377960864219292065620669554804641841046033151602518171112108721180737040292719438935047807445095094172935334253390019189193620920709249515872816464896
def Rp_62 : Nat := 18072533272716861594276271154387927471830491466011471170855970133626909392223564303473316991225968034680518864161430592640883712806838366154127639103480824283472061609871480461136843011311950549085976838867807105509553562273500829796803828608171959303880270165837482997228764856355581455453778540324175163611150667024925674175990464166356682367066582274330785798422528
def Rp_63 : Nat := 18072533255918361071774685291693116026587782620052096295572956147224813382442363727338422021181983660964893112654059298961039209527304618679320091975216914781707509271836328686965951514791731267410330427548220925394282641919706388885862733030677928683192110634941806034844554322616542194310073186968722611210909786820490530515367059869005040049549525222965041934893056
def Rp_64 : Nat := 19405234858637874601138486993779452543041530797189007465219421111709724726067823398649010372950309236776250167561967178977358446118001825141975529792441059218478482756721918787837024006815129034363078842146551382255704297100171492446493348085702493481093596776503663709490436560774197367396038821447767209533182068711924177471473482679712192677271422880166645467726068235370496
def Rp_65 : Nat := 18072516054253826030150761892206196098053924357652224005766634093412270101863326156446192749117480602524512266944796048219276906133154965480912831899100807526933174173245627830648995371256647362631880600083124816003170624262464290504521015341172697409790845699069429966063031503401027506400480031456012698173891496110302742983286713006129151497932599853282786622308352
def Rp_66 : Nat := 19405234858637857399473951952155529143554610868655149202819572926569521905971017924552688319582023035320833638954142707415758885565165922816038684907964836906768700147320278616313197401169995779827937673795331938451560991366304353661637095486782853084582603208665896334703261409210472326419733528578051714151141960225864777740384826262842089823315887788340488046441512794324992
def Rp_67 : Nat := 19405234858637857382675451429653943280859799423412440356860198074826220926654527612116856366738678541912940987514034657976626841856646550742455135026275085507435561273281140213219652829735588921851500304412074025175487865622752111117735604428012116037787161483361818440650490077653075248290669877893987526441491852948784819157063852052821467365200066416804256690574787395715072
def Rp_68 : Nat := 18054901549769943407253200817600189279383063660182999244104344978898158755820245787774121480563700204192614491984743296328426506066771272820563957532294458300262587275953829323704970368356769158849167507090817221432307283266800512454417422649217650418358985695338750276441012603457793761900352329216389179659063714065416128366114285029198747195675548632623641214844928
def Rp_69 : Nat := 19405234858620242894990069329257968068948604049984288505375031342990340137333434655171238791905217920458156936135023677886024112201912002760266716694069727511526431040402176172390337662603884653208017431062324809652608114106015510452896969886513987382412348297633993040233614853140607324685639951263323577956654676132324373064739515809847221639864852034637012959528506155335680
def Rp_70 : Nat := 19405234858620242878191568806756382206253792604741579659415656491247039136093857311801893345673484649355887787448194924500408110987121826666960950716773078881566500240611634789572606748583305674766708295107876458514099569938558422040289337266744679795220496695305616096659131094914478055793500906743094925723335202863541007614555103231323477610414905988534237636369355470012416
def Rp_71 : Nat := 19405234858620225676527033765132458806766872676207721397015808306106813866777383241396558746162139992405620986072733303520009670070980406098238355999175671197172936837911186101113365350674865128498972492950799027158051073836618818340038738963217567307926731605814575037109699215889506889582278024896269698980640098792274955015321922051471313051297917486050048864397070097711104
def Rp_72 : Nat := 17648958274137560150660421049206960421709464334618404563986966195651560497548491561887501578971531841055423872721397703361538224937463620355973153123204483036648283372935584413817157437648361123524150553871527073418823341056537969691106148185398036997596364351900968367572024097386160107188474880713660338609168808271488904416260740964711637386527610661190450020352
def Rp_73 : Nat := 19405234840582990303494263482155427672397621731022934309526674655241503330552987840012661774006967263419303871794496989865283472745583451584317337035002221149752523948456796701040654449538512835800469695603466463440600369112407740009532460802656166078094768004460172838076130711233191534369464402877720612617346078128968822255182184214821134067011147506615529550847840830357504
def Rp_74 : Nat := 19405234840582990286695762959653841809702810285780225463567299779958489366116797349647457170531173525178617161427323079927160974540825278919385436810177059156954771961927617209823769424920512633834738126907549110146657767897129163490102200972336112696323724997216317252934772885372427468341600283774686661289854564550636655546373508898122832041270176521451421740903509954396160
def Rp_75 : Nat := 19405234840582973085031227918029918410215890357246367201167427490152189761523964480307590820078165513739930119080850605450781335449447415180711845584690179265929515193410571067491817423764292218725695746507621858729719981843304539945486536224820248417577170106539048662856130699042243268772085313502559200943956181935573265074084897525484919911583355195588022258309501162618880
def Rp_76 : Nat := 19405234840565358580547345295132357335609883538575506503698202728489900668932898309393055731227258475027047311674948510312514898204766671236093248177439727268694090822658152015078819697316698818481563476091001645095382547720669062702029801668698556691039130487164309214968710938292728898642537441192854982784898677241238486294546673480269112552326809349813432501960758005858304
def Rp_77 : Nat := 18950424648972389476517753564321036527463055595287927759423957706958599215266600015858100682896825896804712023496841082548328288812533044180439997454587642807498497629419425767625323584125743946439131912420185071849193595910797212282776198769515904381455748057285787973226998308400959695264932877952816581277632324894451321970160859430912140823353232512804507067445563884545
def Rp_78 : Nat := 18950424648972355879516708561149354848969991498150831119703446692718624213537213194305187734999475933596730390740660523547165245738938464080176972580551103690297034005123105234442225988372753835774354546213561977069165254385516678495198305667568198444790841465964639621411139710522089958098844662175883267472071770503407952449511856207661580811265027674737400477501021488129
def Rp_79 : Nat := 18950424631357884992635130666759961921456236924427230290199196044669517585754408519351019309299896782253782896431733308244924845056700002487988716406438399957791777355194632160572297887882724926530819814887900424294079700044266312233879921231242951173990281008482267914728096849506340896170472208974751200624434768416195844732928164579737824377435507599499303850040429118465
def Rp_80 : Nat := 19424185265196681961304913301309686832590358330193789725513749277418486183530586035211380630502869340536608121818275067144223287417072376394548229958382818350587957300617084238979961186693951592573866905828643051400925166718373252470082449093835983362557665054185032998034127288083018640248058576411819639585589153816758896534436760391938839398144891469650184730950266394772481
def Rp_81 : Nat := 19424185265196681978103413823811272680714793166640405039713447739517570848304109304999675826696626243384012040074525209617012754234392016387006284419189646730061371005701824951290197913224034246891170595431574207084460075488005901255293427299596863214676796146265083974371271873050146894419925475691302967096515342310647306164174076421407455255922582016967161559886395322926081
def Rp_82 : Nat := 18950442703873888785276259831921835905559172383703870074596173306286013932544989615681928242699310108890078838183911903020592780119020053787102181024316485932188568099227106703335242849227541264180854869274003534060341941507310708700711322536499350345148001396232074771753919272593806559298769644991734484668097044641952734317098540938588107753043961573191453902427996029953
def Rp_83 : Nat := 18950442686224964173823031184928099630901051402417801883349073180859622521253074461049025801976859900537811205562741402697287571855181372016270639507731238388818296297521692519304993659171058023994709632300856432326219219457086009720552640453758645920250355225498036562488165553372898251936893016840212337871067097554788658906363850416355301944133095415921547167931222197249
def Rp_84 : Nat := 18950406594105293496829283564219565370473917963073034441818391848396657867523399148753487327292490594154088293513383049171626728364232984123726684310759896910294887100342543919265683085985381415365703544005553416411735976915807769558108993916371995533375053408038375310782222747703313692099234433279771589386022179239729377163110569528364529323655688715927411469554838144001
def Rp_85 : Nat := 18950406594105259899828238561047883691980853865935937802097845524587205186243745433141598430721273381788796101742898308372693588324281383929731139309596726303656452691056485315285425066956861764981394391994677275460921304506028332746610932249946338485618385937526663888599243335931774770003109553139511474595909742078193725436321610610038700441310735058133714284068468687873
def Rp_86 : Nat := 38772568867942472170739184440533886380007433065761886849667164954022097627878564969745197434679685684330553336405959422543446062959069822733808073137132109476651170181349211660881796961044420778151861583419549290294794541172853909174797589300936721799638619234748132763775154140467721285431580584013942515016443314459640105447078019707517767884040603892505455607432174322582529
def Rp_87 : Nat := 19424185247159429369809107501141614704926331749831146136377676642321555893719041857059897867742263086774525182170176116970829720720596839371788343837542516052292946370607647069296539712198153419396452375433126246054536577831288764215661147604914734032808328094198370302144781765729065348773774109228435847290068703549730409091689205574506460883558665461174333772186857762718721
def Rp_88 : Nat := 19424185247159429386607608023643200553050766586277761450577375116190497040090871700346122642558050223191137881266598837719872436032900477650059465422113601113185270669066838670811419820617584914197396521965003847973227369598854244061913690507609184064003761697980784517897974193803333835720281294382994607423962185660036178205922741781262621164558709927539134087900881743774721
def Rp_89 : Nat := 18950406611719781182211383914315575415892152078420016898895645703533898842259747674768522565592466674217435685444253760185930615920983233083561046418361399944068162058258601061177969492999327631321287110690913498349135413202892004158365857767544850925785550864766573845924269185742705831411206626116968044238109782602432017387910005089708596999551416802543930132584307098625
def Rp_90 : Nat := 18950406576473570549911096541149228582735725515645228613346465096771536055517144851489152652425151917691466145796164481752561583156631934626468007361415279150884572431425431713378805872866471748519700317565791163107074434109974990253496578990867342154575905784510619068615849598274982229567828598169220014050613193280720221630979353374961465350570970609731192111947180934145
def Rp_91 : Nat := 38772568867977735616633020814518854726147033496388628508881706358503494495883098763560089228169874072215668120775655751402720321921873092683860840508308384523071277491140204241247192588886945816249252312361124700277579512559773490776385727882600617796767053959008263178776936350202229860644006304210864282997363942831247407990228301889069921407206959471508254736571946225370113
def Rp_92 : Nat := 18968912832895857543497444914710227109497051653835135292792656144715834777290615472108167347060609094156396087555602690159136029902242250046256362115238130924907898522499505082412755192830281300700287682473768999742396280875430173387798916713058203392160042209025455204952194430353547596212169824803026643228841347471802432950858984221293244988824852635374194761359367866369
def Rp_93 : Nat := 19424148288793623184270690597517256675479483148644159255008583730294424055978643170066308631944100892388256384264121461521948074398152573520581411166701332661347031417272599544829521146144025394771214702899161483880402358932077909912565651420119661159658963118662195432895461642536913049839153143065241980593008731374910584900907637559650417628895082199360715991964213033568257
def Rp_94 : Nat := 38772605808235813991075566353593567515276811621753358332241070941075712486892614134226721872544833700650152939514963570524147376141669597533063985140061219480925169230158411546098908919595063674018998910386839729597955107243839128715845973217431392354096692582171363506341883659881572476702743679143546141794372027120381672375745606692580597987362610126544568902558004915732481
def Rp_95 : Nat := 18931936465083291141558992536872906711146374745302133516897202529783243782333544766756667644710299639887616490765243834723932416340509400030797642366764032090926132817141066955976550331593067830133891300021058537146355225617974036119390411986302706378859607608158500524113005557143055153868643061694690772765292500007295709195962364785209011388556555316293933527875818881025
def Rp_96 : Nat := 18950424648989574326131451061534877227198255187861215871247439117605763147097187712952253662595539755754229783131611345171380727268140418002637181657646489821926972905731989128217616569654083636890904486244871621921406026352881803663629903646025562304468411312907718070102563548699970694258359922860076136010624747383329315253275720864251175958430858757133409666703190656001
def Rp_97 : Nat := 18950424648989574326131451061534877227198255187861215871247439117605763147097187712952253681165099049872340296137068252573561769559796126809737468540482052785391890420361730640940402855294132534312109130549691238188261545984227512884359903716060824783300537380869813852297126827604461460941878756447069250454365090554908740147043950674466059603190539436910488730355106841601
def Rp_98 : Nat := 18950424648989574326099347793450598038154335972105758448831997702941861498939040741271098203484041044857816153443146298052318149442974914830190026248169673017846806112706848056690270103779196562872482343085797133331212274144511066746335995079684710744358839495332214528188200083703495201099766380179814953492442892280766015242355665049426391773915631170710842905636377723905
def Rp_99 : Nat := 19424185265214313701083173654038681382260582581568720721051816188343229981127307928232305483876699523848550295496995702644521592629064462202845817547900001193942996741280553852261588050424250112000043076535791276082047084893307974944336117808020766911612071638284299367109191445405785045349241984000045714933076522816642504512888709301725200569243050870468691061379468805276673
def Rp_100 : Nat := 19424185265214313701083173654038711222391877395968273764869110389030503125663968937476615429572914848974820724776252176975217603435050756612217285076417500441620364710637073557384741182956425154780604263490885932280314106688952963699571595420005287916314938199192861498734611399379090015967301853568126764272368961981683193669827906303731485624742952797170656378752940775572481
def Rp_101 : Nat := 19424185265214313701083173654038711251532630613560460828388463215398361790865610692637180922423227310234464384453573297125042202140313507216526360837533988666951950056504613043812630825781260685522029242837961171906074105160065362122488263742404018604405136228363197127980276298538007837117039945181969452483076191664907428170768515027334191665682619654336662045346515622298625
def Rp_102 : Nat := 18950424631357851379213264038464540439460062740433410042775512365980608418346551309662973905407027587855216116459846840651683940415101149973154954342550813491578621669275032651205850070718153410253108283452601259945054271974018935318782908798546852600427788452076348647752768125221539928813803587169902629933721016938135446206430015117998566881016043839608099460701016294401
def Rp_103 : Nat := 19424185265196699196599291031186984589454705495010888370763777882985282039941156096719537509092847081256120850356246065038581393068054137227076832184373832901198739011597111076002836139559154551211469484867843625600844018850831705203112944217554039676760529730758444264234234905691266706979963611310919997119759499357924386014710840271040536602788276013686755722976322277868545
def Rp_104 : Nat := 18950424631357851379181160800966424968354120658734928866268601751160521087291842343649562378484651193000611568995322281910613163282359719343752246302235724001538536082528433600219369493266399985766194999090680250066661902732735432257033743044665619979942195171060134114092369542980850785225945460205255362083046189256598569559890559482666608557706790622519635200721491592193
def Rp_105 : Nat := 18950424631340649714646119177072865612729006524429710283690512632089162591740974699909400547026607348390292339294043451760717888705010757492553898621968837149614961192640463367259362920115727571735958679561282204722744965789480736277773574738843496233983475105832265088796580582574230112034123241109456697974959481956156211755772100656334494827576681085003254308372625753089
def Rp_106 : Nat := 18950406594105276681907939437510006583289189021788060153769548108636582117935365798074622519769836203648500189292410911014571411696144733680740171167609877798436195269228480847356747294143907627985416826685483907964565711113342508244066553644808883642379427982093864728097504247201220771347898390932703633490672436407147491308764120203450680205944511535917652335044457399297
def Rp_107 : Nat := 18950406594105276681875867489657374562733855080376253266139440400672017798645254388305745929171579314091431325550630639078992649661906919414837606482653063725590386289630686508980998967551465731117534250682124708374469772775098732384313930845881242076775276767344645463867165640772092258511795685930463505678506368885842649498342713600651443030107894386771755501749977220097
def Rp_108 : Nat := 18950406594105259883375344988071541008675627429854470826117367945803711478490821838298012021424605344057935906163475437102637989825415701003530449489435216595657354170173243766642283919426165123639232586132393031811230796152327044110689617904562158768563360672487991737544747672109765632995053141024503972056564711953530717412384330231549131529238917095017125767460912366593
def Rp_109 : Nat := 18950406594088058218840303364177981653050513295549252243515174160658017706581155260026099248303207054263000093327873814921163300842909066916117908025342736161851965772632539642348321402011357634761894444481031557535066142336938074646140831565419376002840949269450539768656384800781632540776220319562373313426131211575850689637866482571665175914158836510227275034767128527873
def Rp_110 : Nat := 18950406576473553734957680497173201492933639767005423658868738159973605740874612218195194601288032806897307871182684295523693913571975404148614465814400764820599430896275606475400698708005436480330826812701511171967999888336895233406355467655591825442916843479816738603093288265441682459402217396399762241250196238108806359625722075351633863130346543878811780968981425292289
def Rp_111 : Nat := 18931936447434366513684942310634676209892068629288934568137131186610004657643502680331710728489469244929064495646307455892277426336292836600178643795288485398162299308368008273000167793621732427967936270627520457319685550623769609484467864318318950546637230786574438850854384910055533579271153962056542006823917701252710406845787099543367136710918765237645606242385608572929
def Rp_112 : Nat := 18931936447451584976720506436143938391623442405856042927384296275946044872282793060547751497589572860017560955589552628856144528463204733493952530794478517912069157717313607785609248540605102946514486930353079934010981649677411904137320671577356780741500088051509068860902762206493694721923092653620465064382600100031602734765671115701628447757769594459857291539446580117505
def Rp_113 : Nat := 18931936447451584976720475085296199837727918896022663335424051059365456928213743133581019679905735769514130399508920015476611965763945223967994849851443114500059402942768464629649360274839549099442595887784758640087679120191529478358508360142001446783212468083355990408421198950336351977232376482974094406727357903512011824914110436190411275773601565196589846237988021862401
def Rp_114 : Nat := 18931936447451568178219952583710366283669691245474998707260329798888310406707051203548214011229982954459998303211055071619139622820826996650367193571284241740517201633682339105456131261177831874112978694860240535860829257294047445165481926481701098537972763329047561253528722087194939766774099900613781233105209218358383050622752727220216517418600629211037196171736746295297
def Rp_115 : Nat := 18931936447434366513684910959816806928044577084666419467609759070290250450083779479602818047039047363533105333808677763173157432652263242490763364103794615800266863303730927665375473651849269046356869290872479834706099953314417108614891550711710882800018197027619148206399227429410663332825645034323602444903413822537225021037635756852848926914652081560461148820898160050177
def Rp_116 : Nat := 18931936429819862029802288092812026767927676416681278065425332974382865337645567268125125744817676757043284787285185508920006830858838606283278463279813389115658572127268874718113832038715719689432529210838903981830219621815970108164468285507489189266369407773041810116509121318677534289689554098200634399734175523137182681137478341438453456209997036977058786684253206740993
def Rp_117 : Nat := 18931918392567270533996472279917142808221392399896469590797908121525260453405109923367984281416357101947928574523810889739596551877577445457733741765295337394035566216735689784431190433967929368825684150082479802588266131398725712069133168850383983344606407385997160994608681528302922379586555840314800056379539835650405337642103022332628069804210629497933630498055521304577
def Rp_118 : Nat := 18506274071278881193883028371695764545217093956910961590298340646784516361202675334064102753474158232326722848143670669571127223398226971691677205972029454543233138497585004852199309242593011393120721283484507752010799570976103787134270654663131883542418476327797019225695787083519912629636995126302164596240696694264758441083206114160241785564485364299952015139954230272
def Rp_119 : Nat := 18506274071278881193883028371695764517371947556222893029501405024272180165877662769809371244636597382467465975559254503635316739906573266961069329555663947476465056824847836875838447923561321485956170360196400298085628001347294005062981250165780461224736861105924157115930616544298451401572500928475168283218771378948289854041688009208124980626444606516504084670598611968
def Rp_120 : Nat := 18506274071262082693360526785833069705926704873259121796322007045118227546491018818058238414519211436509435088320846945656095930924970039822527525337659342440089436666221436238084509804180764933522036589221765155417792132077637203745988059057885340797763295630731859206896357008085109478721744312558888889640581376497976414941459897955452909848857368752897564287563727872
def Rp_121 : Nat := 18506274054060418158318902862433582785998197518357379020618476391448811523832241872506980154263027279859446167493668633456568524708417042194733660888578444624623039589435466884614235819559000143578595973226440544492377374464704777421966614589446971854048466585988091539889479379161814607394689107009066349525968073500489941959109809860418115471349488694558856428697682944
def Rp_122 : Nat := 18506256439555934275696005301358976779206666098972776700203075539977274113277758235793550948604953518826173152231751425132830810682624126253850913948442307861889793177861479993130865928989219857539829550493656284125063768273668957250972442510563458730601107315361001332919767415442312135699607914673632550343025845876757187139469759682513494091975532786916350948979770368
def Rp_123 : Nat := 18488219186964438469848902760962425824678492649127362819729959937873218194333722641018055609717335821535093761537548105609264085245529563827868535504717335139646333112657856794150609684545513846277335835550113259929921607590853787216799727528344306889787626430424857336575770544852173284694134316188965754453337428301682259843788581955675003499417404777890095746798060544
def Rp_124 : Nat := 18072533272733282415901394894234158959069242892033620822089468849835480203569115725043833115045844797133691090116012002639157373809198057087009166856858327823952678286625973658235289035264886149823218743027491576874648701113440281904537946809668776061221237881654849949956215392097539060039470900989005900795089976012344327051598199070684289128592045987620065773617152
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
def WTree : BTree 7 := (.node (.node (.node (.node (.node (.node (.node (.leaf 38810432668582540132694284899577914850999755647015723107063596162174396022368590431486314568404476324311448437546158817255557143008373772570167257355929823915303015920308276295316723387372610622363070577514646756107640088806409985382375284834299871198893436253642954783442349506620919539141310841578187975261289974308163126176781592063989375818906491009284650116527616191102976) (.leaf 38772605808235779520486826898446712649398143441128319887913189769168399576278304025032682018722322900024137411028578432283188901864386624316413645273614774913069008320460545748697309689344238735459519236859057871400063256712254671732995885250522280143952990823634431238399996417950848427168882010477706786108115092819259709589860538138061816545157306162129521634484225908408320)) (.node (.leaf 38772568867942472137076468052742482959748141866708507970706988200425229657873918979713879643185523922070731833854244857688489323503894449366947089011815639123027764172413819449335376668154757903538714987502948897879841013712162723184510163180616247340188400544894188539625540995012694060848596435447335222446832695474055702347099873046337277913054035473802221704325980410085376) (.leaf 38772568831867966954084856374182224922941843037045988623131591519205753906000477197443060500240663766818824211220285547557049187196901781227348000577966225904482802019925492568183656030438752551163792327103187072710387671677982945891005782592657354730028474187200106271365019065888731019475236781565469625216694724382898276558776864584333640668296122123520652075487935248465920))) (.node (.node (.leaf 38772568831832737945117091128402380920952774385845146319081224920884250511711538289452561653421381676823461020182557071668248952688789483699867923343167544836886566705323453186463781303253483014686863691692640430302995627398652692202242594720989426123963864884116420644149920899942320899317645610028475615844399667770504568135155455396382465241299288223764517730147273094987776) (.leaf 38772568831832703541788021045154549042044581935990457996518675734753077168553052997550227181891284721657449923316309289953513796209777655284313743580242936749906492256774037132380070488090216149905147941072122318347519658605411158751374661920333500412434504914093877982404593655639638858184679212400021520132122035879281527404273012613972356671546361628159287130200651354603520)) (.node (.leaf 38772568831832703508158178356901129851547115472207608838823111170543760283564628280744848555819407794037541799076948343930332236917031798169538030794550928335354214569141046500851151904693184608492849098696149182363203455312358136724540968926393465294436920006987306581953229699389098602034989118169690675463781588536279354343930019023764722156815420350939731675068738723382274) (.leaf 37900813152912636848318226638625772583742564798184552793611619541797938287177483811350532627419475292183205784609685244258486386768156218750130612254457470045334227104233093624819790256878941307394032047001303820950783925084247905955735038985125312297670576496089158240407838422389518100694646193552388158508563233731865705780359334414662105721822030369709225541280282443776)))) (.node (.node (.node (.leaf 37863872859605253437975401232898529652841998590871548484970761323811595782177624201416781442655307498931504119090231393366671150613950845237195529222273029457467826607500100382082504142498180284869152180464067410154543626331165927624610980884190829578401359403114328318954784020442557083527474580373564917062531789611773691155013558788062977564507790353879859686421957705728) (.leaf 37863836785100070446363738317463249142167291006684719379200604235708093494575085276016455513763936241320906754182497551715409612297394004052124303555249411839706238325765009568368893511527105322933092727469402140222125422914414871005146992546201635747620823058296970086609615022003155754409147264345069972490807149529625163796980994554052626853416663166364401321329322622976)) (.node (.leaf 37863836749871061478598492552897394376043585237559536928902000566676742418122348421597119257974003261577146405193329842885672052201381741511904507436433959088126393024708627643746126313645297632540577044409837037419457045762640700051417047245090318175520451440772734385210840442903117276548680147825510895396498824685794940625732915878042851120300363237470343256519661846528) (.leaf 37863836749836658149528409305080435533498542556144375617915380836531203989336750045762725374911708405151615389227520108795018011615350479536767574041786678372548678332031814770772861892553616179717928103313099180873751314925578420587595045345382201654453947171614995873783693202103214895222644535407034763485273914212314637673417243926210810323685991850821032652940746162176))) (.node (.node (.leaf 37863836749836624519685721051661259620651479953327743006663194502484140901918582305414891167792390423864786913161082367119465075114288865399939483197803640952494350165176803223487453031926938094231297947945458185901565874328474742895059539967181118451598554694323541583938700878309666603549794060712588550257599207554960306976494159202895236481265058936464581713934316208130) (.leaf 37012512844641246922185768201782981024902121498274041381742975496035188254841916873631537620149748804407162164106173611670856328054483034840770105045953094779226851944666925248611407012009685646787258754377661901918882440800731959088537072651386390521492870695586118551226510106052440920023309929766420928838379985871521031676416644474904041817572889400814371291449524224)) (.node (.leaf 36976438339458255310522852766502470364089931263607515062514641554784027266917865582769424781012200113667859979839164717999995926591725635463538207911415272391753815188758095387537233860436969364643981889450727891888491463715943919666054316853352836456183748390088332391515490479335199961598914330937441732353834619936234313557996917255882385882525777750730229386861084672) (.leaf 36976403110449287545277088200647704240397731859081473532906020134919524180015596001430692248942729851274559880049841467127270476980922161440708879886869825299578548551301153170876028613218636633899701345637322682894321160027384556346305798537143819313541844950336869709718897686730983905975453007110460307357267681102313135122334397991020060046651708305759444092032385024))))) (.node (.node (.node (.node (.leaf 36976403076045958475193840383688861695355063695600491070474761715564187751219793003792666142954380759221441422921140956140090081034036611173108460621220855136402596142475511625742570404969399980842333884168754904369912790590188697593063856624725646445238483716508987421943705701581956351233633220661410520809419471201108133971518321312050467931577612534817089809517903872) (.leaf 36976403076012328632505586964512948848292460891921624029944525881332168849529865532631729656047256273305455969883869499140102612416297720117128401560355118117670263833180471897936965851491150482647751902290486509669497924148901116108456581999200310987889213568675333578065137576474283792529095762414637256110936726127890924781732577346577379376235409117641193081087721474)) (.node (.leaf 36145032074844967697447039259553692407130978025645889883713915961051553680864139957460249298861063179627980595297393290279892370620434396464155730014458205755260916976012025232043282583979022379943997897189409803825018007694281993943089832904146649478321095090965660177323285015143364362983898268659691361446381740080786368070720625758268167027379105392359270225281024) (.leaf 36109803065877202451682473404787568714931573499616701864122555758044171833074815100859354718607308288848324307747633961057254392899883167745401048911836710965223376350714739861895683658067170584359848832979097037344945139736370836773632819532466663655926195413711562239057745728100489735474548794533997952418908467989611760418526501222920537667202815753239361203732480))) (.node (.node (.leaf 36109768662548132368434656445945023672263410018634251485197173570345922436739083338304080407493779231337797299654323649212310410499765441936105390043572432161717480314947847981651398893491084791590723687408579153783929443576255689159209521667845882419771512894495493784039908287390486928221121695438172079949155076122335222715741155398178987247905768595388658167578624) (.leaf 36109768628918289680181237270032176609660606339767210966742701055988446142119009309210673492233648704399859345589716307754006457437790742301883204648784295036787367024590304587829068214346826643210695217080553232099119066551661246199664630858594053699110560125659505447329235914525667766141695080483044195420836646609268481232160720065016972047104891716447577128828930)) (.node (.leaf 35297882885590788767038124276907902741338845728169814339553135484336604488908251729249093791933912760851108501070857329404102984649684666350594025191577658713510563392841510481345062039737565860931397918043643453472833458734460941704510761641452436561078268618220021809411361088536479098033111142744722088916835675701052771615608575881333606246247084676330003890176) (.leaf 35263479556520705519221165434362860073175364745719435414182172385227337919601811001866598181341135932224433560984970417726190955557957846139115835797789105744510756762571479129869493605428214000173697432080729148229365335983365576616823517215979160527447364001860362410498281072916430930480327580589604194006506661618423017824778365905966613785728894463189419294720)))) (.node (.node (.node (.leaf 35263445926678017265801989521515797470371685878678916959709668999988716935663095028526048332259422562890487642177457331791021931091592521779182817039828413121862663109951469324051824428073072893760444547930227765721795963429356685741859991072845755565537656372714360788407456947778972427872749102034222847090660787704363751203281953188493136764750871942742170140674) (.leaf 34470588755459754655310668239167873770838716531415834315969858860968732781530890538643535414749630112713207131718587018165812476399026723227416752520328623998705089825607493196800853259112139862977389146866291081847705304450059099827032777628982519206751316951666044225950898977715519599759070012230152094091419573127311746083307785211435217872164027189350629376)) (.node (.leaf 34436958912771501236134755392105270967159849490897379843466473632801481382483491238794969074472092346572741838063923175577169854581633322049983219765457434689319006943311981761769359793040110247812934128838113052462691370536481138419785147532075933169470367551478867957429157175565402761594481544955295749111973425492542725784455032410637828872979943786679369730) (.leaf 33629842688253419175912847062602803678867040518454472503385228157032696662581534412885711986789152682199943201234299976149579936114876291064436738052204526063788092718078107189227890422890732663879818485193469777795597041539532361738071433136792903485810905811991081989676911304263088634369610883745406004992161548332561255648881867588514685349264293858639874))) (.node (.node (.leaf 37012530510834799032705805093324462375110456119859181967247508820162322065256661853634115835822749931235411548269644518292558261549877048816159563844142598540308588899827149455411477918399563729741041140127810810187473363239229430693601555373026870396201162514545676805170571447796378191084653838239897343488570009234475854225135283364232750356700429999953633140252084225) (.leaf 18488236818687385404071869171451477430884972455949319723139598361232902064242716192831311667054102446899166606451712713087278741208814965779229421977401603304039256318378908333319570315074662029003508838869482021662017481185545008156016522655473360622125598597396960880814333171704694225743908475422878426143214974009597226571508818096517000505916515931858088544612386817)) (.node (.leaf 37012530510834799032705805093324476603993863147281633789127943626228646661728545202975248941833638961356386549820499680035596449175122589667727536353412637419968160110244526427967834192412565509390581302181755657657864314091545081731085309245577186874440914230529012791093933844905178377899588092621334406061910599565127809688948608039627472142204567081125333259467622401) (.leaf 36145049310139345442999805733428131547150590369748490723328594686601090643425441037754290302337057058936781270011147502474637236528827501967013812249694120631869370526527241769295481876808619349098013889359574278897410769819544155820955735868465259873654817136328836197331199698679213317248391050766484107536086346105288166156951014553699211376574720409502392439015425)))))) (.node (.node (.node (.node (.node (.leaf 19424166758940276859160940697413657290771609631694908778061978393852752434088649021398079134074951604513097613271449519269523489061218312523960732226760540553589448531864876632653704785467603715698664042115100741752601803765570421459339802533481024960872519679409807531187449893362305020237259343346377237922622713333804424832969558903968831380652946512052525616943304504509442) (.leaf 19424185265214313684268268361546028839351209535719794008887862511223887749899625615850644711013140184349255118810953098818183551850890917050685192090418497856243743469835072219105827167118855177166307728300617050038022462040845741894416478266833698042781833852695673395671325678190201509828815933952354613610431811517310133435722585036274626928780801052947285956387197384919041)) (.node (.leaf 37012530510817984111361678383751090557057774840742372015952965649349354067804904606877723639781341388863204538200252903219899007736743506818550967117056830457603059537390320252621439417705198338266231105691281576652267341816877848501580199727137755116130530299638135989525394807782880405914871279026145012291437650822332595411197133807039276414001914620755719639959340034) (.leaf 38772568831832703508158178356901129851547115472207608864148100140292525615469641606357221128789286373240745616790287572752331404966401982727619825122592309603995340536948928373765872980660842924180441642561938035927113944484482979239973787794520434656254390007177064025498470398215261535759266035879718888061971774542756879959080753815860140882520995568065526194891337708339200))) (.node (.node (.leaf 19405253328766879368232205177850630430164039860612272246640329462565608015600114361272044472194499531145416496810700674051909766026203516493265137052676005092744976336991795430259896727223569988098082027525914461282897073095328514584330797137943878196206811212934954234156084459164715230966334438233665651082105862028039252373863350869666995195975313474308158473021599980192770) (.leaf 38791500768262523370204385461965415826179126297415281665099977493770293432507950715067772529904210207904853672562241195929706455301671828725386411879423162407400934417558904615323669529897013035635623318489200660172258151759927231802760781076439619648823562943396957422753268353231614225082607632636692051949571245969527128136735991644407705767835990129898374621797561472649217)) (.node (.leaf 37900849262698501077422509941078459308586541273119067526466262818974134076286510045098751951866862498330419758014912224676430343404362415104966703854260407238496641289670064485867746871579098829690175619266962467927032047204684714164272109616820230872621024019141489818374025594250067831015585900798408861803336567355780542212113412755945181337040678823156419354330303301633) (.leaf 19424185265196681994934772041181840116961129854552454211441466364853333224594770487943187420216270770798554526320443690101608230139543871069076183249597067088266154338893354577461280963173893025416364236998783344631684233699495285072264432640714829984751233875039799905536572268836044702918162379858302683971942193178704696633631673815870399780501602231388161600920081977575425)))) (.node (.node (.node (.leaf 19405234840547726857584022338102882432783557616897956150131483949771817126729053186452077721567774436136087839723945549071357997692682107576321771661044589898501747746170555975779186911575843163170939980811455127625826390592486051459458411109995894484772829680614797873448617847200226559991849130494825553087793599059552157201990406695338267066917346075372397469014910228759554) (.leaf 37900849297961947004100527222173530703314106111498851834946611480967756522860976766415422974413222733582576587147427702342725325762701871583854016395116395551059238204355190409718697302146396542467027959722303252576195095825817627871517611503503124460774101626175808472994251411038683160297992775614119565264066765202810839362841374928554883137436542475319830293656007346177)) (.node (.leaf 38810432704692308761596185830081851114764983164421085043069194393349404005163840545539291707744737274438684466805797361142160474036137869592358402019786292803858401274218718802494964737031320801161315246962848971154989007835690543248738069835909833889107294267755257667366375754845333817432137421723632454865631650233282145603597830539967178679761425229707256651708812786401280) (.leaf 19386302922208054755956463713362085110547429811259176199896964640108655575765962459315837602568966676491089809239299042224232961933663075440583077766979978673003316522295078730880530366820520829659627591022518213334006755365658167467142716524172301300685875257713483190374660841093517346236640529493351598098996235319106290189247117758610134565596668333907496327565444908057602))) (.node (.node (.leaf 38791519238426808784840054224406095242647584631562726987338236628941284498063103839985601350232525346229052898313765164595688187490931649083094660721504899939115526852880537417476791570109863872099830706526242782143812828837907353464376515219377968980303151520008818323244905164193226202781993266201868279862407020909495155566321806510203452952123057579906187690526285658851330) (.leaf 17631722996212755135939700909778411089207745283001525699287424621815490474807860074347938787597700780487349009631076410350075325744050754392292368327077639066631305153833844140959223092780147575117721688531279850863175327787971768870213144427001505899464491622135211484212522017584634763950738825777607954360519264668636095427023332073545531319172395204576911820800)) (.node (.leaf 19424148252666188378598806971450078788259768526426142067756689539269037517843808087810340982077303782409559505034293636591909323586231438598783033169584497850787977008357850816813969256801288393977859876911894342218949483252290507153850120565915416058945793117168598832730113722971329496196030060971019924171418956089335147644444801101691069067901867942703431596648461965983744) (.leaf 38791537726645961312303206531801230468127406762085204629866441607763361429161761560696952162451807154538410488797283445404123136355163236017819408102204883745041231381488194074567102857785666696162817071883803743797469207066937217257077504507083420529574116661228262042812931175640058894959702535740672365513668052470665574953165359514752315950287521005460911731291924564281346))))) (.node (.node (.node (.node (.leaf 19424166758940242439000512396779994748445554058706204979402565935908264145934609069623499859744989582921518745268223998791916558991155024850851280211347878921533503482463613792561630305932328978015438944222437447013620358940624910882277036806694464688423021472875616866251847079533205736532169998533123465958985701699432080001038631170937548920205548244811915837693606612698113) (.leaf 38810451174874243134555222576890384965360984778742021717338975603703363743739296552639622602009828311348086696034119750788043288707354738712852285344123722331532985974662123074980120208465015364512296109512481092920380311700452030439704596113527570405474329959705012184276819376326287783952910952061597345718807337363995506044936760445895433436433617145760978670966028346853378)) (.node (.leaf 19424148252666188378598807002770310493766720807443769029102378025014463876285893231540392218058648422277338763935081407499035324117075485025464092611490347568932585638434236419170109024592641984545961928218389867932877371718243697496249582013000398008083330441239609764788421913766205869097281713347713453717606347621189404319488646381315896145165579170504887903699901954918400) (.leaf 19405253328784511091179107313209072449040469872492912964472876453914536519781753540483320698874072974902996899651531969191283076249696102337161069961960404929793333652392111518601610645357525874221563288305436202895901036563469660198214658955371397048640891554376155040356249922897604834845183956856092993395945229303921834286398682754868246625989036030073311082510817177894914))) (.node (.node (.leaf 19424148252666188378598774930853073894778879859780061974606102476914252167071248300802372447375889323768706421885882745366226211484317010697660813228283728721572685963468311614311742216189546481741820767154621570116340226973362043464755377811745137112164765642072462868749888169232793215873166552492494209682410208894748415266184599907338032749541809558649381794100579928113152) (.leaf 19405216370401038695257253822410424037530754431139593630081805984092437334687851361619819576142770940769842956899185393320415325715204844227657011623840189466366628267519090869562889577109074595961031813876700137991297939990250760776829985137434855274492962759752061366752570982640127760718904933003714948685339564691740650627946100763006311602435819979842520133340721846420480)) (.node (.leaf 19424148252666188378598807002770310493766720807443769029102378025014463876285893231540392218058648422277347224894120484636570424148550646144059308044784014236269925847202275781378580111609471651533705281180859180226570198352338361298435116309336235102570283952147743974685685408569637988724512654903222296897971933950969054244523112784018306062615058821745289709235772930918400) (.leaf 38810451174874243134555238597188887412080085786954520630236536314228547319638681738348491226361863121508257493477118551029946248388705566662115029942209097255313595786041583246483206606186366284717855907188695130615410237827027489212291841768016676826987252535415664697647019512643257744869751171229572743493794031577212356662106725270190105432622231469974019409946248952678402)))) (.node (.node (.node (.leaf 19424148252666188378598807002770310493766720807443769029102378025014463876285893231540392218058648422285994349779749053388872846147734518552122995090411899184089921453604679017171036937531405561910708879457739294077670555633185287712477799425921236681784599835611184149238786940812720836991486265303050519475096205263386870758675237065588902716372205826228232100843606326118400) (.leaf 38791500768280155093151335705245591945381730640779404022669652247367091029349446553461926227002147879847196467102442179563003595480155173924729037771573959300708863596396659117670236860626368911116971831048378649281702342201757581776180094589537627952714017358652264829658220408131663900541409208629238559341354842957291710670552884225321598330851588336794981034975035947746305)) (.node (.leaf 38772605844345565384715899094187076111581717149015660090760479645469189401305034971121555114669879007644777805283267395781374337169729326791982518781565660983727724145002050281816190818068202325322535622145035818203402695536913839115663898225300525911914813292616949865568283564754818882786763216063832006988389924248648480720844176967938447590039724095959376980938965831909377) (.leaf 38791537762738115436754002307472532258759491127422024174284860455148166762793771631923805192555702951687632948906980256443836962665575893160658212680633118231217357763242063803702164914807842052109926037191864389275726273898843187989893132214601231593178855523715487835270812546915368543104048885302177844744881711453621866265123616865320604143496253081305913342607783735854081))) (.node (.node (.leaf 38772587338089160299403252604439453820201554191831717644813403605481731441001352003692989293411813194915637839623148156093561468684863428693274901051589899568071553400722268273269116045425909265790748898875276602338302707897984504263861580581765254464872172263425615652986670645339937935700733537607146691957950479058284962355998946919412417743452062150018497306419199081447426) (.leaf 19405253346839395388823330793512865672501675378981068814678340701775801294721862120747033195313845377041382162316120216262640259847169723377542444960232829668193177953390195172393501132314835922294787562333988775012667882173678175163847856740630950970813667320844963453728626724849150442396527928872125950397452464738127700950524209784288731961541646531158817855709965296075777)) (.node (.leaf 38791500750207621854080737652198711430736414569660393131282372543571082619457773307253817629454929449258499875686582098670567708953487020685698857282595008827656457569626421522004517240765164403506597974413325313121080539812003231799384860327631925384630435046839200148089341772028444168864057743821731963125551630781648054855047979713287198915043333251583639609461245394027522) (.leaf 38791537726645978530799083723516841502517988825332284466800587241979522312085011566206471165837547661508816599750435664456720069765154141312648153951719033555943161469132402838735052157756614910478467991137829299455829823973208592151137339078440326687169283705974252294923668111526457849742900300059073600081729508406785349067872958080469738816369859049294145241023943852164096))))))) (.node (.node (.node (.node (.node (.node (.leaf 19424166758940276892774346512407910587272216677338845637150111907923992757204594698367992567083252656392120527955003921710350470938065676534228938156964172110040561218095059303098755198936328026877642825912383390963618049010448870947154559566016092608388333242890418880436724236298481535696785481773395185381468085839307368845205161329788777322373415543567153053350681610552321) (.leaf 19386302922208054755956447661728042941783682958281383718461929243537822024775577538243653279492584678738201674926538119048095142192825630303531537277388842180255440674840874315475395216938124822695545619718579969825159968461399984118344989898311033312098869229412240493885519073054436702660330441990650303234101998877709781957210476458739679056021189199269199482444157707878401)) (.node (.leaf 19424166758957891397258229135274915367432333550867389465747136125332482912461967947897455078696680664433118509854884856986738579491719970826894462389217191469058690434998261512744939037584115529419912101615336849681316981900848171597088042816736623548798007072643537340798991034858672893092451937460496292476256850816419679555653844021230627861123253304017788576180506754810881) (.leaf 19405234840565358563716003129380494123936332189886819560541922708120680321039712398624675873237203221762379944291315387784742083717378642097966905000121711330289805333309325201486206137307345769701977903982710806834332358126135515813379054143339639992250357150182988996662299199597225529152450251871673181512806119674879797153345802401100480408054982122621615727693294611727361))) (.node (.node (.leaf 18968912868176555579506592456963288014910609993359853905948269230574794561215394651863542600077750419153425645598707344373670361101915033378900303155324284940573289727779800310683983286125573088277511123306364645726124740337916798696184733866505255621227846762785337593280116738782874046580035398460841883838338084156058736784258492589334397816697855622498352205164260099072) (.leaf 38810451192911495742833124129538375177165569780200074355848995828449659431978606201116213084090424312953763873260566528722730313490460714922936504534865160654586629196963205805335546681050501042630615840598219746085506659800352178875076345518361918485668927095514829260349959031161327548551375062771435808308749175101616876526520639470580548647083832309379790974224937543271425)) (.node (.leaf 19424166776995161190418569992711703810747637158230575167645451857703319516838679905838381272965884584640763373902139839033318201650796701644409109533286525792485883960934652448840128467154912578310733623839927940784648928063653461770019532068963804841990282711977253992671774068720635470536604579951378830627701626797488743083677837421517375153407747431498981557659671269999617) (.leaf 19424166777012775694902452615578708590907754031759118996242476075077293963906696689939441124916163317796296197790174729678370405024659452687789342643840888122197653286335772534725360323280524354339089409335028015600378976351816099247323654675996113134923925525194211854909301187673344833688728460911488652134103318634109697609997833681268864334400184405568049189728226324251649)))) (.node (.node (.node (.leaf 19405234858637874617953408337906162145582573729670467749888183633537162222790817063451588838671990584764625625188780785802699592485118118303461838430773315101521238988452548764314108102359688875346407824058308571357116289997953858532035815335256998155227053907352001602364026651071144344396141304274286142215895784055118714378302718958605628722739312592201270158902795254629376) (.leaf 19424185247141797680459190343492171426102789110469858982214774016474221527744725783242103896443187264589359820882099040959977925997020135116019397024017449310184112697244523585950230237748820079101112466780820518558352243596526708479865622646822867879915192058380437160220412589737439700392046521236161712327805966830881342797810028411708071536544223370425411023709229343048705)) (.node (.leaf 37900831225463128044636206665500059684856488500359756060807550607140671511921978167277013526775678909811525966693919987325211289954882577439631032363863252337094181035572621954752442873554430768132200531784398332126301166920652517673022368127352029524918313602311294787025706047695223402916113599890880659356216938511497468046201167734251820189720272474378426855617075348481) (.leaf 37900831243077632528518829532504839844973362028903584657831767981115118579938762268336865477054412047999383824636407698945426844264155528055996161569919912096462906274324526983319987581661362608402021820053339455046488223291836821051860862557020197803887572355155442478219286809053703332332477508136804402294594801676241210363328797724281510731494714211296050590199604839425))) (.node (.node (.leaf 19424185265196681978103413823795964649578209591361588474759691471132807346285933480915497530533947344334732520928228359859980642569031620092284887883423914335159128794159797686833263401460937406697353284552715135246966931080538165427705546937958422332246440636610592563824243433500087476397999033857899982503046580075449428454525854293097165874921256822882281607918283727569921) (.leaf 18506291703001844548943280021762831190955112480970009103030778645278718509160559975358393168418520275318190738472766323310847169176623128105104765079204813828710506728974060594096918492493875851290626890544298036171622315413677481690731820363988343807840039439233565050281506395700067020137239506775028989224992518523415165207246027003928435913796254888038999050211558402)) (.node (.leaf 36109768628918289695841353108201026394527428412679513678968586527488510619980429820391636005729112324670405945739122262394597188507540334441604677895162518159078978712411326987094849658758297696687532639257571216579549291485360622564217342270691465643279095393261855033679163817844408155878162720455129212017666190261564454685742170316805329089066238235767731184992256) (.leaf 38810432668582540132694284899577914851013998452995937932455615529020074572172745216622600500683526318175039820858621420091005977602609000339626448190440084604438050962185917415331187605307427001802409413951050271497934382259909631580836273447125690386203136005847201560662126314528672823421811041577323553404225730887240002257424320439130211335566140124537247692612066063941632))))) (.node (.node (.node (.node (.leaf 38791537744683248323975829397925088915293222710890136950945060829085144101218291678701828741523359936857626533612281835055925653823785890604006958189099006020818477412781603420332499400515111258320776823507905323712751172163273978837115470821494964209464362855557603819347807971335150971657945730330061517493194335853241970676452596270232157959166267559319867646902527703647234) (.leaf 18524311341088856472136180032621011158958930417824569079822945858652348503924678723500072698746087186193838913137844193477407677778116826060169067792796745823686398036075452470742298796496901819671519410921357992511988054033540641979862378480429057304289344596076418589752379758182620061818100480986009751984838839723743146949158829447499959312991691634674553043457935361)) (.node (.leaf 19386302904117889760243437503161283752052341235253888635155667865743841965019510155959259809342099796402707217939132554559073172522806718846227622445592966896329317015225620422971184777678435837389554789503445448585807833037927560717820913945998717175199016610598217714014734713831674683074903110778919046072383338857519310514443981304139172904015366409618817418144236385075200) (.leaf 38772605808253445714038921366864870067808464160996846031401626387888955244930846077853261797567959446897398751929366479873697639810195380900602206600382363670989276503254533149498614788353996277334549503447512271369363962052255428596521015328769617589756203954255921370891492759265287153921355325787203825983635903322778591595012492196429921618375513616073176307427714411791362))) (.node (.node (.leaf 38810469644985616161837854785250207265990702664555105164498288986759425428064570894714458291689321528151945320500275742683662363800462678235685526652458916732248708223353063358918075114237940655694238423561461762314841790392342203541525390709908268959044226162243394485748504063235511671018916313397338411013218888882547263554118429689449580492427460774963834105396772250585089) (.leaf 37900813170578813601928208513815642370670331853452401548852524084508805731492132658081651874105237792318739358494563146058299429418220805337004034088102423747715896363047965643633502912720239703184298719473212884086100869038516827896243163412459269327486676794551301105691938183383530355718552483081868579364515130700814384097286885523756850241210809180262516049873935007744)) (.node (.leaf 18950442721505628596378271486602669152760436325562596812409026426786409645123617514886818054998171835210394723374114584456722076133406041713055057660134641448270322438268356987678117713431583207399178733630431611045172414601129245644473543643679247864667121245247526701456988878184660448280217876684466914775034503699572689154671992183878305372052473182185081435756766954498) (.leaf 18950442703891124112495648619597888992643522087856798989150208596438228147164073956211870148562705909880960174009103892140707697424378161960712454050841311262133980523563235806331546517378579433209045631664530796490976363009821522449530574995859963722098776744873504955134832254676104036430616415196399485561529399490596321460373074371915760185232907136984194229359999976450)))) (.node (.node (.node (.leaf 38772587320069539397208117470394194818654771034614804742207250581299490692415551221492474407105505948925160772219625259096055412800509585166147090201935605165813709383438757472889340606780610443158208564635133868164634229016820517921183799307506749040898117745086395219798191293205647768882492636821619856340730789223478180562684223408264177412512866350121535415398192467935232) (.leaf 19386284452043786576549473342710075452399133733880257129873466216963900512280243672831268994028262633232541656581319749600423406414750995164289296252207865128312364504319151890679472989151445077302476790439789047390083988844662211291526757790505886488878872953813342423013276529882481356535375294723239582674779024178909901720136416039960693725537634730163114802051456220267522)) (.node (.leaf 38791519256481710334626450525216934517092810202777752607596224164053221062579689281791968644692443510764966517576645566829164143544396877559925588345984224068996566063553989039438505892094331060642400205729761819084598352001307084351725012389855817963031451972129878623986754542895976828882537958231628800464364694026166182050217386572552431847913989594480297020149037101221889) (.leaf 19424185265214296482603733319922090519798642200025914265564988000487431711396464615595508817373098131465825615186331966225239739155127250468141788704852884448659460716785364775536370706079653727291138542905591179585038212461101714429944557046588639701863565671731870809998711878877292486116856327956991290813460398763865401085493423693089018035278268665768829240610758276941825))) (.node (.node (.leaf 19386302922190405814480842727362330839038972876924001494307611988933993388187783535512991930821016420992850915848124890431871278301094959603426114476649305760543346162859023023991981825831570043805517696507357055441169882363740575781770958677258741170016462118082315050504987048415854568512324644112456501612970792054963646693610303200798719369661780861631254406463120931293185) (.leaf 37012548108120803458942921450167944248392069368391123496370527479195110562278050825894739847261787218854636740260039162661107709926594432374433297652444884231971758544883944389217714802817484566863037123355760777310526354468458078557295101371033916333060842686878716961989346407766104800720207571461400762285609154811632428102955491297192382661803871268227869343960007682)) (.node (.leaf 19424148252701451824541873738408444996635182177124478426326343720762343746759888160295072244650570812285806219901648821267432606783481834575835837838828898165446466621473019160001618792991423682997960743887668221099543866876108432097073007579464947856532804238397011958669873639736662515966736516050489345107805822176762710057146806227013726468172044031476296305428469484879872) (.leaf 19386284433971236068538234049861415237127345610614693173540846848076731089276654996196359531492524831363570007530651127542420702634899084982134361446558877050062257424276765938598324380142660162726692244632718712132343122309375405204028493399971725403140792936130095494492853516418399843199668425710977932893855420645885927797479638866595472018144369779243424230934022564347904)))))) (.node (.node (.node (.node (.node (.leaf 38791519256481693116146994139466331384365380972091811672179607549729610428269736559239169696376598920287886693076022198685775740152350230869083769744150080061289641864723083793449402995647096365660097032532109487515535369056425970023160439548741276562511099065848761710131800068371922625666770575070039878834737997560750896715842472453236586494926889839142553444292438233449474) (.leaf 18950424649006809653350824189095092173890614018508039276579983430516388017768811169702162362988659350694637094695439661646458269889505680635023737921111048214796917464511750084119029808683172094766270088270439454194878084581864535589643496385277779436249474249704134193825465901417346563146695344143764793428475754486857459166899085331675591953393027273647124634674138186754)) (.node (.leaf 19424185265196664742825472967177772989799690422748618552805165753826089455603395052928553040637733031550321774856312921937492966840415298725788418292334057143948405991939709292976268596799547159495426320107838018103490812956120659513236703881394762529221891504587908215969987834994497123504825720092293979644851135023692639568833362242947123283567292951141896901427939238740994) (.leaf 19386284415933983477042428187114052084280739169575006471860638738863216530184988068297685214806717398068451908250710007962563409896160663358694867382126724008730847098099219341136600486768156893718505642410985742241491149056641991568206776835822578588032558926733950779226130708397756465710729634484276139901579673842220696529821883699285274716809758207173829371006194758451200))) (.node (.node (.leaf 38810469681095419210900135908466101826471725625449037768892581426118737920184020327130148813028435727767931600824820753810890455751097619701012197370897599642763367466135793605583689472076119572458420166844163559230092159403308211738558819907324044358393237265941523429179910613798086402386067735685303359444667607069972510238673717873688709741869653421664623334611073664812034) (.leaf 19424185265179033053491976646767705021789975439477293359252422846452232909008182322613690638137353258066920684240437565855488253077339306604897894374124697186456580181895407223834509478913916344548807797350427909729983611581149137333696836550875887327587501821094364938754697060424369173608018154536221661617051877221714930156461090711539296879735972686604515836888685007078402)) (.node (.leaf 38791519274536577413791217619770124607840801452983541164724525004353680538621587791484150925490207392316337962836621623945461448998782656548620018224893300178056945478675429783828975506572835942678773331005500516135595175861755100672010335920840511225608023908785026928184419368870290246933792862676679001782354539598707851703061567051750183314514259685484172585850254606205954) (.leaf 19424185229104562273829435051455278863891855164288761826713098358645691488409955324916648125559277152682530489454675265990277031134409809628458763800802035570391963811143432279814003011844527921932312168103448798111826480306398663926728402685100643730640750028826970229425078292939804436054746713952179864027129168030410876410173529774985087350138895392862216930000432379462658)))) (.node (.node (.node (.leaf 38810469645020879624579454146658011910757220450524626230571061979774203878092012535065516577173507528821730115573549913036317834515464770886869019311327442722193527401178302385577014269511847848182705611837884610087945237392470991010715402695171731977747391381622456058606192716284078891152054559840805105645914479480088501906543653289456752112830209818572786692213391674573826) (.leaf 38810469644985650615611688900878167908768151785754063270087243208333475673757261297462082835914815851533614011019990069738573944948791049532069772818027984124061791258860750619748708964538199972470758326699604386093972108897543300806367428761746195553837245015232457455144167353478082719851484694454529946648298407961601183913922512391461902614570693399512132771008289147192322)) (.node (.leaf 18968912850527597338194655273355931004463047149521384341242091980745158557899896033834290184543524167638202344468591071182675772489490141495411191126562069184414805663171049296424356616947661972886535611298005840510419802260317291251647294936065674974472002192416948002291500441882810763348888685792099602087101544743073674847183124712558887772933971524844606949620255294466) (.leaf 38810432704727606644498165384201614100001182442565726893791770304387717265077292036558549035397755922405963030769844842719025805497250078854591855844903847592996033795594669811982416567312648842400208921334736980736571522347875966591639734385553939077572844507405308222176570044234635412080430323446572742254891301310050250871449974370966398339701292584373186404562055812088834))) (.node (.node (.leaf 19424148288811220487090006122503217295319432256593982484151635829387309038376093090509473255104120464771918826017867069649997382149011293507220148567325643881328058741224881739344017538290608035351435637408379228828801241085552251107433821081844289213666586318440114876799988655262674278334264557232933155517660401720483793180267770653506717846245820595961924595412310688793602) (.leaf 19424148288775991478122240876723373293330363591823419523692500236006700157032751961866552478108703765925439493245298640714100433182516613470970469230140977979074694733418633022171382314886230916331885325758233123909414455747633010582063056830938022232515879513084574742755387878751970007048220738622639342409963819977072057752811765995249547059386676514248523195711029530067970)) (.node (.leaf 38810432668617838049209718376613680182297608602870752420286713726430548383318887565249146443110325071001537533891456036991936035240403330197910298689549816048502528978115745238727778705838626963933177860346935830432579379186567948731253892770262815444123271775956938049595320299379885361867109324517266041300417478497748774090688277601189982769286560538366643105496632835179522) (.leaf 18950424666621314137233447056099872334007487547051867873604200839006543275142060699164664468802308811841803091946148854376781622921220279551275927118086483260305146457863008514217872365380048154355043039133167448961702913059966494833920801330373525452802461873471342564868149781822774547696613886561077664182353960964814329440282353399449949799708143116082378058128715416578))))) (.node (.node (.node (.node (.leaf 37882343023907903417316477339198849410541699927571527917894010693605538074570942236076265192182047437075844484186903667827513033173354839572564981365474414140708637434232799472895550231770845069025346584248780764147525095437480266772662858682612370181537051423475270893728359361137370872363057204362903384237071830224630600866664997462720159019348196291878320042102409397250) (.leaf 38772605844380846032290707383070411898399556314105149250770379114920731383299555982716847903060492026091232986316444184424348977605780900100573126484403089591872427951532704379890939636865878487283917758785105074067414324551495870815556751649460423413614207826888819996166786377025413649516769119240125938744315338032943489697728953630534680378951366334655677853605914419921922)) (.node (.leaf 19386321428464459874882548121372015093717806128159908201787293016863775522783070641813445634517908273444123288482570612528869775527522009467496306743632068648577771895242501103651291087641808294198440547118903854083923843050957890377028690427327054907090243669361611987921744378093913161415855923970316062056317569178726568091433768594203423363364019766765056167542119001490434) (.leaf 19386321428429230865914782875592171091728737490528786554145695413578389614586461182340200890599464735953253486914475491916077401405678863013644518715947029496212705517972687166701547120352203904906061895293481820863303281461487360443421010705945957008541055260841107158731462539170842961688374959709306112427441993026475525714380619469123953322513340660825358959353050622329858))) (.node (.node (.leaf 38772605808271077437002260375482477980696010292364023775898810761510562343125826015471052726421603242557610366701576967625037408464696118385260215484847761543562672188624053862314708160888858489378506043797943285257445385591008126775136574632593311983872419950647253116479193287341268120678896014257006816059280693484138974219667595391180867273105135619805519804099181343147010) (.leaf 19386284452061418299512812351327683365286679865247434874383004243764481865459889925132382071990604862085988738935045624553038347547594910899038133787060705101351204775890351599551142300918917044572374350827469679216278377706992723569493631648794070177300120431315824961151477569936430081317951483106880882928971544858946806443011613322785777822151396316381355909759565425542146)) (.node (.leaf 19405234840565341345236546743629890991208902972797141490761288100988439076273572086216694037531614219488834889290422022748043201119321644811659614228657127485510392729030081426793781536730244777460358778980576114000833588531434018641835928024106649999861143796018115811701316570027941476744085750327126785833517889279480965050818403157063360277611422143110680668265273835390978) (.leaf 37900849297979148652198695586901181477460400953362620057725996904190351306505677168376762152016285383792640256764307976610661747731964375593909084579397302576860977154004460112030827991455569283381177386769559675235891381371848430578098802333432197945936814148260749098973653051529593112567387347639973775940095814157078044510364805347061265232530140451423064165914189496322)))) (.node (.node (.node (.leaf 38810469681130648253481306969240228994247678237666081151812431787464930525596362144435247482632613571028101664834400188490059005404989408979832607625798497984091062036435947627383713831747875442714849544359361260025530099077619036002306840429678375712236655658356557452408815211228177087564681741786333349842658352499106215519086172246300627806011261123131162096790067714457602) (.leaf 38810469681095419244513541723490941286704499490898393747370970173484488703824725027234161759841154347551125758581383764434188870960682764583432108823680182342702028478989764761105455097783431524875565038531284070589792461117546357729353003379778770126118203307014831752456143918032679662105422756892364372279975658201098837778928366313168284834118411333740641328701209595346946)) (.node (.leaf 37900813188210553363751719319198910942347328578882747828671813863765506188825925938578395966118739942419873199035203146417237871130367281676691401277969365890245425041463377753287846166361140360373557092519892928107765337216944985455853655467139317311871088837255898774678282842669385725436532259238182882953485771990881791737345402922100463926243437697402641445234049810434) (.leaf 38810432704727606678111603271113103966291892126198704930342653472983692605668602628134917823968301644266173735078646155797237701370773472751774553978440427902519837347435397697784777754730004168623297860144126691266672804541580730228073447318504518536948206695608980152699134493580706813149362765295956325761978584309759678613768258715881238121593866306832429049981674527391746))) (.node (.node (.leaf 38772605844380846065936954841314912674549884034528036175368385257379068336468268326695002944938660959344792504564799521637644996474935064873770684008073126781469688092245548116911784399243088382481627705116812992236572300662200050491043745092492008311065971899449404411492352989382858922643359518871525266946190338195773058592874726115607830495521023864417895425544740923244546) (.leaf 38791519256481693099332072795339621810993576841970468265318823015918154857488441195855250803278146626901056623893957020858016323432085391668631073218498389229136058427506830848243426809824509625821522848927633503224602421746131106658249287272518851726283756239225314239303855724508534147073266381632836885929458074969772566579494353051401450411690658666798028635018261530937345)) (.node (.leaf 0) (.leaf 0))))))))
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
  refine ⟨baseRay7 ⟨1, by omega⟩, baseRay7_realized ⟨1, by omega⟩, ?_⟩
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

def tampered_blk : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 4097)) (.node (.leaf 8192) (.leaf 12288))) (.node (.node (.leaf 1024) (.leaf 5120)) (.node (.leaf 9216) (.leaf 13312)))) (.node (.node (.node (.leaf 1536) (.leaf 5632)) (.node (.leaf 9728) (.leaf 13824))) (.node (.node (.leaf 1552) (.leaf 5648)) (.node (.leaf 9744) (.leaf 13840))))) (.node (.node (.node (.node (.leaf 4096) (.leaf 6144)) (.node (.leaf 12288) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 7168)) (.node (.leaf 13312) (.leaf 15360)))) (.node (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872))) (.node (.node (.leaf 5648) (.leaf 7696)) (.node (.leaf 13840) (.leaf 15888)))))) (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 8704) (.leaf 12800))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 9728) (.leaf 13824)))) (.node (.node (.node (.leaf 9728) (.leaf 13824)) (.node (.leaf 9736) (.leaf 13832))) (.node (.node (.leaf 1536) (.leaf 5632)) (.node (.leaf 9728) (.leaf 13824))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 14336)) (.node (.leaf 12800) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 13824) (.leaf 15872)))) (.node (.node (.node (.leaf 13824) (.leaf 15872)) (.node (.leaf 13832) (.leaf 15880))) (.node (.node (.leaf 5632) (.leaf 7680)) (.node (.leaf 13824) (.leaf 15872)))))))
def tampered_lvl_7 : BTree 7 := .node tampered_blk blk_1
def tampered_lvl_8 : BTree 8 := .node tampered_lvl_7 lvl_7_1
def tampered_lvl_9 : BTree 9 := .node tampered_lvl_8 lvl_8_1
def tampered_lvl_10 : BTree 10 := .node tampered_lvl_9 lvl_9_1
def tampered_lvl_11 : BTree 11 := .node tampered_lvl_10 lvl_10_1
def tamperedTree : BTree 11 := tampered_lvl_11

/-- Negative Control 1: Flipping 1 bit (`bit 0`) of leaf `1` breaks contraction verification! -/
theorem neg_ctrl_1_tampered_contraction_fails : tamperedTree.checkAllEdges 4 alphaNat = false := rfl

/-- Negative Control 2: Tightening RHS coordinate `0` by `+1` (`facetVec[0] - 1`) is
    strictly violated (`< 0`) by the certified tight realized graph `R_mat 0`! -/
def tightenedFacet (s : Fin 127) : Int := if s.val = 0 then facetVec s - 1 else facetVec s
theorem neg_ctrl_2_tightened_facet_violated_by_realized_graph :
    RealizedHEC7Vector (R_mat ⟨0, by omega⟩) ∧
    intListSum (fun s : Fin 127 => tightenedFacet s * Int.ofNat (R_mat ⟨0, by omega⟩ s)) (List.finRange 127) < 0 := by
  refine ⟨all_126_rows_realized ⟨0, by omega⟩, ?_⟩
  have hdiff : intListSum (fun s : Fin 127 => tightenedFacet s * Int.ofNat (R_mat ⟨0, by omega⟩ s)) (List.finRange 127) =
      intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (R_mat ⟨0, by omega⟩ s)) (List.finRange 127) -
      intListSum (fun s : Fin 127 => if s = ⟨0, by omega⟩ then Int.ofNat (R_mat ⟨0, by omega⟩ ⟨0, by omega⟩) else 0) (List.finRange 127) := by
    rw [← intListSum_sub]
    apply intListSum_congr; intro s _
    simp only [tightenedFacet]
    by_cases hs : s = ⟨0, by omega⟩
    · subst hs; simp only [↓reduceIte, Int.sub_mul, Int.one_mul]
    · have hne : s.val ≠ 0 := fun hv => hs (Fin.ext hv)
      simp only [hs, hne, ↓reduceIte, Int.sub_zero]
  rw [hdiff, all_126_rows_tight ⟨0, by omega⟩, intListSum_single_fin]
  decide

def v_sep_pk : Nat := 3988022212518472767647588599511577999233997393904367359899184153620059773935684783525630555522746590758294934911814637335092832044367853489942741615212149228714894640503641854986867116410061352663514714429736645859474005756450395124938556880044261314805503685892231147519245325855419488428842758116621018067458067504497163973059387575378105015187406770994844010565008249131279105321199422062099115762051528313629481243140493017179686313877641757557805817080958658242176786754175456355433106676934834391523725689939559930932142006043575473621266649753348045662062670019579171273889716598497595618061713349673277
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

end NewHEC7Facet_7

#print axioms NewHEC7Facet_7.valid_all_finite_graphs_general
#print axioms NewHEC7Facet_7.valid_all_finite_graphs_QNonneg
#print axioms NewHEC7Facet_7.master_new_hec7_facet
#print axioms NewHEC7Facet_7.neg_ctrl_1_tampered_contraction_fails
#print axioms NewHEC7Facet_7.neg_ctrl_2_tightened_facet_violated_by_realized_graph
#print axioms NewHEC7Facet_7.neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_violates_facet
