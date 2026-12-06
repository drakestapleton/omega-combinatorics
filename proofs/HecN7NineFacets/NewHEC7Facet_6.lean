import HECArbitraryGraph
import HEC7WitnessGraphs

namespace NewHEC7Facet_6
open HECArbitraryGraph
open HEC7WitnessGraphs

/-! # Brand-New N=7 (8-Party) Holographic Entropy Cone Facet Orbit #6 (`0x7a06e9a39b857087`)
    - Genuine 8-party non-lift facet (`0` unseparated party pairs / 28, superbalanced `0` / 28).
    - Symmetry orbit size `|S_8 · F| = 40320` (`|Stab| = 1`).
    - Strictly outside ALL `2,880` `C_7` permutations, toric `I_{3,5}`, icosahedral `I_{RP^2}`,
      all 23 `N=7` entries in `ahippelainen/unscaled-contraction-public`, and all `N<=6` lifts.
    - Contraction map dimensions: `m = 11`, `n_split = 14` (`11264` hypercube edges).
    - Certified with ZERO `sorry`, ZERO `native_decide`, standard core axioms only, ZERO semantic gap. -/

def facetVec (s : Fin 127) : Int :=
  match s.val with
  | 0 => -1
  | 5 => -1
  | 8 => -1
  | 11 => 1
  | 13 => -1
  | 14 => -2
  | 18 => -1
  | 21 => -1
  | 28 => 1
  | 29 => 1
  | 33 => 1
  | 36 => 1
  | 38 => -1
  | 40 => -1
  | 43 => 2
  | 46 => 1
  | 48 => 1
  | 54 => 1
  | 63 => -1
  | 66 => -1
  | 76 => 1
  | 79 => 1
  | 84 => -1
  | 108 => -1
  | _ => 0

def I_idx (i : Fin 11) : Fin 127 :=
  match i.val with
  | 0 => f127 11
  | 1 => f127 28
  | 2 => f127 29
  | 3 => f127 33
  | 4 => f127 36
  | 5 => f127 43
  | 6 => f127 46
  | 7 => f127 48
  | 8 => f127 54
  | 9 => f127 76
  | 10 => f127 79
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

def J_idx (j : Fin 14) : Fin 127 :=
  match j.val with
  | 0 => f127 0
  | 1 => f127 5
  | 2 => f127 8
  | 3 => f127 13
  | 4 => f127 14
  | 5 => f127 14
  | 6 => f127 18
  | 7 => f127 21
  | 8 => f127 38
  | 9 => f127 40
  | 10 => f127 63
  | 11 => f127 66
  | 12 => f127 84
  | 13 => f127 108
  | _ => f127 0

theorem h_split_ok : checkFacetSplit127 facetVec I_idx alpha_lhs J_idx = true := rfl

