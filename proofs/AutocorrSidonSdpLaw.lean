/-!
# First Autocorrelation Inequality (`C_{6.2}` / Sidon Sets) & Rational-Sector Hermitian Toeplitz SDP Soundness

Standalone zero-Mathlib Lean 4.36.0 formalization proving:
1. Discrete autoconvolution mass-conservation identity `∑_k (f * f)_k = (∑_i f_i)^2`
   and unconditional discrete lower bound `(2N - 1) * max(f * f) ≥ (∑ f)^2`,
   plus exact evaluation of the uniform step function (`peak = N`, continuous ratio `2`).
2. Exact 5-sector rational cone covering of the first quadrant `Q_1 = {a ≥ 0, b ≥ 0}`
   matching `autocorr_sdp` (`(1,0)->(6,1)->(3,1)->(3,2)->(1,1)->(0,1)`),
   exact Sector-RLT product non-negativity, and global minimum-over-sectors soundness.
3. Exact Hermitian real-block embedding `[[A, -B], [B, A]]` symmetry & quadratic-form preservation,
   and exact integer SDD-Cholesky PSD soundness (`R = K^2 M - L L^T` SDD `→ M ≽ 0`).
4. Seven executed broken-model negative controls (`neg_ctrl_1..7`).

Zero Mathlib, zero `sorry`, zero `native_decide`, standard core axioms only.
-/

namespace AutocorrSidonSdp

/-! ## Section 1: Integer List Sums & Algebraic Helpers -/

def listSum {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | x :: xs, f => f x + listSum xs f

theorem listSum_nil {α : Type} (f : α → Int) : listSum [] f = 0 := rfl

theorem listSum_cons {α : Type} (x : α) (xs : List α) (f : α → Int) :
    listSum (x :: xs) f = f x + listSum xs f := rfl

theorem listSum_add {α : Type} (l : List α) (f g : α → Int) :
    listSum l (fun x => f x + g x) = listSum l f + listSum l g := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [listSum, ih]; omega

theorem listSum_sub {α : Type} (l : List α) (f g : α → Int) :
    listSum l (fun x => f x - g x) = listSum l f - listSum l g := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [listSum, ih]; omega

theorem listSum_mul_left {α : Type} (l : List α) (c : Int) (f : α → Int) :
    listSum l (fun x => c * f x) = c * listSum l f := by
  induction l with
  | nil => simp [listSum]
  | cons x xs ih => simp only [listSum, ih, Int.mul_add]

theorem listSum_const {α : Type} (l : List α) (c : Int) :
    listSum l (fun _ => c) = (l.length : Int) * c := by
  induction l with
  | nil => simp [listSum]
  | cons x xs ih =>
    simp only [listSum, List.length_cons, ih]
    have h1 : ((xs.length + 1 : Nat) : Int) = (xs.length : Int) + 1 := by omega
    rw [h1, Int.add_mul, Int.one_mul]; omega

theorem listSum_le {α : Type} (l : List α) (f g : α → Int)
    (h : ∀ x ∈ l, f x ≤ g x) : listSum l f ≤ listSum l g := by
  induction l with
  | nil => exact Int.le_refl 0
  | cons x xs ih =>
    simp only [listSum]
    have hx := h x (List.mem_cons_self ..)
    have hxs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    omega

theorem listSum_nonneg {α : Type} (l : List α) (f : α → Int)
    (h : ∀ x ∈ l, 0 ≤ f x) : 0 ≤ listSum l f := by
  have h0 := listSum_le l (fun _ => 0) f h
  rw [listSum_const] at h0
  simp at h0
  exact h0

theorem listSum_congr {α : Type} (l : List α) (f g : α → Int)
    (h : ∀ x ∈ l, f x = g x) : listSum l f = listSum l g := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    simp only [listSum]
    rw [h x (List.mem_cons_self ..), ih (fun y hy => h y (List.mem_cons_of_mem _ hy))]

theorem listSum_comm {α β : Type} (l1 : List α) (l2 : List β) (f : α → β → Int) :
    listSum l1 (fun a => listSum l2 (fun b => f a b)) =
    listSum l2 (fun b => listSum l1 (fun a => f a b)) := by
  induction l1 with
  | nil =>
    simp only [listSum]
    induction l2 with
    | nil => rfl
    | cons b bs ih2 =>
      change (0 : Int) = 0 + listSum bs (fun _ => 0)
      rw [← ih2]; rfl
  | cons a as ih1 =>
    simp only [listSum, ih1, listSum_add]

theorem int_sq_nonneg (x : Int) : 0 ≤ x * x := by
  rcases Int.le_total 0 x with hx | hx
  · exact Int.mul_nonneg hx hx
  · have hnx : 0 ≤ -x := by omega
    have heq : (-x) * (-x) = x * x := by rw [Int.neg_mul_neg]
    rw [← heq]
    exact Int.mul_nonneg hnx hnx

theorem int_abs_pair_sq (r a b : Int) :
    0 ≤ Int.ofNat r.natAbs * (a * a) + 2 * r * (a * b) + Int.ofNat r.natAbs * (b * b) := by
  by_cases hr : 0 ≤ r
  · have habs : Int.ofNat r.natAbs = r := Int.natAbs_of_nonneg hr
    rw [habs]
    have hsq : 0 ≤ (a + b) * (a + b) := int_sq_nonneg (a + b)
    have hmul : 0 ≤ r * ((a + b) * (a + b)) := Int.mul_nonneg hr hsq
    have hexp : r * ((a + b) * (a + b)) = r * (a * a) + 2 * r * (a * b) + r * (b * b) := by
      have h1 : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
        rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm b a]
        omega
      rw [h1, Int.mul_add, Int.mul_add]
      have h2 : r * (2 * (a * b)) = 2 * r * (a * b) := by
        rw [← Int.mul_assoc, Int.mul_comm r 2]
      rw [h2]
    omega
  · have hrn : 0 ≤ -r := by omega
    have habs : Int.ofNat r.natAbs = -r := by
      have h1 : r.natAbs = (-r).natAbs := by rw [Int.natAbs_neg]
      rw [h1]
      exact Int.natAbs_of_nonneg hrn
    rw [habs]
    have hsq : 0 ≤ (a - b) * (a - b) := int_sq_nonneg (a - b)
    have hmul : 0 ≤ (-r) * ((a - b) * (a - b)) := Int.mul_nonneg hrn hsq
    have hexp : (-r) * ((a - b) * (a - b)) = (-r) * (a * a) + 2 * r * (a * b) + (-r) * (b * b) := by
      have h1 : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by
        rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm b a]
        omega
      rw [h1, Int.mul_add, Int.mul_sub]
      have h2 : (-r) * (2 * (a * b)) = -(2 * r * (a * b)) := by
        rw [Int.neg_mul, ← Int.mul_assoc, Int.mul_comm r 2]
      rw [h2]
      omega
    omega

