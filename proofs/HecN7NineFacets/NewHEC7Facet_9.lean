import HECArbitraryGraph
import HEC7WitnessGraphs

namespace NewHEC7Facet_9
open HECArbitraryGraph
open HEC7WitnessGraphs

/-! # Brand-New N=7 (8-Party) Holographic Entropy Cone Facet Orbit #9 (`0x364f833503e34e4d`)
    - Genuine 8-party non-lift facet (`0` unseparated party pairs / 28, superbalanced `0` / 28).
    - Symmetry orbit size `|S_8 · F| = 40320` (`|Stab| = 1`).
    - Strictly outside ALL `2,880` `C_7` permutations, toric `I_{3,5}`, icosahedral `I_{RP^2}`,
      all 23 `N=7` entries in `ahippelainen/unscaled-contraction-public`, and all `N<=6` lifts.
    - Contraction map dimensions: `m = 12`, `n_split = 22` (`24576` hypercube edges).
    - Certified with ZERO `sorry`, ZERO `native_decide`, standard core axioms only, ZERO semantic gap. -/

def facetVec (s : Fin 127) : Int :=
  match s.val with
  | 7 => -1
  | 13 => -1
  | 14 => -1
  | 16 => -1
  | 29 => 1
  | 36 => -2
  | 41 => -1
  | 45 => 1
  | 50 => -1
  | 51 => -1
  | 57 => -1
  | 59 => -2
  | 62 => -2
  | 66 => 2
  | 70 => 1
  | 71 => 1
  | 77 => 2
  | 82 => 1
  | 87 => 2
  | 89 => 3
  | 92 => 3
  | 96 => 1
  | 97 => 2
  | 102 => -2
  | 104 => -1
  | 107 => -1
  | 116 => -2
  | 117 => -2
  | _ => 0

def I_idx (i : Fin 12) : Fin 127 :=
  match i.val with
  | 0 => f127 29
  | 1 => f127 45
  | 2 => f127 66
  | 3 => f127 70
  | 4 => f127 71
  | 5 => f127 77
  | 6 => f127 82
  | 7 => f127 87
  | 8 => f127 89
  | 9 => f127 92
  | 10 => f127 96
  | 11 => f127 97
  | _ => f127 0

def alpha_lhs (i : Fin 12) : Nat :=
  match i.val with
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | 3 => 1
  | 4 => 1
  | 5 => 2
  | 6 => 1
  | 7 => 2
  | 8 => 3
  | 9 => 3
  | 10 => 1
  | 11 => 2
  | _ => 0

def J_idx (j : Fin 22) : Fin 127 :=
  match j.val with
  | 0 => f127 7
  | 1 => f127 13
  | 2 => f127 14
  | 3 => f127 16
  | 4 => f127 36
  | 5 => f127 36
  | 6 => f127 41
  | 7 => f127 50
  | 8 => f127 51
  | 9 => f127 57
  | 10 => f127 59
  | 11 => f127 59
  | 12 => f127 62
  | 13 => f127 62
  | 14 => f127 102
  | 15 => f127 102
  | 16 => f127 104
  | 17 => f127 107
  | 18 => f127 116
  | 19 => f127 116
  | 20 => f127 117
  | 21 => f127 117
  | _ => f127 0

theorem h_split_ok : checkFacetSplit127 facetVec I_idx alpha_lhs J_idx = true := rfl

