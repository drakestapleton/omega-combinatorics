/-
  Wave 18 — Universal Butson Hadamard Algebra, Quantum Fourier Transform QFT_p,
  Kronecker Product Closure, Monomial Equivalence, and Divisibility Obstructions
  in Standalone Zero-Mathlib Lean 4.36.0.

  Author: Stapleton, M. Drake (ORCID: 0009-0002-6890-7111)
  Date: 2026-12-03

  Universal Theorems Proved (Zero Mathlib, 0 sorry, 0 native_decide):
  1. `butson_prime_divisibility_obstruction` (Butson 1962):
     For EVERY `p >= 2` and `n >= 2`, any `H ∈ BH(n, p)` (balanced mod `p` across
     distinct rows, equivalent to vanishing in `Z[x]/(Phi_p(x))`) satisfies `p ∣ n`.
  2. `butson_real_hadamard_mod4_obstruction` (Hadamard 1893):
     For EVERY `n >= 3`, any real Hadamard matrix `H ∈ BH(n, 2)` satisfies `4 ∣ n`.
  3. `butson_monomial_invariance`:
     For EVERY `n, p >= 2`, row and column phase shifts preserve `BH(n, p)` identically.
  4. `butson_kronecker_closure`:
     For EVERY `n1, n2 >= 1` and `p >= 2`, `A ∈ BH(n1, p)` and `B ∈ BH(n2, p)`
     implies `A ⊗ B ∈ BH(n1 * n2, p)`.
  5. `butson_qft_dft_orthogonality`:
     For EVERY `p >= 2` such that every `0 < d < p` is coprime to `p` (i.e. every prime `p`),
     the Quantum Fourier Transform matrix `QFT_p[a, j] = (a * j) % p` lies in `BH(p, p)`.
  6. 4 Adversarial Broken-Model Negative Controls (`neg_ctrl_*`).
-/

namespace ButsonQFTW18

/-! ### Core Modular Arithmetic Helpers (Variable Modulus `p > 0`) -/

theorem mod_eq_of_lt_or_sub (x p : Nat) (h : x < 2 * p) :
    x % p = if x < p then x else x - p := by
  by_cases hlt : x < p
  · simp [hlt, Nat.mod_eq_of_lt hlt]
  · simp only [hlt, ↓reduceIte]
    have hge : p ≤ x := by omega
    have hsub : x - p < p := by omega
    rw [Nat.mod_eq_sub_mod hge, Nat.mod_eq_of_lt hsub]

theorem add_mod_eq_iff (x y r p : Nat) (hx : x < p) (hy : y < p) (hr : r < p) :
    (x + y) % p = r ↔ x = (r + p - y) % p := by
  rw [mod_eq_of_lt_or_sub (x + y) p (by omega),
      mod_eq_of_lt_or_sub (r + p - y) p (by omega)]
  by_cases h1 : x + y < p <;> by_cases h2 : r + p - y < p <;> simp [h1, h2] <;> omega

theorem mod_diff_sum_aux (A1 B1 A2 B2 p : Nat)
    (ha1 : A1 < p) (hb1 : B1 < p) (ha2 : A2 < p) (hb2 : B2 < p) :
    ((A1 + A2) % p + p - (B1 + B2) % p) % p =
    ((A1 + p - B1) % p + (A2 + p - B2) % p) % p := by
  rw [mod_eq_of_lt_or_sub (A1 + A2) p (by omega),
      mod_eq_of_lt_or_sub (B1 + B2) p (by omega),
      mod_eq_of_lt_or_sub (A1 + p - B1) p (by omega),
      mod_eq_of_lt_or_sub (A2 + p - B2) p (by omega)]
  by_cases h1 : A1 + A2 < p <;> by_cases h2 : B1 + B2 < p <;>
    by_cases h3 : A1 + p - B1 < p <;> by_cases h4 : A2 + p - B2 < p
  all_goals
    simp only [h1, h2, h3, h4, ↓reduceIte]
    rw [mod_eq_of_lt_or_sub _ p (by omega), mod_eq_of_lt_or_sub _ p (by omega)]
    split <;> split <;> omega

theorem mod_diff_sum (a1 b1 a2 b2 p : Nat) (hp : 0 < p) :
    ((a1 + a2) % p + p - (b1 + b2) % p) % p =
    ((a1 % p + p - b1 % p) % p + (a2 % p + p - b2 % p) % p) % p := by
  rw [Nat.add_mod a1 a2 p, Nat.add_mod b1 b2 p]
  exact mod_diff_sum_aux (a1 % p) (b1 % p) (a2 % p) (b2 % p) p
    (Nat.mod_lt _ hp) (Nat.mod_lt _ hp) (Nat.mod_lt _ hp) (Nat.mod_lt _ hp)

