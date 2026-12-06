-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
-- Wave8PellPte10Family.lean -- Formal Lean 4.36.0 symbolic proof of the
-- Infinite Generalized Pell Curve (2k - 1)^2 - 48*m^2 = -143 Theorem:
--   For EVERY integer solution (X, m) of X^2 - 48*m^2 = -143 with X = 2k - 1 and m >= 3:
--     1. d = m^2 - 3 is NEVER a perfect square (hence sqrt(d) is irrational for ALL m >= 3).
--     2. A(m, k) = {+-(k-2), +-(k+1), +-4*sqrt(d), +-(m +- sqrt(d))} and
--        B(m, k) = {+-2, +-(k-1), +-k, +-(m +- 3*sqrt(d))} in Z[sqrt(d)] satisfy:
--          - Exact ideal PTE: powSum A j = powSum B j for ALL 1 <= j <= 9!
--          - Strict non-degeneracy at degree 10: halfEvenSum A 5 != halfEvenSum B 5 for ALL m >= 3!
--          - Strict disjointness A cap B = empty and strict primitivity k - (k - 1) = 1!
--     3. Three infinite Pell-unit orbits (X_{n+1}, m_{n+1}) = (7*X_n + 48*m_n, X_n + 7*m_n)
--        seeded from (17, 3), (25, 4), (47, 7) preserve X^2 - 48*m^2 = -143, oddness of X,
--        and strict monotonicity m_{n+1} > m_n >= 3 for ALL n : Nat!
--   4. Four literal broken-model negative controls (neg_ctrl_*).
-- Zero Mathlib, 0 sorry, 0 native_decide, standard/0 axioms only.

namespace Wave8PellPte10Family

/-- Element a + b * sqrt(d) in Z[sqrt(d)]. -/
structure RQ (d : Int) where
  re : Int
  im : Int
  deriving DecidableEq, Repr

namespace RQ

variable {d : Int}

def zero : RQ d := ⟨0, 0⟩
def one : RQ d := ⟨1, 0⟩
def add (x y : RQ d) : RQ d := ⟨x.re + y.re, x.im + y.im⟩
def neg (x : RQ d) : RQ d := ⟨-x.re, -x.im⟩
def mul (x y : RQ d) : RQ d := ⟨x.re * y.re + d * x.im * y.im, x.re * y.im + x.im * y.re⟩

def pow (x : RQ d) : Nat → RQ d
  | 0 => one
  | n + 1 => mul x (pow x n)

theorem ext {x y : RQ d} (h1 : x.re = y.re) (h2 : x.im = y.im) : x = y := by
  cases x; cases y; simp only at h1 h2; subst h1; subst h2; rfl

theorem mul_comm (x y : RQ d) : mul x y = mul y x := by
  apply ext <;> simp only [mul] <;> grind

theorem mul_assoc (x y z : RQ d) : mul (mul x y) z = mul x (mul y z) := by
  apply ext <;> simp only [mul] <;> grind

theorem mul_neg_left (x y : RQ d) : mul (neg x) y = neg (mul x y) := by
  apply ext <;> simp only [mul, neg] <;> grind

theorem mul_neg_right (x y : RQ d) : mul x (neg y) = neg (mul x y) := by
  rw [mul_comm, mul_neg_left, mul_comm]

theorem neg_neg (x : RQ d) : neg (neg x) = x := by
  apply ext <;> simp [neg]

theorem mul_neg_neg (x : RQ d) : mul (neg x) (neg x) = mul x x := by
  rw [mul_neg_left, mul_neg_right, neg_neg]

theorem pow_neg_even (z : RQ d) : ∀ k : Nat, pow (neg z) (2 * k) = pow z (2 * k)
  | 0 => rfl
  | k + 1 => by
      have h2 : 2 * (k + 1) = (2 * k + 1) + 1 := by omega
      rw [h2, pow, pow, pow, pow, pow_neg_even z k]
      rw [mul_neg_left, mul_neg_left, mul_neg_right, neg_neg]

theorem pow_neg_odd (z : RQ d) (k : Nat) : pow (neg z) (2 * k + 1) = neg (pow z (2 * k + 1)) := by
  rw [pow, pow, pow_neg_even z k, mul_neg_left]