def blk_0 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 65536)) (.node (.leaf 524288) (.leaf 589824))) (.node (.node (.leaf 49152) (.leaf 114688)) (.node (.leaf 573440) (.leaf 638976)))) (.node (.node (.node (.leaf 131072) (.leaf 196608)) (.node (.leaf 655360) (.leaf 720896))) (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048))))) (.node (.node (.node (.node (.leaf 131072) (.leaf 196608)) (.node (.leaf 655360) (.leaf 720896))) (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048)))) (.node (.node (.node (.leaf 196608) (.leaf 229376)) (.node (.leaf 720896) (.leaf 753664))) (.node (.node (.leaf 245760) (.leaf 245761)) (.node (.leaf 770048) (.leaf 770049)))))) (.node (.node (.node (.node (.node (.leaf 49152) (.leaf 114688)) (.node (.leaf 573440) (.leaf 638976))) (.node (.node (.leaf 49200) (.leaf 114736)) (.node (.leaf 573488) (.leaf 639024)))) (.node (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048))) (.node (.node (.leaf 180272) (.leaf 245808)) (.node (.leaf 704560) (.leaf 770096))))) (.node (.node (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048))) (.node (.node (.leaf 180272) (.leaf 245808)) (.node (.leaf 704560) (.leaf 770096)))) (.node (.node (.node (.leaf 245760) (.leaf 245776)) (.node (.leaf 770048) (.leaf 770064))) (.node (.node (.leaf 245808) (.leaf 245809)) (.node (.leaf 770096) (.leaf 770097)))))))
def blk_1 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 131072) (.leaf 196608)) (.node (.leaf 655360) (.leaf 720896))) (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048)))) (.node (.node (.node (.leaf 196608) (.leaf 229376)) (.node (.leaf 720896) (.leaf 196608))) (.node (.node (.leaf 245760) (.leaf 245824)) (.node (.leaf 770048) (.leaf 245760))))) (.node (.node (.node (.node (.leaf 163840) (.leaf 229376)) (.node (.leaf 688128) (.leaf 753664))) (.node (.node (.leaf 180288) (.leaf 245824)) (.node (.leaf 180224) (.leaf 245760)))) (.node (.node (.node (.leaf 229376) (.leaf 245760)) (.node (.leaf 753664) (.leaf 229376))) (.node (.node (.leaf 245824) (.leaf 245825)) (.node (.leaf 245760) (.leaf 245761)))))) (.node (.node (.node (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048))) (.node (.node (.leaf 180272) (.leaf 245808)) (.node (.leaf 704560) (.leaf 770096)))) (.node (.node (.node (.leaf 245760) (.leaf 245824)) (.node (.leaf 770048) (.leaf 245760))) (.node (.node (.leaf 245808) (.leaf 245872)) (.node (.leaf 770096) (.leaf 245808))))) (.node (.node (.node (.node (.leaf 180288) (.leaf 245824)) (.node (.leaf 180224) (.leaf 245760))) (.node (.node (.leaf 180336) (.leaf 245872)) (.node (.leaf 180272) (.leaf 245808)))) (.node (.node (.node (.leaf 245824) (.leaf 245840)) (.node (.leaf 245760) (.leaf 245776))) (.node (.node (.leaf 245872) (.leaf 245873)) (.node (.leaf 245808) (.leaf 245809)))))))
def blk_2 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 786432) (.leaf 851968)) (.node (.leaf 819200) (.leaf 884736))) (.node (.node (.leaf 835584) (.leaf 901120)) (.node (.leaf 835586) (.leaf 901122)))) (.node (.node (.node (.leaf 917504) (.leaf 983040)) (.node (.leaf 950272) (.leaf 1015808))) (.node (.node (.leaf 966656) (.leaf 1032192)) (.node (.leaf 966658) (.leaf 1032194))))) (.node (.node (.node (.node (.leaf 917504) (.leaf 983040)) (.node (.leaf 950272) (.leaf 1015808))) (.node (.node (.leaf 966656) (.leaf 1032192)) (.node (.leaf 966658) (.leaf 1032194)))) (.node (.node (.node (.leaf 983040) (.leaf 1015808)) (.node (.leaf 1015808) (.leaf 1032192))) (.node (.node (.leaf 1032192) (.leaf 1032193)) (.node (.leaf 1032194) (.leaf 1032195)))))) (.node (.node (.node (.node (.node (.leaf 835584) (.leaf 901120)) (.node (.leaf 835586) (.leaf 901122))) (.node (.node (.leaf 835632) (.leaf 901168)) (.node (.leaf 835634) (.leaf 901170)))) (.node (.node (.node (.leaf 966656) (.leaf 1032192)) (.node (.leaf 966658) (.leaf 1032194))) (.node (.node (.leaf 966704) (.leaf 1032240)) (.node (.leaf 966706) (.leaf 1032242))))) (.node (.node (.node (.node (.leaf 966656) (.leaf 1032192)) (.node (.leaf 966658) (.leaf 1032194))) (.node (.node (.leaf 966704) (.leaf 1032240)) (.node (.leaf 966706) (.leaf 1032242)))) (.node (.node (.node (.leaf 1032192) (.leaf 1032208)) (.node (.leaf 1032194) (.leaf 1032210))) (.node (.node (.leaf 1032240) (.leaf 1032241)) (.node (.leaf 1032242) (.leaf 1032243)))))))
def blk_3 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 917504) (.leaf 983040)) (.node (.leaf 950272) (.leaf 1015808))) (.node (.node (.leaf 966656) (.leaf 1032192)) (.node (.leaf 835584) (.leaf 901120)))) (.node (.node (.node (.leaf 983040) (.leaf 1015808)) (.node (.leaf 1015808) (.leaf 983040))) (.node (.node (.leaf 1032192) (.leaf 1032256)) (.node (.leaf 966656) (.leaf 1032192))))) (.node (.node (.node (.node (.leaf 950272) (.leaf 1015808)) (.node (.leaf 966656) (.leaf 1032192))) (.node (.node (.leaf 966720) (.leaf 1032256)) (.node (.leaf 966656) (.leaf 1032192)))) (.node (.node (.node (.leaf 1015808) (.leaf 1032192)) (.node (.leaf 1032192) (.leaf 1015808))) (.node (.node (.leaf 1032256) (.leaf 1032257)) (.node (.leaf 1032192) (.leaf 1032193)))))) (.node (.node (.node (.node (.node (.leaf 966656) (.leaf 1032192)) (.node (.leaf 835584) (.leaf 901120))) (.node (.node (.leaf 966704) (.leaf 1032240)) (.node (.leaf 835632) (.leaf 901168)))) (.node (.node (.node (.leaf 1032192) (.leaf 1032256)) (.node (.leaf 966656) (.leaf 1032192))) (.node (.node (.leaf 1032240) (.leaf 1032304)) (.node (.leaf 966704) (.leaf 1032240))))) (.node (.node (.node (.node (.leaf 966720) (.leaf 1032256)) (.node (.leaf 966656) (.leaf 1032192))) (.node (.node (.leaf 966768) (.leaf 1032304)) (.node (.leaf 966704) (.leaf 1032240)))) (.node (.node (.node (.leaf 1032256) (.leaf 1032272)) (.node (.leaf 1032192) (.leaf 1032208))) (.node (.node (.leaf 1032304) (.leaf 1032305)) (.node (.leaf 1032240) (.leaf 1032241)))))))
def blk_4 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3211264) (.leaf 3211268)) (.node (.leaf 3735552) (.leaf 3735556))) (.node (.node (.leaf 3260416) (.leaf 3260420)) (.node (.leaf 3784704) (.leaf 3784708)))) (.node (.node (.node (.leaf 3342336) (.leaf 3342340)) (.node (.leaf 3866624) (.leaf 3866628))) (.node (.node (.leaf 3391488) (.leaf 3391492)) (.node (.leaf 3915776) (.leaf 3915780))))) (.node (.node (.node (.node (.leaf 3342336) (.leaf 3342340)) (.node (.leaf 3866624) (.leaf 3866628))) (.node (.node (.leaf 3391488) (.leaf 3391492)) (.node (.leaf 3915776) (.leaf 3915780)))) (.node (.node (.node (.leaf 3375104) (.leaf 3375108)) (.node (.leaf 3899392) (.leaf 3899396))) (.node (.node (.leaf 3391489) (.leaf 3391493)) (.node (.leaf 3915777) (.leaf 3915781)))))) (.node (.node (.node (.node (.node (.leaf 3260416) (.leaf 3244032)) (.node (.leaf 3784704) (.leaf 3768320))) (.node (.node (.leaf 2211872) (.leaf 2211840)) (.node (.leaf 2736160) (.leaf 2736128)))) (.node (.node (.node (.leaf 3391488) (.leaf 3375104)) (.node (.leaf 3915776) (.leaf 3899392))) (.node (.node (.leaf 2342944) (.leaf 2342912)) (.node (.leaf 2867232) (.leaf 2867200))))) (.node (.node (.node (.node (.leaf 3391488) (.leaf 3375104)) (.node (.leaf 3915776) (.leaf 3899392))) (.node (.node (.leaf 2342944) (.leaf 2342912)) (.node (.leaf 2867232) (.leaf 2867200)))) (.node (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 3899392) (.leaf 3915776))) (.node (.node (.leaf 2342912) (.leaf 2342913)) (.node (.leaf 2867200) (.leaf 2867201)))))))
def blk_5 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3342336) (.leaf 3211264)) (.node (.leaf 3866624) (.leaf 3735552))) (.node (.node (.leaf 3391488) (.leaf 3260416)) (.node (.leaf 3915776) (.leaf 3784704)))) (.node (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624))) (.node (.node (.leaf 3375104) (.leaf 3391488)) (.node (.leaf 3899392) (.leaf 3915776))))) (.node (.node (.node (.node (.leaf 3375104) (.leaf 3342336)) (.node (.leaf 3899392) (.leaf 3866624))) (.node (.node (.leaf 3391552) (.leaf 3391488)) (.node (.leaf 3391488) (.leaf 3915776)))) (.node (.node (.node (.leaf 3899392) (.leaf 3375104)) (.node (.leaf 4161536) (.leaf 3899392))) (.node (.node (.leaf 3391488) (.leaf 3391489)) (.node (.leaf 3915776) (.leaf 3915777)))))) (.node (.node (.node (.node (.node (.leaf 3391488) (.leaf 3375104)) (.node (.leaf 3915776) (.leaf 3899392))) (.node (.node (.leaf 2342944) (.leaf 2342912)) (.node (.leaf 2867232) (.leaf 2867200)))) (.node (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 3899392) (.leaf 3375104))) (.node (.node (.leaf 2342912) (.leaf 2342976)) (.node (.leaf 2867200) (.leaf 2342912))))) (.node (.node (.node (.node (.leaf 3391552) (.leaf 3391488)) (.node (.leaf 3391488) (.leaf 3375104))) (.node (.node (.leaf 2343008) (.leaf 2342976)) (.node (.leaf 2342944) (.leaf 2342912)))) (.node (.node (.node (.leaf 3915840) (.leaf 3391552)) (.node (.leaf 3915776) (.leaf 3391488))) (.node (.node (.leaf 2342976) (.leaf 2342977)) (.node (.leaf 2342912) (.leaf 2342913)))))))
def blk_6 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3997696) (.leaf 3997700)) (.node (.leaf 4030464) (.leaf 4030468))) (.node (.node (.leaf 4046848) (.leaf 4046852)) (.node (.leaf 4046850) (.leaf 4046854)))) (.node (.node (.node (.leaf 4128768) (.leaf 4128772)) (.node (.leaf 4161536) (.leaf 4161540))) (.node (.node (.leaf 4177920) (.leaf 4177924)) (.node (.leaf 4177922) (.leaf 4177926))))) (.node (.node (.node (.node (.leaf 4128768) (.leaf 4128772)) (.node (.leaf 4161536) (.leaf 4161540))) (.node (.node (.leaf 4177920) (.leaf 4177924)) (.node (.leaf 4177922) (.leaf 4177926)))) (.node (.node (.node (.leaf 4161536) (.leaf 4161540)) (.node (.leaf 4177920) (.leaf 4177924))) (.node (.node (.leaf 4177921) (.leaf 4177925)) (.node (.leaf 4177923) (.leaf 4177927)))))) (.node (.node (.node (.node (.node (.leaf 4046848) (.leaf 4030464)) (.node (.leaf 4046850) (.leaf 4046848))) (.node (.node (.leaf 2998304) (.leaf 2998272)) (.node (.leaf 2998306) (.leaf 2998274)))) (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4177922) (.leaf 4177920))) (.node (.node (.leaf 3129376) (.leaf 3129344)) (.node (.leaf 3129378) (.leaf 3129346))))) (.node (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4177922) (.leaf 4177920))) (.node (.node (.leaf 3129376) (.leaf 3129344)) (.node (.leaf 3129378) (.leaf 3129346)))) (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4177922))) (.node (.node (.leaf 3129344) (.leaf 3129345)) (.node (.leaf 3129346) (.leaf 3129347)))))))
def blk_7 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4128768) (.leaf 3997696)) (.node (.leaf 4161536) (.leaf 4030464))) (.node (.node (.leaf 4177920) (.leaf 4046848)) (.node (.leaf 4046848) (.leaf 4046852)))) (.node (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4161536) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4177924))))) (.node (.node (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4177984) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4177924)))) (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4178048) (.leaf 4177920))) (.node (.node (.leaf 4177920) (.leaf 4177921)) (.node (.leaf 4177921) (.leaf 4177925)))))) (.node (.node (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4046848) (.leaf 4177920))) (.node (.node (.leaf 3129376) (.leaf 3129344)) (.node (.leaf 2998304) (.leaf 2998272)))) (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 3129344) (.leaf 3129408)) (.node (.leaf 3129376) (.leaf 3129344))))) (.node (.node (.node (.node (.leaf 4177984) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 3129440) (.leaf 3129408)) (.node (.leaf 3129376) (.leaf 3129344)))) (.node (.node (.node (.leaf 4186176) (.leaf 4177984)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 3129408) (.leaf 3129409)) (.node (.leaf 3129344) (.leaf 3129345)))))))
def blk_8 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3670016) (.leaf 3735552)) (.node (.leaf 3932160) (.leaf 3997696))) (.node (.node (.leaf 3719168) (.leaf 3784704)) (.node (.leaf 3981312) (.leaf 4046848)))) (.node (.node (.node (.leaf 3801088) (.leaf 3866624)) (.node (.leaf 4063232) (.leaf 4128768))) (.node (.node (.leaf 3850240) (.leaf 3915776)) (.node (.leaf 4112384) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 3801088) (.leaf 3866624)) (.node (.leaf 4063232) (.leaf 4128768))) (.node (.node (.leaf 3850240) (.leaf 3915776)) (.node (.leaf 4112384) (.leaf 4177920)))) (.node (.node (.node (.leaf 3866624) (.leaf 3899392)) (.node (.leaf 4128768) (.leaf 4161536))) (.node (.node (.leaf 3915776) (.leaf 3915777)) (.node (.leaf 4177920) (.leaf 4177921)))))) (.node (.node (.node (.node (.node (.leaf 3719168) (.leaf 3784704)) (.node (.leaf 3981312) (.leaf 4046848))) (.node (.node (.leaf 3719216) (.leaf 3784752)) (.node (.leaf 3981360) (.leaf 4046896)))) (.node (.node (.node (.leaf 3850240) (.leaf 3915776)) (.node (.leaf 4112384) (.leaf 4177920))) (.node (.node (.leaf 3850288) (.leaf 3915824)) (.node (.leaf 4112432) (.leaf 4177968))))) (.node (.node (.node (.node (.leaf 3850240) (.leaf 3915776)) (.node (.leaf 4112384) (.leaf 4177920))) (.node (.node (.leaf 3850288) (.leaf 3915824)) (.node (.leaf 4112432) (.leaf 4177968)))) (.node (.node (.node (.leaf 3915776) (.leaf 3915792)) (.node (.leaf 4177920) (.leaf 4177936))) (.node (.node (.leaf 3915824) (.leaf 3915825)) (.node (.leaf 4177968) (.leaf 4177969)))))))
def blk_9 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3801088) (.leaf 3866624)) (.node (.leaf 4063232) (.leaf 4128768))) (.node (.node (.leaf 3850240) (.leaf 3915776)) (.node (.leaf 4112384) (.leaf 4177920)))) (.node (.node (.node (.leaf 3866624) (.leaf 3899392)) (.node (.leaf 4128768) (.leaf 3866624))) (.node (.node (.leaf 3915776) (.leaf 3915840)) (.node (.leaf 4177920) (.leaf 3915776))))) (.node (.node (.node (.node (.leaf 3833856) (.leaf 3899392)) (.node (.leaf 4096000) (.leaf 4161536))) (.node (.node (.leaf 3850304) (.leaf 3915840)) (.node (.leaf 3850240) (.leaf 3915776)))) (.node (.node (.node (.leaf 3899392) (.leaf 3915776)) (.node (.leaf 4161536) (.leaf 3899392))) (.node (.node (.leaf 3915840) (.leaf 3915841)) (.node (.leaf 3915776) (.leaf 3915777)))))) (.node (.node (.node (.node (.node (.leaf 3850240) (.leaf 3915776)) (.node (.leaf 4112384) (.leaf 4177920))) (.node (.node (.leaf 3850288) (.leaf 3915824)) (.node (.leaf 4112432) (.leaf 4177968)))) (.node (.node (.node (.leaf 3915776) (.leaf 3915840)) (.node (.leaf 4177920) (.leaf 3915776))) (.node (.node (.leaf 3915824) (.leaf 3915888)) (.node (.leaf 4177968) (.leaf 3915824))))) (.node (.node (.node (.node (.leaf 3850304) (.leaf 3915840)) (.node (.leaf 3850240) (.leaf 3915776))) (.node (.node (.leaf 3850352) (.leaf 3915888)) (.node (.leaf 3850288) (.leaf 3915824)))) (.node (.node (.node (.leaf 3915840) (.leaf 3915856)) (.node (.leaf 3915776) (.leaf 3915792))) (.node (.node (.leaf 3915888) (.leaf 3915889)) (.node (.leaf 3915824) (.leaf 3915825)))))))
def blk_10 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4063232) (.leaf 4128768)) (.node (.leaf 4096000) (.leaf 4161536))) (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 4112386) (.leaf 4177922)))) (.node (.node (.node (.leaf 4128768) (.leaf 4161536)) (.node (.leaf 4161536) (.leaf 4177920))) (.node (.node (.leaf 4177920) (.leaf 4178176)) (.node (.leaf 4177922) (.leaf 4178178))))) (.node (.node (.node (.node (.leaf 4096000) (.leaf 4161536)) (.node (.leaf 4096256) (.leaf 4161792))) (.node (.node (.leaf 4112640) (.leaf 4178176)) (.node (.leaf 4112642) (.leaf 4178178)))) (.node (.node (.node (.leaf 4161536) (.leaf 4177920)) (.node (.leaf 4161792) (.leaf 4178176))) (.node (.node (.leaf 4178176) (.leaf 4178177)) (.node (.leaf 4178178) (.leaf 4178179)))))) (.node (.node (.node (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 4112386) (.leaf 4177922))) (.node (.node (.leaf 4112432) (.leaf 4177968)) (.node (.leaf 4112434) (.leaf 4177970)))) (.node (.node (.node (.leaf 4177920) (.leaf 4178176)) (.node (.leaf 4177922) (.leaf 4178178))) (.node (.node (.leaf 4177968) (.leaf 4178224)) (.node (.leaf 4177970) (.leaf 4178226))))) (.node (.node (.node (.node (.leaf 4112640) (.leaf 4178176)) (.node (.leaf 4112642) (.leaf 4178178))) (.node (.node (.leaf 4112688) (.leaf 4178224)) (.node (.leaf 4112690) (.leaf 4178226)))) (.node (.node (.node (.leaf 4178176) (.leaf 4178192)) (.node (.leaf 4178178) (.leaf 4178194))) (.node (.node (.leaf 4178224) (.leaf 4178225)) (.node (.leaf 4178226) (.leaf 4178227)))))))
def blk_11 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096000) (.leaf 4161536)) (.node (.leaf 4112384) (.leaf 4177920))) (.node (.node (.leaf 4112448) (.leaf 4177984)) (.node (.leaf 4112384) (.leaf 4177920)))) (.node (.node (.node (.leaf 4161536) (.leaf 4161792)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4177984) (.leaf 4178240)) (.node (.leaf 4177920) (.leaf 4178176))))) (.node (.node (.node (.node (.leaf 4096256) (.leaf 4161792)) (.node (.leaf 4112640) (.leaf 4178176))) (.node (.node (.leaf 4112704) (.leaf 4178240)) (.node (.leaf 4112640) (.leaf 4178176)))) (.node (.node (.node (.leaf 4161792) (.leaf 4178176)) (.node (.leaf 4178176) (.leaf 4177920))) (.node (.node (.leaf 4178240) (.leaf 4178241)) (.node (.leaf 4178176) (.leaf 4178177)))))) (.node (.node (.node (.node (.node (.leaf 4112448) (.leaf 4177984)) (.node (.leaf 4112384) (.leaf 4177920))) (.node (.node (.leaf 4112496) (.leaf 4178032)) (.node (.leaf 4112432) (.leaf 4177968)))) (.node (.node (.node (.leaf 4177984) (.leaf 4178240)) (.node (.leaf 4177920) (.leaf 4178176))) (.node (.node (.leaf 4178032) (.leaf 4178288)) (.node (.leaf 4177968) (.leaf 4178224))))) (.node (.node (.node (.node (.leaf 4112704) (.leaf 4178240)) (.node (.leaf 4112640) (.leaf 4178176))) (.node (.node (.leaf 4112752) (.leaf 4178288)) (.node (.leaf 4112688) (.leaf 4178224)))) (.node (.node (.node (.leaf 4178240) (.leaf 4178256)) (.node (.leaf 4178176) (.leaf 4178192))) (.node (.node (.leaf 4178288) (.leaf 4178289)) (.node (.leaf 4178224) (.leaf 4178225)))))))
def blk_12 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4128768) (.leaf 4128772)) (.node (.leaf 4128896) (.leaf 4128900))) (.node (.node (.leaf 4177920) (.leaf 4177924)) (.node (.leaf 4178048) (.leaf 4178052)))) (.node (.node (.node (.leaf 4128896) (.leaf 4128900)) (.node (.leaf 4128904) (.leaf 4128908))) (.node (.node (.leaf 4178048) (.leaf 4178052)) (.node (.leaf 4178056) (.leaf 4178060))))) (.node (.node (.node (.node (.leaf 4161536) (.leaf 4161540)) (.node (.leaf 4161664) (.leaf 4161668))) (.node (.node (.leaf 4177921) (.leaf 4177925)) (.node (.leaf 4178049) (.leaf 4178053)))) (.node (.node (.node (.leaf 4161664) (.leaf 4161668)) (.node (.leaf 4161672) (.leaf 4161676))) (.node (.node (.leaf 4178049) (.leaf 4178053)) (.node (.leaf 4178057) (.leaf 4178061)))))) (.node (.node (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4161536) (.leaf 4128768))) (.node (.node (.leaf 3915808) (.leaf 3915776)) (.node (.leaf 4177952) (.leaf 4177920)))) (.node (.node (.node (.leaf 4178048) (.leaf 4161664)) (.node (.leaf 4161664) (.leaf 4128896))) (.node (.node (.leaf 3915776) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4178048))))) (.node (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 4177952) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4177921)))) (.node (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4169856) (.leaf 4161664))) (.node (.node (.leaf 4177920) (.leaf 4177921)) (.node (.leaf 4178048) (.leaf 4178049)))))))
def blk_13 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4136960) (.leaf 4128768)) (.node (.leaf 4137088) (.leaf 4128896))) (.node (.node (.leaf 4161536) (.leaf 4177920)) (.node (.leaf 4161664) (.leaf 4178048)))) (.node (.node (.node (.leaf 4137088) (.leaf 4128896)) (.node (.leaf 4137096) (.leaf 4128904))) (.node (.node (.leaf 4161664) (.leaf 4178048)) (.node (.leaf 4161672) (.leaf 4178056))))) (.node (.node (.node (.node (.leaf 4169728) (.leaf 4161536)) (.node (.leaf 4169856) (.leaf 4161664))) (.node (.node (.leaf 4177920) (.leaf 4177921)) (.node (.leaf 4178048) (.leaf 4178049)))) (.node (.node (.node (.leaf 4169856) (.leaf 4161664)) (.node (.leaf 4169864) (.leaf 4161672))) (.node (.node (.leaf 4178048) (.leaf 4178049)) (.node (.leaf 4178056) (.leaf 4178057)))))) (.node (.node (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 4177952) (.leaf 4177920)) (.node (.leaf 4161568) (.leaf 4161536)))) (.node (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4169856) (.leaf 4161664))) (.node (.node (.leaf 4177920) (.leaf 4177984)) (.node (.leaf 4161536) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4186176) (.leaf 4177984)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4178016) (.leaf 4177984)) (.node (.leaf 4177952) (.leaf 4177920)))) (.node (.node (.node (.leaf 4186304) (.leaf 4178112)) (.node (.leaf 4186240) (.leaf 4178048))) (.node (.node (.leaf 4177984) (.leaf 4177985)) (.node (.leaf 4177920) (.leaf 4177921)))))))
def blk_14 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4177920) (.leaf 4177924)) (.node (.leaf 4178048) (.leaf 4178052))) (.node (.node (.leaf 4178304) (.leaf 4178308)) (.node (.leaf 4178306) (.leaf 4178310)))) (.node (.node (.node (.leaf 4178048) (.leaf 4178052)) (.node (.leaf 4178056) (.leaf 4178060))) (.node (.node (.leaf 4178312) (.leaf 4178316)) (.node (.leaf 4178314) (.leaf 4178318))))) (.node (.node (.node (.node (.leaf 4178176) (.leaf 4178180)) (.node (.leaf 4178304) (.leaf 4178308))) (.node (.node (.leaf 4178305) (.leaf 4178309)) (.node (.leaf 4178307) (.leaf 4178311)))) (.node (.node (.node (.leaf 4178304) (.leaf 4178308)) (.node (.leaf 4178312) (.leaf 4178316))) (.node (.node (.leaf 4178313) (.leaf 4178317)) (.node (.leaf 4178315) (.leaf 4178319)))))) (.node (.node (.node (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4177920) (.leaf 4178176)) (.node (.leaf 4177922) (.leaf 4178178)))) (.node (.node (.node (.leaf 4190336) (.leaf 4186240)) (.node (.leaf 4186240) (.leaf 4178048))) (.node (.node (.leaf 4178048) (.leaf 4178304)) (.node (.leaf 4178050) (.leaf 4178306))))) (.node (.node (.node (.node (.leaf 4190464) (.leaf 4186368)) (.node (.leaf 4186368) (.leaf 4178176))) (.node (.node (.leaf 4178176) (.leaf 4178177)) (.node (.leaf 4178178) (.leaf 4178179)))) (.node (.node (.node (.leaf 4190592) (.leaf 4186496)) (.node (.leaf 4186496) (.leaf 4178304))) (.node (.node (.leaf 4178304) (.leaf 4178305)) (.node (.leaf 4178306) (.leaf 4178307)))))))
def blk_15 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4186240) (.leaf 4178048))) (.node (.node (.leaf 4178176) (.leaf 4178304)) (.node (.leaf 4178304) (.leaf 4178308)))) (.node (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4186248) (.leaf 4178056))) (.node (.node (.leaf 4178304) (.leaf 4178312)) (.node (.leaf 4178312) (.leaf 4178316))))) (.node (.node (.node (.node (.leaf 4186368) (.leaf 4178176)) (.node (.leaf 4186496) (.leaf 4178304))) (.node (.node (.leaf 4178304) (.leaf 4178305)) (.node (.leaf 4178305) (.leaf 4178309)))) (.node (.node (.node (.leaf 4186496) (.leaf 4178304)) (.node (.leaf 4186504) (.leaf 4178312))) (.node (.node (.leaf 4178312) (.leaf 4178313)) (.node (.leaf 4178313) (.leaf 4178317)))))) (.node (.node (.node (.node (.node (.leaf 4190272) (.leaf 4186176)) (.node (.leaf 4190208) (.leaf 4186112))) (.node (.node (.leaf 4177984) (.leaf 4178240)) (.node (.leaf 4177920) (.leaf 4178176)))) (.node (.node (.node (.leaf 4190400) (.leaf 4186304)) (.node (.leaf 4190336) (.leaf 4186240))) (.node (.node (.leaf 4178112) (.leaf 4178368)) (.node (.leaf 4178048) (.leaf 4178304))))) (.node (.node (.node (.node (.leaf 4190528) (.leaf 4186432)) (.node (.leaf 4190464) (.leaf 4186368))) (.node (.node (.leaf 4178240) (.leaf 4178241)) (.node (.leaf 4178176) (.leaf 4178177)))) (.node (.node (.node (.leaf 4190656) (.leaf 4186560)) (.node (.leaf 4190592) (.leaf 4186496))) (.node (.node (.leaf 4178368) (.leaf 4178369)) (.node (.leaf 4178304) (.leaf 4178305)))))))
def blk_16 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 524288) (.leaf 0)) (.node (.leaf 786432) (.leaf 524288))) (.node (.node (.leaf 573440) (.leaf 49152)) (.node (.leaf 835584) (.leaf 573440)))) (.node (.node (.node (.leaf 655360) (.leaf 131072)) (.node (.leaf 917504) (.leaf 655360))) (.node (.node (.leaf 704512) (.leaf 180224)) (.node (.leaf 966656) (.leaf 704512))))) (.node (.node (.node (.node (.leaf 655360) (.leaf 131072)) (.node (.leaf 917504) (.leaf 655360))) (.node (.node (.leaf 704512) (.leaf 180224)) (.node (.leaf 966656) (.leaf 704512)))) (.node (.node (.node (.leaf 720896) (.leaf 196608)) (.node (.leaf 983040) (.leaf 720896))) (.node (.node (.leaf 770048) (.leaf 245760)) (.node (.leaf 1032192) (.leaf 770048)))))) (.node (.node (.node (.node (.node (.leaf 573440) (.leaf 49152)) (.node (.leaf 835584) (.leaf 573440))) (.node (.node (.leaf 573488) (.leaf 49200)) (.node (.leaf 835632) (.leaf 573488)))) (.node (.node (.node (.leaf 704512) (.leaf 180224)) (.node (.leaf 966656) (.leaf 704512))) (.node (.node (.leaf 704560) (.leaf 180272)) (.node (.leaf 966704) (.leaf 704560))))) (.node (.node (.node (.node (.leaf 704512) (.leaf 180224)) (.node (.leaf 966656) (.leaf 704512))) (.node (.node (.leaf 704560) (.leaf 180272)) (.node (.leaf 966704) (.leaf 704560)))) (.node (.node (.node (.leaf 770048) (.leaf 245760)) (.node (.leaf 1032192) (.leaf 770048))) (.node (.node (.leaf 770096) (.leaf 245808)) (.node (.leaf 1032240) (.leaf 770096)))))))
def blk_17 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 655360) (.leaf 131072)) (.node (.leaf 917504) (.leaf 655360))) (.node (.node (.leaf 704512) (.leaf 180224)) (.node (.leaf 966656) (.leaf 704512)))) (.node (.node (.node (.leaf 720896) (.leaf 196608)) (.node (.leaf 983040) (.leaf 720896))) (.node (.node (.leaf 770048) (.leaf 245760)) (.node (.leaf 1032192) (.leaf 770048))))) (.node (.node (.node (.node (.leaf 688128) (.leaf 163840)) (.node (.leaf 950272) (.leaf 688128))) (.node (.node (.leaf 704576) (.leaf 180288)) (.node (.leaf 704512) (.leaf 180224)))) (.node (.node (.node (.leaf 753664) (.leaf 229376)) (.node (.leaf 1015808) (.leaf 753664))) (.node (.node (.leaf 770112) (.leaf 245824)) (.node (.leaf 770048) (.leaf 245760)))))) (.node (.node (.node (.node (.node (.leaf 704512) (.leaf 180224)) (.node (.leaf 966656) (.leaf 704512))) (.node (.node (.leaf 704560) (.leaf 180272)) (.node (.leaf 966704) (.leaf 704560)))) (.node (.node (.node (.leaf 770048) (.leaf 245760)) (.node (.leaf 1032192) (.leaf 770048))) (.node (.node (.leaf 770096) (.leaf 245808)) (.node (.leaf 1032240) (.leaf 770096))))) (.node (.node (.node (.node (.leaf 704576) (.leaf 180288)) (.node (.leaf 704512) (.leaf 180224))) (.node (.node (.leaf 704624) (.leaf 180336)) (.node (.leaf 704560) (.leaf 180272)))) (.node (.node (.node (.leaf 770112) (.leaf 245824)) (.node (.leaf 770048) (.leaf 245760))) (.node (.node (.leaf 770160) (.leaf 245872)) (.node (.leaf 770096) (.leaf 245808)))))))
def blk_18 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 819200) (.leaf 786432)) (.node (.leaf 835584) (.leaf 819200))) (.node (.node (.leaf 836096) (.leaf 835584)) (.node (.leaf 836098) (.leaf 835586)))) (.node (.node (.node (.leaf 950272) (.leaf 917504)) (.node (.leaf 966656) (.leaf 950272))) (.node (.node (.leaf 967168) (.leaf 966656)) (.node (.leaf 967170) (.leaf 966658))))) (.node (.node (.node (.node (.leaf 950272) (.leaf 917504)) (.node (.leaf 966656) (.leaf 950272))) (.node (.node (.leaf 967168) (.leaf 966656)) (.node (.leaf 967170) (.leaf 966658)))) (.node (.node (.node (.leaf 1015808) (.leaf 983040)) (.node (.leaf 1032192) (.leaf 1015808))) (.node (.node (.leaf 1032704) (.leaf 1032192)) (.node (.leaf 1032706) (.leaf 1032194)))))) (.node (.node (.node (.node (.node (.leaf 836096) (.leaf 835584)) (.node (.leaf 836098) (.leaf 835586))) (.node (.node (.leaf 836144) (.leaf 835632)) (.node (.leaf 836146) (.leaf 835634)))) (.node (.node (.node (.leaf 967168) (.leaf 966656)) (.node (.leaf 967170) (.leaf 966658))) (.node (.node (.leaf 967216) (.leaf 966704)) (.node (.leaf 967218) (.leaf 966706))))) (.node (.node (.node (.node (.leaf 967168) (.leaf 966656)) (.node (.leaf 967170) (.leaf 966658))) (.node (.node (.leaf 967216) (.leaf 966704)) (.node (.leaf 967218) (.leaf 966706)))) (.node (.node (.node (.leaf 1032704) (.leaf 1032192)) (.node (.leaf 1032706) (.leaf 1032194))) (.node (.node (.leaf 1032752) (.leaf 1032240)) (.node (.leaf 1032754) (.leaf 1032242)))))))
def blk_19 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 950272) (.leaf 917504)) (.node (.leaf 966656) (.leaf 950272))) (.node (.node (.leaf 967168) (.leaf 966656)) (.node (.leaf 836096) (.leaf 835584)))) (.node (.node (.node (.leaf 1015808) (.leaf 983040)) (.node (.leaf 1032192) (.leaf 1015808))) (.node (.node (.leaf 1032704) (.leaf 1032192)) (.node (.leaf 967168) (.leaf 966656))))) (.node (.node (.node (.node (.leaf 966656) (.leaf 950272)) (.node (.leaf 1032192) (.leaf 1015808))) (.node (.node (.leaf 967232) (.leaf 966720)) (.node (.leaf 967168) (.leaf 966656)))) (.node (.node (.node (.leaf 1032192) (.leaf 1015808)) (.node (.leaf 2080768) (.leaf 2064384))) (.node (.node (.leaf 1032768) (.leaf 1032256)) (.node (.leaf 1032704) (.leaf 1032192)))))) (.node (.node (.node (.node (.node (.leaf 967168) (.leaf 966656)) (.node (.leaf 836096) (.leaf 835584))) (.node (.node (.leaf 967216) (.leaf 966704)) (.node (.leaf 836144) (.leaf 835632)))) (.node (.node (.node (.leaf 1032704) (.leaf 1032192)) (.node (.leaf 967168) (.leaf 966656))) (.node (.node (.leaf 1032752) (.leaf 1032240)) (.node (.leaf 967216) (.leaf 966704))))) (.node (.node (.node (.node (.leaf 967232) (.leaf 966720)) (.node (.leaf 967168) (.leaf 966656))) (.node (.node (.leaf 967280) (.leaf 966768)) (.node (.leaf 967216) (.leaf 966704)))) (.node (.node (.node (.leaf 1032768) (.leaf 1032256)) (.node (.leaf 1032704) (.leaf 1032192))) (.node (.node (.leaf 1032816) (.leaf 1032304)) (.node (.leaf 1032752) (.leaf 1032240)))))))
def blk_20 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3735552) (.leaf 3211264)) (.node (.leaf 3997696) (.leaf 3735552))) (.node (.node (.leaf 3784704) (.leaf 3260416)) (.node (.leaf 4046848) (.leaf 3784704)))) (.node (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776))))) (.node (.node (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776)))) (.node (.node (.node (.leaf 3899392) (.leaf 3375104)) (.node (.leaf 4161536) (.leaf 3899392))) (.node (.node (.leaf 3391488) (.leaf 3391492)) (.node (.leaf 3915776) (.leaf 3915780)))))) (.node (.node (.node (.node (.node (.leaf 3784704) (.leaf 3260416)) (.node (.leaf 4046848) (.leaf 3784704))) (.node (.node (.leaf 2736160) (.leaf 2211872)) (.node (.leaf 2998304) (.leaf 2736160)))) (.node (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776))) (.node (.node (.leaf 2867232) (.leaf 2342944)) (.node (.leaf 3129376) (.leaf 2867232))))) (.node (.node (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776))) (.node (.node (.leaf 2867232) (.leaf 2342944)) (.node (.leaf 3129376) (.leaf 2867232)))) (.node (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4161536) (.leaf 3899392))) (.node (.node (.leaf 2867200) (.leaf 2342912)) (.node (.leaf 3129344) (.leaf 2867200)))))))
def blk_21 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776)))) (.node (.node (.node (.leaf 4128768) (.leaf 3866624)) (.node (.leaf 4136960) (.leaf 4128768))) (.node (.node (.leaf 3899392) (.leaf 3375104)) (.node (.leaf 4161536) (.leaf 3899392))))) (.node (.node (.node (.node (.leaf 3899392) (.leaf 3375104)) (.node (.leaf 4161536) (.leaf 3899392))) (.node (.node (.leaf 3915840) (.leaf 3391552)) (.node (.leaf 3915776) (.leaf 3391488)))) (.node (.node (.node (.leaf 4161536) (.leaf 3899392)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 3899392) (.leaf 3915776)))))) (.node (.node (.node (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776))) (.node (.node (.leaf 2867232) (.leaf 2342944)) (.node (.leaf 3129376) (.leaf 2867232)))) (.node (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4161536) (.leaf 3899392))) (.node (.node (.leaf 2867200) (.leaf 2342912)) (.node (.leaf 3129344) (.leaf 2867200))))) (.node (.node (.node (.node (.leaf 3915840) (.leaf 3391552)) (.node (.leaf 3915776) (.leaf 3391488))) (.node (.node (.leaf 2867296) (.leaf 2343008)) (.node (.leaf 2867232) (.leaf 2342944)))) (.node (.node (.node (.leaf 4177984) (.leaf 3915840)) (.node (.leaf 4177920) (.leaf 3915776))) (.node (.node (.leaf 2867264) (.leaf 2342976)) (.node (.leaf 2867200) (.leaf 2342912)))))))
def blk_22 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4030464) (.leaf 3997696)) (.node (.leaf 4046848) (.leaf 4030464))) (.node (.node (.leaf 2998272) (.leaf 4046848)) (.node (.leaf 2998274) (.leaf 4046850)))) (.node (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 3129344) (.leaf 4177920)) (.node (.leaf 3129346) (.leaf 4177922))))) (.node (.node (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 3129344) (.leaf 4177920)) (.node (.leaf 3129346) (.leaf 4177922)))) (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4177920) (.leaf 4177924)) (.node (.leaf 4177922) (.leaf 4177926)))))) (.node (.node (.node (.node (.node (.leaf 4047360) (.leaf 4046848)) (.node (.leaf 4047362) (.leaf 4046850))) (.node (.node (.leaf 2998816) (.leaf 2998304)) (.node (.leaf 2998818) (.leaf 2998306)))) (.node (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4178434) (.leaf 4177922))) (.node (.node (.leaf 3129888) (.leaf 3129376)) (.node (.leaf 3129890) (.leaf 3129378))))) (.node (.node (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4178434) (.leaf 4177922))) (.node (.node (.leaf 3129888) (.leaf 3129376)) (.node (.leaf 3129890) (.leaf 3129378)))) (.node (.node (.node (.leaf 4186624) (.leaf 4186112)) (.node (.leaf 4178432) (.leaf 4177920))) (.node (.node (.leaf 3129856) (.leaf 3129344)) (.node (.leaf 3129858) (.leaf 3129346)))))))
def blk_23 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 3129344) (.leaf 4177920)) (.node (.leaf 2998272) (.leaf 4046848)))) (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 3129344) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4178048) (.leaf 4177920))) (.node (.node (.leaf 3129408) (.leaf 4177984)) (.node (.leaf 3129344) (.leaf 4177920)))) (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4186240) (.leaf 4178048))) (.node (.node (.leaf 3129344) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4177924)))))) (.node (.node (.node (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4047360) (.leaf 4046848))) (.node (.node (.leaf 3129888) (.leaf 3129376)) (.node (.leaf 2998816) (.leaf 2998304)))) (.node (.node (.node (.leaf 4186624) (.leaf 4186112)) (.node (.leaf 4178432) (.leaf 4177920))) (.node (.node (.leaf 3129856) (.leaf 3129344)) (.node (.leaf 3129888) (.leaf 3129376))))) (.node (.node (.node (.node (.leaf 4178496) (.leaf 4177984)) (.node (.leaf 4178432) (.leaf 4177920))) (.node (.node (.leaf 3129952) (.leaf 3129440)) (.node (.leaf 3129888) (.leaf 3129376)))) (.node (.node (.node (.leaf 4186688) (.leaf 4186176)) (.node (.leaf 4186624) (.leaf 4186112))) (.node (.node (.leaf 3129920) (.leaf 3129408)) (.node (.leaf 3129856) (.leaf 3129344)))))))
def blk_24 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3801088) (.leaf 3670016)) (.node (.leaf 4063232) (.leaf 3932160))) (.node (.node (.leaf 3850240) (.leaf 3719168)) (.node (.leaf 4112384) (.leaf 3981312)))) (.node (.node (.node (.leaf 4063232) (.leaf 3801088)) (.node (.leaf 4128768) (.leaf 4063232))) (.node (.node (.leaf 4112384) (.leaf 3850240)) (.node (.leaf 4177920) (.leaf 4112384))))) (.node (.node (.node (.node (.leaf 4063232) (.leaf 3801088)) (.node (.leaf 4096000) (.leaf 4063232))) (.node (.node (.leaf 4112384) (.leaf 3850240)) (.node (.leaf 4112386) (.leaf 4112384)))) (.node (.node (.node (.leaf 4128768) (.leaf 3866624)) (.node (.leaf 4161536) (.leaf 4128768))) (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4177922) (.leaf 4177920)))))) (.node (.node (.node (.node (.node (.leaf 3850240) (.leaf 3719168)) (.node (.leaf 4112384) (.leaf 3981312))) (.node (.node (.leaf 3850288) (.leaf 3719216)) (.node (.leaf 4112432) (.leaf 3981360)))) (.node (.node (.node (.leaf 4112384) (.leaf 3850240)) (.node (.leaf 4177920) (.leaf 4112384))) (.node (.node (.leaf 4112432) (.leaf 3850288)) (.node (.leaf 4177968) (.leaf 4112432))))) (.node (.node (.node (.node (.leaf 4112384) (.leaf 3850240)) (.node (.leaf 4112386) (.leaf 4112384))) (.node (.node (.leaf 4112432) (.leaf 3850288)) (.node (.leaf 4112434) (.leaf 4112432)))) (.node (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4177922) (.leaf 4177920))) (.node (.node (.leaf 4177968) (.leaf 3915824)) (.node (.leaf 4177970) (.leaf 4177968)))))))
def blk_25 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4063232) (.leaf 3801088)) (.node (.leaf 4128768) (.leaf 4063232))) (.node (.node (.leaf 4112384) (.leaf 3850240)) (.node (.leaf 4096000) (.leaf 4112384)))) (.node (.node (.node (.leaf 4128768) (.leaf 3866624)) (.node (.leaf 4136960) (.leaf 4128768))) (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4161536) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4096000) (.leaf 3833856)) (.node (.leaf 4161536) (.leaf 4096000))) (.node (.node (.leaf 4112448) (.leaf 3850304)) (.node (.leaf 4112384) (.leaf 3850240)))) (.node (.node (.node (.leaf 4161536) (.leaf 3899392)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 4177984) (.leaf 3915840)) (.node (.leaf 4177920) (.leaf 3915776)))))) (.node (.node (.node (.node (.node (.leaf 4112384) (.leaf 3850240)) (.node (.leaf 4096000) (.leaf 4112384))) (.node (.node (.leaf 4112432) (.leaf 3850288)) (.node (.leaf 4112416) (.leaf 4112432)))) (.node (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4161536) (.leaf 4177920))) (.node (.node (.leaf 4177968) (.leaf 3915824)) (.node (.leaf 4177952) (.leaf 4177968))))) (.node (.node (.node (.node (.leaf 4112448) (.leaf 3850304)) (.node (.leaf 4112384) (.leaf 3850240))) (.node (.node (.leaf 4112496) (.leaf 3850352)) (.node (.leaf 4112432) (.leaf 3850288)))) (.node (.node (.node (.leaf 4177984) (.leaf 3915840)) (.node (.leaf 4177920) (.leaf 3915776))) (.node (.node (.leaf 4178032) (.leaf 3915888)) (.node (.leaf 4177968) (.leaf 3915824)))))))
def blk_26 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096000) (.leaf 4063232)) (.node (.leaf 4112384) (.leaf 4096000))) (.node (.node (.leaf 4112896) (.leaf 4112384)) (.node (.leaf 4112898) (.leaf 4112386)))) (.node (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4178434) (.leaf 4177922))))) (.node (.node (.node (.node (.leaf 4112384) (.leaf 4096000)) (.node (.leaf 4112640) (.leaf 4096256))) (.node (.node (.leaf 4113152) (.leaf 4112640)) (.node (.leaf 4113154) (.leaf 4112642)))) (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4178176) (.leaf 4161792))) (.node (.node (.leaf 4178688) (.leaf 4178176)) (.node (.leaf 4178690) (.leaf 4178178)))))) (.node (.node (.node (.node (.node (.leaf 4112896) (.leaf 4112384)) (.node (.leaf 4112898) (.leaf 4112386))) (.node (.node (.leaf 4112944) (.leaf 4112432)) (.node (.leaf 4112946) (.leaf 4112434)))) (.node (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4178434) (.leaf 4177922))) (.node (.node (.leaf 4178480) (.leaf 4177968)) (.node (.leaf 4178482) (.leaf 4177970))))) (.node (.node (.node (.node (.leaf 4113152) (.leaf 4112640)) (.node (.leaf 4113154) (.leaf 4112642))) (.node (.node (.leaf 4113200) (.leaf 4112688)) (.node (.leaf 4113202) (.leaf 4112690)))) (.node (.node (.node (.leaf 4178688) (.leaf 4178176)) (.node (.leaf 4178690) (.leaf 4178178))) (.node (.node (.leaf 4178736) (.leaf 4178224)) (.node (.leaf 4178738) (.leaf 4178226)))))))
def blk_27 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4112384) (.leaf 4096000)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4112960) (.leaf 4112448)) (.node (.leaf 4112896) (.leaf 4112384)))) (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4178496) (.leaf 4177984)) (.node (.leaf 4178432) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4112640) (.leaf 4096256)) (.node (.leaf 4178176) (.leaf 4161792))) (.node (.node (.leaf 4113216) (.leaf 4112704)) (.node (.leaf 4113152) (.leaf 4112640)))) (.node (.node (.node (.leaf 4178176) (.leaf 4161792)) (.node (.leaf 4186368) (.leaf 4178176))) (.node (.node (.leaf 4178752) (.leaf 4178240)) (.node (.leaf 4178688) (.leaf 4178176)))))) (.node (.node (.node (.node (.node (.leaf 4112960) (.leaf 4112448)) (.node (.leaf 4112896) (.leaf 4112384))) (.node (.node (.leaf 4113008) (.leaf 4112496)) (.node (.leaf 4112944) (.leaf 4112432)))) (.node (.node (.node (.leaf 4178496) (.leaf 4177984)) (.node (.leaf 4178432) (.leaf 4177920))) (.node (.node (.leaf 4178544) (.leaf 4178032)) (.node (.leaf 4178480) (.leaf 4177968))))) (.node (.node (.node (.node (.leaf 4113216) (.leaf 4112704)) (.node (.leaf 4113152) (.leaf 4112640))) (.node (.node (.leaf 4113264) (.leaf 4112752)) (.node (.leaf 4113200) (.leaf 4112688)))) (.node (.node (.node (.leaf 4178752) (.leaf 4178240)) (.node (.leaf 4178688) (.leaf 4178176))) (.node (.node (.leaf 4178800) (.leaf 4178288)) (.node (.leaf 4178736) (.leaf 4178224)))))))
def blk_28 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4136960) (.leaf 4128768)) (.node (.leaf 4137088) (.leaf 4128896))) (.node (.node (.leaf 4161536) (.leaf 4177920)) (.node (.leaf 4161664) (.leaf 4178048)))) (.node (.node (.node (.leaf 4137088) (.leaf 4128896)) (.node (.leaf 4137096) (.leaf 4128904))) (.node (.node (.leaf 4161664) (.leaf 4178048)) (.node (.leaf 4161672) (.leaf 4178056))))) (.node (.node (.node (.node (.leaf 4169728) (.leaf 4161536)) (.node (.leaf 4169856) (.leaf 4161664))) (.node (.node (.leaf 4177920) (.leaf 4177924)) (.node (.leaf 4178048) (.leaf 4178052)))) (.node (.node (.node (.leaf 4169856) (.leaf 4161664)) (.node (.leaf 4169864) (.leaf 4161672))) (.node (.node (.leaf 4178048) (.leaf 4178052)) (.node (.leaf 4178056) (.leaf 4178060)))))) (.node (.node (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 3915776) (.leaf 3784704)) (.node (.leaf 4177920) (.leaf 4046848)))) (.node (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4169856) (.leaf 4161664))) (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4178048) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4177922) (.leaf 4177920)))) (.node (.node (.node (.leaf 4190336) (.leaf 4186240)) (.node (.leaf 4186240) (.leaf 4178048))) (.node (.node (.leaf 4178048) (.leaf 4177920)) (.node (.leaf 4178050) (.leaf 4178048)))))))
def blk_29 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4141056) (.leaf 4136960)) (.node (.leaf 4141184) (.leaf 4137088))) (.node (.node (.leaf 4128768) (.leaf 4161536)) (.node (.leaf 4128896) (.leaf 4161664)))) (.node (.node (.node (.leaf 4141184) (.leaf 4137088)) (.node (.leaf 4141192) (.leaf 4137096))) (.node (.node (.leaf 4128896) (.leaf 4161664)) (.node (.leaf 4128904) (.leaf 4161672))))) (.node (.node (.node (.node (.leaf 4173824) (.leaf 4169728)) (.node (.leaf 4173952) (.leaf 4169856))) (.node (.node (.leaf 4161536) (.leaf 4177920)) (.node (.leaf 4161664) (.leaf 4178048)))) (.node (.node (.node (.leaf 4173952) (.leaf 4169856)) (.node (.leaf 4173960) (.leaf 4169864))) (.node (.node (.leaf 4161664) (.leaf 4178048)) (.node (.leaf 4161672) (.leaf 4178056)))))) (.node (.node (.node (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4173824) (.leaf 4169728))) (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4161536) (.leaf 4177920)))) (.node (.node (.node (.leaf 4190336) (.leaf 4186240)) (.node (.leaf 4173952) (.leaf 4169856))) (.node (.node (.leaf 4178048) (.leaf 4177920)) (.node (.leaf 4161664) (.leaf 4161536))))) (.node (.node (.node (.node (.leaf 4190272) (.leaf 4186176)) (.node (.leaf 4190208) (.leaf 4186112))) (.node (.node (.leaf 4177984) (.leaf 3915840)) (.node (.leaf 4177920) (.leaf 3915776)))) (.node (.node (.node (.leaf 4190400) (.leaf 4186304)) (.node (.leaf 4190336) (.leaf 4186240))) (.node (.node (.leaf 4178112) (.leaf 4177984)) (.node (.leaf 4178048) (.leaf 4177920)))))))
def blk_30 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4186240) (.leaf 4178048))) (.node (.node (.leaf 4178048) (.leaf 4178304)) (.node (.leaf 4178050) (.leaf 4178306)))) (.node (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4186248) (.leaf 4178056))) (.node (.node (.leaf 4178056) (.leaf 4178312)) (.node (.leaf 4178058) (.leaf 4178314))))) (.node (.node (.node (.node (.leaf 4186368) (.leaf 4178176)) (.node (.leaf 4186496) (.leaf 4178304))) (.node (.node (.leaf 4178304) (.leaf 4178308)) (.node (.leaf 4178306) (.leaf 4178310)))) (.node (.node (.node (.leaf 4186496) (.leaf 4178304)) (.node (.leaf 4186504) (.leaf 4178312))) (.node (.node (.leaf 4178312) (.leaf 4178316)) (.node (.leaf 4178314) (.leaf 4178318)))))) (.node (.node (.node (.node (.node (.leaf 4190720) (.leaf 4190208)) (.node (.leaf 4186624) (.leaf 4186112))) (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4178434) (.leaf 4177922)))) (.node (.node (.node (.leaf 4190848) (.leaf 4190336)) (.node (.leaf 4186752) (.leaf 4186240))) (.node (.node (.leaf 4178560) (.leaf 4178048)) (.node (.leaf 4178562) (.leaf 4178050))))) (.node (.node (.node (.node (.leaf 4190976) (.leaf 4190464)) (.node (.leaf 4186880) (.leaf 4186368))) (.node (.node (.leaf 4178688) (.leaf 4178176)) (.node (.leaf 4178690) (.leaf 4178178)))) (.node (.node (.node (.leaf 4191104) (.leaf 4190592)) (.node (.leaf 4187008) (.leaf 4186496))) (.node (.node (.leaf 4178816) (.leaf 4178304)) (.node (.leaf 4178818) (.leaf 4178306)))))))
def blk_31 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4190336) (.leaf 4186240))) (.node (.node (.leaf 4177920) (.leaf 4178176)) (.node (.leaf 4178048) (.leaf 4178304)))) (.node (.node (.node (.leaf 4190336) (.leaf 4186240)) (.node (.leaf 4190344) (.leaf 4186248))) (.node (.node (.leaf 4178048) (.leaf 4178304)) (.node (.leaf 4178056) (.leaf 4178312))))) (.node (.node (.node (.node (.leaf 4190464) (.leaf 4186368)) (.node (.leaf 4190592) (.leaf 4186496))) (.node (.node (.leaf 4178176) (.leaf 4178304)) (.node (.leaf 4178304) (.leaf 4178308)))) (.node (.node (.node (.leaf 4190592) (.leaf 4186496)) (.node (.leaf 4190600) (.leaf 4186504))) (.node (.node (.leaf 4178304) (.leaf 4178312)) (.node (.leaf 4178312) (.leaf 4178316)))))) (.node (.node (.node (.node (.node (.leaf 4190784) (.leaf 4190272)) (.node (.leaf 4190720) (.leaf 4190208))) (.node (.node (.leaf 4178496) (.leaf 4177984)) (.node (.leaf 4178432) (.leaf 4177920)))) (.node (.node (.node (.leaf 4190912) (.leaf 4190400)) (.node (.leaf 4190848) (.leaf 4190336))) (.node (.node (.leaf 4178624) (.leaf 4178112)) (.node (.leaf 4178560) (.leaf 4178048))))) (.node (.node (.node (.node (.leaf 4191040) (.leaf 4190528)) (.node (.leaf 4190976) (.leaf 4190464))) (.node (.node (.leaf 4178752) (.leaf 4178240)) (.node (.leaf 4178688) (.leaf 4178176)))) (.node (.node (.node (.leaf 4191168) (.leaf 4190656)) (.node (.leaf 4191104) (.leaf 4190592))) (.node (.node (.leaf 4178880) (.leaf 4178368)) (.node (.leaf 4178816) (.leaf 4178304)))))))
def blk_32 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3145728) (.leaf 3211264)) (.node (.leaf 3670016) (.leaf 3735552))) (.node (.node (.leaf 3194880) (.leaf 3260416)) (.node (.leaf 3719168) (.leaf 3784704)))) (.node (.node (.node (.leaf 3276800) (.leaf 3342336)) (.node (.leaf 3801088) (.leaf 3866624))) (.node (.node (.leaf 3325952) (.leaf 3391488)) (.node (.leaf 3850240) (.leaf 3915776))))) (.node (.node (.node (.node (.leaf 3276800) (.leaf 3342336)) (.node (.leaf 3801088) (.leaf 3866624))) (.node (.node (.leaf 3325952) (.leaf 3391488)) (.node (.leaf 3850240) (.leaf 3915776)))) (.node (.node (.node (.leaf 3342336) (.leaf 3375104)) (.node (.leaf 3866624) (.leaf 3899392))) (.node (.node (.leaf 3391488) (.leaf 2342912)) (.node (.leaf 3915776) (.leaf 2867200)))))) (.node (.node (.node (.node (.node (.leaf 3194880) (.leaf 3260416)) (.node (.leaf 3719168) (.leaf 3784704))) (.node (.node (.leaf 3194928) (.leaf 3260464)) (.node (.leaf 3719216) (.leaf 3784752)))) (.node (.node (.node (.leaf 3325952) (.leaf 3391488)) (.node (.leaf 3850240) (.leaf 3915776))) (.node (.node (.leaf 3326000) (.leaf 3391536)) (.node (.leaf 3850288) (.leaf 3915824))))) (.node (.node (.node (.node (.leaf 3325952) (.leaf 3391488)) (.node (.leaf 3850240) (.leaf 3915776))) (.node (.node (.leaf 3326000) (.leaf 3391536)) (.node (.leaf 3850288) (.leaf 3915824)))) (.node (.node (.node (.leaf 3391488) (.leaf 2342912)) (.node (.leaf 3915776) (.leaf 2867200))) (.node (.node (.leaf 3391536) (.leaf 2342960)) (.node (.leaf 3915824) (.leaf 2867248)))))))
def blk_33 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3276800) (.leaf 3342336)) (.node (.leaf 3801088) (.leaf 3866624))) (.node (.node (.leaf 3325952) (.leaf 3391488)) (.node (.leaf 3850240) (.leaf 3915776)))) (.node (.node (.node (.leaf 3342336) (.leaf 2293760)) (.node (.leaf 3866624) (.leaf 3342336))) (.node (.node (.leaf 3391488) (.leaf 2342912)) (.node (.leaf 3915776) (.leaf 3391488))))) (.node (.node (.node (.node (.leaf 3309568) (.leaf 3375104)) (.node (.leaf 3833856) (.leaf 3899392))) (.node (.node (.leaf 3326016) (.leaf 3391552)) (.node (.leaf 3325952) (.leaf 3391488)))) (.node (.node (.node (.leaf 3375104) (.leaf 2326528)) (.node (.leaf 3899392) (.leaf 3375104))) (.node (.node (.leaf 3391552) (.leaf 2342976)) (.node (.leaf 3391488) (.leaf 2342912)))))) (.node (.node (.node (.node (.node (.leaf 3325952) (.leaf 3391488)) (.node (.leaf 3850240) (.leaf 3915776))) (.node (.node (.leaf 3326000) (.leaf 3391536)) (.node (.leaf 3850288) (.leaf 3915824)))) (.node (.node (.node (.leaf 3391488) (.leaf 2342912)) (.node (.leaf 3915776) (.leaf 3391488))) (.node (.node (.leaf 3391536) (.leaf 2342960)) (.node (.leaf 3915824) (.leaf 3391536))))) (.node (.node (.node (.node (.leaf 3326016) (.leaf 3391552)) (.node (.leaf 3325952) (.leaf 3391488))) (.node (.node (.leaf 3326064) (.leaf 3391600)) (.node (.leaf 3326000) (.leaf 3391536)))) (.node (.node (.node (.leaf 3391552) (.leaf 2342976)) (.node (.leaf 3391488) (.leaf 2342912))) (.node (.node (.leaf 3391600) (.leaf 2343024)) (.node (.leaf 3391536) (.leaf 2342960)))))))
def blk_34 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3932160) (.leaf 3997696)) (.node (.leaf 3964928) (.leaf 4030464))) (.node (.node (.leaf 3981312) (.leaf 4046848)) (.node (.leaf 2932736) (.leaf 2998272)))) (.node (.node (.node (.leaf 4063232) (.leaf 4128768)) (.node (.leaf 4096000) (.leaf 4161536))) (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 3063808) (.leaf 3129344))))) (.node (.node (.node (.node (.leaf 4063232) (.leaf 4128768)) (.node (.leaf 4096000) (.leaf 4161536))) (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 3063808) (.leaf 3129344)))) (.node (.node (.node (.leaf 4128768) (.leaf 4161536)) (.node (.leaf 4161536) (.leaf 4177920))) (.node (.node (.leaf 4177920) (.leaf 3129344)) (.node (.leaf 3129344) (.leaf 1032192)))))) (.node (.node (.node (.node (.node (.leaf 3981312) (.leaf 4046848)) (.node (.leaf 2932736) (.leaf 2998272))) (.node (.node (.leaf 3981360) (.leaf 4046896)) (.node (.leaf 2932784) (.leaf 2998320)))) (.node (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 3063808) (.leaf 3129344))) (.node (.node (.leaf 4112432) (.leaf 4177968)) (.node (.leaf 3063856) (.leaf 3129392))))) (.node (.node (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 3063808) (.leaf 3129344))) (.node (.node (.leaf 4112432) (.leaf 4177968)) (.node (.leaf 3063856) (.leaf 3129392)))) (.node (.node (.node (.leaf 4177920) (.leaf 3129344)) (.node (.leaf 3129344) (.leaf 1032192))) (.node (.node (.leaf 4177968) (.leaf 3129392)) (.node (.leaf 3129392) (.leaf 1032240)))))))
def blk_35 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4063232) (.leaf 4128768)) (.node (.leaf 4096000) (.leaf 4161536))) (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 3981312) (.leaf 4046848)))) (.node (.node (.node (.leaf 4128768) (.leaf 3080192)) (.node (.leaf 4161536) (.leaf 4128768))) (.node (.node (.leaf 4177920) (.leaf 3129344)) (.node (.leaf 4112384) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4096000) (.leaf 4161536)) (.node (.leaf 4112384) (.leaf 4177920))) (.node (.node (.leaf 4112448) (.leaf 4177984)) (.node (.leaf 4112384) (.leaf 4177920)))) (.node (.node (.node (.leaf 4161536) (.leaf 3112960)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4177984) (.leaf 3129408)) (.node (.leaf 4177920) (.leaf 3129344)))))) (.node (.node (.node (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 3981312) (.leaf 4046848))) (.node (.node (.leaf 4112432) (.leaf 4177968)) (.node (.leaf 3981360) (.leaf 4046896)))) (.node (.node (.node (.leaf 4177920) (.leaf 3129344)) (.node (.leaf 4112384) (.leaf 4177920))) (.node (.node (.leaf 4177968) (.leaf 3129392)) (.node (.leaf 4112432) (.leaf 4177968))))) (.node (.node (.node (.node (.leaf 4112448) (.leaf 4177984)) (.node (.leaf 4112384) (.leaf 4177920))) (.node (.node (.leaf 4112496) (.leaf 4178032)) (.node (.leaf 4112432) (.leaf 4177968)))) (.node (.node (.node (.leaf 4177984) (.leaf 3129408)) (.node (.leaf 4177920) (.leaf 3129344))) (.node (.node (.leaf 4178032) (.leaf 3129456)) (.node (.leaf 4177968) (.leaf 3129392)))))))
def blk_36 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3214336) (.leaf 3214340)) (.node (.leaf 3738624) (.leaf 3738628))) (.node (.node (.leaf 3211264) (.leaf 3211268)) (.node (.leaf 3735552) (.leaf 3735556)))) (.node (.node (.node (.leaf 3345408) (.leaf 3345412)) (.node (.leaf 3869696) (.leaf 3869700))) (.node (.node (.leaf 3342336) (.leaf 3342340)) (.node (.leaf 3866624) (.leaf 3866628))))) (.node (.node (.node (.node (.leaf 3345408) (.leaf 3345412)) (.node (.leaf 3869696) (.leaf 3869700))) (.node (.node (.leaf 3342336) (.leaf 3342340)) (.node (.leaf 3866624) (.leaf 3866628)))) (.node (.node (.node (.leaf 3378176) (.leaf 3378180)) (.node (.leaf 3902464) (.leaf 3902468))) (.node (.node (.leaf 3375104) (.leaf 3375108)) (.node (.leaf 3899392) (.leaf 3899396)))))) (.node (.node (.node (.node (.node (.leaf 3263488) (.leaf 3247104)) (.node (.leaf 3787776) (.leaf 3771392))) (.node (.node (.leaf 3260416) (.leaf 3244032)) (.node (.leaf 3784704) (.leaf 3768320)))) (.node (.node (.node (.leaf 3394560) (.leaf 3378176)) (.node (.leaf 3918848) (.leaf 3902464))) (.node (.node (.leaf 3391488) (.leaf 3375104)) (.node (.leaf 3915776) (.leaf 3899392))))) (.node (.node (.node (.node (.leaf 3394560) (.leaf 3378176)) (.node (.leaf 3918848) (.leaf 3902464))) (.node (.node (.leaf 3391488) (.leaf 3375104)) (.node (.leaf 3915776) (.leaf 3899392)))) (.node (.node (.node (.leaf 3918848) (.leaf 3394560)) (.node (.leaf 3902464) (.leaf 3918848))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 3899392) (.leaf 3915776)))))))
def blk_37 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3345408) (.leaf 3214336)) (.node (.leaf 3869696) (.leaf 3738624))) (.node (.node (.leaf 3342336) (.leaf 3211264)) (.node (.leaf 3866624) (.leaf 3735552)))) (.node (.node (.node (.leaf 3869696) (.leaf 3345408)) (.node (.leaf 4131840) (.leaf 3869696))) (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624))))) (.node (.node (.node (.node (.leaf 3378176) (.leaf 3345408)) (.node (.leaf 3902464) (.leaf 3869696))) (.node (.node (.leaf 3375104) (.leaf 3342336)) (.node (.leaf 3899392) (.leaf 3866624)))) (.node (.node (.node (.leaf 3902464) (.leaf 3378176)) (.node (.leaf 4164608) (.leaf 3902464))) (.node (.node (.leaf 3899392) (.leaf 3375104)) (.node (.leaf 4161536) (.leaf 3899392)))))) (.node (.node (.node (.node (.node (.leaf 3394560) (.leaf 3378176)) (.node (.leaf 3918848) (.leaf 3902464))) (.node (.node (.leaf 3391488) (.leaf 3375104)) (.node (.leaf 3915776) (.leaf 3899392)))) (.node (.node (.node (.leaf 3918848) (.leaf 3394560)) (.node (.leaf 3902464) (.leaf 3378176))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 3899392) (.leaf 3375104))))) (.node (.node (.node (.node (.leaf 3394624) (.leaf 3394560)) (.node (.leaf 3394560) (.leaf 3378176))) (.node (.node (.leaf 3391552) (.leaf 3391488)) (.node (.leaf 3391488) (.leaf 3375104)))) (.node (.node (.node (.leaf 3918912) (.leaf 3394624)) (.node (.leaf 3918848) (.leaf 3394560))) (.node (.node (.leaf 3915840) (.leaf 3391552)) (.node (.leaf 3915776) (.leaf 3391488)))))))
def blk_38 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4000768) (.leaf 4000772)) (.node (.leaf 4033536) (.leaf 4033540))) (.node (.node (.leaf 3997696) (.leaf 3997700)) (.node (.leaf 4030464) (.leaf 4030468)))) (.node (.node (.node (.leaf 4131840) (.leaf 4131844)) (.node (.leaf 4164608) (.leaf 4164612))) (.node (.node (.leaf 4128768) (.leaf 4128772)) (.node (.leaf 4161536) (.leaf 4161540))))) (.node (.node (.node (.node (.leaf 4131840) (.leaf 4131844)) (.node (.leaf 4164608) (.leaf 4164612))) (.node (.node (.leaf 4128768) (.leaf 4128772)) (.node (.leaf 4161536) (.leaf 4161540)))) (.node (.node (.node (.leaf 4164608) (.leaf 4164612)) (.node (.leaf 4180992) (.leaf 4180996))) (.node (.node (.leaf 4161536) (.leaf 4161540)) (.node (.leaf 4177920) (.leaf 4177924)))))) (.node (.node (.node (.node (.node (.leaf 4049920) (.leaf 4033536)) (.node (.leaf 4048896) (.leaf 4032512))) (.node (.node (.leaf 4046848) (.leaf 4030464)) (.node (.leaf 4046880) (.leaf 4046848)))) (.node (.node (.node (.leaf 4180992) (.leaf 4164608)) (.node (.leaf 4179968) (.leaf 4163584))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4177952) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4180992) (.leaf 4164608)) (.node (.leaf 4179968) (.leaf 4163584))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4177952) (.leaf 4177920)))) (.node (.node (.node (.leaf 4189184) (.leaf 4180992)) (.node (.leaf 4180992) (.leaf 4179968))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 3129344)))))))
def blk_39 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4131840) (.leaf 4000768)) (.node (.leaf 4164608) (.leaf 4033536))) (.node (.node (.leaf 4128768) (.leaf 3997696)) (.node (.leaf 4161536) (.leaf 4030464)))) (.node (.node (.node (.leaf 4164608) (.leaf 4131840)) (.node (.leaf 4180992) (.leaf 4164608))) (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))))) (.node (.node (.node (.node (.leaf 4164608) (.leaf 4131840)) (.node (.leaf 4180992) (.leaf 4164608))) (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536)))) (.node (.node (.node (.leaf 4180992) (.leaf 4164608)) (.node (.leaf 4181120) (.leaf 4180992))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4178048) (.leaf 4177920)))))) (.node (.node (.node (.node (.node (.leaf 4180992) (.leaf 4164608)) (.node (.leaf 4179968) (.leaf 4163584))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4177952) (.leaf 4177920)))) (.node (.node (.node (.leaf 4189184) (.leaf 4180992)) (.node (.leaf 4180992) (.leaf 4164608))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4161536))))) (.node (.node (.node (.node (.leaf 4181056) (.leaf 4180992)) (.node (.leaf 4180992) (.leaf 4164608))) (.node (.node (.leaf 4177984) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4161536)))) (.node (.node (.node (.leaf 4189248) (.leaf 4181056)) (.node (.leaf 4189184) (.leaf 4180992))) (.node (.node (.leaf 4186176) (.leaf 4177984)) (.node (.leaf 4186112) (.leaf 4177920)))))))
def blk_40 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4063232) (.leaf 4128768)) (.node (.leaf 4128768) (.leaf 4128772))) (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 4096000) (.leaf 4161536)))) (.node (.node (.node (.leaf 4128768) (.leaf 4128772)) (.node (.leaf 4128896) (.leaf 4128900))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4161536) (.leaf 4128768))))) (.node (.node (.node (.node (.leaf 4096000) (.leaf 4161536)) (.node (.leaf 4161536) (.leaf 4161540))) (.node (.node (.leaf 4120576) (.leaf 4112384)) (.node (.leaf 4112384) (.leaf 4096000)))) (.node (.node (.node (.leaf 4161536) (.leaf 4161540)) (.node (.leaf 4161664) (.leaf 4161668))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4161536)))))) (.node (.node (.node (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 4096000) (.leaf 4161536))) (.node (.node (.leaf 4112432) (.leaf 4177968)) (.node (.leaf 4112416) (.leaf 4177952)))) (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4161536) (.leaf 4128768))) (.node (.node (.leaf 4177968) (.leaf 4177936)) (.node (.leaf 4177952) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4120576) (.leaf 4112384)) (.node (.leaf 4104192) (.leaf 4096000))) (.node (.node (.leaf 4120624) (.leaf 4112432)) (.node (.leaf 4120608) (.leaf 4112416)))) (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 4186160) (.leaf 4177968)) (.node (.leaf 4186144) (.leaf 4177952)))))))
def blk_41 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4071424) (.leaf 4063232)) (.node (.leaf 4136960) (.leaf 4128768))) (.node (.node (.leaf 4120576) (.leaf 4112384)) (.node (.leaf 4104192) (.leaf 4096000)))) (.node (.node (.node (.leaf 4136960) (.leaf 4128768)) (.node (.leaf 4137088) (.leaf 4128896))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536))))) (.node (.node (.node (.node (.leaf 4104192) (.leaf 4096000)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 4120640) (.leaf 4112448)) (.node (.leaf 4120576) (.leaf 4112384)))) (.node (.node (.node (.leaf 4169728) (.leaf 4161536)) (.node (.leaf 4169856) (.leaf 4161664))) (.node (.node (.leaf 4186176) (.leaf 4177984)) (.node (.leaf 4186112) (.leaf 4177920)))))) (.node (.node (.node (.node (.node (.leaf 4120576) (.leaf 4112384)) (.node (.leaf 4104192) (.leaf 4096000))) (.node (.node (.leaf 4120624) (.leaf 4112432)) (.node (.leaf 4120608) (.leaf 4112416)))) (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 4186160) (.leaf 4177968)) (.node (.leaf 4186144) (.leaf 4177952))))) (.node (.node (.node (.node (.leaf 4120640) (.leaf 4112448)) (.node (.leaf 4120576) (.leaf 4112384))) (.node (.node (.leaf 4120688) (.leaf 4112496)) (.node (.leaf 4120624) (.leaf 4112432)))) (.node (.node (.node (.leaf 4186176) (.leaf 4177984)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4186224) (.leaf 4178032)) (.node (.leaf 4186160) (.leaf 4177968)))))))
def blk_42 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4112384) (.leaf 4177920)) (.node (.leaf 4177920) (.leaf 4177924))) (.node (.node (.leaf 4124672) (.leaf 4120576)) (.node (.leaf 4120576) (.leaf 4112384)))) (.node (.node (.node (.leaf 4177920) (.leaf 4177924)) (.node (.leaf 4178048) (.leaf 4178052))) (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4186112) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4112640) (.leaf 4178176)) (.node (.leaf 4178176) (.leaf 4178180))) (.node (.node (.leaf 4124928) (.leaf 4120832)) (.node (.leaf 4120832) (.leaf 4112640)))) (.node (.node (.node (.leaf 4178176) (.leaf 4178180)) (.node (.leaf 4178304) (.leaf 4178308))) (.node (.node (.leaf 4190464) (.leaf 4186368)) (.node (.leaf 4186368) (.leaf 4178176)))))) (.node (.node (.node (.node (.node (.leaf 4124672) (.leaf 4120576)) (.node (.leaf 4120576) (.leaf 4112384))) (.node (.node (.leaf 4124720) (.leaf 4120624)) (.node (.leaf 4120624) (.leaf 4112432)))) (.node (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4190256) (.leaf 4186160)) (.node (.leaf 4186160) (.leaf 4177968))))) (.node (.node (.node (.node (.leaf 4124928) (.leaf 4120832)) (.node (.leaf 4120832) (.leaf 4112640))) (.node (.node (.leaf 4124976) (.leaf 4120880)) (.node (.leaf 4120880) (.leaf 4112688)))) (.node (.node (.node (.leaf 4190464) (.leaf 4186368)) (.node (.leaf 4186368) (.leaf 4178176))) (.node (.node (.leaf 4190512) (.leaf 4186416)) (.node (.leaf 4186416) (.leaf 4178224)))))))
def blk_43 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4120576) (.leaf 4112384)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4124736) (.leaf 4120640)) (.node (.leaf 4124672) (.leaf 4120576)))) (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4186240) (.leaf 4178048))) (.node (.node (.leaf 4190272) (.leaf 4186176)) (.node (.leaf 4190208) (.leaf 4186112))))) (.node (.node (.node (.node (.leaf 4120832) (.leaf 4112640)) (.node (.leaf 4186368) (.leaf 4178176))) (.node (.node (.leaf 4124992) (.leaf 4120896)) (.node (.leaf 4124928) (.leaf 4120832)))) (.node (.node (.node (.leaf 4186368) (.leaf 4178176)) (.node (.leaf 4186496) (.leaf 4178304))) (.node (.node (.leaf 4190528) (.leaf 4186432)) (.node (.leaf 4190464) (.leaf 4186368)))))) (.node (.node (.node (.node (.node (.leaf 4124736) (.leaf 4120640)) (.node (.leaf 4124672) (.leaf 4120576))) (.node (.node (.leaf 4124784) (.leaf 4120688)) (.node (.leaf 4124720) (.leaf 4120624)))) (.node (.node (.node (.leaf 4190272) (.leaf 4186176)) (.node (.leaf 4190208) (.leaf 4186112))) (.node (.node (.leaf 4190320) (.leaf 4186224)) (.node (.leaf 4190256) (.leaf 4186160))))) (.node (.node (.node (.node (.leaf 4124992) (.leaf 4120896)) (.node (.leaf 4124928) (.leaf 4120832))) (.node (.node (.leaf 4125040) (.leaf 4120944)) (.node (.leaf 4124976) (.leaf 4120880)))) (.node (.node (.node (.leaf 4190528) (.leaf 4186432)) (.node (.leaf 4190464) (.leaf 4186368))) (.node (.node (.leaf 4190576) (.leaf 4186480)) (.node (.leaf 4190512) (.leaf 4186416)))))))
def blk_44 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4131840) (.leaf 4131844)) (.node (.leaf 4131968) (.leaf 4131972))) (.node (.node (.leaf 4128768) (.leaf 4128772)) (.node (.leaf 4128896) (.leaf 4128900)))) (.node (.node (.node (.leaf 4131968) (.leaf 4131972)) (.node (.leaf 4131976) (.leaf 4131980))) (.node (.node (.leaf 4128896) (.leaf 4128900)) (.node (.leaf 4128904) (.leaf 4128908))))) (.node (.node (.node (.node (.leaf 4164608) (.leaf 4164612)) (.node (.leaf 4164736) (.leaf 4164740))) (.node (.node (.leaf 4161536) (.leaf 4161540)) (.node (.leaf 4161664) (.leaf 4161668)))) (.node (.node (.node (.leaf 4164736) (.leaf 4164740)) (.node (.leaf 4164744) (.leaf 4164748))) (.node (.node (.leaf 4161664) (.leaf 4161668)) (.node (.leaf 4161672) (.leaf 4161676)))))) (.node (.node (.node (.node (.node (.leaf 4180992) (.leaf 4164608)) (.node (.leaf 4164608) (.leaf 4131840))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4161536) (.leaf 4128768)))) (.node (.node (.node (.leaf 4181120) (.leaf 4164736)) (.node (.leaf 4164736) (.leaf 4131968))) (.node (.node (.leaf 4178048) (.leaf 4161664)) (.node (.leaf 4161664) (.leaf 4128896))))) (.node (.node (.node (.node (.leaf 4189184) (.leaf 4180992)) (.node (.leaf 4172800) (.leaf 4164608))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536)))) (.node (.node (.node (.leaf 4189312) (.leaf 4181120)) (.node (.leaf 4172928) (.leaf 4164736))) (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4169856) (.leaf 4161664)))))))
def blk_45 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4140032) (.leaf 4131840)) (.node (.leaf 4140160) (.leaf 4131968))) (.node (.node (.leaf 4136960) (.leaf 4128768)) (.node (.leaf 4137088) (.leaf 4128896)))) (.node (.node (.node (.leaf 4140160) (.leaf 4131968)) (.node (.leaf 4140168) (.leaf 4131976))) (.node (.node (.leaf 4137088) (.leaf 4128896)) (.node (.leaf 4137096) (.leaf 4128904))))) (.node (.node (.node (.node (.leaf 4172800) (.leaf 4164608)) (.node (.leaf 4172928) (.leaf 4164736))) (.node (.node (.leaf 4169728) (.leaf 4161536)) (.node (.leaf 4169856) (.leaf 4161664)))) (.node (.node (.node (.leaf 4172928) (.leaf 4164736)) (.node (.leaf 4172936) (.leaf 4164744))) (.node (.node (.leaf 4169856) (.leaf 4161664)) (.node (.leaf 4169864) (.leaf 4161672)))))) (.node (.node (.node (.node (.node (.leaf 4189184) (.leaf 4180992)) (.node (.leaf 4172800) (.leaf 4164608))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536)))) (.node (.node (.node (.leaf 4189312) (.leaf 4181120)) (.node (.leaf 4172928) (.leaf 4164736))) (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4169856) (.leaf 4161664))))) (.node (.node (.node (.node (.leaf 4189248) (.leaf 4181056)) (.node (.leaf 4189184) (.leaf 4180992))) (.node (.node (.leaf 4186176) (.leaf 4177984)) (.node (.leaf 4186112) (.leaf 4177920)))) (.node (.node (.node (.leaf 4189376) (.leaf 4181184)) (.node (.leaf 4189312) (.leaf 4181120))) (.node (.node (.leaf 4186304) (.leaf 4178112)) (.node (.leaf 4186240) (.leaf 4178048)))))))
def blk_46 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4180992) (.leaf 4180996)) (.node (.leaf 4181120) (.leaf 4181124))) (.node (.node (.leaf 4177920) (.leaf 4177924)) (.node (.leaf 4178048) (.leaf 4178052)))) (.node (.node (.node (.leaf 4181120) (.leaf 4181124)) (.node (.leaf 4181128) (.leaf 4181132))) (.node (.node (.leaf 4178048) (.leaf 4178052)) (.node (.leaf 4178056) (.leaf 4178060))))) (.node (.node (.node (.node (.leaf 4181248) (.leaf 4181252)) (.node (.leaf 4181376) (.leaf 4181380))) (.node (.node (.leaf 4178176) (.leaf 4178180)) (.node (.leaf 4178304) (.leaf 4178308)))) (.node (.node (.node (.leaf 4181376) (.leaf 4181380)) (.node (.leaf 4181384) (.leaf 4181388))) (.node (.node (.leaf 4178304) (.leaf 4178308)) (.node (.leaf 4178312) (.leaf 4178316)))))) (.node (.node (.node (.node (.node (.leaf 4193280) (.leaf 4189184)) (.node (.leaf 4189184) (.leaf 4180992))) (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4186112) (.leaf 4177920)))) (.node (.node (.node (.leaf 4193408) (.leaf 4189312)) (.node (.leaf 4189312) (.leaf 4181120))) (.node (.node (.leaf 4190336) (.leaf 4186240)) (.node (.leaf 4186240) (.leaf 4178048))))) (.node (.node (.node (.node (.leaf 4193536) (.leaf 4189440)) (.node (.leaf 4189440) (.leaf 4181248))) (.node (.node (.leaf 4190464) (.leaf 4186368)) (.node (.leaf 4186368) (.leaf 4178176)))) (.node (.node (.node (.leaf 4193664) (.leaf 4189568)) (.node (.leaf 4189568) (.leaf 4181376))) (.node (.node (.leaf 4190592) (.leaf 4186496)) (.node (.leaf 4186496) (.leaf 4178304)))))))
def blk_47 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4189184) (.leaf 4180992)) (.node (.leaf 4189312) (.leaf 4181120))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4186240) (.leaf 4178048)))) (.node (.node (.node (.leaf 4189312) (.leaf 4181120)) (.node (.leaf 4189320) (.leaf 4181128))) (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4186248) (.leaf 4178056))))) (.node (.node (.node (.node (.leaf 4189440) (.leaf 4181248)) (.node (.leaf 4189568) (.leaf 4181376))) (.node (.node (.leaf 4186368) (.leaf 4178176)) (.node (.leaf 4186496) (.leaf 4178304)))) (.node (.node (.node (.leaf 4189568) (.leaf 4181376)) (.node (.leaf 4189576) (.leaf 4181384))) (.node (.node (.leaf 4186496) (.leaf 4178304)) (.node (.leaf 4186504) (.leaf 4178312)))))) (.node (.node (.node (.node (.node (.leaf 4193344) (.leaf 4189248)) (.node (.leaf 4193280) (.leaf 4189184))) (.node (.node (.leaf 4190272) (.leaf 4186176)) (.node (.leaf 4190208) (.leaf 4186112)))) (.node (.node (.node (.leaf 4193472) (.leaf 4189376)) (.node (.leaf 4193408) (.leaf 4189312))) (.node (.node (.leaf 4190400) (.leaf 4186304)) (.node (.leaf 4190336) (.leaf 4186240))))) (.node (.node (.node (.node (.leaf 4193600) (.leaf 4189504)) (.node (.leaf 4193536) (.leaf 4189440))) (.node (.node (.leaf 4190528) (.leaf 4186432)) (.node (.leaf 4190464) (.leaf 4186368)))) (.node (.node (.node (.leaf 4193728) (.leaf 4189632)) (.node (.leaf 4193664) (.leaf 4189568))) (.node (.node (.leaf 4190656) (.leaf 4186560)) (.node (.leaf 4190592) (.leaf 4186496)))))))
def blk_48 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3670016) (.leaf 3145728)) (.node (.leaf 3932160) (.leaf 3670016))) (.node (.node (.leaf 3719168) (.leaf 3194880)) (.node (.leaf 3981312) (.leaf 3719168)))) (.node (.node (.node (.leaf 3801088) (.leaf 3276800)) (.node (.leaf 4063232) (.leaf 3801088))) (.node (.node (.leaf 3850240) (.leaf 3325952)) (.node (.leaf 4112384) (.leaf 3850240))))) (.node (.node (.node (.node (.leaf 3801088) (.leaf 3276800)) (.node (.leaf 4063232) (.leaf 3801088))) (.node (.node (.leaf 3850240) (.leaf 3325952)) (.node (.leaf 4112384) (.leaf 3850240)))) (.node (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776)))))) (.node (.node (.node (.node (.node (.leaf 3719168) (.leaf 3194880)) (.node (.leaf 3981312) (.leaf 3719168))) (.node (.node (.leaf 3719216) (.leaf 3194928)) (.node (.leaf 3981360) (.leaf 3719216)))) (.node (.node (.node (.leaf 3850240) (.leaf 3325952)) (.node (.leaf 4112384) (.leaf 3850240))) (.node (.node (.leaf 3850288) (.leaf 3326000)) (.node (.leaf 4112432) (.leaf 3850288))))) (.node (.node (.node (.node (.leaf 3850240) (.leaf 3325952)) (.node (.leaf 4112384) (.leaf 3850240))) (.node (.node (.leaf 3850288) (.leaf 3326000)) (.node (.leaf 4112432) (.leaf 3850288)))) (.node (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776))) (.node (.node (.leaf 3915824) (.leaf 3391536)) (.node (.leaf 4177968) (.leaf 3915824)))))))
def blk_49 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3801088) (.leaf 3276800)) (.node (.leaf 4063232) (.leaf 3801088))) (.node (.node (.leaf 3850240) (.leaf 3325952)) (.node (.leaf 4112384) (.leaf 3850240)))) (.node (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776))))) (.node (.node (.node (.node (.leaf 3833856) (.leaf 3309568)) (.node (.leaf 4096000) (.leaf 3833856))) (.node (.node (.leaf 3850304) (.leaf 3326016)) (.node (.leaf 3850240) (.leaf 3325952)))) (.node (.node (.node (.leaf 3899392) (.leaf 3375104)) (.node (.leaf 4161536) (.leaf 3899392))) (.node (.node (.leaf 3915840) (.leaf 3391552)) (.node (.leaf 3915776) (.leaf 3391488)))))) (.node (.node (.node (.node (.node (.leaf 3850240) (.leaf 3325952)) (.node (.leaf 4112384) (.leaf 3850240))) (.node (.node (.leaf 3850288) (.leaf 3326000)) (.node (.leaf 4112432) (.leaf 3850288)))) (.node (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776))) (.node (.node (.leaf 3915824) (.leaf 3391536)) (.node (.leaf 4177968) (.leaf 3915824))))) (.node (.node (.node (.node (.leaf 3850304) (.leaf 3326016)) (.node (.leaf 3850240) (.leaf 3325952))) (.node (.node (.leaf 3850352) (.leaf 3326064)) (.node (.leaf 3850288) (.leaf 3326000)))) (.node (.node (.node (.leaf 3915840) (.leaf 3391552)) (.node (.leaf 3915776) (.leaf 3391488))) (.node (.node (.leaf 3915888) (.leaf 3391600)) (.node (.leaf 3915824) (.leaf 3391536)))))))
def blk_50 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3964928) (.leaf 3932160)) (.node (.leaf 3981312) (.leaf 3964928))) (.node (.node (.leaf 3981824) (.leaf 3981312)) (.node (.leaf 2933248) (.leaf 2932736)))) (.node (.node (.node (.leaf 4096000) (.leaf 4063232)) (.node (.leaf 4112384) (.leaf 4096000))) (.node (.node (.leaf 4112896) (.leaf 4112384)) (.node (.leaf 3064320) (.leaf 3063808))))) (.node (.node (.node (.node (.leaf 4096000) (.leaf 4063232)) (.node (.leaf 4112384) (.leaf 4096000))) (.node (.node (.leaf 4112896) (.leaf 4112384)) (.node (.leaf 3064320) (.leaf 3063808)))) (.node (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 3129856) (.leaf 3129344)))))) (.node (.node (.node (.node (.node (.leaf 3981824) (.leaf 3981312)) (.node (.leaf 2933248) (.leaf 2932736))) (.node (.node (.leaf 3981872) (.leaf 3981360)) (.node (.leaf 2933296) (.leaf 2932784)))) (.node (.node (.node (.leaf 4112896) (.leaf 4112384)) (.node (.leaf 3064320) (.leaf 3063808))) (.node (.node (.leaf 4112944) (.leaf 4112432)) (.node (.leaf 3064368) (.leaf 3063856))))) (.node (.node (.node (.node (.leaf 4112896) (.leaf 4112384)) (.node (.leaf 3064320) (.leaf 3063808))) (.node (.node (.leaf 4112944) (.leaf 4112432)) (.node (.leaf 3064368) (.leaf 3063856)))) (.node (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 3129856) (.leaf 3129344))) (.node (.node (.leaf 4178480) (.leaf 4177968)) (.node (.leaf 3129904) (.leaf 3129392)))))))
def blk_51 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4096000) (.leaf 4063232)) (.node (.leaf 4112384) (.leaf 4096000))) (.node (.node (.leaf 4112896) (.leaf 4112384)) (.node (.leaf 3981824) (.leaf 3981312)))) (.node (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4112896) (.leaf 4112384))))) (.node (.node (.node (.node (.leaf 4112384) (.leaf 4096000)) (.node (.leaf 4177920) (.leaf 4161536))) (.node (.node (.leaf 4112960) (.leaf 4112448)) (.node (.leaf 4112896) (.leaf 4112384)))) (.node (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4178048) (.leaf 4177920))) (.node (.node (.leaf 4178496) (.leaf 4177984)) (.node (.leaf 4178432) (.leaf 4177920)))))) (.node (.node (.node (.node (.node (.leaf 4112896) (.leaf 4112384)) (.node (.leaf 3981824) (.leaf 3981312))) (.node (.node (.leaf 4112944) (.leaf 4112432)) (.node (.leaf 3981872) (.leaf 3981360)))) (.node (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4112896) (.leaf 4112384))) (.node (.node (.leaf 4178480) (.leaf 4177968)) (.node (.leaf 4112944) (.leaf 4112432))))) (.node (.node (.node (.node (.leaf 4112960) (.leaf 4112448)) (.node (.leaf 4112896) (.leaf 4112384))) (.node (.node (.leaf 4113008) (.leaf 4112496)) (.node (.leaf 4112944) (.leaf 4112432)))) (.node (.node (.node (.leaf 4178496) (.leaf 4177984)) (.node (.leaf 4178432) (.leaf 4177920))) (.node (.node (.leaf 4178544) (.leaf 4178032)) (.node (.leaf 4178480) (.leaf 4177968)))))))
def blk_52 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3738624) (.leaf 3214336)) (.node (.leaf 4000768) (.leaf 3738624))) (.node (.node (.leaf 3735552) (.leaf 3211264)) (.node (.leaf 3997696) (.leaf 3735552)))) (.node (.node (.node (.leaf 3869696) (.leaf 3345408)) (.node (.leaf 4131840) (.leaf 3869696))) (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624))))) (.node (.node (.node (.node (.leaf 3869696) (.leaf 3345408)) (.node (.leaf 4131840) (.leaf 3869696))) (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624)))) (.node (.node (.node (.leaf 3902464) (.leaf 3378176)) (.node (.leaf 4164608) (.leaf 3902464))) (.node (.node (.leaf 3899392) (.leaf 3375104)) (.node (.leaf 4161536) (.leaf 3899392)))))) (.node (.node (.node (.node (.node (.leaf 3787776) (.leaf 3263488)) (.node (.leaf 4049920) (.leaf 3787776))) (.node (.node (.leaf 3784704) (.leaf 3260416)) (.node (.leaf 4046848) (.leaf 3784704)))) (.node (.node (.node (.leaf 3918848) (.leaf 3394560)) (.node (.leaf 4180992) (.leaf 3918848))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776))))) (.node (.node (.node (.node (.leaf 3918848) (.leaf 3394560)) (.node (.leaf 4180992) (.leaf 3918848))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776)))) (.node (.node (.node (.leaf 4180992) (.leaf 3918848)) (.node (.leaf 4164608) (.leaf 3902464))) (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4161536) (.leaf 3899392)))))))
def blk_53 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 3869696) (.leaf 3345408)) (.node (.leaf 4131840) (.leaf 3869696))) (.node (.node (.leaf 3866624) (.leaf 3342336)) (.node (.leaf 4128768) (.leaf 3866624)))) (.node (.node (.node (.leaf 4131840) (.leaf 3869696)) (.node (.leaf 4140032) (.leaf 4131840))) (.node (.node (.leaf 4128768) (.leaf 3866624)) (.node (.leaf 4136960) (.leaf 4128768))))) (.node (.node (.node (.node (.leaf 3902464) (.leaf 3378176)) (.node (.leaf 4164608) (.leaf 3902464))) (.node (.node (.leaf 3899392) (.leaf 3375104)) (.node (.leaf 4161536) (.leaf 3899392)))) (.node (.node (.node (.leaf 4164608) (.leaf 3902464)) (.node (.leaf 4172800) (.leaf 4164608))) (.node (.node (.leaf 4161536) (.leaf 3899392)) (.node (.leaf 4169728) (.leaf 4161536)))))) (.node (.node (.node (.node (.node (.leaf 3918848) (.leaf 3394560)) (.node (.leaf 4180992) (.leaf 3918848))) (.node (.node (.leaf 3915776) (.leaf 3391488)) (.node (.leaf 4177920) (.leaf 3915776)))) (.node (.node (.node (.leaf 4180992) (.leaf 3918848)) (.node (.leaf 4164608) (.leaf 3902464))) (.node (.node (.leaf 4177920) (.leaf 3915776)) (.node (.leaf 4161536) (.leaf 3899392))))) (.node (.node (.node (.node (.leaf 3918912) (.leaf 3394624)) (.node (.leaf 3918848) (.leaf 3394560))) (.node (.node (.leaf 3915840) (.leaf 3391552)) (.node (.leaf 3915776) (.leaf 3391488)))) (.node (.node (.node (.leaf 4181056) (.leaf 3918912)) (.node (.leaf 4180992) (.leaf 3918848))) (.node (.node (.leaf 4177984) (.leaf 3915840)) (.node (.leaf 4177920) (.leaf 3915776)))))))
def blk_54 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4033536) (.leaf 4000768)) (.node (.leaf 4049920) (.leaf 4033536))) (.node (.node (.leaf 4030464) (.leaf 3997696)) (.node (.leaf 4046848) (.leaf 4030464)))) (.node (.node (.node (.leaf 4164608) (.leaf 4131840)) (.node (.leaf 4180992) (.leaf 4164608))) (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536))))) (.node (.node (.node (.node (.leaf 4164608) (.leaf 4131840)) (.node (.leaf 4180992) (.leaf 4164608))) (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536)))) (.node (.node (.node (.leaf 4180992) (.leaf 4164608)) (.node (.leaf 4189184) (.leaf 4180992))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4186112) (.leaf 4177920)))))) (.node (.node (.node (.node (.node (.leaf 4050432) (.leaf 4049920)) (.node (.leaf 4049408) (.leaf 4048896))) (.node (.node (.leaf 4047360) (.leaf 4046848)) (.node (.leaf 4047392) (.leaf 4046880)))) (.node (.node (.node (.leaf 4181504) (.leaf 4180992)) (.node (.leaf 4180480) (.leaf 4179968))) (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4178464) (.leaf 4177952))))) (.node (.node (.node (.node (.leaf 4181504) (.leaf 4180992)) (.node (.leaf 4180480) (.leaf 4179968))) (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4178464) (.leaf 4177952)))) (.node (.node (.node (.leaf 4189696) (.leaf 4189184)) (.node (.leaf 4181504) (.leaf 4180992))) (.node (.node (.leaf 4186624) (.leaf 4186112)) (.node (.leaf 4178432) (.leaf 4177920)))))))
def blk_55 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4164608) (.leaf 4131840)) (.node (.leaf 4180992) (.leaf 4164608))) (.node (.node (.leaf 4161536) (.leaf 4128768)) (.node (.leaf 4177920) (.leaf 4161536)))) (.node (.node (.node (.leaf 4180992) (.leaf 4164608)) (.node (.leaf 4189184) (.leaf 4180992))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4186112) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4180992) (.leaf 4164608)) (.node (.leaf 4181120) (.leaf 4180992))) (.node (.node (.leaf 4177920) (.leaf 4161536)) (.node (.leaf 4178048) (.leaf 4177920)))) (.node (.node (.node (.leaf 4189184) (.leaf 4180992)) (.node (.leaf 4189312) (.leaf 4181120))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4186240) (.leaf 4178048)))))) (.node (.node (.node (.node (.node (.leaf 4181504) (.leaf 4180992)) (.node (.leaf 4180480) (.leaf 4179968))) (.node (.node (.leaf 4178432) (.leaf 4177920)) (.node (.leaf 4178464) (.leaf 4177952)))) (.node (.node (.node (.leaf 4189696) (.leaf 4189184)) (.node (.leaf 4181504) (.leaf 4180992))) (.node (.node (.leaf 4186624) (.leaf 4186112)) (.node (.leaf 4178432) (.leaf 4177920))))) (.node (.node (.node (.node (.leaf 4181568) (.leaf 4181056)) (.node (.leaf 4181504) (.leaf 4180992))) (.node (.node (.leaf 4178496) (.leaf 4177984)) (.node (.leaf 4178432) (.leaf 4177920)))) (.node (.node (.node (.leaf 4189760) (.leaf 4189248)) (.node (.leaf 4189696) (.leaf 4189184))) (.node (.node (.leaf 4186688) (.leaf 4186176)) (.node (.leaf 4186624) (.leaf 4186112)))))))
def blk_56 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4071424) (.leaf 4063232)) (.node (.leaf 4136960) (.leaf 4128768))) (.node (.node (.leaf 4120576) (.leaf 4112384)) (.node (.leaf 4104192) (.leaf 4096000)))) (.node (.node (.node (.leaf 4136960) (.leaf 4128768)) (.node (.leaf 4137088) (.leaf 4128896))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536))))) (.node (.node (.node (.node (.leaf 4104192) (.leaf 4096000)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 4124672) (.leaf 4120576)) (.node (.leaf 4120576) (.leaf 4112384)))) (.node (.node (.node (.leaf 4169728) (.leaf 4161536)) (.node (.leaf 4169856) (.leaf 4161664))) (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4186112) (.leaf 4177920)))))) (.node (.node (.node (.node (.node (.leaf 4120576) (.leaf 4112384)) (.node (.leaf 4104192) (.leaf 4096000))) (.node (.node (.leaf 4120624) (.leaf 4112432)) (.node (.leaf 4120608) (.leaf 4112416)))) (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536))) (.node (.node (.leaf 4186160) (.leaf 4177968)) (.node (.leaf 4186144) (.leaf 4177952))))) (.node (.node (.node (.node (.leaf 4124672) (.leaf 4120576)) (.node (.leaf 4120576) (.leaf 4112384))) (.node (.node (.leaf 4124720) (.leaf 4120624)) (.node (.leaf 4120624) (.leaf 4112432)))) (.node (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4190256) (.leaf 4186160)) (.node (.leaf 4186160) (.leaf 4177968)))))))
def blk_57 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4075520) (.leaf 4071424)) (.node (.leaf 4141056) (.leaf 4136960))) (.node (.node (.leaf 4124672) (.leaf 4120576)) (.node (.leaf 4108288) (.leaf 4104192)))) (.node (.node (.node (.leaf 4141056) (.leaf 4136960)) (.node (.leaf 4141184) (.leaf 4137088))) (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4173824) (.leaf 4169728))))) (.node (.node (.node (.node (.leaf 4108288) (.leaf 4104192)) (.node (.leaf 4173824) (.leaf 4169728))) (.node (.node (.leaf 4124736) (.leaf 4120640)) (.node (.leaf 4124672) (.leaf 4120576)))) (.node (.node (.node (.leaf 4173824) (.leaf 4169728)) (.node (.leaf 4173952) (.leaf 4169856))) (.node (.node (.leaf 4190272) (.leaf 4186176)) (.node (.leaf 4190208) (.leaf 4186112)))))) (.node (.node (.node (.node (.node (.leaf 4124672) (.leaf 4120576)) (.node (.leaf 4108288) (.leaf 4104192))) (.node (.node (.leaf 4124720) (.leaf 4120624)) (.node (.leaf 4124704) (.leaf 4120608)))) (.node (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4173824) (.leaf 4169728))) (.node (.node (.leaf 4190256) (.leaf 4186160)) (.node (.leaf 4190240) (.leaf 4186144))))) (.node (.node (.node (.node (.leaf 4124736) (.leaf 4120640)) (.node (.leaf 4124672) (.leaf 4120576))) (.node (.node (.leaf 4124784) (.leaf 4120688)) (.node (.leaf 4124720) (.leaf 4120624)))) (.node (.node (.node (.leaf 4190272) (.leaf 4186176)) (.node (.leaf 4190208) (.leaf 4186112))) (.node (.node (.leaf 4190320) (.leaf 4186224)) (.node (.leaf 4190256) (.leaf 4186160)))))))
def blk_58 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4120576) (.leaf 4112384)) (.node (.leaf 4186112) (.leaf 4177920))) (.node (.node (.leaf 4125184) (.leaf 4124672)) (.node (.leaf 4121088) (.leaf 4120576)))) (.node (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4186240) (.leaf 4178048))) (.node (.node (.leaf 4190720) (.leaf 4190208)) (.node (.leaf 4186624) (.leaf 4186112))))) (.node (.node (.node (.node (.leaf 4120832) (.leaf 4112640)) (.node (.leaf 4186368) (.leaf 4178176))) (.node (.node (.leaf 4125440) (.leaf 4124928)) (.node (.leaf 4121344) (.leaf 4120832)))) (.node (.node (.node (.leaf 4186368) (.leaf 4178176)) (.node (.leaf 4186496) (.leaf 4178304))) (.node (.node (.leaf 4190976) (.leaf 4190464)) (.node (.leaf 4186880) (.leaf 4186368)))))) (.node (.node (.node (.node (.node (.leaf 4125184) (.leaf 4124672)) (.node (.leaf 4121088) (.leaf 4120576))) (.node (.node (.leaf 4125232) (.leaf 4124720)) (.node (.leaf 4121136) (.leaf 4120624)))) (.node (.node (.node (.leaf 4190720) (.leaf 4190208)) (.node (.leaf 4186624) (.leaf 4186112))) (.node (.node (.leaf 4190768) (.leaf 4190256)) (.node (.leaf 4186672) (.leaf 4186160))))) (.node (.node (.node (.node (.leaf 4125440) (.leaf 4124928)) (.node (.leaf 4121344) (.leaf 4120832))) (.node (.node (.leaf 4125488) (.leaf 4124976)) (.node (.leaf 4121392) (.leaf 4120880)))) (.node (.node (.node (.leaf 4190976) (.leaf 4190464)) (.node (.leaf 4186880) (.leaf 4186368))) (.node (.node (.leaf 4191024) (.leaf 4190512)) (.node (.leaf 4186928) (.leaf 4186416)))))))
def blk_59 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4124672) (.leaf 4120576)) (.node (.leaf 4190208) (.leaf 4186112))) (.node (.node (.leaf 4125248) (.leaf 4124736)) (.node (.leaf 4125184) (.leaf 4124672)))) (.node (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4190336) (.leaf 4186240))) (.node (.node (.leaf 4190784) (.leaf 4190272)) (.node (.leaf 4190720) (.leaf 4190208))))) (.node (.node (.node (.node (.leaf 4124928) (.leaf 4120832)) (.node (.leaf 4190464) (.leaf 4186368))) (.node (.node (.leaf 4125504) (.leaf 4124992)) (.node (.leaf 4125440) (.leaf 4124928)))) (.node (.node (.node (.leaf 4190464) (.leaf 4186368)) (.node (.leaf 4190592) (.leaf 4186496))) (.node (.node (.leaf 4191040) (.leaf 4190528)) (.node (.leaf 4190976) (.leaf 4190464)))))) (.node (.node (.node (.node (.node (.leaf 4125248) (.leaf 4124736)) (.node (.leaf 4125184) (.leaf 4124672))) (.node (.node (.leaf 4125296) (.leaf 4124784)) (.node (.leaf 4125232) (.leaf 4124720)))) (.node (.node (.node (.leaf 4190784) (.leaf 4190272)) (.node (.leaf 4190720) (.leaf 4190208))) (.node (.node (.leaf 4190832) (.leaf 4190320)) (.node (.leaf 4190768) (.leaf 4190256))))) (.node (.node (.node (.node (.leaf 4125504) (.leaf 4124992)) (.node (.leaf 4125440) (.leaf 4124928))) (.node (.node (.leaf 4125552) (.leaf 4125040)) (.node (.leaf 4125488) (.leaf 4124976)))) (.node (.node (.node (.leaf 4191040) (.leaf 4190528)) (.node (.leaf 4190976) (.leaf 4190464))) (.node (.node (.leaf 4191088) (.leaf 4190576)) (.node (.leaf 4191024) (.leaf 4190512)))))))
def blk_60 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4140032) (.leaf 4131840)) (.node (.leaf 4140160) (.leaf 4131968))) (.node (.node (.leaf 4136960) (.leaf 4128768)) (.node (.leaf 4137088) (.leaf 4128896)))) (.node (.node (.node (.leaf 4140160) (.leaf 4131968)) (.node (.leaf 4140168) (.leaf 4131976))) (.node (.node (.leaf 4137088) (.leaf 4128896)) (.node (.leaf 4137096) (.leaf 4128904))))) (.node (.node (.node (.node (.leaf 4172800) (.leaf 4164608)) (.node (.leaf 4172928) (.leaf 4164736))) (.node (.node (.leaf 4169728) (.leaf 4161536)) (.node (.leaf 4169856) (.leaf 4161664)))) (.node (.node (.node (.leaf 4172928) (.leaf 4164736)) (.node (.leaf 4172936) (.leaf 4164744))) (.node (.node (.leaf 4169856) (.leaf 4161664)) (.node (.leaf 4169864) (.leaf 4161672)))))) (.node (.node (.node (.node (.node (.leaf 4189184) (.leaf 4180992)) (.node (.leaf 4172800) (.leaf 4164608))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4169728) (.leaf 4161536)))) (.node (.node (.node (.leaf 4189312) (.leaf 4181120)) (.node (.leaf 4172928) (.leaf 4164736))) (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4169856) (.leaf 4161664))))) (.node (.node (.node (.node (.leaf 4193280) (.leaf 4189184)) (.node (.leaf 4189184) (.leaf 4180992))) (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4186112) (.leaf 4177920)))) (.node (.node (.node (.leaf 4193408) (.leaf 4189312)) (.node (.leaf 4189312) (.leaf 4181120))) (.node (.node (.leaf 4190336) (.leaf 4186240)) (.node (.leaf 4186240) (.leaf 4178048)))))))
def blk_61 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4144128) (.leaf 4140032)) (.node (.leaf 4144256) (.leaf 4140160))) (.node (.node (.leaf 4141056) (.leaf 4136960)) (.node (.leaf 4141184) (.leaf 4137088)))) (.node (.node (.node (.leaf 4144256) (.leaf 4140160)) (.node (.leaf 4144264) (.leaf 4140168))) (.node (.node (.leaf 4141184) (.leaf 4137088)) (.node (.leaf 4141192) (.leaf 4137096))))) (.node (.node (.node (.node (.leaf 4176896) (.leaf 4172800)) (.node (.leaf 4177024) (.leaf 4172928))) (.node (.node (.leaf 4173824) (.leaf 4169728)) (.node (.leaf 4173952) (.leaf 4169856)))) (.node (.node (.node (.leaf 4177024) (.leaf 4172928)) (.node (.leaf 4177032) (.leaf 4172936))) (.node (.node (.leaf 4173952) (.leaf 4169856)) (.node (.leaf 4173960) (.leaf 4169864)))))) (.node (.node (.node (.node (.node (.leaf 4193280) (.leaf 4189184)) (.node (.leaf 4176896) (.leaf 4172800))) (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4173824) (.leaf 4169728)))) (.node (.node (.node (.leaf 4193408) (.leaf 4189312)) (.node (.leaf 4177024) (.leaf 4172928))) (.node (.node (.leaf 4190336) (.leaf 4186240)) (.node (.leaf 4173952) (.leaf 4169856))))) (.node (.node (.node (.node (.leaf 4193344) (.leaf 4189248)) (.node (.leaf 4193280) (.leaf 4189184))) (.node (.node (.leaf 4190272) (.leaf 4186176)) (.node (.leaf 4190208) (.leaf 4186112)))) (.node (.node (.node (.leaf 4193472) (.leaf 4189376)) (.node (.leaf 4193408) (.leaf 4189312))) (.node (.node (.leaf 4190400) (.leaf 4186304)) (.node (.leaf 4190336) (.leaf 4186240)))))))
def blk_62 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4189184) (.leaf 4180992)) (.node (.leaf 4189312) (.leaf 4181120))) (.node (.node (.leaf 4186112) (.leaf 4177920)) (.node (.leaf 4186240) (.leaf 4178048)))) (.node (.node (.node (.leaf 4189312) (.leaf 4181120)) (.node (.leaf 4189320) (.leaf 4181128))) (.node (.node (.leaf 4186240) (.leaf 4178048)) (.node (.leaf 4186248) (.leaf 4178056))))) (.node (.node (.node (.node (.leaf 4189440) (.leaf 4181248)) (.node (.leaf 4189568) (.leaf 4181376))) (.node (.node (.leaf 4186368) (.leaf 4178176)) (.node (.leaf 4186496) (.leaf 4178304)))) (.node (.node (.node (.leaf 4189568) (.leaf 4181376)) (.node (.leaf 4189576) (.leaf 4181384))) (.node (.node (.leaf 4186496) (.leaf 4178304)) (.node (.leaf 4186504) (.leaf 4178312)))))) (.node (.node (.node (.node (.node (.leaf 4193792) (.leaf 4193280)) (.node (.leaf 4189696) (.leaf 4189184))) (.node (.node (.leaf 4190720) (.leaf 4190208)) (.node (.leaf 4186624) (.leaf 4186112)))) (.node (.node (.node (.leaf 4193920) (.leaf 4193408)) (.node (.leaf 4189824) (.leaf 4189312))) (.node (.node (.leaf 4190848) (.leaf 4190336)) (.node (.leaf 4186752) (.leaf 4186240))))) (.node (.node (.node (.node (.leaf 4194048) (.leaf 4193536)) (.node (.leaf 4189952) (.leaf 4189440))) (.node (.node (.leaf 4190976) (.leaf 4190464)) (.node (.leaf 4186880) (.leaf 4186368)))) (.node (.node (.node (.leaf 4194176) (.leaf 4193664)) (.node (.leaf 4190080) (.leaf 4189568))) (.node (.node (.leaf 4191104) (.leaf 4190592)) (.node (.leaf 4187008) (.leaf 4186496)))))))
def blk_63 : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 4193280) (.leaf 4189184)) (.node (.leaf 4193408) (.leaf 4189312))) (.node (.node (.leaf 4190208) (.leaf 4186112)) (.node (.leaf 4190336) (.leaf 4186240)))) (.node (.node (.node (.leaf 4193408) (.leaf 4189312)) (.node (.leaf 4193416) (.leaf 4189320))) (.node (.node (.leaf 4190336) (.leaf 4186240)) (.node (.leaf 4190344) (.leaf 4186248))))) (.node (.node (.node (.node (.leaf 4193536) (.leaf 4189440)) (.node (.leaf 4193664) (.leaf 4189568))) (.node (.node (.leaf 4190464) (.leaf 4186368)) (.node (.leaf 4190592) (.leaf 4186496)))) (.node (.node (.node (.leaf 4193664) (.leaf 4189568)) (.node (.leaf 4193672) (.leaf 4189576))) (.node (.node (.leaf 4190592) (.leaf 4186496)) (.node (.leaf 4190600) (.leaf 4186504)))))) (.node (.node (.node (.node (.node (.leaf 4193856) (.leaf 4193344)) (.node (.leaf 4193792) (.leaf 4193280))) (.node (.node (.leaf 4190784) (.leaf 4190272)) (.node (.leaf 4190720) (.leaf 4190208)))) (.node (.node (.node (.leaf 4193984) (.leaf 4193472)) (.node (.leaf 4193920) (.leaf 4193408))) (.node (.node (.leaf 4190912) (.leaf 4190400)) (.node (.leaf 4190848) (.leaf 4190336))))) (.node (.node (.node (.node (.leaf 4194112) (.leaf 4193600)) (.node (.leaf 4194048) (.leaf 4193536))) (.node (.node (.leaf 4191040) (.leaf 4190528)) (.node (.leaf 4190976) (.leaf 4190464)))) (.node (.node (.node (.leaf 4194240) (.leaf 4193728)) (.node (.leaf 4194176) (.leaf 4193664))) (.node (.node (.leaf 4191168) (.leaf 4190656)) (.node (.leaf 4191104) (.leaf 4190592)))))))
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
    (M : Fin 22 → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (subset7 (J_idx j)) (M j)) :
    ole (listSum (fun j : Fin 22 => nsmul 1 (cutWeight verts w (M j))) (List.finRange 22))
        (listSum (fun i : Fin 12 => nsmul (alpha_lhs i) (cutWeight verts w (U i))) (List.finRange 12)) := by
  have h_bdry : allFinAux 7 (fun p => decide (mapTree.get (occBitVec (fun i => subset7 (I_idx i)) p) =
      (occBitVec (fun j => subset7 (J_idx j)) p).toNat)) 7 (Nat.le_refl 7) = true := rfl
  exact btree_contraction_soundness (nibs := 6) (by omega) verts w hw bdry
    (fun i => subset7 (I_idx i)) alpha_lhs (fun j => subset7 (J_idx j)) mapTree
    rfl rfl rfl
    (fun p => of_decide_eq_true (allFinAux_sound 7 _ 7 (Nat.le_refl 7) h_bdry p p.isLt))
    U hU M hM

