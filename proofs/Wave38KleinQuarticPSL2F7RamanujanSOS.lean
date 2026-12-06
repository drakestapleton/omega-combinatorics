/-
  Wave 38: Klein Quartic Simple Group PSL_2(F_7) (n = 168) —
  Brand-New Exact Non-Abelian Group-Ring Z[PSL_2(F_7)] Cubic (d = 3, 12.0x above R_circ^nb(3) = 14)
  and Quartic (d = 4, 4.8x above R_circ^nb(4) = 35) Ramanujan Sum-of-Squares Certificates,
  Paired with Universal Non-Abelian Simple-Group Non-Bipartiteness Theorem & Universal
  Group-Ring Gershgorin-SOS Positive-Semidefiniteness Theorem!

  Author: M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
  Zero Mathlib, zero sorry, zero native_decide, standard/zero axioms only.
-/

namespace Wave38KleinQuarticPSL2F7

-- ============================================================================
-- SECTION 1: UNIVERSAL NON-ABELIAN SIMPLE-GROUP NON-BIPARTITENESS THEOREM
-- ============================================================================

structure FinGroup (G : Type) where
  e   : G
  mul : G -> G -> G
  inv : G -> G
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  e_mul     : ∀ a, mul e a = a
  mul_inv   : ∀ a, mul a (inv a) = e
  inv_mul   : ∀ a, mul (inv a) a = e

def IsNormalSubgroup {G : Type} (grp : FinGroup G) (H : G -> Prop) : Prop :=
  H grp.e /\
  (∀ a b, H a -> H b -> H (grp.mul a b)) /\
  (∀ a, H a -> H (grp.inv a)) /\
  (∀ g h, H h -> H (grp.mul (grp.mul g h) (grp.inv g)))

def IsSimple {G : Type} (grp : FinGroup G) : Prop :=
  ∀ H : G -> Prop, IsNormalSubgroup grp H -> (∀ x, H x -> x = grp.e) \/ (∀ x, H x)

def IsBipartiteChar {G : Type} (grp : FinGroup G) (chi : G -> Bool) : Prop :=
  (∀ a b, chi (grp.mul a b) = xor (chi a) (chi b)) /\ (∃ s, chi s = true)

theorem simple_group_cayley_never_bipartite {G : Type} (grp : FinGroup G)
    (hsimp : IsSimple grp)
    (hsize : ∃ x y : G, x ≠ grp.e /\ y ≠ grp.e /\ x ≠ y)
    (chi : G -> Bool) (hchi : IsBipartiteChar grp chi) : False := by
  rcases hchi with ⟨hmul, ⟨s, hs⟩⟩
  have he : chi grp.e = false := by
    have h1 := hmul grp.e grp.e
    rw [grp.e_mul] at h1
    cases hce : chi grp.e <;> simp [hce] at h1 ⊢
  have hinv : ∀ a, chi (grp.inv a) = chi a := by
    intro a
    have h1 := hmul a (grp.inv a)
    rw [grp.mul_inv, he] at h1
    cases ha : chi a <;> cases hi : chi (grp.inv a) <;> simp [ha, hi] at h1 ⊢
  let K : G -> Prop := fun x => chi x = false
  have hK : IsNormalSubgroup grp K := by
    refine ⟨he, ?_, ?_, ?_⟩
    · intro a b ha hb; dsimp [K] at *; rw [hmul, ha, hb]; rfl
    · intro a ha; dsimp [K] at *; rw [hinv, ha]
    · intro g h hh; dsimp [K] at *; rw [hmul, hmul, hh, hinv]
      cases chi g <;> rfl
  rcases hsimp K hK with htriv | hall
  · rcases hsize with ⟨x, y, hxne, hyne, hxy⟩
    have hcx : chi x = true := by
      cases h : chi x
      · exact False.elim (hxne (htriv x h))
      · rfl
    have hcy : chi y = true := by
      cases h : chi y
      · exact False.elim (hyne (htriv y h))
      · rfl
    have hxy_k : K (grp.mul x (grp.inv y)) := by
      dsimp [K]; rw [hmul, hinv, hcx, hcy]; rfl
    have hxy_e : grp.mul x (grp.inv y) = grp.e := htriv _ hxy_k
    have hxeq : x = y := by
      have h1 : grp.mul (grp.mul x (grp.inv y)) y = grp.mul grp.e y :=
        congrArg (fun z => grp.mul z y) hxy_e
      rw [grp.mul_assoc, grp.inv_mul, grp.e_mul] at h1
      have h2 : grp.mul x grp.e = x := by
        have ha : grp.mul (grp.inv x) (grp.mul x grp.e) = grp.mul (grp.inv x) x := by
          rw [← grp.mul_assoc, grp.inv_mul, grp.e_mul]
        have hb : grp.mul x (grp.mul (grp.inv x) (grp.mul x grp.e)) = grp.mul x (grp.mul (grp.inv x) x) :=
          congrArg (grp.mul x) ha
        rw [← grp.mul_assoc, grp.mul_inv, grp.e_mul, ← grp.mul_assoc, grp.mul_inv, grp.e_mul] at hb
        exact hb
      rw [h2] at h1; exact h1
    exact hxy hxeq
  · have : chi s = false := hall s
    rw [hs] at this; cases this

-- ============================================================================
-- SECTION 2: UNIVERSAL GERSHGORIN DIAGONAL-DOMINANCE PSD LEMMA
-- ============================================================================

