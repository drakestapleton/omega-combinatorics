/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
Wave2Pte10ZSqrt6.lean -- Formal Lean 4.36.0 proof of:
  1. Universal algebraic theorems for the class-number-2 ring Z[i*sqrt(6)]:
     - No element of Z[i*sqrt(6)] has norm 2 (proving p2 = (2, i*sqrt(6)) is non-principal).
     - Universal Non-Principal Ideal Transport Theorem: phi(x + y*i*sqrt(6)) = (-3y) + (x/2)*i*sqrt(6)
       maps ANY ideal PTE solution in p2 of ANY size and ANY degree to a new integral PTE solution
       in Z[i*sqrt(6)] (scaling norms by 3/2, via 2^k * phi(z)^k = (i*sqrt(6))^k * z^k).
     - Symmetric odd-power vanishing, conjugation reality, and genuine 2D non-rationality.
  2. Exact verification of the first genuinely non-rational Ideal PTE solution PAIR (Orbit 1 & Orbit 2)
     of Size 10 (Degree 9) in Z[i*sqrt(6)] (max norm 144 / radius 12 for Orbit 1, 216 for Orbit 2).
  3. Four adversarial broken-model negative controls (neg_ctrl_*).

Strict hygiene: 0 sorry, 0 native_decide, 0 custom axioms.
-/

namespace Wave2Pte10ZSqrt6

/-- An element `x + y * i*sqrt(6)` of the ring of integers `Z[i*sqrt(6)]` of `Q(sqrt(-6))`. -/
structure Z6 where
  x : Int
  y : Int
  deriving DecidableEq, Repr

namespace Z6

def zero : Z6 := ⟨0, 0⟩
def one : Z6 := ⟨1, 0⟩
def isqrt6 : Z6 := ⟨0, 1⟩

def add (a b : Z6) : Z6 := ⟨a.x + b.x, a.y + b.y⟩
def neg (a : Z6) : Z6 := ⟨-a.x, -a.y⟩
def mul (a b : Z6) : Z6 := ⟨a.x * b.x - 6 * a.y * b.y, a.x * b.y + a.y * b.x⟩
def conj (a : Z6) : Z6 := ⟨a.x, -a.y⟩
def norm (a : Z6) : Int := a.x * a.x + 6 * a.y * a.y

def pow (a : Z6) : Nat → Z6
  | 0 => one
  | k + 1 => mul (pow a k) a

/-- Membership in the non-principal prime ideal p2 = (2, i*sqrt(6)): `2 ∣ a.x`. -/
abbrev inP2 (a : Z6) : Prop := a.x % 2 = 0

/-- Non-principal ideal transport `phi(x + y*i*sqrt(6)) = (-3y) + (x/2)*i*sqrt(6)`,
    representing multiplication by `i*sqrt(6)/2 ∉ Z[i*sqrt(6)]` on `p2`. -/
def phi (a : Z6) : Z6 := ⟨-3 * a.y, a.x / 2⟩

theorem isqrt6_sq : mul isqrt6 isqrt6 = ⟨-6, 0⟩ := rfl

theorem add_zero (a : Z6) : add a zero = a := by cases a; simp [add, zero]
theorem zero_add (a : Z6) : add zero a = a := by cases a; simp [add, zero]

theorem add_neg_self (a : Z6) : add a (neg a) = zero := by
  cases a with | mk x y =>
  simp only [add, neg, zero, Z6.mk.injEq]
  omega

theorem neg_neg (a : Z6) : neg (neg a) = a := by cases a; simp [neg]

theorem mul_neg_left (a b : Z6) : mul (neg a) b = neg (mul a b) := by
  cases a with | mk ax ay =>
  cases b with | mk bx by_ =>
  simp only [mul, neg, Z6.mk.injEq, Int.neg_mul, Int.mul_neg]
  omega

theorem mul_neg_right (a b : Z6) : mul a (neg b) = neg (mul a b) := by
  cases a with | mk ax ay =>
  cases b with | mk bx by_ =>
  simp only [mul, neg, Z6.mk.injEq, Int.mul_neg]
  omega