/-- **THEOREM 1B (EXPLICIT `ℚ≥0` WEIGHTS INSTANTIATION).** -/
theorem valid_all_finite_graphs_QNonneg
    {V : Type u} (verts : List V) (w : V → V → QNonneg) (bdry : Fin 8 → V)
    (U : Fin 12 → (V → Bool)) (hU : ∀ i, Admissible bdry (subset7 (I_idx i)) (U i))
    (M : Fin 22 → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (subset7 (J_idx j)) (M j)) :
    ole (listSum (fun j : Fin 22 => nsmul 1 (cutWeight verts w (M j))) (List.finRange 22))
        (listSum (fun i : Fin 12 => nsmul (alpha_lhs i) (cutWeight verts w (U i))) (List.finRange 12)) :=
  valid_all_finite_graphs_general verts w (fun u v => qnonneg_zero_le (w u v)) bdry U hU M hM

/-- **THEOREM 1C (DIRECT 127-VECTOR FORM ON ALL FINITE WEIGHTED GRAPHS — ZERO SEMANTIC GAP).** -/
theorem valid_all_finite_graphs_127vec
    {V : Type u} (verts : List V) (w : V → V → Nat) (bdry : Fin 8 → V)
    (M : Fin 127 → (V → Bool))
    (hM : ∀ s : Fin 127, IsMinCut verts w bdry (subset7 s) (M s)) :
    0 ≤ intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (cutWeight verts w (M s))) (List.finRange 127) :=
  facetVec127_valid_all_finite_graphs_nat (nibs := 6) (by omega)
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
def R_pk_29 : Nat := 3490814176895289501192620613282450949338120564624634899229195344420566020339015885581457292853729878148148892037992220242842907433926186758407010189585
theorem realized_r_29 : RealizedHEC7Vector (rayOf R_pk_29) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_29 1985167888 1985167888 346970412400792049417740833162326285161770597741037711127367359735107453155264061767882306901720284887613166712703398499519740836301991270182689429946136479609803723041077231675408727445376768282009567733122439946386443430446309566598377962457836943920630481577045445602606154946415580193830281111591321856 rfl rfl rfl rfl
def R_pk_30 : Nat := 3490764424024803335243140640688134432309373089197828543233537211131208710754194621649577802887206470304290505665611364292715367075634794482150945063185
theorem realized_r_30 : RealizedHEC7Vector (rayOf R_pk_30) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_30 1936015888 1967350288 346970412400787050185855883516130963598324507187748911077021533246574634747282474177125315404739373136083856792814479440192592884295078771318404613126299653960441770609349252061156266873088539477541695523357783320543269874446232242887788887777215942737153983838878301721854848097564089096749517703078871296 rfl rfl rfl rfl
def R_pk_31 : Nat := 59356630577763375271932932280158979243218401057912415228504076966539971393424107774547293387575595988631240983195184920570438650067552559375259430551825
theorem realized_r_31 : RealizedHEC7Vector (rayOf R_pk_31) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_31 929382928 1698918928 8326210816201473625369486506981228959414398575067342772012578855110359615208845249884587531818813855563052384127609702618576777119455266892818878391296760007922453518871205511681247080504329433387502772688806888888336241731936833207395186090085543942667432645942211154597715367412069550176807259060961536 rfl rfl rfl rfl
def R_pk_32 : Nat := 3478779835516518066834642280533847398011492815283675838981655678317543567470856736853694203637585782225083468495353990586349554155628409681208669114385
theorem realized_r_32 : RealizedHEC7Vector (rayOf R_pk_32) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_32 1983194128 1984058128 346970412075065940791527588688873618315138492093449364465949780387763054006242303469770856770705184114779494801250254474000367517065150509162120407902829900716054359025228584036197034688857769689353086864579254713222866938733579832975235771881583069007638839168126264450919118899468963634303818665554084096 rfl rfl rfl rfl
def R_pk_33 : Nat := 59344643064044674082707238183013361896321286489801645213359123535638231210985972149579575163135444038771923724272236593689871307559781756529320617054225
theorem realized_r_33 : RealizedHEC7Vector (rayOf R_pk_33) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_33 929375248 1698853648 8326211467643750657504347419509845602253761857481753087139169175211696161678969074419658426238620030564381101905907170196747029129612008276335997083440242267528784522362670938988997476585536818545718003430807902341593039911620107920688331854202842035086795313066058337293175353810720004153676769637171456 rfl rfl rfl rfl
def R_pk_34 : Nat := 3478027689180344852186621676362977840035062086170990174075523203511950628234039691698971220196760354153301929317358419351430827222696061633856308051985
theorem realized_r_34 : RealizedHEC7Vector (rayOf R_pk_34) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_34 1935823888 1966236688 346970412073157389373795870459536981595334007096548949166654951766695619095961250988454288799297180098592544879696717096199237742454829277710688087265326533087890867868165139858955323245265741150183807550727261556533924276913302463392317579454079486719725470204785915228287929626593605988486401538859991296 rfl rfl rfl rfl
def R_pk_35 : Nat := 59343844091572700102077003699209118657685630261894260429751141610717701426813156144061684935777158690938943878036134800802939934536624546693683135643665
theorem realized_r_35 : RealizedHEC7Vector (rayOf R_pk_35) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_35 846615568 1412593168 8326211470840541034886128943141534232431781642417715936944113627512875078197814927681307483768283670632029643336967248420036678906507580567293289912319951939127605599076476171991916097694614072835629994148244318886436431405261908314071983348463916372868714962322559248285260275892244665566462114839920896 rfl rfl rfl rfl
def R_pk_36 : Nat := 3286976666513478460476355789987890765103950213413638125149485631298989140099271291175812921173500834420936156054422472460415352511488599687381943062785
theorem realized_r_36 : RealizedHEC7Vector (rayOf R_pk_36) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_36 1936007488 1967219488 346970286998148721499895157854372663984608656441482909884959212537581832817477039405739172068735037012794132787519584428177428625534056000035604077045118750046173108963099055479262172065314725885045717839883765850442208976549794675855046083192922329127284845326519141128287734371748071543278748342803301376 rfl rfl rfl rfl
def R_pk_37 : Nat := 59152842844545444194915025207136103660075498912843248092081868890958609763627564792595461376757312540114657682418618103459236384188529077362014155706625
theorem realized_r_37 : RealizedHEC7Vector (rayOf R_pk_37) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_37 929374528 1698788128 8326545006089591110553134634160489035889768685204598428831873088370577092124414771354916606749584082840631812120292648166344471356761895596809730670853936663263668315704185636015777785006691919480112846873571572511486674205559136157855976833692789378357475335731455970143294004342937481756883014528336896 rfl rfl rfl rfl
def R_pk_38 : Nat := 3286227446816745608531245772442485778043787036561237954580189721481614676731856308962865867690894444273992380177276363679226338783132759624523335139585
theorem realized_r_38 : RealizedHEC7Vector (rayOf R_pk_38) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_38 1935823168 1966171168 346970286996240199203902575254042990296871069860625013682136605380074104645890150932049338467875049293654649464093883448673959547813507944744796575843856118370581505814544504735336806571852440233964344432847060093538224251253804325495170799013445350101127572573485237906075214577892182472078221412113908736 rfl rfl rfl rfl
def R_pk_39 : Nat := 59152093624938025285412659053220518788372802734202959809207474031520040798119609718753974627417380828894096687692675519609186148367452329351949836157185
theorem realized_r_39 : RealizedHEC7Vector (rayOf R_pk_39) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_39 929190208 1697739808 8326545009270461603874105634709945173896722143560208444204614966442949442821519024493239646716205893950938943849811238158499286111305122529585818150872536715010550226385724561958168068963705411548223782162487134637662602006886712193946241863555911466034607284610394410863015521448089033892824544597574656 rfl rfl rfl rfl
def R_pk_40 : Nat := 59152046798712561603568761158728530668730371829772479924494539460542963139151614877521627808308205655168055115424234108459245239098104068933171746439425
theorem realized_r_40 : RealizedHEC7Vector (rayOf R_pk_40) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_40 925258048 1680962848 8326545009285371934311547686275020749542023808695129100592636691338288972362827158969173216778801887852115747094340890638673055963398916605693175526029460600680308493901337072476844957435026828808479830549159165300655346554592171725711499700258775506030206430932192487818347357069885956289711631442707456 rfl rfl rfl rfl
def R_pk_41 : Nat := 59152043872073470123453517540320370008473500556119875012951424113583440199175772542426276809323952550362574939611999838951856400203016023028296117649665
theorem realized_r_41 : RealizedHEC7Vector (rayOf R_pk_41) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_41 846614848 1412527648 8326545009286381487934916157792177668130842908616277036218813151714268623446169160685401280530336680622642424985207104147921561386656905122334743289379958495364963235558796841004529620984171528170260431860018929075077398764548845099641349877235578965808335612976945605647513674292698329769187806990631936 rfl rfl rfl rfl
def R_pk_42 : Nat := 3274242858308460340122747412288197561974384918394417822085346130620528621464341179191584928071489678928142443845725978668942293922299162854503195152385
theorem realized_r_42 : RealizedHEC7Vector (rayOf R_pk_42) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_42 1982993728 1981895728 346970286344797951293506849970521333534880120750424567320756930777129886312176274871028044071879685176732511466666180860949745529284121490805597495033035557752779958985208600378450945151059027589193464243120823393511200408342680923809457608507882455051110097787632607532002984841426519553347947090361517056 rfl rfl rfl rfl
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
def R_pk_48 : Nat := 56084039150449415335793974581403606872736986415418876536134634599891171166266136495782190213467204772273731664170484589128027780973046400523381959037200
theorem realized_r_48 : RealizedHEC7Vector (rayOf R_pk_48) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_48 929374468 1698722593 8465296999559219085913011923090317041388986624002325925270909192711190731628818777219056004524530218853536350905012677268950518974214070719639467780603825844983711276596580838466655087100879953622071376637924958210367252599931244901694877473981422506328350618173044213931114666403976471370302961039245316 rfl rfl rfl rfl
def R_pk_49 : Nat := 217426677740599167040540493412719560592208898843747657603297892353896411081471099244456515367743514570423889486574597746578262334155200649375175999760
theorem realized_r_49 : RealizedHEC7Vector (rayOf R_pk_49) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_49 1983009028 1982878753 346927594075172650487067993280605796196525022420152060330457987408049015725289181744418351313996749185344233723177444208367335980067165854231070107136030317250314428581835405404190964366761932947753756995767908374946663761992344401889548355392436959469614581624611153811339708530369943885023392302750564356 rfl rfl rfl rfl
def R_pk_50 : Nat := 217423751101158804337629906787254915509718115137218980908179497489688537645128544052845367308240815635104718522403165382739543195024153041474789900560
theorem realized_r_50 : RealizedHEC7Vector (rayOf R_pk_50) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_50 1935823108 1966105633 346927594075172621365328857651564346091298819645957817647258004085676313024753155404147115584996961845100249665698324641162997598468578867278572215269143577451769297326557202580337140371733126476145235190124934754842638580432002797882456795919860946243855728395845134098390207774128076210060147859868680196 rfl rfl rfl rfl
def R_pk_51 : Nat := 217376924870113001091060520818403038657375049910888725941495452559313953573929576272969976710308864983886045719912204220799125454779549773969503551760
theorem realized_r_51 : RealizedHEC7Vector (rayOf R_pk_51) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_51 1931890948 1949328673 346927594075162681145037229590701561590606149080720532220155226906568574858170373132792161877504465412878727685380099278343925019958481568053254728921005040691198905258585713626938701666827158678114703013183470304795401608810638722300829433205264557668067236756297364074675112131469339747004954167891525636 rfl rfl rfl rfl
def R_pk_52 : Nat := 56083240177882196408733429767048184629138192597546783647878094984732377938904720552712477884628893981513163682248293168113939691570001644566310413140240
theorem realized_r_52 : RealizedHEC7Vector (rayOf R_pk_52) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_52 846614788 1412462113 8465297002756009463294795714557044033757246724724245375868583449041292601322569144048322789266190542988161727233575297767796582311629688028377518833720733647373201807849195376023554997830700842146928363253634474651863904663851866443180851643023303827587291805742358106270491084864020315802279624694628356 rfl rfl rfl rfl
def R_pk_53 : Nat := 205439162592873535929131546632966699440240569538865064928930537029968842153193806361241975859584644477429650146809695937999176075578368829327081017360
theorem realized_r_53 : RealizedHEC7Vector (rayOf R_pk_53) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_53 1982993668 1981830193 346927593423730373454929660786244338049648059901249843477199924470825665417631064719908319785067558123965090736953341470947766846564902193093676312864167738399277000984038480686843079467270531045392020708117100998469061919506461237081176196064896845076172419263521496942851946342569385085878235463871168516 rfl rfl rfl rfl
def R_pk_54 : Nat := 205436235953433173226220960007502054357749785832336384229814227082467516616986225288984483664816741962491910839430624621904823977615332760945910943760
theorem realized_r_54 : RealizedHEC7Vector (rayOf R_pk_54) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_54 1935807748 1965057073 346927593423730344333190525157202887944421857127055593491079877225320033987192147225278172699839698464992173113067999963845384035153355018290094305865494039701424162890990737456323934613060219692161875287876188696280560062074857248408970527275025264409072657394228296652082837119945085607090231416478564356 rfl rfl rfl rfl
def R_pk_55 : Nat := 56071302415604958300737862988426071952836735121793702628360934831711081665362138995850140926603361469760030911584323086804219052378045067007213921439760
theorem realized_r_55 : RealizedHEC7Vector (rayOf R_pk_55) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_55 929174788 1696625713 8465298468485212901539158027890003798601908853932938660129878709999219154740167826232009422443318409897645818438225936495980289348926324724753945313312477334765171748888128237761877426022195402759524928904248214838302653516864741444616616089270187527848898406717900809306535539176922841906900840378335236 rfl rfl rfl rfl
def R_pk_56 : Nat := 205389409722387369979651574038650177505406720606006065199163540823025088779461938543752942257768990755998807136326029062206620386399794001268412780560
theorem realized_r_56 : RealizedHEC7Vector (rayOf R_pk_56) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_56 1931875588 1948280113 346927593423720404112898897096340103443729186561812699421368007080123031255188958406276484426701146067289174886928841545809233323818617134624790576634706814905706577185743489335019733354730657921803961352689833139599531095894706788624134580894845670302305112820831619534821186679670830549475676892390817796 rfl rfl rfl rfl
def R_pk_57 : Nat := 56071255589373912502814819435000863674699827877020769977605471952401867548447860228696202380794161202349883786709648086714133115849997168406799332675600
theorem realized_r_57 : RealizedHEC7Vector (rayOf R_pk_57) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_57 925242628 1679848753 8465298468500123231976600088283768524328455057225592269152607918368443180179883819083125037803504223241161619941657788264603499216643258682714834751452656423303096296762626403719066678550827657157690111814343414082305457592106821094553116658166950517098515417534899855377236452779505629820971282021548036 rfl rfl rfl rfl
def R_pk_58 : Nat := 204640190025654518034541556493245190444116243242482591024666989973479360126315318304359398820338644171780952298041840866872289176981305748899478175760
theorem realized_r_58 : RealizedHEC7Vector (rayOf R_pk_58) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_58 1931568388 1931502913 346927593420539533619577912534924112770652675606003169417925847631973250782341925516717460967824430273221119200431167365551365316822329058354541893085667226880945420374949561016382764578209103769637177751805693614094615927557426035512379385539137003654561845180103549638348220507042224764394275883735908356 rfl rfl rfl rfl
def R_pk_59 : Nat := 56070506369677179736046122422163838685590506136639216017527515990257890531540130192558029924251522218440219386062852206097586537223681755443424692076560
theorem realized_r_59 : RealizedHEC7Vector (rayOf R_pk_59) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_59 924935428 1663071553 8465298474861864218618548869815948064793756656510940922933663417085511142882948267794224127950292973522449487573596586295628440854449785547493441494135687203256787259270583877467897345550767925379372450555451125307411235973343594732313376505044134690498134711264820856379293219654419317376221106355372036 rfl rfl rfl rfl
def R_pk_60 : Nat := 13635993589833929570845056087009987422060147765662630805928639920296450973025240991417169781424552318073848269740650399602664300006855533473428476160
theorem realized_r_60 : RealizedHEC7Vector (rayOf R_pk_60) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_60 1935806548 1964008498 346927384962201694048553824899367194069973734886316506641223138951663373290833519264987211920571448504290988008951317961421395699615993965317925970760001615402603150198762355688504222965965324041687176713623982391992122846075852979634166262763097743313055979932997794929072968764325829029585340212143195396 rfl rfl rfl rfl
def R_pk_61 : Nat := 55879502173241359153614282174240868437816948246490544441380627225427000702435179786933138532768722492458839257668274454733394930700725294057401270472960
theorem realized_r_61 : RealizedHEC7Vector (rayOf R_pk_61) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_61 929173588 1695577138 8465882160765433695559502252471863188741796203455336387205298626352336354891659678250491773414431843243320933899972249332640149713970772905259016783289749009787381641188693351504917405178602814847223134151195045019147241016576664416157255666663432138222119738087443042124102212023647870149723016912700676 rfl rfl rfl rfl
def R_pk_62 : Nat := 55879455347010313350367794038661140570419972834653447329240465709730846101232182494192305190545804372549172775716350932236431231418221877043807097196800
theorem realized_r_62 : RealizedHEC7Vector (rayOf R_pk_62) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_62 925241428 1678800178 8465882160780344025996944312865627914476372052751726780275538870638896762911121851313379088562721291435101771759373040429172051308390263164910873087405111509048333405508752964031461175332171602677451652582021605227691894365726425901947501866862275948409096722490255395313405418221788947411239100525577476 rfl rfl rfl rfl
def R_pk_63 : Nat := 55879452420370872987664888530184996175928442529283745723972001168421018497220382721605094756759359465545836362197772192200367788633831746843938849296640
theorem realized_r_63 : RealizedHEC7Vector (rayOf R_pk_63) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_63 846598228 1410364978 8465882160781353579620312783244711622311432920761501001992982920759571145873351288333017936894189403421169393718597649723267405418173788549259756690159235698934804168907436354597776125793435726944310761786641955788470867990947232149342111336084222384544499098436200052221035822345924683207540306788484356 rfl rfl rfl rfl
def R_pk_64 : Nat := 12839947662055274379165652572753123508426605175808837584032909926517743417929202899359092089401152624293438762490768046383842400812845873622934421760
theorem realized_r_64 : RealizedHEC7Vector (rayOf R_pk_64) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_64 1931567188 1930454338 346927384959010883334941212277088418883846928165513171918949625081535897266322981741796045330862328831256203234884076566147386972626238197801207913972719327332252641836579137129115619538975567362925104821415778084135444943361848417657242865122429860285660805461193241037331114819243196854564808925340763396 rfl rfl rfl rfl
def R_pk_65 : Nat := 55878703200674140135721078201641019535697726945375446072770129264597493602530234450713896846930769614196958973773194361252278360663689322615852454969600
theorem realized_r_65 : RealizedHEC7Vector (rayOf R_pk_65) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_65 846291028 1393587778 8465882167143094566262261564776891168943502650916699804252937814506341237524215445385412399844350709380260519406145445101969714174384341085034400946809536041425361563982617991569795175386157553104833021223199220650772781342840859947473403308049548379326859174283713275733556533287655703879172900123575556 rfl rfl rfl rfl
def R_pk_66 : Nat := 852432514329643267756705793000262356458275870926172303836694429678861686318904923185229267401063739487045847281156932242219657716428316895402332160
theorem realized_r_66 : RealizedHEC7Vector (rayOf R_pk_66) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_66 1931544148 1913677123 346927383981847467786733134938574086150549744946914578397836716620280706073139957002314141648511752691747123704656345468966936072715698362284726400875349696653514824435712454760566203571713808788774959813084360800107390293279195800192942014905345468929861680966483062938389428242510035318313572309177599236 rfl rfl rfl rfl
def R_pk_67 : Nat := 55866718612165854867312666803394583958310103998061792871458918801428584702364951233988888618883191487827244039383605593983419150930037284969655223521280
theorem realized_r_67 : RealizedHEC7Vector (rayOf R_pk_67) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_67 924911188 1645245763 8465884610050623883149250292157246086986564727941130131260335989294901652984116345057588633067572691458391383790809990336969549992715906684178962818599519295088379237530897739681641536260226276769117958144860154898392494696491462591441693792407623256269447701290656268787878873509016444341451115500799236 rfl rfl rfl rfl
def R_pk_68 : Nat := 55866715685526414504609756218013440973230742292074987239405683242444585577974824394434855308144760730954056950162266146372940409118754315185682265477120
theorem realized_r_68 : RealizedHEC7Vector (rayOf R_pk_68) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_68 846267988 1376810563 8465884610051633436772618762536329794821625595950634144925838694012573331056292103927302169337184804686800922936058229970923498779405077865957861300705815354679294361969318842931446948936520686522080318243977480005265395728641176504739642766941426236199641367552881288865140544175965806445935788783174916 rfl rfl rfl rfl
def R_pk_69 : Nat := 55866668859295368701363186851876570767493445522207968554398643153435883363296515466853013401977004690332051286801763403633020963153548383449657732239360
theorem realized_r_69 : RealizedHEC7Vector (rayOf R_pk_69) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_69 840369748 1108375123 8465884610320019384646575231615854351216663479474429091955453499541287016743751353501391378822500644701384525788629998860802913092690561825203667093701512805630510241121689566559217711567101976680960761765488958793076661718287660490589254262789745323604060461016575478650326420806569090979014371701032196 rfl rfl rfl rfl
def R_pk_70 : Nat := 55865919639598635849418076835730422433120498638077907963720876318650353728539156139604930319399035180675716458713928442094974224834598919151350950461440
theorem realized_r_70 : RealizedHEC7Vector (rayOf R_pk_70) :=
  realized7_permute_pack ⟨1, by omega⟩ R_pk_70 839939668 839939668 8465884682207692533700413617245709048846628358736710806143911086010717403490637379679558445458287018684564955281933888812215688869590299332053606352017817548927484725215409783111392229075442352468508749771002575034469726924550233163371047521258267037542879905124369065348957539722316115006244984262624516 rfl rfl rfl rfl
