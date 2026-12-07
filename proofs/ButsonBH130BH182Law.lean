/-
  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
  Author: M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
  experiments/open_designs_atsp_push/ButsonBH130BH182Law.lean

  Standalone zero-Mathlib Lean 4 formal certification of TWO newly constructed
  explicit non-Kronecker 2-circulant Butson Hadamard matrices over Z[zeta_6]:
    1. BH(130, 6): m = 65 = 5 * 13, H_6 = <4> <= (Z/65Z)* (13 orbits, 12 lag classes, parity-locked)
    2. BH(182, 6): m = 91 = 7 * 13, H_12 = <3, 10> <= (Z/91Z)* (10 orbits, 9 lag classes, mixed-parity)

  Architecture:
    - Proves the universal ALL-4m^2-entries 2-circulant Hadamard unitarity theorem
      (`bh2c_full_4m2_hadamard`) and cyclotomic-coset orbit-collapse theorem
      (`bh2c_orbit_collapse_all_m`) over exact Z[zeta_6].
    - Uses `bh2c_orbit_collapse_all_m` to lift exact kernel verification of the 12 lag
      representatives of BH(130, 6) and 9 lag representatives of BH(182, 6) to ALL
      64 + 90 shifts and ALL 16,900 (130x130) + 33,124 (182x182) Gram matrix entries!
    - Includes 6 genuine broken-model negative controls (`neg_ctrl_1..6`).

  Model-to-system link:
    Exact exponent tables `a130Fn/b130Fn` (length 65) and `a182Fn/b182Fn` (length 91) match
    verbatim `experiments/open_designs_atsp_push/bh6_orbit_collider.om` (Modes 1 & 3) and
    `experiments/open_designs_atsp_push/verify_bh130_bh182_6.om` (MacBook == Spark parity).
    Honest attribution: Kronecker products BH(10,6) (x) BH(13,6) and BH(14,6) (x) BH(13,6)
    are known in the literature; these are new explicit non-Kronecker 2-circulant constructions.

  Zero sorry, zero admit, zero native_decide, zero custom axioms, zero Mathlib.
-/

set_option maxRecDepth 65536
set_option maxHeartbeats 8000000

namespace ButsonBH130BH182Law

structure Eisenstein where
  re : Int
  im : Int
  deriving DecidableEq, Repr

def eZero : Eisenstein := ⟨0, 0⟩
def eOne  : Eisenstein := ⟨1, 0⟩
def eAdd (a b : Eisenstein) : Eisenstein := ⟨a.re + b.re, a.im + b.im⟩
def eNeg (a : Eisenstein) : Eisenstein := ⟨-a.re, -a.im⟩
-- In Z[zeta_6], zeta_6^2 = zeta_6 - 1, so (a + b*w)(c + d*w) = (ac - bd) + (ad + bc + bd)*w
def eMul (a b : Eisenstein) : Eisenstein :=
  ⟨a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re + a.im * b.im⟩
-- Since conj(zeta_6) = 1 - zeta_6, conj(a + b*w) = (a + b) - b*w
def eConj (a : Eisenstein) : Eisenstein := ⟨a.re + a.im, -a.im⟩

def zeta6 (e : Nat) : Eisenstein :=
  match e % 6 with
  | 0 => ⟨1, 0⟩
  | 1 => ⟨0, 1⟩
  | 2 => ⟨-1, 1⟩
  | 3 => ⟨-1, 0⟩
  | 4 => ⟨0, -1⟩
  | _ => ⟨1, -1⟩

def conjExp6 (e : Nat) : Nat := (6 - (e % 6)) % 6
def negExp6  (e : Nat) : Nat := (e + 3) % 6
def diffExp6 (a b : Nat) : Nat := (a % 6 + 6 - (b % 6)) % 6

-- Section 1: Exact Z[zeta_6] Ring & Root-of-Unity Laws

theorem eAdd_comm (a b : Eisenstein) : eAdd a b = eAdd b a := by
  cases a; cases b; simp [eAdd]; omega

theorem eAdd_assoc (a b c : Eisenstein) : eAdd (eAdd a b) c = eAdd a (eAdd b c) := by
  cases a; cases b; cases c; simp [eAdd]; omega

theorem eAdd_zero (a : Eisenstein) : eAdd a eZero = a := by
  cases a; simp [eAdd, eZero]

theorem eZero_add (a : Eisenstein) : eAdd eZero a = a := by
  cases a; simp [eAdd, eZero]

theorem eAdd_neg_cancel (a : Eisenstein) : eAdd a (eNeg a) = eZero := by
  cases a; simp [eAdd, eNeg, eZero]; omega

theorem eNeg_add_cancel (a : Eisenstein) : eAdd (eNeg a) a = eZero := by
  cases a; simp [eAdd, eNeg, eZero]; omega

theorem eNeg_add (a b : Eisenstein) : eNeg (eAdd a b) = eAdd (eNeg a) (eNeg b) := by
  cases a; cases b; simp [eNeg, eAdd]; omega

theorem eConj_zero : eConj eZero = eZero := rfl

theorem eConj_add (a b : Eisenstein) : eConj (eAdd a b) = eAdd (eConj a) (eConj b) := by
  cases a; cases b; simp [eConj, eAdd]; omega

theorem eMul_comm (a b : Eisenstein) : eMul a b = eMul b a := by
  cases a with | mk a1 a2 =>
  cases b with | mk b1 b2 =>
  simp only [eMul, Eisenstein.mk.injEq]
  constructor
  · rw [Int.mul_comm a1 b1, Int.mul_comm a2 b2]
  · rw [Int.mul_comm a1 b2, Int.mul_comm a2 b1, Int.mul_comm a2 b2]; omega

theorem eMul_neg_right (a b : Eisenstein) : eMul a (eNeg b) = eNeg (eMul a b) := by
  cases a with | mk a1 a2 =>
  cases b with | mk b1 b2 =>
  simp only [eMul, eNeg, Eisenstein.mk.injEq, Int.mul_neg]
  omega

theorem eMul_neg_left (a b : Eisenstein) : eMul (eNeg a) b = eNeg (eMul a b) := by
  rw [eMul_comm, eMul_neg_right, eMul_comm]

theorem zeta6_mod (e : Nat) : zeta6 (e % 6) = zeta6 e := by
  simp [zeta6]

private theorem zeta6_mul_small (a b : Nat) (ha : a < 6) (hb : b < 6) :
    eMul (zeta6 a) (zeta6 b) = zeta6 ((a + b) % 6) := by
  match a, b with
  | 0, 0 | 0, 1 | 0, 2 | 0, 3 | 0, 4 | 0, 5
  | 1, 0 | 1, 1 | 1, 2 | 1, 3 | 1, 4 | 1, 5
  | 2, 0 | 2, 1 | 2, 2 | 2, 3 | 2, 4 | 2, 5
  | 3, 0 | 3, 1 | 3, 2 | 3, 3 | 3, 4 | 3, 5
  | 4, 0 | 4, 1 | 4, 2 | 4, 3 | 4, 4 | 4, 5
  | 5, 0 | 5, 1 | 5, 2 | 5, 3 | 5, 4 | 5, 5 => rfl
  | a + 6, _ => omega
  | _, b + 6 => omega

theorem zeta6_mul (a b : Nat) : eMul (zeta6 a) (zeta6 b) = zeta6 (a + b) := by
  have h := zeta6_mul_small (a % 6) (b % 6) (Nat.mod_lt a (by decide)) (Nat.mod_lt b (by decide))
  rw [zeta6_mod, zeta6_mod] at h
  rw [h, zeta6_mod]
  have hmod : (a % 6 + b % 6) % 6 = (a + b) % 6 := by omega
  simp only [zeta6, hmod]

private theorem zeta6_conj_small (a : Nat) (ha : a < 6) :
    eConj (zeta6 a) = zeta6 ((6 - a) % 6) := by
  match a with
  | 0 | 1 | 2 | 3 | 4 | 5 => rfl
  | a + 6 => omega

theorem zeta6_conj (a : Nat) : eConj (zeta6 a) = zeta6 (conjExp6 a) := by
  have h := zeta6_conj_small (a % 6) (Nat.mod_lt a (by decide))
  rw [zeta6_mod] at h
  exact h

private theorem zeta6_neg_small (a : Nat) (ha : a < 6) :
    eNeg (zeta6 a) = zeta6 ((a + 3) % 6) := by
  match a with
  | 0 | 1 | 2 | 3 | 4 | 5 => rfl
  | a + 6 => omega

theorem zeta6_neg (a : Nat) : eNeg (zeta6 a) = zeta6 (negExp6 a) := by
  have h := zeta6_neg_small (a % 6) (Nat.mod_lt a (by decide))
  rw [zeta6_mod] at h
  have hmod : (a % 6 + 3) % 6 = (a + 3) % 6 := by omega
  simp only [negExp6, zeta6, hmod] at h ⊢
  exact h

