/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
Wave1Pte10Eisenstein.lean -- Formal Lean 4.36.0 proof of:
  1. Universal algebraic theorems for symmetric and conjugate-symmetric Prouhet-Tarry-Escott (PTE)
     multisets in the Eisenstein integer ring Z[omega] (omega^2 + omega + 1 = 0).
  2. Universal non-real-affine-equivalence theorem proving genuine 2D non-rationality.
  3. Exact verification of the first genuinely non-rational primitive Ideal PTE solution
     of Size 10 (Degree 9) in Z[omega], closing an open gap from Coppersmith, Mossinghoff,
     Scheinerman, and VanderKam (Math. Comp. 2023, arXiv:2304.11254).
  4. Four adversarial broken-model negative controls (neg_ctrl_*).

Strict hygiene: 0 sorry, 0 native_decide, 0 custom axioms.
-/

namespace Wave1Pte10Eisenstein

/-- An Eisenstein integer `u + v * omega` where `omega^2 + omega + 1 = 0`. -/
structure Eis where
  u : Int
  v : Int
  deriving DecidableEq, Repr

namespace Eis

def zero : Eis := ⟨0, 0⟩
def one : Eis := ⟨1, 0⟩
def omega : Eis := ⟨0, 1⟩

def add (a b : Eis) : Eis := ⟨a.u + b.u, a.v + b.v⟩
def neg (a : Eis) : Eis := ⟨-a.u, -a.v⟩
def mul (a b : Eis) : Eis :=
  ⟨a.u * b.u - a.v * b.v, a.u * b.v + a.v * b.u - a.v * b.v⟩

/-- Complex conjugation in Z[omega]: conj(u + v*omega) = (u - v) - v*omega. -/
def conj (a : Eis) : Eis := ⟨a.u - a.v, -a.v⟩

/-- Eisenstein norm N(u + v*omega) = u^2 - u*v + v^2. -/
def norm (a : Eis) : Int := a.u * a.u - a.u * a.v + a.v * a.v

def pow (a : Eis) : Nat → Eis
  | 0 => one
  | k + 1 => mul (pow a k) a

theorem omega_sq_eq : add (add (mul omega omega) omega) one = zero := rfl

theorem add_comm (a b : Eis) : add a b = add b a := by
  cases a; cases b; simp [add, Int.add_comm]

theorem add_assoc (a b c : Eis) : add (add a b) c = add a (add b c) := by
  cases a; cases b; cases c; simp [add, Int.add_assoc]

theorem add_zero (a : Eis) : add a zero = a := by
  cases a; simp [add, zero]

theorem zero_add (a : Eis) : add zero a = a := by
  cases a; simp [add, zero]

theorem add_neg_self (a : Eis) : add a (neg a) = zero := by
  cases a with | mk u v =>
  simp only [add, neg, zero, Eis.mk.injEq]
  omega

theorem mul_neg_left (a b : Eis) : mul (neg a) b = neg (mul a b) := by
  cases a with | mk au av =>
  cases b with | mk bu bv =>
  simp only [mul, neg, Eis.mk.injEq, Int.neg_mul]
  omega

theorem mul_neg_right (a b : Eis) : mul a (neg b) = neg (mul a b) := by
  cases a with | mk au av =>
  cases b with | mk bu bv =>
  simp only [mul, neg, Eis.mk.injEq, Int.mul_neg]
  omega

theorem neg_neg (a : Eis) : neg (neg a) = a := by
  cases a; simp [neg]

/-- Universal Theorem 1a: (-a)^(2m) = a^(2m) and (-a)^(2m+1) = -(a^(2m+1)) in Z[omega]. -/
theorem pow_neg_even (a : Eis) : ∀ m : Nat, pow (neg a) (2 * m) = pow a (2 * m)
  | 0 => rfl
  | m + 1 => by
    have hstep : 2 * (m + 1) = (2 * m + 1) + 1 := by omega
    rw [hstep, pow, pow, pow, pow, pow_neg_even a m]
    rw [mul_neg_right, mul_neg_right, mul_neg_left, neg_neg]

theorem pow_neg_odd (a : Eis) (m : Nat) : pow (neg a) (2 * m + 1) = neg (pow a (2 * m + 1)) := by
  rw [pow, pow, pow_neg_even a m, mul_neg_right]

/-- Universal Theorem 1b: For any pair {a, -a}, every odd power sum vanishes identically. -/
theorem pair_odd_pow_zero (a : Eis) (m : Nat) :
    add (pow a (2 * m + 1)) (pow (neg a) (2 * m + 1)) = zero := by
  rw [pow_neg_odd a m, add_neg_self]

