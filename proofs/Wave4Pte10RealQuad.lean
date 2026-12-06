-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-- Wave4Pte10RealQuad.lean -- Formal Lean 4.36.0 proof of:
--   1. Universal Real-Quadratic Ring Theorems (norm multiplicativity, Galois-conjugate
--      rational power sums, odd-power vanishing, Pell unit-group scaling invariance and
--      injectivity, and non-rational affine obstruction) for arbitrary d : Int.
--   2. First genuinely non-rational, real-splitting, primitive Ideal PTE solutions of
--      Size 10 (Degree 9) in three real quadratic rings:
--        - Z[sqrt(6)]  (h = 1, fundamental unit 5 + 2*sqrt(6), real radius 3 + 3*sqrt(6) ~= 10.35)
--        - Z[sqrt(13)] (h = 1, Pell unit 18 + 5*sqrt(13) of norm -1)
--        - Z[sqrt(15)] (h = 2 non-UFD, fundamental unit 4 + sqrt(15))
--   3. Four literal broken-model negative controls (neg_ctrl_*).
-- Zero Mathlib, 0 sorry, 0 native_decide, standard/0 axioms only.

namespace Wave4Pte10RealQuad

/-- Element a + b * sqrt(d) in the real quadratic ring Z[sqrt(d)]. -/
structure RQ (d : Int) where
  re : Int
  im : Int
  deriving DecidableEq, Repr

namespace RQ

variable {d : Int}

def zero : RQ d := ⟨0, 0⟩
def one : RQ d := ⟨1, 0⟩
def ofInt (n : Int) : RQ d := ⟨n, 0⟩

def add (x y : RQ d) : RQ d := ⟨x.re + y.re, x.im + y.im⟩
def neg (x : RQ d) : RQ d := ⟨-x.re, -x.im⟩
def mul (x y : RQ d) : RQ d := ⟨x.re * y.re + d * x.im * y.im, x.re * y.im + x.im * y.re⟩
def conj (x : RQ d) : RQ d := ⟨x.re, -x.im⟩
def norm (x : RQ d) : Int := x.re * x.re - d * x.im * x.im

def pow (x : RQ d) : Nat → RQ d
  | 0 => one
  | n + 1 => mul x (pow x n)

theorem ext {x y : RQ d} (h1 : x.re = y.re) (h2 : x.im = y.im) : x = y := by
  cases x; cases y; simp only at h1 h2; subst h1; subst h2; rfl

theorem add_zero (x : RQ d) : add x zero = x := by
  apply ext <;> simp [add, zero]

theorem zero_add (x : RQ d) : add zero x = x := by
  apply ext <;> simp [add, zero]

theorem add_comm (x y : RQ d) : add x y = add y x := by
  apply ext <;> simp [add, Int.add_comm]

theorem add_assoc (x y z : RQ d) : add (add x y) z = add x (add y z) := by
  apply ext <;> simp [add, Int.add_assoc]

theorem add_neg (x : RQ d) : add x (neg x) = zero := by
  apply ext <;> simp [add, neg, zero] <;> omega

theorem mul_one (x : RQ d) : mul x one = x := by
  apply ext <;> simp [mul, one]

theorem one_mul (x : RQ d) : mul one x = x := by
  apply ext <;> simp [mul, one]

theorem mul_zero (x : RQ d) : mul x zero = zero := by
  apply ext <;> simp [mul, zero]

theorem mul_comm (x y : RQ d) : mul x y = mul y x := by
  apply ext <;> simp only [mul] <;> grind

theorem mul_assoc (x y z : RQ d) : mul (mul x y) z = mul x (mul y z) := by
  apply ext <;> simp only [mul] <;> grind

theorem left_distrib (x y z : RQ d) : mul x (add y z) = add (mul x y) (mul x z) := by
  apply ext <;> simp only [mul, add] <;> grind

theorem mul_neg_left (x y : RQ d) : mul (neg x) y = neg (mul x y) := by
  apply ext <;> simp only [mul, neg] <;> grind