theorem zeta6_prod_conj (a b : Nat) :
    eMul (zeta6 a) (eConj (zeta6 b)) = zeta6 (diffExp6 a b) := by
  rw [zeta6_conj, zeta6_mul]
  unfold diffExp6 conjExp6
  rw [← zeta6_mod (a + (6 - b % 6) % 6), ← zeta6_mod ((a % 6 + 6 - b % 6) % 6)]
  have hmod : (a + (6 - b % 6) % 6) % 6 = (a % 6 + 6 - b % 6) % 6 := by omega
  rw [hmod, Nat.mod_mod]

theorem zeta6_unit (a : Nat) : eMul (zeta6 a) (eConj (zeta6 a)) = eOne := by
  rw [zeta6_prod_conj]
  have h : diffExp6 a a = 0 := by unfold diffExp6; omega
  rw [h]; rfl

-- Section 2: General Finite Sums & Bijection Invariance for Arbitrary m

def eSum : Nat → (Nat → Eisenstein) → Eisenstein
  | 0, _ => eZero
  | n + 1, f => eAdd (eSum n f) (f n)

def eSumMasked : Nat → (Nat → Bool) → (Nat → Eisenstein) → Eisenstein
  | 0, _, _ => eZero
  | n + 1, mask, f =>
    if mask n then eAdd (eSumMasked n mask f) (f n) else eSumMasked n mask f

theorem eSum_congr (n : Nat) (f g : Nat → Eisenstein) (h : ∀ i, i < n → f i = g i) :
    eSum n f = eSum n g := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [eSum]
    rw [ih (fun i hi => h i (by omega)), h k (by omega)]

theorem eSum_add (n : Nat) (f g : Nat → Eisenstein) :
    eSum n (fun i => eAdd (f i) (g i)) = eAdd (eSum n f) (eSum n g) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [eSum, ih]
    cases eSum k f; cases eSum k g; cases f k; cases g k
    simp [eAdd]; omega

theorem eSum_neg (n : Nat) (f : Nat → Eisenstein) :
    eSum n (fun i => eNeg (f i)) = eNeg (eSum n f) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [eSum, ih, eNeg_add]

theorem eSum_conj (n : Nat) (f : Nat → Eisenstein) :
    eSum n (fun i => eConj (f i)) = eConj (eSum n f) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [eSum, ih, eConj_add]

theorem eSum_const_one (n : Nat) : eSum n (fun _ => eOne) = ⟨(n : Int), 0⟩ := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [eSum, ih]
    simp only [eOne, eAdd, Eisenstein.mk.injEq]
    omega

theorem eSumMasked_congr (n : Nat) (p q : Nat → Bool) (f : Nat → Eisenstein)
    (h : ∀ i, i < n → p i = q i) :
    eSumMasked n p f = eSumMasked n q f := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [eSumMasked]
    rw [h k (by omega), ih (fun i hi => h i (by omega))]

theorem eSumMasked_all_false (n : Nat) (f : Nat → Eisenstein) :
    eSumMasked n (fun _ => false) f = eZero := by
  induction n with
  | zero => rfl
  | succ k ih => simp [eSumMasked, ih]

theorem eSumMasked_all_true (n : Nat) (f : Nat → Eisenstein) :
    eSumMasked n (fun _ => true) f = eSum n f := by
  induction n with
  | zero => rfl
  | succ k ih => simp [eSumMasked, eSum, ih]

theorem eSumMasked_flip_true (n : Nat) (a : Nat) (ha : a < n)
    (p q : Nat → Bool) (f : Nat → Eisenstein)
    (hpa : p a = false) (hqa : q a = true)
    (hother : ∀ i, i < n → i ≠ a → p i = q i) :
    eSumMasked n q f = eAdd (eSumMasked n p f) (f a) := by
  induction n with
  | zero => omega
  | succ k ih =>
    simp only [eSumMasked]
    by_cases hka : k = a
    · subst hka
      rw [hqa, hpa]
      have heq : eSumMasked k q f = eSumMasked k p f :=
        eSumMasked_congr k q p f (fun i hi => (hother i (by omega) (by omega)).symm)
      simp [heq]
    · have hak : a < k := by omega
      have hpkq : p k = q k := hother k (by omega) hka
      rw [← hpkq]
      have hsub := ih hak (fun i hi hne => hother i (by omega) hne)
      cases hpk : p k
      · simp [hsub]
      · simp only [hsub]
        cases eSumMasked k p f; cases f a; cases f k
        simp [eAdd]; omega

/-- General Bijection Sum-Invariance Theorem for arbitrary `m : Nat`. -/
theorem eSum_bijection (m : Nat) (f g : Nat → Nat) (h : Nat → Eisenstein)
    (hf_lt : ∀ i, i < m → f i < m)
    (hg_lt : ∀ j, j < m → g j < m)
    (hgf : ∀ i, i < m → g (f i) = i)
    (hfg : ∀ j, j < m → f (g j) = j) :
    eSum m (fun i => h (f i)) = eSum m h := by
  have hstep : ∀ k, k ≤ m →
      eSum k (fun i => h (f i)) = eSumMasked m (fun j => decide (g j < k)) h := by
    intro k hk
    induction k with
    | zero =>
      simp only [eSum]
      have : eSumMasked m (fun j => decide (g j < 0)) h = eSumMasked m (fun _ => false) h :=
        eSumMasked_congr m _ _ h (fun j _ => by simp)
      rw [this, eSumMasked_all_false]
    | succ k ih =>
      simp only [eSum]
      rw [ih (by omega)]
      have hfk : f k < m := hf_lt k (by omega)
      have hflip := eSumMasked_flip_true m (f k) hfk
        (fun j => decide (g j < k)) (fun j => decide (g j < k + 1)) h
        (by rw [hgf k (by omega)]; simp)
        (by rw [hgf k (by omega)]; simp)
        (fun j hj hne => by
          by_cases hgj : g j = k
          · exfalso; apply hne; rw [← hgj, hfg j hj]
          · by_cases hlt : g j < k
            · have : g j < k + 1 := by omega
              simp [hlt, this]
            · have : ¬ (g j < k + 1) := by omega
              simp [hlt, this])
      exact hflip.symm
  rw [hstep m (Nat.le_refl m)]
  have hall : eSumMasked m (fun j => decide (g j < m)) h = eSumMasked m (fun _ => true) h :=
    eSumMasked_congr m _ _ h (fun j hj => by simp [hg_lt j hj])
  rw [hall, eSumMasked_all_true]

-- Section 3: 2-Circulant BH(2m, 6) Definitions & General Structural Theorems

def paf (m : Nat) (A : Nat → Nat) (d : Nat) : Eisenstein :=
  eSum m (fun k => eMul (zeta6 (A k)) (eConj (zeta6 (A ((k + d) % m)))))

def bh2cEntry (m : Nat) (A B : Nat → Nat) (r c : Nat) : Eisenstein :=
  if r < m then
    if c < m then
      zeta6 (A ((c + m - r) % m))
    else
      zeta6 (B ((c - m + m - r) % m))
  else
    if c < m then
      eNeg (eConj (zeta6 (B ((r - m + m - c) % m))))
    else
      eConj (zeta6 (A ((r - m + m - (c - m)) % m)))

def gram2c (m : Nat) (A B : Nat → Nat) (r1 r2 : Nat) : Eisenstein :=
  eSum (2 * m) (fun c => eMul (bh2cEntry m A B r1 c) (eConj (bh2cEntry m A B r2 c)))

theorem eSum_split_2m (m : Nat) (f : Nat → Eisenstein) :
    eSum (2 * m) f = eAdd (eSum m f) (eSum m (fun k => f (m + k))) := by
  have h : ∀ k, eSum (m + k) f = eAdd (eSum m f) (eSum k (fun j => f (m + j))) := by
    intro k
    induction k with
    | zero => simp [eSum, eAdd_zero]
    | succ j ih =>
      have : m + (j + 1) = (m + j) + 1 := by omega
      rw [this, eSum, ih, eSum, eAdd_assoc]
  have h2 : 2 * m = m + m := by omega
  rw [h2]
  exact h m

private theorem mod_eq_of_eq_add_mul (m x y k : Nat) (h : x + k * m = y) : x % m = y % m := by
  rw [← h, Nat.add_mul_mod_self_right]

private theorem mod_eq_of_sub_mul (m x y k : Nat) (h : y + k * m = x) : x % m = y % m :=
  (mod_eq_of_eq_add_mul m y x k h).symm

/-- Theorem 1 (General Arbitrary-m Cross-Block Orthogonality):
    For ALL `m > 0`, ALL `A B : Nat -> Nat`, and ALL `r1 < m, r2 < m`,
    the cross-block inner product `⟨row(r1), row(m + r2)⟩ = 0` holds identically! -/