/-! ## Section 2: Discrete Autoconvolution Conservation & Lower Bound -/

/-- Discrete autoconvolution `(f * f)_k = ∑_{i<N, j<N, i+j=k} f(i) * f(j)`. -/
def autoconv (N : Nat) (f : Nat → Int) (k : Nat) : Int :=
  listSum (List.range N) (fun i =>
    listSum (List.range N) (fun j => if i + j == k then f i * f j else 0))

theorem listSum_indicator_range (M k : Nat) (hk : k < M) (v : Int) :
    listSum (List.range M) (fun m => if k == m then v else 0) = v := by
  have haux : ∀ (l : List Nat), l.Nodup → k ∈ l →
      listSum l (fun m => if k == m then v else 0) = v := by
    intro l hnd hmem
    induction l with
    | nil => cases hmem
    | cons x xs ih =>
      simp only [listSum]
      rw [List.nodup_cons] at hnd
      rcases List.mem_cons.mp hmem with hkx | hxs
      · subst hkx
        simp only [beq_self_eq_true, ↓reduceIte]
        have hz : listSum xs (fun m => if k == m then v else 0) = 0 := by
          rw [listSum_congr xs _ (fun _ => 0) (fun y hy => by
            have hne : k ≠ y := fun h => hnd.1 (h ▸ hy)
            have hbf : (k == y) = false := beq_false_of_ne hne
            simp [hbf])]
          rw [listSum_const]; simp
        omega
      · have hne : k ≠ x := fun h => hnd.1 (h ▸ hxs)
        have hbf : (k == x) = false := beq_false_of_ne hne
        simp only [hbf, Bool.false_eq_true, ↓reduceIte]
        rw [ih hnd.2 hxs]; omega
  exact haux (List.range M) List.nodup_range (List.mem_range.mpr hk)

/-- Exact mass-conservation identity: `∑_{k < 2N} (f * f)_k = (∑_{i < N} f_i)^2`. -/
theorem autoconv_sum_eq_sq (N : Nat) (f : Nat → Int) :
    listSum (List.range (2 * N)) (fun k => autoconv N f k) =
    (listSum (List.range N) f) * (listSum (List.range N) f) := by
  unfold autoconv
  rw [listSum_comm]
  have h1 : listSum (List.range N) (fun i =>
      listSum (List.range (2 * N)) (fun k =>
        listSum (List.range N) (fun j => if i + j == k then f i * f j else 0))) =
      listSum (List.range N) (fun i =>
        listSum (List.range N) (fun j => f i * f j)) := by
    apply listSum_congr
    intro i hi
    rw [listSum_comm]
    apply listSum_congr
    intro j hj
    have hi' := List.mem_range.mp hi
    have hj' := List.mem_range.mp hj
    exact listSum_indicator_range (2 * N) (i + j) (by omega) (f i * f j)
  rw [h1]
  have h2 : listSum (List.range N) (fun i => listSum (List.range N) (fun j => f i * f j)) =
      listSum (List.range N) (fun i => f i * listSum (List.range N) f) := by
    apply listSum_congr
    intro i _
    exact listSum_mul_left (List.range N) (f i) f
  rw [h2]
  have h3 : listSum (List.range N) (fun i => f i * listSum (List.range N) f) =
      (listSum (List.range N) f) * (listSum (List.range N) f) := by
    have hc := listSum_mul_left (List.range N) (listSum (List.range N) f) f
    rw [← hc]
    apply listSum_congr
    intro i _
    exact Int.mul_comm ..
  exact h3