def R_pk_71 : Nat := 3492365686017273782095619285809792070633840175255852033681403305359145568942007131156493307688688294429740611458919235204173964873813660165057675272465
theorem realized_r_71 : RealizedHEC7Vector (rayOf R_pk_71) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_71 1983201808 1984123408 346970412400787079307595019145137926636558173734661273019062166371515754595876256250744963001739143405637790755785498887273824050766982376245339124087713303829314585408631593329929053208551856998430716007268615280111224977029657565014675241457844406608836139435414612909989555697010618180505590223631155456 rfl rfl rfl rfl
def R_pk_72 : Nat := 3490867246623808078205399250718982170391148140350455892088285982207424649748865325561324250213422246606853414699453076589096063690795045305137753096465
theorem realized_r_72 : RealizedHEC7Vector (rayOf R_pk_72) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_72 1983140368 1983140368 346970412400150905208930824945028035409367900918477195198787526946494911160196201603777377698927173756171691299427423743350045581175188511100091945939266201964317344518971915643192353768753859765106405175377280505774731208174762243948175917765037044675641067063318953251231221286474068501229543289140674816 rfl rfl rfl rfl
def R_pk_73 : Nat := 3490767740882835746306439305530349131427566815995252527824795983470195910858505602088805034267328539978457979704134565925913505498509944337680529621265
theorem realized_r_73 : RealizedHEC7Vector (rayOf R_pk_73) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_73 1949717008 1949717008 346970412400145915684292253841835034858666365880825849129233635419488844755965955577329330296986541308557176973732116796544600409415390070425479565400673683926874420673034208685982611664356984428317630862295154796060879929326893393578727496402599379980327985868350184174126316619229516437886222570721771776 rfl rfl rfl rfl
def R_pk_74 : Nat := 115222500074272560765259394578137921930210637263693187755055361533424469894254345374204571780155418724279301920948065664784980515362204387785127857488145
theorem realized_r_74 : RealizedHEC7Vector (rayOf R_pk_74) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_74 1194742288 1681347088 11080029957897858580626130353634796400716417154977597436831360362481398400199964627791645595690044401393925590000685702092671472120070070582809602053690872338319449914679384281498308442192926169636839561824043050610270976565003771353801359886212803847350528873516201304476152896905358352005340200716861696 rfl rfl rfl rfl
def R_pk_75 : Nat := 3504350274525559050504117645964079104643131536598756110890225462497617045068193016466947049680445919525404467964785625483684723921444149344897272386065
theorem realized_r_75 : RealizedHEC7Vector (rayOf R_pk_75) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_75 1936008208 1967285008 346970412075065911669788453059866655276904825546536995220989083339689005427745630241792286829264503576568265954506440886968283498762821027639701201260584802110739685897857450444743757064355990746529244919429981126609105171238325839909080772313889236145189208891228922281531665507444872195185667507315015936 rfl rfl rfl rfl
def R_pk_76 : Nat := 59369467232956058684592401929630306089898586832805510598816693968417594880673796123613621342540826353891093911227106893656612424662728345339070796333585
theorem realized_r_76 : RealizedHEC7Vector (rayOf R_pk_76) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_76 929190928 1697805328 8326211470824621150825318420059301738205125938880746386349085858445954565775236920774036275907687094620100817430100031337346423933060672508566575505173330214827192497961099286021599960901088188895304096719816908887272149642174060124050664766266858802502854766342835275118334476562358263252841380672962816 rfl rfl rfl rfl
def R_pk_77 : Nat := 3478832905245036643847420917970377437004334499175120463469543311796230818814506368696170794454744720404402763530370811817495687651502630689549913755665
theorem realized_r_77 : RealizedHEC7Vector (rayOf R_pk_77) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_77 1984111888 1982153488 346970411911571682489902586269225752189844590459852243664023940973153291461064998287959272519715172342457552375164037467944346848256286469330019013347475364014999053205702990506353647327554503045744901559151982843152775852309581625945098334105577500585710164759546825658129604016933693736528327066004029696 rfl rfl rfl rfl
def R_pk_78 : Nat := 3478876804836642084391079717313764664156764162357903970577197183632743594693343958019300327804032878059975291371453689021198133420638257575181869518865
theorem realized_r_78 : RealizedHEC7Vector (rayOf R_pk_78) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_78 1935942928 1965318928 346970411911569168313090543631624609889004711909749785817318566059521831353420389440992254887848407004284664352144467555097907568926072160399276909627382500885860942462028065813720396844106820269132616329971228474462909829540376655027876930828561477610439572474451626420730996715379255090858076140428656896 rfl rfl rfl rfl
def R_pk_79 : Nat := 3478783152374550477897940945376060915069500650246723455201711446348117563520143931646581700897853855031051067060277842574203209767589434987927255912465
theorem realized_r_79 : RealizedHEC7Vector (rayOf R_pk_79) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_79 1933976848 1948607248 346970411911564198202944729614436251363792287903373347709124806419393747582660378612926222114992236087722250299189581327398124382733775202934732305710279635435269199865363174810820879397373509967622793480148689266091524175102676776885071159540950052439800226286243309434463196640860691686584710283594629376 rfl rfl rfl rfl
def R_pk_80 : Nat := 115210509633914768096251177564256665730714562712538631172055322813484064155417679203944850287643752569415779784838744601926560713228011119713521439346705
theorem realized_r_80 : RealizedHEC7Vector (rayOf R_pk_80) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_80 1131816208 1411867408 11080030935062235146219897478933273219842068184812996277621013884145616854256151566477688203023756991995364678968100671939782434940121246444707023147901146497286328935065922751482905829206298568828890455140693672001945605376645974656212185421677319945043799558280774358930908604817248325523250581319516416 rfl rfl rfl rfl
def R_pk_81 : Nat := 59345492204089631864255385510479087338086171621220858804157424561720605282960216786142839409197030813329811797224410058377987983761468874841185834835985
theorem realized_r_81 : RealizedHEC7Vector (rayOf R_pk_81) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_81 929187088 1696822288 8326211633685190408859033648191455898914966759483877912467159290665752430068243536140922739261297074154016336894603755441192097104835863806685563779508549448262663291256611735988380729200272279327254610724095936607752922112767511897702265442738306971473790250514881989898077844813978420042135520967721216 rfl rfl rfl rfl
def R_pk_82 : Nat := 59345445377858586061008816144341914529558709142893205378724391181347367393170377804538785403845890430764367627133939167552502302906980180410735128485905
theorem realized_r_82 : RealizedHEC7Vector (rayOf R_pk_82) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_82 925254928 1680045328 8326211633700100739296475699756531474552238778615061784807669979643755577005642153402856523424293244824511158044581562325977592432055108200693512981892470184487857986148247854022753370049088626728895925154654750807435668052564959766449480424616642997284662966141581099500377235891862529175653978713948416 rfl rfl rfl rfl
def R_pk_83 : Nat := 3478031006038377263249920341205191283214308302894389267272378783773248739975077835098020456994973908089474432662298896217603112116786554104602099253265
theorem realized_r_83 : RealizedHEC7Vector (rayOf R_pk_83) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_83 1949459728 1931891728 346970411909019511515534331356999007467775752152838685118117035863915794655607977331620365008614734162672296721905861769391417432843406933520493365160168517536573552277895724200798163893482543671133720376892770042192630136958242958935773270669052585254916754152975312887836008618910351770941406476815892736 rfl rfl rfl rfl
def R_pk_84 : Nat := 59343900112328970708215999976332717001781548959993734799008611349588991850928188137321547197958702209383186095052647512498332220423978877732938613587985
theorem realized_r_84 : RealizedHEC7Vector (rayOf R_pk_84) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_84 927098128 1663398928 8326211634962508716333236065599596878507936398228471661210190952789150786520375077416988113252441390834792336577167983405841048599215157602086786318512894634769730754394543886289571396182822867850708028281202371312289556203454100563319986282907882481105359832029320462639877402069075928687616735240847616 rfl rfl rfl rfl
def R_pk_85 : Nat := 59343894259050438865730561057688590889292358520203258556379318484855913105713019357489163843631497603712061300062244270976986625594216226458445851721745
theorem realized_r_85 : RealizedHEC7Vector (rayOf R_pk_85) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_85 879912208 1395029008 8326211634963479440971090365107469746119098020084419507981640841533856332051347130732867979167472089932846387189820061970820656509798766426410919276272417361617446139820627535691333096203018906938909405652313538543605452659917809649273105525951903838869107673295320665860482425935246144088922553015664896 rfl rfl rfl rfl
def R_pk_86 : Nat := 3287026809602556674786223840798956080211491174616175368383462028864140111969948398755847578600750525188467262775294914189211790695779162358547036049665
theorem realized_r_86 : RealizedHEC7Vector (rayOf R_pk_86) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_86 1952653648 1964393248 346970245142348742848885435575895788443381817597659369651168328557694093921086266077084886113127271704182970630084397305476383286395252139014079827256160612720545091581712458273467828400637571215252588037847942122786070275683749468208100688605211375895751295929289443989488629001762825361184247930001884416 rfl rfl rfl rfl
def R_pk_87 : Nat := 115018759167280093370440287099300707767448247872163525360321638353647387908142526480571611091819543073837721742216606851769602516491721088751115327049985
theorem realized_r_87 : RealizedHEC7Vector (rayOf R_pk_87) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_87 1197678928 1696023328 11080447858108634474847777706364308605549603764471054644082365531025898473506432833137875349826478743911497243447968466566118375917878313863964186446306100973461834162195858991678034193102619991282898316478902651648727735590859975589013331675103550981258905450998313613651347395819710698924285132747638016 rfl rfl rfl rfl
def R_pk_88 : Nat := 115018712341054629688596389224640398711513274936290504716607479413820699594719272557885198017926546464725012173320195430384186121614736120299900231487745
theorem realized_r_88 : RealizedHEC7Vector (rayOf R_pk_88) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_88 1194729808 1679250208 11080447858118574695139405740741025655966422131218324528774575729689743689785435386619056322876978169070110521726871850661746771956829939812671422539301873546257375444753394426613393154480611847140813829931285324154644377113757434672864691147452964384419013824563776392395910984456168791461094570642703616 rfl rfl rfl rfl
def R_pk_89 : Nat := 115017963121447210779094023072041761277634902138374735211455659498638211171675328550208404189703676886505099642731413165706303434325252073298176525795585
theorem realized_r_89 : RealizedHEC7Vector (rayOf R_pk_89) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_89 1194484048 1662473248 11080447862571793385788765141510264244242742467071648356697902972537802087756665111764445748256238227215723549166095260759574326208059716594746360066120614976030185022854906228030451324184230891389372428941866385127199361357295154021576592113232171354864605850175683226647985330421756181031393411266053376 rfl rfl rfl rfl
def R_pk_90 : Nat := 115017913368582655617134881559146756823664601223497605566675088389077610946403608841548078244876364503561088126420496050511676358829931692924635418984705
theorem realized_r_90 : RealizedHEC7Vector (rayOf R_pk_90) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_90 1126654288 1125606688 11080447862826230020616755589219628732601805515001696874869634221469921796546344771449928652526155478979522143485451383281573419253801802548871722382543279374384348485715456052733775683533274415952645148348144774623673005350720634323336771744526673099308106096456934349145696285256660026085510487254041856 rfl rfl rfl rfl
def R_pk_91 : Nat := 6765003965475231264302589388134118472318461346471977270560591258699431665221256614398097910234745763308416751076970036280592198427255050945132949999890
theorem realized_r_91 : RealizedHEC7Vector (rayOf R_pk_91) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_91 1985159428 1984971553 346927594077086142893206396687385784821960112495250959493795119156291016541733757558893421939800577838882667706162023499546629179376492604895578130770776226153085217826919538303151442031320721011158158201907939561451685095821072879682897891161800551191068082820421596045977615778916408111798284662243131396 rfl rfl rfl rfl
def R_pk_92 : Nat := 62617237834224491068590635077371534660336708149596888388120696352736238650048168343399480562805475777924375881667582724201142772026367682923191134584850
theorem realized_r_92 : RealizedHEC7Vector (rayOf R_pk_92) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_92 840393988 1126200913 8465298475131259720115873809274556329289931529397831517455757189005603402509055721664130044274946764301253649627235577017220294551418072941662743937527687449062433244192285108621291716836812883556443288532159354474955429457585894505060220554649137727307217881925769920024429425084972407448518291003604996 rfl rfl rfl rfl
def R_pk_93 : Nat := 218228967165850595998429148394654507842328667314236889543607564744719559529658853542903106053799446394785164633677909909349243160820482644108311073040
theorem realized_r_93 : RealizedHEC7Vector (rayOf R_pk_93) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_93 1984110853 1980056353 346916878991014289965161639002195432129730481909019605455421550511176640055524488017016552830645613931268397054319559400578708751632855921221551248888621950826756901316234977509635253531453714797617369583036826007243275726433272202378699709067318834090838509574132839770289581307805597987980439027051462661 rfl rfl rfl rfl
def R_pk_94 : Nat := 218179214295364430048949175800337985907494818381377889797218354971128284734709639198012769455903881808302203652424617789281512897832864934335633953040
theorem realized_r_94 : RealizedHEC7Vector (rayOf R_pk_94) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_94 1933975813 1946510113 346916878991006805678203782338542755086596368941099235873137710767097186927103927959383319932775963237714605695170075069235745297605899763044886453439941959158737165751892953523841683257120381055742720548451371545148306089408316648063943863989132380215852433446017198468848695269166552948478808366566670341 rfl rfl rfl rfl
def R_pk_95 : Nat := 56083296174250156801793842142114459001617909946913564216188082362237404991676867449900236387614525166348350216534292266851469077303209742320697084018960
theorem realized_r_95 : RealizedHEC7Vector (rayOf R_pk_95) :=
  realized7_permute_pack ⟨2, by omega⟩ R_pk_95 927097093 1661301793 8476012089450601661015844077678348295420715795256486160594707620154492622699441381252005744971876400268699975196337578430760004148026828307718426278466346483971229945957844915795196011996031004161598700934012811751818404911015654290836826553591028827903926718634523217676279004463009613501065452490653701 rfl rfl rfl rfl