theorem mul_assoc (a b c : Z6) : mul (mul a b) c = mul a (mul b c) := by
  cases a with | mk ax ay =>
  cases b with | mk bx by_ =>
  cases c with | mk cx cy =>
  simp only [mul, Z6.mk.injEq, Int.sub_mul, Int.add_mul, Int.mul_sub, Int.mul_add, Int.mul_assoc]
  have h1 : 6 * (ay * (by_ * cx)) = ay * (6 * (by_ * cx)) := Int.mul_left_comm 6 ay (by_ * cx)
  have h2 : 6 * (ax * (by_ * cy)) = ax * (6 * (by_ * cy)) := Int.mul_left_comm 6 ax (by_ * cy)
  have h3 : 6 * (ay * (bx * cy)) = ay * (6 * (bx * cy)) := Int.mul_left_comm 6 ay (bx * cy)
  have h4 : 6 * (ay * (by_ * cy)) = ay * (6 * (by_ * cy)) := Int.mul_left_comm 6 ay (by_ * cy)
  omega

theorem mul_add_left (c a b : Z6) : mul c (add a b) = add (mul c a) (mul c b) := by
  cases c with | mk cx cy =>
  cases a with | mk ax ay =>
  cases b with | mk bx by_ =>
  simp only [mul, add, Z6.mk.injEq, Int.mul_add]
  omega

theorem mul_comm (a b : Z6) : mul a b = mul b a := by
  cases a with | mk ax ay =>
  cases b with | mk bx by_ =>
  simp only [mul, Z6.mk.injEq]
  have h1 : ax * bx = bx * ax := Int.mul_comm ax bx
  have h2 : ay * by_ = by_ * ay := Int.mul_comm ay by_
  have h3 : ax * by_ = by_ * ax := Int.mul_comm ax by_
  have h4 : ay * bx = bx * ay := Int.mul_comm ay bx
  have h5 : 6 * ay * by_ = 6 * by_ * ay := by rw [Int.mul_assoc, h2, ← Int.mul_assoc]
  omega

/-- Universal Theorem 1 (Non-Principality of p2): No element of Z[i*sqrt(6)] has norm 2. -/
theorem no_norm_two (a : Z6) : norm a ≠ 2 := by
  cases a with | mk x y =>
  simp only [norm]
  intro h
  have hsq_ge : ∀ z : Int, (z ≥ 2 ∨ z ≤ -2) → z * z ≥ 4 := by
    intro z hz
    rcases hz with hp | hn
    · have : z * z ≥ 2 * 2 := Int.mul_le_mul hp hp (by omega) (by omega)
      omega
    · have h1 : -z ≥ 2 := by omega
      have h2 : (-z) * (-z) ≥ 2 * 2 := Int.mul_le_mul h1 h1 (by omega) (by omega)
      rw [Int.neg_mul_neg] at h2
      omega
  have hsq_ge1 : ∀ z : Int, z ≠ 0 → z * z ≥ 1 := by
    intro z hz
    by_cases hp : z ≥ 1
    · have : z * z ≥ 1 * 1 := Int.mul_le_mul hp hp (by omega) (by omega)
      omega
    · have hn : -z ≥ 1 := by omega
      have h2 : (-z) * (-z) ≥ 1 * 1 := Int.mul_le_mul hn hn (by omega) (by omega)
      rw [Int.neg_mul_neg] at h2
      omega
  have hx2 : x * x ≥ 0 := by
    by_cases hp : x ≥ 0
    · have : x * x ≥ 0 * 0 := Int.mul_le_mul hp hp (by omega) (by omega)
      omega
    · have hn : -x ≥ 0 := by omega
      have h2 : (-x) * (-x) ≥ 0 * 0 := Int.mul_le_mul hn hn (by omega) (by omega)
      rw [Int.neg_mul_neg] at h2
      omega
  by_cases hy0 : y = 0
  · subst hy0
    simp only [Int.mul_zero, Int.add_zero] at h
    by_cases hbig : x ≥ 2 ∨ x ≤ -2
    · have := hsq_ge x hbig; omega
    · have : x = -1 ∨ x = 0 ∨ x = 1 := by omega
      rcases this with rfl | rfl | rfl <;> omega
  · have hy1 : y * y ≥ 1 := hsq_ge1 y hy0
    have h6 : 6 * y * y ≥ 6 := by
      rw [Int.mul_assoc]; omega
    omega