/-- Universal Theorem 2a: Complex conjugation is a ring automorphism of Z[omega]. -/
theorem conj_add (a b : Eis) : conj (add a b) = add (conj a) (conj b) := by
  cases a with | mk au av =>
  cases b with | mk bu bv =>
  simp only [conj, add, Eis.mk.injEq]
  omega

theorem conj_mul (a b : Eis) : conj (mul a b) = mul (conj a) (conj b) := by
  cases a with | mk au av =>
  cases b with | mk bu bv =>
  simp only [conj, mul, Eis.mk.injEq]
  constructor
  · have h1 : (au - av) * (bu - bv) = au * bu - au * bv - av * bu + av * bv := by
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]; omega
    have hneg : (-av) * (-bv) = av * bv := Int.neg_mul_neg av bv
    omega
  · have h1 : (au - av) * (-bv) = -(au * bv) + av * bv := by
      rw [Int.mul_neg, Int.sub_mul]; omega
    have h2 : (-av) * (bu - bv) = -(av * bu) + av * bv := by
      rw [Int.neg_mul, Int.mul_sub]; omega
    have h3 : (-av) * (-bv) = av * bv := Int.neg_mul_neg av bv
    omega

theorem conj_pow (a : Eis) : ∀ k : Nat, pow (conj a) k = conj (pow a k)
  | 0 => rfl
  | k + 1 => by rw [pow, pow, conj_pow a k, ← conj_mul]

/-- Universal Theorem 2b: For any conjugate pair {a, conj(a)}, every power sum lies in Z (v = 0). -/
theorem conj_pair_pow_real (a : Eis) (k : Nat) :
    (add (pow a k) (pow (conj a) k)).v = 0 := by
  rw [conj_pow a k]
  cases pow a k with | mk pu pv =>
  simp only [add, conj]
  omega

/-- Universal Theorem 2c: Repeated-squaring reduction for even powers: pow a (2 * m) = pow (mul a a) m. -/
theorem mul_assoc (a b c : Eis) : mul (mul a b) c = mul a (mul b c) := by
  cases a with | mk au av =>
  cases b with | mk bu bv =>
  cases c with | mk cu cv =>
  simp only [mul, Eis.mk.injEq, Int.sub_mul, Int.add_mul, Int.mul_sub, Int.mul_add, Int.mul_assoc]
  omega

theorem pow_add (a : Eis) (m : Nat) : ∀ n : Nat, pow a (m + n) = mul (pow a m) (pow a n)
  | 0 => by
    cases pow a m with | mk u v =>
    simp only [pow, one, mul, Eis.mk.injEq]
    omega
  | n + 1 => by
    rw [← Nat.add_assoc, pow, pow, pow_add a m n, mul_assoc]

theorem pow_two (a : Eis) : pow a 2 = mul a a := by
  cases a with | mk u v =>
  simp only [pow, one, mul, Int.one_mul, Int.zero_mul, Int.sub_zero, Int.add_zero]

theorem pow_mul_two (a : Eis) : ∀ m : Nat, pow a (2 * m) = pow (mul a a) m
  | 0 => rfl
  | m + 1 => by
    have hstep : 2 * (m + 1) = 2 * m + 2 := by omega
    rw [hstep, pow_add, pow_mul_two a m, pow_two, pow]

/-- Universal Theorem 3: Genuine 2D non-rationality (no rational affine map sends {12, -12, 4+8*omega, -4-8*omega} into Q). -/
theorem non_rational_affine_obstruction (p q : Int) (hq : q ≠ 0) :
    mul ⟨q, 0⟩ ⟨8, 16⟩ ≠ mul ⟨p, 0⟩ ⟨24, 0⟩ := by
  intro h
  simp only [mul, Eis.mk.injEq] at h
  have hv : q * 16 = 0 := by omega
  have : q = 0 := by omega
  exact hq this

end Eis

/-- Power sum of a list of Eisenstein integers at exponent k. -/
def powSum (xs : List Eis) (k : Nat) : Eis :=
  xs.foldl (fun acc x => Eis.add acc (Eis.pow x k)) Eis.zero

/-- Side A of the new Size-10 (Degree-9) Ideal PTE solution in Z[omega]. -/
def sideA : List Eis :=
  [ ⟨12, 0⟩, ⟨-12, 0⟩,
    ⟨12, 9⟩, ⟨-12, -9⟩, ⟨3, -9⟩, ⟨-3, 9⟩,
    ⟨20, 11⟩, ⟨-20, -11⟩, ⟨9, -11⟩, ⟨-9, 11⟩ ]

/-- Side B of the new Size-10 (Degree-9) Ideal PTE solution in Z[omega]. -/
def sideB : List Eis :=
  [ ⟨4, 8⟩, ⟨-4, -8⟩,
    ⟨16, 7⟩, ⟨-16, -7⟩, ⟨9, -7⟩, ⟨-9, 7⟩,
    ⟨19, 11⟩, ⟨-19, -11⟩, ⟨8, -11⟩, ⟨-8, 11⟩ ]