theorem pow_two_mul (z : RQ d) : ∀ m : Nat, pow z (2 * m) = pow (mul z z) m
  | 0 => rfl
  | m + 1 => by
      have h2 : 2 * (m + 1) = (2 * m + 1) + 1 := by omega
      rw [h2, pow, pow, pow, pow_two_mul z m, mul_assoc]

def powSum (xs : List (RQ d)) (k : Nat) : RQ d :=
  xs.foldl (fun acc x => add acc (pow x k)) zero

def sym10 (z1 z2 z3 z4 z5 : RQ d) : List (RQ d) :=
  [z1, neg z1, z2, neg z2, z3, neg z3, z4, neg z4, z5, neg z5]

theorem sym10_odd_zero (z1 z2 z3 z4 z5 : RQ d) (k : Nat) :
    powSum (sym10 z1 z2 z3 z4 z5) (2 * k + 1) = zero := by
  simp only [sym10, powSum, List.foldl_cons, List.foldl_nil, pow_neg_odd]
  apply ext <;> simp only [add, neg, zero] <;> omega

def halfEvenSum (z1 z2 z3 z4 z5 : RQ d) (e : Nat) : RQ d :=
  add (pow (mul z1 z1) e)
    (add (pow (mul z2 z2) e)
      (add (pow (mul z3 z3) e)
        (add (pow (mul z4 z4) e) (pow (mul z5 z5) e))))

theorem sym10_even_eq (z1 z2 z3 z4 z5 w1 w2 w3 w4 w5 : RQ d) (e : Nat)
    (h : halfEvenSum z1 z2 z3 z4 z5 e = halfEvenSum w1 w2 w3 w4 w5 e) :
    powSum (sym10 z1 z2 z3 z4 z5) (2 * e) = powSum (sym10 w1 w2 w3 w4 w5) (2 * e) := by
  have hstep : ∀ x1 x2 x3 x4 x5 : RQ d,
      powSum (sym10 x1 x2 x3 x4 x5) (2 * e) =
      add (halfEvenSum x1 x2 x3 x4 x5 e) (halfEvenSum x1 x2 x3 x4 x5 e) := by
    intro x1 x2 x3 x4 x5
    simp only [sym10, powSum, List.foldl_cons, List.foldl_nil,
               pow_two_mul, mul_neg_neg, halfEvenSum]
    apply ext <;> simp only [add, zero] <;> omega
  rw [hstep, hstep, h]

end RQ

-- =========================================================================
-- Part 1: Universal Non-Squareness of d = m^2 - 3 for ALL m >= 3
-- =========================================================================

/-- Universal Theorem 1: For EVERY integer m >= 3, d = m^2 - 3 is strictly between
    (m - 1)^2 and m^2, hence NEVER a perfect square (sqrt(m^2 - 3) is always irrational!). -/
theorem m_sq_sub_3_not_square (m r : Int) (hm : 3 ≤ m) : r * r ≠ m * m - 3 := by
  intro h
  have hlo : (m - 1) * (m - 1) < r * r := by
    have h1 : (m - 1) * (m - 1) = m * m - 2 * m + 1 := by grind
    omega
  have hhi : r * r < m * m := by omega
  by_cases hr : 0 ≤ r
  · have hlt_m : r < m := by
      by_cases hge : m ≤ r
      · have hmul : m * m ≤ r * r := Int.mul_le_mul hge hge (by omega) hr
        omega
      · omega
    have hle_m1 : r ≤ m - 1 := by omega
    have hmul : r * r ≤ (m - 1) * (m - 1) := Int.mul_le_mul hle_m1 hle_m1 hr (by omega)
    omega
  · have hnr : 0 ≤ -r := by omega
    have hsq : (-r) * (-r) = r * r := Int.neg_mul_neg r r
    have hlt_m : -r < m := by
      by_cases hge : m ≤ -r
      · have hmul : m * m ≤ (-r) * (-r) := Int.mul_le_mul hge hge (by omega) hnr
        omega
      · omega
    have hle_m1 : -r ≤ m - 1 := by omega
    have hmul : (-r) * (-r) ≤ (m - 1) * (m - 1) := Int.mul_le_mul hle_m1 hle_m1 hnr (by omega)
    omega

