import HECArbitraryGraph
import HEC7WitnessGraphs

namespace NewHEC7Facet_8
open HECArbitraryGraph
open HEC7WitnessGraphs

/-! # Brand-New N=7 (8-Party) Holographic Entropy Cone Facet Orbit #8 (`0x254aed1880c986e1`)
    - Genuine 8-party non-lift facet (`0` unseparated party pairs / 28, superbalanced `0` / 28).
    - Symmetry orbit size `|S_8 · F| = 40320` (`|Stab| = 1`).
    - Strictly outside ALL `2,880` `C_7` permutations, toric `I_{3,5}`, icosahedral `I_{RP^2}`,
      all 23 `N=7` entries in `ahippelainen/unscaled-contraction-public`, and all `N<=6` lifts.
    - Contraction map dimensions: `m = 12`, `n_split = 15` (`24576` hypercube edges).
    - Certified with ZERO `sorry`, ZERO `native_decide`, standard core axioms only, ZERO semantic gap. -/

def facetVec (s : Fin 127) : Int :=
  match s.val with
  | 4 => -1
  | 7 => -1
  | 8 => -1
  | 10 => -1
  | 12 => -1
  | 16 => -1
  | 25 => -1
  | 30 => 1
  | 31 => 1
  | 34 => 1
  | 36 => 1
  | 40 => 1
  | 41 => 1
  | 42 => -1
  | 43 => -2
  | 50 => 1
  | 63 => 2
  | 70 => -1
  | 72 => 1
  | 77 => -1
  | 82 => 1
  | 83 => 1
  | 84 => 1
  | 98 => -1
  | 99 => -1
  | 107 => -1
  | _ => 0

def I_idx (i : Fin 12) : Fin 127 :=
  match i.val with
  | 0 => f127 30
  | 1 => f127 31
  | 2 => f127 34
  | 3 => f127 36
  | 4 => f127 40
  | 5 => f127 41
  | 6 => f127 50
  | 7 => f127 63
  | 8 => f127 72
  | 9 => f127 82
  | 10 => f127 83
  | 11 => f127 84
  | _ => f127 0

def alpha_lhs (i : Fin 12) : Nat :=
  match i.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 1
  | 5 => 1
  | 6 => 1
  | 7 => 2
  | 8 => 1
  | 9 => 1
  | 10 => 1
  | 11 => 1
  | _ => 0

def J_idx (j : Fin 15) : Fin 127 :=
  match j.val with
  | 0 => f127 4
  | 1 => f127 7
  | 2 => f127 8
  | 3 => f127 10
  | 4 => f127 12
  | 5 => f127 16
  | 6 => f127 25
  | 7 => f127 42
  | 8 => f127 43
  | 9 => f127 43
  | 10 => f127 70
  | 11 => f127 77
  | 12 => f127 98
  | 13 => f127 99
  | 14 => f127 107
  | _ => f127 0

theorem h_split_ok : checkFacetSplit127 facetVec I_idx alpha_lhs J_idx = true := rfl

def blk_0 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 1024)) (.node (.leaf 16384) (.leaf 17408))) (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 2048) (.leaf 3072)) (.node (.leaf 18432) (.leaf 19456))) (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552))))) (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 19456)) (.node (.leaf 25600) (.leaf 27648))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))))))
def blk_1 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 0) (.leaf 1024)) (.node (.leaf 16384) (.leaf 17408))) (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))))) (.node (.node (.node (.node (.node (.leaf 17408) (.leaf 19456)) (.node (.leaf 25600) (.leaf 27648))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 31808)))) (.node (.node (.node (.leaf 17408) (.leaf 19456)) (.node (.leaf 25600) (.leaf 27648))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))))
def blk_2 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))) (.node (.node (.node (.leaf 31744) (.leaf 31748)) (.node (.leaf 31872) (.leaf 31876))) (.node (.node (.leaf 31748) (.leaf 31756)) (.node (.leaf 31876) (.leaf 31884)))))))
def blk_3 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 28672)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 30720)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))))) (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 30720)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 31744) (.leaf 30720)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31752)))) (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))))))
def blk_4 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23680)) (.node (.leaf 31744) (.leaf 31872)))))) (.node (.node (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 18560) (.leaf 19584)) (.node (.leaf 26752) (.leaf 27776))) (.node (.node (.leaf 22656) (.leaf 23680)) (.node (.leaf 30848) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))) (.node (.node (.node (.leaf 19584) (.leaf 23680)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 23680) (.leaf 23688)) (.node (.leaf 31872) (.leaf 31880)))))))
def blk_5 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 21568)) (.node (.leaf 29696) (.leaf 29760)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 17472) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760))) (.node (.node (.leaf 21568) (.leaf 23616)) (.node (.leaf 29760) (.leaf 31808)))) (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 31808)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 19520) (.leaf 23616)) (.node (.leaf 27712) (.leaf 31808))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 31808) (.leaf 31816)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))))))
def blk_6 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31748) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878)))))) (.node (.node (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 30852) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))))) (.node (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))) (.node (.node (.node (.leaf 31872) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))) (.node (.node (.leaf 31876) (.leaf 31884)) (.node (.leaf 31878) (.leaf 31886)))))))
def blk_7 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))))) (.node (.node (.node (.node (.leaf 29760) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))))) (.node (.node (.node (.node (.node (.leaf 31744) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))))) (.node (.node (.node (.node (.leaf 31808) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31746) (.leaf 31754)))) (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))))))
def blk_8 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))))) (.node (.node (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 18560) (.leaf 19584)) (.node (.leaf 26752) (.leaf 27776))) (.node (.node (.leaf 22656) (.leaf 23680)) (.node (.leaf 30848) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))) (.node (.node (.node (.leaf 19584) (.leaf 23680)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 23680) (.leaf 23688)) (.node (.leaf 31872) (.leaf 31880)))))))
def blk_9 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 21568)) (.node (.leaf 29696) (.leaf 29760)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 17472) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760))) (.node (.node (.leaf 21568) (.leaf 23616)) (.node (.leaf 29760) (.leaf 31808)))) (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 31808)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 19520) (.leaf 23616)) (.node (.leaf 27712) (.leaf 31808))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 31808) (.leaf 31816)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))))))
def blk_10 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))) (.node (.node (.node (.leaf 31744) (.leaf 31748)) (.node (.leaf 31872) (.leaf 31876))) (.node (.node (.leaf 31748) (.leaf 31756)) (.node (.leaf 31876) (.leaf 31884)))))) (.node (.node (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876)))) (.node (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31888))) (.node (.node (.leaf 30852) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31892))))) (.node (.node (.node (.node (.leaf 31744) (.leaf 31748)) (.node (.leaf 31872) (.leaf 31876))) (.node (.node (.leaf 31748) (.leaf 31756)) (.node (.leaf 31876) (.leaf 31884)))) (.node (.node (.node (.leaf 31872) (.leaf 31876)) (.node (.leaf 31888) (.leaf 31892))) (.node (.node (.leaf 31876) (.leaf 31884)) (.node (.leaf 31892) (.leaf 31900)))))))
def blk_11 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 29760) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824))) (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))))) (.node (.node (.node (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876))))) (.node (.node (.node (.node (.leaf 31808) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))) (.node (.node (.node (.leaf 31744) (.leaf 31748)) (.node (.leaf 31872) (.leaf 31876))) (.node (.node (.leaf 31748) (.leaf 31756)) (.node (.leaf 31876) (.leaf 31884)))))))
def blk_12 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 16512) (.leaf 17536)) (.node (.leaf 24704) (.leaf 25728))) (.node (.node (.leaf 20608) (.leaf 21632)) (.node (.leaf 28800) (.leaf 29824)))) (.node (.node (.node (.leaf 18560) (.leaf 19584)) (.node (.leaf 26752) (.leaf 27776))) (.node (.node (.leaf 22656) (.leaf 23680)) (.node (.leaf 30848) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 17536) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 21632) (.leaf 23680)) (.node (.leaf 29824) (.leaf 31872)))) (.node (.node (.node (.leaf 19584) (.leaf 23680)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 23680) (.leaf 23688)) (.node (.leaf 31872) (.leaf 31880)))))) (.node (.node (.node (.node (.node (.leaf 18560) (.leaf 19584)) (.node (.leaf 26752) (.leaf 27776))) (.node (.node (.leaf 22656) (.leaf 23680)) (.node (.leaf 30848) (.leaf 31872)))) (.node (.node (.node (.leaf 18576) (.leaf 19600)) (.node (.leaf 26768) (.leaf 27792))) (.node (.node (.leaf 22672) (.leaf 23696)) (.node (.leaf 30864) (.leaf 31888))))) (.node (.node (.node (.node (.leaf 19584) (.leaf 23680)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 23680) (.leaf 23688)) (.node (.leaf 31872) (.leaf 31880)))) (.node (.node (.node (.leaf 19600) (.leaf 23696)) (.node (.leaf 27792) (.leaf 31888))) (.node (.node (.leaf 23696) (.leaf 23704)) (.node (.leaf 31888) (.leaf 31896)))))))
def blk_13 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 17536) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 21632) (.leaf 21696)) (.node (.leaf 29824) (.leaf 29888)))) (.node (.node (.node (.leaf 16512) (.leaf 17536)) (.node (.leaf 24704) (.leaf 25728))) (.node (.node (.leaf 20608) (.leaf 21632)) (.node (.leaf 28800) (.leaf 29824))))) (.node (.node (.node (.node (.leaf 17600) (.leaf 21696)) (.node (.leaf 25792) (.leaf 29888))) (.node (.node (.leaf 21696) (.leaf 23744)) (.node (.leaf 29888) (.leaf 31936)))) (.node (.node (.node (.leaf 17536) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 21632) (.leaf 23680)) (.node (.leaf 29824) (.leaf 31872)))))) (.node (.node (.node (.node (.node (.leaf 19584) (.leaf 23680)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 23680) (.leaf 23744)) (.node (.leaf 31872) (.leaf 31936)))) (.node (.node (.node (.leaf 18560) (.leaf 19584)) (.node (.leaf 26752) (.leaf 27776))) (.node (.node (.leaf 22656) (.leaf 23680)) (.node (.leaf 30848) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 19648) (.leaf 23744)) (.node (.leaf 27840) (.leaf 31936))) (.node (.node (.leaf 23744) (.leaf 23752)) (.node (.leaf 31936) (.leaf 31944)))) (.node (.node (.node (.leaf 19584) (.leaf 23680)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 23680) (.leaf 23688)) (.node (.leaf 31872) (.leaf 31880)))))))
def blk_14 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28800) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 30852) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))))) (.node (.node (.node (.node (.leaf 29824) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))) (.node (.node (.node (.leaf 31872) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))) (.node (.node (.leaf 31876) (.leaf 31884)) (.node (.leaf 31878) (.leaf 31886)))))) (.node (.node (.node (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 30852) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878)))) (.node (.node (.node (.leaf 30864) (.leaf 31888)) (.node (.leaf 31888) (.leaf 31890))) (.node (.node (.leaf 30868) (.leaf 31892)) (.node (.leaf 31892) (.leaf 31894))))) (.node (.node (.node (.node (.leaf 31872) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))) (.node (.node (.leaf 31876) (.leaf 31884)) (.node (.leaf 31878) (.leaf 31886)))) (.node (.node (.node (.leaf 31888) (.leaf 31892)) (.node (.leaf 31892) (.leaf 31894))) (.node (.node (.leaf 31892) (.leaf 31900)) (.node (.leaf 31894) (.leaf 31902)))))))
def blk_15 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29824) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 28800) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826)))) (.node (.node (.node (.leaf 28800) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))))) (.node (.node (.node (.node (.leaf 29888) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826))) (.node (.node (.leaf 29824) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 29824) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))))) (.node (.node (.node (.node (.node (.leaf 31872) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 30852) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))))) (.node (.node (.node (.node (.leaf 31936) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))) (.node (.node (.node (.leaf 31872) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))) (.node (.node (.leaf 31876) (.leaf 31884)) (.node (.leaf 31878) (.leaf 31886)))))))
def blk_16 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504))) (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552)))) (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))))) (.node (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))) (.node (.node (.node (.leaf 23552) (.leaf 22528)) (.node (.leaf 31744) (.leaf 30720))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))))
def blk_17 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504))) (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552))))) (.node (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))) (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))))) (.node (.node (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))) (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504))))) (.node (.node (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 23552))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 23552) (.leaf 23616)))) (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))))))
def blk_18 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256)))) (.node (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))) (.node (.node (.leaf 14852) (.leaf 15876)) (.node (.leaf 31236) (.leaf 32260))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748)))))) (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876)))))))
def blk_19 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30464))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 29184) (.leaf 30208)))) (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))))))
def blk_20 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31232) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 16384) (.leaf 20480)) (.node (.leaf 24576) (.leaf 28672))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 22528)) (.node (.leaf 26624) (.leaf 30720))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23680)) (.node (.leaf 31744) (.leaf 31872)))))))
def blk_21 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 21504) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 16384) (.leaf 20480)) (.node (.leaf 24576) (.leaf 28672))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))))) (.node (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 31808)))) (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))))
def blk_22 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258)))) (.node (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))) (.node (.node (.leaf 31236) (.leaf 32260)) (.node (.leaf 32260) (.leaf 32262))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31748) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878)))))))
def blk_23 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 30208) (.leaf 30464)) (.node (.leaf 30464) (.leaf 30466))) (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210)))) (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))))) (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))))) (.node (.node (.node (.node (.leaf 31744) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))))))
def blk_24 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))) (.node (.node (.node (.leaf 23552) (.leaf 22528)) (.node (.leaf 31744) (.leaf 23552))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 22528) (.leaf 23552)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 23552))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 23552) (.leaf 23560)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))))))
def blk_25 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 21568)))) (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504))))) (.node (.node (.node (.node (.leaf 21568) (.leaf 23616)) (.node (.leaf 29760) (.leaf 21568))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 21568) (.leaf 23616)))) (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))))) (.node (.node (.node (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 23552))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 23552) (.leaf 23616)))) (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 22528) (.leaf 23552))))) (.node (.node (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 31808) (.leaf 23616))) (.node (.node (.leaf 23624) (.leaf 23625)) (.node (.leaf 23616) (.leaf 23624)))) (.node (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 23552))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 23552) (.leaf 23560)))))))
def blk_26 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876))))) (.node (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))) (.node (.node (.node (.leaf 31744) (.leaf 31748)) (.node (.leaf 31872) (.leaf 31876))) (.node (.node (.leaf 31748) (.leaf 31756)) (.node (.leaf 31876) (.leaf 31884)))))))
def blk_27 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))))) (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))))))
def blk_28 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23680)) (.node (.leaf 31744) (.leaf 31872)))))) (.node (.node (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 18560) (.leaf 19584)) (.node (.leaf 26752) (.leaf 27776))) (.node (.node (.leaf 22656) (.leaf 23680)) (.node (.leaf 30848) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))) (.node (.node (.node (.leaf 19584) (.leaf 23680)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 23680) (.leaf 23688)) (.node (.leaf 31872) (.leaf 31880)))))))
def blk_29 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 21568)) (.node (.leaf 29696) (.leaf 29760)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 17472) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760))) (.node (.node (.leaf 21568) (.leaf 23616)) (.node (.leaf 29760) (.leaf 31808)))) (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 31744) (.leaf 31808)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 19520) (.leaf 23616)) (.node (.leaf 27712) (.leaf 31808))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 31808) (.leaf 31816)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))))))
def blk_30 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31748) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878)))))) (.node (.node (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 30852) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))))) (.node (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))) (.node (.node (.node (.leaf 31872) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))) (.node (.node (.leaf 31876) (.leaf 31884)) (.node (.leaf 31878) (.leaf 31886)))))))
def blk_31 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))))) (.node (.node (.node (.node (.leaf 29760) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))))) (.node (.node (.node (.node (.node (.leaf 31744) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))))) (.node (.node (.node (.node (.leaf 31808) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31746) (.leaf 31754)))) (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))))))
def blk_32 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 8192) (.leaf 9216)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 10240) (.leaf 11264)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 24576) (.leaf 28672)))) (.node (.node (.node (.leaf 26624) (.leaf 27648)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))))) (.node (.node (.node (.node (.node (.leaf 0) (.leaf 1024)) (.node (.leaf 16384) (.leaf 17408))) (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 2048) (.leaf 3072)) (.node (.leaf 18432) (.leaf 19456))) (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552))))) (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))))))
def blk_33 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 24576) (.leaf 28672)))) (.node (.node (.node (.leaf 8192) (.leaf 9216)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))) (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 25632))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 24576) (.leaf 25600)))))) (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 0) (.leaf 1024)) (.node (.leaf 16384) (.leaf 17408))) (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))))))
def blk_34 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256)))) (.node (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))) (.node (.node (.leaf 14852) (.leaf 15876)) (.node (.leaf 31236) (.leaf 32260))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748)))))) (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876)))))))
def blk_35 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30240))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 29184) (.leaf 30208)))) (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29728))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 28672)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 30720)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))))))
def blk_36 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208)))) (.node (.node (.node (.leaf 26624) (.leaf 27648)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))) (.node (.node (.node (.leaf 27648) (.leaf 31744)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23680)) (.node (.leaf 31744) (.leaf 31872)))))))
def blk_37 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))) (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 25664) (.leaf 29760)) (.node (.leaf 25696) (.leaf 29792))) (.node (.node (.leaf 29760) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760)))) (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))))) (.node (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 21568)) (.node (.leaf 29696) (.leaf 29760)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 17472) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760))) (.node (.node (.leaf 21568) (.leaf 23616)) (.node (.leaf 29760) (.leaf 31808)))) (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))))
def blk_38 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258)))) (.node (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))) (.node (.node (.leaf 31236) (.leaf 32260)) (.node (.leaf 32260) (.leaf 32262))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31748) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878)))))))
def blk_39 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 30208) (.leaf 30210)) (.node (.leaf 30240) (.leaf 30242))) (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210)))) (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 29698)) (.node (.leaf 29728) (.leaf 29730))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))))) (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))))) (.node (.node (.node (.node (.leaf 29760) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))))))
def blk_40 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 28672)))) (.node (.node (.node (.leaf 26624) (.leaf 27648)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 30720))))) (.node (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))) (.node (.node (.node (.leaf 27648) (.leaf 31744)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))))))
def blk_41 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))) (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 28672))))) (.node (.node (.node (.node (.leaf 25664) (.leaf 29760)) (.node (.leaf 25696) (.leaf 29792))) (.node (.node (.leaf 29760) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760)))) (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))))) (.node (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 21568)) (.node (.leaf 29696) (.leaf 29760)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 17472) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760))) (.node (.node (.leaf 21568) (.leaf 23616)) (.node (.leaf 29760) (.leaf 31808)))) (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))))
def blk_42 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))) (.node (.node (.node (.leaf 31744) (.leaf 31748)) (.node (.leaf 31872) (.leaf 31876))) (.node (.node (.leaf 31748) (.leaf 31756)) (.node (.leaf 31876) (.leaf 31884)))))))
def blk_43 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29728))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 29824)) (.node (.leaf 29728) (.leaf 29856))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))))) (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 29760) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29824))) (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 31744) (.leaf 31752)) (.node (.leaf 31872) (.leaf 31880)))))))
def blk_44 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 24704) (.leaf 25728)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 28800) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29696)))) (.node (.node (.node (.leaf 26752) (.leaf 27776)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 25728) (.leaf 29824)) (.node (.leaf 25760) (.leaf 29856))) (.node (.node (.leaf 29824) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824)))) (.node (.node (.node (.leaf 27776) (.leaf 31872)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 31872) (.leaf 23680)) (.node (.leaf 29824) (.leaf 31872)))))) (.node (.node (.node (.node (.node (.leaf 16512) (.leaf 17536)) (.node (.leaf 24704) (.leaf 25728))) (.node (.node (.leaf 20608) (.leaf 21632)) (.node (.leaf 28800) (.leaf 29824)))) (.node (.node (.node (.leaf 18560) (.leaf 19584)) (.node (.leaf 26752) (.leaf 27776))) (.node (.node (.leaf 22656) (.leaf 23680)) (.node (.leaf 30848) (.leaf 31872))))) (.node (.node (.node (.node (.leaf 17536) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 21632) (.leaf 23680)) (.node (.leaf 29824) (.leaf 31872)))) (.node (.node (.node (.leaf 19584) (.leaf 23680)) (.node (.leaf 27776) (.leaf 31872))) (.node (.node (.leaf 23680) (.leaf 23688)) (.node (.leaf 31872) (.leaf 31880)))))))
def blk_45 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 25728) (.leaf 29824)) (.node (.leaf 25760) (.leaf 29856))) (.node (.node (.leaf 29824) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824)))) (.node (.node (.node (.leaf 24704) (.leaf 25728)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 28800) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 25792) (.leaf 29888)) (.node (.leaf 25824) (.leaf 29920))) (.node (.node (.leaf 29888) (.leaf 21696)) (.node (.leaf 25792) (.leaf 29888)))) (.node (.node (.node (.leaf 25728) (.leaf 29824)) (.node (.leaf 25760) (.leaf 29856))) (.node (.node (.leaf 29824) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824)))))) (.node (.node (.node (.node (.node (.leaf 17536) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 21632) (.leaf 21696)) (.node (.leaf 29824) (.leaf 29888)))) (.node (.node (.node (.leaf 16512) (.leaf 17536)) (.node (.leaf 24704) (.leaf 25728))) (.node (.node (.leaf 20608) (.leaf 21632)) (.node (.leaf 28800) (.leaf 29824))))) (.node (.node (.node (.node (.leaf 17600) (.leaf 21696)) (.node (.leaf 25792) (.leaf 29888))) (.node (.node (.leaf 21696) (.leaf 23744)) (.node (.leaf 29888) (.leaf 31936)))) (.node (.node (.node (.leaf 17536) (.leaf 21632)) (.node (.leaf 25728) (.leaf 29824))) (.node (.node (.leaf 21632) (.leaf 23680)) (.node (.leaf 29824) (.leaf 31872)))))))
def blk_46 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31748) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878)))))) (.node (.node (.node (.node (.node (.leaf 28800) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 30852) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))))) (.node (.node (.node (.node (.leaf 29824) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))) (.node (.node (.node (.leaf 31872) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878))) (.node (.node (.leaf 31876) (.leaf 31884)) (.node (.leaf 31878) (.leaf 31886)))))))
def blk_47 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 29698)) (.node (.leaf 29728) (.leaf 29730))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))))) (.node (.node (.node (.node (.leaf 29824) (.leaf 29826)) (.node (.leaf 29856) (.leaf 29858))) (.node (.node (.leaf 29696) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826)))) (.node (.node (.node (.leaf 29696) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))))) (.node (.node (.node (.node (.node (.leaf 29824) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 28800) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826)))) (.node (.node (.node (.leaf 28800) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826))) (.node (.node (.leaf 30848) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))))) (.node (.node (.node (.node (.leaf 29888) (.leaf 29824)) (.node (.leaf 29824) (.leaf 29826))) (.node (.node (.leaf 29824) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 29824) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31872) (.leaf 31880)) (.node (.leaf 31874) (.leaf 31882)))))))
def blk_48 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504))) (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552)))) (.node (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))))))
def blk_49 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))))) (.node (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504))) (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552))))) (.node (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))) (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))))))
def blk_50 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 13056) (.leaf 14080)) (.node (.leaf 29440) (.leaf 30464))) (.node (.node (.leaf 15104) (.leaf 16128)) (.node (.leaf 31488) (.leaf 32512)))) (.node (.node (.node (.leaf 15104) (.leaf 16128)) (.node (.leaf 31488) (.leaf 32512))) (.node (.node (.leaf 15108) (.leaf 16132)) (.node (.leaf 31492) (.leaf 32516))))) (.node (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256)))) (.node (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))) (.node (.node (.leaf 14852) (.leaf 15876)) (.node (.leaf 31236) (.leaf 32260)))))) (.node (.node (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256)))) (.node (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))) (.node (.node (.leaf 14852) (.leaf 15876)) (.node (.leaf 31236) (.leaf 32260))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748)))))))
def blk_51 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29440) (.leaf 30464)) (.node (.leaf 30464) (.leaf 30496))) (.node (.node (.leaf 31488) (.leaf 32512)) (.node (.leaf 29440) (.leaf 30464)))) (.node (.node (.node (.leaf 13056) (.leaf 14080)) (.node (.leaf 29440) (.leaf 30464))) (.node (.node (.leaf 15104) (.leaf 16128)) (.node (.leaf 31488) (.leaf 32512))))) (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30240))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 29184) (.leaf 30208)))) (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256)))))) (.node (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30464))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 29184) (.leaf 30208)))) (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))))))
def blk_52 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 32256)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 32256))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32260))))) (.node (.node (.node (.node (.leaf 24576) (.leaf 28672)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208)))) (.node (.node (.node (.leaf 26624) (.leaf 30720)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 32256)))))) (.node (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31748))))) (.node (.node (.node (.node (.leaf 16384) (.leaf 20480)) (.node (.leaf 24576) (.leaf 28672))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 22528)) (.node (.leaf 26624) (.leaf 30720))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))))))
def blk_53 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 30208)) (.node (.leaf 29728) (.leaf 30240))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))) (.node (.node (.node (.leaf 24576) (.leaf 28672)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208)))))) (.node (.node (.node (.node (.node (.leaf 21504) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 16384) (.leaf 20480)) (.node (.leaf 24576) (.leaf 28672))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))))))
def blk_54 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29440) (.leaf 30464)) (.node (.leaf 30464) (.leaf 30466))) (.node (.node (.leaf 31488) (.leaf 32512)) (.node (.leaf 32512) (.leaf 32514)))) (.node (.node (.node (.leaf 31488) (.leaf 32512)) (.node (.leaf 32512) (.leaf 32514))) (.node (.node (.leaf 31492) (.leaf 32516)) (.node (.leaf 32516) (.leaf 32518))))) (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258)))) (.node (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))) (.node (.node (.leaf 31236) (.leaf 32260)) (.node (.leaf 32260) (.leaf 32262)))))) (.node (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258)))) (.node (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))) (.node (.node (.leaf 31236) (.leaf 32260)) (.node (.leaf 32260) (.leaf 32262))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750)))))))
def blk_55 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 30464) (.leaf 30466)) (.node (.leaf 30496) (.leaf 30498))) (.node (.node (.leaf 29440) (.leaf 30464)) (.node (.leaf 30464) (.leaf 30466)))) (.node (.node (.node (.leaf 29440) (.leaf 30464)) (.node (.leaf 30464) (.leaf 30466))) (.node (.node (.leaf 31488) (.leaf 32512)) (.node (.leaf 32512) (.leaf 32514))))) (.node (.node (.node (.node (.leaf 30208) (.leaf 30210)) (.node (.leaf 30240) (.leaf 30242))) (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210)))) (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258)))))) (.node (.node (.node (.node (.node (.leaf 30208) (.leaf 30464)) (.node (.leaf 30464) (.leaf 30466))) (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210)))) (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))))))
def blk_56 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 24576) (.leaf 28672))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 26624) (.leaf 30720))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504)))) (.node (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 23552)))))) (.node (.node (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))) (.node (.node (.node (.leaf 23552) (.leaf 22528)) (.node (.leaf 31744) (.leaf 23552))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))))
def blk_57 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 24576) (.leaf 28672))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 29760) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760))) (.node (.node (.leaf 31808) (.leaf 23616)) (.node (.leaf 29760) (.leaf 21568)))) (.node (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504)))))) (.node (.node (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 21568)))) (.node (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 20480) (.leaf 21504))))) (.node (.node (.node (.node (.leaf 21568) (.leaf 23616)) (.node (.leaf 29760) (.leaf 21568))) (.node (.node (.leaf 23616) (.leaf 23624)) (.node (.leaf 21568) (.leaf 23616)))) (.node (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 21504))) (.node (.node (.leaf 23552) (.leaf 23616)) (.node (.leaf 21504) (.leaf 23552)))))))
def blk_58 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256)))) (.node (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))) (.node (.node (.leaf 14852) (.leaf 15876)) (.node (.leaf 31236) (.leaf 32260))))) (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748)))))) (.node (.node (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))) (.node (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 14340) (.leaf 15364)) (.node (.leaf 30724) (.leaf 31748))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31876)))))))
def blk_59 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30240))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 29184) (.leaf 30208)))) (.node (.node (.node (.leaf 12800) (.leaf 13824)) (.node (.leaf 29184) (.leaf 30208))) (.node (.node (.leaf 14848) (.leaf 15872)) (.node (.leaf 31232) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29728))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 12288) (.leaf 13312)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 14336) (.leaf 15360)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 30720) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31872)))))))
def blk_60 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 30208)))) (.node (.node (.node (.leaf 26624) (.leaf 27648)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 32256))))) (.node (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))) (.node (.node (.node (.leaf 27648) (.leaf 31744)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 31744) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23680)) (.node (.leaf 31744) (.leaf 31872)))))))
def blk_61 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))) (.node (.node (.node (.leaf 24576) (.leaf 25600)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 25664) (.leaf 29760)) (.node (.leaf 25696) (.leaf 29792))) (.node (.node (.leaf 29760) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760)))) (.node (.node (.node (.leaf 25600) (.leaf 29696)) (.node (.leaf 25632) (.leaf 29728))) (.node (.node (.leaf 29696) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696)))))) (.node (.node (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 21568)) (.node (.leaf 29696) (.leaf 29760)))) (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696))))) (.node (.node (.node (.node (.leaf 17472) (.leaf 21568)) (.node (.leaf 25664) (.leaf 29760))) (.node (.node (.leaf 21568) (.leaf 23616)) (.node (.leaf 29760) (.leaf 31808)))) (.node (.node (.node (.leaf 17408) (.leaf 21504)) (.node (.leaf 25600) (.leaf 29696))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))))))
def blk_62 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258)))) (.node (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))) (.node (.node (.leaf 31236) (.leaf 32260)) (.node (.leaf 32260) (.leaf 32262))))) (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750)))))) (.node (.node (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 30724) (.leaf 31748)) (.node (.leaf 31748) (.leaf 31750))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))) (.node (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874))) (.node (.node (.leaf 31748) (.leaf 31876)) (.node (.leaf 31876) (.leaf 31878)))))))
def blk_63 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 30208) (.leaf 30210)) (.node (.leaf 30240) (.leaf 30242))) (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210)))) (.node (.node (.node (.leaf 29184) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 31232) (.leaf 32256)) (.node (.leaf 32256) (.leaf 32258))))) (.node (.node (.node (.node (.leaf 29696) (.leaf 29698)) (.node (.leaf 29728) (.leaf 29730))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))))) (.node (.node (.node (.node (.node (.leaf 29696) (.leaf 30208)) (.node (.leaf 30208) (.leaf 30210))) (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698)))) (.node (.node (.node (.leaf 28672) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 30720) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))))) (.node (.node (.node (.node (.leaf 29760) (.leaf 29696)) (.node (.leaf 29696) (.leaf 29698))) (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746)))) (.node (.node (.node (.leaf 29696) (.leaf 31744)) (.node (.leaf 31744) (.leaf 31746))) (.node (.node (.leaf 31744) (.leaf 31872)) (.node (.leaf 31872) (.leaf 31874)))))))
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
def lvl_7_16 : BTree 7 := .node blk_32 blk_33
def lvl_7_17 : BTree 7 := .node blk_34 blk_35
def lvl_7_18 : BTree 7 := .node blk_36 blk_37
def lvl_7_19 : BTree 7 := .node blk_38 blk_39
def lvl_7_20 : BTree 7 := .node blk_40 blk_41
def lvl_7_21 : BTree 7 := .node blk_42 blk_43
def lvl_7_22 : BTree 7 := .node blk_44 blk_45
def lvl_7_23 : BTree 7 := .node blk_46 blk_47
def lvl_7_24 : BTree 7 := .node blk_48 blk_49
def lvl_7_25 : BTree 7 := .node blk_50 blk_51
def lvl_7_26 : BTree 7 := .node blk_52 blk_53
def lvl_7_27 : BTree 7 := .node blk_54 blk_55
def lvl_7_28 : BTree 7 := .node blk_56 blk_57
def lvl_7_29 : BTree 7 := .node blk_58 blk_59
def lvl_7_30 : BTree 7 := .node blk_60 blk_61
def lvl_7_31 : BTree 7 := .node blk_62 blk_63
def lvl_8_0 : BTree 8 := .node lvl_7_0 lvl_7_1
def lvl_8_1 : BTree 8 := .node lvl_7_2 lvl_7_3
def lvl_8_2 : BTree 8 := .node lvl_7_4 lvl_7_5
def lvl_8_3 : BTree 8 := .node lvl_7_6 lvl_7_7
def lvl_8_4 : BTree 8 := .node lvl_7_8 lvl_7_9
def lvl_8_5 : BTree 8 := .node lvl_7_10 lvl_7_11
def lvl_8_6 : BTree 8 := .node lvl_7_12 lvl_7_13
def lvl_8_7 : BTree 8 := .node lvl_7_14 lvl_7_15
def lvl_8_8 : BTree 8 := .node lvl_7_16 lvl_7_17
def lvl_8_9 : BTree 8 := .node lvl_7_18 lvl_7_19
def lvl_8_10 : BTree 8 := .node lvl_7_20 lvl_7_21
def lvl_8_11 : BTree 8 := .node lvl_7_22 lvl_7_23
def lvl_8_12 : BTree 8 := .node lvl_7_24 lvl_7_25
def lvl_8_13 : BTree 8 := .node lvl_7_26 lvl_7_27
def lvl_8_14 : BTree 8 := .node lvl_7_28 lvl_7_29
def lvl_8_15 : BTree 8 := .node lvl_7_30 lvl_7_31
def lvl_9_0 : BTree 9 := .node lvl_8_0 lvl_8_1
def lvl_9_1 : BTree 9 := .node lvl_8_2 lvl_8_3
def lvl_9_2 : BTree 9 := .node lvl_8_4 lvl_8_5
def lvl_9_3 : BTree 9 := .node lvl_8_6 lvl_8_7
def lvl_9_4 : BTree 9 := .node lvl_8_8 lvl_8_9
def lvl_9_5 : BTree 9 := .node lvl_8_10 lvl_8_11
def lvl_9_6 : BTree 9 := .node lvl_8_12 lvl_8_13
def lvl_9_7 : BTree 9 := .node lvl_8_14 lvl_8_15
def lvl_10_0 : BTree 10 := .node lvl_9_0 lvl_9_1
def lvl_10_1 : BTree 10 := .node lvl_9_2 lvl_9_3
def lvl_10_2 : BTree 10 := .node lvl_9_4 lvl_9_5
def lvl_10_3 : BTree 10 := .node lvl_9_6 lvl_9_7
def lvl_11_0 : BTree 11 := .node lvl_10_0 lvl_10_1
def lvl_11_1 : BTree 11 := .node lvl_10_2 lvl_10_3
def lvl_12_0 : BTree 12 := .node lvl_11_0 lvl_11_1
def mapTree : BTree 12 := lvl_12_0

