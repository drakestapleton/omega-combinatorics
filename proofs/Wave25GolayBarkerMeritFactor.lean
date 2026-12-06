/-
  Wave 25: Littlewood / Barker / Golay Extremal Polynomial Theory —
  Universal Aperiodic Autocorrelation Parity Obstruction & Odd-Lag Non-Vanishing Theorem,
  Universal Golay Complementary Pair Doubling Theorem (ALL Lengths n in N, ALL Lags k >= 1),
  and Zero-Axiom Certification of All 7 Barker Lengths (n = 2..13, F(13) = 169/12)
  & All 3 Primitive Golay Complementary Seeds (n = 2, 10, 26)!

  Author: M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
  Zero Mathlib, zero sorry, zero native_decide, standard/zero axioms only.
-/

namespace Wave25GolayBarkerMeritFactor

-- ============================================================================
-- SECTION 1: EXACT APERIODIC AUTOCORRELATION & PARITY OBSTRUCTION (ALL n, k)
-- ============================================================================

/-- Finite integer sum sum_{j=0}^{m-1} f(j). -/
def finSumZ (f : Nat -> Int) : Nat -> Int
  | 0 => 0
  | m + 1 => finSumZ f m + f m

/-- Aperiodic autocorrelation C_k(a) = sum_{j=0}^{n-k-1} a(j) * a(j + k) of a length-n sequence. -/
def autocorr (a : Nat -> Int) (n k : Nat) : Int :=
  finSumZ (fun j => a j * a (j + k)) (n - k)

private theorem finSumZ_congr (f g : Nat -> Int) (m : Nat) (h : forall j, j < m -> f j = g j) :
    finSumZ f m = finSumZ g m := by
  induction m with
  | zero => rfl
  | succ k ih =>
    simp only [finSumZ]
    rw [ih (fun j hj => h j (Nat.lt_succ_of_lt hj)), h k (Nat.lt_succ_self k)]

private theorem finSumZ_add (f g : Nat -> Int) (m : Nat) :
    finSumZ (fun j => f j + g j) m = finSumZ f m + finSumZ g m := by
  induction m with
  | zero => rfl
  | succ k ih => simp only [finSumZ, ih]; omega

private theorem finSumZ_zero (m : Nat) : finSumZ (fun _ => 0) m = 0 := by
  induction m with
  | zero => rfl
  | succ k ih => simp only [finSumZ, ih]; omega

private theorem finSumZ_split (f : Nat -> Int) (m1 m2 : Nat) :
    finSumZ f (m1 + m2) = finSumZ f m1 + finSumZ (fun j => f (m1 + j)) m2 := by
  induction m2 with
  | zero => simp only [Nat.add_zero, finSumZ]; omega
  | succ k ih =>
    rw [← Nat.add_assoc]
    simp only [finSumZ, ih]
    omega

/-- Universal Theorem 1 (Littlewood Aperiodic Autocorrelation Parity Obstruction):
    For ANY length n, ANY lag k <= n, and ANY binary Littlewood sequence a(j) in {-1, +1}
    (for j < n), the aperiodic autocorrelation satisfies:
      C_k(a) == n - k (mod 2)! -/
theorem autocorr_parity_obstruction (a : Nat -> Int) (n k : Nat) (hk : k <= n)
    (hbin : forall j, j < n -> a j = 1 \/ a j = -1) :
    (autocorr a n k - ((n - k : Nat) : Int)) % 2 = 0 := by
  unfold autocorr
  have hgen : forall m, m <= n - k ->
      (finSumZ (fun j => a j * a (j + k)) m - (m : Int)) % 2 = 0 := by
    intro m
    induction m with
    | zero => intro _; simp [finSumZ]
    | succ r ih =>
      intro hr
      simp only [finSumZ]
      have h1 : a r = 1 \/ a r = -1 := hbin r (by omega)
      have h2 : a (r + k) = 1 \/ a (r + k) = -1 := hbin (r + k) (by omega)
      have hprod : a r * a (r + k) = 1 \/ a r * a (r + k) = -1 := by
        rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> simp [h1, h2]
      have ihr := ih (by omega)
      rcases hprod with hp | hp <;> (rw [hp]; omega)
  exact hgen (n - k) (Nat.le_refl _)

/-- Corollary (Odd-Lag Non-Vanishing & Sidelobe Energy Floor):
    Whenever n - k is ODD, C_k(a) != 0 and C_k(a)^2 >= 1 for EVERY binary sequence a! -/