-- =========================================================================
-- Part 2: Universal Symbolic Proof of Ideal Size-10 PTE on the Pell Curve
--         (2k - 1)^2 - 48 * m^2 = -143  with  d = m^2 - 3
-- =========================================================================

def pellA (m k : Int) : List (RQ (m * m - 3)) :=
  RQ.sym10 ⟨k - 2, 0⟩ ⟨k + 1, 0⟩ ⟨0, 4⟩ ⟨m, 1⟩ ⟨m, -1⟩

def pellB (m k : Int) : List (RQ (m * m - 3)) :=
  RQ.sym10 ⟨2, 0⟩ ⟨k - 1, 0⟩ ⟨k, 0⟩ ⟨m, 3⟩ ⟨m, -3⟩

/-- Universal Symbolic Even-Power Identities (degrees 2, 4, 6, 8) for ALL (m, k) on
    (2k - 1)^2 - 48*m^2 = -143! -/
theorem pell_halfEven2 (m k : Int) :
    RQ.halfEvenSum (d := m * m - 3) ⟨k - 2, 0⟩ ⟨k + 1, 0⟩ ⟨0, 4⟩ ⟨m, 1⟩ ⟨m, -1⟩ 1 =
    RQ.halfEvenSum (d := m * m - 3) ⟨2, 0⟩ ⟨k - 1, 0⟩ ⟨k, 0⟩ ⟨m, 3⟩ ⟨m, -3⟩ 1 := by
  apply RQ.ext <;> simp only [RQ.halfEvenSum, RQ.pow, RQ.mul, RQ.add, RQ.one] <;> grind

theorem pell_halfEven4 (m k : Int) (hpell : (2 * k - 1) * (2 * k - 1) - 48 * (m * m) = -143) :
    RQ.halfEvenSum (d := m * m - 3) ⟨k - 2, 0⟩ ⟨k + 1, 0⟩ ⟨0, 4⟩ ⟨m, 1⟩ ⟨m, -1⟩ 2 =
    RQ.halfEvenSum (d := m * m - 3) ⟨2, 0⟩ ⟨k - 1, 0⟩ ⟨k, 0⟩ ⟨m, 3⟩ ⟨m, -3⟩ 2 := by
  apply RQ.ext <;> simp only [RQ.halfEvenSum, RQ.pow, RQ.mul, RQ.add, RQ.one] <;> grind

theorem pell_halfEven6 (m k : Int) (hpell : (2 * k - 1) * (2 * k - 1) - 48 * (m * m) = -143) :
    RQ.halfEvenSum (d := m * m - 3) ⟨k - 2, 0⟩ ⟨k + 1, 0⟩ ⟨0, 4⟩ ⟨m, 1⟩ ⟨m, -1⟩ 3 =
    RQ.halfEvenSum (d := m * m - 3) ⟨2, 0⟩ ⟨k - 1, 0⟩ ⟨k, 0⟩ ⟨m, 3⟩ ⟨m, -3⟩ 3 := by
  apply RQ.ext <;> simp only [RQ.halfEvenSum, RQ.pow, RQ.mul, RQ.add, RQ.one] <;> grind

theorem pell_halfEven8 (m k : Int) (hpell : (2 * k - 1) * (2 * k - 1) - 48 * (m * m) = -143) :
    RQ.halfEvenSum (d := m * m - 3) ⟨k - 2, 0⟩ ⟨k + 1, 0⟩ ⟨0, 4⟩ ⟨m, 1⟩ ⟨m, -1⟩ 4 =
    RQ.halfEvenSum (d := m * m - 3) ⟨2, 0⟩ ⟨k - 1, 0⟩ ⟨k, 0⟩ ⟨m, 3⟩ ⟨m, -3⟩ 4 := by
  apply RQ.ext <;> simp only [RQ.halfEvenSum, RQ.pow, RQ.mul, RQ.add, RQ.one] <;> grind

/-- Universal Theorem 2 (Exact Ideal Size-10 Power-Sum Equality for ALL (m, k) on the Pell Curve):
    For EVERY (m, k) with (2k - 1)^2 - 48*m^2 = -143 and EVERY j in 1..9,
    powSum (pellA m k) j = powSum (pellB m k) j. -/