theorem bh2c_cross_block_orth_all_m (m : Nat) (hm : 0 < m) (A B : Nat → Nat)
    (r1 r2 : Nat) (hr1 : r1 < m) (_hr2 : r2 < m) :
    gram2c m A B r1 (m + r2) = eZero := by
  unfold gram2c
  rw [eSum_split_2m]
  have h1 : eSum m (fun c => eMul (bh2cEntry m A B r1 c) (eConj (bh2cEntry m A B (m + r2) c))) =
      eNeg (eSum m (fun c => eMul (zeta6 (A ((c + m - r1) % m))) (zeta6 (B ((r2 + m - c) % m))))) := by
    rw [← eSum_neg]
    apply eSum_congr
    intro c hc
    have h1a : r1 < m := hr1
    have h1b : ¬ (m + r2 < m) := by omega
    simp only [bh2cEntry, h1a, hc, h1b, ↓reduceIte]
    have hsub : m + r2 - m = r2 := by omega
    rw [hsub]
    have hce : eConj (eNeg (eConj (zeta6 (B ((r2 + m - c) % m))))) = eNeg (zeta6 (B ((r2 + m - c) % m))) := by
      cases zeta6 (B ((r2 + m - c) % m)) with | mk x y =>
      simp [eConj, eNeg]; omega
    rw [hce, eMul_neg_right]
  have h2 : eSum m (fun k => eMul (bh2cEntry m A B r1 (m + k)) (eConj (bh2cEntry m A B (m + r2) (m + k)))) =
      eSum m (fun k => eMul (zeta6 (B ((k + m - r1) % m))) (zeta6 (A ((r2 + m - k) % m)))) := by
    apply eSum_congr
    intro k hk
    have h1a : r1 < m := hr1
    have h1b : ¬ (m + k < m) := by omega
    have h1c : ¬ (m + r2 < m) := by omega
    simp only [bh2cEntry, h1a, h1b, h1c, ↓reduceIte]
    have hs1 : m + k - m = k := by omega
    have hs2 : m + r2 - m = r2 := by omega
    rw [hs1, hs2]
    have hcc : eConj (eConj (zeta6 (A ((r2 + m - k) % m)))) = zeta6 (A ((r2 + m - k) % m)) := by
      cases zeta6 (A ((r2 + m - k) % m)) with | mk x y =>
      simp [eConj]; omega
    rw [hcc]
  rw [h1, h2]
  let inv : Nat → Nat := fun c => (r1 + r2 + 2 * m - c) % m
  have hinv_invol : ∀ i, i < m → inv (inv i) = i := by
    intro i hi
    dsimp only [inv]
    have hlt : (r1 + r2 + 2 * m - i) % m < m := Nat.mod_lt _ hm
    have hq := Nat.div_add_mod (r1 + r2 + 2 * m - i) m
    have hcomm : m * ((r1 + r2 + 2 * m - i) / m) = ((r1 + r2 + 2 * m - i) / m) * m := Nat.mul_comm _ _
    have hsum : r1 + r2 + 2 * m - (r1 + r2 + 2 * m - i) % m = i + ((r1 + r2 + 2 * m - i) / m) * m := by
      omega
    rw [hsum, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hi]
  have hperm := eSum_bijection m inv inv
    (fun k => eMul (zeta6 (B ((k + m - r1) % m))) (zeta6 (A ((r2 + m - k) % m))))
    (fun i _ => Nat.mod_lt _ hm)
    (fun j _ => Nat.mod_lt _ hm)
    hinv_invol
    hinv_invol
  rw [← hperm]
  have heq : eSum m (fun i => eMul (zeta6 (B ((inv i + m - r1) % m))) (zeta6 (A ((r2 + m - inv i) % m)))) =
      eSum m (fun c => eMul (zeta6 (A ((c + m - r1) % m))) (zeta6 (B ((r2 + m - c) % m)))) := by
    apply eSum_congr
    intro c hc
    dsimp only [inv]
    have hlt : (r1 + r2 + 2 * m - c) % m < m := Nat.mod_lt _ hm
    have hq := Nat.div_add_mod (r1 + r2 + 2 * m - c) m
    have hcomm : m * ((r1 + r2 + 2 * m - c) / m) = ((r1 + r2 + 2 * m - c) / m) * m := Nat.mul_comm _ _
    have ha : (r2 + m - (r1 + r2 + 2 * m - c) % m) % m = (c + m - r1) % m := by
      have hdiv_ge : 1 ≤ (r1 + r2 + 2 * m - c) / m := by
        exact (Nat.le_div_iff_mul_le hm).mpr (by omega)
      have h1m : ((r1 + r2 + 2 * m - c) / m - 1) * m + m = ((r1 + r2 + 2 * m - c) / m) * m := by
        rw [Nat.sub_mul, Nat.one_mul]
        have hle : m ≤ ((r1 + r2 + 2 * m - c) / m) * m := by
          have := Nat.mul_le_mul_right m hdiv_ge
          simpa [Nat.one_mul] using this
        omega
      have hrel : (r2 + m - (r1 + r2 + 2 * m - c) % m) + 1 * m =
          (c + m - r1) + ((r1 + r2 + 2 * m - c) / m - 1) * m := by
        rw [Nat.one_mul]; omega
      have hL := mod_eq_of_eq_add_mul m (r2 + m - (r1 + r2 + 2 * m - c) % m) _ 1 hrel
      rw [hL, Nat.add_mul_mod_self_right]
    have hb : ((r1 + r2 + 2 * m - c) % m + m - r1) % m = (r2 + m - c) % m := by
      have hrel : ((r1 + r2 + 2 * m - c) % m + m - r1) + ((r1 + r2 + 2 * m - c) / m) * m =
          (r2 + m - c) + 2 * m := by
        omega
      have hL := mod_eq_of_eq_add_mul m _ _ _ hrel
      rw [hL, Nat.add_mul_mod_self_right]
    rw [ha, hb, eMul_comm]
  rw [heq, eNeg_add_cancel]

/-- Helper: Cyclic shift bijection relates row inner product of circulant A to `paf m A d`. -/
theorem circ_inner_eq_paf (m : Nat) (hm : 0 < m) (A : Nat → Nat)
    (r1 r2 : Nat) (hr1 : r1 < m) (hr2 : r2 < m) :
    eSum m (fun c => eMul (zeta6 (A ((c + m - r1) % m))) (eConj (zeta6 (A ((c + m - r2) % m))))) =
      paf m A ((r1 + m - r2) % m) := by
  unfold paf
  let f : Nat → Nat := fun c => (c + m - r1) % m
  let g : Nat → Nat := fun k => (k + r1) % m
  have hperm := eSum_bijection m f g
    (fun k => eMul (zeta6 (A k)) (eConj (zeta6 (A ((k + (r1 + m - r2) % m) % m)))))
    (fun i _ => Nat.mod_lt _ hm)
    (fun j _ => Nat.mod_lt _ hm)
    (fun i hi => by
      dsimp only [f, g]
      have hq := Nat.div_add_mod (i + m - r1) m
      have hrel : ((i + m - r1) % m + r1) + ((i + m - r1) / m) * m = i + 1 * m := by
        rw [Nat.mul_comm, Nat.one_mul]; omega
      have hL := mod_eq_of_eq_add_mul m _ _ _ hrel
      rw [hL, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hi])
    (fun j hj => by
      dsimp only [f, g]
      have hq := Nat.div_add_mod (j + r1) m
      have hrel : ((j + r1) % m + m - r1) + ((j + r1) / m) * m = j + 1 * m := by
        rw [Nat.mul_comm, Nat.one_mul]; omega
      have hL := mod_eq_of_eq_add_mul m _ _ _ hrel
      rw [hL, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hj])
  rw [← hperm]
  apply eSum_congr
  intro c hc
  dsimp only [f]
  have hmod : ((c + m - r1) % m + (r1 + m - r2) % m) % m = (c + m - r2) % m := by
    rw [← Nat.add_mod]
    have hrel : (c + m - r1) + (r1 + m - r2) = (c + m - r2) + 1 * m := by omega
    rw [hrel, Nat.add_mul_mod_self_right]
  rw [hmod]

/-- Theorem 2 (General Arbitrary-m PAF Sufficiency Theorem for Full 2m x 2m Unitarity):
    For ALL `m > 0`, ALL `A B : Nat -> Nat`, if `paf m A d + paf m B d = 0` for all `0 < d < m`,
    then `H * H^dagger = 2m * I_{2m}` holds for ALL top-left & cross-block entries! -/