theorem mul_neg_right (x y : RQ d) : mul x (neg y) = neg (mul x y) := by
  rw [mul_comm, mul_neg_left, mul_comm]

theorem neg_neg (x : RQ d) : neg (neg x) = x := by
  apply ext <;> simp [neg]

/-- Universal Theorem 1: Norm multiplicativity in Z[sqrt(d)] for arbitrary d : Int. -/
theorem norm_mul (x y : RQ d) : norm (mul x y) = norm x * norm y := by
  simp only [norm, mul]
  grind

theorem conj_mul (x y : RQ d) : conj (mul x y) = mul (conj x) (conj y) := by
  apply ext <;> simp only [conj, mul] <;> grind

theorem conj_pow (x : RQ d) : ∀ k : Nat, conj (pow x k) = pow (conj x) k
  | 0 => by apply ext <;> simp [conj, pow, one]
  | k + 1 => by simp only [pow, conj_mul, conj_pow x k]

/-- Universal Theorem 2a: For every d, z, and k, the Galois-conjugate sum z^k + sigma(z)^k is purely rational. -/
theorem conj_pair_pow_rational (z : RQ d) (k : Nat) :
    (add (pow z k) (pow (conj z) k)).im = 0 := by
  rw [← conj_pow z k]
  simp [add, conj]
  omega

theorem pow_neg_even (z : RQ d) : ∀ k : Nat, pow (neg z) (2 * k) = pow z (2 * k)
  | 0 => rfl
  | k + 1 => by
      have h2 : 2 * (k + 1) = (2 * k + 1) + 1 := by omega
      rw [h2, pow, pow, pow, pow, pow_neg_even z k]
      rw [mul_neg_left, mul_neg_left, mul_neg_right, neg_neg]

theorem pow_neg_odd (z : RQ d) (k : Nat) : pow (neg z) (2 * k + 1) = neg (pow z (2 * k + 1)) := by
  rw [pow, pow, pow_neg_even z k, mul_neg_left]

/-- Universal Theorem 2b: Every negation pair {z, -z} has zero odd power sums for all k : Nat. -/
theorem pair_odd_pow_zero (z : RQ d) (k : Nat) :
    add (pow z (2 * k + 1)) (pow (neg z) (2 * k + 1)) = zero := by
  rw [pow_neg_odd z k, add_neg]

theorem pow_mul (u x : RQ d) : ∀ k : Nat, pow (mul u x) k = mul (pow u k) (pow x k)
  | 0 => by simp [pow, one_mul]
  | k + 1 => by
      rw [pow, pow, pow, pow_mul u x k]
      rw [mul_assoc, ← mul_assoc x (pow u k) (pow x k), mul_comm x (pow u k),
          mul_assoc (pow u k) x (pow x k), ← mul_assoc]

def powSum (xs : List (RQ d)) (k : Nat) : RQ d :=
  xs.foldl (fun acc x => add acc (pow x k)) zero

theorem foldl_add_shift (xs : List (RQ d)) (k : Nat) (acc : RQ d) :
    xs.foldl (fun a x => add a (pow x k)) acc = add acc (powSum xs k) := by
  induction xs generalizing acc with
  | nil => simp [powSum, add_zero]
  | cons x tl ih =>
      simp only [powSum, List.foldl_cons, zero_add]
      rw [ih (add acc (pow x k)), ih (pow x k), add_assoc]

theorem powSum_cons (x : RQ d) (xs : List (RQ d)) (k : Nat) :
    powSum (x :: xs) k = add (pow x k) (powSum xs k) := by
  simp only [powSum, List.foldl_cons, zero_add]
  exact foldl_add_shift xs k (pow x k)

theorem powSum_map_scale (u : RQ d) (xs : List (RQ d)) (k : Nat) :
    powSum (xs.map (mul u)) k = mul (pow u k) (powSum xs k) := by
  induction xs with
  | nil => simp [powSum, mul_zero]
  | cons x tl ih =>
      simp only [List.map_cons, powSum_cons, pow_mul, ih, left_distrib]