def blk_0 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 8192)) (.node (.leaf 2048) (.leaf 10240))) (.node (.node (.leaf 1024) (.leaf 9216)) (.node (.leaf 3072) (.leaf 11264)))) (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))))) (.node (.node (.node (.node (.leaf 2048) (.leaf 10240)) (.node (.leaf 3072) (.leaf 11264))) (.node (.node (.leaf 3072) (.leaf 11264)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 10240) (.leaf 10752)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780)))))) (.node (.node (.node (.node (.node (.leaf 5120) (.leaf 4096)) (.node (.leaf 7168) (.leaf 6144))) (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168)))) (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 6144)) (.node (.leaf 7176) (.leaf 7168))) (.node (.node (.leaf 5120) (.leaf 7168)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15364)))))))
def blk_1 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 2048) (.leaf 0)) (.node (.leaf 3072) (.leaf 2048))) (.node (.node (.leaf 3072) (.leaf 1024)) (.node (.leaf 7168) (.leaf 3072)))) (.node (.node (.node (.leaf 10240) (.leaf 8192)) (.node (.leaf 11264) (.leaf 10240))) (.node (.node (.leaf 11264) (.leaf 9216)) (.node (.leaf 15360) (.leaf 11264))))) (.node (.node (.node (.node (.leaf 2176) (.leaf 2048)) (.node (.leaf 3200) (.leaf 3072))) (.node (.node (.leaf 2048) (.leaf 3072)) (.node (.leaf 3072) (.leaf 11264)))) (.node (.node (.node (.leaf 10368) (.leaf 10240)) (.node (.leaf 11392) (.leaf 11264))) (.node (.node (.leaf 10240) (.leaf 11264)) (.node (.leaf 11264) (.leaf 11776)))))) (.node (.node (.node (.node (.node (.leaf 7168) (.leaf 6144)) (.node (.leaf 7176) (.leaf 7168))) (.node (.node (.leaf 7200) (.leaf 7168)) (.node (.leaf 7208) (.leaf 7200)))) (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 15392) (.leaf 15360)) (.node (.leaf 15400) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 7296) (.leaf 7168)) (.node (.leaf 7304) (.leaf 7176))) (.node (.node (.leaf 7168) (.leaf 6144)) (.node (.leaf 7176) (.leaf 7168)))) (.node (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 15496) (.leaf 15368))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360)))))))
def blk_2 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 12288)) (.node (.leaf 6144) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 0) (.leaf 8192)) (.node (.leaf 2048) (.leaf 10240))) (.node (.node (.leaf 1024) (.leaf 9216)) (.node (.leaf 3072) (.leaf 11264)))) (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))))) (.node (.node (.node (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168))) (.node (.node (.leaf 5168) (.leaf 5152)) (.node (.leaf 7216) (.leaf 7200)))) (.node (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))) (.node (.node (.leaf 13360) (.leaf 13344)) (.node (.leaf 15408) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 5120) (.leaf 4096)) (.node (.leaf 7168) (.leaf 6144))) (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168)))) (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))))))
def blk_3 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 6144) (.leaf 4096)) (.node (.leaf 7168) (.leaf 6144))) (.node (.node (.leaf 7168) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168)))) (.node (.node (.node (.leaf 14336) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 2048) (.leaf 0)) (.node (.leaf 3072) (.leaf 2048))) (.node (.node (.leaf 3072) (.leaf 1024)) (.node (.leaf 7168) (.leaf 3072)))) (.node (.node (.node (.leaf 10240) (.leaf 8192)) (.node (.leaf 11264) (.leaf 10240))) (.node (.node (.leaf 11264) (.leaf 9216)) (.node (.leaf 15360) (.leaf 11264)))))) (.node (.node (.node (.node (.node (.leaf 7200) (.leaf 7168)) (.node (.leaf 7208) (.leaf 7200))) (.node (.node (.leaf 7216) (.leaf 7200)) (.node (.leaf 7224) (.leaf 7216)))) (.node (.node (.node (.leaf 15392) (.leaf 15360)) (.node (.leaf 15400) (.leaf 15392))) (.node (.node (.leaf 15408) (.leaf 15392)) (.node (.leaf 15416) (.leaf 15408))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 6144)) (.node (.leaf 7176) (.leaf 7168))) (.node (.node (.leaf 7200) (.leaf 7168)) (.node (.leaf 7208) (.leaf 7200)))) (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 15392) (.leaf 15360)) (.node (.leaf 15400) (.leaf 15392)))))))
def blk_4 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 10240) (.leaf 14336))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 11264) (.leaf 15360)))) (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 11264) (.leaf 15360))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 14336) (.leaf 14848)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13408) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 15360) (.leaf 14336)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360)))))))
def blk_5 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 8192)) (.node (.leaf 11264) (.leaf 10240))) (.node (.node (.leaf 11264) (.leaf 9216)) (.node (.leaf 15360) (.leaf 11264)))) (.node (.node (.node (.leaf 14336) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 10368) (.leaf 10240)) (.node (.leaf 11392) (.leaf 11264))) (.node (.node (.leaf 10240) (.leaf 11264)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 15488) (.leaf 15360))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15872)))))) (.node (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 15392) (.leaf 15360)) (.node (.leaf 15400) (.leaf 15392)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 15456) (.leaf 15392)) (.node (.leaf 15464) (.leaf 15400))))) (.node (.node (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 15496) (.leaf 15368))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360)))) (.node (.node (.node (.leaf 15552) (.leaf 15488)) (.node (.leaf 15560) (.leaf 15496))) (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368)))))))
def blk_6 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 10240) (.leaf 14336))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 11264) (.leaf 15360)))) (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))))) (.node (.node (.node (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))) (.node (.node (.leaf 13360) (.leaf 13344)) (.node (.leaf 15408) (.leaf 15392)))) (.node (.node (.node (.leaf 13408) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392))) (.node (.node (.leaf 13424) (.leaf 13360)) (.node (.leaf 15472) (.leaf 15408))))) (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13408) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392)))))))
def blk_7 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 15392) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 10240) (.leaf 8192)) (.node (.leaf 11264) (.leaf 10240))) (.node (.node (.leaf 11264) (.leaf 9216)) (.node (.leaf 15360) (.leaf 11264)))) (.node (.node (.node (.leaf 14336) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360)))))) (.node (.node (.node (.node (.node (.leaf 15392) (.leaf 15360)) (.node (.leaf 15400) (.leaf 15392))) (.node (.node (.leaf 15408) (.leaf 15392)) (.node (.leaf 15416) (.leaf 15408)))) (.node (.node (.node (.leaf 15456) (.leaf 15392)) (.node (.leaf 15464) (.leaf 15400))) (.node (.node (.leaf 15472) (.leaf 15408)) (.node (.leaf 15480) (.leaf 15416))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 15392) (.leaf 15360)) (.node (.leaf 15400) (.leaf 15392)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 15456) (.leaf 15392)) (.node (.leaf 15464) (.leaf 15400)))))))
def blk_8 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 9472) (.leaf 9984)) (.node (.leaf 11520) (.leaf 12032))))) (.node (.node (.node (.node (.leaf 10240) (.leaf 10752)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780)))) (.node (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780))) (.node (.node (.leaf 11520) (.leaf 12032)) (.node (.leaf 11524) (.leaf 12036)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 9216)) (.node (.leaf 15360) (.leaf 11264))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15364)))) (.node (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15364))) (.node (.node (.leaf 15360) (.leaf 11264)) (.node (.leaf 15364) (.leaf 11268)))))))
def blk_9 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 10240) (.leaf 8192)) (.node (.leaf 11264) (.leaf 10240))) (.node (.node (.leaf 11264) (.leaf 9216)) (.node (.leaf 3072) (.leaf 11264)))) (.node (.node (.node (.leaf 11264) (.leaf 9216)) (.node (.leaf 11268) (.leaf 11264))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))))) (.node (.node (.node (.node (.leaf 10368) (.leaf 10240)) (.node (.leaf 11392) (.leaf 11264))) (.node (.node (.leaf 10240) (.leaf 11264)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 11392) (.leaf 11264)) (.node (.leaf 11396) (.leaf 11268))) (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780)))))) (.node (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 15360)) (.node (.leaf 7176) (.leaf 7168)))) (.node (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15368))) (.node (.node (.leaf 15360) (.leaf 11264)) (.node (.leaf 15368) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 15496) (.leaf 15368))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360)))) (.node (.node (.node (.leaf 15492) (.leaf 15364)) (.node (.leaf 15500) (.leaf 15372))) (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15364)))))))
def blk_10 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 9472) (.leaf 9984)) (.node (.leaf 11520) (.leaf 12032)))))) (.node (.node (.node (.node (.node (.leaf 5120) (.leaf 4096)) (.node (.leaf 7168) (.leaf 6144))) (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168)))) (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 9216)) (.node (.leaf 15360) (.leaf 11264)))))))
def blk_11 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15364) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 10240) (.leaf 8192)) (.node (.leaf 11264) (.leaf 10240))) (.node (.node (.leaf 11264) (.leaf 9216)) (.node (.leaf 3072) (.leaf 11264)))) (.node (.node (.node (.leaf 11264) (.leaf 9216)) (.node (.leaf 11268) (.leaf 11264))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))))) (.node (.node (.node (.node (.node (.leaf 7168) (.leaf 6144)) (.node (.leaf 7176) (.leaf 7168))) (.node (.node (.leaf 7200) (.leaf 7168)) (.node (.leaf 7208) (.leaf 7200)))) (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 15392) (.leaf 15360)) (.node (.leaf 15400) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 15360)) (.node (.leaf 7176) (.leaf 7168)))) (.node (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15364))) (.node (.node (.leaf 15360) (.leaf 11264)) (.node (.leaf 15368) (.leaf 15360)))))))
def blk_12 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 14848)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876)))) (.node (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876))) (.node (.node (.leaf 15616) (.leaf 16128)) (.node (.leaf 15620) (.leaf 16132)))))) (.node (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15368))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15364) (.leaf 15360)))) (.node (.node (.node (.leaf 15428) (.leaf 15364)) (.node (.leaf 15436) (.leaf 15372))) (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15428) (.leaf 15364)))))))
def blk_13 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 14336) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15364) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 14464) (.leaf 14336)) (.node (.leaf 15488) (.leaf 15360))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 15488) (.leaf 15360)) (.node (.leaf 15492) (.leaf 15364))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876)))))) (.node (.node (.node (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15368))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360)))) (.node (.node (.node (.leaf 15428) (.leaf 15364)) (.node (.leaf 15436) (.leaf 15372))) (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))))) (.node (.node (.node (.node (.leaf 15492) (.leaf 15488)) (.node (.leaf 15500) (.leaf 15496))) (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15368)))) (.node (.node (.node (.leaf 15556) (.leaf 15492)) (.node (.leaf 15564) (.leaf 15500))) (.node (.node (.leaf 15428) (.leaf 15364)) (.node (.leaf 15436) (.leaf 15372)))))))
def blk_14 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12800) (.leaf 13056)) (.node (.leaf 14848) (.leaf 12800))) (.node (.node (.leaf 13824) (.leaf 12800)) (.node (.leaf 15872) (.leaf 14848)))) (.node (.node (.node (.leaf 13824) (.leaf 12800)) (.node (.leaf 15872) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13408) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360)))))))
def blk_15 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 12288))) (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336)))) (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15364) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))))) (.node (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 15392) (.leaf 15360)) (.node (.leaf 15400) (.leaf 15392)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 15456) (.leaf 15392)) (.node (.leaf 15464) (.leaf 15400))))) (.node (.node (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15368))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360)))) (.node (.node (.node (.leaf 15428) (.leaf 15364)) (.node (.leaf 15436) (.leaf 15372))) (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368)))))))
def blk_16 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 9472) (.leaf 9984)) (.node (.leaf 11520) (.leaf 12032))))) (.node (.node (.node (.node (.leaf 10240) (.leaf 10752)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780)))) (.node (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780))) (.node (.node (.leaf 11520) (.leaf 12032)) (.node (.leaf 11524) (.leaf 12036)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13568) (.leaf 13312)) (.node (.leaf 15616) (.leaf 15360))) (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15364)))) (.node (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15364))) (.node (.node (.leaf 13568) (.leaf 15616)) (.node (.leaf 15616) (.leaf 15620)))))))
def blk_17 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 8192)) (.node (.leaf 2048) (.leaf 10240))) (.node (.node (.leaf 1024) (.leaf 9216)) (.node (.leaf 3072) (.leaf 11264)))) (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))))) (.node (.node (.node (.node (.leaf 2048) (.leaf 10240)) (.node (.leaf 3072) (.leaf 11264))) (.node (.node (.leaf 3072) (.leaf 11264)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 10240) (.leaf 10752)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780)))))) (.node (.node (.node (.node (.node (.leaf 5120) (.leaf 4096)) (.node (.leaf 7168) (.leaf 6144))) (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168)))) (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 6144)) (.node (.leaf 7176) (.leaf 7168))) (.node (.node (.leaf 5120) (.leaf 7168)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15364)))))))
def blk_18 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 9472) (.leaf 9984)) (.node (.leaf 11520) (.leaf 12032)))))) (.node (.node (.node (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))) (.node (.node (.leaf 13360) (.leaf 13344)) (.node (.leaf 15408) (.leaf 15392)))) (.node (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616))) (.node (.node (.leaf 13616) (.leaf 13600)) (.node (.leaf 15664) (.leaf 15648))))) (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13568) (.leaf 13312)) (.node (.leaf 15616) (.leaf 15360))) (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616)))))))
def blk_19 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 12288)) (.node (.leaf 6144) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 0) (.leaf 8192)) (.node (.leaf 2048) (.leaf 10240))) (.node (.node (.leaf 1024) (.leaf 9216)) (.node (.leaf 3072) (.leaf 11264)))) (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))))) (.node (.node (.node (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168))) (.node (.node (.leaf 5168) (.leaf 5152)) (.node (.leaf 7216) (.leaf 7200)))) (.node (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))) (.node (.node (.leaf 13360) (.leaf 13344)) (.node (.leaf 15408) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 5120) (.leaf 4096)) (.node (.leaf 7168) (.leaf 6144))) (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168)))) (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))))))
def blk_20 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 14848)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876)))) (.node (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876))) (.node (.node (.leaf 15616) (.leaf 16128)) (.node (.leaf 15620) (.leaf 16132)))))) (.node (.node (.node (.node (.node (.leaf 13568) (.leaf 13312)) (.node (.leaf 15616) (.leaf 15360))) (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616)))) (.node (.node (.node (.leaf 13632) (.leaf 13568)) (.node (.leaf 15680) (.leaf 15616))) (.node (.node (.leaf 13664) (.leaf 13600)) (.node (.leaf 15712) (.leaf 15648))))) (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13568) (.leaf 13312)) (.node (.leaf 15616) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13632) (.leaf 13568)) (.node (.leaf 15680) (.leaf 15616)))))))
def blk_21 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 10240) (.leaf 14336))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 11264) (.leaf 15360)))) (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 10240) (.leaf 14336)) (.node (.leaf 11264) (.leaf 15360))) (.node (.node (.leaf 11264) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 14336) (.leaf 14848)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13408) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 15360) (.leaf 14336)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360)))))))
def blk_22 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12544) (.leaf 13056)) (.node (.leaf 14592) (.leaf 15104))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128)))) (.node (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128))) (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128)))))) (.node (.node (.node (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616))) (.node (.node (.leaf 13616) (.leaf 13600)) (.node (.leaf 15664) (.leaf 15648)))) (.node (.node (.node (.leaf 13664) (.leaf 13600)) (.node (.leaf 15712) (.leaf 15648))) (.node (.node (.leaf 13680) (.leaf 13616)) (.node (.leaf 15728) (.leaf 15664))))) (.node (.node (.node (.node (.leaf 13568) (.leaf 13312)) (.node (.leaf 15616) (.leaf 15360))) (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616)))) (.node (.node (.node (.leaf 13632) (.leaf 13568)) (.node (.leaf 15680) (.leaf 15616))) (.node (.node (.leaf 13664) (.leaf 13600)) (.node (.leaf 15712) (.leaf 15648)))))))
def blk_23 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 8192) (.leaf 12288)) (.node (.leaf 10240) (.leaf 14336))) (.node (.node (.leaf 9216) (.leaf 13312)) (.node (.leaf 11264) (.leaf 15360)))) (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))))) (.node (.node (.node (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))) (.node (.node (.leaf 13360) (.leaf 13344)) (.node (.leaf 15408) (.leaf 15392)))) (.node (.node (.node (.leaf 13408) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392))) (.node (.node (.leaf 13424) (.leaf 13360)) (.node (.leaf 15472) (.leaf 15408))))) (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13408) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392)))))))
def blk_24 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8704) (.leaf 8960)) (.node (.leaf 10752) (.leaf 11008))) (.node (.node (.leaf 9728) (.leaf 9984)) (.node (.leaf 11776) (.leaf 12032)))) (.node (.node (.node (.leaf 9728) (.leaf 9984)) (.node (.leaf 11776) (.leaf 12032))) (.node (.node (.leaf 9984) (.leaf 12032)) (.node (.leaf 12032) (.leaf 12036))))) (.node (.node (.node (.node (.leaf 10752) (.leaf 11008)) (.node (.leaf 11776) (.leaf 12032))) (.node (.node (.leaf 11776) (.leaf 12032)) (.node (.leaf 11780) (.leaf 12036)))) (.node (.node (.node (.leaf 11776) (.leaf 12032)) (.node (.leaf 11780) (.leaf 12036))) (.node (.node (.leaf 12032) (.leaf 12036)) (.node (.leaf 12036) (.leaf 12037)))))) (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12544)) (.node (.leaf 14336) (.leaf 14592))) (.node (.node (.leaf 13312) (.leaf 13568)) (.node (.leaf 15360) (.leaf 15616)))) (.node (.node (.node (.leaf 13312) (.leaf 13568)) (.node (.leaf 15360) (.leaf 15616))) (.node (.node (.leaf 13568) (.leaf 9472)) (.node (.leaf 15616) (.leaf 11520))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 14592)) (.node (.leaf 15360) (.leaf 15616))) (.node (.node (.leaf 15360) (.leaf 15616)) (.node (.leaf 15364) (.leaf 15620)))) (.node (.node (.node (.leaf 15360) (.leaf 15616)) (.node (.leaf 15364) (.leaf 15620))) (.node (.node (.leaf 15616) (.leaf 11520)) (.node (.leaf 15620) (.leaf 11524)))))))
def blk_25 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 9472) (.leaf 9984)) (.node (.leaf 11520) (.leaf 12032))))) (.node (.node (.node (.node (.leaf 10240) (.leaf 10752)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780)))) (.node (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780))) (.node (.node (.leaf 11520) (.leaf 12032)) (.node (.leaf 11524) (.leaf 12036)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 9216)) (.node (.leaf 15360) (.leaf 11264))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 7168) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15364)))) (.node (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15364))) (.node (.node (.leaf 15360) (.leaf 11264)) (.node (.leaf 15364) (.leaf 11268)))))))
def blk_26 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12800) (.leaf 13056)) (.node (.leaf 14848) (.leaf 15104))) (.node (.node (.leaf 13824) (.leaf 14080)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 13824) (.leaf 14080)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 14080) (.leaf 9984)) (.node (.leaf 16128) (.leaf 12032))))) (.node (.node (.node (.node (.leaf 8704) (.leaf 8960)) (.node (.leaf 10752) (.leaf 11008))) (.node (.node (.leaf 9728) (.leaf 9984)) (.node (.leaf 11776) (.leaf 12032)))) (.node (.node (.node (.leaf 9728) (.leaf 9984)) (.node (.leaf 11776) (.leaf 12032))) (.node (.node (.leaf 9984) (.leaf 12032)) (.node (.leaf 12032) (.leaf 12036)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13568) (.leaf 13312)) (.node (.leaf 15616) (.leaf 15360))) (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 12544)) (.node (.leaf 14336) (.leaf 14592))) (.node (.node (.leaf 13312) (.leaf 13568)) (.node (.leaf 15360) (.leaf 15616)))) (.node (.node (.node (.leaf 13312) (.leaf 13568)) (.node (.leaf 15360) (.leaf 15616))) (.node (.node (.leaf 13568) (.leaf 9472)) (.node (.leaf 15616) (.leaf 11520)))))))
def blk_27 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 9472) (.leaf 9984)) (.node (.leaf 11520) (.leaf 12032)))))) (.node (.node (.node (.node (.node (.leaf 5120) (.leaf 4096)) (.node (.leaf 7168) (.leaf 6144))) (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168)))) (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 5120) (.leaf 13312)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 13312)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 9216)) (.node (.leaf 15360) (.leaf 11264)))))))
def blk_28 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12800) (.leaf 13056)) (.node (.leaf 14848) (.leaf 15104))) (.node (.node (.leaf 13824) (.leaf 14080)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 13824) (.leaf 14080)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 14080) (.leaf 9984)) (.node (.leaf 16128) (.leaf 12032))))) (.node (.node (.node (.node (.leaf 14848) (.leaf 15104)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15876) (.leaf 16132)))) (.node (.node (.node (.leaf 15872) (.leaf 16128)) (.node (.leaf 15876) (.leaf 16132))) (.node (.node (.leaf 16128) (.leaf 12032)) (.node (.leaf 16132) (.leaf 12036)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13568) (.leaf 13312)) (.node (.leaf 15616) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13632) (.leaf 13568)) (.node (.leaf 15680) (.leaf 15616))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15364) (.leaf 15360))) (.node (.node (.leaf 15616) (.leaf 15360)) (.node (.leaf 15620) (.leaf 15616)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15428) (.leaf 15364))) (.node (.node (.leaf 15680) (.leaf 15616)) (.node (.leaf 15684) (.leaf 15620)))))))
def blk_29 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 14336) (.leaf 14848)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876)))) (.node (.node (.node (.leaf 15360) (.leaf 15872)) (.node (.leaf 15364) (.leaf 15876))) (.node (.node (.leaf 15616) (.leaf 16128)) (.node (.leaf 15620) (.leaf 16132)))))) (.node (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 15364) (.leaf 15360)) (.node (.leaf 15372) (.leaf 15368))) (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15364) (.leaf 15360)))) (.node (.node (.node (.leaf 15428) (.leaf 15364)) (.node (.leaf 15436) (.leaf 15372))) (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15428) (.leaf 15364)))))))
def blk_30 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 13056) (.leaf 13058)) (.node (.leaf 15104) (.leaf 13056))) (.node (.node (.leaf 14080) (.leaf 13056)) (.node (.leaf 16128) (.leaf 15104)))) (.node (.node (.node (.leaf 14080) (.leaf 13056)) (.node (.leaf 16128) (.leaf 15104))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128))))) (.node (.node (.node (.node (.leaf 12800) (.leaf 13056)) (.node (.leaf 14848) (.leaf 15104))) (.node (.node (.leaf 13824) (.leaf 14080)) (.node (.leaf 15872) (.leaf 16128)))) (.node (.node (.node (.leaf 13824) (.leaf 14080)) (.node (.leaf 15872) (.leaf 16128))) (.node (.node (.leaf 14080) (.leaf 9984)) (.node (.leaf 16128) (.leaf 12032)))))) (.node (.node (.node (.node (.node (.leaf 13568) (.leaf 12544)) (.node (.leaf 15616) (.leaf 14592))) (.node (.node (.leaf 13600) (.leaf 13568)) (.node (.leaf 15648) (.leaf 15616)))) (.node (.node (.node (.leaf 13632) (.leaf 13568)) (.node (.leaf 15680) (.leaf 15616))) (.node (.node (.leaf 13664) (.leaf 13600)) (.node (.leaf 15712) (.leaf 15648))))) (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13568) (.leaf 13312)) (.node (.leaf 15616) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13632) (.leaf 13568)) (.node (.leaf 15680) (.leaf 15616)))))))
def blk_31 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12800) (.leaf 13056)) (.node (.leaf 14848) (.leaf 12800))) (.node (.node (.leaf 13824) (.leaf 12800)) (.node (.leaf 15872) (.leaf 14848)))) (.node (.node (.node (.leaf 13824) (.leaf 12800)) (.node (.leaf 15872) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 12800)) (.node (.leaf 14336) (.leaf 14848))) (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872)))) (.node (.node (.node (.leaf 13312) (.leaf 13824)) (.node (.leaf 15360) (.leaf 15872))) (.node (.node (.leaf 13568) (.leaf 14080)) (.node (.leaf 15616) (.leaf 16128)))))) (.node (.node (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360)))) (.node (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360))) (.node (.node (.leaf 13408) (.leaf 13344)) (.node (.leaf 15456) (.leaf 15392))))) (.node (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336)))) (.node (.node (.node (.leaf 15424) (.leaf 15360)) (.node (.leaf 15432) (.leaf 15368))) (.node (.node (.leaf 13376) (.leaf 13312)) (.node (.leaf 15424) (.leaf 15360)))))))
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
def R_pk_28 : Nat := 3491563396592022353137730630827855862519522123308777385158431333647213682948350879425928350361543373225523318878471550984533702097450263638269614887185
theorem realized_r_28 : RealizedHEC7Vector (rayOf R_pk_28) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_28 1985229328 1985229328 346970412401428223516405027362436176388960870557221788947642437855439803258058225471620931125746811612274614261725538085605251374605824182049734182707111696350760804008524556447178610003870852434394710097530946651948826369243859928805949294055545841913043574453640016829540625285792411882332225797439488256 rfl rfl rfl rfl
def R_pk_29 : Nat := 3490764424024803335243140640688134432309373089197828543233537211131208710754194621649577802887206470304290505665611364292715367075634794482150945063185
theorem realized_r_29 : RealizedHEC7Vector (rayOf R_pk_29) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_29 1936015888 1967350288 346970412400787050185855883516130963598324507187748911077021533246574634747282474177125315404739373136083856792814479440192592884295078771318404613126299653960441770609349252061156266873088539477541695523357783320543269874446232242887788887777215942737153983838878301721854848097564089096749517703078871296 rfl rfl rfl rfl
def R_pk_30 : Nat := 3478826661747563870081211666502699270246413262168788505397820254475403017931244928158039645203318527328860531684667581613254205772442156210062503251985
theorem realized_r_30 : RealizedHEC7Vector (rayOf R_pk_30) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_30 1985160208 1985102608 346970412075070910901673402706061976840350916099827672121791338073384507420770244502792320847559354373022361004003453913664614371189183815302715606939229097965173667939864820638826766271170328673896441573522005099484664021226380749897705061234710971705779474270428280012064172846258592542992601361307402496 rfl rfl rfl rfl
def R_pk_31 : Nat := 59344643064044674082707238183013361896321286489801645213359123535638231210985972149579575163135444038771923724272236593689871307559781756529320617054225
theorem realized_r_31 : RealizedHEC7Vector (rayOf R_pk_31) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_31 929375248 1698853648 8326211467643750657504347419509845602253761857481753087139169175211696161678969074419658426238620030564381101905907170196747029129612008276335997083440242267528784522362670938988997476585536818545718003430807902341593039911620107920688331854202842035086795313066058337293175353810720004153676769637171456 rfl rfl rfl rfl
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
def R_pk_36 : Nat := 3286230373456185971234156359067950423126273416746224412951401952469070397537284154131795661599260247490675363975602367969111637437052654188504512790785
theorem realized_r_36 : RealizedHEC7Vector (rayOf R_pk_36) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_36 1983009088 1982944288 346970286996240228325641710883049953335104767773342085023910423299472416215016965270982696510024972338908111542210940388154360680880483023179661462281357271994452397351459820327764770470743847541496110486799835278656775647889933945189163867645757735811893406746301986431752456196268762517264749481307472896 rfl rfl rfl rfl
def R_pk_37 : Nat := 3286227446816745608531245772442485778043787036561237954580189721481614676731856308962865867690894444273992380177276363679226338783132759624523335139585
theorem realized_r_37 : RealizedHEC7Vector (rayOf R_pk_37) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_37 1935823168 1966171168 346970286996240199203902575254042990296871069860625013682136605380074104645890150932049338467875049293654649464093883448673959547813507944744796575843856118370581505814544504735336806571852440233964344432847060093538224251253804325495170799013445350101127572573485237906075214577892182472078221412113908736 rfl rfl rfl rfl
def R_pk_38 : Nat := 59152093624938025285412659053220518788372802734202959809207474031520040798119609718753974627417380828894096687692675519609186148367452329351949836157185
theorem realized_r_38 : RealizedHEC7Vector (rayOf R_pk_38) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_38 929190208 1697739808 8326545009270461603874105634709945173896722143560208444204614966442949442821519024493239646716205893950938943849811238158499286111305122529585818150872536715010550226385724561958168068963705411548223782162487134637662602006886712193946241863555911466034607284610394410863015521448089033892824544597574656 rfl rfl rfl rfl
def R_pk_39 : Nat := 3286180620585699805284676386473633901191514427612653320617705006057612524490493306553258329795916095968705880131367196009342073372474920660056463638785
theorem realized_r_39 : RealizedHEC7Vector (rayOf R_pk_39) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_39 1931891008 1949394208 346970286996230258983610947219666273246422132909855318470328857685298755401582185688184448261245994408446150791038191532972043271200698069164120472194831270740627769142969813511148881432179666486467061265602933573698290444600689762423063227254752822437901041155231198628859048022638159479476167482189874176 rfl rfl rfl rfl
def R_pk_40 : Nat := 59152046798712561603568761158728530668730371829772479924494539460542963139151614877521627808308205655168055115424234108459245239098104068933171746439425
theorem realized_r_40 : RealizedHEC7Vector (rayOf R_pk_40) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_40 925258048 1680962848 8326545009285371934311547686275020749542023808695129100592636691338288972362827158969173216778801887852115747094340890638673055963398916605693175526029460600680308493901337072476844957435026828808479830549159165300655346554592171725711499700258775506030206430932192487818347357069885956289711631442707456 rfl rfl rfl rfl
def R_pk_41 : Nat := 59152043872073470123453517540320370008473500556119875012951424113583440199175772542426276809323952550362574939611999838951856400203016023028296117649665
theorem realized_r_41 : RealizedHEC7Vector (rayOf R_pk_41) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_41 846614848 1412527648 8326545009286381487934916157792177668130842908616277036218813151714268623446169160685401280530336680622642424985207104147921561386656905122334743289379958495364963235558796841004529620984171528170260431860018929075077398764548845099641349877235578965808335612976945605647513674292698329769187806990631936 rfl rfl rfl rfl
def R_pk_42 : Nat := 3274239931669019977419836825662732916891894135767166139022177627924298614394232077373093139151766224498231549865383475298025883742261057792747767926785
theorem realized_r_42 : RealizedHEC7Vector (rayOf R_pk_42) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_42 1935807808 1965122608 346970286344797922171767714341514370496646422837707488676063048934598646013146569377735763685288851862821754504785419018144650008750754804140730083854741101529390970575612674976598514872853132947762931086016662386036155766924762243498001052494426706768786821848182361592135892259837113053997501060525392896 rfl rfl rfl rfl
def R_pk_43 : Nat := 59140106111219322733364443526586131935669955035065652490764164122286043210361186783852141587291755291342149265469878759196234227672066424651897794269185
theorem realized_r_43 : RealizedHEC7Vector (rayOf R_pk_43) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_43 929174848 1696691248 8326546475015584926177542687899334198977931399241829883462708068521007278709330828943073016389993158716427740828312943529600547464856976350196048772676574080408710602406231897186638391742532314178471036154838517342132714847780841729523764382330538480986454040308947391277815548160405511509374001702306816 rfl rfl rfl rfl
def R_pk_44 : Nat := 59140056358354767571405215727289856906102747786512251311397766545952072768481689628130527608159239733371409635254004667087640127789871919602915782692865
theorem realized_r_44 : RealizedHEC7Vector (rayOf R_pk_44) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_44 846599488 1411479088 8326546475031504810238353210981566693212052164299621964611992113163506716416293393840907938258947348509723787680347448701003635971135952061145656097014937292629058848064404702208439449553898325701217656175302208746607111854222916086138534417887514065623871383653883382235682362059121208550647548338308096 rfl rfl rfl rfl
def R_pk_45 : Nat := 3273443885741241322228157422148476052978260611592476117980389852040127329231366472655845366437734022158291139716556132107591982916221166081253072502785
theorem realized_r_45 : RealizedHEC7Vector (rayOf R_pk_45) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_45 1931568448 1931568448 346970286341607111458155115306588197297912585538528845049259144803767379935277482769771693075493934837713377681720257008931662626993408528094067129381005292141764144270339121216467439030110434991950815865020960235311942954596231712790149259166741092679810412082288690591491030259059701436830756080758096896 rfl rfl rfl rfl
def R_pk_46 : Nat := 59139310065386440142016798579850621368143342708274993115153437003362314998321425421022413801154783850522773536399219585187969919135247647655935316393985
theorem realized_r_46 : RealizedHEC7Vector (rayOf R_pk_46) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_46 924935488 1663137088 8326546481392236243256926740563322052692729359960873625640601625071605523740679893438463848852730623457205127743153367115822792421698347513053538156391464888106685374697492658642611909024236005534419871589336194790738385589278578622405433958545905060571982467900786304484472667858036434918228204466799616 rfl rfl rfl rfl
def R_pk_47 : Nat := 59139307138747348661901549884537462117298644437518427356371269548551664302511550789962818079840915994149031737445545265369998474845286058850532812980225
theorem realized_r_47 : RealizedHEC7Vector (rayOf R_pk_47) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_47 846292288 1394701888 8326546481393245796880295212080478971281548459881875502855923433304370878283117841106484914783471747961589772793944351726807958771339564995686103596875101805311440674206251560984342702848850626443207957245943842357229029984994818918816195446252182810824173634980254291680893623827001325680421117301687296 rfl rfl rfl rfl
def R_pk_48 : Nat := 59139260312521884980057570759488331659315962631335246643701319126316536945117277198291977604466166361518150718367684567310195789221222222771635553828865
theorem realized_r_48 : RealizedHEC7Vector (rayOf R_pk_48) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_48 840394048 1126266448 8326546481661631744754251954849367180460145344426184045274791699914623983377226008871166141234882768940314027631575743316023545252996166883340398686576746688025874894661519804496361632826400734580459678205388313519726536614068297147119256165783780090332381968136105094408992908089279372638672345599640576 rfl rfl rfl rfl
def R_pk_49 : Nat := 218175897437332018985650510958124547653499376207270106504082131626425681144765531452178709626696778508011136245353955967812417089613734418920470745360
theorem realized_r_49 : RealizedHEC7Vector (rayOf R_pk_49) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_49 1983193348 1983927073 346927594077081172783060582661368737146658414304713051648807707273308097103843634666161270243313882687189567466119090310345354403930704663862689070770353583884114123456433719100832178173494255578785425993718026198157610839389755237070268289048879110664835410146368007477732160235644681296551551231596756996 rfl rfl rfl rfl
def R_pk_50 : Nat := 218172970797891656282739924332659902571008592500741429809937694646455144124384247163062857547237252922994294294998586071924500032052734129240792895760
theorem realized_r_50 : RealizedHEC7Vector (rayOf R_pk_50) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_50 1936007428 1967153953 346927594077081143661321447032327287041432211530518808965608159232275605298693202915293205428359012603610083373489982282053557318445684925451185637280647667210361353560909959818807630480354042420038420592233754703542408286014967264439544931727419809901401679786410113237670629777536644774433336930175352836 rfl rfl rfl rfl
def R_pk_51 : Nat := 56084039150449415335793974581403606872736986415418876536134634599891171166266136495782190213467204772273731664170484589128027780973046400523381959037200
theorem realized_r_51 : RealizedHEC7Vector (rayOf R_pk_51) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_51 929374468 1698722593 8465296999559219085913011923090317041388986624002325925270909192711190731628818777219056004524530218853536350905012677268950518974214070719639467780603825844983711276596580838466655087100879953622071376637924958210367252599931244901694877473981422506328350618173044213931114666403976471370302961039245316 rfl rfl rfl rfl
def R_pk_52 : Nat := 217423751101158804337629906787254915509718115137218980908179497489688537645128544052845367308240815635104718522403165382739543195024153041474789900560
theorem realized_r_52 : RealizedHEC7Vector (rayOf R_pk_52) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_52 1935823108 1966105633 346927594075172621365328857651564346091298819645957817647258004085676313024753155404147115584996961845100249665698324641162997598468578867278572215269143577451769297326557202580337140371733126476145235190124934754842638580432002797882456795919860946243855728395845134098390207774128076210060147859868680196 rfl rfl rfl rfl
def R_pk_53 : Nat := 56083289930752682569026577256168753577769895975259082490259835215024160088184968153498735881074763712652042098090647031438359969315923269908648482111760
theorem realized_r_53 : RealizedHEC7Vector (rayOf R_pk_53) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_53 929190148 1697674273 8465297002740089579233985183784195600194541850258967645819500400480751116443642709509464458657627988223224834519297842615832411749447669888430900196320695310879124660968618629070569423595273545825650315025539761609702640060455379506451535723677812067168057803182112020592347157126073066038451090317443076 rfl rfl rfl rfl
def R_pk_54 : Nat := 56083240177882196408733429767048184629138192597546783647878094984732377938904720552712477884628893981513163682248293168113939691570001644566310413140240
theorem realized_r_54 : RealizedHEC7Vector (rayOf R_pk_54) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_54 846614788 1412462113 8465297002756009463294795714557044033757246724724245375868583449041292601322569144048322789266190542988161727233575297767796582311629688028377518833720733647373201807849195376023554997830700842146928363253634474651863904663851866443180851643023303827587291805742358106270491084864020315802279624694628356 rfl rfl rfl rfl
def R_pk_55 : Nat := 205439162592873535929131546632966699440240569538865064928930537029968842153193806361241975859584644477429650146809695937999176075578368829327081017360
theorem realized_r_55 : RealizedHEC7Vector (rayOf R_pk_55) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_55 1982993668 1981830193 346927593423730373454929660786244338049648059901249843477199924470825665417631064719908319785067558123965090736953341470947766846564902193093676312864167738399277000984038480686843079467270531045392020708117100998469061919506461237081176196064896845076172419263521496942851946342569385085878235463871168516 rfl rfl rfl rfl
def R_pk_56 : Nat := 205436235953433173226220960007502054357749785832336384229814227082467516616986225288984483664816741962491910839430624621904823977615332760945910943760
theorem realized_r_56 : RealizedHEC7Vector (rayOf R_pk_56) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_56 1935807748 1965057073 346927593423730344333190525157202887944421857127055593491079877225320033987192147225278172699839698464992173113067999963845384035153355018290094305865494039701424162890990737456323934613060219692161875287876188696280560062074857248408970527275025264409072657394228296652082837119945085607090231416478564356 rfl rfl rfl rfl
def R_pk_57 : Nat := 56071302415604958300737862988426071952836735121793702628360934831711081665362138995850140926603361469760030911584323086804219052378045067007213921439760
theorem realized_r_57 : RealizedHEC7Vector (rayOf R_pk_57) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_57 929174788 1696625713 8465298468485212901539158027890003798601908853932938660129878709999219154740167826232009422443318409897645818438225936495980289348926324724753945313312477334765171748888128237761877426022195402759524928904248214838302653516864741444616616089270187527848898406717900809306535539176922841906900840378335236 rfl rfl rfl rfl
def R_pk_58 : Nat := 205389409722387369979651574038650177505406720606006065199163540823025088779461938543752942257768990755998807136326029062206620386399794001268412780560
theorem realized_r_58 : RealizedHEC7Vector (rayOf R_pk_58) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_58 1931875588 1948280113 346927593423720404112898897096340103443729186561812699421368007080123031255188958406276484426701146067289174886928841545809233323818617134624790576634706814905706577185743489335019733354730657921803961352689833139599531095894706788624134580894845670302305112820831619534821186679670830549475676892390817796 rfl rfl rfl rfl
def R_pk_59 : Nat := 56071255589373912502814819435000863674699827877020769977605471952401867548447860228696202380794161202349883786709648086714133115849997168406799332675600
theorem realized_r_59 : RealizedHEC7Vector (rayOf R_pk_59) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_59 925242628 1679848753 8465298468500123231976600088283768524328455057225592269152607918368443180179883819083125037803504223241161619941657788264603499216643258682714834751452656423303096296762626403719066678550827657157690111814343414082305457592106821094553116658166950517098515417534899855377236452779505629820971282021548036 rfl rfl rfl rfl
def R_pk_60 : Nat := 56071252662734472140444629212909376754537051832092578651173554880388755492344355492598400700824258767572217671079045865114889530443482109848372094439440
theorem realized_r_60 : RealizedHEC7Vector (rayOf R_pk_60) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_60 846599428 1411413553 8465298468501132785599968558662852232164613728399939879314047617930940896701406689470904087920836054534819472480381792958496996931716881597757116716289138895195096222875201895248650688247950455672700839137173531015643674025464557827830601627516833072253039920854064744981306684221704519425007385242304516 rfl rfl rfl rfl
def R_pk_61 : Nat := 204640190025654518034541556493245190444116243242482591024666989973479360126315318304359398820338644171780952298041840866872289176981305748899478175760
theorem realized_r_61 : RealizedHEC7Vector (rayOf R_pk_61) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_61 1931568388 1931502913 346927593420539533619577912534924112770652675606003169417925847631973250782341925516717460967824430273221119200431167365551365316822329058354541893085667226880945420374949561016382764578209103769637177751805693614094615927557426035512379385539137003654561845180103549638348220507042224764394275883735908356 rfl rfl rfl rfl
def R_pk_62 : Nat := 56070506369677179736046122422163838685590506136639216017527515990257890531540130192558029924251522218440219386062852206097586537223681755443424692076560
theorem realized_r_62 : RealizedHEC7Vector (rayOf R_pk_62) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_62 924935428 1663071553 8465298474861864218618548869815948064793756656510940922933663417085511142882948267794224127950292973522449487573596586295628440854449785547493441494135687203256787259270583877467897345550767925379372450555451125307411235973343594732313376505044134690498134711264820856379293219654419317376221106355372036 rfl rfl rfl rfl
def R_pk_63 : Nat := 56070503443037739373675932198837713542467426921210910382127896227600058392587401374409071955287977868726185893887735960977206840443223440454942613110800
theorem realized_r_63 : RealizedHEC7Vector (rayOf R_pk_63) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_63 846292228 1394636353 8465298474862873772241917340195031772629915327685288533085526927163369160921390171312243069064381571127624567706542428429072639367489475411895992013380659533763393773007869004656634171004010602823082107081652317815499449765001781821577861859167568907546166378201381528393966906951191214634278692986355716 rfl rfl rfl rfl
def R_pk_64 : Nat := 56070456616806693575752888625581128808030650000279891643578708879810027944907460789308435517518404342650637783266804458078872114971211985446772145127440
theorem realized_r_64 : RealizedHEC7Vector (rayOf R_pk_64) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_64 840393988 1126200913 8465298475131259720115873809274556329289931529397831517455757189005603402509055721664130044274946764301253649627235577017220294551418072941662743937527687449062433244192285108621291716836812883556443288532159354474955429457585894505060220554649137727307217881925769920024429425084972407448518291003604996 rfl rfl rfl rfl
def R_pk_65 : Nat := 13638920229274292273755642712474632504550931472191311506026546520386233714473855388652419798759212453704302652041983904601707216933114028099525218560
theorem realized_r_65 : RealizedHEC7Vector (rayOf R_pk_65) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_65 1982992468 1980781618 346927384962201723170292960528408644175199969026315458724155871787153056816516936087151393715732291959080466076232070642473596711457444710011712625744165222656648096746872394271614965696487322565683536595862294098667439487715320443784044308191475389183252199662021956903157524323235865490388117184443319556 rfl rfl rfl rfl
def R_pk_66 : Nat := 55879452420370872987664888530184996175928442529283745723972001168421018497220382721605094756759359465545836362197772192200367788633831746843938849296640
theorem realized_r_66 : RealizedHEC7Vector (rayOf R_pk_66) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_66 846598228 1410364978 8465882160781353579620312783244711622311432920761501001992982920759571145873351288333017936894189403421169393718597649723267405418173788549259756690159235698934804168907436354597776125793435726944310761786641955788470867990947232149342111336084222384544499098436200052221035822345924683207540306788484356 rfl rfl rfl rfl
def R_pk_67 : Nat := 12839947662055274379165652572753123508426605175808837584032909926517743417929202899359092089401152624293438762490768046383842400812845873622934421760
theorem realized_r_67 : RealizedHEC7Vector (rayOf R_pk_67) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_67 1931567188 1930454338 346927384959010883334941212277088418883846928165513171918949625081535897266322981741796045330862328831256203234884076566147386972626238197801207913972719327332252641836579137129115619538975567362925104821415778084135444943361848417657242865122429860285660805461193241037331114819243196854564808925340763396 rfl rfl rfl rfl
def R_pk_68 : Nat := 55878706127313580498423983711351802153149560421245261987007270454320173805295291237250587804126243685915949309922299486125317199486752754843800665391360
theorem realized_r_68 : RealizedHEC7Vector (rayOf R_pk_68) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_68 924934228 1662022978 8465882167142085012638893094397807461108441782906925582545069953870306553045066975235533660516125831082675669852698998910076145326687884620077933300312317428154623045804461581599406629302608021328433870700333470434912992773002774400541949908926224608946926233682816899226330847838729620557653698456585476 rfl rfl rfl rfl
def R_pk_69 : Nat := 55878703200674140135721078201641019535697726945375446072770129264597493602530234450713896846930769614196958973773194361252278360663689322615852454969600
theorem realized_r_69 : RealizedHEC7Vector (rayOf R_pk_69) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_69 846291028 1393587778 8465882167143094566262261564776891168943502650916699804252937814506341237524215445385412399844350709380260519406145445101969714174384341085034400946809536041425361563982617991569795175386157553104833021223199220650772781342840859947473403308049548379326859174283713275733556533287655703879172900123575556 rfl rfl rfl rfl
def R_pk_70 : Nat := 55878656374443094332474590046229915212000881857380262872820599083769894133853046371409532597450320536042101359568440782311397362509995991776223883690240
theorem realized_r_70 : RealizedHEC7Vector (rayOf R_pk_70) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_70 840392788 1125152338 8465882167411480514136218033856415725338540534505928915055303891076474853116417750919179203561507217889737591425514017618777554255463945580140615963675532922887155324945815238422491876747999054403475390180969704696670969828386919657139057684106807859548990446037428651119106569807581579946805188678911236 rfl rfl rfl rfl
def R_pk_71 : Nat := 852432514329643267756705793000262356458275870926172303836694429678861686318904923185229267401063739487045847281156932242219657716428316895402332160
theorem realized_r_71 : RealizedHEC7Vector (rayOf R_pk_71) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_71 1931544148 1913677123 346927383981847467786733134938574086150549744946914578397836716620280706073139957002314141648511752691747123704656345468966936072715698362284726400875349696653514824435712454760566203571713808788774959813084360800107390293279195800192942014905345468929861680966483062938389428242510035318313572309177599236 rfl rfl rfl rfl
def R_pk_72 : Nat := 55866718612165854867312666803394583958310103998061792871458918801428584702364951233988888618883191487827244039383605593983419150930037284969655223521280
theorem realized_r_72 : RealizedHEC7Vector (rayOf R_pk_72) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_72 924911188 1645245763 8465884610050623883149250292157246086986564727941130131260335989294901652984116345057588633067572691458391383790809990336969549992715906684178962818599519295088379237530897739681641536260226276769117958144860154898392494696491462591441693792407623256269447701290656268787878873509016444341451115500799236 rfl rfl rfl rfl
def R_pk_73 : Nat := 55866715685526414504609756218013440973230742292074987239405683242444585577974824394434855308144760730954056950162266146372940409118754315185682265477120
theorem realized_r_73 : RealizedHEC7Vector (rayOf R_pk_73) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_73 846267988 1376810563 8465884610051633436772618762536329794821625595950634144925838694012573331056292103927302169337184804686800922936058229970923498779405077865957861300705815354679294361969318842931446948936520686522080318243977480005265395728641176504739642766941426236199641367552881288865140544175965806445935788783174916 rfl rfl rfl rfl
def R_pk_74 : Nat := 55866668859295368701363186851876570767493445522207968554398643153435883363296515466853013401977004690332051286801763403633020963153548383449657732239360
theorem realized_r_74 : RealizedHEC7Vector (rayOf R_pk_74) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_74 840369748 1108375123 8465884610320019384646575231615854351216663479474429091955453499541287016743751353501391378822500644701384525788629998860802913092690561825203667093701512805630510241121689566559217711567101976680960761765488958793076661718287660490589254262789745323604060461016575478650326420806569090979014371701032196 rfl rfl rfl rfl
def R_pk_75 : Nat := 55865919639598635849418076835730422433120498638077907963720876318650353728539156139604930319399035180675716458713928442094974224834598919151350950461440
theorem realized_r_75 : RealizedHEC7Vector (rayOf R_pk_75) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_75 839939668 839939668 8465884682207692533700413617245709048846628358736710806143911086010717403490637379679558445458287018684564955281933888812215688869590299332053606352017817548927484725215409783111392229075442352468508749771002575034469726924550233163371047521258267037542879905124369065348957539722316115006244984262624516 rfl rfl rfl rfl
def R_pk_76 : Nat := 3492412512248319585342188671778643947486183223280942732786517892320103693916827314177364025926201142380266508302402229776042367387968316824231570645265
theorem realized_r_76 : RealizedHEC7Vector (rayOf R_pk_76) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_76 1985167888 1985167888 346970412400792049417740833162326285161770597741037711127367359735107453155264061767882306901720284887613166712703398499519740836301991270182689429946136479609803723041077231675408727445376768282009567733122439946386443430446309566598377962457836943920630481577045445602606154946415580193830281111591321856 rfl rfl rfl rfl
def R_pk_77 : Nat := 3492365686017273782095619285809792070633840175255852033681403305359145568942007131156493307688688294429740611458919235204173964873813660165057675272465
theorem realized_r_77 : RealizedHEC7Vector (rayOf R_pk_77) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_77 1983201808 1984123408 346970412400787079307595019145137926636558173734661273019062166371515754595876256250744963001739143405637790755785498887273824050766982376245339124087713303829314585408631593329929053208551856998430716007268615280111224977029657565014675241457844406608836139435414612909989555697010618180505590223631155456 rfl rfl rfl rfl
def R_pk_78 : Nat := 59358228938934090347310518161110974524217446441730065999114990696797627215201958271417930858072954367877297703272312958345615262375627469338863458066705
theorem realized_r_78 : RealizedHEC7Vector (rayOf R_pk_78) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_78 929382928 1698918928 8326210816201473625369486506981228959414398575067342772012578855110359615208845249884587531818813855563052384127609702618576777119455266892818878391296760007922453518871205511681247080504329433387502772688806888888336241731936833207395186090085543942667432645942211154597715367412069550176807259060961536 rfl rfl rfl rfl
def R_pk_79 : Nat := 3490814567113881549553008691499201008279909881221320376784117144596948266513101640391401482614686103109270320822328546231634584421280791011799183982865
theorem realized_r_79 : RealizedHEC7Vector (rayOf R_pk_79) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_79 1952666128 1966490128 346970412400153370849510974867617572646485001890390506291635708603144585200733766508499690583395768248813759957127459522640408788046547443095102173217648292432659429603812292532912044624548550862651394013060249066521791209962395334233833103046397629877442001104085175359876815905893760153347596387098951936 rfl rfl rfl rfl
def R_pk_80 : Nat := 115222546900498024441779766659917945519462512934568946929154692244666577399054889523186382553526914176286285857751400577961372343088199813296786952487185
theorem realized_r_80 : RealizedHEC7Vector (rayOf R_pk_80) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_80 1197691408 1698120208 11080029957887918360334502319258079350291569142224721220555274805870461946176917041212344659866916376737140083791930367601819364339755320166582475526627453272927028595159801300228798050456008138455882555576637680357180476887232867730748047167836430271107360852969609336663321685703003859179830867308708096 rfl rfl rfl rfl
def R_pk_81 : Nat := 3490867246623808078205399250718982170391148140350455892088285982207424649748865325561324250213422246606853414699453076589096063690795045305137753096465
theorem realized_r_81 : RealizedHEC7Vector (rayOf R_pk_81) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_81 1983140368 1983140368 346970412400150905208930824945028035409367900918477195198787526946494911160196201603777377698927173756171691299427423743350045581175188511100091945939266201964317344518971915643192353768753859765106405175377280505774731208174762243948175917765037044675641067063318953251231221286474068501229543289140674816 rfl rfl rfl rfl
def R_pk_82 : Nat := 3490767740882835746306439305530349131427566815995252527824795983470195910858505602088805034267328539978457979704134565925913505498509944337680529621265
theorem realized_r_82 : RealizedHEC7Vector (rayOf R_pk_82) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_82 1949717008 1949717008 346970412400145915684292253841835034858666365880825849129233635419488844755965955577329330296986541308557176973732116796544600409415390070425479565400673683926874420673034208685982611664356984428317630862295154796060879929326893393578727496402599379980327985868350184174126316619229516437886222570721771776 rfl rfl rfl rfl
def R_pk_83 : Nat := 115222500074272560765259394578137921930210637263693187755055361533424469894254345374204571780155418724279301920948065664784980515362204387785127857488145
theorem realized_r_83 : RealizedHEC7Vector (rayOf R_pk_83) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_83 1194742288 1681347088 11080029957897858580626130353634796400716417154977597436831360362481398400199964627791645595690044401393925590000685702092671472120070070582809602053690872338319449914679384281498308442192926169636839561824043050610270976565003771353801359886212803847350528873516201304476152896905358352005340200716861696 rfl rfl rfl rfl
def R_pk_84 : Nat := 59356630993894897348787079683553414242194147723423166202655060476812378441111868043151362022520807852243866011183427125795506371658862224697590590472465
theorem realized_r_84 : RealizedHEC7Vector (rayOf R_pk_84) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_84 880169488 1412854288 8326210816843588558817349023787351579428257019483886879378786206813873522184941025066183147524455595094235350797788951961883225074441333711299663806354027349861118734090770887197041864689113098197170643079225136721390094831933611121867721951052811269019506223630407805248946235235804057700503712681820416 rfl rfl rfl rfl
def R_pk_85 : Nat := 3504350274525559050504117645964079104643131536598756110890225462497617045068193016466947049680445919525404467964785625483684723921444149344897272386065
theorem realized_r_85 : RealizedHEC7Vector (rayOf R_pk_85) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_85 1936008208 1967285008 346970412075065911669788453059866655276904825546536995220989083339689005427745630241792286829264503576568265954506440886968283498762821027639701201260584802110739685897857450444743757064355990746529244919429981126609105171238325839909080772313889236145189208891228922281531665507444872195185667507315015936 rfl rfl rfl rfl
def R_pk_86 : Nat := 3478879731476082447093990303939229309239254946060233129885707887954090269274894560000516236020477465508179826719684402844400339268316377218403747893265
theorem realized_r_86 : RealizedHEC7Vector (rayOf R_pk_86) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_86 1983128848 1982092048 346970411911569197434829679260631572927238378456662155062279263107595879931917062668970824829289087542495893198888281142129991587228401641921696116269627599491175615589399199405173674468608599211956458275120502061076671597035630648094031930396255310472889202751348968590118450107403346529976227298667725056 rfl rfl rfl rfl
def R_pk_87 : Nat := 3478876804836642084391079717313764664156764162357903970577197183632743594693343958019300327804032878059975291371453689021198133420638257575181869518865
theorem realized_r_87 : RealizedHEC7Vector (rayOf R_pk_87) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_87 1935942928 1965318928 346970411911569168313090543631624609889004711909749785817318566059521831353420389440992254887848407004284664352144467555097907568926072160399276909627382500885860942462028065813720396844106820269132616329971228474462909829540376655027876930828561477610439572474451626420730996715379255090858076140428656896 rfl rfl rfl rfl
def R_pk_88 : Nat := 115210512560553859576033705895040688975449548111768790528305224297157326911942585070758100248015072836378993768586574775169909002177836301588043458940945
theorem realized_r_88 : RealizedHEC7Vector (rayOf R_pk_88) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_88 1194730768 1680298768 11080030935061274128828421722427721364975462078594509714444470499174235613738887880517141766872506762030840263909916847425186697194681024115412342940252692699782848860993959748100083890705615678085030393617256926196469152060608961110726358538128606298367231955493878705338936255435632804044899781485854976 rfl rfl rfl rfl
def R_pk_89 : Nat := 3478033932677817625952830927830655928008210174025469799537830112361121736212904086542909363342361416443182999602460016921126841816031968694869176680465
theorem realized_r_89 : RealizedHEC7Vector (rayOf R_pk_89) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_89 1933731088 1931830288 346970411909019501808287952813996686455031196637201223834516035421379517815195944712620638782212942960280429768021782392705300156833989587860472013566574264547423140946011186538295746138485263137953045279554634921679849511922758079301808642988332941081141415227704642722461126349472875800609397380649124096 rfl rfl rfl rfl
def R_pk_90 : Nat := 3287079489112483203438614400018737247228740929180220515333348484225644275361319882071710251188003239801703203816080959148277401685597769595144230801665
theorem realized_r_90 : RealizedHEC7Vector (rayOf R_pk_90) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_90 1983127888 1981043488 346970245142346277208305285653306251206256686979740452226736271543097328642804656139264453265886048612042729744454509575790796367782530082551549709543710875759606126459910033837413986114483953942384557707369950864291836415741242933383241550077823830520867302241542092691774766759777237308777494936530519296 rfl rfl rfl rfl
def R_pk_91 : Nat := 3287076562473042840735703813393272602146250145477891356024833960462069630129165228571528598023334695901830515537105575187643096129621510592197495492865
theorem realized_r_91 : RealizedHEC7Vector (rayOf R_pk_91) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_91 1935941968 1964270368 346970245142346248086566150024299288168022989067023380884962888905039227969063436389734266137781697762022006046218139144528337991930091215595602060168383133671191815541526268048650523543479536583253691097671434667024647755347340644897022390892637047699682530225442345344496693741662930825182341847391995136 rfl rfl rfl rfl
def R_pk_92 : Nat := 59152942742118613801951097654746811394411458143595631381030627025585696802773449808967643655658315538857363468614221881769212790248522959310133573849345
theorem realized_r_92 : RealizedHEC7Vector (rayOf R_pk_92) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_92 929309008 1695839008 8326586861892064523882142464233864852475435813657815982555779585270380436847562632337754220486059390273938725067651363243349373702578424959669988113247017218427189747208452788235921236753083150684610071512945477185284429579455379348390636554469859613530959372129287264020932176898712177495596563358090496 rfl rfl rfl rfl
def R_pk_93 : Nat := 3274243248527052388483135490504946355145889596289244258604725304468555727798530169728008920107549001084618574393071116923360914710586098953850251710465
theorem realized_r_93 : RealizedHEC7Vector (rayOf R_pk_93) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_93 1949439568 1914065968 346970244325493744998841361609012911779692804701526482847536198337414040985207185027775058797569616906062268797307455298624833794083609398450558805984505122115476998281868721359606194304577792473216034598367613848233592566594408857600781653359831750393445065074809746810306370752031209667580628509644948736 rfl rfl rfl rfl
def R_pk_94 : Nat := 218228967165850595998429148394654507842328667314236889543607564744719559529658853542903106053799446394785164633677909909349243160820482644108311073040
theorem realized_r_94 : RealizedHEC7Vector (rayOf R_pk_94) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_94 1984110853 1980056353 346916878991014289965161639002195432129730481909019605455421550511176640055524488017016552830645613931268397054319559400578708751632855921221551248888621950826756901316234977509635253531453714797617369583036826007243275726433272202378699709067318834090838509574132839770289581307805597987980439027051462661 rfl rfl rfl rfl
def R_pk_95 : Nat := 218975260223143085240628579314594849821128360971230593665660597058269475285164310088105650292832269747410452227510999640406887475106049289606923297040
theorem realized_r_95 : RealizedHEC7Vector (rayOf R_pk_95) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_95 1931886853 1946379553 346916878989729487370729573114215279388173003313861475056153177506539083693021163651915894457589556613011763516373153437149674654902787228256747327145849299955163700935893276021608971330124804848653136651114961129109178835496583305134533460447395915086352408976208425950879312108154361004599838395607351301 rfl rfl rfl rfl
def R_pk_96 : Nat := 56084841439874668218429311826277212241918423045471189344493369395541650586734567112938371040937781249629324708577166144437294210226563068389733371486480
theorem realized_r_96 : RealizedHEC7Vector (rayOf R_pk_96) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_96 925253893 1677948193 8476012088188193683979083720663972041554292359802676473338040844370563436546890316948561774440919483984944022866871801854316266874772708437011081240751274215097124380126327854477938238098101718562750678245261021245530584492915771072885178990516014920405779889347586418085188469360894333444743783577092101 rfl rfl rfl rfl
def R_pk_97 : Nat := 3491613929899692615807986759855671310447538865913609027924031803449133739411557118080789026986658648191685078154553239370884039155863281144813565579537
theorem realized_r_97 : RealizedHEC7Vector (rayOf R_pk_97) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_97 1969500688 1969500688 346970412401428213809158648819433855376216315041584334966962371912000811941323107872429923811204580846748564125355327726052420381822073440444700294396366870057335213383888148470023497675039069916755234365901153401277593557038775442692627969018132722150706706950259790784122072989429417552797248366647050496 rfl rfl rfl rfl
def R_pk_98 : Nat := 171089212442840092435952554169047273179872482086528945686062578333308041013460601352969613302034724006649875303560315582758504233708877276830898147365137
theorem realized_r_98 : RealizedHEC7Vector (rayOf R_pk_98) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_98 1466184208 1702113808 13833849096390988056277617322323889015061310982111230972140332729722222534874191584400669561533953632415805461601581968560370734769235597356980281094058758720905594697674504197906514471165815600330652506278757365196781445322445436529722686558186837410203678519446471573275603438748488218248553936336322816 rfl rfl rfl rfl
def R_pk_99 : Nat := 3491716362280105310409857291669768994493610955699286446787089336284672838880135195056691397266305557538103502473597552496034957939704558365713823371537
theorem realized_r_99 : RealizedHEC7Vector (rayOf R_pk_99) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_99 1984246288 1984246288 346970412401425738461332120353841997126354658554033569893545558035375761372678220057587914739318726153993407235248094971755359781509675703317461880748560263625464932710192110945728851280504197283639798672619677047763133542025009989734546408411740129327723901359535858336406725248533130180195542869022474496 rfl rfl rfl rfl
def R_pk_100 : Nat := 3491567103668646812561417373886819433595195800687541178964710642322381387230670751485735089816543136396487685078983974517473612848076306522050021822737
theorem realized_r_100 : RealizedHEC7Vector (rayOf R_pk_100) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_100 1967534608 1952789008 346970412401423243699012834802245496851003891035207896858768612271872728170563097044363891038348409930186150072400441498352637195629776482980155690479264004606743470787223257467123980228305759615245411516078614192906207902601075564549822197730521296980067360762051473797854272914910854148523882509813022976 rfl rfl rfl rfl
def R_pk_101 : Nat := 171089165616614628759432182107098928654328064384210645752946378816918074001062256459646752249602531841992868977110756522742787872594345732307333690691857
theorem realized_r_101 : RealizedHEC7Vector (rayOf R_pk_101) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_101 1464218128 1685402128 13833849096395958166423431339512247540273734988487669080334092369746525563423242766477300344239128410089601974134751775481536397954922710227206953944977623310986669386893994239692107511248782136257812603320503665804825379635187183688722012048960911367197008477684773531901135077296552361567692736522486016 rfl rfl rfl rfl
def R_pk_102 : Nat := 171089162689975537279649658853224745718702318935690052088378063215393004066727922401561748371109894151022663087867513949112973909911795180458125933154577
theorem realized_r_102 : RealizedHEC7Vector (rayOf R_pk_102) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_102 1417032208 1417032208 13833849096396880354829392924008515344162119032156427355833750793092124178658218847652002727432082195334552837198699402573864153139228496065130647830981750543597181249013606592246737433001747192748861177530245038813097084992256972319255712439309908011398018099218614186175664482077737440720778689268285696 rfl rfl rfl rfl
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
def R_pk_107 : Nat := 171076428883288508745880626899568641026113892830227975004928892665684944259494033390003352576833778175917912176690566840408953002632973438049501517516817
theorem realized_r_107 : RealizedHEC7Vector (rayOf R_pk_107) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_107 1464018448 1651852048 13833850238964639367316214736876891574003711997445893712699747316561247370951617045765567420590103969327838151370199838962480285414402469731055052699695711474799978130094145861648183521825487225747294126537297979709302895773730832586825025533427799998027375026787837676978616635628415085493863205919129856 rfl rfl rfl rfl
def R_pk_108 : Nat := 171076425956649417266098098568789459499900320384603420497126496829276277357841490019902158477198177504367851927234118674803151668883856852468350884843537
theorem realized_r_108 : RealizedHEC7Vector (rayOf R_pk_108) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_108 1416832528 1383482128 13833850238965561555722176321373159377892096041114557050235527769797296229749845994452082927732218895398786866223018085375854263881032955201287113574782764053733518384361341748640308161000604023557794988201706652521096306619922892536934330466741437415508544826222565842890045704874254823794057720117985536 rfl rfl rfl rfl
def R_pk_109 : Nat := 3478929874565160661403858354750294624345593453460390170507004616824203235862136412079052525519911986301384680650286701431906896620706623618333635973137
theorem realized_r_109 : RealizedHEC7Vector (rayOf R_pk_109) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_109 1949640208 1917211408 346970411748067464553493198729196526988636729782223599589054854300422639453361575841722745485932358522597777270831000863454170485631854334006659444097832780228853948307632107816940572143962553397771055372579623699216624976489812612843379667548489887242826485139602903652212876648093177362305315213362462976 rfl rfl rfl rfl
def R_pk_110 : Nat := 171076379130423953589577645276283972636015651780532419800132892301472890706964516603565743948675702828915875700111876444138070751913313067977483557539857
theorem realized_r_110 : RealizedHEC7Vector (rayOf R_pk_110) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_110 1412900368 1115050768 13833850239206611897794155969606075698530835226666940019941212279120069103596018655629788867890017006800345764541678352157810424145454847709456839024187236213437850384200473177367758686262946924271567582922238028363764523870632409724459979567295606155428665925984298334848458378358164475893072889060393216 rfl rfl rfl rfl
def R_pk_111 : Nat := 171075629910816534765250392438239957771284755549138647017670094445972410093028525456244498908422235161980011851836209675797440477508957959601692070707217
theorem realized_r_111 : RealizedHEC7Vector (rayOf R_pk_111) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_111 1412593168 846615568 13833850302824021764213528517562327463618885176629212270561405927352658282460975396165479601197023552472499437647231938792960029973309205015117692171773935948926760365477725678905944319957301107708641064355511130348264836878344174380710552915964291479214948846608842501308949616806622573830505883945533696 rfl rfl rfl rfl
def R_pk_112 : Nat := 170884625737150187384006407499635999318876107881419311285970056375383065933668692437117444121955628175697447989628067093918317518592719951211602062151937
theorem realized_r_112 : RealizedHEC7Vector (rayOf R_pk_112) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_112 1416831328 1366704928 13834308854328592178664258741517794097575917817899968629252572520227400314254334088097035831111753512446259171713875574741933477675657604170427203784252743377794719730658564477455948641500013873327817366499568720955535217755497560665572855124038799921189066686713485005507219726898243085784971307022091776 rfl rfl rfl rfl
def R_pk_113 : Nat := 3287129632201561417748482450829802562335079436580377555954645467725239106658602003334872791636757776145343456743443265774145007740396882876489427783937
theorem realized_r_113 : RealizedHEC7Vector (rayOf R_pk_113) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_113 1949639008 1900434208 346970203286538814270337706720039874838969484567629577157186056383548657390160807096811499932992076913656088677457757345336260562418766857436935312128382741347181909192399539449592595488251889303803756652075493971160423915690920052055769436415100884397951905945496527830878821462447544527337767722700310016 rfl rfl rfl rfl
def R_pk_114 : Nat := 59152995811847132378963876292178176854845316071321185945229107849093810339303976574976157304352884002217860260859761360646509448227558262528081816391937
theorem realized_r_114 : RealizedHEC7Vector (rayOf R_pk_114) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_114 1194664288 1632064288 11080489713921048108468413570814401472552089259671542082498482226589547034508583247601893936613453476503417434674230565738751674302646469175531679981694954101420896876257661578833536606227003078345311054570659228828442132487653677863399350868230034619592497860961607686273549157011943487199808119472457216 rfl rfl rfl rfl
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