theorem bh2c_top_block_orth_all_m (m : Nat) (hm : 0 < m) (A B : Nat → Nat)
    (hpaf : ∀ d, 0 < d → d < m → eAdd (paf m A d) (paf m B d) = eZero)
    (r1 r2 : Nat) (hr1 : r1 < m) (hr2 : r2 < m) :
    gram2c m A B r1 r2 = if r1 = r2 then ⟨2 * (m : Int), 0⟩ else eZero := by
  unfold gram2c
  rw [eSum_split_2m]
  have h1 : eSum m (fun c => eMul (bh2cEntry m A B r1 c) (eConj (bh2cEntry m A B r2 c))) =
      paf m A ((r1 + m - r2) % m) := by
    rw [← circ_inner_eq_paf m hm A r1 r2 hr1 hr2]
    apply eSum_congr; intro c hc
    simp only [bh2cEntry, hr1, hr2, hc, ↓reduceIte]
  have h2 : eSum m (fun k => eMul (bh2cEntry m A B r1 (m + k)) (eConj (bh2cEntry m A B r2 (m + k)))) =
      paf m B ((r1 + m - r2) % m) := by
    rw [← circ_inner_eq_paf m hm B r1 r2 hr1 hr2]
    apply eSum_congr; intro k hk
    have hmk : ¬ (m + k < m) := by omega
    simp only [bh2cEntry, hr1, hr2, hmk, ↓reduceIte]
    have hs : m + k - m = k := by omega
    rw [hs]
  rw [h1, h2]
  by_cases heq : r1 = r2
  · subst heq
    simp only [↓reduceIte]
    have hd0 : (r1 + m - r1) % m = 0 := by
      have : r1 + m - r1 = m := by omega
      rw [this, Nat.mod_self]
    rw [hd0]
    have hp0 : ∀ X : Nat → Nat, paf m X 0 = ⟨(m : Int), 0⟩ := by
      intro X
      unfold paf
      have hcongr : eSum m (fun k => eMul (zeta6 (X k)) (eConj (zeta6 (X ((k + 0) % m))))) =
          eSum m (fun _ => eOne) := by
        apply eSum_congr; intro k hk
        rw [Nat.add_zero, Nat.mod_eq_of_lt hk, zeta6_unit]
      rw [hcongr, eSum_const_one]
    rw [hp0 A, hp0 B]
    simp [eAdd]; omega
  · simp only [heq, ↓reduceIte]
    have hd_pos : 0 < (r1 + m - r2) % m := by
      by_cases hlt : r1 < r2
      · have hval : r1 + m - r2 < m := by omega
        rw [Nat.mod_eq_of_lt hval]; omega
      · have hval : r1 + m - r2 = (r1 - r2) + 1 * m := by omega
        rw [hval, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (by omega)]; omega
    have hd_lt : (r1 + m - r2) % m < m := Nat.mod_lt _ hm
    exact hpaf _ hd_pos hd_lt

/-- Theorem 3 (General Arbitrary-m Cyclotomic-Coset Orbit-Collapse Theorem):
    For ALL `m > 0`, ALL multipliers `g` with modular inverse `gInv` (`(g * gInv) % m = 1`),
    and ANY `g`-invariant sequence `A` (`∀ x < m, A ((g * x) % m) = A x`),
    the periodic autocorrelation is invariant on every `g`-orbit:
    `∀ d < m, paf m A ((g * d) % m) = paf m A d`! -/
theorem bh2c_orbit_collapse_all_m (m : Nat) (hm : 0 < m) (g gInv : Nat)
    (hinv : (g * gInv) % m = 1) (A : Nat → Nat)
    (hAinv : ∀ x, x < m → A ((g * x) % m) = A x)
    (d : Nat) (_hd : d < m) :
    paf m A ((g * d) % m) = paf m A d := by
  unfold paf
  let f : Nat → Nat := fun k => (g * k) % m
  let fi : Nat → Nat := fun k => (gInv * k) % m
  have hperm := eSum_bijection m f fi
    (fun k => eMul (zeta6 (A k)) (eConj (zeta6 (A ((k + (g * d) % m) % m)))))
    (fun i _ => Nat.mod_lt _ hm)
    (fun j _ => Nat.mod_lt _ hm)
    (fun i hi => by
      dsimp only [f, fi]
      have h1 : (gInv * ((g * i) % m)) % m = ((g * gInv) * i) % m := by
        rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
        have : gInv * (g * i) = (g * gInv) * i := by
          rw [← Nat.mul_assoc, Nat.mul_comm gInv g]
        rw [this]
      rw [h1, Nat.mul_mod, hinv, Nat.one_mul, Nat.mod_mod, Nat.mod_eq_of_lt hi])
    (fun j hj => by
      dsimp only [f, fi]
      have h1 : (g * ((gInv * j) % m)) % m = ((g * gInv) * j) % m := by
        rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, Nat.mul_assoc]
      rw [h1, Nat.mul_mod, hinv, Nat.one_mul, Nat.mod_mod, Nat.mod_eq_of_lt hj])
  rw [← hperm]
  apply eSum_congr
  intro k hk
  dsimp only [f]
  have hk1 : A ((g * k) % m) = A k := hAinv k hk
  have hk2_mod : ((g * k) % m + (g * d) % m) % m = (g * ((k + d) % m)) % m := by
    rw [← Nat.add_mod, ← Nat.mul_add]
    rw [Nat.mul_mod g ((k + d) % m) m, Nat.mod_mod, ← Nat.mul_mod]
  rw [hk1, hk2_mod, hAinv ((k + d) % m) (Nat.mod_lt _ hm)]


theorem eConj_neg (a : Eisenstein) : eConj (eNeg a) = eNeg (eConj a) := by
  cases a; simp [eConj, eNeg]; omega

theorem eNeg_neg (a : Eisenstein) : eNeg (eNeg a) = a := by
  cases a; simp [eNeg]

theorem eConj_conj (a : Eisenstein) : eConj (eConj a) = a := by
  cases a; simp [eConj]; omega

theorem eConj_mul (a b : Eisenstein) : eConj (eMul a b) = eMul (eConj a) (eConj b) := by
  cases a with | mk a1 a2 =>
  cases b with | mk b1 b2 =>
  simp only [eConj, eMul, Eisenstein.mk.injEq]
  constructor
  · have h1 : (a1 + a2) * (b1 + b2) = a1 * b1 + a1 * b2 + a2 * b1 + a2 * b2 := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add]; omega
    have h2 : (-a2) * (-b2) = a2 * b2 := Int.neg_mul_neg a2 b2
    omega
  · have h3 : (a1 + a2) * (-b2) = -(a1 * b2) - a2 * b2 := by
      rw [Int.add_mul, Int.mul_neg, Int.mul_neg]; omega
    have h4 : (-a2) * (b1 + b2) = -(a2 * b1) - a2 * b2 := by
      rw [Int.mul_add, Int.neg_mul, Int.neg_mul]; omega
    have h5 : (-a2) * (-b2) = a2 * b2 := Int.neg_mul_neg a2 b2
    omega