def R_pk_96 : Nat := 3491622709818013703916718519732065245406417899865326740401077161831655847498205557433284482113099840941980525950904910516618884737109142158267496075537
theorem realized_r_96 : RealizedHEC7Vector (rayOf R_pk_96) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_96 1985229328 1985229328 346970412401428223516405027362436176388960870557221788947642437855439803258058225471620931125746811612274614261725538085605251374605824182049734182707111696350760804008524556447178610003870852434394710097530946651948826369243859928805949294055545841913043574453640016829540625285792411882332225797439488256 rfl rfl rfl rfl
def R_pk_97 : Nat := 3491613929899692615807986759855671310447538865913609027924031803449133739411557118080789026986658648191685078154553239370884039155863281144813565579537
theorem realized_r_97 : RealizedHEC7Vector (rayOf R_pk_97) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_97 1969500688 1969500688 346970412401428213809158648819433855376216315041584334966962371912000811941323107872429923811204580846748564125355327726052420381822073440444700294396366870057335213383888148470023497675039069916755234365901153401277593557038775442692627969018132722150706706950259790784122072989429417552797248366647050496 rfl rfl rfl rfl
def R_pk_98 : Nat := 171089212442840092435952554169047273179872482086528945686062578333308041013460601352969613302034724006649875303560315582758504233708877276830898147365137
theorem realized_r_98 : RealizedHEC7Vector (rayOf R_pk_98) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_98 1466184208 1702113808 13833849096390988056277617322323889015061310982111230972140332729722222534874191584400669561533953632415805461601581968560370734769235597356980281094058758720905594697674504197906514471165815600330652506278757365196781445322445436529722686558186837410203678519446471573275603438748488218248553936336322816 rfl rfl rfl rfl
def R_pk_99 : Nat := 3491567103668646812561417373886819433595195800687541178964710642322381387230670751485735089816543136396487685078983974517473612848076306522050021822737
theorem realized_r_99 : RealizedHEC7Vector (rayOf R_pk_99) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_99 1967534608 1952789008 346970412401423243699012834802245496851003891035207896858768612271872728170563097044363891038348409930186150072400441498352637195629776482980155690479264004606743470787223257467123980228305759615245411516078614192906207902601075564549822197730521296980067360762051473797854272914910854148523882509813022976 rfl rfl rfl rfl
def R_pk_100 : Nat := 171089165616614628759432182107098928654328064384210645752946378816918074001062256459646752249602531841992868977110756522742787872594345732307333690691857
theorem realized_r_100 : RealizedHEC7Vector (rayOf R_pk_100) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_100 1464218128 1685402128 13833849096395958166423431339512247540273734988487669080334092369746525563423242766477300344239128410089601974134751775481536397954922710227206953944977623310986669386893994239692107511248782136257812603320503665804825379635187183688722012048960911367197008477684773531901135077296552361567692736522486016 rfl rfl rfl rfl
def R_pk_101 : Nat := 171089162689975537279649658853224745718702318935690052088378063215393004066727922401561748371109894151022663087867513949112973909911795180458125933154577
theorem realized_r_101 : RealizedHEC7Vector (rayOf R_pk_101) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_101 1417032208 1417032208 13833849096396880354829392924008515344162119032156427355833750793092124178658218847652002727432082195334552837198699402573864153139228496065130647830981750543597181249013606592246737433001747192748861177530245038813097084992256972319255712439309908011398018099218614186175664482077737440720778689268285696 rfl rfl rfl rfl
def R_pk_102 : Nat := 3490817883971913960616307356341414446533905323395409568446092712340293704050377329084504282444726215473874744188349752385313462045709717618189457752337
theorem realized_r_102 : RealizedHEC7Vector (rayOf R_pk_102) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_102 1967350288 1936015888 346970412399514721403020252201915823169433072586655663397944255301498691196408824046690096208697943906592503610662151624419569718142355840822616581421394584135791908040456577321880698790215680996211647487887437938670837426093734560209252218747197675121264123141265583253403133754460923101469843954983895296 rfl rfl rfl rfl
def R_pk_103 : Nat := 171088416397007209935106228957891723706698575323170407617361970787802416428999444975157443046097364919116018303759131124193586356943109368249205709144337
theorem realized_r_103 : RealizedHEC7Vector (rayOf R_pk_103) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_103 1464033808 1668629008 13833849098940654561080208139951812449034826253223980361432199425618857437979551661789064609181002852889517712161165142107789318578991912697088430360822650411270937108293459687929569959525965925902649797650879356416045318731383275717481857851905183991693443499966930692807635211461853581300917677062226176 rfl rfl rfl rfl
def R_pk_104 : Nat := 59356681136983975563096947734364158036929923651872951046309140033793826779926850542205299091846502010691994681404517334296968734938348590015540287832337
theorem realized_r_104 : RealizedHEC7Vector (rayOf R_pk_104) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_104 1165189648 1399276048 11080029958527509409723943655460738656720993520903230351103468034335274788673914366393890646278667719219360423902564906911435885132862590233276969835825330156464468164259301141726365724522244428935354249015146154703302850998079664679732811964129864137892281132335225431503946616914796666283134911783239936 rfl rfl rfl rfl
def R_pk_105 : Nat := 171088366644142654778803333621003181566268239343945168727608353525575371423539454127768365094987708789265868615705849654384369103215121101929228406882577
theorem realized_r_105 : RealizedHEC7Vector (rayOf R_pk_105) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_105 1412915728 1131827728 13833849099182627091558149372680996573561949482471295272143595897322320631323435500696959010435152250651722256073165058520827491351922457616023322569916734690547312805653969965744032351386164740555604851596790678479042389432660898503493468539343869849672738438029566188039235131440892848638266541351239936 rfl rfl rfl rfl
def R_pk_106 : Nat := 3478836222103069054910719582812590875258329941349209655131518879539577204688936385706333898613732963272460456339110854984911972967657801031079022366737
theorem realized_r_106 : RealizedHEC7Vector (rayOf R_pk_106) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_106 1951606288 1918255888 346970411748072434663639012746384885513849153788601907244896411986044092867889516874744209562786528780840643473584200303118417339755887640147254643134231977477973257222268344419570303726275112382314410081522374085478422058982613529765848956901617789940967120241904919213357930594882806270994097909115781376 rfl rfl rfl rfl
def R_pk_107 : Nat := 59344702401754222137173888629992540016376422303962953940071638049566424274559458615560505103454992909778022836118909270914112086436051695391804933345297
theorem realized_r_107 : RealizedHEC7Vector (rayOf R_pk_107) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_107 1196631568 1649885968 11080031098550562320307610124887228965056939705818931446194338527874551057375048195826880158271589651515848522842247178438834806922355524098249709135002686929709603348529453549098006946246804732562253593241609521002706370974923718932900075269443834032257077170547735557205202888497114117695517003302174976 rfl rfl rfl rfl
def R_pk_108 : Nat := 171076425956649417266098098568789459499900320384603420497126496829276277357841490019902158477198177504367851927234118674803151668883856852468350884843537
theorem realized_r_108 : RealizedHEC7Vector (rayOf R_pk_108) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_108 1416832528 1383482128 13833850238965561555722176321373159377892096041114557050235527769797296229749845994452082927732218895398786866223018085375854263881032955201287113574782764053733518384361341748640308161000604023557794988201706652521096306619922892536934330466741437415508544826222565842890045704874254823794057720117985536 rfl rfl rfl rfl
def R_pk_109 : Nat := 171076379130423953589577645276283972636015651780532419800132892301472890706964516603565743948675702828915875700111876444138070751913313067977483557539857
theorem realized_r_109 : RealizedHEC7Vector (rayOf R_pk_109) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_109 1412900368 1115050768 13833850239206611897794155969606075698530835226666940019941212279120069103596018655629788867890017006800345764541678352157810424145454847709456839024187236213437850384200473177367758686262946924271567582922238028363764523870632409724459979567295606155428665925984298334848458378358164475893072889060393216 rfl rfl rfl rfl
def R_pk_110 : Nat := 59343897575908471276793859722530784158644432182953300962707642791586942067827171812010613790162837022649969847141094695024063100264309457481355775508497
theorem realized_r_110 : RealizedHEC7Vector (rayOf R_pk_110) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_110 1160934928 845632528 11080031163687272731925504865983126847009638039384297733479098158251537784905649977056434029656367266274254428166290009578140082700144991762566328294326444880808622128110530606847933569866328810504025228270773518187356037403710101310817997446091307549112048750706003815217222392461696071302607582165074176 rfl rfl rfl rfl
def R_pk_111 : Nat := 3900790316696220763833647028161067484815544166062937228416506690291065926140781329560289102015439957265277610817776855682279264722985536343910672044337
theorem realized_r_111 : RealizedHEC7Vector (rayOf R_pk_111) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_111 1984110928 1981104928 346970245142348762263378192661900430468870928628934277612528460444572076554556501275466900742211733235235070902824818024582045271962753622224147603877650265307396272830985274227778053058301136250531539501107528624128535900093918440434743338680037615420425030936049896080325733594488814020254202791586759936 rfl rfl rfl rfl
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
def R_pk_122 : Nat := 56083293637829308487784045073914902786948407190206370869857261823379929064861138013530222173283779168408544662876891749293295341077947817780623115878672
theorem realized_r_122 : RealizedHEC7Vector (rayOf R_pk_122) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_122 1160933638 812078113 11251261463320614709155904614430755010091389569031778769825002670874691241321762510272328399451722655143723782833684662252460801225567159121178875238527548621220600862339326764545063455503283067924190832792184814741711177643590298441318996591794882818670424992009948346529948761038766511382316980606402566 rfl rfl rfl rfl
def R_pk_123 : Nat := 56071311975960463581745737274225283797028794617934203156390082917634824326069837846563756817227138749383742715687122422781450362811841800205528118398992
theorem realized_r_123 : RealizedHEC7Vector (rayOf R_pk_123) :=
  realized7_permute_pack ⟨4, by omega⟩ R_pk_123 1129453318 542598193 11251278726540985182435295801027426426697027828084689961913036765565461616401006438016450174136389917499905993932936669211239595704661076244846602695183160173823629444330819989842333078267463852617557341147241853257535287744291583793510212193961811544273956187371919774936556961585941587404855450158366726 rfl rfl rfl rfl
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
def Rp_29 : Nat := 18950424631357851362792426768503109661552646639575048785680972174360176916874971622067401362074463592657254973475852196167524189743874027326121113784168500788394843606119503892121969025095421191366254415732816197274584931798730715606879881531854816737490900508051804810795115087772783102830137338781281529650822121924761738711641939161134210884107554187390465797213312254977
def Rp_30 : Nat := 18950424631340632899756862627715714827252909087943037731479468385103466532619825755410087543839848985729550142805543084170721059625470005963896567510617103368069106789822817484908676960197763476472336222712648216640572150291017610378235964071792584248380107250157894538337989684729934594625010934547180010294376454184455682082152006194818477622601960917197688928662115582977
def Rp_31 : Nat := 19424185265196681978119850712715246381772446133205506319905925036654332139896776281812181724729842620673382598835847409266526309663061760025847935825417685194296449136345879579539727967655320849923330486191978055526757553872162374054284491865505437122666857175433960500031604081457306717984810331031488642271719484091842432032221569656748872578771519340534737591063803436467201
def Rp_32 : Nat := 18950406594088058202451569331714680916625648072482916548037459600072101347904795646410969611154951458397030570014245498417655469961400526187910732439322366143629865720231483681784162667514096697629718508338817387406681598554888136884592979059277693436366939326132655317458992498747690990869760129602013180815197835901363390687193505801150961450224248117778420355292534408193
def Rp_33 : Nat := 19424185247159429386624044865597412903362494825677123623284449100018655044649959444906887095780229255480939616010439997060822477570639249972207716633723693476092494192070819362111182053948911139811272126770312365276247581083364552135485865629372088111274383936517062626524368555174846509346163301975686516233533602006893847658353399877044676128738235107170069626917781283800065
def Rp_34 : Nat := 18950406576473536920068408303008229047829645460151935883207970074860183114845754360039951093835201359732337994943406161285397381273892765713889187981838792644113799972554243846654427648264176755277921349213967842203060261375365598793334432987674920664081258228098433888345156520118892883782058085101260754641379998857851425539936407591998404105992098713210016395714495513601
def Rp_35 : Nat := 19424185247141797663677126694249751472017969914433896118183817568312859193916792666870294023689690611731645776802586971922304674802886049776378592868485628746784916466661893639089489731836965401833797900167671800402555232866646258207761662742330668446132008741738948394701046319380963117683723249309741029413246477867791989424517846140053480079731917799903506033756809096856577
def Rp_36 : Nat := 18931936447434349698763598168632006366013963992928830685825645509587678818788647513982981412650067154636385659576351860051551350705253944087276371543580976938086808691880883219371234204331733806686032260492651171656795135898497144884335130124530077073555851698002649491683567690719040234229741793892804798853464561145656444269386453988168151560061736098402697717780896022529
def Rp_37 : Nat := 19424166777012775694918889488853167566806352556117474534584591693311833273001808822131455381952050679281772310891389718773453404514261934813797829403676624229985810958043159370015973139588480450297107044239994590409320987456679286275590833099949362096048905858873732407482997405000824468756513283295543878530337600308248667475150464125448897703704473404965330303089492171423745
def Rp_38 : Nat := 18931936429819845214880959641526322687300205026989686129341718427096986655335243050665303338730384907356020223909958640153043285487246622966968211673067407122374716426520520111861318328695666141448093594560107292247662531465007195686845530476123257967960928716946326910320068072015057510459754866467673336781239871643890882927100319424500064796920453991494485601352844050433
def Rp_39 : Nat := 19424166776995161190435006881615707395718914832096104802677411386204211038953385129578992328859146178512669044929726566490879219659612523758427964800986239262046946031114065457888470108989594061920972914728255540763260477163175275261845391794449677063941374024053246930804479542349529592042700007018973496576563429332559601545734904630293284912573753124360656768876319479955457
def Rp_40 : Nat := 19424166776995143988770471840007077063520587256193740183798595780424057262117363579238445752032997291008845882314538554629614272529706598834365094327964893539022524820150208000049473051475840937227985500079783690936661358931132155751497300193278809655053290226525001307345127325362941063303744997705120200568151765517256651679464569446324757485912093571293594544314062036008961
def Rp_41 : Nat := 19424166776995143971971971317505506135461799826920398030850471937059037580683967540031293875468979228081009065665293641131103357001005574779402454403009582028187731733765766731947667282693888716021761024041727227017654815579742870418191970857174519412768298361972138108051772841331719135430319409388357225122004185212970603786504369749399555098112804437241668463533779248480257
def Rp_42 : Nat := 18931918392567270517575666345525288776672944011529564945899709642065621470620212921727272957290648573032857062854719486396796047439003673423129767858080538586877989284931491319905159354026806917342987311959549542721769216469353100706910040198652537197874555881176929430846275050960028077182114528895417615819306151808233996207620506756677250572437474864099311811911376437249
def Rp_43 : Nat := 19424166758957891380476165470387672657023390752577960489325352263116471788110808550013972652873962621076022659716098564196880876191802231622853154337056685900470695523575820658264338666757003836972793615706993083681550492614068363378007875228700224214251546833715624360457727031494856158218177773321075183973255019231355229538625640525554151642945647114133299891101830658129921
def Rp_44 : Nat := 18931918374935547570657463677632210263659447493958409335214278770318218922911662591752262031338057538449745230876150649315269562639953058892002437620919904736362673694624738291201520735388593836815275684566613592183127726469509425489371371047050925032842354676219709586489308627117929724223472394727721913474243932977634496934851899036990298088843287589540517120969751396353
def Rp_45 : Nat := 19424166758940276892790783385651783413994740457829932885090745546938066313569834304672425201321272512239249475190118431102557823257685257521600310809440958499974207746665459783749375396445745776962702828001379669141435653567664500339384465802405110450050447238063171250079489948054816979353725493059994289479841759345940133270612215383600255971815754581734731200657965478576129
def Rp_46 : Nat := 19424166758940276875992282863150212485935953028556590732142597598906949847661799206997890930159807463834414105961212610083196707191548150430715189253591822495227174580934464386657570431739745636330486503634176379087366362561171746201238897844460543754917564888278501022165680798041964532340216159474502790058431501404075652975854159510493944685889847797992049962324265785098241
def Rp_47 : Nat := 19424166758940259674327747821541582153737625452654226113239098815043688746872336590491822236091250346681918929350048460283136518272145411428337718578901448698489389382483517854977050456215811516657422041326745691748905666795369840321145111829455575664827918819675087516121965204692868586657909416982184062125255891314835575012305051527073729811108916339956831930315191959420929
def Rp_48 : Nat := 19405253346839395388823362896765627000516946082532286042779795789789904204472991375959968398142430383365375823694573103740120356525742621435497718626480256245330141279623373886359206915524472235411128466554483925441420015482463773215699762130204844110181604017980712427468603036640911235731047302192022538570165457686751089306342407570426852140924033726339709903909008958292992
def Rp_49 : Nat := 18506256439555917854858735354848278789808129412153947589412254470235770878862836998756862721705490874584229504027040134028254293647246981324318079036231645640426882273297625212310955008992907974514215050880310911399370040639951297062012165791479200628208271932648166548534834272687401669444760385786523999781302968048919766241802347043641769458401727549390906870648013824
def Rp_50 : Nat := 18506256439539119354336233754080088707564483020317839243849811749009701273226013925944806545724572163298310619397971308095119987834285106683931865617363056362029901024583267206976922699827680567811020361247121684602445514688006159705097047505692730024110307195765950340214431573206720139295233579073828476510814432543241984069874854197055433073184409920168453323074044928
def Rp_51 : Nat := 18506256422337454819294594567453444490070577780142893387908465213525386623716970341424010688814412883603584362657467829902785840439261487925922382609596220003190158931810446574629723441897140225979052761895899984886513309802375455716754187806073948691580833687182235810883071475062581509315293066020819135725353746171298870377140711733853628000604571338477017100635341824
def Rp_52 : Nat := 19405253346821763665876444694097733922003960403968563936403161863167364317099099877843810081206367729525608534836193299166101767576406507248827559176807623352487025688081837359916049987858939523887035427682024619584480166078177156191811124127712839170423924625247890043457882787676634777453127237798086157757531224629435414320698683197388299211414481961637463542667805822288896
def Rp_53 : Nat := 18488219186964422049042937753046178080303467560196655801841026717644516558195884987914425105988220528963460244596081415270402095279054423173321911637166839863789513152493588686692331800802201970369271975145729459492453730004305951575642318060307779583171578313659654051752784177348120881974618297597769332911499509995875239230033227484196197405636115454203951848326431744
def Rp_54 : Nat := 18488219186947623548520436152277987998059821168360547456278583996418446952559061915102368930007301817677541359967012589337267789452769543145273223826327181407114743007901159401013718867437597264900343256437870533768689389975980510649341262647265469284782177580537985783592888844294784100144291544700059162853614643415003009190959289715546937708380747827021712249505973248
def Rp_55 : Nat := 19405253328784528292843674442440919514766008376506454161569925930350314106238381172021255617269958537647153037541850694921837375834567442206966050153804154408063792786585009626234910667349706391543180867721421194601639416741047224292062328595972078759292267349109554726839067606076478841912876610764939446099949390732234478014793373304117929800324587016939259951012322991932416
def Rp_56 : Nat := 18488219169745959013478796965651343780565915928185601600337237460934132303050018330581573073097142537982815103226509111144933628414988407420889963440185506491829681524050608288403418399459859203076125094001714034082254277200023345388551191515094596695458703973425305536635572576555759793580467734058563230590574167417245898656123575395834815023298496313928188325443666944
def Rp_57 : Nat := 19405253328784511091179139400801732888121790909740655299466291157205096919985977170448037055053550357661781758737039925649043503804624293013533536117243242299220318208436794956200153192800803364973544973444530200162144315266915751347624825592252266889431049234836684533977735340632946945137005059823056041594594182377022971905257579652891737166600350708936912636834925026214912
def Rp_58 : Nat := 18488201555241475130840269859967665066806949989041045116410154970241968849645555012903499153397185945851612128013213472950791452861721483096495453317886017017641387329914873125058571415990929527283677741489919728292155570349227109818551281505733084264902686563648441895703772882562207292179016891401490506023967204344908858783735720029376380688759063778550177908941390848
def Rp_59 : Nat := 19405253328766896586695256762274627204443104941562620505344283444732852929563569600273968341963241245728139950040542665186490749070562767731199832557855110097398781724011903447753057233542883760795967963538084162560982721921981048158968917250862868000740142783408706217973076560207997399896318989812618240087868109160726715077619617881351634342244350382374051430780435116852224
def Rp_60 : Nat := 18072533255918361071774670371627468619388006110793590026936233221987442047752540435579990610289258260972805823293387863171313005392729871986889228714611296779728509026209656055905810579460401982886346429909983271864547237695676446874192142435623728330492124610938745794642045210917208984627151178727286152315045497660272273834707617950369475076801686946456412047278080
def Rp_61 : Nat := 19405234858637874601138486993779437608405506781193137398900980894681077414969056350342325094378349142316746201266949288835701519855216106626145433603743734101910736315724243546227509373471427406695807585659804037786724468504159201762538369191765953008278999721018317036470112369345863423258753557814714702577812003100591269673217987693883524130531234631952630003687159730536448
def Rp_62 : Nat := 19405234858637857399473951952140250981761289287287897223979808131440637255569920679599430518100196518170055522605392705204486700676517413426074866523037051768382935695507473698846934370677854484659727355504699499761633477318880054009597529640043025814085201877553463280641618173448619468682661761429817963552077371755439665269246787260599541287735090048286240599247551430918144
def Rp_63 : Nat := 19405234858637857382675451429638650213571207043641505387871486673664035263216052849259073223567963607843153405647508759882606337242558718337074784917015682835502756375097690064403364214211325885318624647461975589512250629776555592121753575702001960822105323433636597168166906996608943963505953877971015964100015925099803061540228754713501347482282236687390509629997570507931648
def Rp_64 : Nat := 18054901549769943391608378061304537366516826791291250158507207045509339134245638236710214000173386435043573869494271476694976414344657104968789390054101031171901339653150870268421821297044103839126965041849203117129145921993323256760275734687242231926734417455112124071759120836209565841106468234431528505947664826264734211727571517269142011848981164649803288364974080
def Rp_65 : Nat := 19405234858620242878191568791111544529892493284675566268590577103683444321342135789803915467595560043712573582279481201077017126812420517302755914501626729264988633401759522347721780142629441549770504555868056804301293843262556324063405302572158784438953191644227857838569943711899295411712116063601312860016456337084890892336549150820479152773449657808088592840012764214722560
def Rp_66 : Nat := 17648958274137575810776259203827861854974833999462587279454454255018467293627394272598282903040814274314438535552718842764376722524280919716993106392497587853474658217480997958887299121941395233840721546042394434333488799679615280749033248820239872448949225050766749273966810796200926998356891368099399105772692153017339506974747556454146504941985287459648936345600
def Rp_67 : Nat := 19405234840582990303494263497815543495981866023660106147431842424750031035829792500784277556864882522625019244099701735612831004609830399526837123041724988183507085955604913839183708207180946608384412975565722366955203261274607835453771260911309470004129221198794041168352662042934119158347893717827228592341259090316277626333972740312591856765208363382551600194178033622450176
def Rp_68 : Nat := 19405234840582990286695762975313942727791783780013714311323496862307332259001285611976537867735202626821101685646364639486756484814739712791455563378000049702120418730812789861651140343694284814479485403617860335316314337805422571615814125621165223400548751122159955755957075549903660194829263956309308198053733027881424497114460830178643855233535188178828084251213698867134464
def Rp_69 : Nat := 19405234840582973085031227933674756101147566286108474136377640920983784775648708875068121174214641773008444743217574780412170877446871417824725470238487939826397357053766176958629412016772817743550103418715878265122550000242490733128675391433688029060129272759755393340573360706525491347903639011009801127217973616971807920202964959093332828713551394660418128677434321719525376
def Rp_70 : Nat := 19405234840565358580547345295147650417468852527142534991821156993901316576572486424682195392276771165701920427652832025770478176711010237264041916285205898794577590279312986305257359968966527584664853694182958880751100293493024781607993889404788774502213073926444527050315482800473938254461664559217667033186795210274580024817772193992378423346114039580299114739207129823969280
def Rp_71 : Nat := 18950424666604095624935386735002634369987256387476289240600452886225255847238582264087274544484283241026020465431365467305778866699395548331310965866581928436849310868305136629759753708954900615325030350137662873653400616821501373882945077702963061455998298894840682294939820119167267045583111666669625027400865724278952154831416253206067325323185449626153335928888302240769
def Rp_72 : Nat := 18950424631375086657170156615259535899515477054308644753302350598916611304445092637568360155170812323769650898328520401449400594655524239095201306589406515266067394440811752557730328133630423170514804763148683279986934327696426027343855271388351450753689721965373295456373766715794756654514508166649901216450436317171405677132339106833756596658502805799468970760145235608577
def Rp_73 : Nat := 18950424631340649731099028379563948096693141263849491734732899668347240411769688924034762377743024500533302616526202895145427478516385504993786734046403355100728390679793070322643848733310927595897683945685877337714122466981167310324207656628918258918131031805939610361513819989947672821451093090700222814559127899838836783012500896716824694578538386144728839307811332555777
def Rp_74 : Nat := 38772568831868001391076642860835681894621379319105758675239624499905819995630654667086010064810530770425418672660939356569095288306979241417332439514576084573563416012904845584411529981806746233521182377073235464760231053201872569334634128429434547262327613501938442539481978473086267401766071983030420554766717094645035408268780906050927028543189645039912709335648434287281153
def Rp_75 : Nat := 18950442703856670322240727011351182744477221702732519418574974439091897865955937101775239063893438151223187398552405339294597033987196446798912007965194728503563483165089037557369967263376702466795692396301889585799678864832595748869329763670271611399554452242890177011746965617115005946344711967880071882358944534339054311870998517708093419494890207019674375834208934298625
def Rp_76 : Nat := 19424185229086930567681001382295422730483605130202542517612703680870765090740857323747147935117562887153771070044231359987865797746917906812903201020714876370247889268652515413211132677403075683816981050138625090914348199450141862369303005940503869464180511144883621364158035395973646935858312280605720675737703673140305175669650712524756594779310710465005799630264970833298433
def Rp_77 : Nat := 18950406594105293496829299224305548823423396200691815879587285984893198502521703250843439644032427876433197174219614809706761428774096689063537774926374189003295108307162639972556535727399488661399122714154668135864598627485687728835577613099619828892004800919033883998431945831163372983373921035852304720289834192235063070030192640672317207203158284815540118108709551342593
def Rp_78 : Nat := 18950406594122478362863818316056965608723728746064851390230176361818434398562203019013402179901865775807423805762994383929385233125464672591580004612664241776641556250625192030833438665530223708097039312393992765605988732919554872495512105392711671947826011639436644056414941337544514955383200391066993486746741897872964939612991607375355168379576084766478837920691730252801
def Rp_79 : Nat := 18950406594088075033793735083518153989123658649059804825385782195636488150411784943667000517853395908985604315395915648391640997194430370813280743166277369051761614133010113470147733654674917910937597542170441911243179961403348287863784745194822430644156006100073136639420173135659449997840400666270029093464485722861845791696991546585804912783036179885607646785970339054593
def Rp_80 : Nat := 38772568867942506607665255600074490707558856792656201653064679049562668376983855022402628625300882944235086253650775667024434420620800170974826449306714100313216866102894671544123066272351371508695193543018682185276399547561982816402731140931821937231180687529297255796005157974931833519828108517349684580500525088718874943065063074477243364147414753183428858148918108409037825
def Rp_81 : Nat := 19424185247124183159176807213753140370738935536297659844556981781658021387196116226410911725131966071000882396892814153757743554805110639908922203712538393193717222221988267736472775506969123832589074956085246588473011149295591008335225365980956593206962049907380610479640407024411485023652917808354910104799945567809405982946626604911445791743790893196986414685081644725961729
def Rp_82 : Nat := 19424185247124165957512272172159788185763552960105894972937993328792398923338480226841353829766380024143359830102214615929689889762915177297569881868820399803544081425654346994913934118190773496453622132731576690885072772583572617118612692489663547372658431249879726306930751402320181899108476983860087557501345518738325309177996016275841429684122124659026035483703166871012353
def Rp_83 : Nat := 18950406576473553751410574054856462317269877636058389886461436702189142894984824369241152847942833501244293348293909626198169702421034395602644322793160366669169708731998396577573166326164712820991646779128291708138220028905443492883204223443304560330117231873869250193236535791699846413445563009383602309172597288160224409331351474058774775521974496471487575596171500979201
def Rp_84 : Nat := 19424185247141814865325224878259331777543269903731443860712929748503143507125006119414305552870787920851231055226665034181602733941402751663409553522375924386420542079086597568230250132642139645314804877199588647434590805922546671086834514905275542218795922345958042077771687156891582009382325655771539236426694643283429076570488603031324634539754079063431746358522651393131521
def Rp_85 : Nat := 19424185247141814882123725400760917625667704740178059174912640262935287777773445532735960521496965743092890726289189597743240587871352791946506663783538543159277057443031681290044894837017474411951201456984793774682101317696249985097695053031817920261218808164285302008014475703766902528848376590288023866905584188586552843650535500325913708298050971463047604401159972210082817
def Rp_86 : Nat := 18931936447451568194640805559666866279671690074114320867570021778090583202382277899373788236953186254145290777365977143166536778853554860687607903454143866886744557390111304341421769207197266421728626867179185967007762389130928919323114677973880998842459934584941965631592783908347185771378597130976157235442644805635701087880284549493075318083794621818988458782767298117633
def Rp_87 : Nat := 38772605808235779554149495225342578860156911321424034471833668340339134579830737914494978435873146977499989851378262777553769450008022348180472492307420715798745386844126548814840275687241291849306753280627264158178182318232018066470346549652982513325976145744327908381282368484247338863159112978552634631675098904785253394692951280009424074386446900330034974798481772984139777
def Rp_88 : Nat := 38772605808235813957478565308559839524553566473228763709591299551853466131578677285835894609271015444971297790053234804770020415352347021921965488683696538205325227278722761162238052354945563838826512568418928777207983268190965055769826060472502174411983258094694016701267605210651133449836736671997190170818711236884011731511844113299390703010279653895438494543873456481501185
def Rp_89 : Nat := 38772605808271042966446330523034759866728441921271503173405660166068665657390013457330578175664991749417531593625530567772987889210343953636124161732042130504386733902521728853285454980960895606879122456558214899994992408613251662647916990187434893319323258572589475619800752890927000611844580636511453585733121030263897460446731407102552348521626133990071982333784755685818369
def Rp_90 : Nat := 38772605808271077403372401651255162387242671931622916717059539064359012573885988333013333928878450391066931350756968130312644395297503654147119688567872713465510860628515100029665254646753344695994054531965678308472899977774713861246076210559347807842231247421457813980617879578986897388556381115151520104914637353101820962915919725961098591873894838154162626492461439823904769
def Rp_91 : Nat := 37882343023907886585942208319311111747903731379030796918370123677152607402316921612469543371711360444876205091808673728662580846673981104604900925530768884397526334225651689273846981837487761614691859680155427633510310120110670316338479843978976146975478820004210973276250761037114850068584061238515114125895045649834595359881835521842344587191653965656236214287154180785154
def Rp_92 : Nat := 19386321410391961055972378321932600259756417938978690817922616922075257630029275123441774826137803522525783501081612169157680660970384192454675870958408623319263698449549320910931149881867256754231588118554031254722630437357009840719687101649723317130735418004298155749523121642634981632806417338161109172321932863800964985486081527235259366958923400744615460979033389525894146
def Rp_93 : Nat := 18506274071295696115227155096203815101740323271159061455532260491947463687743836491574724516319541083364743664250598006535583006592642981374672953890465185470830650036043380419543912081738268074651250362878257786919805557118998147365342612394082940987397585628149595365867364348731129693800827518366031630746465098490828497225075313215508169502666653289606974842990494720
def Rp_94 : Nat := 18506274054077233079663014308808980802002771639148007254028471235237111577825529315107047639872893007566169524650603339587056481048703452047198144986378418948496594830827885048373109407386374052549036383234778891345703355092804992750508361100024080711157295462016772839158535532967900542663355121985327058373353689238931297125447455792044430566275282419161999713890206720
def Rp_95 : Nat := 19405253346821780867524558914111796794217326968719328935422088695788732690637399182531155339862280888229192568076572788545187161769762764909419896296782488290896981736535758649304435862764451954442841006489321599132048542147377047501188881241441032265297598362919811620032573716658338825381474919129026297603955147251528135421201327387923195627996350547812055988166514892080128
def Rp_96 : Nat := 18950424648989574326131451061519942591174239191991162202923925590039858277945805510514524872432508327265547389546156756490702602858693659151474099063145797074577818709478168421644241286662585592384246218536194636714574950178414186455656084086416431763108392502766430335955849069532553607099503421790276808664792040325240194057970956185524989950286066458698010552766273946625
def Rp_97 : Nat := 18950424648989574326131451061519942591174239191991162202923925590039858277945805510514524891002067621383657902551613663892883645150349367958574385945981360038042736224107909934367027572302634489805450862841014252981430469809759895676386084156451694241940518570728526118150412348437044373783022255377269923108532383496819618951739185995739873595045747138475089616418190132225
def Rp_98 : Nat := 18950424648989574326099347793465532674178351967975812117155511230507766368090422943708826993647072473346498547028600886732996273852421673681353108842670365765195960308960668763263645386770694607379140610794474118538043350318978683954309814639293841285718858305473502262334914562870912288258622881249614280838275599338855136437660429728152577782060423469146242019573294433281
def Rp_99 : Nat := 18950424648972372661596409422333315946956745286750987257067984243504373963296296466930032617988233227521711152676659889610273468701774475689277518550594007833458789338936056595703236575664760553425329205254538272260731459302675413446795183075285284564142115625047844580764670087938100850561248207032672773664972850580769500430342383175320180798764971241635150243075269329921
def Rp_100 : Nat := 18950424648972372661564306184835200475850803205052506080561073651672287594314380073528161208875122218363088330574053212107675716594534724642968803856873864489464062709864679381055956427067306336362421619741856837249341435825198139459634186185178631471620390901239998236602450909319841439454307718756777599145217530508880290017634198109787441406535495023669900474245431952385
def Rp_101 : Nat := 18950424648972355863063783683264272417063373958213713789509711896224206061369752494765313854858403955808341752031027862216525448218362269265313728686867764288401243047796304424847456391004286762193786057426474599655669714537493855868663891193715898895964182360385097177035026186352571287666977128729463246323230122487529782818522270009543042363903049450035734806988619514881
def Rp_102 : Nat := 18950424631357868177713770895227632268242986320811842700584057161013681799842892003641561935378117058703483025051946690109873152315748974899020360821901511110451814986463554105622373631916201101241593163652916088833953088428343081163386214628861681164941202907727062963576089696583145326051245665646252598412661847503957280758845313765255963829115599409691533225701592269825
def Rp_103 : Nat := 18950424631357868177681698947375029388440869971587124607856981154296755286936521810265394114065254201898738850446850595048828152847359189973844451116975253446566973200121706848370493766689606756558977948094384746457327612940601422644469253208936393442956467083001061704555534204575383771066957691379956950661345526574607904624040292073753287223028120695233063883191788504065
def Rp_104 : Nat := 19424185265196699196599291062476659971318057352735102241184204744648483303794147019956262765140028698958077683523704374323496125931628694100913996887019456324912505255833222282933792970739316867143037064291177522356323499065342053323604855673720832484613108852959579274782748227878453183831489137835510349788082224093608187821917675797330873671282697425252941655183268521182209
def Rp_105 : Nat := 18950424631340649714646134837173769131325891961825026280211181797002744819904634623462084340359703462831011760742858227071489275653336577599772454793391560068695243112478455116676975571576629524378808920896311018664027595722609205988203136530015134818121006221980855555645534319623081219147592662731434847606582589798143881514845051102841049925773033861204341342196533822465
def Rp_106 : Nat := 18950406594105259883407432596025061977451238012568049300450923490539864475916588258466276151857795720293825100775238081539644422006210569879626031618925305019235493285933794167632888490402237288338067693151607586098420929214112734328282917388894943854598573308716476865842105235977511445765628402978491593186425029938101582408034782234799828753905604805294814422774080078849
def Rp_107 : Nat := 19424185247159446605103485199698680814622190329373901131117675512283766672197840485647043036160809873746870453620162868449389169278300642315894098379899252892642792619744923697598612457297636107695036705057577730358172130628236839211420471566625182631058722656966219611877963467457303367544375440094847274355729172127178894878143158769555493401168094399228616681703858130387969
def Rp_108 : Nat := 18950406594105259883375329327970622919702133196365635720037012614789658222365286888082148030923242899019712447135027246502949656526451102488178358252826961942443749489344897429472595549574228937849595296220920840619708558194731767710505479497559565965342958572319038641390418424591998801851990717495660451659396289766902127087204100321020431083163553477372892989946171753473
def Rp_109 : Nat := 18950406594088058218840287719340290721374584433442329658759396952846855495148177852379365003743063021305662891590047889945706909315038501476763091914491141967017244056202870454398883109956461748688493460507525747898921727732398609351912230034370277302404514292597880892845636295037295354485010152183134479348166761924303553961516171266636501509771947250276039119008086098945
def Rp_110 : Nat := 19424185247141814898955067566512721054986344547214460765471781444627629047373894839164885012339233909420716083125413469257426852218403352178044404053337002773583150325176560895473709892695526867758620008594987620960767641239393601743110968665017551101482332651761428852651358547470070363288675958762897555275890936190714876785034329858802847884463627237933277870739728728327169
def Rp_111 : Nat := 18931936447451584976720506436143923807004041225797635654930234285497894086011713752215773154693997243654050265166641604050366571220832163713902173730132533530281297124611303412905154481348088061850976282502273499813948614644274341530962741165683759330444667175839054622119336879400104251790653685716180752372378240703163141272469480958718183335161060731839932663644082405377
def Rp_112 : Nat := 18931936447451584976720506436143923807004041225797635654930234285497894086011713772193685930468135229973959751282421821999466984156872548635424819616309510180348838426325846502366277282838636547332019431788585628180290121201894807378189582904435906690216098446290434057860643609919339383664578943339831608735437244233219307586366492860740411814947619635916079763341234405377
def Rp_113 : Nat := 18931936447451584976720475085296214422347320076055188419736440704491782372023140871296123190438583726172842842658293167661032105086467974760701288734790074649880209910587254120599123191751646160107641449393038905289004725207565369290119278775286285542611755412932258504520384968074917348887253914987646776398002881653890616699492458519995985086255431969610584886701036929025
def Rp_114 : Nat := 18931936447451568178219952583725286363559890802713035471612597339494550179725849679477369552916605913104420285233225055538873918167621703454205056759464252455756791362878579353317821545545076626282286122834615718167325717352321163759336860000936548237322118359447018669917073968358502877336083675122142405582214483412703075343349926939472258623203693840437992864886006218753
def Rp_115 : Nat := 18931936447434366513684910975094954165232314900348416592796991582328774305777071474098620002063774729962635270360075308718727720857517817087943234786912735855739073409023969560501463954511239815258053367023856580914988467964825582344019147456901006188632461569013752623975948177362294272172381339854158276610353668843792092323767754614421009755381363410413504315366256410625
def Rp_116 : Nat := 18931936429819862029802303737634783077794590878978684685616684474729033344584332999027463045208340046959536295926775218806885441148138715055677424583470769537217977931278148783786303329055932978412957008075138897365044737769994706811142073254685492157726846386217213774918233491850791248810730724749787028466198191314522578110648256062497030362688686000820546667957447557121
def Rp_117 : Nat := 18931918392567270533996456619801304639385516536541143185228445049878104961254631040871233969113387848669558337925684092330190846419696976333869930031711389591377134034598750147032303192803331309474985736259137949277341523419685257638099297861269594240178650542908681123873099841198710376039294668000790365520422301476438034837245311988616314586136394543396074117351132364801
def Rp_118 : Nat := 18506274071278881193883028371681208411400681828267364832365670149917131949696735454327398283501493396555043163574164696433001290787405849330627517709020479900807397211581717431941957584846549233329620869230404161399091361122251735403386027610917416946789500936259736498007960222255369616041286528167350310251997374339326181532016635704527919634692213221288775832696783872
def Rp_119 : Nat := 18506274071278881193883028371681179897970767523685158576303592697306791003007338091638554971655017916191076201039129279819743863657575257916778696570920640484033291627935501513165679933627540189080994600616591972358242707961207472625041933761222145685090385555514804709474737495784475562234349196959327099786454408092601508869247463746690870770332393747777615837394895872
def Rp_120 : Nat := 18506274071262082693360526770912989815727147635209707327327425644465139306329093272729623380356585701970191923985568692846096052404005949408070163690058771608317902682221266801959403712338922293949707570608547361308307115745768281979120019989485438871826189433245287480623344694279921515063485067182259272657728453239150355531005338225814124935291888128567034553085985792
def Rp_121 : Nat := 18506274054060418158318887584286345598260381836347628375732363534602840385208615734958945543211397262698480617713553354493542323671098023493065494369470053708000993214719775683970657597352258949846819000208375334549267402250898180233506580276333790762089445830711961403396722997538599247804152006165666293795082801853165408015455658668876351873250011303791262393720374272
def Rp_122 : Nat := 19405253346821780901154401602365245839430707648028718079472431615245130099991652047946526933657315065816984200737030405966251631470861742726612122072920535515752830608714005849647010283562136306723383692760093300708973142038903979679875985439775175882144159060795715337410170818517945546569193471032017827877032202339247437805629445468856386629181342336658506783637048642241536
def Rp_123 : Nat := 19405253328784528292860095264066043269182602549954808233793397539023156013210040210429939822272288004098659347675550159831286566888221572567004043510247407774000673891058864957201475091873674684239646104128929868022472073994562464858634418487041141156713917320226585307599673979035669011927430896581796254064568836222096488823163764923352891711445627042254729607171511412589568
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
def WTree : BTree 7 := (.node (.node (.node (.node (.node (.node (.node (.leaf 38810432668582540132694284899577914850999755647015723107063596162174396022368590431486314568404476324311448437546158817255557143008373772570167257355929823915303015920308276295316723387372610622363070577514646756107640088806409985382375284834299871198893436253642954783442349506620919539141310841578187975261289974308163126176781592063989375818906491009284650116527616191102976) (.leaf 38772605808235779520486826898446712649398143441128319887913189769168399576278304025032682018722322900024137411028578432283188901864386624316413645273614774913069008320460545748697309689344238735459519236859057871400063256712254671732995885250522280143952990823634431238399996417950848427168882010477706786108115092819259709589860538138061816545157306162129521634484225908408320)) (.node (.leaf 38772568867942472137076468052742482959748141866708507970706988200425229657873918979713879643185523922070731833854244857688489323503894449366947089011815639123027764172413819449335376668154757903538714987502948897879841013712162723184510163180616247340188400544894188539625540995012694060848596435447335222446832695474055702347099873046337277913054035473802221704325980410085376) (.leaf 38772568831867966954084856374182224922941843037045988623131591519205753906000477197443060500240663766818824211220285547557049187196901781227348000577966225904482802019925492568183656030438752551163792327103187072710387671677982945891005782592657354730028474187200106271365019065888731019475236781565469625216694724382898276558776864584333640668296122123520652075487935248465920))) (.node (.node (.leaf 38772568831832737945117091128402380920952774385845146319081224920884250511711538289452561653421381676823461020182557071668248952688789483699867923343167544836886566705323453186463781303253483014686863691692640430302995627398652692202242594720989426123963864884116420644149920899942320899317645610028475615844399667770504568135155455396382465241299288223764517730147273094987776) (.leaf 38772568831832703541788021045154549042044581935990457996518675734753077168553052997550227181891284721657449923316309289953513796209777655284313743580242936749906492256774037132380070488090216149905147941072122318347519658605411158751374661920333500412434504914093877982404593655639638858184679212400021520132122035879281527404273012613972356671546361628159287130200651354603520)) (.node (.leaf 38772568831832703508158178356901129851547115472207608838823111170543760283564628280744848555819407794037541799076948343930332236917031798169538030794550928335354214569141046500851151904693184608492849098696149182363203455312358136724540968926393465294436920006987306581953229699389098602034989118169690675463781588536279354343930019023764722156815420350939731675068738723382274) (.leaf 37900813152912636848318226638625772583742564798184552793611619541797938287177483811350532627419475292183205784609685244258486386768156218750130612254457470045334227104233093624819790256878941307394032047001303820950783925084247905955735038985125312297670576496089158240407838422389518100694646193552388158508563233731865705780359334414662105721822030369709225541280282443776)))) (.node (.node (.node (.leaf 37863872859605253437975401232898529652841998590871548484970761323811595782177624201416781442655307498931504119090231393366671150613950845237195529222273029457467826607500100382082504142498180284869152180464067410154543626331165927624610980884190829578401359403114328318954784020442557083527474580373564917062531789611773691155013558788062977564507790353879859686421957705728) (.leaf 37863836785100070446363738317463249142167291006684719379200604235708093494575085276016455513763936241320906754182497551715409612297394004052124303555249411839706238325765009568368893511527105322933092727469402140222125422914414871005146992546201635747620823058296970086609615022003155754409147264345069972490807149529625163796980994554052626853416663166364401321329322622976)) (.node (.leaf 37863836749871061478598492552897394376043585237559536928902000566676742418122348421597119257974003261577146405193329842885672052201381741511904507436433959088126393024708627643746126313645297632540577044409837037419457045762640700051417047245090318175520451440772734385210840442903117276548680147825510895396498824685794940625732915878042851120300363237470343256519661846528) (.leaf 37863836749836658149528409305080435533498542556144375617915380836531203989336750045762725374911708405151615389227520108795018011615350479536767574041786678372548678332031814770772861892553616179717928103313099180873751314925578420587595045345382201654453947171614995873783693202103214895222644535407034763485273914212314637673417243926210810323685991850821032652940746162176))) (.node (.node (.leaf 37863836749836624519685721051661259620651479953327743006663194502484140901918582305414891167792390423864786913161082367119465075114288865399939483197803640952494350165176803223487453031926938094231297947945458185901565874328474742895059539967181118451598554694323541583938700878309666603549794060712588550257599207554960306976494159202895236481265058936464581713934316208130) (.leaf 37012512844641246922185768201782981024902121498274041381742975496035188254841916873631537620149748804407162164106173611670856328054483034840770105045953094779226851944666925248611407012009685646787258754377661901918882440800731959088537072651386390521492870695586118551226510106052440920023309929766420928838379985871521031676416644474904041817572889400814371291449524224)) (.node (.leaf 36976438339458255310522852766502470364089931263607515062514641554784027266917865582769424781012200113667859979839164717999995926591725635463538207911415272391753815188758095387537233860436969364643981889450727891888491463715943919666054316853352836456183748390088332391515490479335199961598914330937441732353834619936234313557996917255882385882525777750730229386861084672) (.leaf 36976403110449287545277088200647704240397731859081473532906020134919524180015596001430692248942729851274559880049841467127270476980922161440708879886869825299578548551301153170876028613218636633899701345637322682894321160027384556346305798537143819313541844950336869709718897686730983905975453007110460307357267681102313135122334397991020060046651708305759444092032385024))))) (.node (.node (.node (.node (.leaf 36976403076045958475193840383688861695355063695600491070474761715564187751219793003792666142954380759221441422921140956140090081034036611173108460621220855136402596142475511625742570404969399980842333884168754904369912790590188697593063856624725646445238483716508987421943705701581956351233633220661410520809419471201108133971518321312050467931577612534817089809517903872) (.leaf 36976403076012328632505586964512948848292460891921624029944525881332168849529865532631729656047256273305455969883869499140102612416297720117128401560355118117670263833180471897936965851491150482647751902290486509669497924148901116108456581999200310987889213568675333578065137576474283792529095762414637256110936726127890924781732577346577379376235409117641193081087721474)) (.node (.leaf 36145032074844967697447039259553692407130978025645889883713915961051553680864139957460249298861063179627980595297393290279892370620434396464155730014458205755260916976012025232043282583979022379943997897189409803825018007694281993943089832904146649478321095090965660177323285015143364362983898268659691361446381740080786368070720625758268167027379105392359270225281024) (.leaf 36109803065877202451682473404787568714931573499616701864122555758044171833074815100859354718607308288848324307747633961057254392899883167745401048911836710965223376350714739861895683658067170584359848832979097037344945139736370836773632819532466663655926195413711562239057745728100489735474548794533997952418908467989611760418526501222920537667202815753239361203732480))) (.node (.node (.leaf 36109768662548132368434656445945023672263410018634251485197173570345922436739083338304080407493779231337797299654323649212310410499765441936105390043572432161717480314947847981651398893491084791590723687408579153783929443576255689159209521667845882419771512894495493784039908287390486928221121695438172079949155076122335222715741155398178987247905768595388658167578624) (.leaf 36109768628918289680181237270032176609660606339767210966742701055988446142119009309210673492233648704399859345589716307754006457437790742301883204648784295036787367024590304587829068214346826643210695217080553232099119066551661246199664630858594053699110560125659505447329235914525667766141695080483044195420836646609268481232160720065016972047104891716447577128828930)) (.node (.leaf 35297882885590788767038124276907902741338845728169814339553135484336604488908251729249093791933912760851108501070857329404102984649684666350594025191577658713510563392841510481345062039737565860931397918043643453472833458734460941704510761641452436561078268618220021809411361088536479098033111142744722088916835675701052771615608575881333606246247084676330003890176) (.leaf 35263479556520705519221165434362860073175364745719435414182172385227337919601811001866598181341135932224433560984970417726190955557957846139115835797789105744510756762571479129869493605428214000173697432080729148229365335983365576616823517215979160527447364001860362410498281072916430930480327580589604194006506661618423017824778365905966613785728894463189419294720)))) (.node (.node (.node (.leaf 35263445926678017265801989521515797470371685878678916959709668999988716935663095028526048332259422562890487642177457331791021931091592521779182817039828413121862663109951469324051824428073072893760444547930227765721795963429356685741859991072845755565537656372714360788407456947778972427872749102034222847090660787704363751203281953188493136764750871942742170140674) (.leaf 34470588755459754655310668239167873770838716531415834315969858860968732781530890538643535414749630112713207131718587018165812476399026723227416752520328623998705089825607493196800853259112139862977389146866291081847705304450059099827032777628982519206751316951666044225950898977715519599759070012230152094091419573127311746083307785211435217872164027189350629376)) (.node (.leaf 34436958912771501236134755392105270967159849490897379843466473632801481382483491238794969074472092346572741838063923175577169854581633322049983219765457434689319006943311981761769359793040110247812934128838113052462691370536481138419785147532075933169470367551478867957429157175565402761594481544955295749111973425492542725784455032410637828872979943786679369730) (.leaf 33629842688253419175912847062602803678867040518454472503385228157032696662581534412885711986789152682199943201234299976149579936114876291064436738052204526063788092718078107189227890422890732663879818485193469777795597041539532361738071433136792903485810905811991081989676911304263088634369610883745406004992161548332561255648881867588514685349264293858639874))) (.node (.node (.leaf 38791537762720500898640293047955564307718107170157625231916720834129390849118785861761134790589665777169208391451943690987209854766753071546430182775286780261077644964964490464024576231635953811752825997680012477652891530064385008152727411746917631832736257305425532214420222759902062056960601799512863961195255195068636038756449983553955711467075009955970736769324261357649922) (.leaf 19386321392354708464460151700200561770518307914944923911016406483124328191236341667483205004309688216113518764514922910912401543169721444895702441400427417391519028925156797371959727686205560970696389450844713378568212137856226551492908270782678636600992603561412106382604579421187421837802083009757215139778303888655798296676813349088845664630045879716533284962248811549296641)) (.node (.leaf 19405216334308919007814601179878216536458278896407003134592486309721902106171163521952935625621731833418472615355588375417113369526781302761571913827994202926421764829861250623662534565565662493088070000282647014342382784934144221325591533642373490552457374972845372353957374197245572211562429874963924125887706676747330777255972625449208719457428316821702689963612204461720577) (.leaf 18054884348088987528344037825513582586567040238045856590835716736454489367623683654947285247377031498131927523362289227401198695620564532752512165102121394683660172160156531082151268338042504417870736518428070290192173542307420471286698241507744156536837528898234901122720866500270456209682075162661892644232866270093421112089908557472123352240545840685618003751993344)))))) (.node (.node (.node (.node (.node (.leaf 16420821625123739860488188626183035416251175602341197311817140763468701767316075650986572757223732254408803436148279464255546715614379744721443853375054580994009277728577319266590649711846258430382424335158134547160604515430178656112419905185895308997565263878642183401234911027186762296799367253308905257345849215495033811028041781088638629915356802580480) (.leaf 37863872894885934659031148391351154879961087383470807735786863848488003680262120438737505552014812027565239585075869596436581538214502901178021759823735008986726776322353784226752528727445709415511291097508624538125933878124385383965609792006611754924376328121316258627558939469711333792284582629356050546953835546251195448649887206368761626230106390975359953715015995885569)) (.node (.leaf 19386284452061401047403545333596074884754014932533456644779580746641457531041391098639881399811280423373418635106272448606619924932561467237538091357799606558742441256489072293491626358241619163289502695203592775536811833493831959932553587938311642162047209378326216945261705297632288234297220965587567996124803176801422284370624819090188240529519387122933213159317578799121409) (.leaf 38791500786352653912094331080625862952584712785944573909303823921980416098255639678230919608341141472979343141266873169150337377432912460354000444470405744139644231574407759810369145362034832921877477823737264502679494570782107037291103571960141687684103863694421064938546084507360359893057969135582564714781597931113587173510535981185169257551768136531263441346547539731547137))) (.node (.node (.leaf 19386321392337093926362847210659397257878368565945147343770766036197097182582052938767870093568302257133498257272322913951807332718035548510692561593762897874795599984582106526623500570867400457385769043551576171213913883496100808717332171304402975210733148079841881373129234946900071738796769837604602732632302329954584284650353695617811417277076249578200716953826619445739522) (.leaf 19405216370436302141200352661301319882984863099571325001330600816462354507617698283271255524350946989181262943853993253322493477515363633869543982464326582831671133583186722378016689905086077988639973233347441532086261946388197762264323930995380318029482146214174127001327456257417304120778465824540227835016045582702687774938942057359844677709313282877343872191778323200737280)) (.node (.leaf 38810469644985650581965425406690326994952846076399655002499217959326212320362635439466467928214620405186894080102416398468352018082283582288587436718929771737175948613201968326742887804341175165687988890766317220565333918696952717094556920040576804013799361800974363778029490908203027316660773986427969916898972751737182620605221028277040406090723820184887812365196436426457089) (.leaf 38791500750242919736933470746066151904646711237179455200393288037461083147009966073085888172769712987451205449451017930669638889859346473761564515525522385038413843798894874524129257071447615745110391357640803461360197182373350056882436095971248637429608943747109467495281411700481457186997669910587770828951010351012052720722771335839223226161963946763703067255221062146721792)))) (.node (.node (.node (.leaf 36145032091659889057249157796721416306583782923927702066250168795398373548855819398779859181740280418240150342119910220714367503461935016526724821324816396160862886854143156992587377873738666392452563746861743678713152307954000195923453034790998608345191340719405029447956367332706406336666482036452078223630865357326380822970207875723017449884084645120730841762236417) (.leaf 38772568831832720726637650794285775138482185557426327257409699012025646206914199059810811412516453886349700953971875013772522024200821985159715911411788211499040393982260771713551045483559262903931802508155647130054100437860518325412324162898454490225059735265309509011554318854479585316590468156661169980852385079098576863190962919290042001898816722925093777952240437674640384)) (.node (.leaf 13264634072747908684349135042570964634799744617530529224610175684661455960801900055552268226999826549270311755079671703246128509761655587055813943241784117801887170116445418660724796642716171912724269411686441487430433169280289367358970223865745168267500742226772429172331101547240228183452558224379271942703900139010964737490944) (.leaf 38772568867977770053608354423320608600682356765731901272918910477737189928999367892750681653740347727465376591093283513816587846190572475097789996001646640015387918174746084321612956964262724486344317898934079098020558823729080678071621679856011347796065358775060224457841329523796999598340911874396458560329337858912594873010448581586603080128142662168339992433991466405069826))) (.node (.node (.leaf 19424185229069281626254642814175414016713134409280935748939260701815518899205264884053183190727768910774591916923275225773456241389952282085753651776015090079316589753838081258181674547099495560154437139651711560796943749794108423124262474418913918339765261740697686044285866137808020172194965144558663224551701751170883534494474873533754359866790921094159039847330078030561280) (.leaf 38810432686655090640689103417781798840946104457139891717402170047300995228818106420388604922054627764884158131717970903383743022115728608609117326019489229520082727991710983322905701549817644964519037161767588978322557011243557088379566069382059137189418780828967942885767511795332385753317463074431462849910666627879061944422054816850973834702208795237104493409170202798588930)) (.node (.leaf 38772568867977770053608354423320608600682356765731901272918910477737189928999367892750681653740347718610720708209621239271949140407145057873796725356561869785428008195202690658185696296606633302879694981463316913683136492372646434055800815828788011550597495196133805300055483971169437581871285245925556265547919283317247431248881257187352512260014129426531691322589633839105026) (.leaf 19405216370436319376511119125226448768647520750745915232571310876376782854582723113332132001458894460074678975571908271843297411583156896050541851689194963270299043426274598498122168454017847809610798709991089152249293109068306345804930258213424087909961856959348841157574139157258161461900036218033448040159357771446733561768366439430321555205383593834430112354946710903982081))))) (.node (.node (.node (.node (.leaf 38791519256499342057556931838950252796122994804833176908624720907183072582275013999736014922713859214535547903145844131500598883623877683430115851474593002524952495819638653162993099663966737567449346118840301968455219644234368279427195281870454204718458856841870804324023190978392418703128056741511925520269755332070853955299251772982217657448987944695968182831360710591644673) (.leaf 19386302922190423032993140756363226255381207781095515035106674204114702991285333733180576725434373034836504148833225368548093714645735756322669036626676872358027186591022059346887667838553024452501123484243925394611318249666157616711337973472701838399068276557957146661138126238654863394684804001539510461467322775957446050186335513216251369591284241914055955789968351512495106)) (.node (.leaf 18054884314475565693035988985850286170129475147295330312372327383767051334304332537767045425748859490001244925917640789111076876734128865045009918458917943090787499376634442635294239634304911234988488015173588433034118334866103092275627079124805484196303508981520084476639783090245156427366969834658083754902375632650048302412345127522772584051397438016689764189603841) (.leaf 38772605844380846065920550071323831088911265583868200267451256905003131332043370955786792095303406563801780538162052032752801890088215901636716180504824521763893179669826179007941640059990755287782990098699159782148031454318374486066858190545831338049173573613520746977422671038042709008916189336729593791327199786220703359979435239933292632118191457801954933196271343138506753))) (.node (.node (.leaf 38791519274554226355201155319254046019598415285724906401169638361807142692626865231980996151827494914656805772970363413208182900760531404429227382189625859970348860920352822004268237755419179269254693355108685138406145203963519730424325256375057485521420075571818837403701793957079204639968835466297983415743361948064322479483843017692111059553990371750324025991970491388134401) (.leaf 37863872894903136323598261917173252903361965588877072513382599023435743366931453940702282242487119393410576650865209136237682903490033843710556164408444803654896240177931109070175157882614296073502148178670221981044651267795472642498202409163657711970218776134105990368057091911714556981434728885402763301466405798204314432758546668608711081019946463927052946394931735300096)) (.node (.leaf 19424185247141814882140146222401304578043858182945895496242080726364581823567740321224253294993708268854435759415217845952933755573586468795247394040003251948596953599128594323948544794610646245349212279341329416885008776886571534477393158997172757041340365853151451627848089414297250141649391713387029711956671309170571006867158741046035927289685613216125973227850353475586049) (.leaf 38810432704727606661329507549968755444327316050436708490039427244647705639328093857282513493127172165014267661803330440305157403452244471012919505950904884725123474341457997283369386214004307780911466081340705839207208389733254121655002424804613328711278584328421628955725295281987111210770834994434049263729076095968653922855663160119859672658264652071762360260723446749593601)))) (.node (.node (.node (.leaf 19424166740885358107742867049847906118058486194446158057720519126705738774956063833662335298421693742716798253981097896098710251571040830471233618803935424608910680413589640556478158391058226655971555155957113190509720208054135340335616684286027908097576089105272881734754114328599351117026201733155375900893814677023380890945796516512992559781591995636972621775595056480124930) (.leaf 18950424666621330952122687960604426692536844134750421404441103404786644856382601497446836535212006927680119573746985959541742088665043884487104046229580971023520566707151782573484412485382851319969380823841473522324216678770711610592490452418846615919488800496737097790830021630750455541349671585245657994789905674849243895730577988706440380511614802778799200849429367095297)) (.node (.leaf 18950442703891140894559297862017828521342851437636158905665741748268842073974842143240261423366351093680574126792785406006687747605747500300156270447883008756313558314821530002828216788982573998070017322562806924089636180785414927312795851994779411278519302979956549452571048244253798934412241773433355366763078473519018033741475771730277957812390171873199451728149108229121) (.leaf 19405234858620208441199814360684666915468210137345384497731788539228135053661027467170884819096173671415407713760019723271537359797962414964815053206957713704353824832279866513520628382002779756552565587302024190791111391672020496513463685896293185589721883902768596258530291286138005060263904152690577171445053758312126294685804897491658288460971474603441561493409661747986434))) (.node (.node (.leaf 38772568849905253999370933194527039245284109028350516715597802427834669723635704400737626879972704154368021045633043538813788189570862253806911325558234634258319104329326324712610165237274853766388409075120562774100339103144314570889586670804202971021314192152666096032778159146554393530926291232339210145687539515805902667463869253382119845388092770339934314681945928373370882) (.leaf 19386302904117907012385578251751093262415511400547800701218060757213575240329081104126307431596569235044279818337828447392460024072425456468825677393983525691501922477343193090440107836742034138458291346389235572158036982049242301880908205600437498265194069311597312442346309148856422261583447463213901051523026989773216986189952551628949014190223406625870388634443137078525953)) (.node (.leaf 16420821625123739860502097603120501127347775680967596203630040540461282831505500492404585563293535690932370212222194220176593821808465690494058517006138336378257493406549801780494414297088679426757268090618594502500877549420521057899336239669429822109281588413976828524644953091155172054972051462807668000011466442172955177189709432654718278849790975410176) (.leaf 38810451174874260353034694998599621332211237089480699093768322141002712840430826925466571336765627584548822691841320839179165577953353534143446189641588795102388407956460592697526304901285385750183311816326485522907523371505011132506157244778201058260007531403913855887425981761410102402250085164669545788377241320639751502755247849409281471481534056634749715116507690865525761))))))) (.node (.node (.node (.node (.node (.node (.leaf 19386302922190423032960299113112978775745688131060555516700453202549681631030245897235008145180367221445476673800666036968794570739745067710342798753265348339880289974975053621876271948906352531688249638414147468422818949870946320772262835771905810067601682688472737150544265132219394375804100545995529353889520845717522846123718600589734133820941107268068320805292491440915458) (.leaf 38810451192911512944530500814412516216170957309640391936303988048837530139700218890653044786193268856120681026603880664684452900112834835197998419927861309630805248036796801450877672415319387949793035792043075233681781956221879715322367609678134019984781377476999841068768901586688732718932366101624705265613417701709709242726903686441968958394245941848620953440556192428459009)) (.node (.leaf 19386302922190423032976719934738102515563434033504847885625860701795702493630738164761076258297809487944358335652039060833263454196931113836561041063698448722516163584481952215934852292079923797533519085073776157090860074209349072814246011153071306836103349912077928910550935426014117945699926106082978881344424820570544603208350146380694840604445250826429795413067844313678850) (.leaf 38810469663058149434538279521942736351876346846573663388963835116906234711763889726236744547531101133584043412451825765216870099892177439751097778550020781167102961416943195136442847105794990675256692266359378084313645452051215308984609340694713489094856077210907575880314603606241616538248228827592631359116035072808318348010363443712470166959023020911334897521988843724604417))) (.node (.node (.leaf 38772605844380811628978074157406322044239788936925955981037491740395892286125399209020650915356448528460625885345564908413343940950305107623353380402496947402285934264918526319740572232258650743076978236002428393674410408196843076295882934464382209771696215961228687997025290881708174494441502590107824335177536733402801112567545954183264558897098971913467780464957712421094402) (.leaf 38810469663075781140686697186433634691392088834236512436106376463931366719521787692626210579781604732570416447897322657335675945387570756240383027428032280252561108372610353835769320099268075004684614683025645128231090374276436513990205991513400410445992312224140789997192977334488698971957841408826088784541889919995714331054512324280089111482514466022992084057316905521775617)) (.node (.leaf 38810469681113033732182503002246529575351767327465392881508752571530304822115740958481735521958711965033885335923422818719209908022595885145647104291695408192928521364383226212634353326375423168317465301844156489733640159392116829380460835205750032832108745541735570442102943629108904138792797899280965130574945817039212827505131329845501294673120668781120019806189485948929025) (.leaf 19405253346804149178207483431002291355410681461178119164085788482178818708172993107034853579070619825009525649321946960815853064740634161626114038746070868444675255764893592795209718447053759392711738613299653079429589894952306404010190619505918634841511443664732208609062355146267099263725472863490665674648362853637792454357193412986876152323784343084483163973390169610912768)))) (.node (.node (.node (.leaf 37900849280347459335123196847836169735873910906590276136470090709871753297122288807333173455432268526591398208879124305690132724715439717931636217456378653494977274887750753348683239721155562716417248601680242430026992171083082939594245354078471158977413881055350484474647781262631580126202833417908152015301481564294745836275071360573101754844301102757871228058281580691458) (.leaf 38772568831832703508191036051785419485404463119695117809763801187223185494517273707634817801844154570102001144964211903304787215977065869383188270769935778641175940121196869805367273526415333822956345880032818871609545403996435150654161015455672776837543160358565905601400924212929838860733738701606435622578906606547501925857695356666445122068005458733360058081458774759966722)) (.node (.leaf 36976403110466102466652565728090357919864544225691453966856226462700734376511316252516197134778003102222383435219841727014946792252872830023303342052229439277620229111104358548306539984375344835643586024894501016956071715600019446747024283364871670303885076666321409897322074571740612828213573116083263621580722168194341883093325533934467734728278115798696365895290192897) (.leaf 19386321428446828151952066807608095716305187884336257502824725245109798625741526588116432201870997804119098169249648948869023841777215850092813024219230347983071436192377951475577418024994182602072061915448959306198367410453749854439015177877331505036214089001154915109548175365434174802625371543159963161860428231820070188236091846704666330965421816706288354187375410019304448))) (.node (.node (.leaf 19405253346804149161359720412305102582269071557775337371147961497598231308559020870512019581933032578727663418411790411833282685945263015646353725183560123761738006076830691219576007649706200034846167575778199981345069477763607846101251216972328102224449120606832791988404250773753094305887794271587113739202988002152193842179190506006874928565432619742583825744646483066487808) (.leaf 32841643250247479678248013630398160546613767700502742396790094101438648367469348672851240757923777459813303057087009851999348540005572184125224139099817575871013265451485027843267346459328005056194544203683715677595697668639197678873196113085184492945681422620087743437995299536416898508128478165067289272201126956483121388851814698775311535375564461309952)) (.node (.leaf 19405216334291304503314265663438295152230180731335884644916447021028885437035336431794541489997771684939127281205752705917470558576248462395980415233120153230093981001179232616539947132248112297425498259066464842361227688090224670302632975792236873040341836689003224519862811159949287992621188482295080258891841905709845052751924856091198747232690569631549162956375837848373248) (.leaf 19424185247159429386640465702867359399461649862213189565208396321193022815958142205760246464928218875504082438775724139522136287582170277612270401062331136245187812892642202820764499675364835589678319992139503978885345747747683625824252984311004285293860978451007517823491498274567039535552340570517923762199993549351565426536578488234903195509541666936219192478494378109698048))))) (.node (.node (.node (.node (.leaf 19405234840547692403793751364891179765286182903185359010442494487095241643181708351160615562240948032555280609030344142372848060292296468228756919934563305053836611918739034500965107500461134004319497978293211043169881622370607442620118873333068890156096311991039683935671287376522430521522416074158797654587867173964464026365762284686988338411517713702126566255992583292454913) (.leaf 38810451192929127448997962631345084309207930392310590280081427821744079953194352854106069204642893274430802708703515589110660911311138373814255143190979285221972520369219888138465443039856086454512211451458958692500717002819135259499859331938513406245632972309336249770267099364908542142317432362495019216184459861370114524933814859165561188071978309849484926909961915101872129)) (.node (.leaf 19386321392319427766424142537013500917136789740687448134608824144587489645691525951730371843239558085525824481203544190272975407369852409521171371433946711163849781433563569449302145716541106862436328259125841880002636748068768960713650236460456992834310225571341872838898507365225275493318616362270681792271123281915401069630967892513851601917423071446009937583779819651336192) (.leaf 37882361096406705529001758884828265495216769979564050603420366131310783621665643058140733345213791177074753324665973913753276613945279251654256905583611752253818708983222683521932827878750297137185074844216775239715530192737862416215840555615889396878745785289872536963172660021115199596455450866492033256839108918592235316564700243633191987039602974440806694435355199801345))) (.node (.node (.leaf 37012530493599504671027515898679246460801138660630203856465711713256681945469411531763416235781389470966619209921749485074421097249143757018157363976645002580676764608209264877575098243292076825386155299825407603794628241987368177320839916230685552073838960241457317349054023983099533210889484429514434820441811181996438314931487550378874482397262660049886182199701538818) (.leaf 19405234822510439812297945502143816612439590398288580317547738427854543671276500854635257094372868167062064728820987147214798584604646104947366596532844674635404149344549893089200967171512480976439703560200705671306484763207553838744617190877096064489594316129681453305527349403767598723526525743012167495807662982945765269816646169095025077455251284055983369399272119870687233)) (.node (.leaf 19424166777012775711733810848609406829156702857361271030357521545210363603797905309254343488369635968603911791868759478083003846194773207333141718602034497312285946528948773760683841724624465780989418047669224505212588480759486858514731850252280250623955215146127228229685474990160082846475978073162779482855685342266755423873349925781046435604229218700843024355769661000779778) (.leaf 38791500786352688332221917737993970027935293495574273305617109869618464936859830060481825858327650432041691464945544336491883420511694576905622093632922696219189121897370406140054969004251774077357132796337417235917117406730514046214287869363381738550131989189757534412395776090839672809089903066342049035646112574989889674619888698769657429417128419489876915816862891953358848)))) (.node (.node (.node (.leaf 19405253346821780884355901095493189651172565245300792913547183647803100948811498170898029493850293619037819948169250211534072567531684426819564952838517712598451608837421316097276992376027935513366016978733397405888097074343490271796795055547437815177751058094900998977895049301262137415560582723374979562923400266838931480574199702008363658738018864821227013411819724447156226) (.leaf 37900813170578813601912203860121002669592767971196682079382870296365919867591053296484756302627487579194148250507418806843270728011474315739100368349746835267656115990316813010336717208977830144206242948142619121173686859263782762823522081812917351088471431342508808494275127242127591101898543745821361829666483877950700615693372173459489227583066545345573539729627177550849)) (.node (.leaf 19405253328766896586695256746583925217083951515825239841243127368950499403020317865428864043926907755958652294729050055811383448215342100559711159579626666687389582711536896085548027335048021087160436102845640771884640032858080743310182785743728545519000459483617903004391662781411758474931473634335148858914117771222968142976835338018881663324627370395254712991938718652696578) (.leaf 19386321428464459874898984994631195907823083071137773034680624013042340498299327496701986596108147098122399790570779836656066783527686918181600292228446877416479703913421778545694071658642615224482299197005546141931286005765007546931588795919942186645679745041161813458671276545938288729624413084238098815167881674476519142297478968123959386305223037706725968446760799618204674))) (.node (.node (.leaf 38791537762755747142902419971963430598275233115084873221427401802173298770551669598313271186738609997766501710129878297750994094082082223966751303764950138143128041251859746222069577632135885496478237999810749384394607954786336887329666379293281380389805722543221279342186702896571956716676177776163727586337560770668514673378774401042334668228192425188229522981832776851915777) (.leaf 38772568831832703524973115752661881608267285856486803172317100375276529174647355753842154727792195614698294531013850009619596067902206581331788972688217423578247273950551933364479693998952357741413596771530011291725687910231905812894664055187486281343186271208237410095923202816425390797855373356448288875332764305968497638527817156585653730822190053857072315650520657579476993)) (.node (.leaf 38810451174874243134522396969629356883594767420126004269379918025267270231811206779533918404151469972941929232933272354788312651305226935226225731809076451399050914429854326831771280934753980721312158752727442372229719214650575731105259795936066194077201997084306940446678253486251379126809238274984969156486112555491064976102185788174584611010449893618784179456766670849181696) (.leaf 19405253328749264863715496947661425240716359065264075968437917246981681867836941722457796599678349160534903736668749699868857373952064550921172411349790310892058521190329298264714409753729920610016450567620576503180592698180851068955503094161955612833834974998082437498278635475379339629713239586851549888560695881114265498896284810059697952519254033409853935755848647961478144)))))) (.node (.node (.node (.node (.node (.leaf 19386302922190423049775220457239688349089006703553436367566045279271751687883296181543721600433167864007468651559524426563588958322250752676069806491967841834512885423732700529029309021113880933863527235849494096898359754906205417651335880306618463266370217596866032704903512538566495471869451194760872996948033140105750998870169017653875407319350883889272300702235303600980994) (.leaf 19405234840565358563716019181014536278101202953893358970832539752046602264652259472666262301746203115399606850806215176495680400092873417320381662728811949432978445690708729547309738884598617643668480190475212547000140009134961625696824601475907730228191095171059822800113990299584609862758974119119918843478209327873287981626933750970501808985239656330254947587600494565000194)) (.node (.leaf 38810469681130648219851480332620822088614548894030441118414059137230941933555678611354724993624686889707314812877282516630180348373799984137606382189723362767933532729802928060514308911761146589729021747267258612014702845031532996955663277525951139494547496672272930438669449202759371796993816195644916027885960141335669681193127515257718143727916362003309523323756385452164098) (.leaf 19405234840582973068199901803881541058261319827421902799392503009952685363144990243574161016189070740140546039284415196532787940179050997674170468332447392492794916949147846159160101994275248261330098541226023758301261029695007246861390042750656153793529229318266701411902235773872955534013677957966146477118024208009799003912519075153206170333906413269186064155391460190979074))) (.node (.node (.leaf 38810469681095419210883715086840978086625480229220084255711996639714178323131183522641882865590033507597628037137363464292826482392614569241269983232694882643278315699867080928301006359948825872722157856738513672215540535394583476393054943327972649907129760939734468529943398750653465237019620187353415656259076240728746832972664651901236142586523749015730175785212380810576898) (.leaf 38810469681095384807554645003593146207717287779391938155039142886498218192912865889596061915920544112201683572983425612414151546246437059129822408511580941812985581205272272015476341820133734294134087891159946221831119717838480430010750990278809559722995867478782075505183799154899586329915949244042954280217047202368547127544055200246694862333387045039779232700483649804436482)) (.node (.leaf 19405234858620225659695707619694435942220998320650783244794879117551623465738943509429646986627040578010849232804933082618708035913317721962987760565850867487375713944547664935655513988604483558218326072483900582669009023118398039749803084026579413387171429726625947338911152873093328991244990466809491691080473825440369951119906477138237312129445240516149652989907885276267522) (.leaf 38810469645020914027892103408280720049819209231094425117414864472874508563862364697325627148680242001168907190676822264155449815826170470721618329040403424273586208785085285922822244464942223071720015039845536840366463870895633427460729334336498156962000431935444447193441841499347599987324812022849556898294608563795435311209432159223299549061720133112268554876925883865629698)))) (.node (.node (.node (.leaf 38810469645020879624563033325032888170911016781266279016742010719658570882842327323812656842666536236778835287886716536610255191197841268236946468366264314089049432404071538696358227065967477335052867648739799100175848078663712740136837356504203212083852481861251961306584106626706288916010396510276727314725256646201886167357818852301174728772236495254088943243590276167500802) (.leaf 38810469644985650615595268079253044168921948116455922154039948222164795273379863192304823867611016105884805521134099669110748867147642368529536766686713371873317360940678611345851876607330412131702914906854709650967145976052493721840860043164128459735153969078272272094156342659229576885256724612142819317936483561525790847123153383546717731014402607218619281048414806317466626)) (.node (.leaf 19405253328766879351384442190473673377128258367947313429217889061143936544120618344973181311527600292270992156408798015323472983113675452273793492282768007076902350129607132017064576279987381499882219765255956963439107448877797223492378912830589586659250819955299979105420216036880900118632288604315611270744832042812172192857724796636954407260110354518299506185793827901539330) (.leaf 38810432704727606644498165384201614100001182442565726893791770304387717265077292036558549035397755922405963030769844842719025805497250078854591855844903847592996033795594669811982416567312648842400208921334736980736571522347875966591639734385553939077572844507405308222176570044234635412080430323446572738721197175044290706344273901844601633114313701059944351351481504501859330))) (.node (.node (.leaf 38810432704727572241169095300953782221092989992697786890900696929784806514205900568075711246528885058881137259591901507710390980461883944391685643811394003172318887184632091444760166285569817334357104854857416271240736260023479417353494189408387129715012625118756741188873385749633862980740540007775355775599930159505897137033516225959373832391804578162321035646250024942175234) (.leaf 38810432704692343232201330055173938219103921327927223930441561336404197632862559439432790469533468360060624659589529892522789872909498517600903811390525748750278195054619897136699020296689576514618358575015663252126568713142404403808621958135408004185950952277753448033654411346392121227777902229447431397942702189661178902220920976446573168237071892532758927209900407499260930)) (.node (.leaf 38810432668617838049209718376613680182297608602870752420286713726430548383318887565249146443110325071001537533891456036991936035240403330197910298689549816048502528978115745238727778705838626963933177860346935830432579379186567948731253892770262815444123271775956938049595320299379885361867109324517266041300417478497745635539820587115300728027561886615223280288708212844135426) (.leaf 18931918374918312276263682150954369656571136205617384683916383655801667503796095640973393022298415382235965398639879696393180151349334213014160736808855293924680757957870089655389825510643740970950957173078770479215151258614280300052879906823580820296544907817993303383875481688180086686914530805750951799401464135943762148882834972516089489639121066631995806925638315540480))))) (.node (.node (.node (.node (.leaf 19424166758940259657479984834164640035337854039802422459473853779309691414709061603732607168633362303488746998048543014936928826196560241162652878478777337966754058980067640059257398717043586653746592053539693785361715112520402043020670184630217358883455643314563748954466756822992359149824272699661567058622596983864867544588194068315017612829792775056596405698745036387124226) (.leaf 38772605844380846032323549026320659378092047106563056277131548687729850577405229591693350561995262266434599078308001284879852718408101613955149582972877987416798644621300246730038031442246435801931504467502061409750995852232872094247388958150132409402914670746221659211848593790190090947545127806974267043574318586973383137025076412176262691687609645785322437120935326956651522)) (.node (.leaf 38772605844380811628994478943072827499183854656681825732679279964017344787590838834451787051080614680906695241325022623286612503958883850056545249027464491676155819651437421324572480506971026562826953042391704507814491399928333943079488164363377371882205952358350541568017274540344678353403986959243842914661445757034288295768420480336678575546973465381256175279328106934961154) (.leaf 38772605844345582620026713697292983497194786019090497987255926086785006284521942268882941540958999596995772369137420904246501984874660664253952982815814582062225365610668758361707900718305958796804571274131386927303665694220583814342315779650482166216992351858585523118343647143146249317476520759145749152110046434960425376193177495513449200742189864965555393256632604510127106))) (.node (.node (.leaf 38772605808271077437035102018732725460388459357891118405126690534083802340556060925116548406221771008379481335363954885221685408177827626859195602824497773434839092520565154069047037528861519079876803226577402652971697245034683027014055430153503711488766229973133906298734288533659681823061303361253378362284685030852366119927677511769144280566060662718323329690917686864774146) (.leaf 38772568867977770053591901529778248291060237601351239281132065344161979341289697402698620063415369456195207172509080062613431945881443321489417907257021728406264034066994147612709468193785138690510216365190308218030949504497177877806190681303141020819151468346078827914189460597507362406927276409217603397879615028442113177787779121620408004314491270447335828421218552560747522)) (.node (.leaf 38791519256481693099332056743705579656785936001007398484838128474584420149561356648533141593728254874917569069218826495954021069866578144635635969744902366935758724726921340747298103507261871117401876666399497124666773274763828747385589606533255457233737134365074671184887799786246820377114507859400092711010422490330053028207446466101868508055820479858802183415025032521320450) (.leaf 37900849297979148652198695586901181477460400953362620057725996904190351306505677168376762152016285383792640256764307976610661747731964375593909084579397302576860977154004460112030827991455569283381177386769559675235891381371848430578098802333432197945936814148260749098973653051529593112567387347639970242249332959712701127475538764981572148066830399841758546190937938198530)))) (.node (.node (.node (.leaf 37900849297944745323128612339099142700562765458472300326826132046787576079227200884212640328266474081007399768828706214539884669182751317758798050922095210551716597323560344553781330934856109209618921576778251473865992320779945666052376213066823233035231173812179133644596666400310263294467258561748091091682851702847330443751881234432772070078778066055957155111595408359426) (.leaf 37900849262715736355363366589811435157384018690784895885364518066345754307590083683126917536807250629998226334375904787794319027200102163119219871142258200217060702241474386100313948219389814844885489325093743898983466964959348387706472791364835777854264856682234600143274099050968696122154521889756870278067598489522457830768546368661365769674979815589425615604435127369730)) (.node (.leaf 37900813188210553363751719319198910942347328578882747828671813863765506188825925938578395966118739942419873199035203146417237871130367281676691401277969365890245425041463377753287846166361140360373557092519892928107765337216944985455853655467139317311871088837255898774678282842669385725436532259238182882950115778660623447639626486350938709145857233501572233855321863356418) (.leaf 37863872894903169986266557462221594437225719478396805866683864085742248453989700325008663609328086148178950863282835909497010446210040236478664250635497797225065265479170761378253595850645701557353517925202587855280434429360942682627014954441014422400778088994786703222512660844073971549584892752540194219683771957232033102117039644073117649333701183051409036950228974960642))) (.node (.node (.leaf 37012548142557778776484413782823002768562320427323882779601960925386951133383143968102634313862397698239499228039362125875718152647505782596207304059994008341805436574526339674752843082808538847215156863277921700552991073476325075118621165444769640064536232930061198663826666589025019292808401558949792626912295939663250343854977967596710374067190322458278347626537549826) (.leaf 19405234840565341345220141973638809405527528313408756832208592342711538187552960109312510152918611765832570984088641838914180743073061585999094050190965601763936969009957647860129083530895137599783527280069864516339684459472916335296456630959463103219377283250815624909135886302705544124348359034769648163084089399145913799909965867895822632859776804015070294286215239044171777)) (.node (.leaf 0) (.leaf 0))))))))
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