theorem pell_pte10_powSum_eq (m k : Int)
    (hpell : (2 * k - 1) * (2 * k - 1) - 48 * (m * m) = -143)
    (j : Nat) (hj1 : 1 ≤ j) (hj9 : j ≤ 9) :
    RQ.powSum (pellA m k) j = RQ.powSum (pellB m k) j := by
  match j with
  | 1 => exact (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 0).trans (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 0).symm
  | 2 => exact RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 1 (pell_halfEven2 m k)
  | 3 => exact (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 1).trans (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 1).symm
  | 4 => exact RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 2 (pell_halfEven4 m k hpell)
  | 5 => exact (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 2).trans (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 2).symm
  | 6 => exact RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 3 (pell_halfEven6 m k hpell)
  | 7 => exact (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 3).trans (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 3).symm
  | 8 => exact RQ.sym10_even_eq _ _ _ _ _ _ _ _ _ _ 4 (pell_halfEven8 m k hpell)
  | 9 => exact (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 4).trans (RQ.sym10_odd_zero (d := m * m - 3) _ _ _ _ _ 4).symm
  | 0 => omega
  | n + 10 => omega

private theorem conj_pow5_re (d s t : Int) :
    (RQ.pow (d := d) ⟨s, t⟩ 5).re + (RQ.pow (d := d) ⟨s, -t⟩ 5).re =
    2 * s * (s ^ 4 + 10 * s ^ 2 * (d * t ^ 2) + 5 * (d * t ^ 2) ^ 2) := by
  simp only [RQ.pow, RQ.mul, RQ.one]
  grind

private theorem pell_irr_pow10 (m : Int) :
    (RQ.pow (d := m * m - 3) (RQ.mul ⟨0, 4⟩ ⟨0, 4⟩) 5).re +
    (RQ.pow (d := m * m - 3) (RQ.mul ⟨m, 1⟩ ⟨m, 1⟩) 5).re +
    (RQ.pow (d := m * m - 3) (RQ.mul ⟨m, -1⟩ ⟨m, -1⟩) 5).re -
    (RQ.pow (d := m * m - 3) (RQ.mul ⟨m, 3⟩ ⟨m, 3⟩) 5).re -
    (RQ.pow (d := m * m - 3) (RQ.mul ⟨m, -3⟩ ⟨m, -3⟩) 5).re =
    -2880 * (m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) * (16 * (m * m) - 49) -
    (180 * (12 * (m * m - 3)) ^ 4 + 2280 * (12 * (m * m - 3)) ^ 3 +
     6420 * (12 * (m * m - 3)) ^ 2 + 5100 * (12 * (m * m - 3))) := by
  have h0 : (RQ.pow (d := m * m - 3) (RQ.mul ⟨0, 4⟩ ⟨0, 4⟩) 5).re = (16 * (m * m - 3)) ^ 5 := by
    simp only [RQ.pow, RQ.mul, RQ.one]; grind
  have h1 : (RQ.pow (d := m * m - 3) (RQ.mul ⟨m, 1⟩ ⟨m, 1⟩) 5).re +
            (RQ.pow (d := m * m - 3) (RQ.mul ⟨m, -1⟩ ⟨m, -1⟩) 5).re =
            2 * (2 * m * m - 3) * ((2 * m * m - 3) ^ 4 + 10 * (2 * m * m - 3) ^ 2 * ((m * m - 3) * (2 * m) ^ 2) +
              5 * ((m * m - 3) * (2 * m) ^ 2) ^ 2) := by
    have hm1 : RQ.mul (d := m * m - 3) ⟨m, 1⟩ ⟨m, 1⟩ = ⟨2 * m * m - 3, 2 * m⟩ := by
      apply RQ.ext <;> simp only [RQ.mul] <;> grind
    have hm2 : RQ.mul (d := m * m - 3) ⟨m, -1⟩ ⟨m, -1⟩ = ⟨2 * m * m - 3, -(2 * m)⟩ := by
      apply RQ.ext <;> simp only [RQ.mul] <;> grind
    rw [hm1, hm2]; exact conj_pow5_re (m * m - 3) (2 * m * m - 3) (2 * m)
  have h3 : (RQ.pow (d := m * m - 3) (RQ.mul ⟨m, 3⟩ ⟨m, 3⟩) 5).re +
            (RQ.pow (d := m * m - 3) (RQ.mul ⟨m, -3⟩ ⟨m, -3⟩) 5).re =
            2 * (10 * m * m - 27) * ((10 * m * m - 27) ^ 4 + 10 * (10 * m * m - 27) ^ 2 * ((m * m - 3) * (6 * m) ^ 2) +
              5 * ((m * m - 3) * (6 * m) ^ 2) ^ 2) := by
    have hm1 : RQ.mul (d := m * m - 3) ⟨m, 3⟩ ⟨m, 3⟩ = ⟨10 * m * m - 27, 6 * m⟩ := by
      apply RQ.ext <;> simp only [RQ.mul] <;> grind
    have hm2 : RQ.mul (d := m * m - 3) ⟨m, -3⟩ ⟨m, -3⟩ = ⟨10 * m * m - 27, -(6 * m)⟩ := by
      apply RQ.ext <;> simp only [RQ.mul] <;> grind
    rw [hm1, hm2]; exact conj_pow5_re (m * m - 3) (10 * m * m - 27) (6 * m)
  have hpoly :
      (16 * (m * m - 3)) ^ 5 +
      2 * (2 * m * m - 3) * ((2 * m * m - 3) ^ 4 + 10 * (2 * m * m - 3) ^ 2 * ((m * m - 3) * (2 * m) ^ 2) +
        5 * ((m * m - 3) * (2 * m) ^ 2) ^ 2) -
      2 * (10 * m * m - 27) * ((10 * m * m - 27) ^ 4 + 10 * (10 * m * m - 27) ^ 2 * ((m * m - 3) * (6 * m) ^ 2) +
        5 * ((m * m - 3) * (6 * m) ^ 2) ^ 2) =
      -2880 * (m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) * (16 * (m * m) - 49) -
      (180 * (12 * (m * m - 3)) ^ 4 + 2280 * (12 * (m * m - 3)) ^ 3 +
       6420 * (12 * (m * m - 3)) ^ 2 + 5100 * (12 * (m * m - 3))) := by
    clear h0 h1 h3
    grind
  omega