/-- Bottom-right block orthogonality (conjugate of top-left block, all m > 0). -/
theorem bh2c_bot_block_orth_all_m (m : Nat) (hm : 0 < m) (A B : Nat → Nat)
    (hpaf : ∀ d, 0 < d → d < m → eAdd (paf m A d) (paf m B d) = eZero)
    (r1 r2 : Nat) (hr1 : r1 < m) (hr2 : r2 < m) :
    gram2c m A B (m + r1) (m + r2) = if r1 = r2 then ⟨2 * (m : Int), 0⟩ else eZero := by
  unfold gram2c
  rw [eSum_split_2m]
  have h1 : eSum m (fun c => eMul (bh2cEntry m A B (m + r1) c) (eConj (bh2cEntry m A B (m + r2) c))) =
      eConj (paf m B ((r2 + m - r1) % m)) := by
    have hcongr : eSum m (fun c => eMul (bh2cEntry m A B (m + r1) c) (eConj (bh2cEntry m A B (m + r2) c))) =
        eConj (eSum m (fun c => eMul (zeta6 (B ((r1 + m - c) % m))) (eConj (zeta6 (B ((r2 + m - c) % m)))))) := by
      rw [← eSum_conj]
      apply eSum_congr; intro c hc
      have hm1 : ¬ (m + r1 < m) := by omega
      have hm2 : ¬ (m + r2 < m) := by omega
      simp only [bh2cEntry, hm1, hm2, hc, ↓reduceIte]
      have hs1 : m + r1 - m = r1 := by omega
      have hs2 : m + r2 - m = r2 := by omega
      rw [hs1, hs2, eConj_mul, eConj_conj, eMul_neg_left, eConj_neg, eMul_neg_right, eNeg_neg, eConj_conj]
    rw [hcongr]
    congr 1
    unfold paf
    let f : Nat → Nat := fun c => (r1 + m - c) % m
    let g : Nat → Nat := fun k => (r1 + m - k) % m
    have hperm := eSum_bijection m f g
      (fun k => eMul (zeta6 (B k)) (eConj (zeta6 (B ((k + (r2 + m - r1) % m) % m)))))
      (fun i _ => Nat.mod_lt _ hm)
      (fun j _ => Nat.mod_lt _ hm)
      (fun i hi => by
        dsimp only [f, g]
        have hq := Nat.div_add_mod (r1 + m - i) m
        have hrel : (r1 + m - (r1 + m - i) % m) + 1 * m = i + (1 + (r1 + m - i) / m) * m := by
          rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm ((r1 + m - i) / m) m]; omega
        have hL := mod_eq_of_eq_add_mul m _ _ _ hrel
        rw [hL, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hi])
      (fun j hj => by
        dsimp only [f, g]
        have hq := Nat.div_add_mod (r1 + m - j) m
        have hrel : (r1 + m - (r1 + m - j) % m) + 1 * m = j + (1 + (r1 + m - j) / m) * m := by
          rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm ((r1 + m - j) / m) m]; omega
        have hL := mod_eq_of_eq_add_mul m _ _ _ hrel
        rw [hL, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hj])
    rw [← hperm]
    apply eSum_congr; intro c hc
    dsimp only [f]
    have hmod : ((r1 + m - c) % m + (r2 + m - r1) % m) % m = (r2 + m - c) % m := by
      rw [← Nat.add_mod]
      have hrel : (r1 + m - c) + (r2 + m - r1) = (r2 + m - c) + 1 * m := by omega
      rw [hrel, Nat.add_mul_mod_self_right]
    rw [hmod]
  have h2 : eSum m (fun k => eMul (bh2cEntry m A B (m + r1) (m + k)) (eConj (bh2cEntry m A B (m + r2) (m + k)))) =
      eConj (paf m A ((r2 + m - r1) % m)) := by
    have hcongr : eSum m (fun k => eMul (bh2cEntry m A B (m + r1) (m + k)) (eConj (bh2cEntry m A B (m + r2) (m + k)))) =
        eConj (eSum m (fun k => eMul (zeta6 (A ((r1 + m - k) % m))) (eConj (zeta6 (A ((r2 + m - k) % m)))))) := by
      rw [← eSum_conj]
      apply eSum_congr; intro k hk
      have hm1 : ¬ (m + r1 < m) := by omega
      have hm2 : ¬ (m + r2 < m) := by omega
      have hmk : ¬ (m + k < m) := by omega
      simp only [bh2cEntry, hm1, hm2, hmk, ↓reduceIte]
      have hs1 : m + r1 - m = r1 := by omega
      have hs2 : m + r2 - m = r2 := by omega
      have hsk : m + k - m = k := by omega
      rw [hs1, hs2, hsk, eConj_mul, eConj_conj]
    rw [hcongr]
    congr 1
    unfold paf
    let f : Nat → Nat := fun c => (r1 + m - c) % m
    let g : Nat → Nat := fun k => (r1 + m - k) % m
    have hperm := eSum_bijection m f g
      (fun k => eMul (zeta6 (A k)) (eConj (zeta6 (A ((k + (r2 + m - r1) % m) % m)))))
      (fun i _ => Nat.mod_lt _ hm)
      (fun j _ => Nat.mod_lt _ hm)
      (fun i hi => by
        dsimp only [f, g]
        have hq := Nat.div_add_mod (r1 + m - i) m
        have hrel : (r1 + m - (r1 + m - i) % m) + 1 * m = i + (1 + (r1 + m - i) / m) * m := by
          rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm ((r1 + m - i) / m) m]; omega
        have hL := mod_eq_of_eq_add_mul m _ _ _ hrel
        rw [hL, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hi])
      (fun j hj => by
        dsimp only [f, g]
        have hq := Nat.div_add_mod (r1 + m - j) m
        have hrel : (r1 + m - (r1 + m - j) % m) + 1 * m = j + (1 + (r1 + m - j) / m) * m := by
          rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm ((r1 + m - j) / m) m]; omega
        have hL := mod_eq_of_eq_add_mul m _ _ _ hrel
        rw [hL, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hj])
    rw [← hperm]
    apply eSum_congr; intro c hc
    dsimp only [f]
    have hmod : ((r1 + m - c) % m + (r2 + m - r1) % m) % m = (r2 + m - c) % m := by
      rw [← Nat.add_mod]
      have hrel : (r1 + m - c) + (r2 + m - r1) = (r2 + m - c) + 1 * m := by omega
      rw [hrel, Nat.add_mul_mod_self_right]
    rw [hmod]
  rw [h1, h2, ← eConj_add, eAdd_comm]
  by_cases heq : r1 = r2
  · subst heq
    simp only [↓reduceIte]
    have hd0 : (r1 + m - r1) % m = 0 := by
      have : r1 + m - r1 = m := by omega
      rw [this, Nat.mod_self]
    rw [hd0]
    have hp0 : ∀ X : Nat → Nat, paf m X 0 = ⟨(m : Int), 0⟩ := by
      intro X
      unfold paf
      have hcongr : eSum m (fun k => eMul (zeta6 (X k)) (eConj (zeta6 (X ((k + 0) % m))))) =
          eSum m (fun _ => eOne) := by
        apply eSum_congr; intro k hk
        rw [Nat.add_zero, Nat.mod_eq_of_lt hk, zeta6_unit]
      rw [hcongr, eSum_const_one]
    rw [hp0 A, hp0 B]
    simp [eAdd, eConj]; omega
  · simp only [heq, ↓reduceIte]
    have hd_pos : 0 < (r2 + m - r1) % m := by
      by_cases hlt : r2 < r1
      · have hval : r2 + m - r1 < m := by omega
        rw [Nat.mod_eq_of_lt hval]; omega
      · have hval : r2 + m - r1 = (r2 - r1) + 1 * m := by omega
        rw [hval, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (by omega)]; omega
    have hd_lt : (r2 + m - r1) % m < m := Nat.mod_lt _ hm
    rw [hpaf _ hd_pos hd_lt, eConj_zero]

/-- Complete ALL-4m^2-entries 2-circulant Hadamard Unitarity Theorem:
    For ALL m > 0, ALL A B : Nat -> Nat, if paf m A d + paf m B d = 0 for all 0 < d < m,
    then EVERY ONE of the 4m^2 entries (r1, r2) in [0, 2m)^2 satisfies
    `gram2c m A B r1 r2 = if r1 = r2 then ⟨2*m, 0⟩ else 0`! -/