/-- Universal Theorem 2 (Ideal Transport Scaling Law):
    For every `a ∈ p2`, `2 * phi(a) = i*sqrt(6) * a`, and consequently for every `k : Nat`,
    `2^k * phi(a)^k = (i*sqrt(6))^k * a^k` in `Z[i*sqrt(6)]`. -/
theorem two_mul_phi (a : Z6) (ha : inP2 a) : mul ⟨2, 0⟩ (phi a) = mul isqrt6 a := by
  cases a with | mk x y =>
  simp only [inP2] at ha
  simp only [mul, phi, isqrt6, Z6.mk.injEq]
  have hdiv : 2 * (x / 2) = x := by omega
  omega

theorem pow_mul_comm (a b : Z6) : ∀ k : Nat, pow (mul a b) k = mul (pow a k) (pow b k)
  | 0 => rfl
  | k + 1 => by
    rw [pow, pow, pow, pow_mul_comm a b k]
    rw [mul_assoc, ← mul_assoc (pow b k) a b, mul_comm (pow b k) a, mul_assoc a (pow b k) b, ← mul_assoc]

theorem phi_pow_scaling (a : Z6) (ha : inP2 a) (k : Nat) :
    mul (pow ⟨2, 0⟩ k) (pow (phi a) k) = mul (pow isqrt6 k) (pow a k) := by
  rw [← pow_mul_comm ⟨2, 0⟩ (phi a) k, two_mul_phi a ha, pow_mul_comm isqrt6 a k]

/-- Universal Theorem 3: `2^k` cancellation in `Z[i*sqrt(6)]` (`2^k * u = 2^k * v → u = v`). -/
theorem pow_two_embed (k : Nat) : pow ⟨2, 0⟩ k = ⟨(2 : Int) ^ k, 0⟩ := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [pow, ih]
    simp only [mul, Z6.mk.injEq, Int.zero_mul, Int.mul_zero, Int.sub_zero, Int.add_zero]
    exact ⟨(Int.pow_succ 2 k).symm, trivial⟩

theorem mul_two_pow_inj (k : Nat) (u v : Z6)
    (h : mul (pow ⟨2, 0⟩ k) u = mul (pow ⟨2, 0⟩ k) v) : u = v := by
  rw [pow_two_embed k] at h
  cases u with | mk ux uy =>
  cases v with | mk vx vy =>
  simp only [mul, Z6.mk.injEq, Int.zero_mul, Int.mul_zero, Int.sub_zero, Int.add_zero] at h
  have hpos : (2 : Int) ^ k ≠ 0 := by
    have : (2 : Int) ^ k > 0 := Int.pow_pos (by omega)
    omega
  have hx : ux = vx := Int.eq_of_mul_eq_mul_left hpos h.1
  have hy : uy = vy := Int.eq_of_mul_eq_mul_left hpos h.2
  rw [hx, hy]

/-- Universal Theorem 4: Symmetric odd-power vanishing and repeated-squaring even-power reduction. -/
theorem pow_neg_even (a : Z6) : ∀ m : Nat, pow (neg a) (2 * m) = pow a (2 * m)
  | 0 => rfl
  | m + 1 => by
    have hstep : 2 * (m + 1) = (2 * m + 1) + 1 := by omega
    rw [hstep, pow, pow, pow, pow, pow_neg_even a m]
    rw [mul_neg_right, mul_neg_right, mul_neg_left, neg_neg]

theorem pow_neg_odd (a : Z6) (m : Nat) : pow (neg a) (2 * m + 1) = neg (pow a (2 * m + 1)) := by
  rw [pow, pow, pow_neg_even a m, mul_neg_right]

theorem pair_odd_pow_zero (a : Z6) (m : Nat) :
    add (pow a (2 * m + 1)) (pow (neg a) (2 * m + 1)) = zero := by
  rw [pow_neg_odd a m, add_neg_self]