def pivCols_pk : Nat := 1355353173443078998110957138134516314019378400131782296515409807900860956248461847500551147775771753664641031103963596786293582582013339167837070842090992121430103313981086484399454372383699829108567253408319923497491386035904636142648206349706246464318251455209342002375244962102895495470130577958633728
def pivCols (c : Fin 126) : Fin 127 := f127 ((pivCols_pk >>> (8 * c.val)) % 256)
def Rp_0 : Nat := 18950406576456318424159128994736755575954362919191754283794113000222994014213612491841942934108073414522304247275781844870692967743315711357966110432823229286777273199147663814400515862959800765606387584938023773254664351014150007898689607113149055062880994262069960699000842437860586693625545000331999391121658718036370730512552518084220506426315007113735215349349981619201
def Rp_1 : Nat := 18931936429802626719003736590375580850948399542312433056455706489833799215323872954059251080878657092160450557388285381322388756434963746318481240017631593598425972780621773179812757972048422004713944208114445837877185279605971428373142106479980295503302141682789536730188448301089778114253192395027524293907444950127951001221954613262169128947606963045266660287928387764225
def Rp_2 : Nat := 18931918392550035223197920777480696891242115525527624569450476689491205550594364380794788636895098922928722769060702062739227377982842794528896185379291215091203472597483817579354078288289052433287742300486539949502442350457369814996108392335208355783567613232731226450560336395207173982870354080761987554346031825047273090905714943351384024268685521809372407085813756592129
def Rp_3 : Nat := 18931918374935530739315297910475916731125214857542470517137283001069036783756601883103133230130583880544947296654463547637023812331367493900102700558363042766670872922791841772773667991025446676422456210152156784565491788382197952822185769257396331819382862147372017715465423140885146527816396348298270295680197793562498301360783681964221813993467938160143117834639558836225
def Rp_4 : Nat := 18931918374918329074780256286582357375500100696733891265133070886363697511486600302375669097034567456533034183897366641223123539152979616472721554800561711133196262134916597499618613619767022124390933454092469619201670747413562862986721145368897931277207376515283700341570619547832655520283111610493056355702198175231678071339750258791779746134828645012120142558127485616129
def Rp_5 : Nat := 18931918374918312276279733784996523821441873046186213986816453816056783536939742284727862787965203714227698401659794118701581736188797799383205260071125056175754377228701564933709199886454401991594215104104005153137852135994467584230196011313050906842190795538408270443455342940052545732329699494725931862762073174116996763681718820290906111490230713086481593780359764377601
def Rp_6 : Nat := 19386302922190423032976687831470018207190950287264611694323024234617565892454616510933654343353573716820621639875294696316063228650559451652783481845457520864065248309245211195919874522121814403105093742474682144686276830770837759168112012665883707274721706508314633458069950332583829309292183497982571285591950908737071825083869267582399070876647758236980206270437460331724801
def Rp_7 : Nat := 18506256422320623477144502835014561541925957123941251659802967904730686506426782572267271258361175763963344433640941719404811787994251061195949005103815316802240659479633036451765843080693712769618869707159332320166394717279402764267634873859338621798606793575222740282568178114728092949379508217627569247571678301854889061051842643597025484659921164965286519170795570176
def Rp_8 : Nat := 18488219169729127671297400294618010587397783674095825401524904817637850098431518470170795337235000610107903687016379932736396244952927049474374334748549219644018154057055435647221643538168354991025428161066688063838464187536479972739253688275480442610576419850524406344996578381546961728292186937848688936947245686726629044517937420307665704023194389264824625102942372864
def Rp_9 : Nat := 18488201555224643788674502733543404580606252254698572952341911451382658288326748619494261588388217675705286477597040232325094486260847760126748529574267047696148856054761004646839226153480258579806037129197128751959536168373555475329990535702431334109627075367416984948732841615788825155734967001419264910686214239993486461629245951246422064150903226152682875710605362176
def Rp_10 : Nat := 18488201538022979253632878810143917660677744899796817822996994690433926618938114891874834423051157198410685792893444914228251380317657627952147269876551170942510590465629048548490824081817234927167040750419382591378644849310614458352387741197894222711760943002317377062990225632934026673542188148744902635580379255773832707273786491523340217486721696112481296399036580864
def Rp_11 : Nat := 18488201538006180753110377224281222849232502216845696718585200708806582877725247988504255780543361723821292115770032777643210036655611083432342486331707995670872854264614408878063966603396191388578678277299674671184622738919280170315309821141670127610900380290504143292707151117503106830327352268827474103689432460216688140404521702930769975952773883555684181742899430400
def Rp_12 : Nat := 19405216352363803339072214454877790449818028512576510838938959064259778799841497271251199721345700452397215760325000271782215020935697063979012115806707975556583755418155635645614410030861679798010015375966358340602566989958751982181058172745027228028731021800412465901468712986193265805031998040127963032797007540646868011850736952094142197116108724857026985279490621205120000
def Rp_13 : Nat := 18072516037422483864398928549818921678333712659586733258607650431726662609041342911294362455353176420263445412805535866443316748479608681037228880581308419294863888113887906530082739173946654501854096243786123167103151325223739720246587516053488314819504158415841829832680183745913789851746323538933209022104511516790151802267219931305969514559335177421312414161305600
def Rp_14 : Nat := 18054901532938601241501367475212914859662851974767637264537853607779719859207084609590785282858501575637509336614029708745122101269318428849707538100585532955901467685056360710579680312525855282330505952914332686521443048054806963906938573578404818012752268537320018596274831284320712078578529605630474435236204214811490490510583296434600189523950452079064898054651904
def Rp_15 : Nat := 18054884331274066199877444075725994931128993712380118616094650832320750536349661279592165035323696409511425485892879770352800888591740930381660269672108147719504362818705720984312746700660290379148049390711742479232247228768030913556644305431084765595532889944325763578876983527811214282817768242539559594602078370255000843841624417873931248554758978911208688399155200
def Rp_16 : Nat := 18054884314475565677375858213031183485886284853770614973207616870068677604776079199976586370574446939693042086447335669154275959513539614573135669998927252675567096113972583008930836330053929662733310906858659941000373141140564287824240999945525992599846169605527435491524125278869674820007358884225624100671659489776836990301785000239917969954229332745134638057390080
def Rp_17 : Nat := 19405234822510457030777401887879156518009694259192442830865062652690147279088350325933560028915007788768815833710047443896444817877824113054173277673860988861390105296663041091590502945978946359563198549724055520869132016593863968863623089746519189364747739475004552445860122458995445493732645297685078363179823296846365181835381222759915072690766650496471518715520945121918976
def Rp_18 : Nat := 17648941442795394398827078661932540701497778931610078153459377935641334948774356045150220502664998307200945320579773624333458517528290288120732573233712894956182495629523724787168647991058241074391267744612848436860695304630824466749821864293973158689695944224614421032203180219657326008386646170500428666825371012878724385661399191465052669911072791767758458060800
def Rp_19 : Nat := 17631739778260352774903679175012612167639516519408251650137279485261903130838061783254994517550577385079478770866900722056465475019290673284518613885208267177302068750373049415883211473059463535442443395685664717794844021236597876117946439535591721112441010571235317581655578750767887914153499948607463776163867863997778921102113312764515357238054129753258664656896
def Rp_20 : Nat := 17631722979759830273317816480201166924930657909880504097028981956830172622724231226012975297158227435059323841115218532799157705055346445671257861084321895699125438599472277611548698347354362361180813410783558038756131046991640156417038918131902678730145182373289567683281155116417833249529754505012416233726677080320946689144811789051441944440773137539108150706176
def Rp_21 : Nat := 19405234840547709622273207734981696914560676578153797026725797145363458602523048548701709261351741167774815340572264455530509068676222451889726717481109456386407640173625382167695317496522663655475844083050904137030421885460895832797242281234363249200503765188653581020303070731189160381682039890199716245557888001494244191366442166855529436012323703684664991812053520313483264
def Rp_22 : Nat := 17235294377729877342604569005793496778806424737900478463198336013762365811734114210778846931240562428206743257252718138838738364354947870088671856678116579596933044632474559719848565592437776016682355944622778065064081481688628231679234849991521056053139277507126106659194622653264668127830957555705150559679083215951044929685487316971871155754556221008589619200
def Rp_23 : Nat := 17218495877207375756741874194348254069947815210152925332451609301772324847259901185128620666329248591656493518995158481918013781561081641919450169284406021935317259859764680118642343513134656692604055588577748355625598954877959785124091409212880839215366989354819699259143284860554874214782586185708454569972244725187177390877220851690717946927676483824181575680
def Rp_24 : Nat := 19405234840565324126757090357879257989166683396824657736820467496535155154815052296271856858916701745273404865895940154545084751068497071456811469462576346027497542284357390944934865377258309547383590192920139397253655287453743720091313256334649580525380548838405436040462992412463533511152860849128818370514486894906920753822324758008853398434991904210440970183352420323557376
def Rp_25 : Nat := 16831342165751833342387274419720211685403008326399022352196891383301901812660156651419894899355274530328998268576991103569544536554789223479485617581027109791739561422171212847508354637442209729634645462455796276954564050356589824279165187665380624390097186258666127928151138121169835741737854405102349262837418467647255814198711958270979424540601832624357376
def Rp_26 : Nat := 19405234840565341328421625399503181388653603325358515999232669323061465254227483592759881643305811625039659167452392891616647843293527346607393650059328639404384743955831466713232093690892059210878810743012690681205002945114193047462392053863118856483674735497956989563858982451494862639054299180597593756923832735266942755482939312076134440633553135648677396438000314750074880
def Rp_27 : Nat := 19405234840565341345220125922004767251348414770601224857842197070614596000975604827042087357154193502320384661817095010677768519837592030629416259502744552578491820461141376932593156832611781925004432193274066118639610374863240702073400068012116985182480832889367474956060328228056925364533171201133364659774088627951455729708652641981155925555633383861263496934022037320499200
def Rp_28 : Nat := 18950424648972355846675065310901875199235394172542694102906343219216640892446990242449916821992158679574690902665411252869350685056493942700648710721556292253534016486797624859598239889216926948975658068111037455119058193737684891345654489615615410137723640456499838519294886686249856979960998074237948076455088503836634615277170189997415395055750126525441642731774093034497
def Rp_29 : Nat := 18950424631340632899756878287831538411497201725114862986506417968079242439890711902091311647544489796917914189190495324171688453327901877876057580249978658879146201539391498447100759772762030977318166090765089576773225757149592038422343839628809898880982025646654504507257149199816629749334140269614520251715670573496806444176742954222663054100888687880417172481670042878977
def Rp_30 : Nat := 18950406594105259866986595310800404042246256540327788147501499374208765165745019924111470881828989502549102979381123812067205179068619163452815073451851157711477409075977762114480702557176409990724475243293839682010367539318745429693292117452208560279452431416165414865847700856699846577261004000309552936709437767185607277262836708918754015567940762369630845843495842743297
def Rp_31 : Nat := 19424185247159429386624044881242235659658146738543360492188551838760251524834088915736414136289685894187679272335369325138836174571517603939593576733032086648766284685509872611115910065285854787310623705989199310650387332654166539309145931177823428180222674943465917314443653480215592036892863695745935945646223352590641450330906205941367447500550281763958873022861648372696065
def Rp_32 : Nat := 18950406576473553718568930789315929949319509335608815640629321676202113461309975865958579537193620879893694595174926487604301485633662142903082549430522264851488929493881074610349516938964743626579896711719158290845125990705587191107238330923367562168923346403102746797473711965646269108475320073436045818900685201000208025413694977185330356145782123981583099934269948036097
def Rp_33 : Nat := 19424185247141814882140162258375230879498029865014816650978459813250159653167444796038999930319926738378413116619853592240714659322797447351955527704838247182018585128240237266140538683589680631289628582659148478855902254415874745702690632515803153441449124605718827845748604694885853602162524873127071682762601391819488545416816357480577337164852966189001816306148826259915777
def Rp_34 : Nat := 19424185247141797680475627216751337320142404750880511432383528082745003464575936702312569612133546547500527294932640333718692341753053562715471507378890390508804405111989921949368691974850767031668075642069263049990828387861283812381211114221207623664332180404298093421220126787787852276392840723490053960385965951346501178266740363478158251100170513247167963470957815640622081
def Rp_35 : Nat := 18931936447451568161799162309434335850580509924395796221397910943840285918891965241770672974360863900798864014493916107879506422760774873778274120884402385670854950691065817530584173449749208821402273283827768235094653257808992118666453091642013852000266004904314957242277432222036267040054791914668286728246615054983254315176373204815386271969903353892393578761329944035329
def Rp_36 : Nat := 18931936429819862013381497787949861757653762719676823714525733245833634214456921183598291020290424362561052689053691838618686280016202134915235040381515292780763374062657604323293265523490099507283997496657644783261098329099545520047856243129673709458077202446858368210203326108457405226627737457863200154604034388609926539074521766093050367787436570976406773718392874467329
def Rp_37 : Nat := 18931936429819845214880975286363999062842317476967965104997985692702887466335686901392577171908547081852447240143816090842706637253709282962927971064291583900484769322563235565006621701789211674212924283185159518327931340011844570076243040706926054349564664265166387295959123308995026824276382635321139340786557245852578134665859860414574726718602715165570655972275291947009
def Rp_38 : Nat := 19424166776995161190435006865970869704773023901664466597871909917796541162736839643642042642331385124570165158047098509938939836096265819805796020068425863477723025373584598806358092356625979737852280999881461511775465272417551859504415206907510722017809205222321317151380883721235377105388801074681464376255518003264389945127193731116581062548682098332742822304867417928499201
def Rp_39 : Nat := 18931936429802643550345933662440599575922388943109702692796159166392788053904390413367792782798667332892395454948216523884458410604821706037793647412547035282209038132259653248786214267920949947906209273342428578019908351918459475548966295281507259307733326500636352524474067976896715080098017615290238682017321797189253883705597665256295877003701425375482271690617760251905
def Rp_40 : Nat := 19424166776995143988770471824346976145417398787503658018644588883764943147418031615691916632588778740360308130593453161878348894456769406770372334986254612946118445427176497589934580889867014067701650567184923958743207041345734731647661768178729254915436905959080295059641732209943360633721755722963172249532271998142286677488403361933795645999713033404067101082372350816550913
def Rp_41 : Nat := 19424166776995143971971971301845390311863340559853110341366296371360733017939533060382892460512512589149461930441742065673059601636845930006839462925962272532176656759726229590674236344620191014430665115340898060566074704231565269230148918489994636119403266010815129941953105520370499897741354693348932667989875930404145110389280022189262065731984771654077665713807665451237377
def Rp_42 : Nat := 18931918392567253719075128183823602511859998515613769244263493019391564031637464133243344735175168093164112067262096236453499900187093607296578512089533201031200191601239413921552234383632732340881966595117921751379190442230818310486114824979655728773655275238532772609477685535053117311635043827323643664408859339362057229217352081450885567259080389493650584505022523899905
def Rp_43 : Nat := 19424166758957908598939201050157974820813317617647681789409611994285115662662729833578617158778499883033785204610548337795440429452683879438095639222196362617047186299566423483108764576609209493373919725357870684639074873461651905871302980190907753923186815942949286012711846523976923573468671562482094668516123032655926239054182949768872042616877060493731295842621615029354497
def Rp_44 : Nat := 19424166758957891380476165486032495427903634275836325532879291165123113859597654342424422261754689014708940980748444648768175757316723138421906056240087100878530119447248548068583978868378442977712592428874365738570415434297287307964033949316882961665375422169694169216647422755547126506120436343642548684713934038318775325529236686928808097477880989681532553065767689384886273
def Rp_45 : Nat := 18931918374935547570657463662339128418933251310894796737391315321384912327202420075070962781104710828320285203255945137637051827251810835873180878716729146749664574343762010692587693676525156918676570979832778683617904449365600581662317708559750941361125682406915787063239894373613691455379046725216558884386052017466924016434413890792318886335337656356476043996594652053505
def Rp_46 : Nat := 19424166758940276892790783385667076481297575602818888056105294588504998626728429540975407799261770367176499585144618430270812703853168790995749285078305878395058082156498405134684799307434409201140812135755441675693494841085079075290542601569964090327086333767870914506149980508890512576998448882533581744326403767703690349406871587045968118443896965141804679779911126749282305
def Rp_47 : Nat := 19424166758940276875992282863165490647743517375168340378826977971434691712775291927199001232588057230488654832413246426544673210495809231196293931387119713487204053409701583006434455566263538228443834835582268951381299756315806144068189513259389195078204803334373942359840899153336021321877964107650613638808745022327970349905950391125253429278042085742124489253793024478019585
def Rp_48 : Nat := 19424166758940259674327747821541597088387892261007531799574973759319986373503042833083353105603042616630125790963624940545287027066816004082555646103279434881886109475806392716169421181494391563313127355226772560837179947710230229841690380116773627294630941800057752385517384265681497433267567022753856080160735070931929954169881249143016325280953748908480612223851140984340481
def Rp_49 : Nat := 18506274054060401737497277738693736582356078638389193261254775317279119579908436200510593124266301884518184273635482414354976040501389560130415152853981783048180160874146249910529968670352513467570212241091015167566010338921129969473841141872048311337298367677253418301497819272740440479780665282558510285746132240870133791822792744282170576510849807405510756456484307968
def Rp_50 : Nat := 18506274054043603236974776152831041770910835929530583733507222186532371458674153994796744742389021159023819571516421293678431975830690542933450242714397889545986836661595736472579001025602729766089934290838623793090865051771852918549167365520290687837773245603370915456350215402236446920221859043824627600744375355474243985403147509748970868197740418230474815684475880448
def Rp_51 : Nat := 19405253346839395388823362896780920082390157836317308850715738728718673874316183789687578778217714810329202115996888892182241362268429499354655503589538108043571516842247231747346829600790440010853369900181997871834283672299502642254054488343889713028477135929829538688377721488996850164020435612384169006900845385591395346664368766295644613262032583894690730484720810475914240
def Rp_52 : Nat := 18506256439539119354351878591756435764092165068820489063156050489980079454926583847199179781811522569498495895817406717996053671394833842495689946654591885027669446621078861483479777592349087972469014679189050685774148398276856659968522406418502041459580679021943690197124855546421607251276928277769890492122009739675477964662530575431133632393973535742333555713615332352
def Rp_53 : Nat := 19405253346821780884339480273883359007784151044785889478738863902827207347469434682653617397545349368550182394077419095665610475646780595921776341548636687115619314648889646061206482829126792333119157673192067396873811174201334077921868914378911244536359152110063423917059940354400142286408153456807212652913679790162203411761760403204129691507764854935168824569651722246423552
def Rp_54 : Nat := 19405253346821763665876444709757849745602419671035851625887337428865668879843534357492211496162834368457155670059744874624145522940566152021390550653854932848498100662121374501189480925932637225478131336382853786036060277426354757379854176494892722463788956976404898209556550108637854015142091953837510714889659479438260907717923030757525788577542514744801466292393919619531776
def Rp_55 : Nat := 18488219186964422049027277637222579593218446423483237856410930309403392877938097903680591430309797295485998380924833774421799351396126880938308517182137354064488088360702697060209260136022638444453056769149220787290294039805615962900724325097999611897120593620108362241520862587275752820522246152872556916764290746867605265555642565219327857938173128107717764574445831168
def Rp_56 : Nat := 18488219186947623548504776051359884781773203714624628328663377178656644756703815697966743048432516569991633678805772653745255286712104858341273128792978701071461384412061216173266581908715025147608847913098994150665420734057377919160964795634959677337433794196476040930166571318839095614589739155989295715918637493853905504650035486315177898249489038850919168264816821248
def Rp_57 : Nat := 19405253328784528292843674426780818611233196516612439633337312931053037348223646385899354279960526559025191468168581091444438122908833594587982101506286805718317214546402211726172217280018183873280978060700013402248989568455274094275423387027548413060935528463705931483974300382177141742975552256741550508548187542904158545045499152854438716963152866457993838490629252019389440
def Rp_58 : Nat := 18488219169745959013463152127960397861844669856362216126836850868557232325407327673182353938552750315690077226068701090653030256436954288866484443900159604248072069910929584558944202962585347113705033747055416841943651851416797568412663143144566692601829745894423123391328149930138571788939557109955387873771730561990095322160015411302673944894740239462369667902781522944
def Rp_59 : Nat := 19405253328784511091179139385156895211746276588105084731582183586159264400454028861935715150660575875745854054202227658370970245388480933505910402078875798418053898703698240814721974214714493392168985184471188111015153579820916629677391231151439200884558525815145837759392767411039037789127771048204105934757666675855747356708483393202029413451736035525600150174384663721673728
def Rp_60 : Nat := 19405253328784511074380638862655309349051465142862401780461079174365305222329977152842903663373073226010712609223232499090202654701944647711424535081879215186612624563809267942885325315628688247276666107295647110306655412109357736739881192153977350107228331926653891650768032115564125512493910396492097150211118715809702373647541078883887999369005309371301134980885860570891264
def Rp_61 : Nat := 18488201555241475130840254566885791855025998995652121456485679172004940321659757525584788977975251726164753550369686514970637981817387204126935238940180080875128686020967415642430994351529886028406278700544714083971772803191859393630803922315762342379965240865843272864144706371569511743107273225468519428125872792079412600178842206517380904821655782460071785001935438848
def Rp_62 : Nat := 19405253328766896586695256762259334137140269796573665334329734403165920616404974363970985744022743390790889840086042666018235868475079234257050858288990190202314907314178958096817633322554220336617858655784022156008923534404566473207810781483303888123704256253600962961902585999372301802251595600339030785241306100802976498941360246218983771870163139822304102851527273846146048
def Rp_63 : Nat := 19405253328766896569896756239757748274445458351330982383208629991371938989082642395345323613079457110049875833743231111417481702418143335507946154061382556105677427628573549554290776758226825673505590439607051799833516319603960321773820926354774718161906798899422388573475220874297049876044009027162769454361585729451898261225062233603769496132710550266173153577152140185437184
def Rp_64 : Nat := 19405253328766879368232221198133824874958538422823627481453500646455178040350993914176675330800373175554881410805682018729205971218576853024159135530022444240139089802761213149358226079612381045401792556833510427129867958418912259067081583695290165662160926075776726733071247636718175677011847397510537501275237197366519234266062046949631622969645906538150614945419253931574272
def Rp_65 : Nat := 18072533272716861594276271154387927471830491491311752822499940924146024883415543373022122973425695412613333752719544624857224347051732507089732879418847959875571867364088256045980520385954772708337287793781627832327788615290073844128384420459178249340273107414153838203224360326104863277922345929010874355314199801004463189562958014921223487425349543453338446620262400
def Rp_66 : Nat := 19405234858637857382675451429653943280859799423412440344222410884505414558939194264576227407162211609947602113368964384044593607635382796241601085830446651218340042976408205496360828285686946505320118898111141085498243531812612179376137618029107638067789634345084239090216541231083285131113962613535833874928747468635367809629770539597206420686948476757564925717606711346331648
def Rp_67 : Nat := 18054901549769943407253200817600189279383063660195352897248803525693468605075165277219670638880126091368503197572285173695854768312042965068097783226774821665340392902155598279758764944543455418345851987223342868699947909166983322308727074756190522933683272143031408996799866363756266234876717663844218256531412428937287017791894288640954058505769968045747155453870080
def Rp_68 : Nat := 19405234858620242894990069329257968068948604049984288518012818533322651719167390549346580571678989605969813782647754170154228591169262694687883300491699715688553233497175623724422030030054242635110786050224208371994363918893651388915691544503076749264528834291820471133550839019476858319156449124403131707372978002058370966234035965050780532689618848312811062494995324343418880
def Rp_69 : Nat := 19405234858620242878191568806756382206253792604741579659403314890435617756936726862014239731698767168275024895880236339520066908955145528907121800260362859967792021247980341953245491045743434583240589300209528301378834563518271537175850133039953642241799711247187880957632691694729772003812580368333088941049466801369648802080408826918834807143510159333238542007749420709314560
def Rp_70 : Nat := 19405234858620225676527033765132458806766872676207721397015796241992414981477778446621895738848228323305702601417288099705959336206363776935889457862215188945518170858062477306556527685678718844733165182150509296220421654259209013041308091687969218038291015909998828663625624353857906446456986547871878717208542609459391801973454860636016449766520812689848784782938941665837056
def Rp_71 : Nat := 17648958274137560150660421049206960421709464334618404575492202258770382307016044782937259874126584506286185938220922897456429476489525260849315701757286788388335571684704759303979702641771024963066386114797871033595968520247929027374448202665148060642593673285341337573213667767303784521518913955326603517063601492085011991772884481027413480895990415757140794802176
def Rp_72 : Nat := 19405234840582990303494263482155427672397621731022934322176815475167055259922521614637596332761177881813830880053316783372830037216127967654924962028985626627996008860855345158221516124368382340883567145697669925595070607667749261025727153035752452689496619280397544558383742883419032463193184588492161252099837796196965275571878149364564012188730076655588380710625025695154176
def Rp_73 : Nat := 19405234840582990286695762959653841809702810285780225463567287727613946962415499128370723741839292089647899113154162197254460774011278423182400833378560109827614805284129417131637346996816426603970048198469670551588470783089598277275167204287134156088291887906364768635335113195992638116354130724793996872261280945993725713524835372697474875156356910023143235151303980131287040
def Rp_74 : Nat := 19405234840582973085031227918029918410215890357246367201155085901110624863965140604017866784725478266228267563895176341611790266752540890846236989833623493274469835502829786947535116957816481381100694133971684873973897410192896574164842982588075603525760263263385511279714106471509348307928986693136254409013611651217653270560267546427803155844542446838185404121548165010685952
def Rp_75 : Nat := 19405234840565358580547345295132357335609883538575506491060415549938950804760367810525111083296566781379745854209733101251160077766580643985393020725646614562616169973286900467729311741648563635684034903131071490693995521663089248502222268699865529525006273121587026186469342313813930638979467810511078485186712165269618536829392672541499331642499353213041923263448488771321856
def Rp_76 : Nat := 18950424666621297289470459663849708241532592021060268313114152813035130586508036182320461625296282450094981967510018617758233485059984830077845697166216194463239752679312792181083272785454947547184850012882659549077593574571405464913261915680535450736194129150280029550192226395943497301355461484925697468436004580824210615225547648700131282278797861969613981707129058231297
def Rp_77 : Nat := 18950424666604095624935418039926308754612663487202005900912326321207032617154536699428440949851459120968249282563135777615186671039039124771901064614914975616253250990731115648281111923756758624113814717214391975636706903447782888189931960185370442661152521638882490836187099070934873067416736952230380232542698195725338417009679798697818774313510262099805831782474126984193
def Rp_78 : Nat := 19424185265179050255156495636803495425786023962760005722007930078142845893025590318457113803011798814174064712108236712935782346338456371954313830559543061155857685341399864472064028952018853808956231443901692417463702182459552947219276106823195254030015892245007632163253606711112205611840040274399495782425755226172590073515363160531908499530526317209730711623426591402492929
def Rp_79 : Nat := 18950424631357851395634085663588280242963172827290146312961094009029112498933306660184763803754644044073986939899267301135396375717035802491723153512890026214784996827459627617407672790105409487881379849852174343618082352762682707512703425451073665996246437128351448151349792217420844048038220450419844700171928765412811098324537407523130599894758703370839629139750608176129
def Rp_80 : Nat := 38772568831867966987747572808908096612088076079304125933611545664448492859526135394105980560487727651678944197636919222786622580225454876869365951491074979031072604461392969477843456285941838665490558267873787515881572893113092832750930459641624286596008528623669292570512183220335974167592845072247067200669189057646821943664931203236856525652860489369027602327381333796455425
def Rp_81 : Nat := 18950424631375086657170172290638601211433943858955926951800648123104248202911390179739446051578865745709273836160776430696296649094234115696206560032577242479370089652933558010004854710059867710713095437919411290422422394664081683590054013181578274796635253197033906984507297311426938183892564285252486217313348039424630284992711437674926880254566163297588386486215404160001
def Rp_82 : Nat := 18950424631340649731099044039664880756043244293431883900759267482719013086533371369779013659609943891461740830371945484771966833583190488171111379614659078730475542078736205907021351453512467084659429496597555136669546976684407502358707368477553302697484141010985672779982426086636199170772337747782185778362711256934360271475694945059823270705262838912353327367030282650625
def Rp_83 : Nat := 38772568831868001391076642892155883730799326307572736370752042769292590588802227634297638316602351844771823817645344241033686709913901820635441899513455964322574642906271591044439116675562462654540056787369615032215918162633521158015927971097496681886841339933528816780725903180908311558716338446061043206351621258420432975448031821013264988697546201351282407535467871758976001
def Rp_84 : Nat := 19424185265196681978103413823811272680714793166640405039713447739506065601268742345602830906963703982714438447260509175686849088816293148223059459259350409851075889627624550436408978062589648211770680206102736165075326295036488156847104634821900992089016650538752037382412748979124914867562099993460634547436385398349280448959455360183031651831579732561170326633491840875103233
def Rp_85 : Nat := 18950442703856670322240695706412573723827798607136736439810819872546689596601182445706723678819394197843435583951524306618275536195379859255701603660808302070428485545326296449281561429182129507949202503918714709303534099414142444389999584026778764773681740077820995530530376689949887496559162579022027885544896892485621079548128371009440473307664229102100720038333489611777
def Rp_86 : Nat := 18950406594122495161364325188098204660451624897601731128127114883168565154142715206257050652479558857961739597404125228497607865194160410506495774702748973740188170851663282863510303173063565571415778260859446270705839179807142731343649180544695181760174425882241087130199957225412610944555566931482146744562608234760603293010225726341014185206779337694929360159756278301697
def Rp_87 : Nat := 18950406594122478362863802686512341965640179654892872518599367330037818438135347285913196284986361100078952204820179745536044931619015598629400513179186072686406606624750612894002451184814481260182005217366097602946300719381983163047145586885963383263127426717196505246794940795742642588739618082338186111116319679283063386457363825550755504036868332708170369643675859813377
def Rp_88 : Nat := 38772568867942506574068254523781673498718683294030497286857052543215231773736687017407207133948683172463358361174322937090207263131497785857644124487264045074935243195456300378216240239996275848452103570602822415099398447605859145990517681971381911899405263548018718814792979974056180087482152644249754870589773796562570974401311075022615410335244859564919702202797948464530433
def Rp_89 : Nat := 18950406576473570549911096541149228582735725515645203325430507171967641709896379292570572886414383307403751396842234416033091792850151181520961588571428303548984372257407773471560589487822838311587246759035082696556733221352339075691140702484913037277690296896045183428844407532254769712067496637788079036979846416514752845388365061231739475910224938224914458315518428316673
def Rp_90 : Nat := 18931936447468803456176892186732136468785878321463641383206293037956142459716541235164075333211452449616237570371685827969503655773810970172503928872916616251663900941558180644635860884025207294594366372435725857972549821703393971412595533579439580387985111759399467793355548349772747020509986939133162740964355951222980809257559315644310362907500388795937521794564590927873
def Rp_91 : Nat := 18931936447468786657676369685146273773974433078754782773678545484825395743709173314820220937863915750606951155679878444245348118468984408654024343761743419164606692272470722597669089686590620714792282378580396895936505465017003386164616652397498784978014740066124422304778983151816407521607420737623308439661910535892345249269686568797498597018791226980810430141820386148353
def Rp_92 : Nat := 19424166777012758476439433087411847497513383197475402609454547070460826816080839566450358023923765497672606676242083012468999677283984886588019560732184984733880743003691334808346643828954799057309084995625714323876020691779781404151354760253066763127535513794940161645274244304223795652915149496858303541546485246667982527074976749995812398203808531627466668673843988974796801
def Rp_93 : Nat := 18931918392567270550417293935656944856406041083930790158516377878116487662524917679375483676590124890123955437029061108363491869521854266037798614466333481429067303851700984236008548268474992861631578354973198883185681799287038091744429434385427634273946014493795215688121674370835313491446695935455053346516226897203615601614798397983398184471658876842281830951258238746625
def Rp_94 : Nat := 18506274071295696115227155081298305588149575378334385327959271792728946936831436667185706824916610241596912318779159248771838855290049595343903846040396002935904296157655464954419270586473176746035348091431883664330795454346799876592939531449295365067257782796980789862430445554125939950903388921514671598141224425266113214122551181840420946527325564638944371907717235712
def Rp_95 : Nat := 18506291685783381497327551056510216783482254613137671143785431028751487002407146437735148694895191456143056264431342403800186860736068554509583972817370171736795598802664764841915614724362774925673585362586095579447221121142315891654420900442584764128509563954274189396467487572883222858584585302624870490783803882857029274863759411373278422948018579004092263978173989888
def Rp_96 : Nat := 19405253346804131959711606223611241531663247541198390216183956513727298608244305155279556646150662569258655129298416735887636012835634825957034415077794164711079549636492978359652939194793278435051144491970218605724721495739807773582361574627021156751576203834839543045419345324626683733365253685997664558214977953825744285519740341138621446924264458474260374926562394450691072
def Rp_97 : Nat := 18950424648989574326131451061534877227198255187861228521376206721603289777384605731241873870708935694821180900020724386259797338602522379061194691502034739291773793721444672023934075191695349439863156388147460027494268948601931685848729381317537159662659007991755899058119722323834556801734946358674558714780747553903866589096345787202641370791946912582396249558707810075649
def Rp_98 : Nat := 18950424648989574326099347793450598038154335972105745798703230098944334868651622722981478013940204399908975549559490164366082580400248662578732803286616986511464902811623906673696597767377979657321435085488028344025204871526806893781966517478208375865000368884446129322365604587473399860306698777952325489166060428931808166293053828521251080585159258025225082077283674489857
def Rp_99 : Nat := 18950424648972372661596409437611477740278326654002966109174380195293190364953309243217098970643855222921351489356459317021501857399979168412938179850343503276969343640510430960852397946490660312658408193476377635994166622965428482623482581159513944368909246589255750419286473400474736266317508899582344102470207294413630665824307909677614648444988360079267845815675697234945
def Rp_100 : Nat := 18950424648972372661596409437611477740278326654002966109174380195293190364953309243217118004442131693984627319949774043892287271284710117358147418682140709665281742583255537604768572116579323563510955134557376625964534604324982580433650968655012527872714324471380277283442098958214651778994085952094569153427304154531950417502993800021528886164996470137680854208926916281345
def Rp_101 : Nat := 18950424648972372661564306169557038682529221837800527228454677699883471192657367297241075822421223751900172163300939057825661914011599082974098903725327162657641109465545198371990620886152743326276795690439018483545538290802890972472778400605451388163048182054907565533925022039043290511021469973694881219382886226557699372944982781263578736040303996127624196508393785000961
def Rp_102 : Nat := 18950424648972355863063783667971205128470994187278757438585501054844910338228337177611130260610401851359634030575403700229255055394284364739012815255899381451114641737280872467383384915383666760699535408260978613662767678480906601484621564088038653211653270912743175127400791712011403679658241563911552417591686586922781693276737386304469837697662979275619647197847781114881
def Rp_103 : Nat := 18950424631357868177713786540050403134271507983142256014504029023596638072949561673098727830791137983169005071624575125454398704799618316407475106258610532908376013141087208680934540811203177579917712785261755534085574453109276106211030140897769481635722103266440692679367266922995120746939652577666319182453913900648299852149387945262045834589608553281270317319068895413249
def Rp_104 : Nat := 18950424631357868177681683302552258522412348309256711293937009291713799013829852140808228218652233277433216803874222159704302600363489848465389705680266231648642775045498052273058326587402630277882858326485545301205706248259668397596825326940028592972175566724287431988764356978163408350178550779359890366620093473430265333233497660576963416462535166823654279789824485360641
def Rp_105 : Nat := 18950424631357851379181160800966424968354120658734941504067832646652788961120562488327639001057780371020117307371614015965634131015242707028583129712297759419426063251980059136149753265487612647984696396899393209640672767843435846999563397079649394044636651599891780213120683401568462435765135122671541988843176717787490056252027698900404403298429425702215463312520549237761
def Rp_106 : Nat := 18950424631340649714646119177072865612729006524429722933819280224603924323095349857578083830405548507354304990183716352106607023797562342667637101481767534687215501144676130673467784536061747994266144175428421361932342673777260716728860180316515554083747683836652676730189432594267450618202374289190746226506002171496100190727124137107879471695941175259130629581978012222465
def Rp_107 : Nat := 18950406594105276681875867489657374562733855080376253266139428619310300137219859080908614086091587449736042278035547432229334120497242242498481260645777592776708778887434681826796587185328666625877488048728716768005691042719034469397272283116146525993146648158149580646011623783319357450772253227898831687541692414459198945355894411437121303103567752984231458547201023673345
def Rp_108 : Nat := 18950406594105259883375344988071541008675627429854483476246147308174954808151770493896273926833780072222284939337469478798660459987740711542908357692766836448057196172717627443265942427432439447286800444410704568463263274019026108357426813528626878222206174367506159263352772335614077276985222232806986244111478177465685716712661581490000508261441709162221992899664907600897
def Rp_109 : Nat := 18950406594088058218872375312000744401557815245220939132039962270844468477698808164627375374451737360662408825285418935120045979790818236046440787919552112760965117883521640288122132100567820644882164398815498336120296718859067149553860387820643570899623786954584250216057394089378647931903069236081280531398421083304161601507443316175591348562505045834225282770508076549121
def Rp_110 : Nat := 18950406594088058218840303364177981653050513295549264881314416826006767178716448902633754492906569801482842213988486690326317603645565479965243496778937693894538794992592881548693942066292824198097778204700916896551511777326557573184321075646795811671414010662479941752099871311180335329137328025729852683710132516078953196658928836796309370518719769483000595005164794938369
def Rp_111 : Nat := 18950406576473553734957680497173201492933639767005423671222391315937388599303283282582237267886949418478247712302151948565096475095128900972368353841569007935045101325768520988938829651962557871139750148928226865419991116154666312780556379648585986895539382449100495229192377829937086427792314787095535943692216288911953915310134588488261214948359697482693999188446009099265
def Rp_112 : Nat := 18931936447451568178219952583710366283669691245474986057131550425034280233616784512574282175910907991473741019472534067254490270700373494245088226574409972216537850830916228213145870544269381234709098096259686470697514102116225730410659018808773959693944520017865154113125904499972986912343398622009137854220954413212365139534139373846775437805710733597729700887577228214273
def Rp_113 : Nat := 18931936447434366513684942310634676209892068629288947205936373840475989230845753482296322808903798021420712318835402589035400294240084018549243619501509224423822907538250512548105486368849887742911454477322089302635695016181531283546423690619144673041582383687865019841453809108696681152204793319189247246718541375358535458524110775249488987754866268084723679364481891172353
def Rp_114 : Nat := 19424166777012775711733810817289145254377730362332334018130747122947145458431417828027039338106801629748236753159958547595214496021895678297746430690979369977187755177242489908702606036977274343867648725569842903928242371058758883723680703375033767124060362690233914903719774980709729270794312665129888058751423315361716607206240925018784118068496915012793811688611168463618049
def Rp_115 : Nat := 18931936447434366513684910959816806928044577084666406829810516416424265876881528697616099708600580102298091166142048121108349563799781496518011795451953647036361397432817859835815103708022998966041847292383224127786064012954721802589994178654138724161039397514655419787385484403548835379089353882302323010414752291843136383994523202704835066630483027559046214405247810404353
def Rp_116 : Nat := 18931936429819862029802288092812026767927676416681278053071679829924318542335718013205636299268518440617397611396479921378129463430576361011586215745987694635295207049463248516344875984921143502746269714154423849304572354175344207981658431197837082293496892448755362423850400959823773991217081121835299771905098650788467809266588915658449844454685726882639373560738967715841
def Rp_117 : Nat := 18931918392567270533996472279917142808221392399896469590797908110020024390286288113900431060366598806792875909293048824240071357782686193905672101271952788759953260865048401472662015543805384164703020310540244241661922171221580532877742111167041928864856383740999852061168312322661278709668931425984360981766596657195972653828579934976004329741508785988470825402105176522753
def Rp_118 : Nat := 18506274071278881193883028371695764545217093956923611731118277703928004517523934981443054268846099077307349328155514387380343854851724341851272990931395629312305437558877358581697540827663465877783676437569326733720332408443841178414721409233655404352550322598260210113187739385326030451731391221419550666900377320301717140185141175302735006900253271869674291066957726720
def Rp_119 : Nat := 18506274071278881193883028371695764517371947556210242888681467967128692009556403122430419729264656537486839495547410785826100108453075896801473544596297772707392757763555483146340216338490867001293215206111581316376095163879556613782530495595256940414605014835460966228438664242492333579478104833357782212559090752911331154939752948065631759290676698946781808743595115520
def Rp_120 : Nat := 18506274071262082693360526785833069705926704873259121808374340104735085415394260175817000386054507332649457684676556977229743519652215158524900348744339010827258434644572406973910404988034313867137734145537794831119922351841201630656961212152073982249424531015109844271792813079795886507748538180186810633917798653577086164741558430922634942428252130836859011861863990272
def Rp_121 : Nat := 18506274054060418158318902862433582785998197518357391362207529439111269280751392217479239006406024927242584835740740964871699381407418593424504829328558873085676969420829500370330904085593108166052893640840828463473722412354677934258475383038615818355153500189044797993860496810997492330831609558000932489396459802508873737260007568254819476771585862671081172512166380544
def Rp_122 : Nat := 18506256439555934275696005301358976779206666098985414487381637995077509762598435647994702690056895975336303598402878279478463091601126378542943200403697019865044516116697141270261424226717221508776629022883618597495081525233047956174998958879783971337990329595698434141913451855345645122954704021610305349798175920258906154663495886087163384249955813758959959168559088640
def Rp_123 : Nat := 18488219186964438469848902760962425824678492649140012960561655346284186034681845505155431850569299548879734865652197002307069699535025535747567862443117893423860782169831408071062331614304498061109792450184647172603246828030953777559622870207617312619668527999901049363920608196872134826797792458021191770042181396966019284734153131740196586266864270706541731530271622144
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
def WTree : BTree 7 := (.node (.node (.node (.node (.node (.node (.node (.leaf 38810432668582540132694284899577914850999755647015723107063596162174396022368590431486314568404476324311448437546158817255557143008373772570167257355929823915303015920308276295316723387372610622363070577514646756107640088806409985382375284834299871198893436253642954783442349506620919539141310841578187975261289974308163126176781592063989375818906491009284650116527616191102976) (.leaf 38772605808235779520486826898446712649398143441128319887913189769168399576278304025032682018722322900024137411028578432283188901864386624316413645273614774913069008320460545748697309689344238735459519236859057871400063256712254671732995885250522280143952990823634431238399996417950848427168882010477706786108115092819259709589860538138061816545157306162129521634484225908408320)) (.node (.leaf 38772568867942472137076468052742482959748141866708507970706988200425229657873918979713879643185523922070731833854244857688489323503894449366947089011815639123027764172413819449335376668154757903538714987502948897879841013712162723184510163180616247340188400544894188539625540995012694060848596435447335222446832695474055702347099873046337277913054035473802221704325980410085376) (.leaf 38772568831867966954084856374182224922941843037045988623131591519205753906000477197443060500240663766818824211220285547557049187196901781227348000577966225904482802019925492568183656030438752551163792327103187072710387671677982945891005782592657354730028474187200106271365019065888731019475236781565469625216694724382898276558776864584333640668296122123520652075487935248465920))) (.node (.node (.leaf 38772568831832737945117091128402380920952774385845146319081224920884250511711538289452561653421381676823461020182557071668248952688789483699867923343167544836886566705323453186463781303253483014686863691692640430302995627398652692202242594720989426123963864884116420644149920899942320899317645610028475615844399667770504568135155455396382465241299288223764517730147273094987776) (.leaf 38772568831832703541788021045154549042044581935990457996518675734753077168553052997550227181891284721657449923316309289953513796209777655284313743580242936749906492256774037132380070488090216149905147941072122318347519658605411158751374661920333500412434504914093877982404593655639638858184679212400021520132122035879281527404273012613972356671546361628159287130200651354603520)) (.node (.leaf 38772568831832703508158178356901129851547115472207608838823111170543760283564628280744848555819407794037541799076948343930332236917031798169538030794550928335354214569141046500851151904693184608492849098696149182363203455312358136724540968926393465294436920006987306581953229699389098602034989118169690675463781588536279354343930019023764722156815420350939731675068738723382274) (.leaf 37900813152912636848318226638625772583742564798184552793611619541797938287177483811350532627419475292183205784609685244258486386768156218750130612254457470045334227104233093624819790256878941307394032047001303820950783925084247905955735038985125312297670576496089158240407838422389518100694646193552388158508563233731865705780359334414662105721822030369709225541280282443776)))) (.node (.node (.node (.leaf 37863872859605253437975401232898529652841998590871548484970761323811595782177624201416781442655307498931504119090231393366671150613950845237195529222273029457467826607500100382082504142498180284869152180464067410154543626331165927624610980884190829578401359403114328318954784020442557083527474580373564917062531789611773691155013558788062977564507790353879859686421957705728) (.leaf 37863836785100070446363738317463249142167291006684719379200604235708093494575085276016455513763936241320906754182497551715409612297394004052124303555249411839706238325765009568368893511527105322933092727469402140222125422914414871005146992546201635747620823058296970086609615022003155754409147264345069972490807149529625163796980994554052626853416663166364401321329322622976)) (.node (.leaf 37863836749871061478598492552897394376043585237559536928902000566676742418122348421597119257974003261577146405193329842885672052201381741511904507436433959088126393024708627643746126313645297632540577044409837037419457045762640700051417047245090318175520451440772734385210840442903117276548680147825510895396498824685794940625732915878042851120300363237470343256519661846528) (.leaf 37863836749836658149528409305080435533498542556144375617915380836531203989336750045762725374911708405151615389227520108795018011615350479536767574041786678372548678332031814770772861892553616179717928103313099180873751314925578420587595045345382201654453947171614995873783693202103214895222644535407034763485273914212314637673417243926210810323685991850821032652940746162176))) (.node (.node (.leaf 37863836749836624519685721051661259620651479953327743006663194502484140901918582305414891167792390423864786913161082367119465075114288865399939483197803640952494350165176803223487453031926938094231297947945458185901565874328474742895059539967181118451598554694323541583938700878309666603549794060712588550257599207554960306976494159202895236481265058936464581713934316208130) (.leaf 37012512844641246922185768201782981024902121498274041381742975496035188254841916873631537620149748804407162164106173611670856328054483034840770105045953094779226851944666925248611407012009685646787258754377661901918882440800731959088537072651386390521492870695586118551226510106052440920023309929766420928838379985871521031676416644474904041817572889400814371291449524224)) (.node (.leaf 36976438339458255310522852766502470364089931263607515062514641554784027266917865582769424781012200113667859979839164717999995926591725635463538207911415272391753815188758095387537233860436969364643981889450727891888491463715943919666054316853352836456183748390088332391515490479335199961598914330937441732353834619936234313557996917255882385882525777750730229386861084672) (.leaf 36976403110449287545277088200647704240397731859081473532906020134919524180015596001430692248942729851274559880049841467127270476980922161440708879886869825299578548551301153170876028613218636633899701345637322682894321160027384556346305798537143819313541844950336869709718897686730983905975453007110460307357267681102313135122334397991020060046651708305759444092032385024))))) (.node (.node (.node (.node (.leaf 36976403076045958475193840383688861695355063695600491070474761715564187751219793003792666142954380759221441422921140956140090081034036611173108460621220855136402596142475511625742570404969399980842333884168754904369912790590188697593063856624725646445238483716508987421943705701581956351233633220661410520809419471201108133971518321312050467931577612534817089809517903872) (.leaf 36976403076012328632505586964512948848292460891921624029944525881332168849529865532631729656047256273305455969883869499140102612416297720117128401560355118117670263833180471897936965851491150482647751902290486509669497924148901116108456581999200310987889213568675333578065137576474283792529095762414637256110936726127890924781732577346577379376235409117641193081087721474)) (.node (.leaf 36145032074844967697447039259553692407130978025645889883713915961051553680864139957460249298861063179627980595297393290279892370620434396464155730014458205755260916976012025232043282583979022379943997897189409803825018007694281993943089832904146649478321095090965660177323285015143364362983898268659691361446381740080786368070720625758268167027379105392359270225281024) (.leaf 36109803065877202451682473404787568714931573499616701864122555758044171833074815100859354718607308288848324307747633961057254392899883167745401048911836710965223376350714739861895683658067170584359848832979097037344945139736370836773632819532466663655926195413711562239057745728100489735474548794533997952418908467989611760418526501222920537667202815753239361203732480))) (.node (.node (.leaf 36109768662548132368434656445945023672263410018634251485197173570345922436739083338304080407493779231337797299654323649212310410499765441936105390043572432161717480314947847981651398893491084791590723687408579153783929443576255689159209521667845882419771512894495493784039908287390486928221121695438172079949155076122335222715741155398178987247905768595388658167578624) (.leaf 36109768628918289680181237270032176609660606339767210966742701055988446142119009309210673492233648704399859345589716307754006457437790742301883204648784295036787367024590304587829068214346826643210695217080553232099119066551661246199664630858594053699110560125659505447329235914525667766141695080483044195420836646609268481232160720065016972047104891716447577128828930)) (.node (.leaf 35297882885590788767038124276907902741338845728169814339553135484336604488908251729249093791933912760851108501070857329404102984649684666350594025191577658713510563392841510481345062039737565860931397918043643453472833458734460941704510761641452436561078268618220021809411361088536479098033111142744722088916835675701052771615608575881333606246247084676330003890176) (.leaf 35263479556520705519221165434362860073175364745719435414182172385227337919601811001866598181341135932224433560984970417726190955557957846139115835797789105744510756762571479129869493605428214000173697432080729148229365335983365576616823517215979160527447364001860362410498281072916430930480327580589604194006506661618423017824778365905966613785728894463189419294720)))) (.node (.node (.node (.leaf 35263445926678017265801989521515797470371685878678916959709668999988716935663095028526048332259422562890487642177457331791021931091592521779182817039828413121862663109951469324051824428073072893760444547930227765721795963429356685741859991072845755565537656372714360788407456947778972427872749102034222847090660787704363751203281953188493136764750871942742170140674) (.leaf 34470588755459754655310668239167873770838716531415834315969858860968732781530890538643535414749630112713207131718587018165812476399026723227416752520328623998705089825607493196800853259112139862977389146866291081847705304450059099827032777628982519206751316951666044225950898977715519599759070012230152094091419573127311746083307785211435217872164027189350629376)) (.node (.leaf 34436958912771501236134755392105270967159849490897379843466473632801481382483491238794969074472092346572741838063923175577169854581633322049983219765457434689319006943311981761769359793040110247812934128838113052462691370536481138419785147532075933169470367551478867957429157175565402761594481544955295749111973425492542725784455032410637828872979943786679369730) (.leaf 33629842688253419175912847062602803678867040518454472503385228157032696662581534412885711986789152682199943201234299976149579936114876291064436738052204526063788092718078107189227890422890732663879818485193469777795597041539532361738071433136792903485810905811991081989676911304263088634369610883745406004992161548332561255648881867588514685349264293858639874))) (.node (.node (.leaf 19405216334291270066371773682226643035247860865790041341382530788560787136671034101292008464683104866169560941812657948125989480292315334831406098563616723675306026169309614584380933821609116915180319911904455439812291087303059585355758214195032731527645645599090078875343789789023048319804027943240137789649406896262687188164369053153598279488586437040487696510266126681243648) (.leaf 38772587320069522178761470671651996595763373999323572895518289588188740737946910580176586712063841624909494135798746606374027872127991350625564584124447429702426048741241506857856060120840029880280507051397724675826667200818654545133165125228806443747230808964401565619034803573492542760972364676055380936496934880613475956738097429528680385873754412836017177779122204422701057)) (.node (.leaf 19386284433971253303832627784392452452228190192786342676042834567759270709929157492901718780942296112776391044909376764778069459067860957881418780750358555888220005656638956687411565989425207605859353462843421374081819695755278197835290285508838689814101320635573699409367475084538472093357373913036961232244589762950606780293464739812215031071260486997275731678981687872586752) (.leaf 19405253346821763682658524410619003851956020519857559171282633484636868858074365146624794333461024344571626493152398058893551381053571764841848035740385010752710391536784419340819929361771821067173814107922160234304826596716938111603463506050115467751891479786466179443680219703554080182454782118663543836124757621275405718138597197306014902722304686483559633339571426417444866)))))) (.node (.node (.node (.node (.node (.leaf 38810432704727589459664972523989654786565657516996069065467237179895418529476206294811437265803425973811568927244291182695209644250592752206053106037293248540393157973230393917723135252895593546489348746303358577532440383332612739604460119313323977075662827792539230192259112947560743131544064152982396617097342385663762265642811665995028595437153328124089749111444505171592193) (.leaf 38791537762738115436754034379389768828563836544198767336274709498767071307402271694041662522610777156214449864463375958540925838226357756959009208622829518746699122846953494347391890915864075196561711644293421948310334867066396589136475024210721752548674838152369310812996339167204415523077413226569979053142287940910896156230693493740047676132476328627017722209856829977001986)) (.node (.leaf 38810469681095402026034117409672867805640412483510112347196500776737124058547152635547888839296016620164136993123461031992170713021038473330563984503282029855634275368706199016063878132722091404365460082189155519393712993141244254368276266655571138397402767130020663698104665534842151064741302408561299953619038766233465664022614224458616155198634114449226661465937831946878978) (.leaf 19386284415916351754079089178450564925787814437464706773285570677645300734524209944704572260782186851825732405360671283507685910324891080159946202798333650349218406380405334673002319361141971126301114344654241924280078466872825630973823351189252691441345343759743928999481162004295772116433520551200436820127870880054169731219734833735381962536111253198117474964500188808347648))) (.node (.node (.leaf 38772587320034275968112749562638398536314379581529108865206502343842545910041052832046045656858156018691679151380078260856305215942946197147576971815053349258587654044800632452054702719504724127676844578570911050535878328633872469850459892107648818542614540864390267458781320688457782755909786780199928851443920012540671143414083511504825237182788701356331936221202607402649601) (.leaf 18524311323887224746681579822104158349378369460239748540748664843042717223008212395880239367211186396468581795428990226941362898328259178857827559022973998354154092835602127783768785527659947766392301847305543601133657865421936795538604463374176254587974673508242466258384880821154720987213759007774239067311836986947714666555805396881329181139203264629245031107599009793)) (.node (.leaf 38772568849887605041096795650021246384509826108865008539869443391964187379931768950619390484046182520776775352915297233265529663475170001072047470930629038470989138544275143922256261404821335486168341650123022069178172597871333040211348330343766776387550161844318097587729016562603923241824416493995745001250586632040477305328194442618161903331693175257639297590822013272852481) (.leaf 18950424666621314137201375123540322186636130212299009903146473597329859553426945530812601672136338067309422180711174665918442787157914649594043236534896556990014049990577910760875713644565446539725927383195040631361201936729236668727653632529050674291133594308323945794868574160537967076360935189378939850521272737894022618094051993731227145996820056515750973075278406878208)))) (.node (.node (.node (.leaf 38810469681113033732182535074163766145156154511921904312113466893705631414177651686171670905647780520497937206013166784203657199295529016382681377028075894105513867027404587535348053017015074976601625396109077404702869161004881092497625066698264325033975409144883832701092865102604163388345809098864205003284059418113734470075822192724083978742617816665494533348011399602765826) (.leaf 38791537726610732269738408137765423543404411419952730695636068873889791900983236868701960823953235277271247848965510027981868756108709598759452221196638094690024069705295573171480349484557167361598207804978421694857046428504711257546358849974156935839300530610090820394024259559892851700777204505955255526133607131174379396737390927564883004138831407579565973484924927375048704)) (.node (.leaf 38772568849887622276391173379898559134362917686808666276804682631568232827102107133939848133059453210323039979202939290318476448984557597498222610649058475127589049919243260255514928764651255776088367334158025537645216406016481208582430528513092126758440227327756538206898534263408296614058227498876219701938183342135714329409146103220227076146255871240249108041188212655259648) (.leaf 38772587320034241514338915446995159717158961659815687816303412416035559451826611997287233821562238598989602851406421798209689612194386826341344505725037405637836727976018558755361870923876849265353146137247957217369965244719028381873978595298555823252408031385596071975067822114679797916170293899084762507726291056387581248074326290586659150050901696857427168553216742969574400))) (.node (.node (.leaf 38810469663075763922223693709900770933641383857790992486343121559326673347435443938366746016370808393273138536095000572486678993104720291637275991926251553981717599262407111608176899263657196785075829102423522615185450604807828207604418910176513414027861770124413285569512295804530210951717088451137695720287476399451391559878539630207530460278402380718365464843725554882447361) (.leaf 38772587320051890472580227384163473992253510805070435920058144213966759369735597219149120432662142221012102815344719988154190932913532111119795925267138463786848095835570700146336356863373349570325975016937891614121047172720635587639367562857892605326812828040583913906359482029644508625383749467792343766971371709517688301329076210861285565615711047454327258865541231614624769)) (.node (.leaf 19424185265196681994934772041181840116961129854552454211441466364853333224594770487943187420216270770798554526320443690101608230139543871069076183249597067088266154338893354577461280963173893025416364236998783344631684233699495285072264432640714829984751233875039799905536572268836044702918162379858302680438251430324263455205466614737362798359378606990939382839830322663655425) (.leaf 38810469681113016513719499525713665817601104077950685328878787467161490646704835903553238994494105348464338366698071677113925372098461242828079293191881624016778311938531515815157901029240704529084417006109550576777885429848870150212203451768436833723622412591020838472819323736825085224669111692283922919497897715856235695343138541534526104606009320196755303593667370725410817))))) (.node (.node (.node (.node (.leaf 38810469681130682673641751305832524799894309109385679897212987071137338944908015876683211405650988089893471515338386152928710232559026264791513195156460589213588525852525700068175899065371503342959992247125674887099162589388920988746007404607742436473136360875405838053357421643263654522177872858524550114872392632517951327124145854889047946152423308078008786845985048749934593) (.leaf 18931918374918312259858912159857834754566968671313157661343575341112301471305724371930785581535960025527250486082600298352560670345900054843514829424927085298043910254244775496331256491516859957801916693185749619584952318400301230925102385019357935402465467903109083885729184764467750514732895372296418582304378850657238107716996650617712400679265074824716339214690860138496)) (.node (.leaf 18506291685783365092541853994760841084545843479642299830152786234919461378578520678504387117286501320232990598370282747525166252214643283982292921964003379857681258339718966634662927291670230649239050141115712471114269410458043169028513140971549975393000297254436863523051313736658752352806158634658751925019226280745749517610859606476664702835957014474013091349409039361) (.leaf 19405253346821763682658524410619003851956020519857559171282633484636868858074365146624794323944107054282879357900908922388495563784770501019026807787253964328828043351889138240377703590324023679500463633904976166373764778447468142412034056360135013549060066878509413570340507098098430712259192548342740334506072164684082302582507295488179934446234091918823028935069815193733122))) (.node (.node (.leaf 37863854840018838679342694066613785201114154768975520930086885169436047095157239057288247266774495923581845948440326936664794872478317629772601700537578892278231073729483297257044487436212742766140243065294741127194480475887777478402837353084932788175008733694421845884585936794211605363865376492692372922046054129489877720997105343519368405891048642551567465885334638691329) (.leaf 18950442703873922415118979374956669708010819595989035246081573760703840636002322772355704407211571990952042441364631191064738849342986180011160112111768711643042994150311843479741810447507559082523032125758929946257507567392780718587807966166827986594997237869827553917546130273734624947509770500789212623754396596882643765153889828315939935727351592808733776195953253943298)) (.node (.leaf 19386321392319427766440563358638624656954521734168067671895882952439233244442776284114217874432802254765937830512551379397575532407896248049362423464941182473986506294556029533393382308982744468228470214740040042646492822531779664040906190010645294771596220054422711221871529575628874824075305824801412431549431596333338536894521763149354076253637111481396792125518832941926400) (.leaf 37882324969006387277199722350197824438600087519021591495309915330920474634841937178409402709204301474672904363616217626037978978408301852126961137258695085865602209256208035085141862013918350383125041533156363312318609142187307656646263981073998516208805668872931254186390198626959110482455406228679327971546660970317323930769492705085496738385220646843968025067220392476672)))) (.node (.node (.node (.leaf 17648941442827497636280419351462937443859585453579112961865630494084313131371760671805752490474391848623685408443575413356096475678588009610759075084188399325853407357986631448017006494621153659510767660133039294189677508209910039739775116990840998965159639792652612445203683045687645755569220818519369254471566483298754219384570296054282818099098334147870740971522) (.leaf 18968912850510395657238776348914762554130359786011105035176105662674737549436316519616803130427091648914373657581466448483085406034517138493581712576875942680439276631817881643261886110951701974807849556278935651947695808008988342296353242126198237389156906140028793809893478806320112269946014199590552043466447134183696343113560551929448899531726530328627499831689685763073)) (.node (.leaf 37882324951374630684001973845143516095089535173988782647040158613345893715577996510009713168531971861951828562212908046140318199159922309964485895016561443158372762055813142190163408840951678004232863596170627871508188703615531716800393528071624572769140214928990134929967953140115881060949405187757391892215497079872112729558958951407882510360908270334599923687478681141248) (.leaf 35263462741599361407804688520389912082857871905260868902625419071629841142288449993393862482387593636528108294148887759555455242478009775588148686775034090724594253706488247241211052155062171240829422093934920687553099217995962129628530557312126257799248408268139910123535536163586958612955288601214423804075082610381212424084374347768706560301483023081972107837440))) (.node (.node (.leaf 19405253328784511074364218040999599445444539510536529691234229039705677738544116782496168608740878686163074274352841562493732073305403491282348330574612421751513595978660276467425410705268155336846597542676897039045207205985284796141127735586147231382596453461571241907994076166053870904035685004137255170466547003656053371193059381080710281155623995819604635421595515538637825) (.leaf 19424185229069281626254658881484850141699437176561106732919284290982554201769833189966490284607979758330362533301927674198861139390098591405183083567640871547752029891242879272720304206822448960663675601780504662283852079523317045706022846100313523676835767197387352118273816945920478470935408989379597532184258325721673524134749044003383227487578686450958899382881968294199296)) (.node (.leaf 18968930905429147075296372280623824856213459350175157545883258355520853326737933826112606885833232567802335629416213211782996278268666562648188527438054553137602597698872530115630300069792518786803898073491344800471713629093898116053145767810036313494933315659011227850693783910102858532049330483311293752594477031385217052375808180160561523185015880172271713545315973858305) (.leaf 19405253346821763665860023856812494329404259730696222571720317442661235978906386257479656658656047454369676065518832288734399596105195152359992433895391923361138500699386768228107848392487658483056709050130704282648977178281336029004119007655686302428789001125137379886314032213282133513392109464821018726416651110275942260027694466619874879605211899970352760670919425557267457))))))) (.node (.node (.node (.node (.node (.node (.leaf 19405253346839378170343906479679499109564376604224766400280280700567319077399117028387555344576072003379786005595401464103404157573498734200351988901635968013218490582110532397712457082745456262601095702695856970985658256168681443612852188546791308577351129060947639139778023792572866743507049181477341441207064162453200489725638688410162811308919693607112746058579731275580417) (.leaf 16051634027204958497930029022371886531241313230825043426775367019441593914591529782208451679232091107321569484212943233779111457688868612600125274123955948589757855347749872462988234089648203527673452623535095109693191462424076499789092810749393162020947931265843879752005235404827155965097471216503299911074147186314928143071425634931749115407605170176)) (.node (.leaf 37882343041522407884778262905656020475951000226910295791430295524473287498270743620162414782086769949968949394012320326177426502630711036294701356682283847109883310327467868250565729049959068166469053107393386869250894194010512490269396568623443942525453429445938852364300586650434404177163135690829478208454500006977735732202943432731108478838637504602429182013737790342145) (.leaf 38791537744700845626778740105939605500323508321898925715489561178779246017466132100225961589157664339310660658225394723032533094548261802398243967897042259385473678004239426756873178359485137543808448106324172296043328971471865238251599780364623380079295586168657846525784791866233576814203743728033105335842258781935473267963529752829955200891556825963892361173913567887361024))) (.node (.node (.leaf 38810451192911495742833124129538375177165569780200074355848995828449659431978606201116213084090424312953763873260566528722730313490460714922936504534865160654586629196963205805335546681050501042630615840598219746085506659800352178875076345518361918485668927095514829260349959031161327548551375062771435804775055047190351208470688915201299457318804795924892082013209526665217025) (.leaf 37882361078774999380584078718550904435671220386603176277518698480031527860540218603630936001599898888408857520896584630549151508617002250625402818398197129438602249858725371768049126277645159691280062457417162178140271445567067049065153605388167200390093035211532779184103434622207566680208208083621864944289860868970225267740966904106015033997983130145361677270053593023489)) (.node (.leaf 37882361096441159302835858837365082778075826721886783385849743573939541043888570054611542856734811186309590214133269298601288274863106941377664626438946796876153757363992872216487853055782278904783942998541209236773754196894202012807204284691332237909991642442557720705032950838589467488349966927216582045032431421914047297463764587303984665874512939285409463500823975691265) (.leaf 19386284452026154853619008064889496212651479610760133251264515332669873404592113891863436938629719792886507288853383616806341895637804741468163561774597095868209532533648169144325392542283641739869765756425239837925184107472181529719286854572720906291511294699930040300258582071224636140579082837214707772229513667215320166506844614661522628220113313540687841396350685187932161)))) (.node (.node (.node (.leaf 38810469663058149434538279521942736351876346846573663388963835116906234711763889726236744547531101133584043412451825765216870099892177439751097778550020781167102961416943195136442847105794990675256692266359378084313645452051215308984609340694713489094856077210907575880314603606241616538248228827592631359116035072808318348013356599062936265644143828649997547599016719146812417) (.leaf 37900831225428691085739471122912079146406559829379812259068222044812796871405643047599782613579330533185417929841315233378224537030304253624306631755722470327609269752277611072026760029286056001606120317665778610194672898034436602012247955675030967872505417037723899452499353490511786347805260649131556205393676802301447334593051624993235619805294752510697704731665868260353)) (.node (.leaf 37900831243094851007991251241726257488811166164663419367399267138720810054753994498580389468714242865674650133331991252792372007851383922637999143511133173425171858274097334843671207008764505076857196200288104649255177923923203973771625362599441355261811292521141706856086391824550439144958251158306431950111663740589248826467745726692136924064029899742614259617848806605825) (.leaf 37900849280347442503797067054621141448531386324356261903065174973538109324145959685053838896355523266222134985158128725112661757615282284459479990287173047685611940938648296793176837887051017850225746768454053424946759486075907629975469335973149513934595739095506886624966670551260758704896662771591888143776651376629841299243115627647908122716219069362825498116044000068609))) (.node (.node (.leaf 18488201555241475130840254551965711978721809193476160704522787096386733326367000397209343719995759253706604711220649116135298070581198500094133466979539208891681782486258056206771495697037950967245346917532663846936894265523754279734036725166502123047038286600131878034258933757302449656970478645575893614187108723324803526837625753736582101753287437575523184471913269249) (.leaf 19386284433971253287017690435612063173805575279983317394270484349532005034165782919274171575107900350662074871278220428494107625137476579449906344961144432197375686728370913582489964667997203103394750453647440148559272670954887901074913930834337288750643532718396623417236138895171082244781983320309816899691031879047033864364672606016807314602601362115753303258906286836678656)) (.node (.leaf 37863836785134541067992928930334509692274538530135484172461404844064312840068581435955803070853687173821172480636869882008795411551161596178215790822093947127262306649756441718330229058711852065256890711094319366301876991750507548775008736317191569696240822171364608404508567029809385711035515096473846962128192229298548493529768219345957771200491858633136045649098682926080) (.leaf 38772587320034258766448230572602652950882222614675602716883790466102813079611154492855413874515869481384944411439048121794507962122187231605300757109301021369593510379992806373714297209981206769990331870051960971300680757371073697746264067353968234918390928754591629167033080333947824208087004482699015031824970354054604425214174666743606758956673033015493743096659403397398529))))) (.node (.node (.node (.node (.leaf 17218512298060351698350973787755852512369500297411721409043901808052368563664380577893415771348214458334588072366912122906285784058003334266655003637685194146280579442289919138603532292266068524961363786616502269537806185864355764489174318604263342248869919424025894587072278376453063691438431610005164192545817928714602862111937556342372961687858131580328346625) (.leaf 37012512844658078264382870852980051284619822335073923120084922893231475973208210613623331196292072399705608920274529360404106135198189469545937118877285078463989836840748186079126424023728681558660174978207861134668043218777418156372105322604680684729227224959981151842505775740736160509294958732753304969103123266584829425006722411780425322221886736455748736992755582977)) (.node (.leaf 37863854840001603401417889021291952123132069842609607992670216363428791661149197741614678212441416286570895579592995946694780285991334458761482307711447009467848219387499468944905255427461728107412570267176287757082207420918355990810311611315283248638365430599275453784236164492902445698281155537711189769815436593911784749351570015259848237336147695146266079519069122332674) (.leaf 19386284452043752139623434270700929367121435369975668385005596304452174294338794841748210557487763722906981456404081702436046536132786042916639610335618722950796360922643556172251092528522499033802838488531903005987174788981273031553067049033702829688417820550141721467005511002215062106466089732723895704506174071873246090755566781684270710062553335780788487904567807751227392))) (.node (.node (.leaf 37882343023925138711662135299274985691172942610487942160720112557534888871305389210896999428642215752622609750855740710257276952671846847285976422708624635704988984247606172746081093018442381745440279653018496401286440175013704909527145525175406924446037811561655882013646836607809586111189142507695225405599972760586101420256691678527251864017776329767232493118704587899906) (.leaf 19386284415934017914017793883462617021606739557635722042167806082459620786384280530123555168764837973463487996451773889995960933236769821325178364638906907948225202719496996886568805044359543111384625500525617077268143153846998075939255814197973070100755798851987931571862210644938562179141538199954423879052530435249146945243375097033054826452472767482905523551268084910129154)) (.node (.leaf 19405216370401055947399394523989299840457428331156537083920805941122144728530903707248793878898514390630709957283866577047536299887232254478316762393239611342444586993711614552031076739591001309013284447446789454210814340542772067695453586146732652205911160021664222145479394345108794570056577919190476594077629703037553574344191752394442749193758871492121939113954091736237058) (.leaf 38791537744700845609963834782111413264581442688210264940084262403818789698962329523124949239917890832709416020904611502807537038219629184948460614630724379211174057485730419341436263727097401131683196321139674462698417758661046514778457056884149594255134995906790696190206357090251814820707891166802583816803091170074680445227174080752678810581126196832323330293634717215361026)))) (.node (.node (.node (.leaf 38791500768262540588683857883674637243822964101551028508151971789360959263573627974588036647516056451008124630684986228423913178695880278357259208240365087106811154154245708389080328722535780902012462759358817636057271766925883052912312106861749529456086732170058200519701703912515265259438460816175813735109653746180952456307690922719760040528660971835962861503643474458576897) (.leaf 18524328972828634716452981009955020870103350056383643319286451206468179730666330741792794333784762848616288420327591188901462949940258205348302486031701100518407202629693748827012418757293094807495760468984603127181396861895930557977779711663730447850886293921465349055539097819121108597578980676754865203425003013337121504368365659579838515878333069371325912454459820032)) (.node (.leaf 36976403076012328648541545582797851027968920711061740231494445963060626332598469251468971559834476621332658087183078099439940752473187814260741342717926255591944733101961584731467284160188966028446481955797920374456803410393646363764263319282805461469878602144273001262961589598480050644847107384159439212901136781900049879525856847529268620069731015801146801264678404096) (.leaf 19424166758940259657512794389822212141270285324451274431734698928774542848446669936904617191671904167452660072265176768056139372446413529048732806866818456608711646350279110657903498780713934829367144019054534776962788683453618877922969472938691196112392898617821721472336015552952361995279329215144518669141594354415091143128259263725583032143914314353671567281408626634262528))) (.node (.node (.leaf 19405253346839395388806942075155781393337539646833238994966370799945287872438212607940506086852983499514379606945128139136653801955691665228230591691058325682020390272805088185810409445493359842112927439353458633486413589629748124412807986204237148047760783800452812886710497292835546151584272712351907204633575255345361407071786036770962708559890207509557797739379760432154626) (.leaf 38810469645003282304945169185329617591861472131718477648996271311642743542516030845061807531008372997945501215112485699174874122082769474986135911485365681573560780336139590474334261552040314061310222818278465947249412418192147017638011903835076342316952323008398027213248033160495162003100316721160794685675963451102207912265415666223463453102697187538353021048767694585726977)) (.node (.leaf 18488201555224643804741812154733769088240970099353087653831650891493387864285321717069027550931710421484218074873166453875001107042012233128893956409614228421742305940897225649117102361890254021093114284058085403699337956088115062628333466411844807629647367451834798456393127630981563749311009196085836571956626212498034615434482728447849735680799452608169104733213032448) (.leaf 19405253346804114741215712948971957750553694410369230764531573908265958448249677066845555314936275197522945378387781810063627919371148008141773087386337152280579648917182621941327914942529216906588965411152631036028156306311804365586419906510743021066065992683004717930000771800305696776951608714119122027469214306243474825945727408325672714566920018996734529898601228167806978)))))) (.node (.node (.node (.node (.node (.leaf 19405234840547726840736243283462383405862150533278033975207442800042570525356631258986044312578037157919639195822933932479187453419746945179435271101374568378983652608994782119699785752617520902379272355519435146127435073898121576608690335849714878362307739135225736690587865298816528241317458650567721193838031198963511727183843897090340107154942746471980641207790480656433153) (.leaf 38791519256481675880852584337671737304482488325924073900897253817102993773596950931252608605913480315363381841461785167506933514715126063059587215234022421443302789274919257187995886640117787281766416184232242685556329403759449118668268618771237401164858222411595144573510852763833942376828359922700108223536235065792590642128946015387812011349182117822781499712303714383430658)) (.node (.leaf 38810469681130648219867901154245945828460794290219600729376400197582454125480802521938591707266260656271704714365682781946437897892339078704328153889552436896412975977051178421445211114303155698485321495978991422947219996213053611472337109775651252783698325157380072896078893526258578707738149281672851517590346566684052790729957857140576645585120804503408803227518605747815426) (.leaf 18950424648972389509343360855935311223585543717919665575698531191298954864750037673348711952873786823583400545319826285262290753734470413545122260508177083415082106072825846070013368162686731111087336774716451591300172831816746374297954915576140486460886310136379116891325201681473596514320325176627124899824286573768496876788039621171201851981856968476449509559695735522306))) (.node (.node (.leaf 38791519256499342040774836117790596286775693357359068469231453421078842071800130904382581045593206132557932738078528663262696992838112015874069773591645937757276233848398443039176402721502794435216466793825871872025645684223229013033786459886659643269992445607641654665705229458484011788021977076442310767198720962010230312751746439310044536217705486702433046988853163097850882) (.leaf 38810469681095419210900135908466101826471725625449037768892581426118737920184020327130148813028435727767931600824820753810890455751097619701012197370897599642763367466135793605583689472076119572458420166844163559230092159403308211738558819907324044358393237265941523429179910613798086402386067735685303355914424347398800758926025378951531548705091179863494891149141804514804738)) (.node (.leaf 37900849262698517892359890026406317611055932608959710488375308939024760390787723731261045639398425924690482155138242414955110081262262271107748889651755222969122520446028242640013813066438432578378908138885384433024056029326968837705240561349213991640854278724667341051293284725124667306086364250033304771808040853811401172377379109035481779334408472579048387993439514395650) (.leaf 38791519274536594632270641933603491170735371850587948952584252023798521115486961680035091323765082001202124183665191188473362094565472381702083629480949180496637010321798389653655415081673309411069428280797861069120031742614029975622116713526904949050470768785550518846103394839336460794466089627289143101122994099943398258987586104842457475136996806981482456558977639229948930)))) (.node (.node (.node (.leaf 38810469645020914027908524229905843789665412900392566233462159459043188964239762802482886116984041746817715655798906517798966470861391733762435404600767395740698887922329675023885483637671680671935072992030133977746430507342401972653633049264203026059943155298356786633251058672021372903672185579991756032023341171275454459881502577922700364688374083827100790837670694223873026) (.leaf 37900813188193334900748211466148280804784934483300572191243142099377450320249157947855972385390577091776578503748975266954488880043919295438335900317683405367720700763146224261578532944981290639265124903592659923090011454982119241567194998522382176889032955793757282198389138120411110291529421706573265753421756435054497009161058274489980034604097149402276988663755619435522)) (.node (.leaf 37900813152912670494613808434405272731827686706575910707319465706943761255217096443356663557635443899514518771906424474116390034905533814386481784936378404858511575603186181834582278676421529021735850998700705586476199249981519472768209120181857601578494753411736583917754399306943952804726484893063744589358828168452707418805104556949932580040414374466696004734185733358594) (.leaf 38810432704727606644498165384201614100001182442565726893791770304387717265077292036558549035397755922405963030769844842719025805497250078854591855844903847592996033795594669811982416567312648842400208921334736980736571522347875966591639734385553939077572844507405308222176570044234635412080430323446572738721197175044290706347267057195067731799434508798607001428509379924067330))) (.node (.node (.leaf 37863872894885951490389365761918591140512749725648835387588291874100889758698491656981267249186429804534239416109876147721345005915001965279350763728023307472791495421247925968833172700998004047716888759441766277645557879938064394856684627380006494446478249171776721262699446685696370921921325638495095817726901788935401367553210610341571285672892241851333605600444397126658) (.leaf 38791537744683248323975845433883707200195416323492890032585992751435752858456972562018088348746644394542618342649061227386057627477236587666916939152707715146643679720216654466993749019373807518190790278994830442644586100372379667684488949422139360080274879936416612300081894043586754313895536187411708161019370588484333285715022937142221818846614734566611924116122486751364098)) (.node (.leaf 37863872859605287084254962730175583067555501948924173928347793541786523685076539112994922684706275079875684235408320253228343870974857628334515573208066228274788221736068851058260166341004356640365301323844974249944933968194469912693321239726429862265013712629668282145494011705592899312849493084315282308618814248896804415730121126661492173864088884147739027222444402279426) (.leaf 37863836785100104092643284169917546261284503823265060906789983804016470816843364260357875396165433952349275657387691941026090677764009727059614294088323152536715474463410115359954552174517622329881293994341744587860091054226668815157390348095997731134946792434769492235162569376020467220767314456320086129497835305540139977359225123996484473851625361923994365208075107828738))))) (.node (.node (.node (.node (.leaf 38772605844380811628961637299822580019491363864263712608536354117261272998612878119379683625942672894169242836296328694017223609762434510056705165548349377123512635209492459857972488109185814463787414063085109466547689025749906973516799191520471728186104037213669085368161952143200830656624620083361735012460384231804366943111517245934086661302712395386633984269757810462426114) (.leaf 37882343023890684937844055629932627815903470692100769932880447809316210862158063522301025680317288272034229358355366780789904534642395194758646115737915553471898179880425008091824675719645713532184184494364938501216861415452755620143646613340451609937815702940155954353565585582255765080613530944588799088962100002172310737270148359190514473034334584331463409117252343038978)) (.node (.leaf 37012548108087173632290626649262363232215057661891390455372294199470797511781728059335346332389042044728082352222767540190912072312606146342837438742122352602209786843916598053529918666180182392975786482535462808991129319551083228288028358989288516329122768639795202566716501922809672971615479845730137018883094389565506231070796995800368195847466674378093829459904824322) (.leaf 38772605844345582619993872054042736017502295226632590960894756513975887090416268659906438882024229356652406301909669950775306666838267368361092456898325859340060097256279937089405580421402646968221938565615498119597755287996740202357963605856666430744980567265790173142734857115133479919780557711220945269788556212051871802443177751904054170042003949482533215179423745887437826))) (.node (.node (.leaf 38772605808271077437002260375482477980696010292364023775898810761510562343125826015471052726421603242557610366701576967625037408464696118385260215484847761543562672188624053862314708160888858489378506043797943285257445385591008126775136574632593311983872419950647253116479193287341268120678896014257006816059277323490808718940560955354676907713982534809960753410261275409122306) (.leaf 38772568867977770053591901529778248291060237601351239281132065344161979341289697402698620063415369456195207172509080062613431945881443321489417907257021728406264034066994147612709468193785138690510216365190308218030949504497177877806190681303141020819151468346078827914189460597507362406927276409217603397879615028442113177787779121623195597464307595864147714634539047950746626)) (.node (.leaf 18950424649006809636929986888547483036454663677202216319677487211315117850739630671303866109629553089788022667589707260661572608001080234509825395321389621066768931098412407267107494104705344678033327491978112889676714830366770693625505841111478336908345224996419734847309050870938423946570675622057191190075936238552103263693001737291834744779512762992596217224318508075010) (.leaf 37900849297979148652198695586901181477460400953362620057725996904190351306505677168376762152016285383792640256764307976610661747731964375593909084579397302576860977154004460112030827991455569283381177386769559675235891381371848430578098802333432197945936814148260749098973653051529593112567387347639970242249332959712701130468694118235258666091985367412960362832167225524226)))) (.node (.node (.node (.leaf 19424185265214313717881690212498885486117958305698036541822515691069782091959135923903792888387508472607423891315813134495643885064153078961496093378754493954538205448890812313580063673723803662915148736933294614671458522625080920941612349405547727028206170001037415169250330328489323794502560712947280349068662295536592064256676605102081030437528614195750171793790912751992834) (.leaf 19424185265179033053475555809497788380392491826123609358832686289901515355496881226159625282691396320153337256782650555550276021235198415843455735808225994434687120749669920064893867207278394087420974154695797815984858086915499575444634081139634119615165668005889829390623525600729076995610554345945918873742867793733607011501764098618735381370579240393976532269254794986651650)) (.node (.leaf 19424185229104527870483944162227175856177496862942519607909283385934814304053555767746025268371241857402837500472988596830932683904557117790315756059179845692202497234728928086993654241825674637365048549278405923906792528785760669026349108464631672420680605841309700248554788101908933257328888095782277204542856682807820154361783934381604606286620464745028479748367096046682114) (.leaf 19424148288811220487073617357119951059979884461423920541804369589400719257340758827030443742175522819693539617796370817020112846765136572638846176522821855909929928318463383549676102159916723306283335299346649374434580969409284570953259160075868710580954861811296289604539230916347146184962531133173422503545898731428634803392166724820486954141695321763652320110518271342542850))) (.node (.node (.leaf 37012548142557778776484413782823002768562320427323882779601960925386951133383143968102634313862397698239499228039362125875718152647505782596207304059994008341805436574526339674752843082808538847215156863277921700552991073476325075118621165444769640064536232930061198663826666589025019292808401558949792626912295939663250343854977967596710374067190322458278347626537549826) (.leaf 18950424648972372694422016729225737851781413596576258714913997379843384083454674289429818854421493436753356127060795441811296799397049194343554839652592263051164210143493478775753676227775043242294445003375875331476493984884426782134053914275786280037596096826732009605918857184391094913597255404847976839960146811815799807873339441454739977863299313852568777793596110669825)) (.node (.leaf 0) (.leaf 0))))))))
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