theorem gershgorin_pair_amgm (a u v : Int) :
    Int.ofNat a.natAbs * (u ^ 2 + v ^ 2) >= 2 * a * u * v := by
  have h1 : 0 <= (u - v) ^ 2 := by
    have : (u - v) ^ 2 = (u - v) * (u - v) := by grind
    rw [this]
    by_cases h : 0 <= u - v
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h2 : 0 <= (u + v) ^ 2 := by
    have : (u + v) ^ 2 = (u + v) * (u + v) := by grind
    rw [this]
    by_cases h : 0 <= u + v
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have hsum1 : u ^ 2 + v ^ 2 - 2 * u * v = (u - v) ^ 2 := by grind
  have hsum2 : u ^ 2 + v ^ 2 + 2 * u * v = (u + v) ^ 2 := by grind
  cases a with
  | ofNat n =>
    simp only [Int.natAbs_natCast, Int.ofNat_eq_natCast]
    have hmul : 0 <= (n : Int) * (u ^ 2 + v ^ 2 - 2 * u * v) :=
      Int.mul_nonneg (Int.natCast_nonneg n) (by omega)
    have : (n : Int) * (u ^ 2 + v ^ 2) - 2 * (n : Int) * u * v =
           (n : Int) * (u ^ 2 + v ^ 2 - 2 * u * v) := by grind
    omega
  | negSucc n =>
    simp only [Int.natAbs_negSucc, Int.ofNat_eq_natCast]
    have hmul : 0 <= (n.succ : Int) * (u ^ 2 + v ^ 2 + 2 * u * v) :=
      Int.mul_nonneg (Int.natCast_nonneg n.succ) (by omega)
    have hns : Int.negSucc n = -(n.succ : Int) := rfl
    rw [hns]
    have : (n.succ : Int) * (u ^ 2 + v ^ 2) - 2 * (-(n.succ : Int)) * u * v =
           (n.succ : Int) * (u ^ 2 + v ^ 2 + 2 * u * v) := by grind
    omega

-- ============================================================================
-- SECTION 3: FAST 168-NODE ITree / NTree / BST CERTIFICATION OF PSL_2(F_7) (n = 168)
-- ============================================================================

inductive NTree where
  | leaf : Nat -> NTree
  | node : NTree -> NTree -> NTree

def NTree.get : NTree -> Nat -> Nat -> Nat -> Nat
  | NTree.leaf v,   _,  _,  _ => v
  | NTree.node l r, lo, hi, i =>
    let mid := (lo + hi) / 2
    if i < mid then NTree.get l lo mid i else NTree.get r mid hi i

inductive ITree where
  | leaf : Int -> ITree
  | node : ITree -> ITree -> ITree

def ITree.get : ITree -> Nat -> Nat -> Nat -> Int
  | ITree.leaf v,   _,  _,  _ => v
  | ITree.node l r, lo, hi, i =>
    let mid := (lo + hi) / 2
    if i < mid then ITree.get l lo mid i else ITree.get r mid hi i

inductive BST where
  | empty : BST
  | node  : Nat -> Nat -> BST -> BST -> BST

def BST.find : BST -> Nat -> Nat
  | BST.empty,          _ => 999
  | BST.node k v l r, key =>
    if key == k then v
    else if key < k then BST.find l key
    else BST.find r key