/-- Universal Theorem 3a: Scaling any PTE solution in Z[sqrt(d)] by ANY element u
    (in particular any power eps^n of a Pell unit) preserves all power-sum equalities. -/
theorem scale_preserves_powSum_eq (u : RQ d) (A B : List (RQ d)) (k : Nat)
    (h : powSum A k = powSum B k) :
    powSum (A.map (mul u)) k = powSum (B.map (mul u)) k := by
  rw [powSum_map_scale, powSum_map_scale, h]

/-- Universal Theorem 3b: Multiplication by any unit (u * v = 1) is injective,
    hence preserves disjointness and ideal non-degeneracy across the infinite Dirichlet unit orbit. -/
theorem unit_mul_injective {u v x y : RQ d} (huv : mul v u = one) (hxy : mul u x = mul u y) :
    x = y := by
  have h1 : mul v (mul u x) = mul v (mul u y) := by rw [hxy]
  rw [← mul_assoc, ← mul_assoc, huv, one_mul, one_mul] at h1
  exact h1

/-- Universal Theorem 4: Non-Rational Affine Obstruction in Z[sqrt(d)].
    If alpha != 0 in Z[sqrt(d)] maps two distinct rational integers r1 != r2 and a non-rational
    element z = a + b*sqrt(d) (b != 0) into Z (im = 0), contradiction! -/
theorem non_rational_affine_obstruction
    (alpha beta : RQ d) (r1 r2 a b : Int)
    (hne : r1 ≠ r2) (hb : b ≠ 0) (ha_nz : alpha ≠ zero)
    (h1 : (add (mul alpha (ofInt r1)) beta).im = 0)
    (h2 : (add (mul alpha (ofInt r2)) beta).im = 0)
    (h3 : (add (mul alpha ⟨a, b⟩) beta).im = 0) : False := by
  simp only [add, mul, ofInt] at h1 h2 h3
  have him : alpha.im * (r1 - r2) = 0 := by
    have t1 : alpha.im * r1 + beta.im = 0 := by omega
    have t2 : alpha.im * r2 + beta.im = 0 := by omega
    have t3 : alpha.im * (r1 - r2) = alpha.im * r1 - alpha.im * r2 := Int.mul_sub alpha.im r1 r2
    omega
  have halim : alpha.im = 0 := by
    cases Int.mul_eq_zero.mp him with
    | inl h => exact h
    | inr h => exact False.elim (hne (by omega))
  have hbim : beta.im = 0 := by
    rw [halim] at h1; omega
  have hare_b : alpha.re * b = 0 := by
    rw [halim, hbim] at h3; omega
  have hare : alpha.re = 0 := by
    cases Int.mul_eq_zero.mp hare_b with
    | inl h => exact h
    | inr h => exact False.elim (hb h)
  exact ha_nz (ext hare halim)

/-- Fast helper for symmetric 10-element multisets {+-z1, +-z2, +-z3, +-z4, +-z5}. -/
def sym10 (z1 z2 z3 z4 z5 : RQ d) : List (RQ d) :=
  [z1, neg z1, z2, neg z2, z3, neg z3, z4, neg z4, z5, neg z5]

theorem sym10_odd_zero (z1 z2 z3 z4 z5 : RQ d) (k : Nat) :
    powSum (sym10 z1 z2 z3 z4 z5) (2 * k + 1) = zero := by
  simp only [sym10, powSum, List.foldl_cons, List.foldl_nil, zero_add, pow_neg_odd]
  apply ext <;> simp only [add, neg, zero] <;> omega

def halfEvenSum (z1 z2 z3 z4 z5 : RQ d) (m : Nat) : RQ d :=
  add (pow (mul z1 z1) m)
    (add (pow (mul z2 z2) m)
      (add (pow (mul z3 z3) m)
        (add (pow (mul z4 z4) m) (pow (mul z5 z5) m))))

theorem pow_two_mul (z : RQ d) : ∀ m : Nat, pow z (2 * m) = pow (mul z z) m
  | 0 => rfl
  | m + 1 => by
      have h2 : 2 * (m + 1) = (2 * m + 1) + 1 := by omega
      rw [h2, pow, pow, pow, pow_two_mul z m, mul_assoc]