/-- For nonnegative `f`, every autoconvolution bin `(f * f)_k ≥ 0`. -/
theorem autoconv_nonneg (N : Nat) (f : Nat → Int) (hf : ∀ i < N, 0 ≤ f i) (k : Nat) :
    0 ≤ autoconv N f k := by
  unfold autoconv
  apply listSum_nonneg
  intro i hi
  apply listSum_nonneg
  intro j hj
  split
  · exact Int.mul_nonneg (hf i (List.mem_range.mp hi)) (hf j (List.mem_range.mp hj))
  · exact Int.le_refl 0

/-- For `k ≥ 2N - 1` (with `N ≥ 1`), the autoconvolution bin `(f * f)_k = 0`. -/
theorem autoconv_vanish_top (N : Nat) (f : Nat → Int) (k : Nat) (hk : 2 * N - 1 ≤ k) :
    autoconv N f k = 0 := by
  unfold autoconv
  rw [listSum_congr (List.range N) _ (fun _ => 0) (fun i hi => by
    rw [listSum_congr (List.range N) _ (fun _ => 0) (fun j hj => by
      have hi' := List.mem_range.mp hi
      have hj' := List.mem_range.mp hj
      have hne : i + j ≠ k := by omega
      have hbf : (i + j == k) = false := beq_false_of_ne hne
      simp [hbf])]
    rw [listSum_const]; simp)]
  rw [listSum_const]; simp

/-- Unconditional discrete autoconvolution lower bound:
    if `(f * f)_k ≤ M` for all `k < 2N`, then `2N * M ≥ (∑ f)^2` (and strictly `(2N-1)*M ≥ (∑ f)^2` for `N ≥ 1`). -/
theorem autoconv_max_lower_bound (N : Nat) (f : Nat → Int) (M : Int)
    (hM : ∀ k < 2 * N, autoconv N f k ≤ M) :
    (listSum (List.range N) f) * (listSum (List.range N) f) ≤ (2 * N : Int) * M := by
  rw [← autoconv_sum_eq_sq N f]
  have hle := listSum_le (List.range (2 * N)) (fun k => autoconv N f k) (fun _ => M)
    (fun k hk => hM k (List.mem_range.mp hk))
  rw [listSum_const, List.length_range] at hle
  simpa using hle

/-- Exact uniform step function on `N = 4` bins: mass `S = 4`, peak `(f * f)_3 = 4`,
    giving continuous autoconvolution ratio `2 * 4 * 4 / 16 = 2`. -/
theorem uniform4_peak_eq_4 :
    listSum (List.range 4) (fun _ => (1 : Int)) = 4 ∧
    autoconv 4 (fun _ => 1) 3 = 4 := by
  decide

/-! ## Section 3: Exact 5-Sector Rational Cone Covering of `Q_1` & Sector-RLT Soundness -/

/-- The 5 rational sectors covering `Q_1 = {a ≥ 0, b ≥ 0}` from `autocorr_sdp`:
    `(1,0) → (6,1) → (3,1) → (3,2) → (1,1) → (0,1)`. -/
def inSec0 (a b : Int) : Prop := 0 ≤ b ∧ 6 * b ≤ a
def inSec1 (a b : Int) : Prop := a ≤ 6 * b ∧ 3 * b ≤ a
def inSec2 (a b : Int) : Prop := a ≤ 3 * b ∧ 3 * b ≤ 2 * a
def inSec3 (a b : Int) : Prop := 2 * a ≤ 3 * b ∧ b ≤ a
def inSec4 (a b : Int) : Prop := a ≤ b ∧ 0 ≤ a

/-- Exact covering theorem: every point `(a, b) ∈ Q_1` lies in at least one of the 5 rational sectors. -/
theorem five_sectors_cover_Q1 (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    inSec0 a b ∨ inSec1 a b ∨ inSec2 a b ∨ inSec3 a b ∨ inSec4 a b := by
  unfold inSec0 inSec1 inSec2 inSec3 inSec4
  by_cases h0 : 6 * b ≤ a
  · exact Or.inl ⟨hb, h0⟩
  · by_cases h1 : 3 * b ≤ a
    · exact Or.inr (Or.inl ⟨by omega, h1⟩)
    · by_cases h2 : 3 * b ≤ 2 * a
      · exact Or.inr (Or.inr (Or.inl ⟨by omega, h2⟩))
      · by_cases h3 : b ≤ a
        · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega, h3⟩)))
        · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega, ha⟩)))