def tampered_blk : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 8193)) (.node (.leaf 2048) (.leaf 10240))) (.node (.node (.leaf 1024) (.leaf 9216)) (.node (.leaf 3072) (.leaf 11264)))) (.node (.node (.node (.leaf 8192) (.leaf 8704)) (.node (.leaf 10240) (.leaf 10752))) (.node (.node (.leaf 9216) (.leaf 9728)) (.node (.leaf 11264) (.leaf 11776))))) (.node (.node (.node (.node (.leaf 2048) (.leaf 10240)) (.node (.leaf 3072) (.leaf 11264))) (.node (.node (.leaf 3072) (.leaf 11264)) (.node (.leaf 11264) (.leaf 11776)))) (.node (.node (.node (.leaf 10240) (.leaf 10752)) (.node (.leaf 11264) (.leaf 11776))) (.node (.node (.leaf 11264) (.leaf 11776)) (.node (.leaf 11268) (.leaf 11780)))))) (.node (.node (.node (.node (.node (.leaf 5120) (.leaf 4096)) (.node (.leaf 7168) (.leaf 6144))) (.node (.node (.leaf 5152) (.leaf 5120)) (.node (.leaf 7200) (.leaf 7168)))) (.node (.node (.node (.leaf 13312) (.leaf 12288)) (.node (.leaf 15360) (.leaf 14336))) (.node (.node (.leaf 13344) (.leaf 13312)) (.node (.leaf 15392) (.leaf 15360))))) (.node (.node (.node (.node (.leaf 7168) (.leaf 6144)) (.node (.leaf 7176) (.leaf 7168))) (.node (.node (.leaf 5120) (.leaf 7168)) (.node (.leaf 7168) (.leaf 15360)))) (.node (.node (.node (.leaf 15360) (.leaf 14336)) (.node (.leaf 15368) (.leaf 15360))) (.node (.node (.leaf 13312) (.leaf 15360)) (.node (.leaf 15360) (.leaf 15364)))))))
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

def v_sep_pk : Nat := 5741249702799712262170809363168398420237795358943847035399275873324558576185378109350366817390442418343652753188180852043349332096344544493646350912870004659325252891842496138623807727215874048600780690026281759659277884309351822675984529985443128397464805143413171159223810830776461311749545910455160015948147100328328014340866356082594645274658643954675330497757288831096753022065822907543624403429321800826877626246112442526098849455014637156758717036637985059553684390238856095082675736368637005392522070805044933010266170913421302999111151608352337051924902078836005632998397531804504088765313561256985053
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

end NewHEC7Facet_6

#print axioms NewHEC7Facet_6.valid_all_finite_graphs_general
#print axioms NewHEC7Facet_6.valid_all_finite_graphs_QNonneg
#print axioms NewHEC7Facet_6.master_new_hec7_facet
#print axioms NewHEC7Facet_6.neg_ctrl_1_tampered_contraction_fails
#print axioms NewHEC7Facet_6.neg_ctrl_2_tightened_facet_violated_by_realized_graph
#print axioms NewHEC7Facet_6.neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_violates_facet