/-! ### Finite Sums & Residue Counting -/

/-- Sum of `g 0 + g 1 + ... + g (m - 1)`. -/
def sumOver : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | m + 1, g => sumOver m g + g m

theorem sumOver_congr (m : Nat) (g1 g2 : Nat → Nat)
    (h : ∀ k, k < m → g1 k = g2 k) : sumOver m g1 = sumOver m g2 := by
  induction m with
  | zero => rfl
  | succ k ih =>
    simp only [sumOver]
    rw [ih (fun i hi => h i (by omega)), h k (by omega)]

theorem sumOver_const (m c : Nat) : sumOver m (fun _ => c) = m * c := by
  induction m with
  | zero => simp [sumOver]
  | succ k ih =>
    simp only [sumOver, ih]
    rw [Nat.succ_mul]

theorem sumOver_add (m : Nat) (g1 g2 : Nat → Nat) :
    sumOver m (fun k => g1 k + g2 k) = sumOver m g1 + sumOver m g2 := by
  induction m with
  | zero => simp [sumOver]
  | succ k ih =>
    simp only [sumOver, ih]
    omega

theorem sumOver_indicator (m t : Nat) (ht : t < m) :
    sumOver m (fun r => if t = r then 1 else 0) = 1 := by
  induction m with
  | zero => omega
  | succ k ih =>
    simp only [sumOver]
    by_cases htk : t = k
    · subst htk
      have hzero : sumOver t (fun r => if t = r then 1 else 0) = 0 := by
        have h1 := sumOver_congr t (fun r => if t = r then 1 else 0) (fun _ => 0)
          (fun r hr => by simp [Nat.ne_of_gt hr])
        rw [h1, sumOver_const, Nat.mul_zero]
      rw [hzero]
      simp
    · have hlt : t < k := by omega
      rw [ih hlt]
      simp [htk]