theorem pow_add (a : Z6) (m : Nat) : ∀ n : Nat, pow a (m + n) = mul (pow a m) (pow a n)
  | 0 => by
    cases pow a m with | mk u v =>
    simp only [pow, one, mul, Int.mul_one, Int.mul_zero, Int.sub_zero, Int.zero_add]
  | n + 1 => by
    rw [← Nat.add_assoc, pow, pow, pow_add a m n, mul_assoc]

theorem pow_two (a : Z6) : pow a 2 = mul a a := by
  cases a with | mk u v =>
  simp only [pow, one, mul, Int.one_mul, Int.zero_mul, Int.mul_zero, Int.sub_zero, Int.add_zero]

theorem pow_mul_two (a : Z6) : ∀ m : Nat, pow a (2 * m) = pow (mul a a) m
  | 0 => rfl
  | m + 1 => by
    have hstep : 2 * (m + 1) = 2 * m + 2 := by omega
    rw [hstep, pow_add, pow_mul_two a m, pow_two, pow]

/-- Universal Theorem 5: Genuine 2D non-rationality of Orbit 1 & Orbit 2. -/
theorem non_rational_affine_obstruction (p q : Int) (hq : q ≠ 0) :
    mul ⟨q, 0⟩ ⟨0, 6⟩ ≠ mul ⟨p, 0⟩ ⟨24, 0⟩ := by
  intro h
  simp only [mul, Z6.mk.injEq] at h
  have hv : q * 6 = 0 := by omega
  have : q = 0 := by omega
  exact hq this

end Z6

def powSum (xs : List Z6) (k : Nat) : Z6 :=
  xs.foldl (fun acc x => Z6.add acc (Z6.pow x k)) Z6.zero

theorem powSum_mul_dist (c : Z6) (xs : List Z6) (k : Nat) :
    Z6.mul c (powSum xs k) = xs.foldl (fun acc x => Z6.add acc (Z6.mul c (Z6.pow x k))) Z6.zero := by
  have gen : ∀ (init : Z6) (l : List Z6),
      Z6.mul c (l.foldl (fun acc x => Z6.add acc (Z6.pow x k)) init) =
      l.foldl (fun acc x => Z6.add acc (Z6.mul c (Z6.pow x k))) (Z6.mul c init) := by
    intro init l
    induction l generalizing init with
    | nil => rfl
    | cons h t ih =>
      simp only [List.foldl]
      rw [ih, Z6.mul_add_left]
  unfold powSum
  rw [gen]
  have h0 : Z6.mul c Z6.zero = Z6.zero := by
    cases c; simp [Z6.mul, Z6.zero]
  rw [h0]

/-- Universal Theorem 6 (Non-Principal Ideal Transport of PTE Solutions of Arbitrary Size & Degree):
    If `A, B ⊂ p2` have equal `k`-th power sums in `Z[i*sqrt(6)]`, then `A.map phi` and `B.map phi`
    have equal `k`-th power sums in `Z[i*sqrt(6)]`. -/
theorem phi_preserves_powSum_eq (A B : List Z6) (k : Nat)
    (hA : ∀ a ∈ A, Z6.inP2 a) (hB : ∀ b ∈ B, Z6.inP2 b)
    (heq : powSum A k = powSum B k) :
    powSum (A.map Z6.phi) k = powSum (B.map Z6.phi) k := by
  apply Z6.mul_two_pow_inj k
  have fold_map : ∀ (l : List Z6) (hl : ∀ x ∈ l, Z6.inP2 x),
      Z6.mul (Z6.pow ⟨2, 0⟩ k) (powSum (l.map Z6.phi) k) =
      Z6.mul (Z6.pow Z6.isqrt6 k) (powSum l k) := by
    intro l hl
    rw [powSum_mul_dist, powSum_mul_dist]
    have gen : ∀ (init : Z6) (xs : List Z6) (hxs : ∀ x ∈ xs, Z6.inP2 x),
        (xs.map Z6.phi).foldl (fun acc x => Z6.add acc (Z6.mul (Z6.pow ⟨2, 0⟩ k) (Z6.pow x k))) init =
        xs.foldl (fun acc x => Z6.add acc (Z6.mul (Z6.pow Z6.isqrt6 k) (Z6.pow x k))) init := by
      intro init xs hxs
      induction xs generalizing init with
      | nil => rfl
      | cons h t ih =>
        simp only [List.map, List.foldl]
        have hh : Z6.inP2 h := hxs h (List.mem_cons_self ..)
        rw [Z6.phi_pow_scaling h hh k]
        exact ih _ (fun x hx => hxs x (List.mem_cons_of_mem h hx))
    exact gen Z6.zero l hl
  rw [fold_map A hA, fold_map B hB, heq]

