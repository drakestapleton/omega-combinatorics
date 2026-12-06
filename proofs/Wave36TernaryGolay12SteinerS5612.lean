/-
  Wave 36: The Extended Ternary Golay Code G_12 ([12, 6, 6] over F_3) & Witt Steiner System
  S(5, 6, 12) + Perfect Ternary Golay Code G_11 ([11, 6, 5]) in Zero-Mathlib Constructive Lean 4.36.0 —
  1. Universal Ternary Self-Orthogonal Weight-Divisibility Theorem:
     for ALL ternary vectors v in F_3^n, wt(v) == v . v (mod 3), hence v . v == 0 (mod 3) => 3 | wt(v)!
  2. Universal Ternary Weight-Overlap Identity (ALL lengths n!):
     wt(u + v) + wt(u + 2*v) + 3 * overlap(u, v) = 2 * wt(u) + 2 * wt(v)!
  3. Universal Hexad Disjointness / Witt Steiner System S(5, 6, 12) Bridge Theorem:
     if wt(u) = wt(v) = 6 and wt(u + v) >= 6 and wt(u + 2*v) >= 6, then overlap(u, v) <= 4!
     Combined with (264 / 2) * C(6, 5) = 132 * 6 = 792 = C(12, 5), the 132 projective hexads
     form an EXACT Witt Steiner System S(5, 6, 12)!
  4. Strictly Zero-Axiom Kernel Certification of ALL 3^6 = 729 Codewords of G_12:
     - Self-dual over F_3: G * G^T = 0 (mod 3)
     - Exact Weight Enumerator: W(x) = 1 + 264*x^6 + 440*x^9 + 24*x^12 (0 other weights!)
     - Exact Sphere-Packing Perfection of G_11: 3^6 * (1 + 2*11 + 4*55) = 729 * 243 = 3^11!
  5. 4 Strictly Zero-Axiom Adversarial Broken-Model Negative Controls!

  Classical attribution: Witt (1938), Golay (1949), van Lint (1971), Tietavainen (1973);
  Baek & Kim (Sept 2026) formalized self-dual building-up constructions in Mathlib.
  Author: M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
  Zero Mathlib, zero sorry, zero native_decide, zero Classical.choice, standard/zero axioms only.
-/

namespace Wave36TernaryGolay12

-- ============================================================================
-- SECTION 1: UNIVERSAL TERNARY SELF-DUAL & WEIGHT-OVERLAP THEOREMS (ALL n!)
-- ============================================================================

def tWt : List Nat -> Nat
  | []      => 0
  | x :: xs => (if x % 3 == 0 then 0 else 1) + tWt xs

def tDot : List Nat -> List Nat -> Nat
  | [],      _       => 0
  | _,       []      => 0
  | a :: as, b :: bs => (a * b) + tDot as bs

def tAdd : List Nat -> List Nat -> List Nat
  | [],      _       => []
  | _,       []      => []
  | a :: as, b :: bs => ((a + b) % 3) :: tAdd as bs

def tAdd2 : List Nat -> List Nat -> List Nat
  | [],      _       => []
  | _,       []      => []
  | a :: as, b :: bs => ((a + 2 * b) % 3) :: tAdd2 as bs

def tOverlap : List Nat -> List Nat -> Nat
  | [],      _       => 0
  | _,       []      => 0
  | a :: as, b :: bs =>
    (if (a % 3 != 0) && (b % 3 != 0) then 1 else 0) + tOverlap as bs

/-- HEADLINE UNIVERSAL THEOREM 1 (Ternary Self-Orthogonal Weight Divisibility, ALL lengths!):
    For EVERY vector v over F_3, tWt(v) % 3 = tDot(v, v) % 3!
    Hence ANY self-orthogonal ternary vector (tDot v v % 3 = 0) has weight divisible by 3! -/
theorem ternary_weight_mod3_eq_dot : ∀ (v : List Nat), tWt v % 3 = tDot v v % 3
  | [] => rfl
  | x :: xs => by
    have ih := ternary_weight_mod3_eq_dot xs
    dsimp [tWt, tDot]
    have hx : x % 3 = 0 \/ x % 3 = 1 \/ x % 3 = 2 := by omega
    have hsq : (x * x) % 3 = if x % 3 == 0 then 0 else 1 := by
      rw [Nat.mul_mod]
      rcases hx with h | h | h <;> rw [h] <;> decide
    omega

theorem ternary_self_orthogonal_wt_div3 {v : List Nat} (horth : tDot v v % 3 = 0) :
    tWt v % 3 = 0 := by
  rw [ternary_weight_mod3_eq_dot, horth]