def alphaNat (i : Nat) : Nat :=
  if hi : i < 12 then alpha_lhs ⟨i, hi⟩ else 0

/-- **THEOREM 1A (UNIVERSAL VALIDITY OVER ANY `OrderedAddCommMonoid W`, INCL. `ℝ≥0`, `ℚ≥0`, `ℕ`):**
    Holds on EVERY finite 8-party graph `(V, verts, w, bdry)` with arbitrary nonnegative weights `w : V → V → W`. -/
theorem valid_all_finite_graphs_general
    {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin 8 → V)
    (U : Fin 12 → (V → Bool)) (hU : ∀ i, Admissible bdry (subset7 (I_idx i)) (U i))
    (M : Fin 15 → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (subset7 (J_idx j)) (M j)) :
    ole (listSum (fun j : Fin 15 => nsmul 1 (cutWeight verts w (M j))) (List.finRange 15))
        (listSum (fun i : Fin 12 => nsmul (alpha_lhs i) (cutWeight verts w (U i))) (List.finRange 12)) := by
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
    (U : Fin 12 → (V → Bool)) (hU : ∀ i, Admissible bdry (subset7 (I_idx i)) (U i))
    (M : Fin 15 → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (subset7 (J_idx j)) (M j)) :
    ole (listSum (fun j : Fin 15 => nsmul 1 (cutWeight verts w (M j))) (List.finRange 15))
        (listSum (fun i : Fin 12 => nsmul (alpha_lhs i) (cutWeight verts w (U i))) (List.finRange 12)) :=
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
def R_pk_32 : Nat := 3478779835516518066834642280533847398011492815283675838981655678317543567470856736853694203637585782225083468495353990586349554155628409681208669114385
theorem realized_r_32 : RealizedHEC7Vector (rayOf R_pk_32) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_32 1983194128 1984058128 346970412075065940791527588688873618315138492093449364465949780387763054006242303469770856770705184114779494801250254474000367517065150509162120407902829900716054359025228584036197034688857769689353086864579254713222866938733579832975235771881583069007638839168126264450919118899468963634303818665554084096 rfl rfl rfl rfl
def R_pk_33 : Nat := 3478776908877077704131731693908382753217590945223473261570940945728632587789815006480487832608596091822935338963932722842219473873738093247248751136785
theorem realized_r_33 : RealizedHEC7Vector (rayOf R_pk_33) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_33 1936008208 1967285008 346970412075065911669788453059866655276904825546536995220989083339689005427745630241792286829264503576568265954506440886968283498762821027639701201260584802110739685897857450444743757064355990746529244919429981126609105171238325839909080772313889236145189208891228922281531665507444872195185667507315015936 rfl rfl rfl rfl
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
def R_pk_39 : Nat := 3286976666513478460476355789987890765103950213413638125149485631298989140099271291175812921173500834420936156054422472460415352511488599687381943062785
theorem realized_r_39 : RealizedHEC7Vector (rayOf R_pk_39) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_39 1936007488 1967219488 346970286998148721499895157854372663984608656441482909884959212537581832817477039405739172068735037012794132787519584428177428625534056000035604077045118750046173108963099055479262172065314725885045717839883765850442208976549794675855046083192922329127284845326519141128287734371748071543278748342803301376 rfl rfl rfl rfl
def R_pk_40 : Nat := 59152842844545444194915025207136103660075498912843248092081868890958609763627564792595461376757312540114657682418618103459236384188529077362014155706625
theorem realized_r_40 : RealizedHEC7Vector (rayOf R_pk_40) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_40 929374528 1698788128 8326545006089591110553134634160489035889768685204598428831873088370577092124414771354916606749584082840631812120292648166344471356761895596809730670853936663263668315704185636015777785006691919480112846873571572511486674205559136157855976833692789378357475335731455970143294004342937481756883014528336896 rfl rfl rfl rfl
def R_pk_41 : Nat := 3286227446816745608531245772442485778043787036561237954580189721481614676731856308962865867690894444273992380177276363679226338783132759624523335139585
theorem realized_r_41 : RealizedHEC7Vector (rayOf R_pk_41) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_41 1935823168 1966171168 346970286996240199203902575254042990296871069860625013682136605380074104645890150932049338467875049293654649464093883448673959547813507944744796575843856118370581505814544504735336806571852440233964344432847060093538224251253804325495170799013445350101127572573485237906075214577892182472078221412113908736 rfl rfl rfl rfl
def R_pk_42 : Nat := 59152043872073470123453517540320370008473500556119875012951424113583440199175772542426276809323952550362574939611999838951856400203016023028296117649665
theorem realized_r_42 : RealizedHEC7Vector (rayOf R_pk_42) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_42 846614848 1412527648 8326545009286381487934916157792177668130842908616277036218813151714268623446169160685401280530336680622642424985207104147921561386656905122334743289379958495364963235558796841004529620984171528170260431860018929075077398764548845099641349877235578965808335612976945605647513674292698329769187806990631936 rfl rfl rfl rfl
def R_pk_43 : Nat := 59140056358354767571405215727289856906102747786512251311397766545952072768481689628130527608159239733371409635254004667087640127789871919602915782692865
theorem realized_r_43 : RealizedHEC7Vector (rayOf R_pk_43) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_43 846599488 1411479088 8326546475031504810238353210981566693212052164299621964611992113163506716416293393840907938258947348509723787680347448701003635971135952061145656097014937292629058848064404702208439449553898325701217656175302208746607111854222916086138534417887514065623871383653883382235682362059121208550647548338308096 rfl rfl rfl rfl
def R_pk_44 : Nat := 3273443885741241322228157422148476052978260611592476117980389852040127329231366472655845366437734022158291139716556132107591982916221166081253072502785
theorem realized_r_44 : RealizedHEC7Vector (rayOf R_pk_44) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_44 1931568448 1931568448 346970286341607111458155115306588197297912585538528845049259144803767379935277482769771693075493934837713377681720257008931662626993408528094067129381005292141764144270339121216467439030110434991950815865020960235311942954596231712790149259166741092679810412082288690591491030259059701436830756080758096896 rfl rfl rfl rfl
def R_pk_45 : Nat := 59139310065386440142016798579850621368143342708274993115153437003362314998321425421022413801154783850522773536399219585187969919135247647655935316393985
theorem realized_r_45 : RealizedHEC7Vector (rayOf R_pk_45) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_45 924935488 1663137088 8326546481392236243256926740563322052692729359960873625640601625071605523740679893438463848852730623457205127743153367115822792421698347513053538156391464888106685374697492658642611909024236005534419871589336194790738385589278578622405433958545905060571982467900786304484472667858036434918228204466799616 rfl rfl rfl rfl
def R_pk_46 : Nat := 59139307138747348661901549884537462117298644437518427356371269548551664302511550789962818079840915994149031737445545265369998474845286058850532812980225
theorem realized_r_46 : RealizedHEC7Vector (rayOf R_pk_46) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_46 846292288 1394701888 8326546481393245796880295212080478971281548459881875502855923433304370878283117841106484914783471747961589772793944351726807958771339564995686103596875101805311440674206251560984342702848850626443207957245943842357229029984994818918816195446252182810824173634980254291680893623827001325680421117301687296 rfl rfl rfl rfl
def R_pk_47 : Nat := 59139260312521884980057570759488331659315962631335246643701319126316536945117277198291977604466166361518150718367684567310195789221222222771635553828865
theorem realized_r_47 : RealizedHEC7Vector (rayOf R_pk_47) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_47 840394048 1126266448 8326546481661631744754251954849367180460145344426184045274791699914623983377226008871166141234882768940314027631575743316023545252996166883340398686576746688025874894661519804496361632826400734580459678205388313519726536614068297147119256165783780090332381968136105094408992908089279372638672345599640576 rfl rfl rfl rfl
def R_pk_48 : Nat := 218222723668377822232219896926976424505842441433600361455121978041238049034586585360723408545185257219998649263424413738293076394639452637505630834960
theorem realized_r_48 : RealizedHEC7Vector (rayOf R_pk_48) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_48 1985159428 1984971553 346927594077086142893206396687385784821960112495250959493795119156291016541733757558893421939800577838882667706162023499546629179376492604895578130770776226153085217826919538303151442031320721011158158201907939561451685095821072879682897891161800551191068082820421596045977615778916408111798284662243131396 rfl rfl rfl rfl
def R_pk_49 : Nat := 218175897437332018985650510958124547653499376207270106504082131626425681144765531452178709626696778508011136245353955967812417089613734418920470745360
theorem realized_r_49 : RealizedHEC7Vector (rayOf R_pk_49) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_49 1983193348 1983927073 346927594077081172783060582661368737146658414304713051648807707273308097103843634666161270243313882687189567466119090310345354403930704663862689070770353583884114123456433719100832178173494255578785425993718026198157610839389755237070268289048879110664835410146368007477732160235644681296551551231596756996 rfl rfl rfl rfl
def R_pk_50 : Nat := 218172970797891656282739924332659902571008592500741429809937694646455144124384247163062857547237252922994294294998586071924500032052734129240792895760
theorem realized_r_50 : RealizedHEC7Vector (rayOf R_pk_50) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_50 1936007428 1967153953 346927594077081143661321447032327287041432211530518808965608159232275605298693202915293205428359012603610083373489982282053557318445684925451185637280647667210361353560909959818807630480354042420038420592233754703542408286014967264439544931727419809901401679786410113237670629777536644774433336930175352836 rfl rfl rfl rfl
def R_pk_51 : Nat := 56084039150449415335793974581403606872736986415418876536134634599891171166266136495782190213467204772273731664170484589128027780973046400523381959037200
theorem realized_r_51 : RealizedHEC7Vector (rayOf R_pk_51) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_51 929374468 1698722593 8465296999559219085913011923090317041388986624002325925270909192711190731628818777219056004524530218853536350905012677268950518974214070719639467780603825844983711276596580838466655087100879953622071376637924958210367252599931244901694877473981422506328350618173044213931114666403976471370302961039245316 rfl rfl rfl rfl
def R_pk_52 : Nat := 56083289930752682569026577256168753577769895975259082490259835215024160088184968153498735881074763712652042098090647031438359969315923269908648482111760
theorem realized_r_52 : RealizedHEC7Vector (rayOf R_pk_52) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_52 929190148 1697674273 8465297002740089579233985183784195600194541850258967645819500400480751116443642709509464458657627988223224834519297842615832411749447669888430900196320695310879124660968618629070569423595273545825650315025539761609702640060455379506451535723677812067168057803182112020592347157126073066038451090317443076 rfl rfl rfl rfl
def R_pk_53 : Nat := 217376924870113001091060520818403038657375049910888725941495452559313953573929576272969976710308864983886045719912204220799125454779549773969503551760
theorem realized_r_53 : RealizedHEC7Vector (rayOf R_pk_53) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_53 1931890948 1949328673 346927594075162681145037229590701561590606149080720532220155226906568574858170373132792161877504465412878727685380099278343925019958481568053254728921005040691198905258585713626938701666827158678114703013183470304795401608810638722300829433205264557668067236756297364074675112131469339747004954167891525636 rfl rfl rfl rfl
def R_pk_54 : Nat := 56083243104521636771103614913469311181673440412357985260497915602567009323621810524246134412558304626422149945687505275171816124877753043613442116682000
theorem realized_r_54 : RealizedHEC7Vector (rayOf R_pk_54) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_54 925257988 1680897313 8465297002754999909671427244177960325921088053549751707305865286820220286743223186482085862117815388620244881872396294004037625970572843813124777697609968228512086558275033718054502316679894848750255709893894405807951453733042084954117609000772373669301480555409613693743056179279055294627610635677007876 rfl rfl rfl rfl
def R_pk_55 : Nat := 56083240177882196408733429767048184629138192597546783647878094984732377938904720552712477884628893981513163682248293168113939691570001644566310413140240
theorem realized_r_55 : RealizedHEC7Vector (rayOf R_pk_55) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_55 846614788 1412462113 8465297002756009463294795714557044033757246724724245375868583449041292601322569144048322789266190542988161727233575297767796582311629688028377518833720733647373201807849195376023554997830700842146928363253634474651863904663851866443180851643023303827587291805742358106270491084864020315802279624694628356 rfl rfl rfl rfl
def R_pk_56 : Nat := 56071302415604958300737862988426071952836735121793702628360934831711081665362138995850140926603361469760030911584323086804219052378045067007213921439760
theorem realized_r_56 : RealizedHEC7Vector (rayOf R_pk_56) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_56 929174788 1696625713 8465298468485212901539158027890003798601908853932938660129878709999219154740167826232009422443318409897645818438225936495980289348926324724753945313312477334765171748888128237761877426022195402759524928904248214838302653516864741444616616089270187527848898406717900809306535539176922841906900840378335236 rfl rfl rfl rfl
def R_pk_57 : Nat := 205389409722387369979651574038650177505406720606006065199163540823025088779461938543752942257768990755998807136326029062206620386399794001268412780560
theorem realized_r_57 : RealizedHEC7Vector (rayOf R_pk_57) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_57 1931875588 1948280113 346927593423720404112898897096340103443729186561812699421368007080123031255188958406276484426701146067289174886928841545809233323818617134624790576634706814905706577185743489335019733354730657921803961352689833139599531095894706788624134580894845670302305112820831619534821186679670830549475676892390817796 rfl rfl rfl rfl
def R_pk_58 : Nat := 56071255589373912502814819435000863674699827877020769977605471952401867548447860228696202380794161202349883786709648086714133115849997168406799332675600
theorem realized_r_58 : RealizedHEC7Vector (rayOf R_pk_58) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_58 925242628 1679848753 8465298468500123231976600088283768524328455057225592269152607918368443180179883819083125037803504223241161619941657788264603499216643258682714834751452656423303096296762626403719066678550827657157690111814343414082305457592106821094553116658166950517098515417534899855377236452779505629820971282021548036 rfl rfl rfl rfl
def R_pk_59 : Nat := 56071252662734472140444629212909376754537051832092578651173554880388755492344355492598400700824258767572217671079045865114889530443482109848372094439440
theorem realized_r_59 : RealizedHEC7Vector (rayOf R_pk_59) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_59 846599428 1411413553 8465298468501132785599968558662852232164613728399939879314047617930940896701406689470904087920836054534819472480381792958496996931716881597757116716289138895195096222875201895248650688247950455672700839137173531015643674025464557827830601627516833072253039920854064744981306684221704519425007385242304516 rfl rfl rfl rfl
def R_pk_60 : Nat := 204640190025654518034541556493245190444116243242482591024666989973479360126315318304359398820338644171780952298041840866872289176981305748899478175760
theorem realized_r_60 : RealizedHEC7Vector (rayOf R_pk_60) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_60 1931568388 1931502913 346927593420539533619577912534924112770652675606003169417925847631973250782341925516717460967824430273221119200431167365551365316822329058354541893085667226880945420374949561016382764578209103769637177751805693614094615927557426035512379385539137003654561845180103549638348220507042224764394275883735908356 rfl rfl rfl rfl
def R_pk_61 : Nat := 56070456616806693575752888625581128808030650000279891643578708879810027944907460789308435517518404342650637783266804458078872114971211985446772145127440
theorem realized_r_61 : RealizedHEC7Vector (rayOf R_pk_61) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_61 840393988 1126200913 8465298475131259720115873809274556329289931529397831517455757189005603402509055721664130044274946764301253649627235577017220294551418072941662743937527687449062433244192285108621291716836812883556443288532159354474955429457585894505060220554649137727307217881925769920024429425084972407448518291003604996 rfl rfl rfl rfl
def R_pk_62 : Nat := 13638920229274292273755642712474632504550931472191311506026546520386233714473855388652419798759212453704302652041983904601707216933114028099525218560
theorem realized_r_62 : RealizedHEC7Vector (rayOf R_pk_62) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_62 1982992468 1980781618 346927384962201723170292960528408644175199969026315458724155871787153056816516936087151393715732291959080466076232070642473596711457444710011712625744165222656648096746872394271614965696487322565683536595862294098667439487715320443784044308191475389183252199662021956903157524323235865490388117184443319556 rfl rfl rfl rfl
def R_pk_63 : Nat := 55879502173241359153614282174240868437816948246490544441380627225427000702435179786933138532768722492458839257668274454733394930700725294057401270472960
theorem realized_r_63 : RealizedHEC7Vector (rayOf R_pk_63) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_63 929173588 1695577138 8465882160765433695559502252471863188741796203455336387205298626352336354891659678250491773414431843243320933899972249332640149713970772905259016783289749009787381641188693351504917405178602814847223134151195045019147241016576664416157255666663432138222119738087443042124102212023647870149723016912700676 rfl rfl rfl rfl
def R_pk_64 : Nat := 13589167358788126324275670118158110569717082539332311759633279579946990095646479290186767864270382291702712498255632399669362896925385803753673724160
theorem realized_r_64 : RealizedHEC7Vector (rayOf R_pk_64) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_64 1931874388 1947231538 346927384962191753828262196838504409569256975383062402219368735698714361411042765231345752375845592825278360782267086358103548945666961668165554790876159371513478195257920755352818618463206789392307378440634034821638779213417209857393598767756855021671380488065319596473154880311585934396899509784440472836 rfl rfl rfl rfl
def R_pk_65 : Nat := 55879455347010313350367794038661140570419972834653447329240465709730846101232182494192305190545804372549172775716350932236431231418221877043807097196800
theorem realized_r_65 : RealizedHEC7Vector (rayOf R_pk_65) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_65 925241428 1678800178 8465882160780344025996944312865627914476372052751726780275538870638896762911121851313379088562721291435101771759373040429172051308390263164910873087405111509048333405508752964031461175332171602677451652582021605227691894365726425901947501866862275948409096722490255395313405418221788947411239100525577476 rfl rfl rfl rfl
def R_pk_66 : Nat := 55879452420370872987664888530184996175928442529283745723972001168421018497220382721605094756759359465545836362197772192200367788633831746843938849296640
theorem realized_r_66 : RealizedHEC7Vector (rayOf R_pk_66) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_66 846598228 1410364978 8465882160781353579620312783244711622311432920761501001992982920759571145873351288333017936894189403421169393718597649723267405418173788549259756690159235698934804168907436354597776125793435726944310761786641955788470867990947232149342111336084222384544499098436200052221035822345924683207540306788484356 rfl rfl rfl rfl
def R_pk_67 : Nat := 55878706127313580498423983711351802153149560421245261987007270454320173805295291237250587804126243685915949309922299486125317199486752754843800665391360
theorem realized_r_67 : RealizedHEC7Vector (rayOf R_pk_67) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_67 924934228 1662022978 8465882167142085012638893094397807461108441782906925582545069953870306553045066975235533660516125831082675669852698998910076145326687884620077933300312317428154623045804461581599406629302608021328433870700333470434912992773002774400541949908926224608946926233682816899226330847838729620557653698456585476 rfl rfl rfl rfl
def R_pk_68 : Nat := 55878656374443094332474590046229915212000881857380262872820599083769894133853046371409532597450320536042101359568440782311397362509995991776223883690240
theorem realized_r_68 : RealizedHEC7Vector (rayOf R_pk_68) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_68 840392788 1125152338 8465882167411480514136218033856415725338540534505928915055303891076474853116417750919179203561507217889737591425514017618777554255463945580140615963675532922887155324945815238422491876747999054403475390180969704696670969828386919657139057684106807859548990446037428651119106569807581579946805188678911236 rfl rfl rfl rfl
def R_pk_69 : Nat := 852432514329643267756705793000262356458275870926172303836694429678861686318904923185229267401063739487045847281156932242219657716428316895402332160
theorem realized_r_69 : RealizedHEC7Vector (rayOf R_pk_69) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_69 1931544148 1913677123 346927383981847467786733134938574086150549744946914578397836716620280706073139957002314141648511752691747123704656345468966936072715698362284726400875349696653514824435712454760566203571713808788774959813084360800107390293279195800192942014905345468929861680966483062938389428242510035318313572309177599236 rfl rfl rfl rfl
def R_pk_70 : Nat := 55866718612165854867312666803394583958310103998061792871458918801428584702364951233988888618883191487827244039383605593983419150930037284969655223521280
theorem realized_r_70 : RealizedHEC7Vector (rayOf R_pk_70) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_70 924911188 1645245763 8465884610050623883149250292157246086986564727941130131260335989294901652984116345057588633067572691458391383790809990336969549992715906684178962818599519295088379237530897739681641536260226276769117958144860154898392494696491462591441693792407623256269447701290656268787878873509016444341451115500799236 rfl rfl rfl rfl
def R_pk_71 : Nat := 55866715685526414504609756218013440973230742292074987239405683242444585577974824394434855308144760730954056950162266146372940409118754315185682265477120
theorem realized_r_71 : RealizedHEC7Vector (rayOf R_pk_71) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_71 846267988 1376810563 8465884610051633436772618762536329794821625595950634144925838694012573331056292103927302169337184804686800922936058229970923498779405077865957861300705815354679294361969318842931446948936520686522080318243977480005265395728641176504739642766941426236199641367552881288865140544175965806445935788783174916 rfl rfl rfl rfl
def R_pk_72 : Nat := 55866668859295368701363186851876570767493445522207968554398643153435883363296515466853013401977004690332051286801763403633020963153548383449657732239360
theorem realized_r_72 : RealizedHEC7Vector (rayOf R_pk_72) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_72 840369748 1108375123 8465884610320019384646575231615854351216663479474429091955453499541287016743751353501391378822500644701384525788629998860802913092690561825203667093701512805630510241121689566559217711567101976680960761765488958793076661718287660490589254262789745323604060461016575478650326420806569090979014371701032196 rfl rfl rfl rfl
def R_pk_73 : Nat := 55865919639598635849418076835730422433120498638077907963720876318650353728539156139604930319399035180675716458713928442094974224834598919151350950461440
theorem realized_r_73 : RealizedHEC7Vector (rayOf R_pk_73) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_73 839939668 839939668 8465884682207692533700413617245709048846628358736710806143911086010717403490637379679558445458287018684564955281933888812215688869590299332053606352017817548927484725215409783111392229075442352468508749771002575034469726924550233163371047521258267037542879905124369065348957539722316115006244984262624516 rfl rfl rfl rfl
def R_pk_74 : Nat := 3492412512248319585342188671778643947486183223280942732786517892320103693916827314177364025926201142380266508302402229776042367387968316824231570645265
theorem realized_r_74 : RealizedHEC7Vector (rayOf R_pk_74) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_74 1985167888 1985167888 346970412400792049417740833162326285161770597741037711127367359735107453155264061767882306901720284887613166712703398499519740836301991270182689429946136479609803723041077231675408727445376768282009567733122439946386443430446309566598377962457836943920630481577045445602606154946415580193830281111591321856 rfl rfl rfl rfl
def R_pk_75 : Nat := 59369467232956058684592401929630306089898586832805510598816693968417594880673796123613621342540826353891093911227106893656612424662728345339070796333585
theorem realized_r_75 : RealizedHEC7Vector (rayOf R_pk_75) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_75 929190928 1697805328 8326211470824621150825318420059301738205125938880746386349085858445954565775236920774036275907687094620100817430100031337346423933060672508566575505173330214827192497961099286021599960901088188895304096719816908887272149642174060124050664766266858802502854766342835275118334476562358263252841380672962816 rfl rfl rfl rfl
def R_pk_76 : Nat := 3503554228597780395312438242449822240730695750726118061967941686277939277960111902387001075126102891278424451812756198596943060404379320578496382632465
theorem realized_r_76 : RealizedHEC7Vector (rayOf R_pk_76) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_76 1931891728 1949459728 346970412073147449153504242425160264544909159083790464306989737179672278999465014296231397950366924683076092152924681272046497091254485808997487875576154524290066036788363215883442597580120168482460034720776679104300707028773682265670420442366333469475916518050614532713682315306762346779280848639372820736 rfl rfl rfl rfl
def R_pk_77 : Nat := 59369420406725012881345913774218899163411576036349692658441170496225473961943187802110483828286687545942144123358858639416519498681205284136745436185105
theorem realized_r_77 : RealizedHEC7Vector (rayOf R_pk_77) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_77 925258768 1681028368 8326211470839531481262760471624377313842397958011930258689596547423957712712635538035970060070683265290595638580077838222131919260279916902574524707557250951052387192852735404055972601749904536296945411150375723086954895581971507992797879748145194828313727481969534384720633867640242372386359838419190016 rfl rfl rfl rfl
def R_pk_78 : Nat := 59345492204089631864255385510479087338086171621220858804157424561720605282960216786142839409197030813329811797224410058377987983761468874841185834835985
theorem realized_r_78 : RealizedHEC7Vector (rayOf R_pk_78) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_78 929187088 1696822288 8326211633685190408859033648191455898914966759483877912467159290665752430068243536140922739261297074154016336894603755441192097104835863806685563779508549448262663291256611735988380729200272279327254610724095936607752922112767511897702265442738306971473790250514881989898077844813978420042135520967721216 rfl rfl rfl rfl
def R_pk_79 : Nat := 3479579198302329133089620348890317700486949973385296358967500337955986364479658807446344478427187288651401065774049625252157001801711477265857281794065
theorem realized_r_79 : RealizedHEC7Vector (rayOf R_pk_79) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_79 1931887888 1948476688 346970411910286879895470527197028110384199318263187332723593859324525948360819828142398951311762797760258590006920783084099899631009530806902310762091399324930184534242193508939155936799668995238387716963209261226491005455930628401855715924573813072874361954005932896511639980925233279354229304206976942336 rfl rfl rfl rfl
def R_pk_80 : Nat := 59345445377858586061008816144341914529558709142893205378724391181347367393170377804538785403845890430764367627133939167552502302906980180410735128485905
theorem realized_r_80 : RealizedHEC7Vector (rayOf R_pk_80) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_80 925254928 1680045328 8326211633700100739296475699756531474552238778615061784807669979643755577005642153402856523424293244824511158044581562325977592432055108200693512981892470184487857986148247854022753370049088626728895925154654750807435668052564959766449480424616642997284662966141581099500377235891862529175653978713948416 rfl rfl rfl rfl
def R_pk_81 : Nat := 3478033932677817625952830927830655928008210174025469799537830112361121736212904086542909363342361416443182999602460016921126841816031968694869176680465
theorem realized_r_81 : RealizedHEC7Vector (rayOf R_pk_81) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_81 1933731088 1931830288 346970411909019501808287952813996686455031196637201223834516035421379517815195944712620638782212942960280429768021782392705300156833989587860472013566574264547423140946011186538295746138485263137953045279554634921679849511922758079301808642988332941081141415227704642722461126349472875800609397380649124096 rfl rfl rfl rfl
def R_pk_82 : Nat := 59343900112328970708215999976332717001781548959993734799008611349588991850928188137321547197958702209383186095052647512498332220423978877732938613587985
theorem realized_r_82 : RealizedHEC7Vector (rayOf R_pk_82) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_82 927098128 1663398928 8326211634962508716333236065599596878507936398228471661210190952789150786520375077416988113252441390834792336577167983405841048599215157602086786318512894634769730754394543886289571396182822867850708028281202371312289556203454100563319986282907882481105359832029320462639877402069075928687616735240847616 rfl rfl rfl rfl
def R_pk_83 : Nat := 59343894259050438865730561057688590889292358520203258556379318484855913105713019357489163843631497603712061300062244270976986625594216226458445851721745
theorem realized_r_83 : RealizedHEC7Vector (rayOf R_pk_83) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_83 879912208 1395029008 8326211634963479440971090365107469746119098020084419507981640841533856332051347130732867979167472089932846387189820061970820656509798766426410919276272417361617446139820627535691333096203018906938909405652313538543605452659917809649273105525951903838869107673295320665860482425935246144088922553015664896 rfl rfl rfl rfl
def R_pk_84 : Nat := 115209713588081885595403471412558537500567216527791879673894253178425502808125329002027191025244617462372428324684226242115749205157963617400644554457105
theorem realized_r_84 : RealizedHEC7Vector (rayOf R_pk_84) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_84 1126655248 1126655248 11080030939768929454305771570906324443843777099120154155626679955623074179766666524975532683211181789878729640790219249314004182975463051074976208325984391529652104271516018478843262632312799768154689356533504854077008502440857144899609519272269713617574923278399023857893582152547518888015426735078441216 rfl rfl rfl rfl
def R_pk_85 : Nat := 3695404223831865804917294118964630824368145280419997371085181786666861406143487602408449684552199008618729863082633281455279662999227818326767818572065
theorem realized_r_85 : RealizedHEC7Vector (rayOf R_pk_85) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_85 1983009088 1982944288 346970286996240228325641710883049953335104767773342085023910423299472416215016965270982696510024972338908111542210940388154360680880483023179661462281357271994452397351459820327764770470743847541496110486799835278656775647889933945189163867645757735811893406746301986431752456196268762517264749481307472896 rfl rfl rfl rfl
def R_pk_86 : Nat := 3683416708684140173805885172184879145276362842949491146782017435651105215281410117662625511586573568805120851369312414761807599501645624045109221855265
theorem realized_r_86 : RealizedHEC7Vector (rayOf R_pk_86) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_86 1982993728 1981895728 346970286344797951293506849970521333534880120750424567320756930777129886312176274871028044071879685176732511466666180860949745529284121490805597495033035557752779958985208600378450945151059027589193464243120823393511200408342680923809457608507882455051110097787632607532002984841426519553347947090361517056 rfl rfl rfl rfl
def R_pk_87 : Nat := 3287828708809216055383724417564142234288904104961742731048881755812189238075983273500021037278330656714442951497920136884113257398965455208490892075265
theorem realized_r_87 : RealizedHEC7Vector (rayOf R_pk_87) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_87 1983005008 1980978208 346970245141073929010976897253086468745709373215066633844188739091950654802283416901945375881883602737602084257267570248429048516868312103884906623553068757484468344819546710583889821388706655473028394576478838869575708195542375235297639499038279816317486164017320850306719749976720171478444389920386647296 rfl rfl rfl rfl
def R_pk_88 : Nat := 3286230763674778019594544437284699216297857632097975908905457768518400938167180568469766497207342733767303737406044045936716300017794519025475646456065
theorem realized_r_88 : RealizedHEC7Vector (rayOf R_pk_88) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_88 1949458768 1930843168 346970245139796591289009937749673685740627292545047132134085568714902901526693061581562157874319030991055371018856113013776046405924925932919799886717582035717030939194289648253206680404713785669590998599614043611188869378984715742795192430290227427755782938078160761912098176488402520056548975332986782976 rfl rfl rfl rfl
def R_pk_89 : Nat := 115017963121447210779094023072041761277634902138374735211455659498638211171675328550208404189703676886505099642731413165706303434325252073298176525795585
theorem realized_r_89 : RealizedHEC7Vector (rayOf R_pk_89) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_89 1194484048 1662473248 11080447862571793385788765141510264244242742467071648356697902972537802087756665111764445748256238227215723549166095260759574326208059716594746360066120614976030185022854906228030451324184230891389372428941866385127199361357295154021576592113232171354864605850175683226647985330421756181031393411266053376 rfl rfl rfl rfl
def R_pk_90 : Nat := 59152094016686839622097366172860409325570428120686013293732769308347085991414902186655941488184575887044230671657670154822086713063835917383627442290945
theorem realized_r_90 : RealizedHEC7Vector (rayOf R_pk_90) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_90 879911248 1393980448 8326586865715049950650975981589443610495589034531145740101969613496215025440753347884344284778794899660194282173995320947116748954546904338426999626657402213087058752399949311674378322903724512438021508526040004993965904101488056579468983359623317326853024421543245175730668909561525104988204800954926336 rfl rfl rfl rfl
def R_pk_91 : Nat := 3299813297317501323792222777718430450358306223124363342152141963836760155834204442374248380045069305824535121726144572350032564898849052486831670628865
theorem realized_r_91 : RealizedHEC7Vector (rayOf R_pk_91) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_91 1935807568 1964139568 346970244652492192115136615939683040067960869100035169079737242582223215239058207162530889695751609184333229365845947066365935304983538886941152358611207786379288420589869272177010226571267114123367532933263083854764789887420257397421181201679469183875934143163882861669145520421817589440228685932000445696 rfl rfl rfl rfl
def R_pk_92 : Nat := 3274243248527052388483135490504946355145889596289244258604725304468555727798530169728008920107549001084618574393071116923360914710586098953850251710465
theorem realized_r_92 : RealizedHEC7Vector (rayOf R_pk_92) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_92 1949439568 1914065968 346970244325493744998841361609012911779692804701526482847536198337414040985207185027775058797569616906062268797307455298624833794083609398450558805984505122115476998281868721359606194304577792473216034598367613848233592566594408857600781653359831750393445065074809746810306370752031209667580628509644948736 rfl rfl rfl rfl
def R_pk_93 : Nat := 6764204992908012246407999397994397042108312330708736295105132991527825749206988981920013408160175165622314494337917601091737948660182824728731404271890
theorem realized_r_93 : RealizedHEC7Vector (rayOf R_pk_93) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_93 1935823108 1966105633 346927594075172621365328857651564346091298819645957817647258004085676313024753155404147115584996961845100249665698324641162997598468578867278572215269143577451769297326557202580337140371733126476145235190124934754842638580432002797882456795919860946243855728395845134098390207774128076210060147859868680196 rfl rfl rfl rfl
def R_pk_94 : Nat := 219022086454188888487197965283446726673471426197560912696311521100384311551926877375671276115211494394226992072595554724492760754645111009845486625040
theorem realized_r_94 : RealizedHEC7Vector (rayOf R_pk_94) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_94 1935819013 1963156513 346916878989739427591021201175078063888865673879098760483255954685646821859603945923270848165082053045233285496691378799968747233412884527482064813493987836715734093003864764975007410035030772646683668828056425579156415807117947380716160823161992303662140900615756195974594407750813097467655032087584505861 rfl rfl rfl rfl
def R_pk_95 : Nat := 111949159427262240203779878904870493018795597023328899048844619684907668668780364504154515753321545364429968425138364700543250784284977811579970390130960
theorem realized_r_95 : RealizedHEC7Vector (rayOf R_pk_95) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_95 1194483973 1661424673 11240546316575210280434325845579478850079063143292941951105527177558506530387885153502815395988666676222407867005630415263292510195062328873339890104421891267752584254715368334715148496905237177517962044496610714337938832312350748404035995259632245249666302864814358778988530800009991525149869734635831301 rfl rfl rfl rfl
def R_pk_96 : Nat := 217429994598631578103839158254932998846204341017854415622656873661759465277258326334149807839775680357639803872308122748946988085852374502196151124240
theorem realized_r_96 : RealizedHEC7Vector (rayOf R_pk_96) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_96 1933730053 1929733153 346916878988462109283546998757669922909272704240354166734512916195477051217483825801269644786601942829738672531020342284421407108036999839727025853279990767535147868627880518598634493708701467878525224314451216822112042614970456860440356404488766154625111409683356559670809938855221434704829572361769517061 rfl rfl rfl rfl
def R_pk_97 : Nat := 171089162689975537279649658853224745718702318935690052088378063215393004066727922401561748371109894151022663087867513949112973909911795180458125933154577
theorem realized_r_97 : RealizedHEC7Vector (rayOf R_pk_97) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_97 1417032208 1417032208 13833849096396880354829392924008515344162119032156427355833750793092124178658218847652002727432082195334552837198699402573864153139228496065130647830981750543597181249013606592246737433001747192748861177530245038813097084992256972319255712439309908011398018099218614186175664482077737440720778689268285696 rfl rfl rfl rfl
def R_pk_98 : Nat := 3493214801673571014300077326760578894736302990604682588380206659436393758073277000651860454741571605360990699233063711111112859122723173225633745547537
theorem realized_r_98 : RealizedHEC7Vector (rayOf R_pk_98) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_98 1984123408 1983201808 346970412400153390264003731953622214671974112921665414252995840490022567834204001706881705212480229779865860229867880241746070773614048926305169949839137945019510610853085108487222269282212115897930345476319835567864256834372564306460475753121223869402115736110845627450713920498619748812417551248683827456 rfl rfl rfl rfl
def R_pk_99 : Nat := 3493211875034130651597166740135114249653812207973231383926432551172289166815282791866751570298173687462681265634626922915291822122550806957245952241937
theorem realized_r_99 : RealizedHEC7Vector (rayOf R_pk_99) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_99 1952666128 1966490128 346970412400153370849510974867617572646485001890390506291635708603144585200733766508499690583395768248813759957127459522640408788046547443095102173217648292432659429603812292532912044624548550862651394013060249066521791209962395334233833103046397629877442001104085175359876815905893760153347596387098951936 rfl rfl rfl rfl
def R_pk_100 : Nat := 59359078054590387579514976180907971607896152375240941489694403980961567308322539143960594774434010972743855954111317234573174258008645780358342765523217
theorem realized_r_100 : RealizedHEC7Vector (rayOf R_pk_100) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_100 1197691408 1698120208 11080029957887918360334502319258079350291569142224721220555274805870461946176917041212344659866916376737140083791930367601819364339755320166582475526627453272927028595159801300228798050456008138455882555576637680357180476887232867730748047167836430271107360852969609336663321685703003859179830867308708096 rfl rfl rfl rfl
def R_pk_101 : Nat := 3493165048803084848350597354166262372801469159948140684821317964211331045314172280553423363237902890847770316833768643795734072223380022349427167473937
theorem realized_r_101 : RealizedHEC7Vector (rayOf R_pk_101) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_101 1949717008 1949717008 346970412400145915684292253841835034858666365880825849129233635419488844755965955577329330296986541308557176973732116796544600409415390070425479565400673683926874420673034208685982611664356984428317630862295154796060879929326893393578727496402599379980327985868350184174126316619229516437886222570721771776 rfl rfl rfl rfl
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
def R_pk_107 : Nat := 3478830368824188329504898409561661585381937287586677918412293442629319550426344053351911619368298685422107791459458873417579686838089364953897226014737
theorem realized_r_107 : RealizedHEC7Vector (rayOf R_pk_107) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_107 1967334928 1919238928 346970411748072444370885391289387206526593709304239361225576477929483084184624634473935216877328759546366693609954410662671248332539638381752288531444976803771398847846904752396725416055106894899953885813152167336149654871187698015879170281939030909703303987745285145258776482891245800600529075339908219136 rfl rfl rfl rfl
def R_pk_108 : Nat := 171076428883288508745880626899568641026113892830227975004928892665684944259494033390003352576833778175917912176690566840408953002632973438049501517516817
theorem realized_r_108 : RealizedHEC7Vector (rayOf R_pk_108) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_108 1464018448 1651852048 13833850238964639367316214736876891574003711997445893712699747316561247370951617045765567420590103969327838151370199838962480285414402469731055052699695711474799978130094145861648183521825487225747294126537297979709302895773730832586825025533427799998027375026787837676978616635628415085493863205919129856 rfl rfl rfl rfl
def R_pk_109 : Nat := 171076425956649417266098098568789459499900320384603420497126496829276277357841490019902158477198177504367851927234118674803151668883856852468350884843537
theorem realized_r_109 : RealizedHEC7Vector (rayOf R_pk_109) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_109 1416832528 1383482128 13833850238965561555722176321373159377892096041114557050235527769797296229749845994452082927732218895398786866223018085375854263881032955201287113574782764053733518384361341748640308161000604023557794988201706652521096306619922892536934330466741437415508544826222565842890045704874254823794057720117985536 rfl rfl rfl rfl
def R_pk_110 : Nat := 171076379130423953589577645276283972636015651780532419800132892301472890706964516603565743948675702828915875700111876444138070751913313067977483557539857
theorem realized_r_110 : RealizedHEC7Vector (rayOf R_pk_110) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_110 1412900368 1115050768 13833850239206611897794155969606075698530835226666940019941212279120069103596018655629788867890017006800345764541678352157810424145454847709456839024187236213437850384200473177367758686262946924271567582922238028363764523870632409724459979567295606155428665925984298334848458378358164475893072889060393216 rfl rfl rfl rfl
def R_pk_111 : Nat := 59343897575908471276793859722530784158644432182953300962707642791586942067827171812010613790162837022649969847141094695024063100264309457481355775508497
theorem realized_r_111 : RealizedHEC7Vector (rayOf R_pk_111) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_111 1160934928 845632528 11080031163687272731925504865983126847009638039384297733479098158251537784905649977056434029656367266274254428166290009578140082700144991762566328294326444880808622128110530606847933569866328810504025228270773518187356037403710101310817997446091307549112048750706003815217222392461696071302607582165074176 rfl rfl rfl rfl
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
def R_pk_118 : Nat := 167815824969699576403223540199035789711772565507783539501864661581427376553391124686565308468951120940819513432886382920239412647857850010137565817016592
theorem realized_r_118 : RealizedHEC7Vector (rayOf R_pk_118) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_118 1464017158 1618297633 14005080538597981344546702976586379596642232164001427255673282404486659232619946647568214107097471313778533317117665542307802676436636084185786905192139883131088436494950367009769402694263440640019144168082585609251445992380294339212377979862351161895475246320623258914113321272645812839680896669742858246 rfl rfl rfl rfl
def R_pk_119 : Nat := 218232284023883007061727813236867946096324109488343579211381396583459976853110765626223432093598069669770243378926240991327202257797044005484608164112
theorem realized_r_119 : RealizedHEC7Vector (rayOf R_pk_119) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_119 1951604998 1884701473 346906163904942417622624124231000437412011740291513343455687849979184280935844983276757669092406188492602026129736674582505126338321717754337456590384978022913577403556277600761808840373923143548797629500906125951692400732635302552847858876898010877465935201321083631403764442243968799205092638530274918406 rfl rfl rfl rfl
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