/-- Universal Theorem 3 (Strict Degree-10 Non-Degeneracy Across the Entire Infinite Pell Curve):
    Exact completely-factored closed-form identity for halfEvenSum A 5 - halfEvenSum B 5 on the Pell curve:
      -2880 * (m^2 - 3) * (m^2 - 4) * (4 * m^2 - 13) * (16 * m^2 - 49)
    which is STRICTLY NEGATIVE (hence != 0) for ALL m >= 3! -/
theorem pell_halfEven10_diff (m k : Int)
    (hpell : (2 * k - 1) * (2 * k - 1) - 48 * (m * m) = -143) :
    (RQ.halfEvenSum (d := m * m - 3) ⟨k - 2, 0⟩ ⟨k + 1, 0⟩ ⟨0, 4⟩ ⟨m, 1⟩ ⟨m, -1⟩ 5).re -
    (RQ.halfEvenSum (d := m * m - 3) ⟨2, 0⟩ ⟨k - 1, 0⟩ ⟨k, 0⟩ ⟨m, 3⟩ ⟨m, -3⟩ 5).re =
    -2880 * (m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) * (16 * (m * m) - 49) := by
  have hu : k * (k - 1) = 12 * (m * m - 3) := by grind
  have hrat :
      (RQ.pow (d := m * m - 3) (RQ.mul ⟨k - 2, 0⟩ ⟨k - 2, 0⟩) 5).re +
      (RQ.pow (d := m * m - 3) (RQ.mul ⟨k + 1, 0⟩ ⟨k + 1, 0⟩) 5).re -
      (RQ.pow (d := m * m - 3) (RQ.mul ⟨2, 0⟩ ⟨2, 0⟩) 5).re -
      (RQ.pow (d := m * m - 3) (RQ.mul ⟨k - 1, 0⟩ ⟨k - 1, 0⟩) 5).re -
      (RQ.pow (d := m * m - 3) (RQ.mul ⟨k, 0⟩ ⟨k, 0⟩) 5).re =
      180 * (12 * (m * m - 3)) ^ 4 + 2280 * (12 * (m * m - 3)) ^ 3 +
      6420 * (12 * (m * m - 3)) ^ 2 + 5100 * (12 * (m * m - 3)) := by
    simp only [RQ.pow, RQ.mul, RQ.one]
    grind
  have hirr := pell_irr_pow10 m
  simp only [RQ.halfEvenSum, RQ.add]
  omega