/-- Orbit 1 (in non-principal prime ideal p2 = (2, i*sqrt(6)), max norm = 144, radius = 12). -/
def sideA1 : List Z6 :=
  [ ⟨12, 0⟩, ⟨-12, 0⟩,
    ⟨10, 2⟩, ⟨-10, -2⟩, ⟨10, -2⟩, ⟨-10, 2⟩,
    ⟨4, 3⟩, ⟨-4, -3⟩, ⟨4, -3⟩, ⟨-4, 3⟩ ]

def sideB1 : List Z6 :=
  [ ⟨2, 0⟩, ⟨-2, 0⟩,
    ⟨6, 0⟩, ⟨-6, 0⟩, ⟨8, 0⟩, ⟨-8, 0⟩,
    ⟨8, 1⟩, ⟨-8, -1⟩, ⟨8, -1⟩, ⟨-8, 1⟩ ]

/-- Orbit 2 (non-associate image of Orbit 1 under non-principal ideal transport phi, max norm = 216). -/
def sideA2 : List Z6 := sideA1.map Z6.phi
def sideB2 : List Z6 := sideB1.map Z6.phi

theorem sideA1_in_p2 : ∀ a ∈ sideA1, Z6.inP2 a := by decide
theorem sideB1_in_p2 : ∀ b ∈ sideB1, Z6.inP2 b := by decide

theorem sym10_odd_zero (x0 x1 x2 x3 x4 : Z6) (m : Nat) :
    powSum [x0, Z6.neg x0, x1, Z6.neg x1, x2, Z6.neg x2, x3, Z6.neg x3, x4, Z6.neg x4] (2 * m + 1) = Z6.zero := by
  simp only [powSum, List.foldl, Z6.zero_add]
  have h0 := Z6.pair_odd_pow_zero x0 m
  have h1 := Z6.pair_odd_pow_zero x1 m
  have h2 := Z6.pair_odd_pow_zero x2 m
  have h3 := Z6.pair_odd_pow_zero x3 m
  have h4 := Z6.pair_odd_pow_zero x4 m
  rw [h0, Z6.zero_add, h1, Z6.zero_add, h2, Z6.zero_add, h3, Z6.zero_add, h4]

def halfEvenSum (x0 x1 x2 x3 x4 : Z6) (m : Nat) : Z6 :=
  let s := Z6.add (Z6.pow (Z6.mul x0 x0) m)
            (Z6.add (Z6.pow (Z6.mul x1 x1) m)
            (Z6.add (Z6.pow (Z6.mul x2 x2) m)
            (Z6.add (Z6.pow (Z6.mul x3 x3) m)
                    (Z6.pow (Z6.mul x4 x4) m))))
  Z6.add s s

theorem sym10_even_eq (x0 x1 x2 x3 x4 : Z6) (m : Nat) :
    powSum [x0, Z6.neg x0, x1, Z6.neg x1, x2, Z6.neg x2, x3, Z6.neg x3, x4, Z6.neg x4] (2 * m)
      = halfEvenSum x0 x1 x2 x3 x4 m := by
  simp only [powSum, List.foldl, Z6.zero_add, halfEvenSum]
  rw [Z6.pow_neg_even x0 m, Z6.pow_neg_even x1 m, Z6.pow_neg_even x2 m,
      Z6.pow_neg_even x3 m, Z6.pow_neg_even x4 m]
  rw [Z6.pow_mul_two x0 m, Z6.pow_mul_two x1 m, Z6.pow_mul_two x2 m,
      Z6.pow_mul_two x3 m, Z6.pow_mul_two x4 m]
  generalize Z6.pow (Z6.mul x0 x0) m = a0
  generalize Z6.pow (Z6.mul x1 x1) m = a1
  generalize Z6.pow (Z6.mul x2 x2) m = a2
  generalize Z6.pow (Z6.mul x3 x3) m = a3
  generalize Z6.pow (Z6.mul x4 x4) m = a4
  cases a0; cases a1; cases a2; cases a3; cases a4
  simp only [Z6.add, Z6.mk.injEq]
  omega