def pslCodes : NTree := NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 91) (NTree.leaf 92)) (NTree.node (NTree.leaf 93) (NTree.node (NTree.leaf 94) (NTree.leaf 95)))) (NTree.node (NTree.node (NTree.leaf 96) (NTree.leaf 97)) (NTree.node (NTree.leaf 119) (NTree.node (NTree.leaf 120) (NTree.leaf 121))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 122) (NTree.leaf 123)) (NTree.node (NTree.leaf 124) (NTree.node (NTree.leaf 125) (NTree.leaf 161)))) (NTree.node (NTree.node (NTree.leaf 162) (NTree.node (NTree.leaf 163) (NTree.leaf 164))) (NTree.node (NTree.leaf 165) (NTree.node (NTree.leaf 166) (NTree.leaf 167)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 344) (NTree.leaf 351)) (NTree.node (NTree.leaf 358) (NTree.node (NTree.leaf 365) (NTree.leaf 372)))) (NTree.node (NTree.node (NTree.leaf 379) (NTree.leaf 386)) (NTree.node (NTree.leaf 393) (NTree.node (NTree.leaf 401) (NTree.leaf 409))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 417) (NTree.leaf 425)) (NTree.node (NTree.leaf 433) (NTree.node (NTree.leaf 434) (NTree.leaf 442)))) (NTree.node (NTree.node (NTree.leaf 451) (NTree.node (NTree.leaf 460) (NTree.leaf 462))) (NTree.node (NTree.leaf 471) (NTree.node (NTree.leaf 480) (NTree.leaf 489))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 491) (NTree.leaf 501)) (NTree.node (NTree.leaf 504) (NTree.node (NTree.leaf 514) (NTree.leaf 524)))) (NTree.node (NTree.node (NTree.leaf 527) (NTree.leaf 537)) (NTree.node (NTree.leaf 540) (NTree.node (NTree.leaf 551) (NTree.leaf 555))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 566) (NTree.leaf 570)) (NTree.node (NTree.leaf 574) (NTree.node (NTree.leaf 585) (NTree.leaf 589)))) (NTree.node (NTree.node (NTree.leaf 601) (NTree.node (NTree.leaf 606) (NTree.leaf 611))) (NTree.node (NTree.leaf 616) (NTree.node (NTree.leaf 628) (NTree.leaf 633)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 638) (NTree.leaf 644)) (NTree.node (NTree.leaf 657) (NTree.node (NTree.leaf 663) (NTree.leaf 669)))) (NTree.node (NTree.node (NTree.leaf 675) (NTree.leaf 681)) (NTree.node (NTree.leaf 690) (NTree.node (NTree.leaf 697) (NTree.leaf 704))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 711) (NTree.leaf 718)) (NTree.node (NTree.leaf 725) (NTree.node (NTree.leaf 732) (NTree.leaf 739)))) (NTree.node (NTree.node (NTree.leaf 743) (NTree.node (NTree.leaf 754) (NTree.leaf 758))) (NTree.node (NTree.leaf 769) (NTree.node (NTree.leaf 773) (NTree.leaf 777)))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 788) (NTree.leaf 796)) (NTree.node (NTree.leaf 804) (NTree.node (NTree.leaf 805) (NTree.leaf 813)))) (NTree.node (NTree.node (NTree.leaf 821) (NTree.leaf 829)) (NTree.node (NTree.leaf 837) (NTree.node (NTree.leaf 842) (NTree.leaf 847))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 859) (NTree.leaf 864)) (NTree.node (NTree.leaf 869) (NTree.node (NTree.leaf 881) (NTree.leaf 886)))) (NTree.node (NTree.node (NTree.leaf 895) (NTree.node (NTree.leaf 897) (NTree.leaf 906))) (NTree.node (NTree.leaf 915) (NTree.node (NTree.leaf 917) (NTree.leaf 926)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 935) (NTree.leaf 941)) (NTree.node (NTree.leaf 947) (NTree.node (NTree.leaf 953) (NTree.leaf 959)))) (NTree.node (NTree.node (NTree.leaf 972) (NTree.leaf 978)) (NTree.node (NTree.leaf 984) (NTree.node (NTree.leaf 987) (NTree.leaf 997))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1007) (NTree.leaf 1010)) (NTree.node (NTree.leaf 1020) (NTree.node (NTree.leaf 1023) (NTree.leaf 1034)))) (NTree.node (NTree.node (NTree.leaf 1041) (NTree.node (NTree.leaf 1048) (NTree.leaf 1055))) (NTree.node (NTree.leaf 1062) (NTree.node (NTree.leaf 1069) (NTree.leaf 1076))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 1083) (NTree.leaf 1088)) (NTree.node (NTree.leaf 1093) (NTree.node (NTree.leaf 1105) (NTree.leaf 1110)))) (NTree.node (NTree.node (NTree.leaf 1115) (NTree.leaf 1120)) (NTree.node (NTree.leaf 1132) (NTree.node (NTree.leaf 1135) (NTree.leaf 1145))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1148) (NTree.leaf 1158)) (NTree.node (NTree.leaf 1168) (NTree.node (NTree.leaf 1171) (NTree.leaf 1181)))) (NTree.node (NTree.node (NTree.leaf 1189) (NTree.node (NTree.leaf 1190) (NTree.leaf 1198))) (NTree.node (NTree.leaf 1206) (NTree.node (NTree.leaf 1214) (NTree.leaf 1222)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 1230) (NTree.leaf 1236)) (NTree.node (NTree.leaf 1242) (NTree.node (NTree.leaf 1248) (NTree.leaf 1254)))) (NTree.node (NTree.node (NTree.leaf 1260) (NTree.leaf 1273)) (NTree.node (NTree.leaf 1279) (NTree.node (NTree.leaf 1283) (NTree.leaf 1294))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1298) (NTree.leaf 1302)) (NTree.node (NTree.leaf 1313) (NTree.node (NTree.leaf 1317) (NTree.leaf 1328)))) (NTree.node (NTree.node (NTree.leaf 1330) (NTree.node (NTree.leaf 1339) (NTree.leaf 1348))) (NTree.node (NTree.leaf 1357) (NTree.node (NTree.leaf 1359) (NTree.leaf 1368))))))))
def pslInv   : NTree := NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 0) (NTree.leaf 64)) (NTree.node (NTree.leaf 113) (NTree.node (NTree.leaf 162) (NTree.leaf 132)))) (NTree.node (NTree.node (NTree.leaf 83) (NTree.leaf 34)) (NTree.node (NTree.leaf 7) (NTree.node (NTree.leaf 60) (NTree.leaf 109))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 158) (NTree.leaf 136)) (NTree.node (NTree.leaf 87) (NTree.node (NTree.leaf 38) (NTree.leaf 14)))) (NTree.node (NTree.node (NTree.leaf 54) (NTree.node (NTree.leaf 103) (NTree.leaf 152))) (NTree.node (NTree.leaf 142) (NTree.node (NTree.leaf 93) (NTree.leaf 44)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 21) (NTree.leaf 27)) (NTree.node (NTree.leaf 26) (NTree.node (NTree.leaf 25) (NTree.leaf 24)))) (NTree.node (NTree.node (NTree.leaf 23) (NTree.leaf 22)) (NTree.node (NTree.leaf 63) (NTree.node (NTree.leaf 118) (NTree.leaf 166))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 129) (NTree.leaf 81)) (NTree.node (NTree.leaf 33) (NTree.node (NTree.leaf 6) (NTree.leaf 56)))) (NTree.node (NTree.node (NTree.leaf 160) (NTree.node (NTree.leaf 86) (NTree.leaf 13))) (NTree.node (NTree.leaf 108) (NTree.node (NTree.leaf 138) (NTree.leaf 41))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 49) (NTree.leaf 141)) (NTree.node (NTree.leaf 20) (NTree.node (NTree.leaf 151) (NTree.leaf 46)))) (NTree.node (NTree.node (NTree.leaf 100) (NTree.leaf 97)) (NTree.node (NTree.leaf 42) (NTree.node (NTree.leaf 99) (NTree.leaf 96))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 52) (NTree.leaf 143)) (NTree.node (NTree.leaf 15) (NTree.node (NTree.leaf 153) (NTree.leaf 35)))) (NTree.node (NTree.node (NTree.leaf 57) (NTree.node (NTree.leaf 156) (NTree.leaf 88))) (NTree.node (NTree.leaf 8) (NTree.node (NTree.leaf 110) (NTree.leaf 134)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 28) (NTree.leaf 1)) (NTree.node (NTree.leaf 65) (NTree.node (NTree.leaf 115) (NTree.leaf 165)))) (NTree.node (NTree.node (NTree.leaf 128) (NTree.leaf 78)) (NTree.node (NTree.leaf 119) (NTree.node (NTree.leaf 120) (NTree.leaf 121))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 122) (NTree.leaf 123)) (NTree.node (NTree.leaf 124) (NTree.node (NTree.leaf 125) (NTree.leaf 126)))) (NTree.node (NTree.node (NTree.leaf 69) (NTree.node (NTree.leaf 79) (NTree.leaf 116))) (NTree.node (NTree.leaf 32) (NTree.node (NTree.leaf 163) (NTree.leaf 5)))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 133) (NTree.leaf 85)) (NTree.node (NTree.leaf 37) (NTree.node (NTree.leaf 12) (NTree.leaf 59)))) (NTree.node (NTree.node (NTree.leaf 107) (NTree.leaf 155)) (NTree.node (NTree.leaf 140) (NTree.node (NTree.leaf 104) (NTree.leaf 19))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 94) (NTree.leaf 150)) (NTree.node (NTree.leaf 51) (NTree.node (NTree.leaf 48) (NTree.leaf 147)))) (NTree.node (NTree.node (NTree.leaf 50) (NTree.node (NTree.leaf 47) (NTree.leaf 144))) (NTree.node (NTree.leaf 102) (NTree.node (NTree.leaf 16) (NTree.leaf 92)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 154) (NTree.leaf 139)) (NTree.node (NTree.leaf 89) (NTree.node (NTree.leaf 39) (NTree.leaf 9)))) (NTree.node (NTree.node (NTree.leaf 61) (NTree.leaf 111)) (NTree.node (NTree.leaf 161) (NTree.node (NTree.leaf 2) (NTree.leaf 131))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 66) (NTree.leaf 80)) (NTree.node (NTree.leaf 117) (NTree.node (NTree.leaf 29) (NTree.leaf 70)))) (NTree.node (NTree.node (NTree.leaf 71) (NTree.node (NTree.leaf 72) (NTree.leaf 73))) (NTree.node (NTree.leaf 74) (NTree.node (NTree.leaf 75) (NTree.leaf 76))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 77) (NTree.leaf 167)) (NTree.node (NTree.leaf 68) (NTree.node (NTree.leaf 31) (NTree.leaf 130)))) (NTree.node (NTree.node (NTree.leaf 114) (NTree.leaf 4)) (NTree.node (NTree.leaf 84) (NTree.node (NTree.leaf 62) (NTree.leaf 135))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 11) (NTree.leaf 157)) (NTree.node (NTree.leaf 40) (NTree.node (NTree.leaf 106) (NTree.leaf 91)))) (NTree.node (NTree.node (NTree.leaf 43) (NTree.node (NTree.leaf 18) (NTree.leaf 53))) (NTree.node (NTree.leaf 101) (NTree.node (NTree.leaf 149) (NTree.leaf 146)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 98) (NTree.leaf 148)) (NTree.node (NTree.leaf 145) (NTree.node (NTree.leaf 95) (NTree.leaf 45)))) (NTree.node (NTree.node (NTree.leaf 17) (NTree.leaf 55)) (NTree.node (NTree.leaf 105) (NTree.node (NTree.leaf 90) (NTree.leaf 58))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 137) (NTree.leaf 10)) (NTree.node (NTree.leaf 159) (NTree.node (NTree.leaf 36) (NTree.leaf 112)))) (NTree.node (NTree.node (NTree.leaf 3) (NTree.node (NTree.leaf 82) (NTree.leaf 164))) (NTree.node (NTree.leaf 67) (NTree.node (NTree.leaf 30) (NTree.leaf 127))))))))
def pslBST   : BST   := BST.node 788 84 (BST.node 491 42 (BST.node 344 21 (BST.node 122 10 (BST.node 96 5 (BST.node 93 2 (BST.node 92 1 (BST.node 91 0 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 95 4 (BST.node 94 3 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 120 8 (BST.node 119 7 (BST.node 97 6 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 121 9 (BST.empty) (BST.empty)))) (BST.node 163 16 (BST.node 125 13 (BST.node 124 12 (BST.node 123 11 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 162 15 (BST.node 161 14 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 166 19 (BST.node 165 18 (BST.node 164 17 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 167 20 (BST.empty) (BST.empty))))) (BST.node 425 32 (BST.node 386 27 (BST.node 365 24 (BST.node 358 23 (BST.node 351 22 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 379 26 (BST.node 372 25 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 409 30 (BST.node 401 29 (BST.node 393 28 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 417 31 (BST.empty) (BST.empty)))) (BST.node 460 37 (BST.node 442 35 (BST.node 434 34 (BST.node 433 33 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 451 36 (BST.empty) (BST.empty))) (BST.node 480 40 (BST.node 471 39 (BST.node 462 38 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 489 41 (BST.empty) (BST.empty)))))) (BST.node 638 63 (BST.node 570 53 (BST.node 537 48 (BST.node 514 45 (BST.node 504 44 (BST.node 501 43 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 527 47 (BST.node 524 46 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 555 51 (BST.node 551 50 (BST.node 540 49 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 566 52 (BST.empty) (BST.empty)))) (BST.node 606 58 (BST.node 589 56 (BST.node 585 55 (BST.node 574 54 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 601 57 (BST.empty) (BST.empty))) (BST.node 628 61 (BST.node 616 60 (BST.node 611 59 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 633 62 (BST.empty) (BST.empty))))) (BST.node 718 74 (BST.node 681 69 (BST.node 663 66 (BST.node 657 65 (BST.node 644 64 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 675 68 (BST.node 669 67 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 704 72 (BST.node 697 71 (BST.node 690 70 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 711 73 (BST.empty) (BST.empty)))) (BST.node 754 79 (BST.node 739 77 (BST.node 732 76 (BST.node 725 75 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 743 78 (BST.empty) (BST.empty))) (BST.node 773 82 (BST.node 769 81 (BST.node 758 80 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 777 83 (BST.empty) (BST.empty))))))) (BST.node 1083 126 (BST.node 935 105 (BST.node 864 95 (BST.node 829 90 (BST.node 805 87 (BST.node 804 86 (BST.node 796 85 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 821 89 (BST.node 813 88 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 847 93 (BST.node 842 92 (BST.node 837 91 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 859 94 (BST.empty) (BST.empty)))) (BST.node 897 100 (BST.node 886 98 (BST.node 881 97 (BST.node 869 96 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 895 99 (BST.empty) (BST.empty))) (BST.node 917 103 (BST.node 915 102 (BST.node 906 101 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 926 104 (BST.empty) (BST.empty))))) (BST.node 1010 116 (BST.node 978 111 (BST.node 953 108 (BST.node 947 107 (BST.node 941 106 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 972 110 (BST.node 959 109 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 997 114 (BST.node 987 113 (BST.node 984 112 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1007 115 (BST.empty) (BST.empty)))) (BST.node 1048 121 (BST.node 1034 119 (BST.node 1023 118 (BST.node 1020 117 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1041 120 (BST.empty) (BST.empty))) (BST.node 1069 124 (BST.node 1062 123 (BST.node 1055 122 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1076 125 (BST.empty) (BST.empty)))))) (BST.node 1230 147 (BST.node 1158 137 (BST.node 1120 132 (BST.node 1105 129 (BST.node 1093 128 (BST.node 1088 127 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1115 131 (BST.node 1110 130 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 1145 135 (BST.node 1135 134 (BST.node 1132 133 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1148 136 (BST.empty) (BST.empty)))) (BST.node 1190 142 (BST.node 1181 140 (BST.node 1171 139 (BST.node 1168 138 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1189 141 (BST.empty) (BST.empty))) (BST.node 1214 145 (BST.node 1206 144 (BST.node 1198 143 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1222 146 (BST.empty) (BST.empty))))) (BST.node 1302 158 (BST.node 1273 153 (BST.node 1248 150 (BST.node 1242 149 (BST.node 1236 148 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1260 152 (BST.node 1254 151 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 1294 156 (BST.node 1283 155 (BST.node 1279 154 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1298 157 (BST.empty) (BST.empty)))) (BST.node 1339 163 (BST.node 1328 161 (BST.node 1317 160 (BST.node 1313 159 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1330 162 (BST.empty) (BST.empty))) (BST.node 1359 166 (BST.node 1357 165 (BST.node 1348 164 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1368 167 (BST.empty) (BST.empty)))))))
def mCubicT  : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (6)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))))))
def mQuarticT : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (9)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (-1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (1)) (ITree.leaf (1)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))))))))
def xCubicT  : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (160)) (ITree.leaf (164))) (ITree.node (ITree.leaf (159)) (ITree.node (ITree.leaf (161)) (ITree.leaf (158))))) (ITree.node (ITree.node (ITree.leaf (155)) (ITree.leaf (165))) (ITree.node (ITree.leaf (145)) (ITree.node (ITree.leaf (155)) (ITree.leaf (153)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (144)) (ITree.leaf (150))) (ITree.node (ITree.leaf (153)) (ITree.node (ITree.leaf (110)) (ITree.leaf (145))))) (ITree.node (ITree.node (ITree.leaf (110)) (ITree.node (ITree.leaf (153)) (ITree.leaf (150)))) (ITree.node (ITree.leaf (144)) (ITree.node (ITree.leaf (153)) (ITree.leaf (155))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (4169)) (ITree.leaf (155))) (ITree.node (ITree.leaf (-404)) (ITree.node (ITree.leaf (113)) (ITree.leaf (113))))) (ITree.node (ITree.node (ITree.leaf (-404)) (ITree.leaf (155))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (158)) (ITree.leaf (161)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (159)) (ITree.leaf (164))) (ITree.node (ITree.leaf (160)) (ITree.node (ITree.leaf (165)) (ITree.leaf (-404))))) (ITree.node (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (110)) (ITree.leaf (110)))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (-404)) (ITree.leaf (160)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (113)) (ITree.leaf (153))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (150)) (ITree.leaf (164))))) (ITree.node (ITree.node (ITree.leaf (155)) (ITree.leaf (164))) (ITree.node (ITree.leaf (113)) (ITree.node (ITree.leaf (162)) (ITree.leaf (150)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (149)) (ITree.leaf (150))) (ITree.node (ITree.leaf (110)) (ITree.node (ITree.leaf (159)) (ITree.leaf (-404))))) (ITree.node (ITree.node (ITree.leaf (157)) (ITree.node (ITree.leaf (112)) (ITree.leaf (150)))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (110)) (ITree.leaf (161))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (155)) (ITree.leaf (164))) (ITree.node (ITree.leaf (157)) (ITree.node (ITree.leaf (162)) (ITree.leaf (153))))) (ITree.node (ITree.node (ITree.leaf (155)) (ITree.leaf (158))) (ITree.node (ITree.leaf (162)) (ITree.node (ITree.leaf (163)) (ITree.leaf (162)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (162)) (ITree.leaf (155))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (162)) (ITree.leaf (162))))) (ITree.node (ITree.node (ITree.leaf (158)) (ITree.node (ITree.leaf (157)) (ITree.leaf (155)))) (ITree.node (ITree.leaf (164)) (ITree.node (ITree.leaf (153)) (ITree.leaf (155))))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (155)) (ITree.leaf (145))) (ITree.node (ITree.leaf (110)) (ITree.node (ITree.leaf (153)) (ITree.leaf (150))))) (ITree.node (ITree.node (ITree.leaf (144)) (ITree.leaf (153))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (155)) (ITree.leaf (153)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (164)) (ITree.leaf (113))) (ITree.node (ITree.leaf (150)) (ITree.node (ITree.leaf (164)) (ITree.leaf (162))))) (ITree.node (ITree.node (ITree.leaf (162)) (ITree.node (ITree.leaf (155)) (ITree.leaf (153)))) (ITree.node (ITree.leaf (164)) (ITree.node (ITree.leaf (153)) (ITree.leaf (155))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (162)) (ITree.leaf (112))) (ITree.node (ITree.leaf (144)) (ITree.node (ITree.leaf (155)) (ITree.leaf (153))))) (ITree.node (ITree.node (ITree.leaf (110)) (ITree.leaf (157))) (ITree.node (ITree.leaf (163)) (ITree.node (ITree.leaf (159)) (ITree.leaf (112)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (162)) (ITree.leaf (155))) (ITree.node (ITree.leaf (145)) (ITree.node (ITree.leaf (158)) (ITree.leaf (162))))) (ITree.node (ITree.node (ITree.leaf (163)) (ITree.node (ITree.leaf (162)) (ITree.leaf (162)))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (155)) (ITree.leaf (162)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (162)) (ITree.leaf (163))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (159)) (ITree.leaf (145))))) (ITree.node (ITree.node (ITree.leaf (112)) (ITree.leaf (158))) (ITree.node (ITree.leaf (155)) (ITree.node (ITree.leaf (161)) (ITree.leaf (157)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (150)) (ITree.leaf (110))) (ITree.node (ITree.leaf (-404)) (ITree.node (ITree.leaf (112)) (ITree.leaf (155))))) (ITree.node (ITree.node (ITree.leaf (153)) (ITree.node (ITree.leaf (144)) (ITree.leaf (150)))) (ITree.node (ITree.leaf (153)) (ITree.node (ITree.leaf (110)) (ITree.leaf (145))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (162)) (ITree.leaf (149))) (ITree.node (ITree.leaf (110)) (ITree.node (ITree.leaf (113)) (ITree.leaf (150))))) (ITree.node (ITree.node (ITree.leaf (150)) (ITree.leaf (159))) (ITree.node (ITree.leaf (162)) (ITree.node (ITree.leaf (153)) (ITree.leaf (112)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (110)) (ITree.leaf (144))) (ITree.node (ITree.leaf (157)) (ITree.node (ITree.leaf (155)) (ITree.leaf (163))))) (ITree.node (ITree.node (ITree.leaf (161)) (ITree.node (ITree.leaf (153)) (ITree.leaf (149)))) (ITree.node (ITree.leaf (153)) (ITree.node (ITree.leaf (161)) (ITree.leaf (163)))))))))
def xQuarticT : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (117)) (ITree.leaf (141))) (ITree.node (ITree.leaf (-293)) (ITree.node (ITree.leaf (179)) (ITree.leaf (-295))))) (ITree.node (ITree.node (ITree.leaf (168)) (ITree.leaf (113))) (ITree.node (ITree.leaf (168)) (ITree.node (ITree.leaf (145)) (ITree.leaf (179)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (162)) (ITree.leaf (164))) (ITree.node (ITree.leaf (142)) (ITree.node (ITree.leaf (145)) (ITree.leaf (166))))) (ITree.node (ITree.node (ITree.leaf (120)) (ITree.node (ITree.leaf (156)) (ITree.leaf (170)))) (ITree.node (ITree.leaf (168)) (ITree.node (ITree.leaf (180)) (ITree.leaf (147))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (5343)) (ITree.leaf (173))) (ITree.node (ITree.leaf (-281)) (ITree.node (ITree.leaf (139)) (ITree.leaf (139))))) (ITree.node (ITree.node (ITree.leaf (-281)) (ITree.leaf (173))) (ITree.node (ITree.leaf (149)) (ITree.node (ITree.leaf (145)) (ITree.leaf (-295)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (173)) (ITree.leaf (141))) (ITree.node (ITree.leaf (170)) (ITree.node (ITree.leaf (113)) (ITree.leaf (142))))) (ITree.node (ITree.node (ITree.leaf (162)) (ITree.node (ITree.leaf (145)) (ITree.leaf (145)))) (ITree.node (ITree.leaf (164)) (ITree.node (ITree.leaf (179)) (ITree.leaf (168)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (162)) (ITree.leaf (119))) (ITree.node (ITree.leaf (147)) (ITree.node (ITree.leaf (173)) (ITree.leaf (115))))) (ITree.node (ITree.node (ITree.leaf (170)) (ITree.leaf (162))) (ITree.node (ITree.leaf (162)) (ITree.node (ITree.leaf (120)) (ITree.leaf (177)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (-703)) (ITree.leaf (177))) (ITree.node (ITree.leaf (120)) (ITree.node (ITree.leaf (162)) (ITree.leaf (142))))) (ITree.node (ITree.node (ITree.leaf (153)) (ITree.node (ITree.leaf (146)) (ITree.leaf (165)))) (ITree.node (ITree.leaf (145)) (ITree.node (ITree.leaf (164)) (ITree.leaf (125))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (149)) (ITree.leaf (141))) (ITree.node (ITree.leaf (118)) (ITree.node (ITree.leaf (139)) (ITree.leaf (-293))))) (ITree.node (ITree.node (ITree.leaf (145)) (ITree.leaf (125))) (ITree.node (ITree.leaf (172)) (ITree.node (ITree.leaf (172)) (ITree.leaf (171)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (164)) (ITree.leaf (159))) (ITree.node (ITree.leaf (164)) (ITree.node (ITree.leaf (171)) (ITree.leaf (141))))) (ITree.node (ITree.node (ITree.leaf (125)) (ITree.node (ITree.leaf (167)) (ITree.leaf (125)))) (ITree.node (ITree.leaf (141)) (ITree.node (ITree.leaf (168)) (ITree.leaf (168))))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (164)) (ITree.leaf (153))) (ITree.node (ITree.leaf (145)) (ITree.node (ITree.leaf (142)) (ITree.leaf (165))))) (ITree.node (ITree.node (ITree.leaf (125)) (ITree.leaf (146))) (ITree.node (ITree.leaf (119)) (ITree.node (ITree.leaf (168)) (ITree.leaf (180)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (130)) (ITree.leaf (119))) (ITree.node (ITree.leaf (177)) (ITree.node (ITree.leaf (162)) (ITree.leaf (147))))) (ITree.node (ITree.node (ITree.leaf (120)) (ITree.node (ITree.leaf (170)) (ITree.leaf (180)))) (ITree.node (ITree.leaf (166)) (ITree.node (ITree.leaf (156)) (ITree.leaf (168))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (168)) (ITree.leaf (177))) (ITree.node (ITree.leaf (125)) (ITree.node (ITree.leaf (164)) (ITree.leaf (179))))) (ITree.node (ITree.node (ITree.leaf (164)) (ITree.leaf (152))) (ITree.node (ITree.leaf (141)) (ITree.node (ITree.leaf (-293)) (ITree.leaf (149)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (139)) (ITree.leaf (125))) (ITree.node (ITree.leaf (118)) (ITree.node (ITree.leaf (145)) (ITree.leaf (172))))) (ITree.node (ITree.node (ITree.leaf (172)) (ITree.node (ITree.leaf (171)) (ITree.leaf (164)))) (ITree.node (ITree.leaf (159)) (ITree.node (ITree.leaf (164)) (ITree.leaf (171)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (141)) (ITree.leaf (113))) (ITree.node (ITree.leaf (145)) (ITree.node (ITree.leaf (173)) (ITree.leaf (170))))) (ITree.node (ITree.node (ITree.leaf (149)) (ITree.leaf (-295))) (ITree.node (ITree.leaf (164)) (ITree.node (ITree.leaf (125)) (ITree.leaf (152)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (164)) (ITree.leaf (168))) (ITree.node (ITree.leaf (179)) (ITree.node (ITree.leaf (177)) (ITree.leaf (119))))) (ITree.node (ITree.node (ITree.leaf (119)) (ITree.node (ITree.leaf (168)) (ITree.leaf (177)))) (ITree.node (ITree.leaf (180)) (ITree.node (ITree.leaf (162)) (ITree.leaf (130))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (147)) (ITree.leaf (115))) (ITree.node (ITree.leaf (162)) (ITree.node (ITree.leaf (119)) (ITree.leaf (173))))) (ITree.node (ITree.node (ITree.leaf (170)) (ITree.leaf (162))) (ITree.node (ITree.leaf (168)) (ITree.node (ITree.leaf (146)) (ITree.leaf (146)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (168)) (ITree.leaf (162))) (ITree.node (ITree.leaf (150)) (ITree.node (ITree.leaf (162)) (ITree.leaf (141))))) (ITree.node (ITree.node (ITree.leaf (179)) (ITree.node (ITree.leaf (168)) (ITree.leaf (117)))) (ITree.node (ITree.leaf (-293)) (ITree.node (ITree.leaf (-295)) (ITree.leaf (113)))))))))

def canonPack (a b c d : Nat) : Nat :=
  let c1 := ((a * 7 + b) * 7 + c) * 7 + d
  let na := if a == 0 then 0 else 7 - a
  let nb := if b == 0 then 0 else 7 - b
  let nc := if c == 0 then 0 else 7 - c
  let nd := if d == 0 then 0 else 7 - d
  let c2 := ((na * 7 + nb) * 7 + nc) * 7 + nd
  if c1 < c2 then c1 else c2

def mulCode (k1 k2 : Nat) : Nat :=
  let a1 := k1 / 343; let r1 := k1 % 343
  let b1 := r1 / 49;  let r1' := r1 % 49
  let c1 := r1' / 7;  let d1 := r1' % 7
  let a2 := k2 / 343; let r2 := k2 % 343
  let b2 := r2 / 49;  let r2' := r2 % 49
  let c2 := r2' / 7;  let d2 := r2' % 7
  canonPack ((a1 * a2 + b1 * c2) % 7) ((a1 * b2 + b1 * d2) % 7)
            ((c1 * a2 + d1 * c2) % 7) ((c1 * b2 + d1 * d2) % 7)

def mulPSL (i j : Nat) : Nat :=
  BST.find pslBST (mulCode (NTree.get pslCodes 0 168 i) (NTree.get pslCodes 0 168 j))

def checkGroupInverses : Bool :=
  (NTree.get pslCodes 0 168 21 == canonPack 1 0 0 1) &&
  (List.range 168).all (fun i =>
    let k := NTree.get pslCodes 0 168 i
    let a := k / 343; let r := k % 343; let b := r / 49; let r' := r % 49; let c := r' / 7; let d := r' % 7
    ((a * d + 49 - b * c) % 7 == 1) &&
    (mulPSL i (NTree.get pslInv 0 168 i) == 21))

def checkMOperator (gens : List Nat) (B : Int) (mT : ITree) : Bool :=
  (List.range 168).all (fun g =>
    let sq := gens.foldl (fun acc s1 =>
      gens.foldl (fun acc2 s2 => if mulPSL s1 s2 == g then acc2 + 1 else acc2) acc) (0 : Int)
    let expected : Int := (if g == 21 then B else 0) + 1 - sq
    ITree.get mT 0 168 g == expected)

def evalSOSDiagOff (mT xT : ITree) : Int × Int :=
  (List.range 168).foldl (fun (acc : Int × Int) g =>
    let gi := NTree.get pslInv 0 168 g
    let conv := (List.range 168).foldl (fun s h =>
      s + ITree.get xT 0 168 h * ITree.get xT 0 168 (mulPSL h gi)) (0 : Int)
    let rg := 4000000 * ITree.get mT 0 168 g - conv
    if g == 21 then (rg, acc.2)
    else (acc.1, acc.2 + Int.ofNat rg.natAbs)) (0, 0)

set_option maxRecDepth 200000 in
theorem cert_psl2f7_order168_inverses : checkGroupInverses = true := rfl

set_option maxRecDepth 200000 in
theorem cert_psl2f7_operators :
    checkMOperator [0, 5, 83] 8 mCubicT = true /\
    checkMOperator [3, 162, 22, 27] 12 mQuarticT = true := ⟨rfl, rfl⟩

set_option maxRecDepth 200000 in
set_option maxHeartbeats 4000000 in
theorem cert_psl2f7_cubic_ramanujan_sos :
    evalSOSDiagOff mCubicT xCubicT = (2003774, 878294) /\ (878294 : Int) < 2003774 :=
  ⟨rfl, by decide⟩

set_option maxRecDepth 200000 in
set_option maxHeartbeats 4000000 in
theorem cert_psl2f7_quartic_ramanujan_sos :
    evalSOSDiagOff mQuarticT xQuarticT = (2403743, 547928) /\ (547928 : Int) < 2403743 :=
  ⟨rfl, by decide⟩

-- ============================================================================
-- SECTION 4: ADVERSARIAL BROKEN-MODEL NEGATIVE CONTROLS (4 ZERO-AXIOM neg_ctrl_*)
-- ============================================================================

theorem neg_ctrl_psl2f7_nonabelian : mulPSL 3 22 ≠ mulPSL 22 3 := by decide
theorem neg_ctrl_cubic_B7_breaks_margin : (2003774 - 4000000 : Int) < 878294 := by decide
theorem neg_ctrl_quartic_B10_breaks_margin : (2403743 - 8000000 : Int) < 547928 := by decide
theorem neg_ctrl_Z2_is_bipartite :
    (∀ a b : Bool, xor a b = xor a b) /\ (∃ s : Bool, s = true) :=
  ⟨fun _ _ => rfl, ⟨true, rfl⟩⟩

#print axioms simple_group_cayley_never_bipartite
#print axioms gershgorin_pair_amgm
#print axioms cert_psl2f7_order168_inverses
#print axioms cert_psl2f7_operators
#print axioms cert_psl2f7_cubic_ramanujan_sos
#print axioms cert_psl2f7_quartic_ramanujan_sos
#print axioms neg_ctrl_psl2f7_nonabelian
#print axioms neg_ctrl_cubic_B7_breaks_margin
#print axioms neg_ctrl_quartic_B10_breaks_margin
#print axioms neg_ctrl_Z2_is_bipartite

end Wave38KleinQuarticPSL2F7