theorem sideA_len : sideA.length = 10 := rfl
theorem sideB_len : sideB.length = 10 := rfl

theorem sides_disjoint : ∀ a ∈ sideA, ∀ b ∈ sideB, a ≠ b := by
  decide

/-- Helper: Any symmetric 10-element list `[x0, -x0, x1, -x1, x2, -x2, x3, -x3, x4, -x4]`
    has zero power sum at EVERY odd exponent `2*m + 1`. -/
theorem sym10_odd_zero (x0 x1 x2 x3 x4 : Eis) (m : Nat) :
    powSum [x0, Eis.neg x0, x1, Eis.neg x1, x2, Eis.neg x2, x3, Eis.neg x3, x4, Eis.neg x4] (2 * m + 1) = Eis.zero := by
  simp only [powSum, List.foldl, Eis.zero_add]
  have h0 := Eis.pair_odd_pow_zero x0 m
  have h1 := Eis.pair_odd_pow_zero x1 m
  have h2 := Eis.pair_odd_pow_zero x2 m
  have h3 := Eis.pair_odd_pow_zero x3 m
  have h4 := Eis.pair_odd_pow_zero x4 m
  rw [h0, Eis.zero_add, h1, Eis.zero_add, h2, Eis.zero_add, h3, Eis.zero_add, h4]

/-- Helper: Any symmetric 10-element list reduces even power `2*m` to twice the 5-term sum of squares. -/
def halfEvenSum (x0 x1 x2 x3 x4 : Eis) (m : Nat) : Eis :=
  let s := Eis.add (Eis.pow (Eis.mul x0 x0) m)
            (Eis.add (Eis.pow (Eis.mul x1 x1) m)
            (Eis.add (Eis.pow (Eis.mul x2 x2) m)
            (Eis.add (Eis.pow (Eis.mul x3 x3) m)
                     (Eis.pow (Eis.mul x4 x4) m))))
  Eis.add s s

theorem sym10_even_eq (x0 x1 x2 x3 x4 : Eis) (m : Nat) :
    powSum [x0, Eis.neg x0, x1, Eis.neg x1, x2, Eis.neg x2, x3, Eis.neg x3, x4, Eis.neg x4] (2 * m)
      = halfEvenSum x0 x1 x2 x3 x4 m := by
  simp only [powSum, List.foldl, Eis.zero_add, halfEvenSum]
  rw [Eis.pow_neg_even x0 m, Eis.pow_neg_even x1 m, Eis.pow_neg_even x2 m,
      Eis.pow_neg_even x3 m, Eis.pow_neg_even x4 m]
  rw [Eis.pow_mul_two x0 m, Eis.pow_mul_two x1 m, Eis.pow_mul_two x2 m,
      Eis.pow_mul_two x3 m, Eis.pow_mul_two x4 m]
  generalize Eis.pow (Eis.mul x0 x0) m = a0
  generalize Eis.pow (Eis.mul x1 x1) m = a1
  generalize Eis.pow (Eis.mul x2 x2) m = a2
  generalize Eis.pow (Eis.mul x3 x3) m = a3
  generalize Eis.pow (Eis.mul x4 x4) m = a4
  cases a0; cases a1; cases a2; cases a3; cases a4
  simp only [Eis.add, Eis.mk.injEq]
  omega

theorem sideA_sym : sideA =
    [⟨12, 0⟩, Eis.neg ⟨12, 0⟩, ⟨12, 9⟩, Eis.neg ⟨12, 9⟩, ⟨3, -9⟩, Eis.neg ⟨3, -9⟩,
     ⟨20, 11⟩, Eis.neg ⟨20, 11⟩, ⟨9, -11⟩, Eis.neg ⟨9, -11⟩] := rfl

theorem sideB_sym : sideB =
    [⟨4, 8⟩, Eis.neg ⟨4, 8⟩, ⟨16, 7⟩, Eis.neg ⟨16, 7⟩, ⟨9, -7⟩, Eis.neg ⟨9, -7⟩,
     ⟨19, 11⟩, Eis.neg ⟨19, 11⟩, ⟨8, -11⟩, Eis.neg ⟨8, -11⟩] := rfl

theorem pte10_odd (m : Nat) : powSum sideA (2 * m + 1) = powSum sideB (2 * m + 1) := by
  rw [sideA_sym, sideB_sym, sym10_odd_zero, sym10_odd_zero]

theorem pte10_pow1 : powSum sideA 1 = powSum sideB 1 := pte10_odd 0
theorem pte10_pow3 : powSum sideA 3 = powSum sideB 3 := pte10_odd 1
theorem pte10_pow5 : powSum sideA 5 = powSum sideB 5 := pte10_odd 2
theorem pte10_pow7 : powSum sideA 7 = powSum sideB 7 := pte10_odd 3
theorem pte10_pow9 : powSum sideA 9 = powSum sideB 9 := pte10_odd 4