theorem autocorr_odd_lag_nonzero (a : Nat -> Int) (n k : Nat) (hk : k <= n)
    (hodd : (n - k) % 2 = 1)
    (hbin : forall j, j < n -> a j = 1 \/ a j = -1) :
    autocorr a n k ≠ 0 /\ autocorr a n k * autocorr a n k >= 1 := by
  have hpar := autocorr_parity_obstruction a n k hk hbin
  have hne : autocorr a n k ≠ 0 := by omega
  constructor
  · exact hne
  · by_cases hpos : autocorr a n k >= 1
    · have : autocorr a n k * autocorr a n k >= 1 * 1 :=
        Int.mul_le_mul hpos hpos (by omega) (by omega)
      omega
    · have hneg : autocorr a n k <= -1 := by omega
      have hpos2 : -autocorr a n k >= 1 := by omega
      have hsq : (-autocorr a n k) * (-autocorr a n k) >= 1 * 1 :=
        Int.mul_le_mul hpos2 hpos2 (by omega) (by omega)
      have heq : (-autocorr a n k) * (-autocorr a n k) = autocorr a n k * autocorr a n k := by
        rw [Int.neg_mul_neg]
      omega

-- ============================================================================
-- SECTION 2: HEADLINE UNIVERSAL THEOREM 2 — GOLAY COMPLEMENTARY DOUBLING (ALL n!)
-- ============================================================================

/-- Golay doubling of a pair (a, b) of length n to length 2*n:
    a' = a ++ b, b' = a ++ (-b). -/
def golayA (a b : Nat -> Int) (n : Nat) (j : Nat) : Int :=
  if j < n then a j else b (j - n)

def golayB (a b : Nat -> Int) (n : Nat) (j : Nat) : Int :=
  if j < n then a j else -(b (j - n))

/-- Universal Theorem 2a (Golay Doubling Identity — Large Lags n <= k < 2*n):
    For ALL n, ALL sequences a, b : Nat -> Int, and ALL lags n <= k <= 2*n,
    the cross-terms cancel identically: C_k(a ++ b) + C_k(a ++ (-b)) = 0! -/
theorem golay_doubling_large_lag (a b : Nat -> Int) (n k : Nat) (hk1 : n <= k) (hk2 : k <= 2 * n) :
    autocorr (golayA a b n) (2 * n) k + autocorr (golayB a b n) (2 * n) k = 0 := by
  unfold autocorr
  rw [← finSumZ_add]
  rw [finSumZ_congr _ (fun _ => 0) (2 * n - k)]
  · exact finSumZ_zero _
  · intro j hj
    have hlt : j < n := by omega
    have hge : ¬ (j + k < n) := by omega
    simp only [golayA, golayB, hlt, hge, ↓reduceIte]
    rw [Int.mul_neg]
    omega

/-- Universal Theorem 2b (Golay Doubling Identity — Small Lags 1 <= k < n):
    For ALL n, ALL sequences a, b : Nat -> Int, and ALL lags k < n:
      C_k(a ++ b) + C_k(a ++ (-b)) = 2 * (C_k(a) + C_k(b))! -/