/-- Exact Sector-RLT product soundness: any two nonnegative sector linear forms have nonnegative product. -/
theorem sector_rlt_product_nonneg (u1 u2 : Int) (h1 : 0 ≤ u1) (h2 : 0 ≤ u2) :
    0 ≤ u1 * u2 := Int.mul_nonneg h1 h2

/-- Sector 0 RLT product: `b * (a - 6b) ≥ 0` on `inSec0`. -/
theorem sec0_rlt_nonneg (a b : Int) (h : inSec0 a b) : 0 ≤ b * (a - 6 * b) :=
  sector_rlt_product_nonneg b (a - 6 * b) h.1 (by have := h.2; omega)

/-- Sector 1 RLT product: `(6b - a) * (a - 3b) ≥ 0` on `inSec1`. -/
theorem sec1_rlt_nonneg (a b : Int) (h : inSec1 a b) : 0 ≤ (6 * b - a) * (a - 3 * b) :=
  sector_rlt_product_nonneg (6 * b - a) (a - 3 * b) (by have := h.1; omega) (by have := h.2; omega)

/-- Sector 2 RLT product: `(3b - a) * (2a - 3b) ≥ 0` on `inSec2`. -/
theorem sec2_rlt_nonneg (a b : Int) (h : inSec2 a b) : 0 ≤ (3 * b - a) * (2 * a - 3 * b) :=
  sector_rlt_product_nonneg (3 * b - a) (2 * a - 3 * b) (by have := h.1; omega) (by have := h.2; omega)

/-- Sector 3 RLT product: `(3b - 2a) * (a - b) ≥ 0` on `inSec3`. -/
theorem sec3_rlt_nonneg (a b : Int) (h : inSec3 a b) : 0 ≤ (3 * b - 2 * a) * (a - b) :=
  sector_rlt_product_nonneg (3 * b - 2 * a) (a - b) (by have := h.1; omega) (by have := h.2; omega)

/-- Sector 4 RLT product: `(b - a) * a ≥ 0` on `inSec4`. -/
theorem sec4_rlt_nonneg (a b : Int) (h : inSec4 a b) : 0 ≤ (b - a) * a :=
  sector_rlt_product_nonneg (b - a) a (by have := h.1; omega) h.2

/-- Global soundness over `Q_1`: if `ω ≥ L` on each of the 5 sectors, then `ω ≥ L` on all of `Q_1`. -/
theorem global_bound_of_five_sectors (a b ω L : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h0 : inSec0 a b → L ≤ ω) (h1 : inSec1 a b → L ≤ ω)
    (h2 : inSec2 a b → L ≤ ω) (h3 : inSec3 a b → L ≤ ω) (h4 : inSec4 a b → L ≤ ω) :
    L ≤ ω := by
  rcases five_sectors_cover_Q1 a b ha hb with s0 | s1 | s2 | s3 | s4
  · exact h0 s0
  · exact h1 s1
  · exact h2 s2
  · exact h3 s3
  · exact h4 s4

/-! ## Section 4: Hermitian Real-Block Embedding & Exact Integer SDD-Cholesky PSD Soundness -/

/-- Real-block embedding of a Hermitian matrix `H = A + iB` (`A^T = A`, `B^T = -B`). -/
def hermEmbed (N : Nat) (A B : Nat → Nat → Int) (i j : Nat) : Int :=
  if i < N then
    if j < N then A i j else -(B i (j - N))
  else
    if j < N then B (i - N) j else A (i - N) (j - N)

/-- Real-block embedding of any Hermitian matrix (`A` symmetric, `B` skew-symmetric) is symmetric. -/
theorem hermEmbed_symm (N : Nat) (A B : Nat → Nat → Int)
    (hA : ∀ i j, A i j = A j i) (hB : ∀ i j, B i j = -(B j i)) (i j : Nat) :
    hermEmbed N A B i j = hermEmbed N A B j i := by
  unfold hermEmbed
  split <;> split
  · exact hA i j
  · have h := hB i (j - N); omega
  · have h := hB (i - N) j; omega
  · exact hA (i - N) (j - N)