def pivCols_pk : Nat := 1355353173443078998110957138134516314019378400612263373558910622619015048761054286624503761762939980012026592112772016793924411890647591876978279216398449349251252921608778687042797941136433327133521183650862446543309150985448850535553512738184951611064019529086483701235060457735830784253464828587409664
def pivCols (c : Fin 126) : Fin 127 := f127 ((pivCols_pk >>> (8 * c.val)) % 256)
def Rp_0 : Nat := 18950406576456318424159128994736755575954362919191766933934944707136641045172782424173633531398683673404701553610658559266915967452496458881947450253104178479143792999892125677446602475052104953943883881094893868093681636411735287080423487939170382548360898808636745824468556481154250325085273072804270691750190740459467751350965969990628768071784297489126672081083799962625
def Rp_1 : Nat := 18931936429802626719003736590375580850948399542312420406314874782920152184364703021727560483588046833278053251053408666926165756725782998794499900197350644406059452979877311316766671359956117816376447911957575743038167994208386149191408225653958968017822237136222751604720734257796114482793464322555252993278912927704853980383541161355760867302137672669875203556194569420801
def Rp_2 : Nat := 18931918392550035223197920777480696891242115525527611919309644982577558519635194448463098039604488664046325462725825348343004378273662047004914845559010265898836952796739355716307991676196748244950246004329669854663425065059784535814374511509187028298087708686164441325092622351913510351410626008289716253717499802624176070067301491444975762623216231433980950354079938248705
def Rp_3 : Nat := 18931918374935530739315297910475916731125214857542470517137283001069036783756601883103133230130583880544947296654463547637023812331367493900102700558363042766670872922791841772773667991025446676422456210152156784565491788382197952822185769257396331819382862147372017715465423140885146527816396348298270295680197793562498301360783681964221813993467938160143117834639558836225
def Rp_4 : Nat := 18931918374918329074780256286582357375500100696733891265133070886363697511486600302375669097034567456533034183897366641223123539152979616472721554800561711133196262134916597499618613619767022124390933454092469619201670747413562862986721145368897931277207376515283700341570619547832655520283111610493056355702198175231678071339750258791779746134828645012120142558127485616129
def Rp_5 : Nat := 18931918374918312276279733784996523821441873046186226636957285522970430567898912217059553385255813973110095707994670833097804735897978546907186599891406005368120897029446026796755286498546706179931711400260875247976869421392052863411929892139072234327670700084975055568923056983346209363789427567198203163390605196540093784520132272197314373135700003461873050512093582721025
def Rp_6 : Nat := 19386302922190423032976687831470018207190950287264611694323024234617565892454616510933654343353573716820621639875294696316063228650559451652783481845457520864065248309245211195919874522121814403105093742474682144686276830770837759168112012665883707274721706508314633458069950332583829309292183497982571285591950908737071825083869267582399070876647758236980206270437460331724801
def Rp_7 : Nat := 18506256422320623477144502835014561541925957123941251659802967904730686506426782572267271258361175763963344433640941719404811787994251061195949005103815316802240659479633036451765843080693712769618869707159332320166394717279402764267634873859338621798606793575222740282568178114728092949379508217627569247571678301854889061051842643597025484659921164965286519170795570176
def Rp_8 : Nat := 18488219169729127671297400294618010587397783674095825401524904817637850098431518470170795337235000610107903687016379932736396244952927049474374334748549219644018154057055435647221643538168354991025428161066688063838464187536479972739253688275480442610576419850524406344996578381546961728292186937848688936947245686726629044517937420307665704023194389264824625102942372864
def Rp_9 : Nat := 18488201555224643788674502733543404580606252254711223093173618365029689247496680951184858878998476558102592812473754628548094195441595284108088349855216240062668656799222867692925838245784446917302333286067223590976821565958834657063871361723758819589531621934202110416446884909452456615463039473690565539218236663090507300042697857654683709620193601544139607444423705600
def Rp_10 : Nat := 18488201538022979253632878810143917660677744899809467963828701604080957578108047223565431713661416080807992127770159310451251089498405151933487090157500363309030391210090911594577436174121423264663336907289477430395930246895893640086268567219221708191665489569102502530704268926597658133270260621016203264112401678870853545687238397931601862956012071503938028132854924288
def Rp_11 : Nat := 18488201538006180753110377224281222849232502216845696718585200708806582877725247988504255780543361723821292115770032777643210036655611083432342486331707995670872854264614408878063966603396191388578678277299674671184622738919280170315309821141670127610900380290504143292707151117503106830327352268827474103689432460216688140404521702930769975952773883555684181742899430400
def Rp_12 : Nat := 19405216352363803339072214454877790449818028512576510826288818232552865152810538101318868030748409842138333363018665395067818797935987883231488134466887694607391388898354891183751363944249587493821677879670201470507727972673354396901876438864201206701245541895865899116343245272149972141400538312055490761496379008624444914829898538642235788854463255566651593822758887386776576
def Rp_13 : Nat := 18072516037422483864398928549818921678333712659586733258607650431726662609041342911294362455353176420263445412805535866443316748479608681037228880581308419294863888113887906530082739173946654501854096243786123167103151325223739720246587516053488314819504158415841829832680183745913789851746323538933209022104511516790151802267219931305969514559335177421312414161305600
def Rp_14 : Nat := 18054901532938601241501367475212914859662851962117496432830939960748760689274752918993494672599619178331174459899633485745412920521794447509887257151393166436100723223193314623967588008337517786034349082819493669236045462775625230026112552250919338108205701752194550882231537620689252350506057334329845903213781117790652077058676888172954720233575060622333164236308480
def Rp_15 : Nat := 18054884331274066199877444075725994931128993699729977784387737185289791366417329588994874425064814012205090609178483547353091707844216949041839988722915781199703618356842674897700654396471952882851892520616903461946849643488849179675818284103599285690986323159200295864833689864179754554745295971238931062579655273234162430389718009612285779264383587454476954580811776
def Rp_16 : Nat := 18054884314475565677375858213031183485886284853770614973207616870068677604776079199976586370574446939693042086447335669154275959513539614573135669998927252675567096113972583008930836330053929662733310906858659941000373141140564287824240999945525992599846169605527435491524125278869674820007358884225624100671659489776836990301785000239917969954229332745134638057390080
def Rp_17 : Nat := 19405234822510457030777401887879156518009694259192442843515203484397060926119309495865891719512298399027698231016382320610841040877533293801697259013681269810582471816463785553453549032591038663751536046020212390963971033879261554142804823627345210692233219379551119230985590173038739157364105025757550634480451828868788278856219636211821480952412119786846910172252678940262400
def Rp_18 : Nat := 17648941442795394398827078661932540701497766281469246446545730904682165016442665447859610243782601000866068606183550624624277770004308948300451624041346375155438033766477638175076343802720744778234397649773831151463110025449090585923800536808493254143129159099146706988909516588197597935914374869871896644402273992040310933754990929819583379535681335036024639717376
def Rp_19 : Nat := 17631739778260352774903679175012612167639503869267419943223632454302733198506371185964384258668180078744602056470677722347284727495309333464237664692841747376557606887326962803790907284721967239285573300846647432397258742054863995291925112050111816565874225445767603538361915119308159841681228647978931753740770843159365469195705051119046066862662673021524846313472
def Rp_20 : Nat := 17631722979759830273317816480201166924930657909880504097028981956830172622724231226012975297158227435059323841115218532799157705055346445671257861084321895699125438599472277611548698347354362361180813410783558038756131046991640156417038918131902678730145182373289567683281155116417833249529754505012416233726677080320946689144811789051441944440773137539108150706176
def Rp_21 : Nat := 19405234840547709622273207734981696914560676578153797039375937977070372249554007718634040951949031778033697737878599332244905291675931632637250698820929737335600006693426126629558363583134755959664181579347061007125260902746293418076424015115189270527989245093200147805428538445232454045313499618272188516858516533516667288387280580307435844273969172975040383268785254131826688
def Rp_22 : Nat := 17235294377729877342604569005793496778806424737900478463198336013762365811734114210778846931240562428206743257252718138838738364354947870088671856678116579596933044632474559719848565592437776016682355944622778065064081481688628231679234849991521056053139277507126106659194622653264668127830957555705150559679083215951044929685487316971871155754556221008589619200
def Rp_23 : Nat := 17218495877207375756741874194348254069960465350984632246098640260942257178950498475738879548726554926533207915218158191098761305542421462200399361650925822679779122905851292210946531850630952849474150427595033753210878136611840611145418894692785385782152114822533742552806916320282946687053886814240476993069265563600629297285482497160008322319133215557999919104
def Rp_24 : Nat := 19405234840565324126757090357879257989166683396824657736820467496535155154815052296271856858916701745273404865895940154545084751068497071456811469462576346027497542284357390944934865377258309547383590192920139397253655287453743720091313256334649580525380548838405436040462992412463533511152860849128818370514486894906920753822324758008853398434991904210440970183352420323557376
def Rp_25 : Nat := 16831342165751833342387274419720211698053149158105935999227850553234233503257447261678777296661609407043394491576700284317068517894609504428677984100827854253602607508783305151696692133738366599729484479741193862233745784237415845606650667569927191175222653972709421591782597849242308013038482937124772359858256881099162222460357427561354815997333566442700800
def Rp_26 : Nat := 19405234840565341328421625399503181388653603325358515999232669323061465254227483592759881643305811625039659167452392891616647843293527346607393650059328639404384743955831466713232093690892059210878810743012690681205002945114193047462392053863118856483674735497956989563858982451494862639054299180597593756923832735266942755482939312076134440633553135648677396438000314750074880
def Rp_27 : Nat := 19405234840565341345220125922004767251348414770601224845192056238907682353944645657109755666556902892061502264510760133963372296837882849881892278162924271629299453941340632470730110745999689620816094696977909248544771357577843116794218334131290963854995352984820908170934860514013631700901711473060892388473460095929032632687814228529249517293987914570888105477290303502155776
def Rp_28 : Nat := 18950424648972355846675065310901875199235394172542681452765511512302993861487820310118226224701548420692293596330534538473127685347313195176667370901275343061167496686053162996552153277124622760638161771954167360280040908340099612163920608789594082652243735909933053393827172642956193348501270001765676775826556481413537594438756738091007133410280836150050186000040274691073
def Rp_29 : Nat := 18950424631340649698257400789417401106308646967823721596034165521209989188011946184297025477356807783525298040902886521428650536574684963269724344542214203564605625889515505153413681797709327907859241106009041017074861176665610928682129507173050727621603256168314622909909003039056239904470957528509004335578199671970484676149760820684341067114976199804776320077534013162497
def Rp_30 : Nat := 18950424631340632899756878287831538411497201725114875636647249674992889470849881834423002244835100055800311495525372038567911453037082625400038920070259608071512721340135960310146846384854335165655662386921959671612243042547177317604077720454831226366461930193221289632724863243110293380793868342086791552344202595919903465015156406129071315746357978255808629213403861222401
def Rp_31 : Nat := 19424185265196681978119850697055130543617825231772240950241080853950369887900528196825570375240181597644468369067819156669194513717753812779813180166550007789661238336880740493006951729000413253443160115921203720095513030471424853774852805612130852076511765363627604948266178669756553574955913188554650664858946688503133341371289242141547009503344786316488742719361295294923777
def Rp_32 : Nat := 18950406594088058202451553686877004555326328006469525735299672847898665753313723436086705507947826895945716969259107055367873327236388921822024973703191663340242019499411878158073259553521063227544974166867320309865961342839675024439762511264419890589847336366109536254711009668271098890405455397825932147804733551143453646827517407445496591389722722967829252618636039816193
def Rp_33 : Nat := 18950406594088041403951031185291141860514882763760679775912757001681566036151659086212682275426119168203841508105078302700903923870336863054794712389789549638926532312411657656482787327365354771444654038578569674322003274744914917232679825637758619911105433914719205556324964578378423328405511149398294863394152992196896916346413814186761458021611782199800507990702892778497
def Rp_34 : Nat := 19424185247159429386624044881242235659658146738543360492188551838760251524834088915736414136289685894187679272335369325138836174571517603939593576733032086648766284685509872611115910065285854787310623705989199310650387332654166539309145931177823428180222674943465917314443653480215592036892863695745935945646223352590641450330906205941367447500550281763958873022861648372696065
def Rp_35 : Nat := 18950406576473553718568930789315929949319509335608828290770153383115760492269145798290270134484231138776091901509803202000524485342842890427063889250803214043855449294625536473395603551057047814917393007876028385684143276103172470288972211749388889654403250949669531922941426008939932739935048145908317119529217223423305046252108429091738617791251414356974556666003766379521
def Rp_36 : Nat := 19424185247141797663677126694249751486588346523229989662593634801433845670005769865710224149075646993949371642524230272279635503354491565150501187514613944595909050171377464044660073887679308730813122440570393694473667102660525204059149241120148236177654498635148807336497552571566629565557911262451511666584597979337188729323355582707227498578680364096986281421906309311104001
def Rp_37 : Nat := 18931936447451568161799162309434335850580509924395770921116247530012991856973625377107291779779643383034069401824162679087060423342413378730311441243840487286121911089576893804492000225564600444727280691514028045416618687013821560302985329989971197029306195811181386991342004135448939777135335769723744126989551010137060273499546301002569748678964773141610665297862307348481
def Rp_38 : Nat := 18931936447434366497264120685510936363660581390537508508914421003702892444542328889082507390669763634074017632735088335124511092047442048581156422863615136790416137173581657721500209080598019390860192685554462326282494873891406139314781857166725866258114629902255633900298311119466771533729545479016461958249366179247797396941106062653627676221115906518478823005910939467777
def Rp_39 : Nat := 18931936447434349698763598183925073668849136147828662549527505157485792727380264539208484139578496612247809490175818315282479952861602156719669945809361884557729096876874963243223619326960561682522872960654832211350228439389123382031210618840130988807470991187274727738741160528269921424131072323315829297951329163738085020851841328421253386442013251921554331229453869383681
def Rp_40 : Nat := 19424166777012775694918889488837874484933140802332451726648648754383063603158616408403845001876766252317946018589073930331332398771575056894640044440618772431744435395419301509028350454322512674854865610612480644016457330639640417237236106886264493177753373947024906146573878952644885540467124973103397410199657672403604410117124105400231136582595923236614309722277690653802497
def Rp_41 : Nat := 18931936429819845214880975286363999062842317476967965104997985692702887466335686901392577171908547081852447240143816090842706637253709282962927971064291583900484769322563235565006621701789211674212924283185159518327931340011844570076243040706926054349564664265166387295959123308995026824276382635321139340786557245852578134665859860414574726718602715165570655972275291947009
def Rp_42 : Nat := 19424166776995143971971971301845390311863340559853110341366296371360733017939533060382892460512512589149461930441742065673059601636845930006839462925962272532176656759726229590674236344620191014430665115340898060566074704231565269230148918489994636119403266010815129941953105520370499897741354693348932667989875930404145110389280022189262065731984771654077665713807665451237377
def Rp_43 : Nat := 19424166758957891380476165486032495427903634275836325532879291165123113859597654342424422261754689014708940980748444648768175757316723138421906056240087100878530119447248548068583978868378442977712592428874365738570415434297287307964033949316882961665375422169694169216647422755547126506120436343642548684713934038318775325529236686928808097477880989681532553065767689384886273
def Rp_44 : Nat := 18931918374935547570657463662339128418933251310894809387532147028298559358161590007402653378395321087202682509590821852033274826960991583397162218537010095942031094144506472555633780288617461107014067275989648778456921734763185860844051589385772268846605586953482572188707608416907355086838774797688830185014584039890021037272827342698727147980806946731867500728328470396929
def Rp_45 : Nat := 19424166758940276892790783385667076481297575602818888056105294588504998626728429540975407799261770367176499585144618430270812703853168790995749285078305878395058082156498405134684799307434409201140812135755441675693494841085079075290542601569964090327086333767870914506149980508890512576998448882533581744326403767703690349406871587045968118443896965141804679779911126749282305
def Rp_46 : Nat := 19424166758940276875992282863165490647743517375168340391477118803141605359806251097131332923185347840747537229719581303259069433495518411943817912726939994436396419929502327468297501652875630532632172331878425821476138773601203729347371247140215216405690283238920509144966366867379314985509423835723085910109373554350393446926788804577159837539687555032499880710524758296363009
def Rp_47 : Nat := 19424166758940259674327747821541597088387892261007531812225114591026900020534002003015684796200333226889008188269959817259683250066525184830079627443099715831078475995607137178032467268106483867501464851522929430932018964995627815120872113997599648622116421704604319170642851979724791096899026750826328351461363602954353051190719662594922733542599218198856003680582874802683905
def Rp_48 : Nat := 18506274071262066272538901662093223502284612496638955322249594713731501052034991893604384943535809256422434391495839581224201347953035075951682172710030777787858479792552715897426862492225694301360981246020601130692134633201249806914861685538908139834133490661805257067795084529896780682890517821274845044936524052055894213434607868455754325690964085147215619596273845248
def Rp_49 : Nat := 18506274054060401737497277738693736582356078638376543120423068403632088620738503868819995833656043002120877938758768018131976331320642036149075332573032590681660360129684386864443356578048325130073916084220920328548724941335850787739960315850720825857393821110468292833783775979076809020052592810287209657214109817773112953409340837873908931041559432014054024722665964544
def Rp_50 : Nat := 18506274054043603236974776152831041770910835929530583733507222186532371458674153994796744742389021159023819571516421293678431975830690542933450242714397889545986836661595736472579001025602729766089934290838623793090865051771852918549167365520290687837773245603370915456350215402236446920221859043824627600744375355474243985403147509748970868197740418230474815684475880448
def Rp_51 : Nat := 19405253346839395388823362896780920082390157836317308863365879560425587521347142959619910468815005420588084513303223768896637585268138680102179484929358388992763883362047976209209875687402532315041707396478154741929122689584900227533236222224715734355962615834376105473503189203040143827651895340456641278201473917613818443685207179747551021523678053185066121941452544294257664
def Rp_52 : Nat := 19405253346821780884339480273883359007784151044785889478738863902827207347469434682653617397545349368550182394077419095665610475646780595921776341548636687115619314648889646061206482829126792333119157673192067396873811174201334077921868914378911244536359152110063423917059940354400142286408153456807212652913679790162203411761760403204129691507764854935168824569651722246423552
def Rp_53 : Nat := 18506256422337454819310254668356948844163631210570727002161231093527697982800028154105387962542015197594245777957049551126828363943188313968614859421096819127245252255486823395507111948570795996053747233100503016040167821111881952226548791381988633460675177385204863843626433620979600561938702001595769869984705020534502617428063978683401642121017524676642874787021980672
def Rp_54 : Nat := 19405253346821763682674945232259435608297231116278534577008417735993553722691227267650491232508673663721154234907103278420705532636370072447119176894237246971388561752248069655669514719995365969752382606986696872541688704286169608014829658189191686003744621402418938401307484003102667426641018337342162087449061325013443700495299745253831129342627310039239886047208513635091456
def Rp_55 : Nat := 19405253346821763665876444709757849745602419671035851613237196597158755232812575187559879805565543758198273272753409997909749299940856971273866569314034651899305734142320630039326434839320544921289793840086696915941221260140957172100672442614066701136303477071858331424431082394594560351510632225765038443589030947415837810697084617305619380315897045454426074835662185801188352
def Rp_56 : Nat := 19405253328784528292843674426780818611233196516612439633337312931053037348223646385899354279960526559025191468168581091444438122908833594587982101506286805718317214546402211726172217280018183873280978060700013402248989568455274094275423387027548413060935528463705931483974300382177141742975552256741550508548187542904158545045499152854438716963152866457993838490629252019389440
def Rp_57 : Nat := 18488219169745959013463152127960397861844669856374866267668557782204263284577260004872951229163009198087383560945415486876029965617701812847824264181108796614591870655391447605030815054889535451201329903925511680960937249002076750146543969165894178081734292461208248859042193223802203248667629582226688502303752985087116160573467317710935590364030614853826399636599866368
def Rp_58 : Nat := 19405253328784511091179139385156895211746276588105084731582183586159264400454028861935715150660575875745854054202227658370970245388480933505910402078875798418053898703698240814721974214714493392168985184471188111015153579820916629677391231151439200884558525815145837759392767411039037789127771048204105934757666675855747356708483393202029413451736035525600150174384663721673728
def Rp_59 : Nat := 19405253328784511074380638862655309349051465142862401767810938342658391575299017982910571972775782615751830211916897622375806431702235466963900553742058934237420258044008523481022279229016595943088328610999490240211816394823960151460699458273151328779742852022107324865642564401520831848862450668419624878910490183787279276626702665431981591107359840080925743524154126752547840
def Rp_60 : Nat := 18488201555241475130840254566885791855025998995677421738149092999299002239999622188965983559195769490959366220123115307416637400178882252089614879502078465608168287509891141734604218536138262703398871014284903762006343598362417757098565574358417313339774333999413523799572792958896774662563418170011120685189917638273454277005746019333904195760236533242985248469572125696
def Rp_61 : Nat := 19405253328766879368232221198133824874958538422823627481453500646455178040350993914176675330800373175554881410805682018729205971218576853024159135530022444240139089802761213149358226079612381045401792556833510427129867958418912259067081583695290165662160926075776726733071247636718175677011847397510537501275237197366519234266062046949631622969645906538150614945419253931574272
def Rp_62 : Nat := 18072533272716861594276271154387927471830491466011471159086113630084106543550879991827541752907930618000663999290752178857805985556684544410092317520463226835970378440362163872756335777578097715744974053591949797756993444731710376366732377804207289531179973843902902775137772998841943821777401386409617291269353606962786362659145198397932548844598760539874978983575552
def Rp_63 : Nat := 19405234858637874601138486993779452543041530797189007465219433175812640846468495150563052443358056010390183724264418399558068433548668279637248053909299787481164467373221580308317076421090820121645865291185110483561237306982951373552710712488927038473699718210439344409410081679321260935686705481918011991369484218270998316643362594295090425627728135797396551163629449350479872
def Rp_64 : Nat := 18072516054253826030150761892206196098053924357639882416713586430954513182712981184187340606119833219385844019872464633088420207131603735709744391918672346473003342779212142113980729337148624888334212985695205834658132734289307453995752566172326196304757242642362975995045599667723304069480029039589872827682162487726507442085528318604767851261558623330966703153610752
def Rp_65 : Nat := 19405234858637857399473951952155529143554610868655149202831914527392426071971577692375717603486650416636518438772665819358768714479100349067743736423168598470214758648751793179855999706218769047669812981434002338115337280463902361176584385425622753057393774086399795713344295602318896019611094599174879859931839703059390846186319438677445749993101321547182286303213403077869568
def Rp_66 : Nat := 19405234858637857382675451429653943280859799423412440356872551716212328205970153434508559097759502220206484510675299260758989830635091976989125067170266932167532409496208949958223874372299038809508456394407297955593082549098009764655319351909933659395275114249630805875342008945126578794745422341608306146229376000657790906650608953049112828948593946047940317174338445164675072
def Rp_67 : Nat := 19405234858620242894990069329257968068948604049984288505362677701615738072136431379414248881081698995710931385341419293439832368169553513940359319151879434739360866977374879262558983943442150330922448553928051501899524901608253803636509810622250727937043354387273904348425371305433564655524989396330659436072349470035947869213197551598874124427973379022435671038263590525075456
def Rp_68 : Nat := 19405234858620225676527033765132458806766872676207721397015796241992414981477778446621895738848228323305702601417288099705959336206363776935889457862215188945518170858062477306556527685678718844733165182150509296220421654259209013041308091687969218038291015909998828663625624353857906446456986547871878717208542609459391801973454860636016449766520812689848784782938941665837056
def Rp_69 : Nat := 17648958274137560150660421049206960421709464334618404575492202258770382307016044782937259874126584506286185938220922897456429476489525260849315701757286788388335571684704759303979702641771024963066386114797871033595968520247929027374448202665148060642593673285341337573213667767303784521518913955326603517063601492085011991772884481027413480895990415757140794802176
def Rp_70 : Nat := 19405234840582990303494263482155427672397621731022934309526674643460141612891562444705264642163887271554948482746981906658433814216418786907400980689165345678803642341054600696358470037756290036695229649401513055500231590382351675746545419154926431362011139375850977773258275169375738799561724860419688980799209264174542178551039735912657603927084607365212989253893291876810752
def Rp_71 : Nat := 19405234840582990286695762959653841809702810285780225463567287727613946962415499128370723741839292089647899113154162197254460774011278423182400833378560109827614805284129417131637346996816426603970048198469670551588470783089598277275167204287134156088291887906364768635335113195992638116354130724793996872261280945993725713524835372697474875156356910023143235151303980131287040
def Rp_72 : Nat := 19405234840582973085031227918029918410215890357246367201155085901110624863965140604017866784725478266228267563895176341611790266752540890846236989833623493274469835502829786947535116957816481381100694133971684873973897410192896574164842982588075603525760263263385511279714106471509348307928986693136254409013611651217653270560267546427803155844542446838185404121548165010685952
def Rp_73 : Nat := 19405234840565358580547345295132357335609883538575506503710556381645864451791326980457442773893857391638628251516067977965556300766289824732917002065466895511808536493087644929592357828260655939872372399427228360788834538948486833781404002580691550852491753026133592971594810027857224302610927538583550756487340697292041633850231085993405739904144822503417314720180222589665280
def Rp_74 : Nat := 18950424666621297289470459663849708241532592021060280963254984519948777617467206114652152222586892708977379273844895332154456484769165577601827036986497143655606272480057254044129359397547251735522346309039529643916610859968990744094995796506556778221674033696846814675659940439237160932815189557397968769064536603247307636063961100606539543924267152345005438438862876574721
def Rp_75 : Nat := 19424185229086930567681001382325979024929495075344859411797563669946197065428135291484525236313139140169009965548160741010560614248291108843043714208361899974048000805311502487814187210024402760255178213784100719669210100723223755558865028517680231142723635584849701916221313177429454469229721385957247736755782396854260251747797369127913791715437219449383123175361141335393281
def Rp_76 : Nat := 18950442686224964173823031184928099630901051402417801883324944952050616339950595437299703016711090296115929538553944358517030462549564755080630555390972455246635865598784096288137701582024816131829186992815591592652412931863864918920203997127291217923741082711539471909833128629619627583707535037966129224267286729465773168254454375866632029518768520744341174481072844440577
def Rp_77 : Nat := 19424185229086913366016466340702100385639517368410330715098925398410064170270357812323591386002421543300281985019934388404395281732856230788093142602098447173283116521792728528152093770850832832653270304491527547895873138194661569839552011394222259737422923567063924815660484093242030434648456287090723073764120593195574972648383235035518203439612364642231279782143412035126273
def Rp_78 : Nat := 19424185247124183159176807213783696665184825481439976738741841770733453361883394194148289026327542324016121292396743534780438371306483841939062716900185416797517333758647254811075830039590450909027272119730722217227873050568672901524787388558132954885505174347346691031703684805867292557024326913706437165818024291523361059024773261514602988679917402181363738230177815228056577
def Rp_79 : Nat := 18950406611719781182211383914315575415892152078420016874200403517499218906033132655701689609913629441543880967762894917573395171513838361099169237622055434171374635398348847785216585406540239459082514039163645645585949362380689829992948273883478963410928311504476925326736008433441600272193709353354721916655700490011013224781882837987944215332176767036454170477132402131969
def Rp_80 : Nat := 19424185247124165957512272172159818025894847774505448042055545088227380128221321769467611658148462216372547939266535990088554506046026854066577895867316436762188009170819368631677992074969056876771763455569059534481552744524194239554545690090002625495425848250995196739468612945986231355478924261928085403343244010185192117362286583247720012203909972976499109940752213319091201
def Rp_81 : Nat := 18950406576473570549911096541149228582735725515645228625712170585794935771814719157233954080995603825168546009511987844825537792268512676568924268211990201933717411858896697197652762712007446688262239351348822886234767792147509634054608464136955692248650105989178753679779835618842096974986952782732621638236910461360946887065191965044555999201163518975697371778986065003521
def Rp_82 : Nat := 19424185247141814865325224878289888071989159848873760742247648905871661834781324917219351163469073563607587553424259538489901327443066772946026085370202667041028287095944840180970258578651374417564664544548907406094613689910230978997214803601625882569853566881377555844709497224304095879122275033050594026144144834974961055627796846182575423214235118757433678446887088076882945
def Rp_83 : Nat := 19424185247141814882123725400791473920113594685320376056447359420303806105429764330541006132095251385849247224486784102051539181373016813229123195631365285813884802459889923902784903283026709184201061124334112533342124201683934293008075341728168260612276452699704815774952285771179416398588325967567078656623034380278084822707843743477164496972532011157049536489524408893834241
def Rp_84 : Nat := 38772568867977770019962090897766641844858283724657238946046886617867998541064953600436732650960059961948580794482101115384491957761887880919284644481458658259223112198469665141238824493426359806226426040866991722330440087649189353833056361399617814904412150174670792850484993866654416283591886822544630693244095383522836643934142327851843184108776729586293142040939439948039169
def Rp_85 : Nat := 18968912832895874341997967416296089804308496896505157982308664284349126418201103509585478206131394273477184582388935745128155883827705141675816898148132674776748846627530066006080363461929928415186734869427610216898382167616082936567538457806615752959572418782934510416038025076473615456001112763078440353474010462987184710388267563125023398580395227836381276027515653064705
def Rp_86 : Nat := 18968894795643282846192120313755693253367864117007487773288493526374148880938221957629124775967598302932205028859943225596669930146442251011006395002598763648991352869165508955815691638801593324143385731627121378144694018928835341204630073172365146679721033000197460008275583671267233402835368445641542075186382853041909339138051451120687287190377957378655424023524896933889
def Rp_87 : Nat := 18931936465083307940059515038458769405957819988010979500979372331857820232246404385111911024928347998661014504633041190752569717345829911034881808078651410485237225300339071225389159134230103511412506198224426408227250542418628305998601034587140294789417420679996979825700614210190629289805093577215826652484239815123151984337726455631769312509466839445326459712525204193281
def Rp_88 : Nat := 18931936429819862046223141038197341407388360045284998669391666914256305143906124457665011181374138535947609809970032069125320067691244292268577579939625165573958467585674852867870534518750622718383842060064496602730900277681902202500643363268445424335602216214348485322041816099412723639014183183787681554369861506070310830425374578865452706560134899512161207622054787940353
def Rp_89 : Nat := 38772605808271042966446330554324405408488928967788233285813819633495777094425623382016140774621025757201133030302892490344370097459604128729277928217743522358890314789468672597650827557427958496735395075485273949962400326550484722378332606125452410876541969053639698902431079767118128634912017233299345129815736132483583846469630326812873056714787757705621271596579940776017921
def Rp_90 : Nat := 19424166776995161190418586028685615192121918613602816934800163887999183396948079152384529742392531363757242438270290695195901865345999847560404925573304859850495782087567955199388912349175598647554929140347720018464943309689375587754133886388264603085182051738454941960009479206587110684582962091855256398521654398146215111006847208214809026659998600676289363641513980239806465
def Rp_91 : Nat := 18931954502335882637364792704945034375214641289802248304672060072071829754158013485247926292268065310469320401787738291040558073156644188248485146283391315337483878271929664881421735145679241039661784640237386895780392375766850842206339644095013066638520961914361960293716198516900433347297381197185353071253285311530179440322018480511094248552173208432118535750113743077377
def Rp_92 : Nat := 18931918392567270550417293935656944856406041083930802808657209585030134693484087611707174273880735149006352743363937822759714869231035013561779954286614430621433823652445446099054634880567297049969074651130068978024699084684623370926163315211448961759425919040362000813589388414128977122906424007927324647144758919626712622453211849889806446117128167217673287682992057090049
def Rp_93 : Nat := 37882343006276163639024021342090151236538847163856602508262086462538932335088847752989428218296606072615026747663013151422830489588365667871247173493654425338540225481492412731685497061472644028275248540030204115278653793981073161073621173199468484738207910518560564074192261149421981645182971793439261090671834610202544442196641818673427877560577777039920008932256191087618
def Rp_94 : Nat := 18506291702985046032369174979909703703410788471425383627275336684143518274246493993165541564014803765418273890016059984009427158985415805784730859163124064783409716035221948397197115278700988005657137217990333469881750947315388728204584623691729097364439226142050324415588840206912172787277475234459357378592869940534209061425037909640172301434637624118225634846405821440
def Rp_95 : Nat := 38810432668617803578637383738499426744128197076825257398442380488519538143294488767868204715539485610194840671508246773671404863330165959164405354937298714245580309265923188660619872360443859742463163674971636523995807207349832401623379307719485599390805016799871492855053987686504144553023502354005964222488315934130304512012811260158866070954628396258338932892078548024558592
def Rp_96 : Nat := 18506256439572749197040132010961517849957127950515919068865727602684271618360795783550520694179495425137796361510784471772222626976995150097270834589656885714647130001181021769634729546799500902671378259248895712031785765521705086577904039072375755905025015570588365142763444518559720789655244186611263332749544673354913319962021414653063468649843823438548571728240444416
def Rp_97 : Nat := 18950424648972355863063783667971205128470994187278757438585501054844910338228337177611130260610401851359634030575403700229255055394284364739012815255899381451114641737280872467383384915383666760699535408260978613662767678480906601484621564088038653211653270912743175127400791712011403679658241563911552417591686586922781693276737386304469837697662979275619647197847781114881
def Rp_98 : Nat := 18950424631357868177713786540050403134271507983142256014504029023596638072949561673079237202786472320256460524130921876031816649315264923108113422160224857593228774525152382329846267097213438722930056476656758568880105745836706823013828015248363954019370048485422871642694947013562983244891460303994411740098129624672683189489440155308855315435239986175059827097115609269249
def Rp_99 : Nat := 18950424631357851379213264038464540439460062740433410055117113177379538355787497323205213979549544239590529235264000376141586647061938465633883431837419715951872496647797223043873492800979186088439300418280588013856386221753657697098209664375734505794328713827922693100868835397475942714892576329582695008106476739205733970561339782222059361094139072745510139978339585098753
def Rp_100 : Nat := 19424185265196699196599291031156398454877520735469018458037246306759117874121857997294563106652628092665715660205960126290075022403732273681829045123277180072250233625678323932306903513234597308049117954623113161416827725216144309435928812022413894534357582974706820964934714010520339986599719450070619378816338440442961650846542757177166237860396085657814558285626084250616833
def Rp_101 : Nat := 18950424631340649714678222414541140952540134206575147642915286651069438943356200835180458113282740238753975647139787422276227132067168080536493602348077364234025359818664112928673654667979214213189933050761823743697589713655310238417072397371514567503197785753538114275985725139831187728671132111683580383317634197594010109216566173565279152983542521087532604890265628443649
def Rp_102 : Nat := 19424185265196681994934755989532519815587543028534489761387974391412187627833056330064920664757718772568968539575823926269711294534466877306788130639328508871897543457910302986414224019609679689729888174392002746192004585104850598549616797597362179240573380594957855135307855584428277146924949110265822303553688441419916380361426377047745994656661643781976845904302793970156545
def Rp_103 : Nat := 18950424631357868177713786540050403134271507983142256014504029023596638072949561673098727830791137983169005071624575125454398704799618316407475106258610532908376013141087208680934540811203177579917712785261755534085574453109276106211030140897769481635722103266440692679367266922995120746939652577666319182453913900648299852149387945262045834589608553281270317319068895413249
def Rp_104 : Nat := 18950424631357868177681683302552258522412348309256711293937009291713799013829852140808228218652233277433216803874222159704302600363489848465389705680266231648642775045498052273058326587402630277882858326485545301205706248259668397596825326940028592972175566724287431988764356978163408350178550779359890366620093473430265333233497660576963416462535166823654279789824485360641
def Rp_105 : Nat := 18950424631357851379181160800966424968354120658734928853927000939739141930161392555995948403767170112137720001036737301569411131306061959504601789892016810227059543451235597273103666653395308459647200100742523114801655482445850567817829516253628066559156747053324995087652969358274798804305407050199270688214644695364393035413614246993996141652960135326824006580786730894337
def Rp_106 : Nat := 18950424631340649714646119177072865612729006524429710283678448517690277292136179925246393233114938248471907683848839637710384024088381595143655761661486585494848981343931668810421697923969443805928647879271551267093325388379675437547126299490494226598267779290085891604721718550973786986742646216718474925877470149073003169888710685201471210050471884883739172850244193879041
def Rp_107 : Nat := 18950406594105276681907939437510006583289189021788060153769536350285314638251338934857864095044356180766136174668308105835682822713308735078980067625630843414921053119232599649809333803799219098255247325224934193033601918730370145645004181256700134157459678926794851726957651361851006927627889128885988793545743273064520112982975690714808651844512832577558722975187987334145
def Rp_108 : Nat := 18950406594105276681875867489657374562733855080376253266139428619310300137219859080908614086091587449736042278035547432229334120497242242498481260645777592776708778887434681826796587185328666625877488048728716768005691042719034469397272283116146525993146648158149580646011623783319357450772253227898831687541692414459198945355894411437121303103567752984231458547201023673345
def Rp_109 : Nat := 18950406594105259883375344988071541008675627429854470826105315601261307777192600561564583329543169813339887633002592764402437460278559964018927017872485887255690676371973165580219855815340135258949304148253834473624245988621440829175692932702605550736726269820939374137885058292320413645525494160334714943482946155042588695874248129583592246615972418786830536167931089257473
def Rp_110 : Nat := 18950406594088058218840303364177981653050513295549252231173585119093120147757278970302063895615959542600444907653609975930094603936384732441262156958656744702172275191848419685647855454200520009760281908544046801712494491928972294002587194820774484185934106115913156626632157267886671697677599953257581383081600493655856175820515384889901108873250479107609138273430976594945
def Rp_111 : Nat := 19424185247141814898955067566543307218704282524348517754343123500845446943967172897546721939702352067806182832705276441581666827107553357987818213832635290288313624417427988108666760260719362461531920094402605530980138167613867082675472476194038019728410454356929863795218171806746791930621609728103602379975428494178214755740954959308654623030047530682072269365525277015278593
def Rp_112 : Nat := 18931936447451584976720506436143938391623442405856042927384284506089541329479944387863439851814334541980144275734687758177730745385477483340130786759156934894471710215630438276292660160097869212661653589350294658153673897117294362346867241505905976776830315351212746926322540115501837208285458977243311149824727758234542672626359598856362679333636071992035557083639765270529
def Rp_113 : Nat := 18931936447451584976720475085296199837727918896022663335424062829221960471016591806265331325680974087551547079363784886155025748841672474121816593886764697517656850444451634138965948655346782833295429228787543915944986872751647020148961790213452250747882240783652312343001421041328209490870010159351248321285230245309071887053421953035677044197735087664411580693794836709377
def Rp_114 : Nat := 18931936447451568178219952583710366283669691245474998707272382131947927264575954444905972773201518250356138325807410781650713270409554241769069566394690921408904370631660690076191957156361685423046594392416556565536531387513811009592392899634795287179424424564431939238593618543266650543803126694481409154849486435635462160372552825753183699451180023973121157619311046557697
def Rp_115 : Nat := 18931936447434366513684910959816806928044577084666419479951348123337912907840698629947790305891190361180488472476924835504572563508962244041993135272234596228727917233562321698861190320115303154379343588540094222625081298352307081771728059480160051646519302061222204912853198446842499010549081954774594311043284314266233404832936654611243328275952317934437671136981628747777
def Rp_116 : Nat := 18931936429819862029802288092812026767927676416681278053071679829924318542335718013205636299268518440617397611396479921378129463430576361011586215745987694635295207049463248516344875984921143502746269714154423849304572354175344207981658431197837082293496892448755362423850400959823773991217081121835299771905098650788467809266588915658449844454685726882639373560738967715841
def Rp_117 : Nat := 18931918392567270533996472279917142808221392399896469590797908110020024390286288113900431060366598806792875909293048824240071357782686193905672101271952788759953260865048401472662015543805384164703020310540244241661922171221580532877742111167041928864856383740999852061168312322661278709668931425984360981766596657195972653828579934976004329741508785988470825402105176522753
def Rp_118 : Nat := 18506274071278881193883028371695764517371947556222893029513174880775722968726335454121017019874915419884145830424125182049099817633823420782813364877246965073912558508017346192426828430795055338789511362981676155393380561464835795516411321616584425894509561402246091696152707536155965039206177305629082841091113176008351993353204854473893404759967074338238540477413458944
def Rp_119 : Nat := 18506274071262082693360526785833069733771851248065002203370724573181256396289652775729205886968818351812984626036453266703799790174363821948068833821619569968377436357393167694550030543766926719292853940046740935622874805263584066547935972505937577048295058913440268853845867795862208799200052732816037240051636019215625199082789384069382679416273345769322181920660915200
def Rp_120 : Nat := 18506274071262082693360526785833069705926704873259121808374340104735085415394260175817000386054507332649457684676556977229743519652215158524900348744339010827258434644572406973910404988034313867137734145537794831119922351841201630656961212152073982249424531015109844271792813079795886507748538180186810633917798653577086164741558430922634942428252130836859011861863990272
def Rp_121 : Nat := 18506274054060418158318902862433582785998197518357391362207529439111269280751392217479239006406024927242584835740740964871699381407418593424504829328558873085676969420829500370330904085593108166052893640840828463473722412354677934258475383038615818355153500189044797993860496810997492330831609558000932489396459802508873737260007568254819476771585862671081172512166380544
def Rp_122 : Nat := 18506256439555934275696005301358976779206666098972764346549931081430478803428503316304105399446637092938997263526163883255463382420378854561603380122747827498524715372235278224174812134413033171280332866013523758477796127647768774441118132858456485858085783028913308674199408561682013663226631549339004721266153497161885316250043979678901738780665438367503227434740745216
def Rp_123 : Nat := 18488219186964438469848902760962425824678492649127362819729948432637155075511913173464834559959040666482428530775482606084069990354278011766228042162168701057340981425369545024975719522000309723613496293314552333585961430445674595825742044186289827139763981433115923896206564903208503367069719985749891141510158973868998446320701225331934940797573895315084999796453278720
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
def WTree : BTree 7 := (.node (.node (.node (.node (.node (.node (.node (.leaf 38810432668582540132694284899577914850999755647015723107063596162174396022368590431486314568404476324311448437546158817255557143008373772570167257355929823915303015920308276295316723387372610622363070577514646756107640088806409985382375284834299871198893436253642954783442349506620919539141310841578187975261289974308163126176781592063989375818906491009284650116527616191102976) (.leaf 38772605808235779520486826898446712649398143441128319887913189769168399576278304025032682018722322900024137411028578432283188901864386624316413645273614774913069008320460545748697309689344238735459519236859057871400063256712254671732995885250522280143952990823634431238399996417950848427168882010477706786108115092819259709589860538138061816545157306162129521634484225908408320)) (.node (.leaf 38772568867942472137076468052742482959748141866708507970706988200425229657873918979713879643185523922070731833854244857688489323503894449366947089011815639123027764172413819449335376668154757903538714987502948897879841013712162723184510163180616247340188400544894188539625540995012694060848596435447335222446832695474055702347099873046337277913054035473802221704325980410085376) (.leaf 38772568831867966954084856374182224922941843037045988623131591519205753906000477197443060500240663766818824211220285547557049187196901781227348000577966225904482802019925492568183656030438752551163792327103187072710387671677982945891005782592657354730028474187200106271365019065888731019475236781565469625216694724382898276558776864584333640668296122123520652075487935248465920))) (.node (.node (.leaf 38772568831832737945117091128402380920952774385845146319081224920884250511711538289452561653421381676823461020182557071668248952688789483699867923343167544836886566705323453186463781303253483014686863691692640430302995627398652692202242594720989426123963864884116420644149920899942320899317645610028475615844399667770504568135155455396382465241299288223764517730147273094987776) (.leaf 38772568831832703541788021045154549042044581935990457996518675734753077168553052997550227181891284721657449923316309289953513796209777655284313743580242936749906492256774037132380070488090216149905147941072122318347519658605411158751374661920333500412434504914093877982404593655639638858184679212400021520132122035879281527404273012613972356671546361628159287130200651354603520)) (.node (.leaf 38772568831832703508158178356901129851547115472207608838823111170543760283564628280744848555819407794037541799076948343930332236917031798169538030794550928335354214569141046500851151904693184608492849098696149182363203455312358136724540968926393465294436920006987306581953229699389098602034989118169690675463781588536279354343930019023764722156815420350939731675068738723382274) (.leaf 37900813152912636848318226638625772583742564798184552793611619541797938287177483811350532627419475292183205784609685244258486386768156218750130612254457470045334227104233093624819790256878941307394032047001303820950783925084247905955735038985125312297670576496089158240407838422389518100694646193552388158508563233731865705780359334414662105721822030369709225541280282443776)))) (.node (.node (.node (.leaf 37863872859605253437975401232898529652841998590871548484970761323811595782177624201416781442655307498931504119090231393366671150613950845237195529222273029457467826607500100382082504142498180284869152180464067410154543626331165927624610980884190829578401359403114328318954784020442557083527474580373564917062531789611773691155013558788062977564507790353879859686421957705728) (.leaf 37863836785100070446363738317463249142167291006684719379200604235708093494575085276016455513763936241320906754182497551715409612297394004052124303555249411839706238325765009568368893511527105322933092727469402140222125422914414871005146992546201635747620823058296970086609615022003155754409147264345069972490807149529625163796980994554052626853416663166364401321329322622976)) (.node (.leaf 37863836749871061478598492552897394376043585237559536928902000566676742418122348421597119257974003261577146405193329842885672052201381741511904507436433959088126393024708627643746126313645297632540577044409837037419457045762640700051417047245090318175520451440772734385210840442903117276548680147825510895396498824685794940625732915878042851120300363237470343256519661846528) (.leaf 37863836749836658149528409305080435533498542556144375617915380836531203989336750045762725374911708405151615389227520108795018011615350479536767574041786678372548678332031814770772861892553616179717928103313099180873751314925578420587595045345382201654453947171614995873783693202103214895222644535407034763485273914212314637673417243926210810323685991850821032652940746162176))) (.node (.node (.leaf 37863836749836624519685721051661259620651479953327743006663194502484140901918582305414891167792390423864786913161082367119465075114288865399939483197803640952494350165176803223487453031926938094231297947945458185901565874328474742895059539967181118451598554694323541583938700878309666603549794060712588550257599207554960306976494159202895236481265058936464581713934316208130) (.leaf 37012512844641246922185768201782981024902121498274041381742975496035188254841916873631537620149748804407162164106173611670856328054483034840770105045953094779226851944666925248611407012009685646787258754377661901918882440800731959088537072651386390521492870695586118551226510106052440920023309929766420928838379985871521031676416644474904041817572889400814371291449524224)) (.node (.leaf 36976438339458255310522852766502470364089931263607515062514641554784027266917865582769424781012200113667859979839164717999995926591725635463538207911415272391753815188758095387537233860436969364643981889450727891888491463715943919666054316853352836456183748390088332391515490479335199961598914330937441732353834619936234313557996917255882385882525777750730229386861084672) (.leaf 36976403110449287545277088200647704240397731859081473532906020134919524180015596001430692248942729851274559880049841467127270476980922161440708879886869825299578548551301153170876028613218636633899701345637322682894321160027384556346305798537143819313541844950336869709718897686730983905975453007110460307357267681102313135122334397991020060046651708305759444092032385024))))) (.node (.node (.node (.node (.leaf 36976403076045958475193840383688861695355063695600491070474761715564187751219793003792666142954380759221441422921140956140090081034036611173108460621220855136402596142475511625742570404969399980842333884168754904369912790590188697593063856624725646445238483716508987421943705701581956351233633220661410520809419471201108133971518321312050467931577612534817089809517903872) (.leaf 36976403076012328632505586964512948848292460891921624029944525881332168849529865532631729656047256273305455969883869499140102612416297720117128401560355118117670263833180471897936965851491150482647751902290486509669497924148901116108456581999200310987889213568675333578065137576474283792529095762414637256110936726127890924781732577346577379376235409117641193081087721474)) (.node (.leaf 36145032074844967697447039259553692407130978025645889883713915961051553680864139957460249298861063179627980595297393290279892370620434396464155730014458205755260916976012025232043282583979022379943997897189409803825018007694281993943089832904146649478321095090965660177323285015143364362983898268659691361446381740080786368070720625758268167027379105392359270225281024) (.leaf 36109803065877202451682473404787568714931573499616701864122555758044171833074815100859354718607308288848324307747633961057254392899883167745401048911836710965223376350714739861895683658067170584359848832979097037344945139736370836773632819532466663655926195413711562239057745728100489735474548794533997952418908467989611760418526501222920537667202815753239361203732480))) (.node (.node (.leaf 36109768662548132368434656445945023672263410018634251485197173570345922436739083338304080407493779231337797299654323649212310410499765441936105390043572432161717480314947847981651398893491084791590723687408579153783929443576255689159209521667845882419771512894495493784039908287390486928221121695438172079949155076122335222715741155398178987247905768595388658167578624) (.leaf 36109768628918289680181237270032176609660606339767210966742701055988446142119009309210673492233648704399859345589716307754006457437790742301883204648784295036787367024590304587829068214346826643210695217080553232099119066551661246199664630858594053699110560125659505447329235914525667766141695080483044195420836646609268481232160720065016972047104891716447577128828930)) (.node (.leaf 35297882885590788767038124276907902741338845728169814339553135484336604488908251729249093791933912760851108501070857329404102984649684666350594025191577658713510563392841510481345062039737565860931397918043643453472833458734460941704510761641452436561078268618220021809411361088536479098033111142744722088916835675701052771615608575881333606246247084676330003890176) (.leaf 35263479556520705519221165434362860073175364745719435414182172385227337919601811001866598181341135932224433560984970417726190955557957846139115835797789105744510756762571479129869493605428214000173697432080729148229365335983365576616823517215979160527447364001860362410498281072916430930480327580589604194006506661618423017824778365905966613785728894463189419294720)))) (.node (.node (.node (.leaf 35263445926678017265801989521515797470371685878678916959709668999988716935663095028526048332259422562890487642177457331791021931091592521779182817039828413121862663109951469324051824428073072893760444547930227765721795963429356685741859991072845755565537656372714360788407456947778972427872749102034222847090660787704363751203281953188493136764750871942742170140674) (.leaf 34470588755459754655310668239167873770838716531415834315969858860968732781530890538643535414749630112713207131718587018165812476399026723227416752520328623998705089825607493196800853259112139862977389146866291081847705304450059099827032777628982519206751316951666044225950898977715519599759070012230152094091419573127311746083307785211435217872164027189350629376)) (.node (.leaf 34436958912771501236134755392105270967159849490897379843466473632801481382483491238794969074472092346572741838063923175577169854581633322049983219765457434689319006943311981761769359793040110247812934128838113052462691370536481138419785147532075933169470367551478867957429157175565402761594481544955295749111973425492542725784455032410637828872979943786679369730) (.leaf 33629842688253419175912847062602803678867040518454472503385228157032696662581534412885711986789152682199943201234299976149579936114876291064436738052204526063788092718078107189227890422890732663879818485193469777795597041539532361738071433136792903485810905811991081989676911304263088634369610883745406004992161548332561255648881867588514685349264293858639874))) (.node (.node (.leaf 19386284452043752105960733934558861182942955052335845529371455414447507725261537257479564585193168707405563206096844873573205914042424622803008997486967183073112600420453031726203522413487107272517755016696164524754890744195698133030816636053259095318707407651831528460115787507080913972075092538016241327004101298674926539567789477337620242741052569604205465386884656795747328) (.leaf 19405253346804114741215696944333556236536685804884841110294779601068858755526378220464962977074829051702392563322741300197584825940749550088624834742856611380681699221044757166775333240504771834277022297433511562787374378897393015314514499999533762749180958239513661540007733010815819765786167850143192915316538743695391796829960912364552401588575074257742172194341364902660098)) (.node (.leaf 37882324969006387277199722380798937434124779079024631023463404897715763069440343340393211913299206901611424683967020593498024823820683104246356256175348902686897237316183714253382156097862079770482569336409225799008610218359898463742176929919376090272165304268201427006958691093571460924977375332705999862484109724390855385843303619061766535291691217192857898544873393356801) (.leaf 19386321428446828135120708574577442296563173327425193254950062677316439690603388334856986990565627911888196677406368196287458333772099619016035437673247751538637271016716861632900345946014613598650800594440855719245704883086488714103256702655935186913159586272952780482125919881761160424545579901894230822904093576717134365557100891539956715272777522704780616739951375770716160)))))) (.node (.node (.node (.node (.node (.leaf 38810451174838962470116262566582365612169761516277346402959139336359402670605147131587161733306742244168648023716645984453439361293238740525387287854988393764219936892135172292478882327839132708033418441608757022296136232972976261088339351625141155688506129832056853646372203154108113406643579739525943408087344867025875404177033821043951827950792271798552431722453537672659969) (.leaf 38791537762755729941221464124389792364428023344072108624231213205560599225582345352091250689638135880576795174013581361635787303611010229910829225873957143828473970055164323297548705247972982847925747971414514501670406784185964063160634118632699650981783145004614065745501645854039131826839259148348780013465704315935563850670416614432569657218231481122831245536004912408690688)) (.node (.leaf 38772587356161676320010815109005692647510425616373023886289831998573454066385613398333380624422386514184641854147643623887741215690529695936047938941464421229438392339034099327048491841404732612463880513618784133739676182147565726550801592655295788118650463525799991032984317600820422205312592912086337338716935652186621436813248172905410193100282924057179275076882149268259842) (.leaf 17631722963355044591519294247556976375050449233912158333457176648017132662814342177864597647959326932771288909711693277644675665558701668569759835733296081558282965884076278018974514844531776086530459427641752554605420318976561836817756006337499388713924215651371830228810053687646165978264923637657220639753175027328246389024285507690660342253778598327833382092800))) (.node (.node (.leaf 38791537726628346774222290776307807403446837278045662287616743386503112645323886790599081316474777030802523277888369018500581674136321942166141162329296603288585716382187734186082016310032673838720321671304338123625536190459400312945919130346036919531106207509481592911505752291151009560443871630719596813039575560236044026236534881568317568696555513600220362605227151460402176) (.leaf 38772568867942489372403687425900674127793195991824136231953969827492788135848767974402639379358468823237708467714764248428770985795440125106488613065148751176965615006708466376386676717152116812219293218394338294422530587395741237214078858229936042372416646255936722422634833830776158330803635285550343202651806658010910141674721243350917626854414175294509529340049254158173186)) (.node (.leaf 19424166740867743636905247936859444253643218987378684120862222257893335287325225517991085486597530527582040234330531249417396988301128227100275638241582146664979698041864342180144975477949001375942763973602459569621709677570816531997123303676555381581208049830873545044460122792693837347822683431392472081658632979705515644771720740636952543620833187547982486982738328266213376) (.leaf 38810451192929127465812883975441237631887716689753658091451734480051709931004020342834989936546713440278636385378914334011686532653143021245663003703399827345855698605064277329525679433901344123587815007765227639987388045593127855981335470960712298516774042010392116409904892279848074209713541592450118724290165730463821829198230023959069775429405461256493883114287293576249344)))) (.node (.node (.node (.leaf 19424166758940276892774346528052748278218121489621244654209872033497604183249500860795573629968014807387333926738374151775121077662351941271507982496676579427888031473560375712352293442262769568075933762518514999223779312469273180422049929029840628685534593176828979709564524547583148862969097773866829570645775077955996831138199417305807442978048626346116056732331575503489025) (.leaf 32071947822762720021690042274677594244080480470861274338049328388123738810988232200408058446493296195646153625936348191418241221287572067155315104126594373745383868664555869508936544982912648656729700320938793435204062928738111344616989280846632588196462992852353035483585194018652414986615964736144339261288789726588656325573651469899492074589358391296)) (.node (.leaf 38772568831850335231137954238777903658445777763810279506828558333986750743158692403803830143712165998408563888432356766845792819881752656495944956126539432275815942449022659885625951579442309832847009437855026688079215880994850587666439768281020187813044228397894806600604131282291741686496742683202905492186265900904240438944599888979956519332247165399091024921833602260403200) (.leaf 19424185247124183159193260107326071880273702014323294726288361129517588245995618614415804946325344067264389213758825407430944995127506952057129396111200519551190548141020445873466529729683800133476186647689096679521650921085846990274769022174727948312001925646361040496482809679560396811293534740633556073690395970213284469917497004832617464862745311726343505355678512862726145))) (.node (.node (.leaf 19386302940227692842968370885963608427475095929450801460436526525789401828599516924320687605605210112001959644877600327216340426980740085132464264337109615272255477763351752517172967695379569113811229054452331477683463758554529522797060638700652175436554898537718196020893935698474239291743627474000057051325708035660824169706433048580107691763861452193263244679438219587094529) (.leaf 38772605826308312810035014638191622686780012408480272738375126390847099089976862438575894948992834126788815702926266364659674385049570559362786139286481664638446388917774808112733039809733612604255330448962486796532171818791253877992628124937632793654420838527888924648280404302743168119458630369414155828334191103031111822867731602283303482746288776009268097000795508920288258)) (.node (.leaf 37900831225445926412974880224383660854275388084280231895694028102562721889344282483173753668932072237524505755989842387954840981032880473761932121617380248508563464534148784827387770226001712605038735078636872579171829454361015677974298716994583031214293385408462551651338959892519625188763074307818595401430718958295360038112023072916872622059625320176095809987984021782530) (.leaf 19386302940262956288895048903244703498869823494289181244745006874451395451013914740972690096823885309875302567649346907163725227698466233623259859400923691138873142293892685199641698410799149353815362244678132226967593925525381368621647125544871551612965882131470464762518663460162209378904560593565619200750627245778643164473529812210706948738741081717468550538477415755155457))))) (.node (.node (.node (.node (.leaf 37863854822352678789948593110771205768083399070666805683015255785431614856115352679541102365541141586481075340711129570935879422817883901042114277102702234373497810210740611244350136105159792402761627138027624706079538978022545877937660644494372395028720335527101975854657474227627888731414846862961440317747969257884807282047812618263001276608846648589793344847283808632833) (.leaf 18950424666621314120796558167389383834817710743184136201601687934194085834628523950049561865814274579923307332041252587426329349603739748827659328367783349239575132123182186893988546385103248180244902164764833218424838632079600190076264359877075103626270583274452848776012609198160045941317365716014082558972171666696745486008187190927423871340559676860818454980852636977154)) (.node (.leaf 18488219169729160496904691923841970095602780748270571332570482615005426195499921786255898969445152737456961514808630282155661469192302810788729329860213867882498273200150836402667763031750684994358559007291987380982302988009263214415051851581963045693575191872132026071098302881330790155927928614666606312659688346848142392547116214076600514262470277695693471929279184896) (.leaf 38791519256481710334593576794389319709389976268095181446609998830110775321437959389477484607159835843382811332275815630020626362266625598710330102354567235397816187844640263961452531418291407901104975282231030393998982011188913108602123535729902311966398922326602075884723584761032862373815472901230476347168431206309831877476193763355137314455142643154969512621006327644161025))) (.node (.node (.leaf 38791500750207621820434458090701419457270282542509604347463899526771034695748371300521873164272089395526451003345507444076467914425533125603916816077948938265730697546824478640285003366084494640074868577445461052594182689943560954932740565065116354578973071402875180084738939903172072289922246566009206805018564537162483079226635147251506862053080004876738439686887194524386304) (.leaf 19405253328749247628421087130191437160885565676822883170338509149185923724805855605896372670001942109123572313625379637863702846005284201896428824763576429248285439898348680590352991363245382734382325617042099175102300619443217825447279039344944233855549420146441962950974673321769633157455971670949012567573908699719228169500669923300972382533994501091294550319454171804207104)) (.node (.leaf 19386302940262956288895048903244703498869823494289181244745006874451395451013935668875174203607497574938730576821010121217625882278613872712197135907655132252414965628432720022132475177639405046049907835589428245372461941455899899914015614554104129923295251121537797389930096900799188936594334739248753735914457281244858285178262816910956310407249433413042441967147535610939393) (.leaf 38791519274518962909307334981212402891115144424359412092502488068620379649218925912633814970629775732509336708341064221939459588131554863462831668020960419182223140421000762211904169111838111865933439925814794637202162000694686458610620038363138145444923313052324636502762281983794102663715792292362405843896673500056344443848175778404752981226961263590637388786579220513948673)))) (.node (.node (.node (.leaf 19424148252666188378598807002770310493766720807443769029102378025014463876285893231540392218058648422277347224894120484636570424148550646144059308044784014236269925847202275781378580111609471651533705281180859180226570198352338361298435116309336235102570283952147743974685685408569637988724512654903222296897971933950969054244523112784018306062615058821745289709235772930918400) (.leaf 19405253346839395405638284240877028586548767127057072005571218732978767944658465025587123895012663359588860834685587559001847026593575126262240183912988543534893405307448715439765772851495214421104648319481138518738447961159095383492206037075056157720094181834873158482958893829375237711086492588696103789063927168364300871209140688888284637042270719667642488018673671848592384)) (.node (.leaf 19424148252666188378598807002770310493766720807443769029102378025014463876285893231540392218058648422285994349779749053388872846147734518552122995090411899184089921453604679017171036937531405561910708879457739294077670555633185287712477799425921236681784599835611184149238786940812720836991486265303050519475096205263386870758675237065588902716372205826228232100843606326118400) (.leaf 38791537744665616601012490373616764065825921490733001125617327357076954929004209437714468609135803756911499586962379563531765654414839514997771791199536663702151372410747387764885415155525906786158345024555369044877679342216343678412992980559722576318717674936608692467600722825626328526699086498488913178702524777878123929842372289497714179486229914268199886400772515559375873))) (.node (.node (.leaf 19405253346839395388806926007846360202987246972962511947780253292575044285763519697949477987645977464403248386604518591354349608659154888896526014763151720283822404744183884803786969162470588721513560048382155110886751694705848477787756191593437089105641325234663366197013909833827754009105599919667353061948957353765284056178325475109705987955583173202639555165208210938266625) (.leaf 38810451192929144667493855858988742428559517493077524243848824055824883030334423381665400846713242495714192742863161807618161846378953834080987098823954325723090741717323152082826558421733824523473916168069138966104053318152874588534742850520235034365550652908476006490073935114759796182684021961237828035570051401465776730763517186955384259422536001755397367368180713722479617)) (.node (.leaf 19386321410374346551488463658468590556931889036420062591471536083995306786052333816580938881054416900228349386257774713465725157045278811161500650697545625864768826345664457394816934078470656718346252638404860947608407939182064006036943610009447726031723960920197406105924069795253188967242618973062545785004820382113241206750472523015582888422004240059744101023087054888634369) (.leaf 38810451174838996923922922289501910660342841262975830289321654421798431711496148491315311185184542322568300139236510546264319232420038643556150710593497053965545026159646964170871886425081500833105116140641893773682861361687961660205365913549103021049669579108784278014318138450686329553595632521485552321993140445576637165003115317609937789676708214366264956764093883475821569))))))) (.node (.node (.node (.node (.node (.node (.leaf 19405253346821780901154401618010068610339450665058518481816013449865459982635469054958078288675883960119365875399057195543584945133775879285709321189802829565225801226291901175843596534356367641571991512087320158274224815323092696480730701098744876530621404462965410727759016448700045027606954974693708414489687927353975886121835766774177591108432133602787199476885304300798976) (.leaf 38810451174856611428406804912414794686122593438568604510952778248758319265168746967606457194993542549890769076840104219058702151478467615881767772202964666580807403828795372091250196686995051721058323204676285153787137410370106647521928980081837391904878244092231112839852424758367162176468470387040946392710855543202822948726355854707011072694187965881770734210933783574610945)) (.node (.leaf 38810451174856628630071339954038688201724360349202567195268027926665882434784182635889965866219936259388863410323240284346143985175736180010268573260261279853250172025182275311703852132989153297479310588657032987421905633923595606002928063361479714425037320011135466567890682680054466043821888095010123572236781301546959982111574572317508837307578152367873660174678358756426753) (.leaf 19405234840582955866518913853055156431034849487056062869636481438644674748196954369810194498044530370709868366942680301273575391499468097324395801399494140890899643776742756872438530760880300882532596751523051478024826527611340969045105882376181669645869549761513370489721216092957197341767329042540505891121835112567502857092304897576593794447642931974471467894810689457358848))) (.node (.node (.leaf 38810451192893864003071300634362506648351795510268475581143802095883468799275728043670261195096116066811548232708010201077054692450943317656419810483018168280082327413012751478681440267645479217193665206967839353235915061588856922844238719569729512287910283264807108517965259321911707877512233066319812846605754025470726612019851618804497446560358942201450478516622262998664193) (.leaf 38791537726628346774205902026630506397165631470846530214174621760977044875372490500499635892252705540744301841466465182035033078127210447095393315459959311763659930711994505001920260800787782886045008956163254640389820372802410001385466970288578025653591689784317613176871021906123719702717399277804738725101180212271996930975481397000928743099667112021974749493695856450208768)) (.node (.leaf 38810469663075781157518055388174672467829104285184773095934118412754476574770951419589233277751350252290100899045920350122829192292922385107470652492412503963450206512843830053842140673419901183015808766514266733852802702918919736407606637716166668700537627144606809328580564140006654558696475588898802248194687218379696905097414259007877716581531448834632721530858468658906113) (.leaf 38810469663075798359182590429798566027184729399319078314516696501873525484068263873286388605651943052384903810039820963258507539799450148642564246446888284361670160633401571472967688785053818669152916972157384266117221876515429345809135874797306174836915509279892198348441210875325802810789964281799920823702848301399874454171144162055271767010481446702082635998067716332192769)))) (.node (.node (.node (.leaf 38810469663040517694776456026766867823062572576642064614258641384340044079061011568790792658536792887450483341210549619469564852158692764042649546824782164007017779018178875336535172828222068768577015982928472287638103220539721448281712147549057115686834259404195570534974666793573241813833814737907303237551061464742463376719223653103613617800563291260447363625589904753296385) (.leaf 38810469681113033732182503002246529575351767327465392881508752571530304822115740958481735521958711965033885335923422818719209908022595885145647104291695408192928521364383226212634353326375423168317465301844156489733640159392116829380460835205750032832108745541735570442102943629108904138792797899280965130574945817039212830570122408722786348236827793171673698682733918289921025)) (.node (.leaf 19386284452061383862570352489044216445639320751189642050063307777918660762769395654359474707712418036727113902199686159042699282178024256124764075798781569172216631009861596498111076006363736984725158096485353429281961263786129042492780745809735005658124791827509324211000904238025404171935127221662403693687826204591283344178569686930652860332456213000744090440088467344984066) (.leaf 19424185247124183176008149379504958734679342671552014463342322515129701319974637708066935914668900627900268834135531116451375626234597076451679725680828637334036167519595799364343436585214491723993520210775393768391741947358993866051649791067003244647521681755392613553603295394240498379677790842515184263049185246705083299387331055542046034206478789499441307142882887442892801))) (.node (.node (.leaf 38810451174856628646869872532782131568925883318011018865580332283366891941538279975873976814983486786141852099485527473319504757602546637195821924229741011052470228713550026455746125434730327720676880719156615659867171023295079783819659792448136337986125528806073291027082870630926949907265730214803321181144260013480883641697698863139015012580187306592355297076320234007169026) (.leaf 18931918410198976666009366810320060431782386698835608148910844315334558937756410234597079449932324313563474951132262965883939686111439539725607692381760617565385224867805253506508006203166272153624911427987876231891582414089270380902608973645680831150278966237935904558986995230249347438367587909846359249253294446490727467844340994979280566114051630315213167906093673742338)) (.node (.leaf 38791519274536577413774780762155796404747118469961855643545975112049734901250764503402244172886078035427819637781986102883808546736814016327774064681982065594560850872255765300908737339914644818799951902532527045086387392451151811896229601051849518346505612738341688176228425163446845234037460379473579709597891336540721369765530908894067952324112230347914919590686955665359874) (.leaf 37882324951409067659335566986811436375187740547117791140770177950841334515935775256871279105253791123301241446736912936680730549912905031129800845606327667016496394855882716333527764411835895224164259397989366765687098998789606890436120492599040257172802803008955425306741701510869927769713447450744133621339594510653221336019958050097065923143960518319388364347869045456896))))) (.node (.node (.node (.node (.leaf 38791519274518962909290898139288791624587001555684355943467411608698447966049806052746008863183017366061833721486022260590169510338515670984410870074442542698700962915610041618808409783292567802136811521539958339455382452059615375744527738152207897181188375144676142678344720436990536293051102589200914979295701659138155059297085867984265585223063931464059608762829181636576258) (.leaf 38810451174856628646869872532782131583510502719204328978506311544118013023900894378458990555014154738982189868979218503885507657974441754784104586020910216371643437405615506374759997185156013209954214382857923683107389668616567431637181517036505484351376612894619467613568265705957137858238998879086431638393635851046750162463757155997065356919007617191371212632923235136047106)) (.node (.leaf 38791537762738132638434958170736842639820316703792388650603809681782000358450128656529337264756463514193483493821117820129392447114198729843828982840132235642642820682170593903350164257380490248934443220952615911946437996413039649130881608895688825690264814511089489008832251963349923260285958693376523275475827596242267568750280083349788319652262767623128033499369580968018945) (.leaf 19424166758957891397291054726936999982304933722963552662924902137786885606939937741413090419705445188679351176595972455122534586379770017464583809899672297678764570142289966275320172738369098651735667147030373667875238970251135511222735298962080051417608910846114758288150679494677818150637794894269999118878813840594561770563216939277993294714999564988997169498237778848122882))) (.node (.node (.leaf 18968894778011543084384645405803403658398968714551124449260533196983125616323780432042966728048407427862658736214902658497823640057029730125602781243744337665957667032202972169315243161160032190332043992291742130727931524806364681274088478732608409141686548571200228082543623788847889022689792022512146515631979073647076542952477483199802175066307489247141005363787098750976) (.leaf 37900831207814169803356310078897581584934892483445288310192676463351286838749471634957652952106311785254009395174123183708040403247275715909717423452223342602805738121258165963025739690057411025578238585052300475784978246720174754890987527561237277100801808098865825938472074905363455799845126590326376003323660014436931001309249399902364124022586369338939466411870229889025)) (.node (.leaf 37882361061177696577641283126652056687762789512433738223400974540647060748799685286400612058315724422136342169877020463427970638811711832952588384066076086895398482641274433417494070268042051352457556281099153777150566625624143471852821262070534309297361790808437651838712237930580478214036850228440165573307944534639694708798359863838174472472165089086329155140613229772802) (.leaf 19405234822492825324612563433083366144183172559066614186838010055662198020220972326008482186729088045290735222720489836703950920781175826136768026933663677394540910622935855813396378273826712732230697436465291948044980202991430621275579929428550943509433386850887590012831619001076219709915490369356991438322671825104930522723990665180327614093688985267624905615586156428134400)))) (.node (.node (.node (.leaf 18950442686224947375322508683357171557898661281958003643841018066554108304915840224782961309812668251324391826311806547672453429910474402027366294002044266933553618608862555666212571978492093629467350636831644025217797324392301305398729544775780722749805020307024147413032645392770613577252528029202185371243309680785094688897681162550953338995517543908437981596970108585984) (.leaf 19424166740902989847504690529348350792194174882630420369473307912993903586673544519393256789093712731285653685814979503377319781572531021465835810038694860463141993071496317642611298860580691264513661547554310191591291500479242920978224057233155743189364630483329214142565237189763895540506906195315765268610141461924668374121473062501324157025295607958526760355384920558798850)) (.node (.leaf 19405253328766879368232205146515075802652594934023037797605798318161517063412906727132813782815795952038389685731257754470422582129866989468049240539664742523384963313029245499649697592177210133915441138643627679947225632648586273164144216193043774287523681937369648906588590585804892381800446087781671090985728824017492679137233931242481027632158013651258409894540377013094402) (.leaf 18968894795626047584656018011236713641768334576768964499018035675597922718602226663716649683042779567286829847766925339787304811805507500832714298130532165579768287619331926327163155666990029791792885424518541231932395375355707696038580514390649720227697709200024953866151808249768988898417561042630723229975210417561255701063234705303424405842883951122716114865009849270272))) (.node (.node (.leaf 19386302922190440251472565070196592818332735412092874303606614202854624250748572199483225716680186629959136022337207531158948701800694268079682829861013564613155783754713190173927025097254176368419605407280285112261354956625780830689368703854751022094683833662658137725914273155526413514794657550541252940991745947340879812688527976651213062291931316462370142159981904116318208) (.leaf 19386284415916351754079089178450564925773557736117069053484303493956229276835600191079086695736718676733981093328749676058038388253106991557386081503966467135948134387135571817379260710210739040798815844075542850204889183336005559283828846494437636371932310515211444339417994272537722769674054404808985221827855721569538599659867702818222534335666311203066136592132360684699648)) (.node (.leaf 19424148288811220487106426959803749969778101904837115366097954682236974623685531312524580926244043686407341180375630720500021268520274308255433653230411520767208106620650391643523157085987762547047930026239653958953062548371038252073449967078560062301226321121129604288344485507335519975554933927721775263539586121105646243081843789745818347659552222005540069936467474941740034) (.leaf 19386321428446862588910963511845774957095036408293893170433979822191038196077935398150222540151517944493154314055026290029824286390655887133889596468697420278526589911367517421780331767358536254222138296606219350880268480976273502459735382376514541207851579958854949731741305836654090159314943865412537856318276206540681034780594007543272603151326854118078460349109561846663168)))))) (.node (.node (.node (.node (.node (.leaf 38791500750207639055745256657864001639811613412966380188311922728307821015444774735163063487655886580883118780643706919072131861258124763182747397451035719020879274508168798257294823470555585738729305649065268629490279713189281745538290835080870274612358645601713399225032797481079500848635417308549012725777757133139502499108903194708523007982814894356719288123568468663468032) (.leaf 38810469681113016530550841691450206063516290614192207472971767242697972247877196751748005379410819748943931040146568753971842619133985268959829238032643333501447168380574167807765676535115877373626726791266319674631321379506393343780023903783694163867084851929742993743967518808646568546077887782378371454343503747208635995990578522025896182020057852458307537988120885299512322)) (.node (.leaf 19405234840582973084998370254450597254722440258511481816793570370339726874671087933258318766846853385741389555816188889116455581420064266770767629363732321206165942478216093378561209093896786241808847288544865801777922211272341696519756251525838289521489572911867919085440940495872719313534924856853537692119704953361801610457265710374690146067930459799809726517172469897364482) (.leaf 19405234840582990286662905296074490770324207169145444501108820048247290044286523601541827438091843882626417069065707989451080783483119615118688044626430427595827375184529918174871166304341070447239373501089090080751639862361005470993329490558487275780614768066428882836606869582810566358543248655204985019233704445856480406344251697583782816978462947588036797937432400944432130))) (.node (.node (.leaf 38810469681095384773957659994579178960131278032625152907528665117991131485020026398103173786021448811151771607678909744080326804642485326800680395060409656636947645774923113614468886697670150168692861463836234481271250423763859849237145631820421000085184575872559652505987941352432144906730369815632963468678603483106604733069305900356644634981290609707781546271539476170802178) (.leaf 19405234840547709622256770893088671811821685648532661193921925499767613094459139002429478824373283754610122430241855401776756208733290917689400047734080827698176277057530451182198744228759097456976512714646849320932647758964807614071879443360330425179952338135871863869130377688053129312437712829620969125545554270638190900732453130793937548595267763242693267484071558758007810)) (.node (.leaf 38810469681113050933879911774698037942424483064060147475862864721966979783223227278698225562849256030911830734072099958234513899425850318102892088545301903148546028557396140581846951029430650327416859528363789801763662156743502682789130394942352297352189580408726834350332978305908988462357640902119943481634843132932016281327159396578298386209903169394148642300323428085793794) (.leaf 19405234858602593936732352575087623566114486278268627051005180608107941199752573362349836212795347137836655226526097497386780498456826309066509907961872651495555699521176817760784685503503059876257542070046064113259034856498542586356897343442651001520912707683202893216901628708784899776833211166081060907458503316723960258900934754854414376729856297732161695881535037931258882)))) (.node (.node (.node (.leaf 38810469645020914027908524229905843789665412900392566233462159459043188964239762802482886116984041746817715655798906517798966470861391733762435404600767395740698887922329675023885483637671680671935072992030133977746430507342401972653633049264203026059943155298356786633251058672021372903672185579991756032023341171275454459881502577922700364688374083827100790837670694223873026) (.leaf 38810469645020879624579454146658011910757220450524626230571061979774203878092012535065516577173507528821730115573549913036317834515464770886869019311327442722193527401178302385577014269511847848182705611837884610087945237392470991010715402695171731977747391381622456058606192716284078891152054559840805102115667856391180107908453493457108714554984054504002622612338486293824514)) (.node (.leaf 38810469644985650615611688900878167908768151785754063270087243208333475673757261297462082835914815851533614011019990069738573944948791049532069772818027984124061791258860750619748708964538199972470758326699604386093972108897543300806367428761746195553837245015232457455144167353478082719851484694454529946644847534791419778108723115011407314073027464118471345480992612705895426) (.leaf 19405253328749247628437507967491984740825263344642216084120019896564516479537856887460398220002361759407758580629439718833024946921543938633767650700267064134234760205120327369555003843966749777456292041992034642242279727518383264136549551086171940384832433097850304367510446480959318365435991738131683644428849666309442088993889760300472011760474166235254676944792250779436034))) (.node (.node (.leaf 38810432704727606644498165384201614100001182442565726893791770304387717265077292036558549035397755922405963030769844842719025805497250078854591855844903847592996033795594669811982416567312648842400208921334736980736571522347875966591639734385553939077572844507405308222176570044234635412080430323446572738721197175044290706347267057195067731799434508798607001428509379924067330) (.leaf 38810432704727572241169095300953782221092989992697786890900696929784806514205900568075711246528885058881137259591901507710390980461883944391685643811394003172318887184632091444760166285569817334357104854857416271240736260023479417353494189408387129715012625118756741188873385749633862980740540007775355775599930159505897140095517075338387648191113087293773219474181218089567234)) (.node (.leaf 38810432704692343232201330055173938219103921327927223930441561336404197632862559439432790469533468360060624659589529892522789872909498517600903811390525748750278195054619897136699020296689576514618358575015663252126568713142404403808621958135408004185950952277753448033654411346392121227777902229447431397942702189661178905285909138026786737666374725591352507066885217167868930) (.leaf 38810432668582574603299477216946913313968092345276304598438978646839225742858111441413728521837631658873612727571599545451679966431681584296644810809832158463036084580755950962551438120431328181281469623773354195533675584794651601593039951388246980857790593305455487991915622492451120845657089981903100564725260712868765961448182842636312900144990391479385538006140172526158850))))) (.node (.node (.node (.node (.leaf 19424166758957891380476133414099965747056824339618867565451599466894833988017311179700766885544412938791123776806505481980412174571927707794338097110650597373997125432035887889889928952854350023016165573217876352795179455830475044067795171277723757711262454077028782241396801387748623768233192446474947327760106098641371787245091046941941429412299416374487189613626239041405954) (.leaf 38772605844345582586380466223403645030070040056510701428922644035329408742838779858881430010366404823744734685352471111013806109889862617929520689979532851884583305337521066465844129600821185620752124721228903715424658566873383948540003379043708538474376459509794877514189665757175420559950062666442711786399180743770473370883921922705850556087288794671634574625638295455925250)) (.node (.leaf 38772605844345548183051396140155813151161847606669264786688619037669950358152101995544265733220704124788786078141085801804562239586332393062531631825663950259263081443308802410985735609578272895412767235452826180593147633468064611591738279987707354868435797746969188785890606500062056421279485704882142078905085287424547858139039790733314110617797639884226227088021583701214210) (.leaf 38772605844363214342973647920274672133455052665243700667865039809824128953455475611474515603322206584056829037097806715576863541949365115341894818276085787272949086976231607165445376941552838511160863761800184708494634875529937210759824134844000893487005036511825243036393490274292193296622230078219057103932102720376919147331271567916852424591542372378758530574458834412110850))) (.node (.node (.leaf 38772605808271077437002260375482477980696010292364023775898810761510562343125826015471052726421603242557610366701576967625037408464696118385260215484847761543562672188624053862314708160888858489378506043797943285257445385591008126775136574632593311983872419950647253116479193287341268120678896014257006816059277323490808718940560955354676907713982534809960753410261275409122306) (.leaf 38772568867977770053591901529778248291060237601351239281132065344161979341289697402698620063415369456195207172509080062613431945881443321489417907257021728406264034066994147612709468193785138690510216365190308218030949504497177877806190681303141020819151468346078827914189460597507362406927276409217603397879615028442113177787779121623195597464307595864147714634539047950746626)) (.node (.leaf 37900849262715702741957535920134313147944143358914798209990917312867710845729553332958869457929083063261047323365305792970110682153901844013223698536523586083850413806039239833750291399126508874721173495936771079121118423367307841463924151127825257976212528257978166717617875788255910294908642017589777414113507040166289985411852702152664741270208682122003189383783800373250) (.leaf 38791519256499324822295411788312392032935218147472261740249872225804279007840248351649580356256011150977593459992629129732249539549989487904683469854973660745851294409802508796457301430132477232169205767521575337521280388469356536217595593176836496777753181493223078711165742598408961481194471693503821804835415054009262922618085020813999105269502837559438346880011399309821954)))) (.node (.node (.node (.leaf 37900849262681299412887452672332274371046507864024478479091052455464935618451077048794747606297704726517399171772179152396565058866266047071917668102965926671362542632450649271631464299512603526360565629790900797489907258571880684289593697533906204634591520748105378706725543639652593621266597064581747213079207486510947566682734746357780239770335156609269016866330353074178) (.leaf 37900849280347459335139232821747551110141457301894602855647813914587617346797035251203638834784478008454253491938598362404888089587332552211286426167369562544188084767845030602004611000469169978732926964489203950971691826844007076616576671599609103724038797142433446303829779857733089213733419761905191630474470741747704067893007738380838042266960178096525730398238694965250)) (.node (.leaf 37900813188210553363751719319198910942347328578882747828671813863765506188825925938578395966118739942419873199035203146417237871130367281676691401277969365890245425041463377753287846166361140360373557092519892928107765337216944985455853655467139317311871088837255898774678282842669385725436532259238182882950115778660626512630705366418140904803642627852636247607328115785730) (.leaf 37863872894903169953424914211974114744776653991096078857047817565549656151467684583882981663954573934980584252798316949678816536030905088529829738320310298969431986329745823035102969904270685209400996744796033834143364325774600428517859932384862363192709006269301130532636777926900528566998676505884153313282709773948678487941040103853314330082701532705973062601365991194626))) (.node (.node (.leaf 37012512879111868535324747015954673252304725979502035044522369602746490357259308550181361620450269773433179371547844414373574208089626770756580173616698053517940630968809591158958967978693560652558070727564304453138866892187243288902838253409432248612239004940255055917581087637785147462570488622351962513375139586705052920809584115398082845647362406001970651889812897794) (.leaf 19405234840547709622273207750657120769267261667255554151599478619672415518619426766720936090583286345831439506113906064619670978403174227437203023176618456255945421071430395084587783741247185228133076032169733500980308883355282203146832602439789578023368790402957079167820307492638493601922634781388448062605483060713176331383047051096498858979607139715488944828670339325102081)) (.node (.leaf 0) (.leaf 0))))))))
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

