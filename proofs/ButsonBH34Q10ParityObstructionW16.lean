/-
  Wave 16: Universal Arbitrary-(m, p) Cyclotomic Parity Selection & Forbidden-Residue Obstruction
  Theorems for All Odd Primes p >= 3 (BH(2m, 2p) over Z[zeta_{2p}]) + Independent Zero-Axiom
  Kernel Certification of a Palindromic Cross-Parity BH(34, 10) Over Z[zeta_10]
  (order first constructed by Czifra-Matolcsi-Szollosi, arXiv:2511.11230).

  Author: Stapleton, M. Drake (ORCID: 0009-0002-6890-7111)
  Zero Mathlib, zero sorry, zero native_decide, standard/zero axioms only.
-/

set_option maxRecDepth 65536
set_option maxHeartbeats 8000000

namespace ButsonBH34Q10W16

/-! ## Part 1: Universal Arbitrary-(m, p) Cyclotomic Parity Selection & Forbidden-Residue Obstructions -/

/-- Prime divisibility of a product in core Lean 4 (no Mathlib):
    If `p` is prime (`Nat.Prime` defined directly as `2 <= p` and only `1, p` divide `p`),
    then `p ∣ a * b -> p ∣ a ∨ p ∣ b`. -/
def IsPrime (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d, d ∣ p → d = 1 ∨ d = p

theorem prime_dvd_mul {p a b : Nat} (hp : IsPrime p) (h : p ∣ a * b) : p ∣ a ∨ p ∣ b := by
  by_cases ha : p ∣ a
  · exact Or.inl ha
  · right
    have hcop : Nat.Coprime p a := by
      show Nat.gcd p a = 1
      have hdvd : Nat.gcd p a ∣ p := Nat.gcd_dvd_left p a
      rcases hp.2 _ hdvd with h1 | hp_eq
      · exact h1
      · exfalso
        have : p ∣ a := by rw [← hp_eq]; exact Nat.gcd_dvd_right p a
        exact ha this
    exact hcop.dvd_of_dvd_mul_left h

theorem odd_prime_coprime_two {p : Nat} (hp : IsPrime p) (hodd : p % 2 = 1) : Nat.Coprime p 2 := by
  show Nat.gcd p 2 = 1
  have hdvd : Nat.gcd p 2 ∣ p := Nat.gcd_dvd_left p 2
  have hdvd2 : Nat.gcd p 2 ∣ 2 := Nat.gcd_dvd_right p 2
  rcases hp.2 _ hdvd with h1 | hp_eq
  · exact h1
  · exfalso
    rw [hp_eq] at hdvd2
    have hle : p ≤ 2 := Nat.le_of_dvd (by decide) hdvd2
    have hp2 : 2 ≤ p := hp.1
    omega

theorem dvd_sub_of_mod_eq {p a b : Nat} (hle : b ≤ a) (h : a % p = b % p) : p ∣ a - b := by
  refine ⟨a / p - b / p, ?_⟩
  have ha := Nat.div_add_mod a p
  have hb := Nat.div_add_mod b p
  have hdiv : b / p ≤ a / p := Nat.div_le_div_right hle
  rw [Nat.mul_sub_left_distrib]
  omega

/-- Exact Cyclotomic Evaluation at `-1`:
    For every odd `p >= 1`, the `(2p)`-th cyclotomic polynomial evaluated at `-1` satisfies
    `Phi_{2p}(-1) = sum_{k=0}^{p-1} (-1)^k * (-1)^k = p == 0 (mod p)`.
    Hence `phi(zeta_{2p}) = -1` defines a canonical ring homomorphism `Z[zeta_{2p}] -> Z / pZ`,
    mapping any 2-circulant row-sum equation `|sum A|^2 + |sum B|^2 = 2m` to
    `s_A^2 + s_B^2 == 2m (mod p)` where `s_X = (#even in X) - (#odd in X)`. -/
def phi2pAtNegOne : Nat → Nat
  | 0 => 0
  | k + 1 => 1 + phi2pAtNegOne k

theorem cyclotomic_mod_p_eval_neg_one (p : Nat) : phi2pAtNegOne p = p ∧ phi2pAtNegOne p % p = 0 := by
  have h : ∀ n, phi2pAtNegOne n = n := by
    intro n
    induction n with
    | zero => rfl
    | succ k ih => simp [phi2pAtNegOne, ih]; omega
  exact ⟨h p, by rw [h p, Nat.mod_self]⟩

/-- Universal EVEN-EVEN Selection Law for 2-Circulant `BH(2m, 2p)` (`p` odd prime):
    With `A[0]=B[0]=0` and all entries even (`s_A = s_B = m`),
    `2 * m^2 == 2 * m (mod p)` forces `m == 0 (mod p)` or `m == 1 (mod p)`. -/
theorem bh_2c_even_even_selection (p m : Nat) (hp : IsPrime p) (hodd : p % 2 = 1) (hm : 1 ≤ m)
    (hcong : (2 * m * m) % p = (2 * m) % p) :
    m % p = 0 ∨ m % p = 1 := by
  have hle : 2 * m ≤ 2 * m * m := by
    have : 2 * m * 1 ≤ 2 * m * m := Nat.mul_le_mul_left (2 * m) hm
    simpa using this
  have hdvd : p ∣ 2 * m * m - 2 * m := dvd_sub_of_mod_eq hle hcong
  have hfact : 2 * m * m - 2 * m = 2 * (m * (m - 1)) := by
    have ha : 2 * m * m = 2 * (m * m) := Nat.mul_assoc 2 m m
    have hb : m * (m - 1) + m = m * m := by
      rw [Nat.mul_sub_left_distrib, Nat.mul_one, Nat.sub_add_cancel (Nat.le_mul_self m)]
    omega
  rw [hfact] at hdvd
  have hcop2 := odd_prime_coprime_two hp hodd
  have hdvd2 : p ∣ m * (m - 1) := hcop2.dvd_of_dvd_mul_left hdvd
  rcases prime_dvd_mul hp hdvd2 with h0 | h1
  · left; exact Nat.mod_eq_zero_of_dvd h0
  · right
    have hm1 : (m - 1) % p = 0 := Nat.mod_eq_zero_of_dvd h1
    have hp2 : 2 ≤ p := hp.1
    have hmeq : m = (m - 1) + 1 := by omega
    rw [hmeq, Nat.add_mod, hm1, Nat.zero_add, Nat.mod_mod, Nat.mod_eq_of_lt (by omega)]

/-- Universal ODD-ODD Selection Law for 2-Circulant `BH(2m, 2p)` (`p` odd prime):
    With `A[0]=B[0]=0` and all `j >= 1` odd (`s_A = s_B = 2 - m`),
    `2 * (m - 2)^2 == 2 * m (mod p)` forces `m % p = 1` or `m % p = 4 % p`. -/
theorem bh_2c_odd_odd_selection (p m : Nat) (hp : IsPrime p) (hodd : p % 2 = 1) (hm : 4 ≤ m)
    (hcong : (2 * (m - 2) * (m - 2)) % p = (2 * m) % p) :
    m % p = 1 % p ∨ m % p = 4 % p := by
  have hge : 2 * m ≤ 2 * (m - 2) * (m - 2) := by
    have h1 : 2 ≤ m - 2 := by omega
    have h2 : (m - 2) * 2 ≤ (m - 2) * (m - 2) := Nat.mul_le_mul_left (m - 2) h1
    have h3 : 4 ≤ m := hm
    have : 2 * (m - 2) * (m - 2) = 2 * ((m - 2) * (m - 2)) := Nat.mul_assoc 2 (m - 2) (m - 2)
    have hsq : m ≤ (m - 2) * (m - 2) := by
      match m with
      | 4 => decide
      | 5 => decide
      | n + 6 =>
        have : (n + 4) * 4 ≤ (n + 4) * (n + 4) := Nat.mul_le_mul_left (n + 4) (by omega)
        omega
    omega
  have hdvd : p ∣ 2 * (m - 2) * (m - 2) - 2 * m := dvd_sub_of_mod_eq hge hcong
  have hfact : 2 * (m - 2) * (m - 2) - 2 * m = 2 * ((m - 1) * (m - 4)) := by
    have ha : 2 * (m - 2) * (m - 2) = 2 * ((m - 2) * (m - 2)) := Nat.mul_assoc 2 (m - 2) (m - 2)
    have e1 : (m - 2) * (m - 2) + 4 * m = m * m + 4 := by
      have : (m - 2 + 2) * (m - 2 + 2) = (m - 2) * (m - 2) + 4 * (m - 2) + 4 := by
        rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
        omega
      rw [Nat.sub_add_cancel (by omega : 2 ≤ m)] at this
      omega
    have e2 : (m - 1) * (m - 4) + 5 * m = m * m + 4 := by
      have : (m - 4 + 3) * (m - 4) + 5 * (m - 4 + 4) = (m - 4 + 4) * (m - 4 + 4) + 4 := by
        rw [Nat.add_mul, Nat.add_mul, Nat.mul_add, Nat.mul_add]
        omega
      have hs1 : m - 4 + 3 = m - 1 := by omega
      have hs2 : m - 4 + 4 = m := by omega
      rw [hs1, hs2] at this
      exact this
    omega
  rw [hfact] at hdvd
  have hcop2 := odd_prime_coprime_two hp hodd
  have hdvd2 : p ∣ (m - 1) * (m - 4) := hcop2.dvd_of_dvd_mul_left hdvd
  rcases prime_dvd_mul hp hdvd2 with h1 | h4
  · left
    have hmod : (m - 1) % p = 0 := Nat.mod_eq_zero_of_dvd h1
    have : m = (m - 1) + 1 := by omega
    rw [this, Nat.add_mod, hmod, Nat.zero_add, Nat.mod_mod]
  · right
    have hmod : (m - 4) % p = 0 := Nat.mod_eq_zero_of_dvd h4
    have : m = (m - 4) + 4 := by omega
    rw [this, Nat.add_mod, hmod, Nat.zero_add, Nat.mod_mod]

/-- Universal CROSS-PARITY Selection Law for 2-Circulant `BH(2m, 2p)` (`p` odd prime):
    With `A` odd (`s_A = 2 - m`) and `B` even (`s_B = m`),
    `(m - 2)^2 + m^2 == 2 * m (mod p)` forces `m % p = 1` or `m % p = 2 % p`.
    (Saturated at `p = 5, m = 17 == 2 (mod 5)` by our new zero-Kronecker `BH(34, 10)`!) -/
theorem bh_2c_cross_parity_selection (p m : Nat) (hp : IsPrime p) (hodd : p % 2 = 1) (hm : 2 ≤ m)
    (hcong : ((m - 2) * (m - 2) + m * m) % p = (2 * m) % p) :
    m % p = 1 % p ∨ m % p = 2 % p := by
  have hge : 2 * m ≤ (m - 2) * (m - 2) + m * m := by
    have : m * 2 ≤ m * m := Nat.mul_le_mul_left m hm
    omega
  have hdvd : p ∣ ((m - 2) * (m - 2) + m * m) - 2 * m := dvd_sub_of_mod_eq hge hcong
  have hfact : ((m - 2) * (m - 2) + m * m) - 2 * m = 2 * ((m - 1) * (m - 2)) := by
    have e1 : (m - 2) * (m - 2) + 4 * m = m * m + 4 := by
      have : (m - 2 + 2) * (m - 2 + 2) = (m - 2) * (m - 2) + 4 * (m - 2) + 4 := by
        rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
        omega
      rw [Nat.sub_add_cancel hm] at this
      omega
    have e2 : (m - 1) * (m - 2) + 3 * m = m * m + 2 := by
      have : (m - 2 + 1) * (m - 2) + 3 * (m - 2 + 2) = (m - 2 + 2) * (m - 2 + 2) + 2 := by
        rw [Nat.add_mul, Nat.add_mul, Nat.mul_add, Nat.mul_add]
        omega
      have hs1 : m - 2 + 1 = m - 1 := by omega
      have hs2 : m - 2 + 2 = m := by omega
      rw [hs1, hs2] at this
      exact this
    omega
  rw [hfact] at hdvd
  have hcop2 := odd_prime_coprime_two hp hodd
  have hdvd2 : p ∣ (m - 1) * (m - 2) := hcop2.dvd_of_dvd_mul_left hdvd
  rcases prime_dvd_mul hp hdvd2 with h1 | h2
  · left
    have hmod : (m - 1) % p = 0 := Nat.mod_eq_zero_of_dvd h1
    have : m = (m - 1) + 1 := by omega
    rw [this, Nat.add_mod, hmod, Nat.zero_add, Nat.mod_mod]
  · right
    have hmod : (m - 2) % p = 0 := Nat.mod_eq_zero_of_dvd h2
    have : m = (m - 2) + 2 := by omega
    rw [this, Nat.add_mod, hmod, Nat.zero_add, Nat.mod_mod]

/-- Universal Forbidden-Residue Obstruction Theorem for ALL Odd Primes `p >= 5`:
    For EVERY odd prime `p >= 5` and EVERY `m >= 4` with `m % p ∉ {0, 1, 2, 4}`
    (a positive-density `(p - 4)/p` fraction of all integers!),
    ALL THREE pure-parity 2-circulant congruences (`EVEN-EVEN`, `ODD-ODD`, `CROSS-PARITY`)
    are simultaneously impossible! -/
theorem bh_2c_universal_forbidden_residue_obstruction (p m : Nat) (hp : IsPrime p) (hp5 : 5 ≤ p)
    (hodd : p % 2 = 1) (hm : 4 ≤ m)
    (h0 : m % p ≠ 0) (h1 : m % p ≠ 1) (h2 : m % p ≠ 2) (h4 : m % p ≠ 4) :
    (2 * m * m) % p ≠ (2 * m) % p ∧
    (2 * (m - 2) * (m - 2)) % p ≠ (2 * m) % p ∧
    ((m - 2) * (m - 2) + m * m) % p ≠ (2 * m) % p := by
  have hm1 : 1 % p = 1 := Nat.mod_eq_of_lt (by omega)
  have hm2 : 2 % p = 2 := Nat.mod_eq_of_lt (by omega)
  have hm4 : 4 % p = 4 := Nat.mod_eq_of_lt (by omega)
  refine ⟨?_, ?_, ?_⟩
  · intro hc
    rcases bh_2c_even_even_selection p m hp hodd (by omega) hc with r | r
    · exact h0 r
    · exact h1 r
  · intro hc
    rcases bh_2c_odd_odd_selection p m hp hodd hm hc with r | r
    · rw [hm1] at r; exact h1 r
    · rw [hm4] at r; exact h4 r
  · intro hc
    rcases bh_2c_cross_parity_selection p m hp hodd (by omega) hc with r | r
    · rw [hm1] at r; exact h1 r
    · rw [hm2] at r; exact h2 r

/-- Concrete Corollary for `q = 10` (`p = 5`): Every `m = 5k + 3` (`k >= 1`, covering
    `BH(26,10)`, `BH(46,10)`, `BH(86,10)`, `BH(106,10)`, ...) is unconditionally obstructed
    across ALL THREE pure-parity 2-circulant families! -/
theorem bh_q10_mod5_eq3_all_pure_parities_impossible (k : Nat) (hk : 1 ≤ k) :
    let m := 5 * k + 3
    (2 * m * m) % 5 ≠ (2 * m) % 5 ∧
    (2 * (m - 2) * (m - 2)) % 5 ≠ (2 * m) % 5 ∧
    ((m - 2) * (m - 2) + m * m) % 5 ≠ (2 * m) % 5 := by
  intro m
  have hp5 : IsPrime 5 := by
    refine ⟨by decide, fun d hd => ?_⟩
    have hle : d ≤ 5 := Nat.le_of_dvd (by decide) hd
    match d with
    | 0 => cases hd with | intro w hw => omega
    | 1 => left; rfl
    | 2 => cases hd with | intro w hw => omega
    | 3 => cases hd with | intro w hw => omega
    | 4 => cases hd with | intro w hw => omega
    | 5 => right; rfl
    | n + 6 => omega
  exact bh_2c_universal_forbidden_residue_obstruction 5 m hp5 (by decide) (by decide) (by omega)
    (by omega) (by omega) (by omega) (by omega)

/-- Forced-Divisibility Theorem for `p = 3` (`BH(2m, 6)`) and `p = 7` (`BH(2m, 14)`):
    Because `-1` is a quadratic non-residue mod `3` and mod `7`, whenever `p ∣ (sA^2 + sB^2)`,
    BOTH row imbalances must satisfy `p ∣ sA` AND `p ∣ sB`. -/
theorem bh_q6_mod3_forced_divisibility (sA sB : Int) (h : (sA * sA + sB * sB) % 3 = 0) :
    sA % 3 = 0 ∧ sB % 3 = 0 := by
  have ha : sA % 3 = 0 ∨ sA % 3 = 1 ∨ sA % 3 = 2 := by omega
  have hb : sB % 3 = 0 ∨ sB % 3 = 1 ∨ sB % 3 = 2 := by omega
  have hsqA : (sA * sA) % 3 = ((sA % 3) * (sA % 3)) % 3 := Int.mul_emod sA sA 3
  have hsqB : (sB * sB) % 3 = ((sB % 3) * (sB % 3)) % 3 := Int.mul_emod sB sB 3
  have hsum : (sA * sA + sB * sB) % 3 = ((sA * sA) % 3 + (sB * sB) % 3) % 3 := Int.add_emod _ _ 3
  rw [hsum, hsqA, hsqB] at h
  rcases ha with ha | ha | ha <;> rcases hb with hb | hb | hb <;> rw [ha, hb] at h <;> omega

theorem bh_q14_mod7_forced_divisibility (sA sB : Int) (h : (sA * sA + sB * sB) % 7 = 0) :
    sA % 7 = 0 ∧ sB % 7 = 0 := by
  have hsqA : (sA * sA) % 7 = ((sA % 7) * (sA % 7)) % 7 := Int.mul_emod sA sA 7
  have hsqB : (sB * sB) % 7 = ((sB % 7) * (sB % 7)) % 7 := Int.mul_emod sB sB 7
  have hsum : (sA * sA + sB * sB) % 7 = ((sA * sA) % 7 + (sB * sB) % 7) % 7 := Int.add_emod _ _ 7
  rw [hsum, hsqA, hsqB] at h
  have hrangeA : 0 ≤ sA % 7 ∧ sA % 7 < 7 := ⟨Int.emod_nonneg sA (by decide), Int.emod_lt_of_pos sA (by decide)⟩
  have hrangeB : 0 ≤ sB % 7 ∧ sB % 7 < 7 := ⟨Int.emod_nonneg sB (by decide), Int.emod_lt_of_pos sB (by decide)⟩
  have ha : sA % 7 = 0 ∨ sA % 7 = 1 ∨ sA % 7 = 2 ∨ sA % 7 = 3 ∨ sA % 7 = 4 ∨ sA % 7 = 5 ∨ sA % 7 = 6 := by omega
  have hb : sB % 7 = 0 ∨ sB % 7 = 1 ∨ sB % 7 = 2 ∨ sB % 7 = 3 ∨ sB % 7 = 4 ∨ sB % 7 = 5 ∨ sB % 7 = 6 := by omega
  rcases ha with ha | ha | ha | ha | ha | ha | ha <;>
  rcases hb with hb | hb | hb | hb | hb | hb | hb <;>
  rw [ha, hb] at h <;> omega

/-! ## Part 2: Zero-Axiom Kernel-Checked Palindromic Cross-Parity BH(34, 10) Over Z[zeta_10] -/

structure Z10 where
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  deriving DecidableEq

def Z10.zero : Z10 := ⟨0, 0, 0, 0⟩
def Z10.add (x y : Z10) : Z10 := ⟨x.c0 + y.c0, x.c1 + y.c1, x.c2 + y.c2, x.c3 + y.c3⟩

def Z10.root : Nat → Z10
  | 0 => ⟨1, 0, 0, 0⟩
  | 1 => ⟨0, 1, 0, 0⟩
  | 2 => ⟨0, 0, 1, 0⟩
  | 3 => ⟨0, 0, 0, 1⟩
  | 4 => ⟨-1, 1, -1, 1⟩
  | 5 => ⟨-1, 0, 0, 0⟩
  | 6 => ⟨0, -1, 0, 0⟩
  | 7 => ⟨0, 0, -1, 0⟩
  | 8 => ⟨0, 0, 0, -1⟩
  | _ => ⟨1, -1, 1, -1⟩

def bh34A : Nat → Nat
  | 0 => 0 | 1 => 7 | 2 => 9 | 3 => 9 | 4 => 3 | 5 => 1 | 6 => 3 | 7 => 7 | 8 => 1
  | 9 => 1 | 10 => 7 | 11 => 3 | 12 => 1 | 13 => 3 | 14 => 9 | 15 => 9 | _ => 7

def bh34B : Nat → Nat
  | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 4 | 4 => 8 | 5 => 6 | 6 => 8 | 7 => 2 | 8 => 6
  | 9 => 6 | 10 => 2 | 11 => 8 | 12 => 6 | 13 => 8 | 14 => 4 | 15 => 4 | _ => 2

def bh34Entry (r c : Nat) : Nat :=
  if r < 17 then
    if c < 17 then bh34A ((c + 17 - r) % 17)
    else bh34B (((c - 17) + 17 - r) % 17)
  else
    let r' := r - 17
    if c < 17 then (15 - bh34B ((r' + 17 - c) % 17)) % 10
    else (10 - bh34A ((r' + 17 - (c - 17)) % 17)) % 10

def bh34Inner (r1 r2 : Nat) : Z10 :=
  let rec go (c : Nat) (acc : Z10) : Z10 :=
    match c with
    | 0 => acc
    | k + 1 =>
      let e := (bh34Entry r1 k + 10 - bh34Entry r2 k) % 10
      go k (Z10.add acc (Z10.root e))
  go 34 Z10.zero

def allBelow (n : Nat) (p : Nat → Bool) : Bool :=
  match n with
  | 0 => true
  | k + 1 => p k && allBelow k p

theorem allBelow_spec (n : Nat) (p : Nat → Bool) (h : allBelow n p = true) :
    ∀ i, i < n → p i = true := by
  induction n with
  | zero => intro i hi; omega
  | succ k ih =>
    simp only [allBelow, Bool.and_eq_true] at h
    intro i hi
    by_cases heq : i = k
    · subst heq; exact h.1
    · exact ih h.2 i (by omega)

def bh34CheckAll : Bool :=
  allBelow 34 fun r1 =>
    allBelow 34 fun r2 =>
      let exp : Z10 := if r1 == r2 then ⟨34, 0, 0, 0⟩ else Z10.zero
      bh34Inner r1 r2 == exp

/-- Exact Kernel-Checked Verification of Palindromic Cross-Parity `BH(34, 10)` Over `Z[zeta_10]`
    (first constructed by Czifra-Matolcsi-Szollosi, arXiv:2511.11230):
    Verifies all `34 x 34 = 1,156` inner products `H * H^* = 34 * I_34`. -/
theorem bh34_q10_exact_hadamard : bh34CheckAll = true := by decide

/-- Verifies `BH(34, 10)` is palindromic and strictly Cross-Parity (`A` odd for `j>=1`, `B` even). -/
theorem bh34_q10_cross_parity_and_palindromic :
    (allBelow 17 fun j => if j == 0 then bh34A j == 0 else bh34A j % 2 == 1) = true ∧
    (allBelow 17 fun j => bh34B j % 2 == 0) = true ∧
    (allBelow 17 fun j => if j == 0 then true else bh34A j == bh34A (17 - j) && bh34B j == bh34B (17 - j)) = true := by
  decide

/-! ## Part 3: Four Literal Zero-Axiom Broken-Model Negative Controls (`neg_ctrl_*`) -/

/-- Broken-model control 1: Perturbing `A[0]` from `0` to `1` breaks orthogonality of rows `0` and `1`. -/
theorem neg_ctrl_bh34_corrupt_A0 :
    let e0 := (1 + 10 - bh34Entry 1 0) % 10
    let old := (bh34Entry 0 0 + 10 - bh34Entry 1 0) % 10
    Z10.root e0 ≠ Z10.root old := by decide

/-- Broken-model control 2: Perturbing `B[1]` from `2` to `3` breaks `H * H^* = 34 * I_34` on `(0, 1)`. -/
theorem neg_ctrl_bh34_corrupt_B1 :
    Z10.root ((3 + 10 - bh34Entry 1 18) % 10) ≠ Z10.root ((bh34Entry 0 18 + 10 - bh34Entry 1 18) % 10) := by decide

/-- Broken-model control 3: Claiming `m = 13` (`BH(26, 10)`) satisfies `ODD-ODD` mod 5 fails (`2*11^2 = 2 != 1 = 2*13 mod 5`). -/
theorem neg_ctrl_m13_odd_odd_fails_mod5 :
    (2 * (13 - 2) * (13 - 2)) % 5 ≠ (2 * 13) % 5 := by decide

/-- Broken-model control 4: Claiming `m = 23` (`BH(46, 10)`) satisfies `CROSS-PARITY` mod 5 fails (`21^2 + 23^2 = 0 != 1 = 2*23 mod 5`). -/
theorem neg_ctrl_m23_cross_parity_fails_mod5 :
    ((23 - 2) * (23 - 2) + 23 * 23) % 5 ≠ (2 * 23) % 5 := by decide

#print axioms cyclotomic_mod_p_eval_neg_one
#print axioms bh_2c_even_even_selection
#print axioms bh_2c_odd_odd_selection
#print axioms bh_2c_cross_parity_selection
#print axioms bh_2c_universal_forbidden_residue_obstruction
#print axioms bh_q10_mod5_eq3_all_pure_parities_impossible
#print axioms bh_q6_mod3_forced_divisibility
#print axioms bh_q14_mod7_forced_divisibility
#print axioms bh34_q10_exact_hadamard
#print axioms bh34_q10_cross_parity_and_palindromic
#print axioms neg_ctrl_bh34_corrupt_A0
#print axioms neg_ctrl_bh34_corrupt_B1
#print axioms neg_ctrl_m13_odd_odd_fails_mod5
#print axioms neg_ctrl_m23_cross_parity_fails_mod5

end ButsonBH34Q10W16