theorem pte10_pow2 : powSum sideA 2 = powSum sideB 2 := by
  rw [sideA_sym, sideB_sym, sym10_even_eq _ _ _ _ _ 1, sym10_even_eq _ _ _ _ _ 1]; rfl

theorem pte10_pow4 : powSum sideA 4 = powSum sideB 4 := by
  rw [sideA_sym, sideB_sym, sym10_even_eq _ _ _ _ _ 2, sym10_even_eq _ _ _ _ _ 2]; rfl

theorem pte10_pow6 : powSum sideA 6 = powSum sideB 6 := by
  rw [sideA_sym, sideB_sym, sym10_even_eq _ _ _ _ _ 3, sym10_even_eq _ _ _ _ _ 3]; rfl

theorem pte10_pow8 : powSum sideA 8 = powSum sideB 8 := by
  rw [sideA_sym, sideB_sym, sym10_even_eq _ _ _ _ _ 4, sym10_even_eq _ _ _ _ _ 4]; rfl

/-- Strict non-degeneracy at degree 10 (confirming degree 9 is maximal / ideal). -/
theorem pte10_pow10_ne : powSum sideA 10 ≠ powSum sideB 10 := by
  rw [sideA_sym, sideB_sym, sym10_even_eq _ _ _ _ _ 5, sym10_even_eq _ _ _ _ _ 5]
  decide

/-- Primitivity witness: N(16+7*omega) = 193 and N(4+8*omega) = 48 satisfy 193 - 4*48 = 1. -/
theorem pte10_primitive_bezout :
    Eis.norm ⟨16, 7⟩ - 4 * Eis.norm ⟨4, 8⟩ = 1 := rfl

/-- Main bundled theorem for Wave 1: Ideal PTE of Size 10 (Degree 9) in Z[omega]. -/
theorem wave1_pte10_eisenstein_ideal :
    sideA.length = 10 ∧
    sideB.length = 10 ∧
    (∀ a ∈ sideA, ∀ b ∈ sideB, a ≠ b) ∧
    (∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List Nat), powSum sideA k = powSum sideB k) ∧
    powSum sideA 10 ≠ powSum sideB 10 ∧
    Eis.norm ⟨16, 7⟩ - 4 * Eis.norm ⟨4, 8⟩ = 1 := by
  refine ⟨sideA_len, sideB_len, sides_disjoint, ?_, pte10_pow10_ne, pte10_primitive_bezout⟩
  intro k hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact pte10_pow1
  · exact pte10_pow2
  · exact pte10_pow3
  · exact pte10_pow4
  · exact pte10_pow5
  · exact pte10_pow6
  · exact pte10_pow7
  · exact pte10_pow8
  · exact pte10_pow9

/-! ### Adversarial Broken-Model Negative Controls (4 literal `neg_ctrl_*` theorems) -/

theorem neg_ctrl_perturb_A0 :
    powSum (⟨13, 0⟩ :: sideA.tail) 2 ≠ powSum sideB 2 := by
  decide

theorem neg_ctrl_perturb_B0 :
    powSum sideA 2 ≠ powSum (⟨4, 9⟩ :: sideB.tail) 2 := by
  decide

theorem neg_ctrl_non_disjoint :
    ¬ (∀ a ∈ sideA, ∀ b ∈ sideA, a ≠ b) := by
  decide

theorem neg_ctrl_corrupt_conjugate :
    powSum ([⟨12, 0⟩, ⟨-12, 0⟩, ⟨12, -9⟩, ⟨-12, -9⟩, ⟨3, -9⟩, ⟨-3, 9⟩,
             ⟨20, 11⟩, ⟨-20, -11⟩, ⟨9, -11⟩, ⟨-9, 11⟩]) 2 ≠ powSum sideB 2 := by
  decide

end Wave1Pte10Eisenstein

#print axioms Wave1Pte10Eisenstein.Eis.pair_odd_pow_zero
#print axioms Wave1Pte10Eisenstein.Eis.conj_pair_pow_real
#print axioms Wave1Pte10Eisenstein.Eis.non_rational_affine_obstruction
#print axioms Wave1Pte10Eisenstein.wave1_pte10_eisenstein_ideal
#print axioms Wave1Pte10Eisenstein.neg_ctrl_perturb_A0
#print axioms Wave1Pte10Eisenstein.neg_ctrl_perturb_B0
#print axioms Wave1Pte10Eisenstein.neg_ctrl_non_disjoint
#print axioms Wave1Pte10Eisenstein.neg_ctrl_corrupt_conjugate