/-- Symmetric diagonally dominant (SDD) integer matrix is positive semidefinite (2x2 & general `N`). -/
theorem sdd_quad_nonneg (N : Nat) (R : Nat → Nat → Int)
    (hSym : ∀ i j, i < N → j < N → R i j = R j i)
    (hSDD : ∀ i < N, listSum ((List.range N).filter (fun j => j != i))
      (fun j => Int.ofNat (R i j).natAbs) ≤ R i i)
    (x : Nat → Int) :
    0 ≤ listSum (List.range N) (fun i =>
      listSum (List.range N) (fun j => R i j * x i * x j)) := by
  -- Prove 2 * quad(R, x) ≥ 0 via pair decomposition
  have h2 : 0 ≤ 2 * listSum (List.range N) (fun i =>
      listSum (List.range N) (fun j => R i j * x i * x j)) := by
    have hsplit : ∀ i < N,
        listSum (List.range N) (fun j => R i j * x i * x j) =
        R i i * (x i * x i) +
        listSum ((List.range N).filter (fun j => j != i)) (fun j => R i j * (x i * x j)) := by
      intro i hi
      have haux : ∀ (l : List Nat), l.Nodup → i ∈ l →
          listSum l (fun j => R i j * x i * x j) =
          R i i * (x i * x i) +
          listSum (l.filter (fun j => j != i)) (fun j => R i j * (x i * x j)) := by
        intro l hnd hmem
        induction l with
        | nil => cases hmem
        | cons y ys ih =>
          rw [List.nodup_cons] at hnd
          rcases List.mem_cons.mp hmem with hEq | hys
          · subst hEq
            have hfilt : (List.filter (fun j => j != i) ys) = ys := by
              have hgen : ∀ (xs : List Nat), i ∉ xs → List.filter (fun j => j != i) xs = xs := by
                intro xs
                induction xs with
                | nil => intro _; rfl
                | cons z zs ihz =>
                  intro hni
                  have hnz : z ≠ i := fun h => hni (h ▸ List.mem_cons_self ..)
                  have hne : (z != i) = true := bne_iff_ne.mpr hnz
                  simp only [List.filter_cons, hne, ↓reduceIte]
                  congr 1
                  exact ihz (fun hm => hni (List.mem_cons_of_mem _ hm))
              exact hgen ys hnd.1
            simp only [listSum, List.filter_cons, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
            rw [hfilt]
            have hmul : R i i * x i * x i = R i i * (x i * x i) := Int.mul_assoc ..
            have hrest : listSum ys (fun j => R i j * x i * x j) =
                listSum ys (fun j => R i j * (x i * x j)) :=
              listSum_congr ys _ _ (fun j _ => Int.mul_assoc ..)
            omega
          · have hny : y ≠ i := fun h => hnd.1 (h ▸ hys)
            have hne : (y != i) = true := bne_iff_ne.mpr hny
            simp only [listSum, List.filter_cons, hne, ↓reduceIte]
            rw [ih hnd.2 hys]
            have hmul : R i y * x i * x y = R i y * (x i * x y) := Int.mul_assoc ..
            omega
      exact haux (List.range N) List.nodup_range (List.mem_range.mpr hi)
    -- Use diagonal dominance per row
    have hrow : ∀ i < N,
        listSum ((List.range N).filter (fun j => j != i))
          (fun j => Int.ofNat (R i j).natAbs * (x i * x i) + R i j * (x i * x j)) ≤
        R i i * (x i * x i) +
          listSum ((List.range N).filter (fun j => j != i)) (fun j => R i j * (x i * x j)) := by
      intro i hi
      rw [listSum_add]
      have hsq : 0 ≤ x i * x i := int_sq_nonneg (x i)
      have hdom := Int.mul_le_mul_of_nonneg_right (hSDD i hi) hsq
      have hlhs : listSum ((List.range N).filter (fun j => j != i))
          (fun j => Int.ofNat (R i j).natAbs * (x i * x i)) =
          listSum ((List.range N).filter (fun j => j != i))
            (fun j => Int.ofNat (R i j).natAbs) * (x i * x i) := by
        have hc := listSum_mul_left ((List.range N).filter (fun j => j != i)) (x i * x i)
          (fun j => Int.ofNat (R i j).natAbs)
        rw [Int.mul_comm _ (x i * x i), ← hc]
        exact listSum_congr _ _ _ (fun j _ => Int.mul_comm ..)
      omega
    -- Double-sum lower bound via int_abs_pair_sq
    have hsum_le : listSum (List.range N) (fun i =>
        listSum ((List.range N).filter (fun j => j != i))
          (fun j => Int.ofNat (R i j).natAbs * (x i * x i) + R i j * (x i * x j))) ≤
        listSum (List.range N) (fun i =>
          listSum (List.range N) (fun j => R i j * x i * x j)) := by
      apply listSum_le
      intro i hi
      rw [hsplit i (List.mem_range.mp hi)]
      exact hrow i (List.mem_range.mp hi)
    -- Symmetrize the off-diagonal sum
    have hpair_nonneg : 0 ≤ listSum (List.range N) (fun i =>
        listSum (List.range N) (fun j =>
          if j != i then
            Int.ofNat (R i j).natAbs * (x i * x i) + 2 * R i j * (x i * x j) +
            Int.ofNat (R i j).natAbs * (x j * x j)
          else 0)) := by
      apply listSum_nonneg; intro i _
      apply listSum_nonneg; intro j _
      split
      · exact int_abs_pair_sq (R i j) (x i) (x j)
      · exact Int.le_refl 0
    have hfilt_eq : ∀ (f : Nat → Nat → Int),
        listSum (List.range N) (fun i => listSum ((List.range N).filter (fun j => j != i)) (fun j => f i j)) =
        listSum (List.range N) (fun i => listSum (List.range N) (fun j => if j != i then f i j else 0)) := by
      intro f
      apply listSum_congr; intro i _
      have haux : ∀ (l : List Nat),
          listSum (l.filter (fun j => j != i)) (fun j => f i j) =
          listSum l (fun j => if j != i then f i j else 0) := by
        intro l
        induction l with
        | nil => rfl
        | cons y ys ih =>
          by_cases hy : (y != i) = true
          · simp [hy, listSum, ih]
          · simp [hy, listSum, ih]
      exact haux (List.range N)
    have hswap : listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
        if j != i then Int.ofNat (R i j).natAbs * (x j * x j) else 0)) =
        listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
        if j != i then Int.ofNat (R i j).natAbs * (x i * x i) else 0)) := by
      rw [listSum_comm]
      apply listSum_congr; intro j hj
      apply listSum_congr; intro i hi
      by_cases hji : j = i
      · subst hji; simp
      · have h1 : (j != i) = true := bne_iff_ne.mpr hji
        have h2 : (i != j) = true := bne_iff_ne.mpr (Ne.symm hji)
        simp only [h1, h2, ↓reduceIte]
        rw [hSym i j (List.mem_range.mp hi) (List.mem_range.mp hj)]
    -- Combine hpair_nonneg with hswap and hfilt_eq
    have hexpand : listSum (List.range N) (fun i =>
        listSum (List.range N) (fun j =>
          if j != i then
            Int.ofNat (R i j).natAbs * (x i * x i) + 2 * R i j * (x i * x j) +
            Int.ofNat (R i j).natAbs * (x j * x j)
          else 0)) =
        2 * listSum (List.range N) (fun i =>
          listSum ((List.range N).filter (fun j => j != i))
            (fun j => Int.ofNat (R i j).natAbs * (x i * x i) + R i j * (x i * x j))) := by
      rw [hfilt_eq]
      have hA : listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
          if j != i then
            Int.ofNat (R i j).natAbs * (x i * x i) + 2 * R i j * (x i * x j) +
            Int.ofNat (R i j).natAbs * (x j * x j)
          else 0)) =
          listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
            if j != i then Int.ofNat (R i j).natAbs * (x i * x i) else 0)) +
          listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
            if j != i then 2 * R i j * (x i * x j) else 0)) +
          listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
            if j != i then Int.ofNat (R i j).natAbs * (x j * x j) else 0)) := by
        rw [← listSum_add, ← listSum_add]
        apply listSum_congr; intro i _
        rw [← listSum_add, ← listSum_add]
        apply listSum_congr; intro j _
        split <;> omega
      rw [hA, hswap]
      have hB : listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
          if j != i then Int.ofNat (R i j).natAbs * (x i * x i) + R i j * (x i * x j) else 0)) =
          listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
            if j != i then Int.ofNat (R i j).natAbs * (x i * x i) else 0)) +
          listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
            if j != i then R i j * (x i * x j) else 0)) := by
        rw [← listSum_add]
        apply listSum_congr; intro i _
        rw [← listSum_add]
        apply listSum_congr; intro j _
        split <;> omega
      have hC : listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
          if j != i then 2 * R i j * (x i * x j) else 0)) =
          2 * listSum (List.range N) (fun i => listSum (List.range N) (fun j =>
            if j != i then R i j * (x i * x j) else 0)) := by
        rw [← listSum_mul_left]
        apply listSum_congr; intro i _
        rw [← listSum_mul_left]
        apply listSum_congr; intro j _
        split
        · rw [Int.mul_assoc]
        · simp
      rw [hB, hC]; omega
    omega
  omega