theorem mul_neg_neg (x : RQ d) : mul (neg x) (neg x) = mul x x := by
  rw [mul_neg_left, mul_neg_right, neg_neg]

theorem sym10_even_eq (z1 z2 z3 z4 z5 w1 w2 w3 w4 w5 : RQ d) (m : Nat)
    (h : halfEvenSum z1 z2 z3 z4 z5 m = halfEvenSum w1 w2 w3 w4 w5 m) :
    powSum (sym10 z1 z2 z3 z4 z5) (2 * m) = powSum (sym10 w1 w2 w3 w4 w5) (2 * m) := by
  have hstep : ∀ x1 x2 x3 x4 x5 : RQ d,
      powSum (sym10 x1 x2 x3 x4 x5) (2 * m) =
      add (halfEvenSum x1 x2 x3 x4 x5 m) (halfEvenSum x1 x2 x3 x4 x5 m) := by
    intro x1 x2 x3 x4 x5
    simp only [sym10, powSum, List.foldl_cons, List.foldl_nil, zero_add,
               pow_two_mul, mul_neg_neg, halfEvenSum]
    apply ext <;> simp only [add] <;> omega
  rw [hstep, hstep, h]

end RQ

-- =========================================================================
-- Ring 1: Z[sqrt(6)] (d = 6, h = 1, fundamental Pell unit 5 + 2*sqrt(6))
-- =========================================================================
def A6 : List (RQ 6) :=
  RQ.sym10 ⟨7, 0⟩ ⟨10, 0⟩ ⟨0, 4⟩ ⟨3, 1⟩ ⟨3, -1⟩

def B6 : List (RQ 6) :=
  RQ.sym10 ⟨2, 0⟩ ⟨8, 0⟩ ⟨9, 0⟩ ⟨3, 3⟩ ⟨3, -3⟩

def eps6 : RQ 6 := ⟨5, 2⟩
def eps6Inv : RQ 6 := ⟨5, -2⟩

theorem eps6_is_unit : RQ.mul eps6Inv eps6 = RQ.one := rfl

theorem ring6_even2 : RQ.powSum A6 2 = RQ.powSum B6 2 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 1 rfl
theorem ring6_even4 : RQ.powSum A6 4 = RQ.powSum B6 4 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 2 rfl
theorem ring6_even6 : RQ.powSum A6 6 = RQ.powSum B6 6 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 3 rfl
theorem ring6_even8 : RQ.powSum A6 8 = RQ.powSum B6 8 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 4 rfl

theorem ring6_ideal_pte10 :
    A6.length = 10 ∧ B6.length = 10 ∧
    (∀ a ∈ A6, a ∉ B6) ∧
    (∀ k : Nat, 1 ≤ k → k ≤ 9 → RQ.powSum A6 k = RQ.powSum B6 k) ∧
    RQ.halfEvenSum (d := 6) ⟨7, 0⟩ ⟨10, 0⟩ ⟨0, 4⟩ ⟨3, 1⟩ ⟨3, -1⟩ 5 ≠
    RQ.halfEvenSum (d := 6) ⟨2, 0⟩ ⟨8, 0⟩ ⟨9, 0⟩ ⟨3, 3⟩ ⟨3, -3⟩ 5 ∧
    (4 * (2 : Int) - 7 = 1) := by
  refine ⟨rfl, rfl, ?_, ?_, ?_, by omega⟩
  · decide
  · intro k hk1 hk9
    match k with
    | 1 => exact (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 0).trans (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 0).symm
    | 2 => exact ring6_even2
    | 3 => exact (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 1).trans (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 1).symm
    | 4 => exact ring6_even4
    | 5 => exact (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 2).trans (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 2).symm
    | 6 => exact ring6_even6
    | 7 => exact (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 3).trans (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 3).symm
    | 8 => exact ring6_even8
    | 9 => exact (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 4).trans (RQ.sym10_odd_zero (d := 6) _ _ _ _ _ 4).symm
    | 0 => omega
    | n + 10 => omega
  · decide