theorem golay_doubling_small_lag (a b : Nat -> Int) (n k : Nat) (hk : k < n) :
    autocorr (golayA a b n) (2 * n) k + autocorr (golayB a b n) (2 * n) k =
      2 * (autocorr a n k + autocorr b n k) := by
  unfold autocorr
  rw [← finSumZ_add]
  have hlen : 2 * n - k = (n - k) + (k + (n - k)) := by omega
  rw [hlen, finSumZ_split, finSumZ_split]
  -- Part 1: 0 <= j < n - k -> both j < n and j + k < n -> 2 * a(j) * a(j+k)
  have hp1 : finSumZ (fun j => golayA a b n j * golayA a b n (j + k) +
        golayB a b n j * golayB a b n (j + k)) (n - k) =
      2 * finSumZ (fun j => a j * a (j + k)) (n - k) := by
    have h1 : finSumZ (fun j => golayA a b n j * golayA a b n (j + k) +
          golayB a b n j * golayB a b n (j + k)) (n - k) =
        finSumZ (fun j => a j * a (j + k) + a j * a (j + k)) (n - k) := by
      apply finSumZ_congr; intro j hj
      have h1 : j < n := by omega
      have h2 : j + k < n := by omega
      simp only [golayA, golayB, h1, h2, ↓reduceIte]
    rw [h1, finSumZ_add]; omega
  -- Part 2: n - k <= j < n -> j < n and j + k >= n -> a(j)*b(...) + a(j)*(-b(...)) = 0!
  have hp2 : finSumZ (fun j => golayA a b n (n - k + j) * golayA a b n (n - k + j + k) +
        golayB a b n (n - k + j) * golayB a b n (n - k + j + k)) k = 0 := by
    rw [finSumZ_congr _ (fun _ => 0) k]
    · exact finSumZ_zero k
    · intro j hj
      have h1 : n - k + j < n := by omega
      have h2 : ¬ (n - k + j + k < n) := by omega
      simp only [golayA, golayB, h1, h2, ↓reduceIte]
      rw [Int.mul_neg]; omega
  -- Part 3: n <= j < 2*n - k -> both >= n -> b(j-n)*b(j+k-n) + (-b(j-n))*(-b(j+k-n)) = 2*b*b!
  have hp3 : finSumZ (fun j => golayA a b n (n - k + (k + j)) * golayA a b n (n - k + (k + j) + k) +
        golayB a b n (n - k + (k + j)) * golayB a b n (n - k + (k + j) + k)) (n - k) =
      2 * finSumZ (fun j => b j * b (j + k)) (n - k) := by
    have h3 : finSumZ (fun j => golayA a b n (n - k + (k + j)) * golayA a b n (n - k + (k + j) + k) +
          golayB a b n (n - k + (k + j)) * golayB a b n (n - k + (k + j) + k)) (n - k) =
        finSumZ (fun j => b j * b (j + k) + b j * b (j + k)) (n - k) := by
      apply finSumZ_congr; intro j hj
      have h1 : ¬ (n - k + (k + j) < n) := by omega
      have h2 : ¬ (n - k + (k + j) + k < n) := by omega
      simp only [golayA, golayB, h1, h2, ↓reduceIte]
      have he1 : n - k + (k + j) - n = j := by omega
      have he2 : n - k + (k + j) + k - n = j + k := by omega
      rw [he1, he2, Int.neg_mul_neg]
    rw [h3, finSumZ_add]; omega
  rw [hp1, hp2, hp3]; omega

/-- HEADLINE COROLLARY (Universal Golay Complementary Pair Doubling Theorem):
    If (a, b) is a Golay complementary pair of length n, then (a ++ b, a ++ (-b))
    is an EXACT Golay complementary pair of length 2*n for ALL n in N! -/
theorem golay_doubling_preserves_complementary (a b : Nat -> Int) (n : Nat)
    (hgol : forall k, 1 <= k -> k < n -> autocorr a n k + autocorr b n k = 0) :
    forall k, 1 <= k -> k < 2 * n ->
      autocorr (golayA a b n) (2 * n) k + autocorr (golayB a b n) (2 * n) k = 0 := by
  intro k hk1 hk2
  by_cases hlt : k < n
  · rw [golay_doubling_small_lag a b n k hlt, hgol k hk1 hlt]; rfl
  · exact golay_doubling_large_lag a b n k (by omega) (by omega)

-- ============================================================================
-- SECTION 3: ZERO-AXIOM CERTIFICATION OF ALL 7 BARKER LENGTHS & 3 GOLAY SEEDS
-- ============================================================================

def acList (xs : List Int) (k : Nat) : Int :=
  (List.range (xs.length - k)).foldl (fun acc j =>
    acc + xs.getD j 0 * xs.getD (j + k) 0) 0

def isBarker (xs : List Int) : Bool :=
  xs.all (fun c => c == 1 || c == -1) &&
  (List.range (xs.length - 1)).all (fun i =>
    let v := acList xs (i + 1)
    v == -1 || v == 0 || v == 1)

def sidelobeEnergy (xs : List Int) : Int :=
  (List.range (xs.length - 1)).foldl (fun acc i =>
    let v := acList xs (i + 1)
    acc + v * v) 0

def isGolayPair (a b : List Int) : Bool :=
  a.length == b.length &&
  a.all (fun c => c == 1 || c == -1) &&
  b.all (fun c => c == 1 || c == -1) &&
  (List.range (a.length - 1)).all (fun i =>
    acList a (i + 1) + acList b (i + 1) == 0)