def tampered_blk : BTree 6 := (.node (.node (.node (.node (.node (.node (.leaf 0) (.leaf 65537)) (.node (.leaf 524288) (.leaf 589824))) (.node (.node (.leaf 49152) (.leaf 114688)) (.node (.leaf 573440) (.leaf 638976)))) (.node (.node (.node (.leaf 131072) (.leaf 196608)) (.node (.leaf 655360) (.leaf 720896))) (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048))))) (.node (.node (.node (.node (.leaf 131072) (.leaf 196608)) (.node (.leaf 655360) (.leaf 720896))) (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048)))) (.node (.node (.node (.leaf 196608) (.leaf 229376)) (.node (.leaf 720896) (.leaf 753664))) (.node (.node (.leaf 245760) (.leaf 245761)) (.node (.leaf 770048) (.leaf 770049)))))) (.node (.node (.node (.node (.node (.leaf 49152) (.leaf 114688)) (.node (.leaf 573440) (.leaf 638976))) (.node (.node (.leaf 49200) (.leaf 114736)) (.node (.leaf 573488) (.leaf 639024)))) (.node (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048))) (.node (.node (.leaf 180272) (.leaf 245808)) (.node (.leaf 704560) (.leaf 770096))))) (.node (.node (.node (.node (.leaf 180224) (.leaf 245760)) (.node (.leaf 704512) (.leaf 770048))) (.node (.node (.leaf 180272) (.leaf 245808)) (.node (.leaf 704560) (.leaf 770096)))) (.node (.node (.node (.leaf 245760) (.leaf 245776)) (.node (.leaf 770048) (.leaf 770064))) (.node (.node (.leaf 245808) (.leaf 245809)) (.node (.leaf 770096) (.leaf 770097)))))))
def tampered_lvl_7 : BTree 7 := .node tampered_blk blk_1
def tampered_lvl_8 : BTree 8 := .node tampered_lvl_7 lvl_7_1
def tampered_lvl_9 : BTree 9 := .node tampered_lvl_8 lvl_8_1
def tampered_lvl_10 : BTree 10 := .node tampered_lvl_9 lvl_9_1
def tampered_lvl_11 : BTree 11 := .node tampered_lvl_10 lvl_10_1
def tampered_lvl_12 : BTree 12 := .node tampered_lvl_11 lvl_11_1
def tamperedTree : BTree 12 := tampered_lvl_12