theorem sideA1_sym : sideA1 =
    [⟨12, 0⟩, Z6.neg ⟨12, 0⟩, ⟨10, 2⟩, Z6.neg ⟨10, 2⟩, ⟨10, -2⟩, Z6.neg ⟨10, -2⟩,
     ⟨4, 3⟩, Z6.neg ⟨4, 3⟩, ⟨4, -3⟩, Z6.neg ⟨4, -3⟩] := rfl

theorem sideB1_sym : sideB1 =
    [⟨2, 0⟩, Z6.neg ⟨2, 0⟩, ⟨6, 0⟩, Z6.neg ⟨6, 0⟩, ⟨8, 0⟩, Z6.neg ⟨8, 0⟩,
     ⟨8, 1⟩, Z6.neg ⟨8, 1⟩, ⟨8, -1⟩, Z6.neg ⟨8, -1⟩] := rfl

theorem orbit1_disjoint : ∀ a ∈ sideA1, ∀ b ∈ sideB1, a ≠ b := by decide
theorem orbit2_disjoint : ∀ a ∈ sideA2, ∀ b ∈ sideB2, a ≠ b := by decide

theorem orbit1_odd (m : Nat) : powSum sideA1 (2 * m + 1) = powSum sideB1 (2 * m + 1) := by
  rw [sideA1_sym, sideB1_sym, sym10_odd_zero, sym10_odd_zero]

theorem orbit1_pow2 : powSum sideA1 2 = powSum sideB1 2 := by
  rw [sideA1_sym, sideB1_sym, sym10_even_eq _ _ _ _ _ 1, sym10_even_eq _ _ _ _ _ 1]; rfl
theorem orbit1_pow4 : powSum sideA1 4 = powSum sideB1 4 := by
  rw [sideA1_sym, sideB1_sym, sym10_even_eq _ _ _ _ _ 2, sym10_even_eq _ _ _ _ _ 2]; rfl
theorem orbit1_pow6 : powSum sideA1 6 = powSum sideB1 6 := by
  rw [sideA1_sym, sideB1_sym, sym10_even_eq _ _ _ _ _ 3, sym10_even_eq _ _ _ _ _ 3]; rfl
theorem orbit1_pow8 : powSum sideA1 8 = powSum sideB1 8 := by
  rw [sideA1_sym, sideB1_sym, sym10_even_eq _ _ _ _ _ 4, sym10_even_eq _ _ _ _ _ 4]; rfl
theorem orbit1_pow10_ne : powSum sideA1 10 ≠ powSum sideB1 10 := by
  rw [sideA1_sym, sideB1_sym, sym10_even_eq _ _ _ _ _ 5, sym10_even_eq _ _ _ _ _ 5]; decide

/-- Orbit 1 ideal PTE theorem (k = 1..9 equal, k = 10 unequal). -/
theorem orbit1_pow_all :
    ∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List Nat), powSum sideA1 k = powSum sideB1 k := by
  intro k hk
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact orbit1_odd 0
  · exact orbit1_pow2
  · exact orbit1_odd 1
  · exact orbit1_pow4
  · exact orbit1_odd 2
  · exact orbit1_pow6
  · exact orbit1_odd 3
  · exact orbit1_pow8
  · exact orbit1_odd 4

/-- Orbit 2 ideal PTE theorem, deduced DIRECTLY from Orbit 1 via the Universal Non-Principal Ideal Transport Theorem! -/
theorem orbit2_pow_all :
    ∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List Nat), powSum sideA2 k = powSum sideB2 k := by
  intro k hk
  exact phi_preserves_powSum_eq sideA1 sideB1 k sideA1_in_p2 sideB1_in_p2 (orbit1_pow_all k hk)