def tampered_blk : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 1025)) (.node (.leaf 16384) (.leaf 17408))) (.node (.node (.leaf 4096) (.leaf 5120)) (.node (.leaf 20480) (.leaf 21504)))) (.node (.node (.node (.leaf 2048) (.leaf 3072)) (.node (.leaf 18432) (.leaf 19456))) (.node (.node (.leaf 6144) (.leaf 7168)) (.node (.leaf 22528) (.leaf 23552))))) (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744)))))) (.node (.node (.node (.node (.node (.leaf 16384) (.leaf 17408)) (.node (.leaf 24576) (.leaf 25600))) (.node (.node (.leaf 20480) (.leaf 21504)) (.node (.leaf 28672) (.leaf 29696)))) (.node (.node (.node (.leaf 18432) (.leaf 19456)) (.node (.leaf 26624) (.leaf 27648))) (.node (.node (.leaf 22528) (.leaf 23552)) (.node (.leaf 30720) (.leaf 31744))))) (.node (.node (.node (.node (.leaf 17408) (.leaf 19456)) (.node (.leaf 25600) (.leaf 27648))) (.node (.node (.leaf 21504) (.leaf 23552)) (.node (.leaf 29696) (.leaf 31744)))) (.node (.node (.node (.leaf 19456) (.leaf 23552)) (.node (.leaf 27648) (.leaf 31744))) (.node (.node (.leaf 23552) (.leaf 23560)) (.node (.leaf 31744) (.leaf 31752)))))))
def tampered_lvl_7 : BTree 7 := .node tampered_blk blk_1
def tampered_lvl_8 : BTree 8 := .node tampered_lvl_7 lvl_7_1
def tampered_lvl_9 : BTree 9 := .node tampered_lvl_8 lvl_8_1
def tampered_lvl_10 : BTree 10 := .node tampered_lvl_9 lvl_9_1
def tampered_lvl_11 : BTree 11 := .node tampered_lvl_10 lvl_10_1
def tampered_lvl_12 : BTree 12 := .node tampered_lvl_11 lvl_11_1
def tamperedTree : BTree 12 := tampered_lvl_12