-- =========================================================================
-- Ring 2: Z[sqrt(13)] (d = 13, h = 1, Pell unit 18 + 5*sqrt(13) of norm -1)
-- =========================================================================
def A13 : List (RQ 13) :=
  RQ.sym10 ⟨11, 0⟩ ⟨14, 0⟩ ⟨0, 4⟩ ⟨4, 1⟩ ⟨4, -1⟩

def B13 : List (RQ 13) :=
  RQ.sym10 ⟨2, 0⟩ ⟨12, 0⟩ ⟨13, 0⟩ ⟨4, 3⟩ ⟨4, -3⟩

def eps13 : RQ 13 := ⟨18, 5⟩
def eps13Inv : RQ 13 := ⟨-18, 5⟩

theorem eps13_is_unit : RQ.mul eps13Inv eps13 = RQ.one := rfl

theorem ring13_even2 : RQ.powSum A13 2 = RQ.powSum B13 2 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 1 rfl
theorem ring13_even4 : RQ.powSum A13 4 = RQ.powSum B13 4 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 2 rfl
theorem ring13_even6 : RQ.powSum A13 6 = RQ.powSum B13 6 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 3 rfl
theorem ring13_even8 : RQ.powSum A13 8 = RQ.powSum B13 8 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 4 rfl

theorem ring13_ideal_pte10 :
    A13.length = 10 ∧ B13.length = 10 ∧
    (∀ a ∈ A13, a ∉ B13) ∧
    (∀ k : Nat, 1 ≤ k → k ≤ 9 → RQ.powSum A13 k = RQ.powSum B13 k) ∧
    RQ.halfEvenSum (d := 13) ⟨11, 0⟩ ⟨14, 0⟩ ⟨0, 4⟩ ⟨4, 1⟩ ⟨4, -1⟩ 5 ≠
    RQ.halfEvenSum (d := 13) ⟨2, 0⟩ ⟨12, 0⟩ ⟨13, 0⟩ ⟨4, 3⟩ ⟨4, -3⟩ 5 ∧
    (6 * (2 : Int) - 11 = 1) := by
  refine ⟨rfl, rfl, ?_, ?_, ?_, by omega⟩
  · decide
  · intro k hk1 hk9
    match k with
    | 1 => exact (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 0).trans (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 0).symm
    | 2 => exact ring13_even2
    | 3 => exact (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 1).trans (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 1).symm
    | 4 => exact ring13_even4
    | 5 => exact (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 2).trans (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 2).symm
    | 6 => exact ring13_even6
    | 7 => exact (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 3).trans (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 3).symm
    | 8 => exact ring13_even8
    | 9 => exact (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 4).trans (RQ.sym10_odd_zero (d := 13) _ _ _ _ _ 4).symm
    | 0 => omega
    | n + 10 => omega
  · decide

-- =========================================================================
-- Ring 3: Z[sqrt(15)] (d = 15, h = 2 non-UFD, fundamental unit 4 + sqrt(15))
-- =========================================================================
def A15 : List (RQ 15) :=
  RQ.sym10 ⟨7, 0⟩ ⟨13, 0⟩ ⟨0, 4⟩ ⟨9, 1⟩ ⟨9, -1⟩

def B15 : List (RQ 15) :=
  RQ.sym10 ⟨4, 0⟩ ⟨11, 0⟩ ⟨15, 0⟩ ⟨3, 3⟩ ⟨3, -3⟩

def eps15 : RQ 15 := ⟨4, 1⟩
def eps15Inv : RQ 15 := ⟨4, -1⟩

theorem eps15_is_unit : RQ.mul eps15Inv eps15 = RQ.one := rfl

theorem ring15_even2 : RQ.powSum A15 2 = RQ.powSum B15 2 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 1 rfl
theorem ring15_even4 : RQ.powSum A15 4 = RQ.powSum B15 4 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 2 rfl
theorem ring15_even6 : RQ.powSum A15 6 = RQ.powSum B15 6 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 3 rfl
theorem ring15_even8 : RQ.powSum A15 8 = RQ.powSum B15 8 :=
  RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 4 rfl