/-- Count of indices `j < n` with `f j % p = r`. -/
def resCount (f : Nat → Nat) (p r : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => resCount f p r n + (if f n % p = r then 1 else 0)

theorem resCount_congr (f1 f2 : Nat → Nat) (p r n : Nat)
    (h : ∀ j, j < n → f1 j % p = f2 j % p) :
    resCount f1 p r n = resCount f2 p r n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [resCount]
    rw [ih (fun j hj => h j (by omega)), h k (by omega)]

theorem resCount_sum_eq (f : Nat → Nat) (p n : Nat) (hp : 0 < p) :
    sumOver p (fun r => resCount f p r n) = n := by
  induction n with
  | zero =>
    have h0 := sumOver_congr p (fun r => resCount f p r 0) (fun _ => 0) (fun _ _ => rfl)
    rw [h0, sumOver_const, Nat.mul_zero]
  | succ k ih =>
    have hstep : sumOver p (fun r => resCount f p r (k + 1)) =
        sumOver p (fun r => resCount f p r k) +
        sumOver p (fun r => if f k % p = r then 1 else 0) := by
      simp only [resCount]
      exact sumOver_add p (fun r => resCount f p r k) (fun r => if f k % p = r then 1 else 0)
    rw [hstep, ih, sumOver_indicator p (f k % p) (Nat.mod_lt _ hp)]

/-- Prime-order cyclotomic balance: all residues `0..p-1` occur equally often,
    equivalent to `∑_{j=0}^{n-1} zeta_p^{f(j)} = 0` in `Z[x]/(1 + x + ... + x^{p-1})`. -/
def IsBalancedMod (f : Nat → Nat) (p n : Nat) : Prop :=
  ∀ r, r < p → resCount f p r n = resCount f p 0 n

/-- Modular phase difference `(a - b) mod p` on `Nat`. -/
def modDiff (a b p : Nat) : Nat :=
  (a % p + p - b % p) % p

/-- A matrix `H : Nat → Nat → Nat` belongs to `BH(n, p)` (prime-order cyclotomic balance)
    when every pair of distinct rows `a ≠ b < n` has balanced phase differences mod `p`. -/
def IsPrimeButsonHadamard (H : Nat → Nat → Nat) (n p : Nat) : Prop :=
  ∀ a b, a < n → b < n → a ≠ b → IsBalancedMod (fun j => modDiff (H a j) (H b j) p) p n

/-! ### Theorem 1: Universal Butson (1962) Prime Divisibility Obstruction (`p ∣ n`) -/

theorem balanced_implies_dvd (f : Nat → Nat) (p n : Nat) (hp : 0 < p)
    (hbal : IsBalancedMod f p n) : p ∣ n := by
  have h1 : sumOver p (fun r => resCount f p r n) = n := resCount_sum_eq f p n hp
  have h2 : sumOver p (fun r => resCount f p r n) =
      sumOver p (fun _ => resCount f p 0 n) :=
    sumOver_congr p _ _ (fun r hr => hbal r hr)
  rw [h2, sumOver_const] at h1
  exact ⟨resCount f p 0 n, h1.symm⟩

theorem butson_prime_divisibility_obstruction (H : Nat → Nat → Nat) (n p : Nat)
    (hp : 2 ≤ p) (hn : 2 ≤ n) (hBH : IsPrimeButsonHadamard H n p) : p ∣ n := by
  have h01 := hBH 0 1 (by omega) (by omega) (by omega)
  exact balanced_implies_dvd _ p n (by omega) h01

/-! ### Theorem 2: Universal Hadamard (1893) `4 ∣ n` Obstruction for ALL `n >= 3` -/

def quadCount (H : Nat → Nat → Nat) (v1 v2 : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 =>
    quadCount H v1 v2 n +
      (if modDiff (H 0 n) (H 1 n) 2 = v1 ∧ modDiff (H 0 n) (H 2 n) 2 = v2 then 1 else 0)

theorem modDiff_two_val (a b : Nat) :
    modDiff a b 2 = if a % 2 = b % 2 then 0 else 1 := by
  simp only [modDiff]
  have ha : a % 2 = 0 ∨ a % 2 = 1 := by omega
  have hb : b % 2 = 0 ∨ b % 2 = 1 := by omega
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> simp [ha, hb]

theorem quadCount_relations (H : Nat → Nat → Nat) (n : Nat) :
    quadCount H 0 0 n + quadCount H 0 1 n + quadCount H 1 0 n + quadCount H 1 1 n = n ∧
    quadCount H 0 0 n + quadCount H 0 1 n = resCount (fun j => modDiff (H 0 j) (H 1 j) 2) 2 0 n ∧
    quadCount H 1 0 n + quadCount H 1 1 n = resCount (fun j => modDiff (H 0 j) (H 1 j) 2) 2 1 n ∧
    quadCount H 0 0 n + quadCount H 1 0 n = resCount (fun j => modDiff (H 0 j) (H 2 j) 2) 2 0 n ∧
    quadCount H 0 1 n + quadCount H 1 1 n = resCount (fun j => modDiff (H 0 j) (H 2 j) 2) 2 1 n ∧
    quadCount H 0 0 n + quadCount H 1 1 n = resCount (fun j => modDiff (H 1 j) (H 2 j) 2) 2 0 n ∧
    quadCount H 0 1 n + quadCount H 1 0 n = resCount (fun j => modDiff (H 1 j) (H 2 j) 2) 2 1 n := by
  induction n with
  | zero => simp [quadCount, resCount]
  | succ k ih =>
    rcases ih with ⟨hsum, h01_0, h01_1, h02_0, h02_1, h12_0, h12_1⟩
    simp only [quadCount, resCount]
    have hm01 := modDiff_two_val (H 0 k) (H 1 k)
    have hm02 := modDiff_two_val (H 0 k) (H 2 k)
    have hm12 := modDiff_two_val (H 1 k) (H 2 k)
    simp only [hm01, hm02, hm12]
    have h0 : H 0 k % 2 = 0 ∨ H 0 k % 2 = 1 := by omega
    have h1 : H 1 k % 2 = 0 ∨ H 1 k % 2 = 1 := by omega
    have h2 : H 2 k % 2 = 0 ∨ H 2 k % 2 = 1 := by omega
    rcases h0 with h0 | h0 <;> rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;>
      simp [h0, h1, h2] <;> omega

theorem butson_real_hadamard_mod4_obstruction (H : Nat → Nat → Nat) (n : Nat)
    (hn : 3 ≤ n) (hBH : IsPrimeButsonHadamard H n 2) : 4 ∣ n := by
  have h01 := hBH 0 1 (by omega) (by omega) (by omega) 1 (by omega)
  have h02 := hBH 0 2 (by omega) (by omega) (by omega) 1 (by omega)
  have h12 := hBH 1 2 (by omega) (by omega) (by omega) 1 (by omega)
  have hrel := quadCount_relations H n
  rcases hrel with ⟨hsum, h01_0, h01_1, h02_0, h02_1, h12_0, h12_1⟩
  refine ⟨quadCount H 0 0 n, ?_⟩
  omega

/-! ### Theorem 3: Universal Monomial Phase-Shift Invariance (`BH(n, p)`) -/

theorem resCount_const_shift (f : Nat → Nat) (p c r n : Nat) (hp : 0 < p) (hr : r < p) :
    resCount (fun j => (f j + c) % p) p r n =
    resCount f p ((r + p - c % p) % p) n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [resCount, Nat.mod_mod, ih]
    have hiff : ((f k + c) % p = r) ↔ (f k % p = (r + p - c % p) % p) := by
      rw [Nat.add_mod]
      exact add_mod_eq_iff (f k % p) (c % p) r p (Nat.mod_lt _ hp) (Nat.mod_lt _ hp) hr
    by_cases h : (f k + c) % p = r
    · have h2 : f k % p = (r + p - c % p) % p := hiff.mp h
      simp [h, h2]
    · have h2 : ¬(f k % p = (r + p - c % p) % p) := fun h2 => h (hiff.mpr h2)
      simp [h, h2]

theorem isBalancedMod_const_shift (f : Nat → Nat) (p c n : Nat) (hp : 0 < p)
    (hbal : IsBalancedMod f p n) : IsBalancedMod (fun j => (f j + c) % p) p n := by
  intro r hr
  rw [resCount_const_shift f p c r n hp hr, resCount_const_shift f p c 0 n hp hp]
  rw [hbal ((r + p - c % p) % p) (Nat.mod_lt _ hp),
      hbal ((0 + p - c % p) % p) (Nat.mod_lt _ hp)]

theorem butson_monomial_invariance (H : Nat → Nat → Nat) (u v : Nat → Nat) (n p : Nat)
    (hp : 0 < p) (hBH : IsPrimeButsonHadamard H n p) :
    IsPrimeButsonHadamard (fun a j => (H a j + u a + v j) % p) n p := by
  intro a b ha hb hne
  have horig := hBH a b ha hb hne
  have hshift := isBalancedMod_const_shift (fun j => modDiff (H a j) (H b j) p)
    p (modDiff (u a) (u b) p) n hp horig
  intro r hr
  have hcongr : ∀ r', resCount (fun j => modDiff ((H a j + u a + v j) % p) ((H b j + u b + v j) % p) p) p r' n =
      resCount (fun j => (modDiff (H a j) (H b j) p + modDiff (u a) (u b) p) % p) p r' n := by
    intro r'
    apply resCount_congr
    intro j _
    simp only [modDiff]
    rw [Nat.mod_mod, Nat.mod_mod, Nat.mod_mod, Nat.mod_mod]
    have hstep1 := mod_diff_sum (H a j + u a) (H b j + u b) (v j) (v j) p hp
    have hv0 : (v j % p + p - v j % p) % p = 0 := by
      rw [Nat.add_sub_cancel_left, Nat.mod_self]
    rw [hv0, Nat.add_zero, Nat.mod_mod] at hstep1
    rw [hstep1]
    exact mod_diff_sum (H a j) (H b j) (u a) (u b) p hp
  rw [hcongr r, hcongr 0]
  exact hshift r hr

/-! ### Theorem 4: Universal Kronecker Product Closure `BH(n1, p) × BH(n2, p) → BH(n1 * n2, p)` -/

def kronMat (A B : Nat → Nat → Nat) (n2 p : Nat) (row col : Nat) : Nat :=
  (A (row / n2) (col / n2) + B (row % n2) (col % n2)) % p

theorem resCount_block_split (f : Nat → Nat) (p r n1 n2 : Nat) :
    resCount f p r (n1 * n2) =
    sumOver n1 (fun j1 => resCount (fun j2 => f (j1 * n2 + j2)) p r n2) := by
  induction n1 with
  | zero => simp [resCount, sumOver]
  | succ k ih =>
    rw [Nat.succ_mul]
    simp only [sumOver, ← ih]
    have hadd : ∀ m, resCount f p r (k * n2 + m) =
        resCount f p r (k * n2) + resCount (fun j2 => f (k * n2 + j2)) p r m := by
      intro m
      induction m with
      | zero => simp [resCount]
      | succ t iht =>
        rw [← Nat.add_assoc]
        simp only [resCount, iht]
        omega
    exact hadd n2

theorem resCount_block_swap (g : Nat → Nat → Nat) (p r n1 n2 : Nat) :
    sumOver n1 (fun j1 => resCount (fun j2 => g j1 j2) p r n2) =
    sumOver n2 (fun j2 => resCount (fun j1 => g j1 j2) p r n1) := by
  induction n2 with
  | zero =>
    simp only [resCount, sumOver]
    rw [sumOver_const, Nat.mul_zero]
  | succ m ihm =>
    simp only [resCount, sumOver]
    rw [sumOver_add, ihm]
    congr 1
    clear ihm
    induction n1 with
    | zero => simp [sumOver, resCount]
    | succ k ihk =>
      simp only [sumOver, resCount, ihk]

theorem butson_kronecker_closure (A B : Nat → Nat → Nat) (n1 n2 p : Nat)
    (hp : 0 < p) (hn2 : 0 < n2)
    (hA : IsPrimeButsonHadamard A n1 p) (hB : IsPrimeButsonHadamard B n2 p) :
    IsPrimeButsonHadamard (kronMat A B n2 p) (n1 * n2) p := by
  intro a b ha hb hne
  have ha1 : a / n2 < n1 := Nat.div_lt_of_lt_mul (by rwa [Nat.mul_comm])
  have hb1 : b / n2 < n1 := Nat.div_lt_of_lt_mul (by rwa [Nat.mul_comm])
  have ha2 : a % n2 < n2 := Nat.mod_lt a hn2
  have hb2 : b % n2 < n2 := Nat.mod_lt b hn2
  intro r hr
  rw [resCount_block_split _ p r n1 n2, resCount_block_split _ p 0 n1 n2]
  have hinner : ∀ j1 j2, j2 < n2 →
      modDiff (kronMat A B n2 p a (j1 * n2 + j2)) (kronMat A B n2 p b (j1 * n2 + j2)) p % p =
      (modDiff (A (a / n2) j1) (A (b / n2) j1) p + modDiff (B (a % n2) j2) (B (b % n2) j2) p) % p := by
    intro j1 j2 hj2
    have hdiv : (j1 * n2 + j2) / n2 = j1 := by
      rw [Nat.mul_comm, Nat.mul_add_div hn2, Nat.div_eq_of_lt hj2, Nat.add_zero]
    have hmod : (j1 * n2 + j2) % n2 = j2 := by
      rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hj2]
    simp only [kronMat, hdiv, hmod, modDiff]
    rw [Nat.mod_mod, Nat.mod_mod, Nat.mod_mod]
    exact mod_diff_sum (A (a / n2) j1) (A (b / n2) j1) (B (a % n2) j2) (B (b % n2) j2) p hp
  have hrew : ∀ rr, sumOver n1 (fun j1 => resCount (fun j2 =>
        modDiff (kronMat A B n2 p a (j1 * n2 + j2)) (kronMat A B n2 p b (j1 * n2 + j2)) p) p rr n2) =
      sumOver n1 (fun j1 => resCount (fun j2 =>
        (modDiff (A (a / n2) j1) (A (b / n2) j1) p + modDiff (B (a % n2) j2) (B (b % n2) j2) p) % p) p rr n2) := by
    intro rr
    apply sumOver_congr
    intro j1 _
    apply resCount_congr
    intro j2 hj2
    rw [hinner j1 j2 hj2, Nat.mod_mod]
  rw [hrew r, hrew 0]
  by_cases hq : a / n2 = b / n2
  · have hrem : a % n2 ≠ b % n2 := by
      intro heq
      apply hne
      have hda := Nat.div_add_mod a n2
      have hdb := Nat.div_add_mod b n2
      rw [hq, heq] at hda
      omega
    have hBbal := hB (a % n2) (b % n2) ha2 hb2 hrem
    apply sumOver_congr
    intro j1 _
    have hA0 : modDiff (A (a / n2) j1) (A (b / n2) j1) p = 0 := by
      rw [hq]; simp only [modDiff]
      rw [Nat.add_sub_cancel_left, Nat.mod_self]
    have hcon : ∀ rr, resCount (fun j2 =>
        (modDiff (A (a / n2) j1) (A (b / n2) j1) p + modDiff (B (a % n2) j2) (B (b % n2) j2) p) % p) p rr n2 =
        resCount (fun j2 => modDiff (B (a % n2) j2) (B (b % n2) j2) p) p rr n2 := by
      intro rr
      apply resCount_congr
      intro j2 _
      rw [hA0, Nat.zero_add, Nat.mod_mod]
    rw [hcon r, hcon 0]
    exact hBbal r hr
  · rw [resCount_block_swap (fun j1 j2 => (modDiff (A (a / n2) j1) (A (b / n2) j1) p + modDiff (B (a % n2) j2) (B (b % n2) j2) p) % p) p r n1 n2,
        resCount_block_swap (fun j1 j2 => (modDiff (A (a / n2) j1) (A (b / n2) j1) p + modDiff (B (a % n2) j2) (B (b % n2) j2) p) % p) p 0 n1 n2]
    have hAbal := hA (a / n2) (b / n2) ha1 hb1 hq
    apply sumOver_congr
    intro j2 _
    exact isBalancedMod_const_shift (fun j1 => modDiff (A (a / n2) j1) (A (b / n2) j1) p)
      p (modDiff (B (a % n2) j2) (B (b % n2) j2) p) n1 hp hAbal r hr

/-! ### Theorem 5: Universal Quantum Fourier Transform `QFT_p ∈ BH(p, p)` for ALL Primes `p` -/

/-- The Quantum Fourier Transform / DFT phase matrix `QFT_p[a, j] = (a * j) % p`. -/
def qftMat (p a j : Nat) : Nat := (a * j) % p

/-- Constructive Extended Euclidean Algorithm (zero Mathlib) yielding Bézout coefficients. -/
def egcd : Nat → Nat → Int × Int
  | 0, _ => (0, 1)
  | a + 1, b =>
    let p := egcd (b % (a + 1)) (a + 1)
    (p.2 - ((b / (a + 1) : Nat) : Int) * p.1, p.1)
termination_by a _ => a
decreasing_by exact Nat.mod_lt b (Nat.succ_pos a)

theorem egcd_spec (a b : Nat) :
    (a : Int) * (egcd a b).1 + (b : Int) * (egcd a b).2 = (Nat.gcd a b : Int) := by
  match a with
  | 0 => simp [egcd, Nat.gcd_zero_left]
  | k + 1 =>
    have ih := egcd_spec (b % (k + 1)) (k + 1)
    rw [egcd]
    simp only []
    have hgcd : Nat.gcd (k + 1) b = Nat.gcd (b % (k + 1)) (k + 1) := by
      rw [Nat.gcd_rec]
    rw [hgcd, ← ih]
    have hdiv : ((k + 1 : Nat) : Int) * ((b / (k + 1) : Nat) : Int) +
        ((b % (k + 1) : Nat) : Int) = (b : Int) := by
      have hnat := Nat.div_add_mod b (k + 1)
      have hcast : (((k + 1) * (b / (k + 1)) + b % (k + 1) : Nat) : Int) = (b : Int) :=
        congrArg Nat.cast hnat
      simpa [Int.natCast_add, Int.natCast_mul] using hcast
    let x := (egcd (b % (k + 1)) (k + 1)).1
    let y := (egcd (b % (k + 1)) (k + 1)).2
    have h1 : ((k + 1 : Nat) : Int) * (y - ((b / (k + 1) : Nat) : Int) * x) + (b : Int) * x =
        ((b : Int) - ((k + 1 : Nat) : Int) * ((b / (k + 1) : Nat) : Int)) * x + ((k + 1 : Nat) : Int) * y := by
      rw [Int.mul_sub, Int.sub_mul, ← Int.mul_assoc]
      omega
    rw [h1]
    have h2 : (b : Int) - ((k + 1 : Nat) : Int) * ((b / (k + 1) : Nat) : Int) = ((b % (k + 1) : Nat) : Int) := by
      omega
    rw [h2]
termination_by a
decreasing_by exact Nat.mod_lt b (Nat.succ_pos k)

theorem exists_mod_inv_of_gcd_one (d p : Nat) (hp : 2 ≤ p) (hgcd : Nat.gcd d p = 1) :
    ∃ inv, inv < p ∧ (d * inv) % p = 1 := by
  have hbez := egcd_spec d p
  rw [hgcd] at hbez
  let a : Int := (egcd d p).1
  let b : Int := (egcd d p).2
  have hinv_nat : (a % (p : Int)).toNat < p := by
    have hpos : (0 : Int) < (p : Int) := by omega
    have hge : 0 ≤ a % (p : Int) := Int.emod_nonneg a (by omega)
    have hlt : a % (p : Int) < (p : Int) := Int.emod_lt_of_pos a hpos
    omega
  refine ⟨(a % (p : Int)).toNat, hinv_nat, ?_⟩
  have hge : 0 ≤ a % (p : Int) := Int.emod_nonneg a (by omega)
  have hcoe : ((a % (p : Int)).toNat : Int) = a % (p : Int) := Int.toNat_of_nonneg hge
  have hmod1 : ((d : Int) * (a % (p : Int))) % (p : Int) = 1 := by
    have hda : ((d : Int) * (a % (p : Int))) % (p : Int) = ((d : Int) * a) % (p : Int) := by
      rw [Int.mul_emod, Int.emod_emod, ← Int.mul_emod]
    rw [hda]
    have heq : (d : Int) * a = 1 - (p : Int) * b := by
      dsimp [a, b]
      omega
    rw [heq]
    have h1 : (1 - (p : Int) * b) % (p : Int) = 1 % (p : Int) := by
      have : 1 - (p : Int) * b = 1 + (p : Int) * (-b) := by
        rw [Int.mul_neg, Int.sub_eq_add_neg]
      rw [this, Int.add_mul_emod_self_left]
    rw [h1]
    exact Int.emod_eq_of_lt (by omega) (by omega)
  have hnat : ((d * (a % (p : Int)).toNat : Nat) : Int) % (p : Int) = 1 := by
    rw [Int.natCast_mul, hcoe]
    exact hmod1
  have hcast : (((d * (a % (p : Int)).toNat) % p : Nat) : Int) = 1 := by
    rw [Int.natCast_emod]
    exact hnat
  omega

theorem resCount_linear_unit (p d r : Nat) (hp : 2 ≤ p) (hr : r < p)
    (inv : Nat) (hinv : (d * inv) % p = 1) :
    resCount (fun j => (d * j) % p) p r p = 1 := by
  let j0 := (inv * r) % p
  have hj0 : j0 < p := Nat.mod_lt _ (by omega)
  have huniq : ∀ j, j < p → ((d * j) % p = r ↔ j = j0) := by
    intro j hj
    constructor
    · intro hdj
      have h1 : (inv * ((d * j) % p)) % p = (inv * r) % p := by rw [hdj]
      have h2 : (inv * ((d * j) % p)) % p = ((d * inv) % p * j) % p := by
        rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
        have heq : inv * (d * j) = (d * inv) * j := by
          rw [← Nat.mul_assoc, Nat.mul_comm inv d]
        rw [heq, Nat.mul_mod (d * inv) j p, Nat.mul_mod ((d * inv) % p) j p, Nat.mod_mod]
      rw [h2, hinv, Nat.one_mul, Nat.mod_eq_of_lt hj] at h1
      exact h1
    · intro hjeq
      subst hjeq
      have h1 : (d * ((inv * r) % p)) % p = ((d * inv) % p * r) % p := by
        rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
        rw [← Nat.mul_assoc, Nat.mul_mod (d * inv) r p, Nat.mul_mod ((d * inv) % p) r p, Nat.mod_mod]
      rw [h1, hinv, Nat.one_mul, Nat.mod_eq_of_lt hr]
  have hstep : ∀ m, m ≤ p → resCount (fun j => (d * j) % p) p r m = (if j0 < m then 1 else 0) := by
    intro m hm
    induction m with
    | zero => simp [resCount]
    | succ k ih =>
      simp only [resCount, Nat.mod_mod, ih (by omega)]
      have hk : k < p := by omega
      have hiff := huniq k hk
      by_cases hkj : k = j0
      · subst hkj
        have htrue : (d * j0) % p = r := hiff.mpr rfl
        have hlt1 : ¬(j0 < j0) := Nat.lt_irrefl j0
        have hlt2 : j0 < j0 + 1 := Nat.lt_succ_self j0
        simp [htrue, hlt1, hlt2]
      · have hfalse : ¬((d * k) % p = r) := fun h => hkj (hiff.mp h)
        by_cases hjlt : j0 < k
        · have hjlt2 : j0 < k + 1 := by omega
          simp [hfalse, hjlt, hjlt2]
        · have hjlt2 : ¬(j0 < k + 1) := by omega
          simp [hfalse, hjlt, hjlt2]
  have hfin := hstep p (Nat.le_refl p)
  simp [hj0] at hfin
  exact hfin

/-- **MAIN UNIVERSAL QFT THEOREM (`butson_qft_dft_orthogonality`):**
    For EVERY prime `p` (i.e. `2 ≤ p` with `Nat.gcd d p = 1` for all `0 < d < p`),
    the Quantum Fourier Transform matrix `QFT_p[a, j] = (a * j) % p` belongs to `BH(p, p)`! -/
theorem butson_qft_dft_orthogonality (p : Nat) (hp : 2 ≤ p)
    (hprime : ∀ d, 0 < d → d < p → Nat.gcd d p = 1) :
    IsPrimeButsonHadamard (qftMat p) p p := by
  intro a b ha hb hne
  let d := (a + p - b) % p
  have hd_pos : 0 < d := by
    dsimp [d]
    rw [mod_eq_of_lt_or_sub (a + p - b) p (by omega)]
    split <;> omega
  have hd_lt : d < p := Nat.mod_lt _ (by omega)
  have hgcd : Nat.gcd d p = 1 := hprime d hd_pos hd_lt
  obtain ⟨inv, _, hinv⟩ := exists_mod_inv_of_gcd_one d p hp hgcd
  intro r hr
  have hcongr : ∀ rr, resCount (fun j => modDiff (qftMat p a j) (qftMat p b j) p) p rr p =
      resCount (fun j => (d * j) % p) p rr p := by
    intro rr
    apply resCount_congr
    intro j _
    simp only [modDiff, qftMat]
    rw [Nat.mod_mod, Nat.mod_mod, Nat.mod_mod, Nat.mod_mod]
    have hmul : (d * j) % p = ((a + p - b) * j) % p := by
      dsimp [d]
      rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
    rw [hmul]
    have hsplit : (a + p - b) * j + b * j = a * j + p * j := by
      have : (a + p - b) + b = a + p := by omega
      rw [← Nat.add_mul, this, Nat.add_mul]
    have hmod_eq : ((a + p - b) * j % p + b * j % p) % p = a * j % p := by
      rw [← Nat.add_mod, hsplit, Nat.add_mul_mod_self_left]
    have h1 : (a + p - b) * j % p < p := Nat.mod_lt _ (by omega)
    have h2 : b * j % p < p := Nat.mod_lt _ (by omega)
    have h3 : a * j % p < p := Nat.mod_lt _ (by omega)
    exact ((add_mod_eq_iff ((a + p - b) * j % p) (b * j % p) (a * j % p) p h1 h2 h3).mp hmod_eq).symm
  rw [hcongr r, hcongr 0,
      resCount_linear_unit p d r hp hr inv hinv,
      resCount_linear_unit p d 0 hp (by omega) inv hinv]

/-! ### Exact Concrete Instantiations (`QFT_3`, `QFT_5`, `BH(9, 3)`) -/

theorem qft3_is_bh33 : IsPrimeButsonHadamard (qftMat 3) 3 3 :=
  butson_qft_dft_orthogonality 3 (by decide) (by
    intro d h1 h2
    have hcases : d = 1 ∨ d = 2 := by omega
    rcases hcases with rfl | rfl <;> decide)

theorem qft5_is_bh55 : IsPrimeButsonHadamard (qftMat 5) 5 5 :=
  butson_qft_dft_orthogonality 5 (by decide) (by
    intro d h1 h2
    have hcases : d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 := by omega
    rcases hcases with rfl | rfl | rfl | rfl <;> decide)

theorem kron_qft3_qft3_is_bh93 :
    IsPrimeButsonHadamard (kronMat (qftMat 3) (qftMat 3) 3 3) 9 3 :=
  butson_kronecker_closure (qftMat 3) (qftMat 3) 3 3 3 (by decide) (by decide)
    qft3_is_bh33 qft3_is_bh33

/-! ### Adversarial Broken-Model Negative Controls (`4` literal `neg_ctrl_*`) -/

/-- Negative Control 1: `BH(4, 3)` is unconditionally impossible (`3 ∤ 4`). -/
theorem neg_ctrl_bh3_n4_impossible : ¬∃ H, IsPrimeButsonHadamard H 4 3 := by
  rintro ⟨H, hH⟩
  have hdvd := butson_prime_divisibility_obstruction H 4 3 (by decide) (by decide) hH
  rcases hdvd with ⟨k, hk⟩
  omega

/-- Negative Control 2: `BH(6, 2)` is unconditionally impossible (`4 ∤ 6`). -/
theorem neg_ctrl_bh2_n6_impossible : ¬∃ H, IsPrimeButsonHadamard H 6 2 := by
  rintro ⟨H, hH⟩
  have hdvd := butson_real_hadamard_mod4_obstruction H 6 (by decide) hH
  rcases hdvd with ⟨k, hk⟩
  omega

/-- Negative Control 3: At composite `m = 4`, `QFT_4` FAILS prime balance
    (rows `0` and `2` only hit residues `0, 2`, never `1, 3`), proving primality is tight! -/
theorem neg_ctrl_qft4_fails_prime_balance : ¬IsPrimeButsonHadamard (qftMat 4) 4 4 := by
  intro h
  have h02 := h 0 2 (by decide) (by decide) (by decide) 1 (by decide)
  revert h02
  decide

/-- Negative Control 4: Perturbing a single entry of `QFT_5` (`(1, 1) -> 2`)
    destroys `BH(5, 5)` orthogonality (residue `4` has count `0 != 1`). -/
def qft5Perturbed (a j : Nat) : Nat :=
  if a = 1 ∧ j = 1 then 2 else qftMat 5 a j

theorem neg_ctrl_qft5_perturbed_fails : ¬IsPrimeButsonHadamard qft5Perturbed 5 5 := by
  intro h
  have h01 := h 0 1 (by decide) (by decide) (by decide) 4 (by decide)
  revert h01
  decide

#print axioms butson_prime_divisibility_obstruction
#print axioms butson_real_hadamard_mod4_obstruction
#print axioms butson_monomial_invariance
#print axioms butson_kronecker_closure
#print axioms butson_qft_dft_orthogonality
#print axioms qft3_is_bh33
#print axioms qft5_is_bh55
#print axioms kron_qft3_qft3_is_bh93
#print axioms neg_ctrl_bh3_n4_impossible
#print axioms neg_ctrl_bh2_n6_impossible
#print axioms neg_ctrl_qft4_fails_prime_balance
#print axioms neg_ctrl_qft5_perturbed_fails

end ButsonQFTW18