def barker2  : List Int := [1, -1]
def barker3  : List Int := [1, 1, -1]
def barker4  : List Int := [1, 1, -1, 1]
def barker5  : List Int := [1, 1, 1, -1, 1]
def barker7  : List Int := [1, 1, 1, -1, -1, 1, -1]
def barker11 : List Int := [1, 1, 1, -1, -1, -1, 1, -1, -1, 1, -1]
def barker13 : List Int := [1, 1, 1, 1, 1, -1, -1, 1, 1, -1, 1, -1, 1]

def golay2A  : List Int := [1, 1]
def golay2B  : List Int := [1, -1]
def golay10A : List Int := [1, 1, -1, 1, -1, 1, -1, -1, 1, 1]
def golay10B : List Int := [1, 1, -1, 1, 1, 1, 1, 1, -1, -1]
def golay26A : List Int := [1,1,1,1,-1,1,1,-1,-1,1,-1,1,-1,1,-1,-1,1,-1,1,1,1,-1,-1,1,1,1]
def golay26B : List Int := [1,1,1,1,-1,1,1,-1,-1,1,-1,1,1,1,1,1,-1,1,-1,-1,-1,1,1,-1,-1,-1]

/-- Exact zero-axiom certification of ALL 7 Barker lengths (n = 2, 3, 4, 5, 7, 11, 13)
    and Barker-13's exact global merit-factor champion energy E = 6 (F = 169/12)! -/
theorem cert_all_7_barker_sequences :
    isBarker barker2 = true /\ isBarker barker3 = true /\
    isBarker barker4 = true /\ isBarker barker5 = true /\
    isBarker barker7 = true /\ isBarker barker11 = true /\
    isBarker barker13 = true /\ sidelobeEnergy barker13 = 6 := by
  decide

/-- Exact zero-axiom certification of ALL 3 primitive Golay complementary seeds (n = 2, 10, 26)! -/
theorem cert_all_3_primitive_golay_seeds :
    isGolayPair golay2A golay2B = true /\
    isGolayPair golay10A golay10B = true /\
    isGolayPair golay26A golay26B = true := by
  decide

-- ============================================================================
-- SECTION 4: ADVERSARIAL BROKEN-MODEL NEGATIVE CONTROLS (4 ZERO-AXIOM neg_ctrl_*)
-- ============================================================================

/-- NEG CTRL 1: Flipping index 6 of Barker-13 destroys the Barker property and raises energy > 6! -/
theorem neg_ctrl_barker13_flip_breaks :
    let bad := [1, 1, 1, 1, 1, -1, 1, 1, 1, -1, 1, -1, 1]
    isBarker bad = false /\ sidelobeEnergy bad > 6 := by
  decide

/-- NEG CTRL 2: Flipping index 4 of Golay-10 A destroys complementarity! -/
theorem neg_ctrl_golay10_flip_breaks :
    let badA := [1, 1, -1, 1, 1, 1, -1, -1, 1, 1]
    isGolayPair badA golay10B = false := by
  decide

/-- NEG CTRL 3: Flipping index 12 of Golay-26 A destroys complementarity! -/
theorem neg_ctrl_golay26_flip_breaks :
    let badA := [1,1,1,1,-1,1,1,-1,-1,1,-1,1,1,1,-1,-1,1,-1,1,1,1,-1,-1,1,1,1]
    isGolayPair badA golay26B = false := by
  decide

/-- NEG CTRL 4: On Barker-13, odd-difference lag k = 2 (n - k = 11 odd) cannot vanish (C_2 = 1 != 0)! -/
theorem neg_ctrl_odd_lag_cannot_vanish :
    acList barker13 2 = 1 /\ acList barker13 2 ≠ 0 := by
  decide

-- ============================================================================
-- AXIOM AUDIT
-- ============================================================================
#print axioms autocorr_parity_obstruction
#print axioms autocorr_odd_lag_nonzero
#print axioms golay_doubling_large_lag
#print axioms golay_doubling_small_lag
#print axioms golay_doubling_preserves_complementary
#print axioms cert_all_7_barker_sequences
#print axioms cert_all_3_primitive_golay_seeds
#print axioms neg_ctrl_barker13_flip_breaks
#print axioms neg_ctrl_golay10_flip_breaks
#print axioms neg_ctrl_golay26_flip_breaks
#print axioms neg_ctrl_odd_lag_cannot_vanish

end Wave25GolayBarkerMeritFactor