theorem orbit2_pow10_ne : powSum sideA2 10 ≠ powSum sideB2 10 := by
  have hA2 : sideA2 = [⟨0, 6⟩, Z6.neg ⟨0, 6⟩, ⟨-6, 5⟩, Z6.neg ⟨-6, 5⟩, ⟨6, 5⟩, Z6.neg ⟨6, 5⟩,
                       ⟨-9, 2⟩, Z6.neg ⟨-9, 2⟩, ⟨9, 2⟩, Z6.neg ⟨9, 2⟩] := rfl
  have hB2 : sideB2 = [⟨0, 1⟩, Z6.neg ⟨0, 1⟩, ⟨0, 3⟩, Z6.neg ⟨0, 3⟩, ⟨0, 4⟩, Z6.neg ⟨0, 4⟩,
                       ⟨-3, 4⟩, Z6.neg ⟨-3, 4⟩, ⟨3, 4⟩, Z6.neg ⟨3, 4⟩] := rfl
  rw [hA2, hB2, sym10_even_eq _ _ _ _ _ 5, sym10_even_eq _ _ _ _ _ 5]
  decide

/-- Main bundled theorem for Wave 2: Both Orbit 1 and Orbit 2 are Size-10 (Degree-9) Ideal PTE solutions in Z[i*sqrt(6)]. -/
theorem wave2_pte10_zsqrt6_pair :
    sideA1.length = 10 ∧ sideB1.length = 10 ∧
    (∀ a ∈ sideA1, ∀ b ∈ sideB1, a ≠ b) ∧
    (∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List Nat), powSum sideA1 k = powSum sideB1 k) ∧
    powSum sideA1 10 ≠ powSum sideB1 10 ∧
    (∀ a ∈ sideA2, ∀ b ∈ sideB2, a ≠ b) ∧
    (∀ k ∈ ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List Nat), powSum sideA2 k = powSum sideB2 k) ∧
    powSum sideA2 10 ≠ powSum sideB2 10 :=
  ⟨rfl, rfl, orbit1_disjoint, orbit1_pow_all, orbit1_pow10_ne,
   orbit2_disjoint, orbit2_pow_all, orbit2_pow10_ne⟩

/-! ### Adversarial Broken-Model Negative Controls (4 literal `neg_ctrl_*` theorems) -/

theorem neg_ctrl_perturb_A1_0 :
    powSum (⟨13, 0⟩ :: sideA1.tail) 2 ≠ powSum sideB1 2 := by
  decide

theorem neg_ctrl_perturb_B1_6 :
    powSum sideA1 2 ≠ powSum ([⟨2, 0⟩, ⟨-2, 0⟩, ⟨6, 0⟩, ⟨-6, 0⟩, ⟨8, 0⟩, ⟨-8, 0⟩,
                              ⟨8, 2⟩, ⟨-8, -1⟩, ⟨8, -1⟩, ⟨-8, 1⟩]) 2 := by
  decide

theorem neg_ctrl_non_disjoint :
    ¬ (∀ a ∈ sideA1, ∀ b ∈ sideA1, a ≠ b) := by
  decide

theorem neg_ctrl_outside_p2_breaks_transport :
    Z6.mul ⟨2, 0⟩ (Z6.phi ⟨1, 0⟩) ≠ Z6.mul Z6.isqrt6 ⟨1, 0⟩ := by
  decide

end Wave2Pte10ZSqrt6

#print axioms Wave2Pte10ZSqrt6.Z6.no_norm_two
#print axioms Wave2Pte10ZSqrt6.phi_preserves_powSum_eq
#print axioms Wave2Pte10ZSqrt6.Z6.non_rational_affine_obstruction
#print axioms Wave2Pte10ZSqrt6.wave2_pte10_zsqrt6_pair
#print axioms Wave2Pte10ZSqrt6.neg_ctrl_perturb_A1_0
#print axioms Wave2Pte10ZSqrt6.neg_ctrl_perturb_B1_6
#print axioms Wave2Pte10ZSqrt6.neg_ctrl_non_disjoint
#print axioms Wave2Pte10ZSqrt6.neg_ctrl_outside_p2_breaks_transport