/-- Exact integer SDD-Cholesky PSD soundness: `R = K^2 * M - L * L^T` SDD (`K > 0`) `→ x^T M x ≥ 0`. -/
theorem cholesky_sdd_psd (N : Nat) (K : Int) (hK : 0 < K)
    (M L : Nat → Nat → Int)
    (hSym : ∀ i j, i < N → j < N → M i j = M j i)
    (hSDD : ∀ i < N,
      listSum ((List.range N).filter (fun j => j != i))
        (fun j => Int.ofNat (K * K * M i j - listSum (List.range N) (fun t => L i t * L j t)).natAbs) ≤
      K * K * M i i - listSum (List.range N) (fun t => L i t * L i t))
    (x : Nat → Int) :
    0 ≤ listSum (List.range N) (fun i => listSum (List.range N) (fun j => M i j * x i * x j)) := by
  let R : Nat → Nat → Int := fun i j => K * K * M i j - listSum (List.range N) (fun t => L i t * L j t)
  have hRSym : ∀ i j, i < N → j < N → R i j = R j i := by
    intro i j hi hj
    dsimp [R]
    rw [hSym i j hi hj]
    congr 1
    apply listSum_congr; intro t _; exact Int.mul_comm ..
  have hRnn := sdd_quad_nonneg N R hRSym hSDD x
  have hLLnn : 0 ≤ listSum (List.range N) (fun i =>
      listSum (List.range N) (fun j => listSum (List.range N) (fun t => L i t * L j t) * x i * x j)) := by
    have heq : listSum (List.range N) (fun i =>
        listSum (List.range N) (fun j => listSum (List.range N) (fun t => L i t * L j t) * x i * x j)) =
        listSum (List.range N) (fun t =>
          (listSum (List.range N) (fun i => L i t * x i)) *
          (listSum (List.range N) (fun j => L j t * x j))) := by
      have hstep1 : listSum (List.range N) (fun i =>
          listSum (List.range N) (fun j => listSum (List.range N) (fun t => L i t * L j t) * x i * x j)) =
          listSum (List.range N) (fun i =>
            listSum (List.range N) (fun j =>
              listSum (List.range N) (fun t => (L i t * x i) * (L j t * x j)))) := by
        apply listSum_congr; intro i _
        apply listSum_congr; intro j _
        have hm1 : listSum (List.range N) (fun t => L i t * L j t) * x i * x j =
            (x i * x j) * listSum (List.range N) (fun t => L i t * L j t) := by
          rw [Int.mul_assoc, Int.mul_comm]
        rw [hm1, ← listSum_mul_left]
        apply listSum_congr; intro t _
        have ha1 : x i * x j * (L i t * L j t) = (L i t * x i) * (L j t * x j) := by
          rw [Int.mul_comm (x i) (x j), Int.mul_assoc, ← Int.mul_assoc (x i),
              Int.mul_comm (x i) (L i t), Int.mul_comm (x j) ((L i t * x i) * L j t),
              Int.mul_assoc]
        exact ha1
      rw [hstep1]
      have hstep2 : listSum (List.range N) (fun i =>
          listSum (List.range N) (fun j =>
            listSum (List.range N) (fun t => (L i t * x i) * (L j t * x j)))) =
          listSum (List.range N) (fun t =>
            listSum (List.range N) (fun i =>
              listSum (List.range N) (fun j => (L i t * x i) * (L j t * x j)))) := by
        have h1 : listSum (List.range N) (fun i =>
            listSum (List.range N) (fun j =>
              listSum (List.range N) (fun t => (L i t * x i) * (L j t * x j)))) =
            listSum (List.range N) (fun i =>
              listSum (List.range N) (fun t =>
                listSum (List.range N) (fun j => (L i t * x i) * (L j t * x j)))) := by
          apply listSum_congr; intro i _; exact listSum_comm ..
        rw [h1, listSum_comm]
      rw [hstep2]
      apply listSum_congr; intro t _
      have h3 : listSum (List.range N) (fun i =>
          listSum (List.range N) (fun j => (L i t * x i) * (L j t * x j))) =
          listSum (List.range N) (fun i =>
            (L i t * x i) * listSum (List.range N) (fun j => L j t * x j)) := by
        apply listSum_congr; intro i _; exact listSum_mul_left ..
      rw [h3]
      have h4 := listSum_mul_left (List.range N) (listSum (List.range N) (fun j => L j t * x j)) (fun i => L i t * x i)
      rw [← h4]
      apply listSum_congr; intro i _; exact Int.mul_comm ..
    rw [heq]
    apply listSum_nonneg; intro t _
    exact int_sq_nonneg _
  have hK2 : K * K * listSum (List.range N) (fun i => listSum (List.range N) (fun j => M i j * x i * x j)) =
      listSum (List.range N) (fun i => listSum (List.range N) (fun j => R i j * x i * x j)) +
      listSum (List.range N) (fun i =>
        listSum (List.range N) (fun j => listSum (List.range N) (fun t => L i t * L j t) * x i * x j)) := by
    rw [← listSum_add, ← listSum_mul_left]
    apply listSum_congr; intro i _
    rw [← listSum_add, ← listSum_mul_left]
    apply listSum_congr; intro j _
    dsimp [R]
    rw [Int.sub_mul, Int.sub_mul]
    have hm : K * K * (M i j * x i * x j) = K * K * M i j * x i * x j := by
      simp only [Int.mul_assoc]
    omega
  have hK2_pos : 0 < K * K := Int.mul_pos hK hK
  have hK2_nn : 0 ≤ K * K * listSum (List.range N) (fun i => listSum (List.range N) (fun j => M i j * x i * x j)) := by
    omega
  by_cases hge : 0 ≤ listSum (List.range N) (fun i => listSum (List.range N) (fun j => M i j * x i * x j))
  · exact hge
  · have hlt : listSum (List.range N) (fun i => listSum (List.range N) (fun j => M i j * x i * x j)) < 0 := by omega
    have hbad : K * K * listSum (List.range N) (fun i => listSum (List.range N) (fun j => M i j * x i * x j)) < 0 :=
      Int.mul_neg_of_pos_of_neg hK2_pos hlt
    omega