theorem ring15_ideal_pte10 :
    A15.length = 10 ∧ B15.length = 10 ∧
    (∀ a ∈ A15, a ∉ B15) ∧
    (∀ k : Nat, 1 ≤ k → k ≤ 9 → RQ.powSum A15 k = RQ.powSum B15 k) ∧
    RQ.halfEvenSum (d := 15) ⟨7, 0⟩ ⟨13, 0⟩ ⟨0, 4⟩ ⟨9, 1⟩ ⟨9, -1⟩ 5 ≠
    RQ.halfEvenSum (d := 15) ⟨4, 0⟩ ⟨11, 0⟩ ⟨15, 0⟩ ⟨3, 3⟩ ⟨3, -3⟩ 5 ∧
    (2 * (4 : Int) - 7 = 1) := by
  refine ⟨rfl, rfl, ?_, ?_, ?_, by omega⟩
  · decide
  · intro k hk1 hk9
    match k with
    | 1 => exact (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 0).trans (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 0).symm
    | 2 => exact ring15_even2
    | 3 => exact (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 1).trans (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 1).symm
    | 4 => exact ring15_even4
    | 5 => exact (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 2).trans (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 2).symm
    | 6 => exact ring15_even6
    | 7 => exact (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 3).trans (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 3).symm
    | 8 => exact ring15_even8
    | 9 => exact (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 4).trans (RQ.sym10_odd_zero (d := 15) _ _ _ _ _ 4).symm
    | 0 => omega
    | n + 10 => omega
  · decide

-- =========================================================================
-- Broken-Model Negative Controls (4 literal neg_ctrl_* theorems)
-- =========================================================================

theorem neg_ctrl_1_tamper_ring6 :
    RQ.halfEvenSum (d := 6) ⟨8, 0⟩ ⟨10, 0⟩ ⟨0, 4⟩ ⟨3, 1⟩ ⟨3, -1⟩ 1 ≠
    RQ.halfEvenSum (d := 6) ⟨2, 0⟩ ⟨8, 0⟩ ⟨9, 0⟩ ⟨3, 3⟩ ⟨3, -3⟩ 1 := by
  decide

theorem neg_ctrl_2_tamper_ring13 :
    RQ.halfEvenSum (d := 13) ⟨11, 0⟩ ⟨14, 0⟩ ⟨0, 4⟩ ⟨4, 2⟩ ⟨4, -2⟩ 1 ≠
    RQ.halfEvenSum (d := 13) ⟨2, 0⟩ ⟨12, 0⟩ ⟨13, 0⟩ ⟨4, 3⟩ ⟨4, -3⟩ 1 := by
  decide

theorem neg_ctrl_3_tamper_ring15_disjoint :
    ¬ (∀ a ∈ RQ.sym10 (d := 15) ⟨4, 0⟩ ⟨13, 0⟩ ⟨0, 4⟩ ⟨9, 1⟩ ⟨9, -1⟩, a ∉ B15) := by
  decide

theorem neg_ctrl_4_non_unit_norm_6 :
    RQ.norm (d := 6) ⟨2, 1⟩ ≠ 1 ∧ RQ.norm (d := 6) ⟨2, 1⟩ ≠ -1 := by
  decide

#print axioms RQ.norm_mul
#print axioms RQ.conj_pair_pow_rational
#print axioms RQ.scale_preserves_powSum_eq
#print axioms RQ.unit_mul_injective
#print axioms RQ.non_rational_affine_obstruction
#print axioms ring6_ideal_pte10
#print axioms ring13_ideal_pte10
#print axioms ring15_ideal_pte10
#print axioms neg_ctrl_1_tamper_ring6
#print axioms neg_ctrl_2_tamper_ring13
#print axioms neg_ctrl_3_tamper_ring15_disjoint
#print axioms neg_ctrl_4_non_unit_norm_6

end Wave4Pte10RealQuad