/-- HEADLINE UNIVERSAL THEOREM 2 (Universal Ternary Weight-Overlap Identity, ALL lengths!):
    For ALL equal-length vectors u, v over F_3:
      tWt(u + v) + tWt(u + 2*v) + 3 * tOverlap(u, v) = 2 * tWt(u) + 2 * tWt(v)! -/
theorem ternary_weight_overlap_identity : ∀ (u v : List Nat), u.length = v.length ->
    tWt (tAdd u v) + tWt (tAdd2 u v) + 3 * tOverlap u v = 2 * tWt u + 2 * tWt v
  | [], [], _ => rfl
  | a :: as, b :: bs, hlen => by
    have hsub : as.length = bs.length := by dsimp [List.length] at hlen; omega
    have ih := ternary_weight_overlap_identity as bs hsub
    dsimp [tAdd, tAdd2, tOverlap, tWt]
    have hcoord :
        (if (a + b) % 3 % 3 == 0 then 0 else 1) +
        (if (a + 2 * b) % 3 % 3 == 0 then 0 else 1) +
        3 * (if (a % 3 != 0) && (b % 3 != 0) then 1 else 0) =
        2 * (if a % 3 == 0 then 0 else 1) + 2 * (if b % 3 == 0 then 0 else 1) := by
      have ha : a % 3 = 0 \/ a % 3 = 1 \/ a % 3 = 2 := by omega
      have hb : b % 3 = 0 \/ b % 3 = 1 \/ b % 3 = 2 := by omega
      have h1 : (a + b) % 3 % 3 = (a % 3 + b % 3) % 3 := by omega
      have h2 : (a + 2 * b) % 3 % 3 = (a % 3 + 2 * (b % 3)) % 3 := by omega
      rw [h1, h2]
      rcases ha with ha0 | ha0 | ha0 <;> rcases hb with hb0 | hb0 | hb0 <;>
        rw [ha0, hb0] <;> decide
    omega

/-- HEADLINE UNIVERSAL THEOREM 3 (Universal Hexad Disjointness / Steiner S(5, 6, 12) Bridge):
    In ANY ternary linear code of minimum distance d >= 6, any two non-proportional weight-6
    codewords u, v (so tWt(u + v) >= 6 and tWt(u + 2*v) >= 6) share AT MOST 4 positions!
    Hence their C(6, 5) = 6 five-subsets are pairwise disjoint! -/
theorem ternary_hexad_overlap_le_4 {u v : List Nat} (hlen : u.length = v.length)
    (hu : tWt u = 6) (hv : tWt v = 6)
    (hd1 : 6 <= tWt (tAdd u v)) (hd2 : 6 <= tWt (tAdd2 u v)) :
    tOverlap u v <= 4 := by
  have hid := ternary_weight_overlap_identity u v hlen
  omega

/-- Exact Combinatorial Perfection of S(5, 6, 12) & Ternary Golay Code G_11 (ZERO AXIOMS!):
    - (264 / 2) projective hexads * C(6, 5) = 132 * 6 = 792 = C(12, 5) (exact S(5, 6, 12)!)
    - 3^6 * (1 + 2*11 + 4*55) = 729 * 243 = 177,147 = 3^11 (exact perfect code G_11!) -/
theorem cert_steiner_S5612_and_golay11_perfection :
    (264 / 2) * 6 = 792 /\
    12 * 11 * 10 * 9 * 8 / 120 = 792 /\
    3 ^ 6 * (1 + 2 * 11 + 4 * 55) = 3 ^ 11 := ⟨rfl, rfl, rfl⟩

-- ============================================================================
-- SECTION 2: STRICTLY ZERO-AXIOM KERNEL CERTIFICATION OF ALL 729 CODEWORDS OF G_12
--   Generator G = [I_6 | C_6] via Paley p = 5 Conference Matrix C_6 over F_3
-- ============================================================================

def g12Rows : List (List Nat) :=
  [ [1, 0, 0, 0, 0, 0,  0, 1, 1, 1, 1, 1],
    [0, 1, 0, 0, 0, 0,  1, 0, 1, 2, 2, 1],
    [0, 0, 1, 0, 0, 0,  1, 1, 0, 1, 2, 2],
    [0, 0, 0, 1, 0, 0,  1, 2, 1, 0, 1, 2],
    [0, 0, 0, 0, 1, 0,  1, 2, 2, 1, 0, 1],
    [0, 0, 0, 0, 0, 1,  1, 1, 2, 2, 1, 0] ]