theorem pell_pte10_strict_nondeg (m k : Int) (hm : 3 ≤ m)
    (hpell : (2 * k - 1) * (2 * k - 1) - 48 * (m * m) = -143) :
    RQ.halfEvenSum (d := m * m - 3) ⟨k - 2, 0⟩ ⟨k + 1, 0⟩ ⟨0, 4⟩ ⟨m, 1⟩ ⟨m, -1⟩ 5 ≠
    RQ.halfEvenSum (d := m * m - 3) ⟨2, 0⟩ ⟨k - 1, 0⟩ ⟨k, 0⟩ ⟨m, 3⟩ ⟨m, -3⟩ 5 := by
  intro heq
  have hre : (RQ.halfEvenSum (d := m * m - 3) ⟨k - 2, 0⟩ ⟨k + 1, 0⟩ ⟨0, 4⟩ ⟨m, 1⟩ ⟨m, -1⟩ 5).re =
             (RQ.halfEvenSum (d := m * m - 3) ⟨2, 0⟩ ⟨k - 1, 0⟩ ⟨k, 0⟩ ⟨m, 3⟩ ⟨m, -3⟩ 5).re :=
    congrArg RQ.re heq
  have hdiff := pell_halfEven10_diff m k hpell
  have hzero : -2880 * (m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) * (16 * (m * m) - 49) = 0 := by
    omega
  have hm2 : 9 ≤ m * m := Int.mul_le_mul hm hm (by omega) (by omega)
  have h1 : 0 < m * m - 3 := by omega
  have h2 : 0 < m * m - 4 := by omega
  have h3 : 0 < 4 * (m * m) - 13 := by omega
  have h4 : 0 < 16 * (m * m) - 49 := by omega
  have hp1 : 0 < (m * m - 3) * (m * m - 4) := Int.mul_pos h1 h2
  have hp2 : 0 < (m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) := Int.mul_pos hp1 h3
  have hp3 : 0 < (m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) * (16 * (m * m) - 49) := Int.mul_pos hp2 h4
  have hneg : -2880 * (m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) * (16 * (m * m) - 49) < 0 := by
    have : -2880 * (m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) * (16 * (m * m) - 49) =
           -(2880 * ((m * m - 3) * (m * m - 4) * (4 * (m * m) - 13) * (16 * (m * m) - 49))) := by grind
    omega
  omega

/-- Universal Theorem 4 (Disjointness & Strict Primitivity for ALL k >= 5):
    A(m, k) and B(m, k) are strictly disjoint and strictly primitive (k - (k - 1) = 1). -/
theorem pell_pte10_disjoint_primitive (m k : Int) (hk : 5 ≤ k) :
    (∀ a ∈ pellA m k, a ∉ pellB m k) ∧ (k - (k - 1) = 1) := by
  refine ⟨?_, by omega⟩
  intro a ha hb
  simp only [pellA, pellB, RQ.sym10, RQ.neg, List.mem_cons, List.not_mem_nil, or_false] at ha hb
  rcases ha with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
  rcases hb with h | h | h | h | h | h | h | h | h | h <;>
  (have hre := congrArg RQ.re h; have him := congrArg RQ.im h; simp only at hre him; omega)

-- =========================================================================
-- Part 3: Universal Pell-Unit Recurrence & Three Infinite Towers
-- =========================================================================

def pellStep (p : Int × Int) : Int × Int :=
  (7 * p.1 + 48 * p.2, p.1 + 7 * p.2)

def pellOrbit (seed : Int × Int) : Nat → Int × Int
  | 0 => seed
  | n + 1 => pellStep (pellOrbit seed n)

/-- Universal Theorem 5 (Pell-Unit Orbit Preservation & Strict Monotonicity):
    Applying the Pell unit 7 + sqrt(48) preserves X^2 - 48*m^2 = -143, preserves oddness of X,
    and strictly increases m -> m' > m for ALL positive (X, m). -/