/-- Negative Control 1: Flipping 1 bit (`bit 0`) of leaf `1` breaks contraction verification! -/
theorem neg_ctrl_1_tampered_contraction_fails : tamperedTree.checkAllEdges 4 alphaNat = false := rfl

/-- Negative Control 2: Tightening RHS coordinate `4` by `+1` (`facetVec[4] - 1`) is
    strictly violated (`< 0`) by the certified tight realized graph `R_mat 3`! -/
def tightenedFacet (s : Fin 127) : Int := if s.val = 4 then facetVec s - 1 else facetVec s
theorem neg_ctrl_2_tightened_facet_violated_by_realized_graph :
    RealizedHEC7Vector (R_mat ⟨3, by omega⟩) ∧
    intListSum (fun s : Fin 127 => tightenedFacet s * Int.ofNat (R_mat ⟨3, by omega⟩ s)) (List.finRange 127) < 0 := by
  refine ⟨all_126_rows_realized ⟨3, by omega⟩, ?_⟩
  have hdiff : intListSum (fun s : Fin 127 => tightenedFacet s * Int.ofNat (R_mat ⟨3, by omega⟩ s)) (List.finRange 127) =
      intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (R_mat ⟨3, by omega⟩ s)) (List.finRange 127) -
      intListSum (fun s : Fin 127 => if s = ⟨4, by omega⟩ then Int.ofNat (R_mat ⟨3, by omega⟩ ⟨4, by omega⟩) else 0) (List.finRange 127) := by
    rw [← intListSum_sub]
    apply intListSum_congr; intro s _
    simp only [tightenedFacet]
    by_cases hs : s = ⟨4, by omega⟩
    · subst hs; simp only [↓reduceIte, Int.sub_mul, Int.one_mul]
    · have hne : s.val ≠ 4 := fun hv => hs (Fin.ext hv)
      simp only [hs, hne, ↓reduceIte, Int.sub_zero]
  rw [hdiff, all_126_rows_tight ⟨3, by omega⟩, intListSum_single_fin]
  decide

def v_sep_pk : Nat := 1595210492365836040612463600954182252788898200693524559399486924523450499460353304731727987276908607903701636159029460492122371202843092679407518837474376272122903568128228379472452481260840880137206619926550740070382190924396255631935117030429290951856533642410748554702684000027589006570811241505406722941425954741836765961781551135008221066317746623070954771530020666225202015838619659195467425967731865955855576338173384246105595463853390752542145941706467170763634849929196256125148073713511789075946230001496814011631264728257245356647592804067749815509444141026186134310066213535155995503768008251015308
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

end NewHEC7Facet_8

#print axioms NewHEC7Facet_8.valid_all_finite_graphs_general
#print axioms NewHEC7Facet_8.valid_all_finite_graphs_QNonneg
#print axioms NewHEC7Facet_8.master_new_hec7_facet
#print axioms NewHEC7Facet_8.neg_ctrl_1_tampered_contraction_fails
#print axioms NewHEC7Facet_8.neg_ctrl_2_tightened_facet_violated_by_realized_graph
#print axioms NewHEC7Facet_8.neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_violates_facet