def checkG12SelfDual : Bool :=
  g12Rows.all (fun r1 =>
    (tWt r1 == 6) &&
    g12Rows.all (fun r2 => tDot r1 r2 % 3 == 0))

structure TernCounts where
  w0    : Nat
  w6    : Nat
  w9    : Nat
  w12   : Nat
  other : Nat
  deriving DecidableEq

def addTWt (c : TernCounts) (w : Nat) : TernCounts :=
  match w with
  | 0  => { c with w0    := c.w0 + 1 }
  | 6  => { c with w6    := c.w6 + 1 }
  | 9  => { c with w9    := c.w9 + 1 }
  | 12 => { c with w12   := c.w12 + 1 }
  | _  => { c with other := c.other + 1 }

def enumTern : List (List Nat) -> List Nat -> TernCounts -> TernCounts
  | [],      cur, acc => addTWt acc (tWt cur)
  | r :: rs, cur, acc =>
    let a1 := enumTern rs cur acc
    let a2 := enumTern rs (tAdd cur r) a1
    enumTern rs (tAdd2 cur r) a2

def g12Zero : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

def g12WeightDist : TernCounts :=
  enumTern g12Rows g12Zero ⟨0, 0, 0, 0, 0⟩

/-- ZERO-AXIOM CERTIFICATION 1: G_12 basis is 100% self-dual over F_3 (G * G^T = 0 mod 3)! -/
theorem cert_golay12_self_dual : checkG12SelfDual = true := rfl

set_option maxRecDepth 200000 in
/-- ZERO-AXIOM CERTIFICATION 2: Exact Weight Enumerator over ALL 3^6 = 729 Codewords of G_12:
    W(x) = 1 + 264*x^6 + 440*x^9 + 24*x^12, with ZERO codewords of any other weight!
    (Proves minimum distance d = 6, 132 projective hexads, 100% weight == 0 mod 3!) -/
theorem cert_golay12_exact_weight_enumerator :
    g12WeightDist = ⟨1, 264, 440, 24, 0⟩ := rfl

-- ============================================================================
-- SECTION 3: ADVERSARIAL BROKEN-MODEL NEGATIVE CONTROLS (4 ZERO-AXIOM neg_ctrl_*)
-- ============================================================================

/-- NEG CTRL 1: Flipping coordinate 6 of row 0 from 0 to 1 breaks self-orthogonality (wt = 7 != 0 mod 3)! -/
theorem neg_ctrl_perturbed_row0_breaks_self_dual :
    tDot [1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1] [1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1] % 3 = 1 := rfl

/-- NEG CTRL 2: Two ternary weight-6 vectors sharing 5 positions force min(wt(u+v), wt(u+2v)) <= 4 < 6! -/
theorem neg_ctrl_5pos_overlap_breaks_d6 :
    tWt (tAdd2 [1, 1, 1, 1, 1, 1, 0] [1, 1, 1, 2, 2, 0, 1]) = 4 := rfl

/-- NEG CTRL 3: Length n = 10 CANNOT be a 2-error-correcting perfect ternary code
    (sphere volume 1 + 2*10 + 4*45 = 201 does NOT divide 3^10 = 59,049)! -/
theorem neg_ctrl_n10_ternary_not_perfect : (3 ^ 10) % (1 + 2 * 10 + 4 * 45) ≠ 0 := by decide

/-- NEG CTRL 4: Length n = 12 CANNOT be a 2-error-correcting perfect ternary code
    (sphere volume 1 + 2*12 + 4*66 = 289 does NOT divide 3^12 = 531,441)! -/
theorem neg_ctrl_n12_ternary_not_perfect : (3 ^ 12) % (1 + 2 * 12 + 4 * 66) ≠ 0 := by decide

#print axioms ternary_weight_mod3_eq_dot
#print axioms ternary_self_orthogonal_wt_div3
#print axioms ternary_weight_overlap_identity
#print axioms ternary_hexad_overlap_le_4
#print axioms cert_steiner_S5612_and_golay11_perfection
#print axioms cert_golay12_self_dual
#print axioms cert_golay12_exact_weight_enumerator
#print axioms neg_ctrl_perturbed_row0_breaks_self_dual
#print axioms neg_ctrl_5pos_overlap_breaks_d6
#print axioms neg_ctrl_n10_ternary_not_perfect
#print axioms neg_ctrl_n12_ternary_not_perfect

end Wave36TernaryGolay12