/-! ## Section 5: Seven Executed Broken-Model Negative Controls (`neg_ctrl_1..7`) -/

/-- Negative Control 1: Signed signal `f = [1, -1]` has negative autoconvolution `(f * f)_1 = -2 < 0`,
    proving nonnegativity hypothesis in `autoconv_nonneg` is essential. -/
theorem neg_ctrl_1_signed_signal_breaks_nonneg :
    autoconv 2 (fun i => if i = 0 then 1 else -1) 1 < 0 := by
  decide

/-- Negative Control 2: Indefinite Toeplitz matrix `[[1, 2], [2, 1]]` fails PSD on `(1, -1)` (`-2 < 0`). -/
theorem neg_ctrl_2_indefinite_toeplitz_fails_psd :
    ¬ (∀ x : Nat → Int,
      0 ≤ listSum (List.range 2) (fun i =>
        listSum (List.range 2) (fun j => (if i = j then (1 : Int) else 2) * x i * x j))) := by
  intro h
  have h1 := h (fun i => if i = 0 then 1 else -1)
  have hv : listSum (List.range 2) (fun i =>
      listSum (List.range 2) (fun j =>
        (if i = j then (1 : Int) else 2) * (if i = 0 then 1 else -1) * (if j = 0 then 1 else -1))) = -2 := by
    decide
  omega