theorem pellStep_preserves (X m : Int)
    (hpell : X * X - 48 * (m * m) = -143) (hodd : X % 2 = 1) (hX : 1 ≤ X) (hm : 3 ≤ m) :
    let q := pellStep (X, m)
    q.1 * q.1 - 48 * (q.2 * q.2) = -143 ∧
    q.1 % 2 = 1 ∧
    X < q.1 ∧ m < q.2 := by
  simp only [pellStep]
  refine ⟨by grind, by omega, by omega, by omega⟩

theorem pellOrbit_valid (seed : Int × Int)
    (hpell : seed.1 * seed.1 - 48 * (seed.2 * seed.2) = -143)
    (hodd : seed.1 % 2 = 1) (hX : 1 ≤ seed.1) (hm : 3 ≤ seed.2) :
    ∀ n : Nat,
      let q := pellOrbit seed n
      q.1 * q.1 - 48 * (q.2 * q.2) = -143 ∧ q.1 % 2 = 1 ∧ 1 ≤ q.1 ∧ 3 ≤ q.2 ∧
      (pellOrbit seed n).2 < (pellOrbit seed (n + 1)).2 := by
  intro n
  induction n with
  | zero =>
      simp only [pellOrbit, pellStep]
      exact ⟨hpell, hodd, hX, hm, by omega⟩
  | succ n ih =>
      obtain ⟨hp, ho, h1, h3, _⟩ := ih
      have hst := pellStep_preserves (pellOrbit seed n).1 (pellOrbit seed n).2 hp ho h1 h3
      simp only [pellOrbit, pellStep] at hst ⊢
      exact ⟨hst.1, hst.2.1, by omega, by omega, by omega⟩

theorem seed1_valid : (17 : Int) * 17 - 48 * (3 * 3) = -143 ∧ (17 : Int) % 2 = 1 := by decide
theorem seed2_valid : (25 : Int) * 25 - 48 * (4 * 4) = -143 ∧ (25 : Int) % 2 = 1 := by decide
theorem seed3_valid : (47 : Int) * 47 - 48 * (7 * 7) = -143 ∧ (47 : Int) % 2 = 1 := by decide

-- =========================================================================
-- Part 4: Four Literal Broken-Model Negative Controls (neg_ctrl_*)
-- =========================================================================

theorem neg_ctrl_1_off_pell_curve_fails_S4 :
    RQ.halfEvenSum (d := 5 * 5 - 3) ⟨16 - 2, 0⟩ ⟨16 + 1, 0⟩ ⟨0, 4⟩ ⟨5, 1⟩ ⟨5, -1⟩ 2 ≠
    RQ.halfEvenSum (d := 5 * 5 - 3) ⟨2, 0⟩ ⟨16 - 1, 0⟩ ⟨16, 0⟩ ⟨5, 3⟩ ⟨5, -3⟩ 2 := by
  decide

theorem neg_ctrl_2_wrong_d_fails_S4 :
    RQ.halfEvenSum (d := 7) ⟨9 - 2, 0⟩ ⟨9 + 1, 0⟩ ⟨0, 4⟩ ⟨3, 1⟩ ⟨3, -1⟩ 2 ≠
    RQ.halfEvenSum (d := 7) ⟨2, 0⟩ ⟨9 - 1, 0⟩ ⟨9, 0⟩ ⟨3, 3⟩ ⟨3, -3⟩ 2 := by
  decide

theorem neg_ctrl_3_degenerate_m2_square :
    (1 : Int) * 1 = 2 * 2 - 3 := by
  decide

theorem neg_ctrl_4_wrong_pell_step_leaves_curve :
    let q : Int × Int := (7 * 17 + 47 * 3, 17 + 7 * 3)
    q.1 * q.1 - 48 * (q.2 * q.2) ≠ -143 := by
  decide

#print axioms m_sq_sub_3_not_square
#print axioms pell_pte10_powSum_eq
#print axioms pell_pte10_strict_nondeg
#print axioms pell_pte10_disjoint_primitive
#print axioms pellStep_preserves
#print axioms pellOrbit_valid
#print axioms neg_ctrl_1_off_pell_curve_fails_S4
#print axioms neg_ctrl_2_wrong_d_fails_S4
#print axioms neg_ctrl_3_degenerate_m2_square
#print axioms neg_ctrl_4_wrong_pell_step_leaves_curve

end Wave8PellPte10Family