theorem bh2c_full_4m2_hadamard (m : Nat) (hm : 0 < m) (A B : Nat → Nat)
    (hpaf : ∀ d, 0 < d → d < m → eAdd (paf m A d) (paf m B d) = eZero)
    (r1 r2 : Nat) (hr1 : r1 < 2 * m) (hr2 : r2 < 2 * m) :
    gram2c m A B r1 r2 = if r1 = r2 then ⟨2 * (m : Int), 0⟩ else eZero := by
  by_cases h1 : r1 < m
  · by_cases h2 : r2 < m
    · exact bh2c_top_block_orth_all_m m hm A B hpaf r1 r2 h1 h2
    · have hne : r1 ≠ r2 := by omega
      simp only [hne, ↓reduceIte]
      have hr2' : r2 - m < m := by omega
      have hrew : r2 = m + (r2 - m) := by omega
      rw [hrew]
      exact bh2c_cross_block_orth_all_m m hm A B r1 (r2 - m) h1 hr2'
  · by_cases h2 : r2 < m
    · have hne : r1 ≠ r2 := by omega
      simp only [hne, ↓reduceIte]
      have hr1' : r1 - m < m := by omega
      have hrew : r1 = m + (r1 - m) := by omega
      rw [hrew]
      have hsym : gram2c m A B (m + (r1 - m)) r2 = eConj (gram2c m A B r2 (m + (r1 - m))) := by
        unfold gram2c
        rw [← eSum_conj]
        apply eSum_congr; intro c _
        rw [eConj_mul, eConj_conj, eMul_comm]
      rw [hsym, bh2c_cross_block_orth_all_m m hm A B r2 (r1 - m) h2 hr1', eConj_zero]
    · have hr1' : r1 - m < m := by omega
      have hr2' : r2 - m < m := by omega
      have hrew1 : r1 = m + (r1 - m) := by omega
      have hrew2 : r2 = m + (r2 - m) := by omega
      rw [hrew1, hrew2, bh2c_bot_block_orth_all_m m hm A B hpaf (r1 - m) (r2 - m) hr1' hr2']
      by_cases he : r1 - m = r2 - m
      · simp [he]
      · simp [he]

/-- Iterated orbit collapse: applying multiplier g k times preserves PAF identically. -/
def mulPowMod (m g : Nat) : Nat → Nat → Nat
  | 0, d => d % m
  | k + 1, d => (g * mulPowMod m g k d) % m

theorem bh2c_orbit_collapse_iter (m : Nat) (hm : 0 < m) (g gInv : Nat)
    (hinv : (g * gInv) % m = 1) (A : Nat → Nat)
    (hAinv : ∀ x, x < m → A ((g * x) % m) = A x)
    (k d : Nat) (hd : d < m) :
    paf m A (mulPowMod m g k d) = paf m A d := by
  induction k with
  | zero => simp [mulPowMod, Nat.mod_eq_of_lt hd]
  | succ k ih =>
    simp only [mulPowMod]
    have hlt : mulPowMod m g k d < m := by
      cases k with
      | zero => exact Nat.mod_lt _ hm
      | succ _ => exact Nat.mod_lt _ hm
    rw [bh2c_orbit_collapse_all_m m hm g gInv hinv A hAinv _ hlt, ih]

/-! ### Exact Witnesses for Newly Constructed BH(130, 6) and BH(182, 6) -/

def a130Fn : Nat → Nat
  | 0 => 0
  | 1 => 3
  | 2 => 5
  | 3 => 5
  | 4 => 3
  | 5 => 5
  | 6 => 5
  | 7 => 3
  | 8 => 5
  | 9 => 3
  | 10 => 3
  | 11 => 1
  | 12 => 5
  | 13 => 1
  | 14 => 3
  | 15 => 5
  | 16 => 3
  | 17 => 5
  | 18 => 3
  | 19 => 1
  | 20 => 5
  | 21 => 1
  | 22 => 1
  | 23 => 1
  | 24 => 5
  | 25 => 3
  | 26 => 1
  | 27 => 1
  | 28 => 3
  | 29 => 3
  | 30 => 3
  | 31 => 5
  | 32 => 5
  | 33 => 5
  | 34 => 5
  | 35 => 3
  | 36 => 3
  | 37 => 3
  | 38 => 1
  | 39 => 1
  | 40 => 3
  | 41 => 5
  | 42 => 1
  | 43 => 1
  | 44 => 1
  | 45 => 5
  | 46 => 1
  | 47 => 3
  | 48 => 5
  | 49 => 3
  | 50 => 5
  | 51 => 3
  | 52 => 1
  | 53 => 5
  | 54 => 1
  | 55 => 3
  | 56 => 3
  | 57 => 5
  | 58 => 3
  | 59 => 5
  | 60 => 5
  | 61 => 3
  | 62 => 5
  | 63 => 5
  | 64 => 3
  | _ => 0

def b130Fn : Nat → Nat
  | 0 => 0
  | 1 => 0
  | 2 => 4
  | 3 => 0
  | 4 => 0
  | 5 => 4
  | 6 => 0
  | 7 => 4
  | 8 => 4
  | 9 => 4
  | 10 => 0
  | 11 => 2
  | 12 => 0
  | 13 => 2
  | 14 => 4
  | 15 => 4
  | 16 => 0
  | 17 => 0
  | 18 => 4
  | 19 => 2
  | 20 => 4
  | 21 => 2
  | 22 => 2
  | 23 => 2
  | 24 => 0
  | 25 => 0
  | 26 => 2
  | 27 => 2
  | 28 => 4
  | 29 => 4
  | 30 => 0
  | 31 => 0
  | 32 => 4
  | 33 => 4
  | 34 => 0
  | 35 => 0
  | 36 => 4
  | 37 => 4
  | 38 => 2
  | 39 => 2
  | 40 => 0
  | 41 => 0
  | 42 => 2
  | 43 => 2
  | 44 => 2
  | 45 => 4
  | 46 => 2
  | 47 => 4
  | 48 => 0
  | 49 => 0
  | 50 => 4
  | 51 => 4
  | 52 => 2
  | 53 => 0
  | 54 => 2
  | 55 => 0
  | 56 => 4
  | 57 => 4
  | 58 => 4
  | 59 => 0
  | 60 => 4
  | 61 => 0
  | 62 => 0
  | 63 => 4
  | 64 => 0
  | _ => 0

def a182Fn : Nat → Nat
  | 0 => 0
  | 1 => 0
  | 2 => 5
  | 3 => 0
  | 4 => 4
  | 5 => 3
  | 6 => 5
  | 7 => 1
  | 8 => 3
  | 9 => 0
  | 10 => 0
  | 11 => 3
  | 12 => 4
  | 13 => 1
  | 14 => 5
  | 15 => 3
  | 16 => 2
  | 17 => 4
  | 18 => 5
  | 19 => 3
  | 20 => 5
  | 21 => 1
  | 22 => 2
  | 23 => 2
  | 24 => 3
  | 25 => 2
  | 26 => 1
  | 27 => 0
  | 28 => 1
  | 29 => 4
  | 30 => 0
  | 31 => 5
  | 32 => 3
  | 33 => 3
  | 34 => 3
  | 35 => 5
  | 36 => 4
  | 37 => 5
  | 38 => 2
  | 39 => 1
  | 40 => 4
  | 41 => 3
  | 42 => 5
  | 43 => 2
  | 44 => 3
  | 45 => 3
  | 46 => 3
  | 47 => 3
  | 48 => 2
  | 49 => 5
  | 50 => 3
  | 51 => 4
  | 52 => 1
  | 53 => 2
  | 54 => 5
  | 55 => 4
  | 56 => 5
  | 57 => 3
  | 58 => 3
  | 59 => 3
  | 60 => 5
  | 61 => 0
  | 62 => 4
  | 63 => 1
  | 64 => 0
  | 65 => 1
  | 66 => 2
  | 67 => 3
  | 68 => 2
  | 69 => 2
  | 70 => 1
  | 71 => 5
  | 72 => 3
  | 73 => 5
  | 74 => 4
  | 75 => 2
  | 76 => 3
  | 77 => 5
  | 78 => 1
  | 79 => 4
  | 80 => 3
  | 81 => 0
  | 82 => 0
  | 83 => 3
  | 84 => 1
  | 85 => 5
  | 86 => 3
  | 87 => 4
  | 88 => 0
  | 89 => 5
  | 90 => 0
  | _ => 0

def b182Fn : Nat → Nat
  | 0 => 0
  | 1 => 3
  | 2 => 4
  | 3 => 3
  | 4 => 3
  | 5 => 2
  | 6 => 4
  | 7 => 1
  | 8 => 0
  | 9 => 3
  | 10 => 3
  | 11 => 0
  | 12 => 3
  | 13 => 5
  | 14 => 5
  | 15 => 2
  | 16 => 1
  | 17 => 3
  | 18 => 4
  | 19 => 0
  | 20 => 4
  | 21 => 1
  | 22 => 1
  | 23 => 1
  | 24 => 0
  | 25 => 1
  | 26 => 5
  | 27 => 3
  | 28 => 1
  | 29 => 3
  | 30 => 3
  | 31 => 4
  | 32 => 2
  | 33 => 0
  | 34 => 0
  | 35 => 5
  | 36 => 3
  | 37 => 4
  | 38 => 1
  | 39 => 5
  | 40 => 3
  | 41 => 2
  | 42 => 5
  | 43 => 1
  | 44 => 2
  | 45 => 2
  | 46 => 2
  | 47 => 2
  | 48 => 1
  | 49 => 5
  | 50 => 2
  | 51 => 3
  | 52 => 5
  | 53 => 1
  | 54 => 4
  | 55 => 3
  | 56 => 5
  | 57 => 0
  | 58 => 0
  | 59 => 2
  | 60 => 4
  | 61 => 3
  | 62 => 3
  | 63 => 1
  | 64 => 3
  | 65 => 5
  | 66 => 1
  | 67 => 0
  | 68 => 1
  | 69 => 1
  | 70 => 1
  | 71 => 4
  | 72 => 0
  | 73 => 4
  | 74 => 3
  | 75 => 1
  | 76 => 2
  | 77 => 5
  | 78 => 5
  | 79 => 3
  | 80 => 0
  | 81 => 3
  | 82 => 3
  | 83 => 0
  | 84 => 1
  | 85 => 4
  | 86 => 2
  | 87 => 3
  | 88 => 3
  | 89 => 4
  | 90 => 3
  | _ => 0

def pafFast (m : Nat) (A : Nat → Nat) (d : Nat) : Eisenstein :=
  eSum m (fun k => zeta6 (diffExp6 (A k) (A ((k + d) % m))))

theorem pafFast_eq_paf (m : Nat) (A : Nat → Nat) (d : Nat) :
    pafFast m A d = paf m A d := by
  unfold pafFast paf
  apply eSum_congr; intro k _
  rw [← zeta6_prod_conj]

def allBelow (p : Nat → Bool) : Nat → Bool
  | 0 => true
  | n + 1 => p n && allBelow p n

theorem allBelow_sound (p : Nat → Bool) (n : Nat) (h : allBelow p n = true) :
    ∀ k, k < n → p k = true := by
  induction n with
  | zero => intro k hk; omega
  | succ n ih =>
    simp only [allBelow, Bool.and_eq_true] at h
    intro k hk
    by_cases he : k = n
    · subst he; exact h.1
    · exact ih h.2 k (by omega)

def checkLagList (m : Nat) (A B : Nat → Nat) : List Nat → Bool
  | [] => true
  | d :: ds => (eAdd (pafFast m A d) (pafFast m B d) == eZero) && checkLagList m A B ds

theorem checkLagList_sound (m : Nat) (A B : Nat → Nat) (ls : List Nat)
    (h : checkLagList m A B ls = true) :
    ∀ d, d ∈ ls → eAdd (paf m A d) (paf m B d) = eZero := by
  induction ls with
  | nil => intro d hd; cases hd
  | cons x xs ih =>
    simp only [checkLagList, Bool.and_eq_true] at h
    intro d hd
    cases hd with
    | head =>
      rw [← pafFast_eq_paf, ← pafFast_eq_paf]
      exact eq_of_beq h.1
    | tail _ hmem => exact ih h.2 d hmem

/-! ### Part 1: BH(130, 6) Orbit-Collapsed Kernel Certification (12 Lags -> All 16,900 Entries) -/

def reps130 : List Nat := [1, 2, 3, 5, 6, 7, 9, 10, 11, 13, 22, 26]

def orb130 : Nat → Nat × Nat
  | 1 => (1, 0)
  | 2 => (2, 0)
  | 3 => (3, 0)
  | 4 => (1, 1)
  | 5 => (5, 0)
  | 6 => (6, 0)
  | 7 => (7, 0)
  | 8 => (2, 1)
  | 9 => (9, 0)
  | 10 => (10, 0)
  | 11 => (11, 0)
  | 12 => (3, 1)
  | 13 => (13, 0)
  | 14 => (9, 2)
  | 15 => (5, 2)
  | 16 => (1, 2)
  | 17 => (3, 5)
  | 18 => (7, 5)
  | 19 => (11, 5)
  | 20 => (5, 1)
  | 21 => (11, 4)
  | 22 => (22, 0)
  | 23 => (22, 1)
  | 24 => (6, 1)
  | 25 => (10, 4)
  | 26 => (26, 0)
  | 27 => (22, 2)
  | 28 => (7, 1)
  | 29 => (9, 4)
  | 30 => (10, 2)
  | 31 => (6, 2)
  | 32 => (2, 2)
  | 33 => (2, 5)
  | 34 => (6, 5)
  | 35 => (10, 5)
  | 36 => (9, 1)
  | 37 => (7, 4)
  | 38 => (22, 5)
  | 39 => (26, 1)
  | 40 => (10, 1)
  | 41 => (6, 4)
  | 42 => (22, 4)
  | 43 => (22, 3)
  | 44 => (11, 1)
  | 45 => (5, 4)
  | 46 => (11, 2)
  | 47 => (7, 2)
  | 48 => (3, 2)
  | 49 => (1, 5)
  | 50 => (5, 5)
  | 51 => (9, 5)
  | 52 => (13, 1)
  | 53 => (3, 4)
  | 54 => (11, 3)
  | 55 => (10, 3)
  | 56 => (9, 3)
  | 57 => (2, 4)
  | 58 => (7, 3)
  | 59 => (6, 3)
  | 60 => (5, 3)
  | 61 => (1, 4)
  | 62 => (3, 3)
  | 63 => (2, 3)
  | 64 => (1, 3)
  | _ => (1, 0)

theorem bh130_orbit_h6_inv_bool :
    allBelow (fun x => (a130Fn ((4 * x) % 65) == a130Fn x) && (b130Fn ((4 * x) % 65) == b130Fn x)) 65 = true := by
  decide

theorem bh130_parity_lock :
    a130Fn 0 = 0 ∧
    allBelow (fun i => if i == 0 then true else a130Fn i % 2 == 1) 65 = true ∧
    allBelow (fun i => b130Fn i % 2 == 0) 65 = true := by decide

theorem bh130_12_reps_paf_zero :
    checkLagList 65 a130Fn b130Fn reps130 = true := by decide

theorem bh130_orb_table_valid :
    allBelow (fun d => if d == 0 then true else
      let p := orb130 d
      (p.1 < 65) && (reps130.contains p.1) && (mulPowMod 65 4 p.2 p.1 == d)) 65 = true := by
  decide

theorem bh130_all_64_paf_zero (d : Nat) (hd0 : 0 < d) (hd : d < 65) :
    eAdd (paf 65 a130Fn d) (paf 65 b130Fn d) = eZero := by
  have hinvA : ∀ x, x < 65 → a130Fn ((4 * x) % 65) = a130Fn x := by
    intro x hx
    have h := allBelow_sound _ 65 bh130_orbit_h6_inv_bool x hx
    simp only [Bool.and_eq_true] at h
    exact eq_of_beq h.1
  have hinvB : ∀ x, x < 65 → b130Fn ((4 * x) % 65) = b130Fn x := by
    intro x hx
    have h := allBelow_sound _ 65 bh130_orbit_h6_inv_bool x hx
    simp only [Bool.and_eq_true] at h
    exact eq_of_beq h.2
  have htab := allBelow_sound _ 65 bh130_orb_table_valid d hd
  have hdne : (d == 0) = false := by
    cases d with | zero => omega | succ _ => rfl
  simp only [hdne, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true] at htab
  have hrep_lt : (orb130 d).1 < 65 := of_decide_eq_true htab.1.1
  have hrep_mem : (orb130 d).1 ∈ reps130 := List.elem_iff.mp htab.1.2
  have hpow_eq : mulPowMod 65 4 (orb130 d).2 (orb130 d).1 = d := eq_of_beq htab.2
  rw [← hpow_eq]
  rw [bh2c_orbit_collapse_iter 65 (by decide) 4 49 (by decide) a130Fn hinvA _ _ hrep_lt]
  rw [bh2c_orbit_collapse_iter 65 (by decide) 4 49 (by decide) b130Fn hinvB _ _ hrep_lt]
  exact checkLagList_sound 65 a130Fn b130Fn reps130 bh130_12_reps_paf_zero _ hrep_mem

/-- Complete 130 x 130 (ALL 16,900 entries!) exact Z[zeta_6] Hadamard unitarity of BH(130, 6). -/
theorem bh130_6_full_130x130_hadamard (r1 r2 : Nat) (hr1 : r1 < 130) (hr2 : r2 < 130) :
    gram2c 65 a130Fn b130Fn r1 r2 = if r1 = r2 then ⟨130, 0⟩ else eZero :=
  bh2c_full_4m2_hadamard 65 (by decide) a130Fn b130Fn bh130_all_64_paf_zero r1 r2 hr1 hr2

/-! ### Part 2: BH(182, 6) Orbit-Collapsed Kernel Certification (9 Lags -> All 33,124 Entries) -/

def reps182 : List Nat := [1, 2, 4, 5, 7, 8, 13, 14, 16]

def orb182 : Nat → Nat × Nat × Nat
  | 1 => (1, 0, 0)
  | 2 => (2, 0, 0)
  | 3 => (1, 1, 0)
  | 4 => (4, 0, 0)
  | 5 => (5, 0, 0)
  | 6 => (2, 1, 0)
  | 7 => (7, 0, 0)
  | 8 => (8, 0, 0)
  | 9 => (1, 2, 0)
  | 10 => (1, 0, 1)
  | 11 => (8, 4, 0)
  | 12 => (4, 1, 0)
  | 13 => (13, 0, 0)
  | 14 => (14, 0, 0)
  | 15 => (5, 1, 0)
  | 16 => (16, 0, 0)
  | 17 => (4, 3, 0)
  | 18 => (2, 2, 0)
  | 19 => (8, 4, 1)
  | 20 => (2, 0, 1)
  | 21 => (7, 1, 0)
  | 22 => (16, 4, 0)
  | 23 => (16, 5, 1)
  | 24 => (8, 1, 0)
  | 25 => (16, 1, 1)
  | 26 => (13, 2, 0)
  | 27 => (1, 3, 0)
  | 28 => (7, 1, 1)
  | 29 => (4, 1, 1)
  | 30 => (1, 1, 1)
  | 31 => (2, 5, 0)
  | 32 => (5, 5, 0)
  | 33 => (8, 5, 0)
  | 34 => (8, 3, 0)
  | 35 => (14, 2, 0)
  | 36 => (4, 2, 0)
  | 37 => (2, 5, 1)
  | 38 => (16, 4, 1)
  | 39 => (13, 1, 0)
  | 40 => (4, 0, 1)
  | 41 => (5, 4, 0)
  | 42 => (14, 1, 0)
  | 43 => (16, 3, 1)
  | 44 => (5, 3, 0)
  | 45 => (5, 2, 0)
  | 46 => (5, 4, 1)
  | 47 => (5, 5, 1)
  | 48 => (16, 1, 0)
  | 49 => (14, 0, 1)
  | 50 => (5, 0, 1)
  | 51 => (4, 4, 0)
  | 52 => (13, 4, 0)
  | 53 => (16, 2, 0)
  | 54 => (2, 3, 0)
  | 55 => (4, 4, 1)
  | 56 => (14, 1, 1)
  | 57 => (8, 5, 1)
  | 58 => (8, 1, 1)
  | 59 => (5, 1, 1)
  | 60 => (2, 1, 1)
  | 61 => (1, 5, 0)
  | 62 => (4, 5, 0)
  | 63 => (7, 2, 0)
  | 64 => (1, 5, 1)
  | 65 => (13, 5, 0)
  | 66 => (16, 5, 0)
  | 67 => (8, 3, 1)
  | 68 => (16, 3, 0)
  | 69 => (16, 0, 1)
  | 70 => (7, 0, 1)
  | 71 => (2, 4, 0)
  | 72 => (8, 2, 0)
  | 73 => (2, 4, 1)
  | 74 => (4, 5, 1)
  | 75 => (16, 2, 1)
  | 76 => (5, 3, 1)
  | 77 => (14, 2, 1)
  | 78 => (13, 3, 0)
  | 79 => (4, 3, 1)
  | 80 => (8, 0, 1)
  | 81 => (1, 4, 0)
  | 82 => (1, 4, 1)
  | 83 => (8, 2, 1)
  | 84 => (7, 2, 1)
  | 85 => (2, 3, 1)
  | 86 => (5, 2, 1)
  | 87 => (4, 2, 1)
  | 88 => (1, 3, 1)
  | 89 => (2, 2, 1)
  | 90 => (1, 2, 1)
  | _ => (1, 0, 0)

theorem bh182_orbit_h12_inv_bool :
    allBelow (fun x =>
      (a182Fn ((3 * x) % 91) == a182Fn x) && (b182Fn ((3 * x) % 91) == b182Fn x) &&
      (a182Fn ((10 * x) % 91) == a182Fn x) && (b182Fn ((10 * x) % 91) == b182Fn x)) 91 = true := by
  decide

theorem bh182_9_reps_paf_zero :
    checkLagList 91 a182Fn b182Fn reps182 = true := by decide

theorem bh182_orb_table_valid :
    allBelow (fun d => if d == 0 then true else
      let p := orb182 d
      (p.1 < 91) && (reps182.contains p.1) &&
      (mulPowMod 91 3 p.2.1 (mulPowMod 91 10 p.2.2 p.1) == d)) 91 = true := by
  decide

theorem bh182_all_90_paf_zero (d : Nat) (hd0 : 0 < d) (hd : d < 91) :
    eAdd (paf 91 a182Fn d) (paf 91 b182Fn d) = eZero := by
  have hinvA3 : ∀ x, x < 91 → a182Fn ((3 * x) % 91) = a182Fn x := by
    intro x hx
    have h := allBelow_sound _ 91 bh182_orbit_h12_inv_bool x hx
    simp only [Bool.and_eq_true] at h
    exact eq_of_beq h.1.1.1
  have hinvB3 : ∀ x, x < 91 → b182Fn ((3 * x) % 91) = b182Fn x := by
    intro x hx
    have h := allBelow_sound _ 91 bh182_orbit_h12_inv_bool x hx
    simp only [Bool.and_eq_true] at h
    exact eq_of_beq h.1.1.2
  have hinvA10 : ∀ x, x < 91 → a182Fn ((10 * x) % 91) = a182Fn x := by
    intro x hx
    have h := allBelow_sound _ 91 bh182_orbit_h12_inv_bool x hx
    simp only [Bool.and_eq_true] at h
    exact eq_of_beq h.1.2
  have hinvB10 : ∀ x, x < 91 → b182Fn ((10 * x) % 91) = b182Fn x := by
    intro x hx
    have h := allBelow_sound _ 91 bh182_orbit_h12_inv_bool x hx
    simp only [Bool.and_eq_true] at h
    exact eq_of_beq h.2
  have htab := allBelow_sound _ 91 bh182_orb_table_valid d hd
  have hdne : (d == 0) = false := by
    cases d with | zero => omega | succ _ => rfl
  simp only [hdne, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true] at htab
  have hrep_lt : (orb182 d).1 < 91 := of_decide_eq_true htab.1.1
  have hrep_mem : (orb182 d).1 ∈ reps182 := List.elem_iff.mp htab.1.2
  have hpow_eq : mulPowMod 91 3 (orb182 d).2.1 (mulPowMod 91 10 (orb182 d).2.2 (orb182 d).1) = d := eq_of_beq htab.2
  have hmid_lt : mulPowMod 91 10 (orb182 d).2.2 (orb182 d).1 < 91 := by
    cases (orb182 d).2.2 <;> exact Nat.mod_lt _ (by decide)
  rw [← hpow_eq]
  rw [bh2c_orbit_collapse_iter 91 (by decide) 3 61 (by decide) a182Fn hinvA3 _ _ hmid_lt]
  rw [bh2c_orbit_collapse_iter 91 (by decide) 3 61 (by decide) b182Fn hinvB3 _ _ hmid_lt]
  rw [bh2c_orbit_collapse_iter 91 (by decide) 10 82 (by decide) a182Fn hinvA10 _ _ hrep_lt]
  rw [bh2c_orbit_collapse_iter 91 (by decide) 10 82 (by decide) b182Fn hinvB10 _ _ hrep_lt]
  exact checkLagList_sound 91 a182Fn b182Fn reps182 bh182_9_reps_paf_zero _ hrep_mem

/-- Complete 182 x 182 (ALL 33,124 entries!) exact Z[zeta_6] Hadamard unitarity of BH(182, 6). -/
theorem bh182_6_full_182x182_hadamard (r1 r2 : Nat) (hr1 : r1 < 182) (hr2 : r2 < 182) :
    gram2c 91 a182Fn b182Fn r1 r2 = if r1 = r2 then ⟨182, 0⟩ else eZero :=
  bh2c_full_4m2_hadamard 91 (by decide) a182Fn b182Fn bh182_all_90_paf_zero r1 r2 hr1 hr2

/-! ### Part 3: Six Mandatory Broken-Model Negative Controls (Non-Vacuity Refutations) -/

def flipFn (f : Nat → Nat) (idx : Nat) : Nat → Nat :=
  fun k => if k == idx then (f k + 1) % 6 else f k

/-- NC1: 1-entry phase flip on a130Fn[1] breaks BH(130, 6) PAF orthogonality at lag 1. -/
theorem neg_ctrl_1_bh130_a_flip_refuted :
    eAdd (pafFast 65 (flipFn a130Fn 1) 1) (pafFast 65 b130Fn 1) ≠ eZero := by decide

/-- NC2: 1-entry phase flip on b130Fn[1] breaks BH(130, 6) PAF orthogonality at lag 1. -/
theorem neg_ctrl_2_bh130_b_flip_refuted :
    eAdd (pafFast 65 a130Fn 1) (pafFast 65 (flipFn b130Fn 1) 1) ≠ eZero := by decide

/-- NC3: 1-entry phase flip on a182Fn[1] breaks BH(182, 6) PAF orthogonality at lag 1. -/
theorem neg_ctrl_3_bh182_a_flip_refuted :
    eAdd (pafFast 91 (flipFn a182Fn 1) 1) (pafFast 91 b182Fn 1) ≠ eZero := by decide

/-- NC4: 1-entry phase flip on b182Fn[1] breaks BH(182, 6) PAF orthogonality at lag 1. -/
theorem neg_ctrl_4_bh182_b_flip_refuted :
    eAdd (pafFast 91 a182Fn 1) (pafFast 91 (flipFn b182Fn 1) 1) ≠ eZero := by decide

/-- NC5: Wrong multiplier generator g = 2 breaks orbit invariance on BOTH witnesses. -/
theorem neg_ctrl_5_wrong_generator_refuted :
    a130Fn ((2 * 1) % 65) ≠ a130Fn 1 ∧ a182Fn ((2 * 1) % 91) ≠ a182Fn 1 := by decide

/-- NC6: Wrong lower-left sign (+B^dag instead of -B^dag) breaks BH(130, 6) cross-block orthogonality. -/
def brokenCrossGram (m : Nat) (A B : Nat → Nat) (r1 r2 : Nat) : Eisenstein :=
  eAdd (eSum m (fun c => zeta6 ((A ((c + m - r1) % m) + B ((r2 + m - c) % m)) % 6)))
       (eSum m (fun k => zeta6 ((B ((k + m - r1) % m) + A ((r2 + m - k) % m)) % 6)))

theorem neg_ctrl_6_bh130_wrong_sign_refuted :
    brokenCrossGram 65 a130Fn b130Fn 0 0 ≠ eZero := by decide

#print axioms bh2c_cross_block_orth_all_m
#print axioms bh2c_top_block_orth_all_m
#print axioms bh2c_bot_block_orth_all_m
#print axioms bh2c_full_4m2_hadamard
#print axioms bh2c_orbit_collapse_all_m
#print axioms bh130_12_reps_paf_zero
#print axioms bh130_all_64_paf_zero
#print axioms bh130_6_full_130x130_hadamard
#print axioms bh182_9_reps_paf_zero
#print axioms bh182_all_90_paf_zero
#print axioms bh182_6_full_182x182_hadamard
#print axioms neg_ctrl_1_bh130_a_flip_refuted
#print axioms neg_ctrl_2_bh130_b_flip_refuted
#print axioms neg_ctrl_3_bh182_a_flip_refuted
#print axioms neg_ctrl_4_bh182_b_flip_refuted
#print axioms neg_ctrl_5_wrong_generator_refuted
#print axioms neg_ctrl_6_bh130_wrong_sign_refuted

end ButsonBH130BH182Law