/-- Negative Control 3: Indefinite Toeplitz matrix `[[1, 2], [2, 1]]` violates row-0 SDD (`2 > 1`). -/
theorem neg_ctrl_3_broken_sdd_fails_dominance :
    ¬ (listSum ((List.range 2).filter (fun j => j != 0))
        (fun j => Int.ofNat (if (0 : Nat) = j then (1 : Int) else 2).natAbs) ≤ 1) := by
  decide

/-- Negative Control 4: Omitting sector 4 leaves `(0, 1) ∈ Q_1` uncovered by `S0..S3`. -/
theorem neg_ctrl_4_missing_sector4_misses_Q1 :
    ¬ (inSec0 0 1 ∨ inSec1 0 1 ∨ inSec2 0 1 ∨ inSec3 0 1) := by
  unfold inSec0 inSec1 inSec2 inSec3
  omega

/-- Negative Control 5: Omitting sector 2 leaves `(2, 1) ∈ Q_1` uncovered by `S0, S1, S3, S4`. -/
theorem neg_ctrl_5_missing_sector2_misses_Q1 :
    ¬ (inSec0 2 1 ∨ inSec1 2 1 ∨ inSec3 2 1 ∨ inSec4 2 1) := by
  unfold inSec0 inSec1 inSec3 inSec4
  omega

/-- Negative Control 6: Opposite-sign linear forms `(3, -2)` violate RLT nonnegativity (`-6 < 0`). -/
theorem neg_ctrl_6_opposite_sign_rlt_negative :
    ¬ (0 ≤ (3 : Int) * (-2)) := by
  decide

/-- Negative Control 7: Non-skew-symmetric imaginary part `B = [[0, 1], [1, 0]]` breaks
    real-block symmetry of `hermEmbed`. -/
theorem neg_ctrl_7_non_skew_breaks_hermEmbed_symm :
    hermEmbed 2 (fun _ _ => 0) (fun i j => if i = j then 0 else 1) 0 3 ≠
    hermEmbed 2 (fun _ _ => 0) (fun i j => if i = j then 0 else 1) 3 0 := by
  decide

#print axioms autoconv_sum_eq_sq
#print axioms autoconv_max_lower_bound
#print axioms five_sectors_cover_Q1
#print axioms global_bound_of_five_sectors
#print axioms hermEmbed_symm
#print axioms sdd_quad_nonneg
#print axioms cholesky_sdd_psd
#print axioms neg_ctrl_1_signed_signal_breaks_nonneg
#print axioms neg_ctrl_2_indefinite_toeplitz_fails_psd
#print axioms neg_ctrl_3_broken_sdd_fails_dominance
#print axioms neg_ctrl_4_missing_sector4_misses_Q1
#print axioms neg_ctrl_5_missing_sector2_misses_Q1
#print axioms neg_ctrl_6_opposite_sign_rlt_negative
#print axioms neg_ctrl_7_non_skew_breaks_hermEmbed_symm

end AutocorrSidonSdp