/-- Negative Control 1: Flipping 1 bit (`bit 0`) of leaf `1` breaks contraction verification! -/
theorem neg_ctrl_1_tampered_contraction_fails : tamperedTree.checkAllEdges 6 alphaNat = false := rfl

/-- Negative Control 2: Tightening RHS coordinate `7` by `+1` (`facetVec[7] - 1`) is
    strictly violated (`< 0`) by the certified tight realized graph `R_mat 1`! -/
def tightenedFacet (s : Fin 127) : Int := if s.val = 7 then facetVec s - 1 else facetVec s
theorem neg_ctrl_2_tightened_facet_violated_by_realized_graph :
    RealizedHEC7Vector (R_mat ⟨1, by omega⟩) ∧
    intListSum (fun s : Fin 127 => tightenedFacet s * Int.ofNat (R_mat ⟨1, by omega⟩ s)) (List.finRange 127) < 0 := by
  refine ⟨all_126_rows_realized ⟨1, by omega⟩, ?_⟩
  have hdiff : intListSum (fun s : Fin 127 => tightenedFacet s * Int.ofNat (R_mat ⟨1, by omega⟩ s)) (List.finRange 127) =
      intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (R_mat ⟨1, by omega⟩ s)) (List.finRange 127) -
      intListSum (fun s : Fin 127 => if s = ⟨7, by omega⟩ then Int.ofNat (R_mat ⟨1, by omega⟩ ⟨7, by omega⟩) else 0) (List.finRange 127) := by
    rw [← intListSum_sub]
    apply intListSum_congr; intro s _
    simp only [tightenedFacet]
    by_cases hs : s = ⟨7, by omega⟩
    · subst hs; simp only [↓reduceIte, Int.sub_mul, Int.one_mul]
    · have hne : s.val ≠ 7 := fun hv => hs (Fin.ext hv)
      simp only [hs, hne, ↓reduceIte, Int.sub_zero]
  rw [hdiff, all_126_rows_tight ⟨1, by omega⟩, intListSum_single_fin]
  decide

def v_sep_pk : Nat := 1595211410873895862969360737858412657239365450595539660866608100665165864836893507414818737890169495743674002819755448762372259332091364425167313562469718438384460644509064314280729295945097769547624749600987862595016193832717169113354452182850964189794120265356864714301334164031728898636837809714166554291041027036649893108620870251719437659596657318658402959000961701099281230577787471005806795323749808846503406511341642002241801758352792582055911178406208235083270659721760113755745585881220222639852882396423875860148751640575805741997343875686579112629938495430085164088632686325996786310904199259357332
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

end NewHEC7Facet_9

#print axioms NewHEC7Facet_9.valid_all_finite_graphs_general
#print axioms NewHEC7Facet_9.valid_all_finite_graphs_QNonneg
#print axioms NewHEC7Facet_9.master_new_hec7_facet
#print axioms NewHEC7Facet_9.neg_ctrl_1_tampered_contraction_fails
#print axioms NewHEC7Facet_9.neg_ctrl_2_tightened_facet_violated_by_realized_graph
#print axioms NewHEC7Facet_9.neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_violates_facet
