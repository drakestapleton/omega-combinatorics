/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
Cat0Solution.lean -- Formal Lean 4.33.1 + Rust nanoda proofs for Paper #75 (vpvnp_cat0_contraction),
extending Anthropic's `VP ≠ VNP Over Every Field` (commit db8472ee):
  1. Sharp μ = 3 Negative-Type Collapse (`AllPricesNegativeType3 K → Paper.Contracting K` + 2^(c (log m)^2 / log log m))
     via 4-line analytic row-span counting of the rank-2 character χ₂(A) = (-1)^{A₀₀ + A₁₁} on Mat₃(F₂)
  2. R-Tree / 0-Hyperbolic / Rank-1 Bruhat-Tits Collapse at μ = 3 (`AllPricesTree3 K → Contracting K` + upgrade)
  3. Genuine Geometric CAT(-κ) Collapse at μ = 3 (`AllPricesCatNegKappa3 K → Contracting K` + upgrade, per-price κ > 0)
  4. Constructive Timan-Vestfrid / Lemin Finite Ultrametric Hilbert Embedding (`finite_ultrametric_embeds_euclidean`)
  5. Constructive μ = 2, s = √(3/2) Ultrametric Contraction & Upgrade (`ultrametric2_contracts_and_upgrades`)
  6. Constructive P + N Star-Tree Contraction at μ = 2, s = √(3/2) & Upgrade (`starTree2_contracts_and_upgrades`)
  7. Two Formal Broken-Model Negative Controls (`neg_ctrl_rank_mt3_violates_negType`, `neg_ctrl_two_hub_tree_beats_3_2`)

Zero sorry, zero native_decide, standard core axioms [propext, Quot.sound, Classical.choice] only.
-/
import Mathlib
import Statement
import Paper.Alternative
import Paper.Approximate
import Paper.HcGrid

open MvPolynomial Finset Nc.Flag Nc.Price

universe u

namespace Cat0Solution

/-! ### Exact matching public definitions (identical to Cat0Challenge.lean) -/

def IsNegativeType {V : Type*} [Fintype V] (w : V → V → ℝ) : Prop :=
  ∀ x : V → ℝ, (∑ v : V, x v) = 0 → ∑ a : V, ∑ b : V, x a * x b * w a b ≤ 0

def IsZeroHyperbolic {V : Type*} (w : V → V → ℝ) : Prop :=
  ∀ a b c d : V, w a b + w c d ≤ max (w a c + w b d) (w a d + w b c)

def IsUltrametric {V : Type*} (w : V → V → ℝ) : Prop :=
  (∀ a, w a a = 0) ∧ (∀ a b, 0 ≤ w a b) ∧ (∀ a b, w a b = w b a) ∧
  (∀ a b c, w a c ≤ max (w a b) (w b c))

def IsStarTreeMetric {V : Type*} [DecidableEq V] (w : V → V → ℝ) : Prop :=
  ∃ f : V → ℝ, (∀ v, 0 ≤ f v) ∧ ∀ a b, w a b = if a = b then 0 else f a + f b

def IsCatNegKappa {V : Type*} (w : V → V → ℝ) : Prop :=
  ∃ (κ : ℝ) (Y : Type) (_ : MetricSpace Y) (φ : V → Y),
    0 < κ ∧ (∀ a b, w a b = dist (φ a) (φ b)) ∧
    ∀ x y : Y, ∃ m : Y, dist x m = dist x y / 2 ∧ dist m y = dist x y / 2 ∧
      ∀ z : Y, Real.cosh (√κ * dist z m) * Real.cosh (√κ * (dist x y / 2)) ≤
        (Real.cosh (√κ * dist z x) + Real.cosh (√κ * dist z y)) / 2

def AllPricesNegativeType3 (K : Type) [Field K] : Prop :=
  ∀ w : Nc.Flag.Mt 3 → Nc.Flag.Mt 3 → ℝ, Nc.Price.IsPrice K w → IsNegativeType w

def AllPricesTree3 (K : Type) [Field K] : Prop :=
  ∀ w : Nc.Flag.Mt 3 → Nc.Flag.Mt 3 → ℝ, Nc.Price.IsPrice K w → IsZeroHyperbolic w

def AllPricesCatNegKappa3 (K : Type) [Field K] : Prop :=
  ∀ w : Nc.Flag.Mt 3 → Nc.Flag.Mt 3 → ℝ, Nc.Price.IsPrice K w → IsCatNegKappa w

def AllPricesUltrametric2 (K : Type) [Field K] : Prop :=
  ∀ w : Nc.Flag.Mt 2 → Nc.Flag.Mt 2 → ℝ, Nc.Price.IsPrice K w → IsUltrametric w

def AllPricesStarTree2 (K : Type) [Field K] : Prop :=
  ∀ w : Nc.Flag.Mt 2 → Nc.Flag.Mt 2 → ℝ, Nc.Price.IsPrice K w → IsStarTreeMetric w

/-! ### Shared Helper: `Paper.Contracting K` → `2^(c (log_2 m)^2 / log_2 log_2 m)` Upgrade -/

private theorem contracting_to_approx_upgrade {K : Type} [Field K] (hCon : Paper.Contracting K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := by
  refine ⟨hCon, ?_⟩
  obtain ⟨c, hc, m₀, hrate⟩ := Paper.contracting_approx_rate hCon (Paper.gridComplete_hc K)
  exact ⟨c, hc, m₀, fun m hm s hs => hrate m hm s hs⟩

private theorem rank_price_mt3_of_not_contracting {K : Type} [Field K] (hK : ¬ Paper.Contracting K) :
    ∃ w : Mt 3 → Mt 3 → ℝ, IsPrice K w ∧ ∀ a b : Mt 3, w a b = √(((a - b).rank : ℕ) : ℝ) := by
  obtain ⟨w, hw, hsq⟩ := Paper.thm_alt_rank_price hK (by omega : 3 ≤ 3)
  refine ⟨w, hw, fun a b => ?_⟩
  have h1 : w a b ^ 2 = (√(((a - b).rank : ℕ) : ℝ)) ^ 2 := by
    rw [hsq a b, Real.sq_sqrt (Nat.cast_nonneg _)]
  exact (pow_left_inj₀ (hw.nonneg a b) (Real.sqrt_nonneg _) two_ne_zero).1 h1

/-! ### Pillar 1 & 2: Sharp `μ = 3` Negative-Type Collapse via Analytic Row-Span Counting -/

private def chi2Mt3 (W : Mt 3) : ℝ :=
  if W 0 0 + W 1 1 = 0 then 1 else -1

private theorem f2_add_self (x : F2) : x + x = 0 := by
  fin_cases x <;> decide

private theorem f2_sub_eq_add (x y : F2) : x - y = x + y := by
  fin_cases x <;> fin_cases y <;> decide

private theorem mt_sub_eq_add {μ : ℕ} (A B : Mt μ) : A - B = A + B := by
  ext i j; exact f2_sub_eq_add (A i j) (B i j)

private theorem mt_add_self {μ : ℕ} (A : Mt μ) : A + A = 0 := by
  ext i j; exact f2_add_self (A i j)

private theorem chi2_bit_mul (a0 a1 w0 w1 : F2) :
    (if a0 + w0 + (a1 + w1) = 0 then (1 : ℝ) else -1) =
      (if a0 + a1 = 0 then (1 : ℝ) else -1) * (if w0 + w1 = 0 then (1 : ℝ) else -1) := by
  have hz : (if a0 + w0 + (a1 + w1) = 0 then (1 : ℤ) else -1) =
      (if a0 + a1 = 0 then (1 : ℤ) else -1) * (if w0 + w1 = 0 then (1 : ℤ) else -1) := by
    revert a0 a1 w0 w1; decide
  have hr := congrArg (Int.cast (R := ℝ)) hz
  simpa [apply_ite (Int.cast (R := ℝ))] using hr

private theorem f2_smul_cases {n : ℕ} (c : F2) (v : Fin n → F2) :
    c • v = 0 ∨ c • v = v := by
  fin_cases c
  · left; exact zero_smul F2 v
  · right; exact one_smul F2 v

private theorem chi2Mt3_add (A W : Mt 3) : chi2Mt3 (A + W) = chi2Mt3 A * chi2Mt3 W := by
  unfold chi2Mt3
  simp only [Matrix.add_apply]
  exact chi2_bit_mul (A 0 0) (A 1 1) (W 0 0) (W 1 1)

private theorem chi2Mt3_sq (A : Mt 3) : chi2Mt3 A * chi2Mt3 A = 1 := by
  unfold chi2Mt3; split_ifs <;> norm_num

private theorem sum_chi2Mt3_eq_zero : ∑ A : Mt 3, chi2Mt3 A = 0 := by
  let E : Mt 3 := dg ({0} : Finset (Fin 3))
  have hE : chi2Mt3 E = -1 := by
    unfold chi2Mt3 E dg
    simp
  have hinv : ∑ A : Mt 3, chi2Mt3 A = ∑ A : Mt 3, chi2Mt3 (A + E) :=
    (Equiv.sum_comp (Equiv.addRight E) chi2Mt3).symm
  have hneg : ∑ A : Mt 3, chi2Mt3 (A + E) = - ∑ A : Mt 3, chi2Mt3 A := by
    simp only [chi2Mt3_add, hE, mul_neg, mul_one, sum_neg_distrib]
  linarith

private abbrev Vec3 := Fin 3 → F2

private def mkMat3 (r0 r1 r2 : Vec3) : Mt 3 :=
  Matrix.of ![r0, r1, r2]

private def mt3RowEquiv : Vec3 × Vec3 × Vec3 ≃ Mt 3 where
  toFun p := mkMat3 p.1 p.2.1 p.2.2
  invFun W := (W 0, W 1, W 2)
  left_inv := by rintro ⟨r0, r1, r2⟩; rfl
  right_inv W := by
    ext i j
    fin_cases i <;> rfl

private theorem rank_mkMat3_eq (r0 r1 r2 : Vec3) :
    (mkMat3 r0 r1 r2).rank =
      if r0 = 0 ∧ r1 = 0 then (if r2 = 0 then 0 else 1)
      else if r0 = 0 then (if r2 = 0 ∨ r2 = r1 then 1 else 2)
      else if r1 = 0 ∨ r1 = r0 then (if r2 = 0 ∨ r2 = r0 then 1 else 2)
      else (if r2 = 0 ∨ r2 = r0 ∨ r2 = r1 ∨ r2 = r0 + r1 then 2 else 3) := by
  classical
  have hrow : rowSpace (mkMat3 r0 r1 r2) = Submodule.span F2 ({r0, r1, r2} : Set Vec3) := by
    unfold rowSpace
    congr 1
    ext v
    simp only [Set.mem_range, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨i, rfl⟩
      fin_cases i
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
    · rintro (rfl | rfl | rfl)
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
      · exact ⟨2, rfl⟩
  rw [← Nc.Flag.finrank_rowSpace, hrow]
  have hcard_finrank : ∀ S : Submodule F2 Vec3, Fintype.card S = 2 ^ Module.finrank F2 S := by
    intro S
    have h := Module.card_eq_pow_finrank (K := F2) (V := S)
    simpa [ZMod.card] using h
  have mem_span2 : ∀ (a b x : Vec3),
      x ∈ Submodule.span F2 ({a, b} : Set Vec3) ↔ x = 0 ∨ x = a ∨ x = b ∨ x = a + b := by
    intro a b x
    rw [Submodule.mem_span_pair]
    constructor
    · rintro ⟨c, d, rfl⟩
      rcases f2_smul_cases c a with hc | hc <;> rcases f2_smul_cases d b with hd | hd <;>
        rw [hc, hd] <;> simp
    · rintro (rfl | rfl | rfl | rfl)
      · exact ⟨0, 0, by simp⟩
      · exact ⟨1, 0, by simp⟩
      · exact ⟨0, 1, by simp⟩
      · exact ⟨1, 1, by simp⟩
  have mem_span3 : ∀ (a b c x : Vec3),
      x ∈ Submodule.span F2 ({a, b, c} : Set Vec3) ↔
        x ∈ Submodule.span F2 ({a, b} : Set Vec3) ∨ x + c ∈ Submodule.span F2 ({a, b} : Set Vec3) := by
    intro a b c x
    have hset : ({a, b, c} : Set Vec3) = insert c {a, b} := by ext z; simp; tauto
    rw [hset, Submodule.mem_span_insert]
    constructor
    · rintro ⟨k, y, hy, rfl⟩
      rcases f2_smul_cases k c with hk | hk
      · left; rw [hk, zero_add]; exact hy
      · right
        rw [hk]
        have hadd : c + y + c = y := by
          ext i; simp only [Pi.add_apply]
          have := f2_add_self (c i)
          linear_combination this
        rw [hadd]; exact hy
    · rintro (hx | hxc)
      · exact ⟨0, x, hx, by simp⟩
      · refine ⟨1, x + c, hxc, ?_⟩
        rw [one_smul]
        ext i; simp only [Pi.add_apply]
        have := f2_add_self (c i)
        linear_combination -this
  have finrank_of_card : ∀ (S : Submodule F2 Vec3) (k : ℕ), Fintype.card S = 2 ^ k → Module.finrank F2 S = k := by
    intro S k hk
    have h := hcard_finrank S
    rw [hk] at h
    exact Nat.pow_right_injective (by decide : 1 < 2) h.symm
  have card_sub_eq : ∀ (S : Submodule F2 Vec3) (T : Finset Vec3),
      (∀ x, x ∈ S ↔ x ∈ T) → Fintype.card S = T.card := by
    intro S T hT
    rw [Fintype.card_subtype]
    congr 1; ext x; simp [hT]
  split_ifs with h00 h00r2 h0 h0r2 h1 h1r2 h2r2
  · apply finrank_of_card _ 0
    refine (card_sub_eq _ {0} fun x => ?_).trans (by norm_num)
    rw [h00.1, h00.2, h00r2]
    simp
  · apply finrank_of_card _ 1
    refine (card_sub_eq _ {0, r2} fun x => ?_).trans (by rw [card_pair (Ne.symm h00r2)]; norm_num)
    rw [h00.1, h00.2]
    have hr22 : r2 + r2 = 0 := funext fun i => f2_add_self (r2 i)
    simp only [mem_span3, mem_span2, add_zero, or_self, mem_insert, mem_singleton]
    constructor
    · rintro (rfl | h); exact Or.inl rfl; right
      have : x + r2 + r2 = 0 + r2 := congrArg (· + r2) h
      simpa [add_assoc, hr22] using this
    · rintro (rfl | hx); exact Or.inl rfl; right; rw [hx]; exact hr22
  · have hr1 : r1 ≠ 0 := fun h => h00 ⟨h0, h⟩
    have hr11 : r1 + r1 = 0 := funext fun i => f2_add_self (r1 i)
    apply finrank_of_card _ 1
    refine (card_sub_eq _ {0, r1} fun x => ?_).trans (by rw [card_pair (Ne.symm hr1)]; norm_num)
    rw [h0]
    simp only [mem_span3, mem_span2, zero_add, mem_insert, mem_singleton]
    rcases h0r2 with hr2 | hr2
    · rw [hr2]; simp [add_zero]
    · rw [hr2]
      constructor
      · rintro ((rfl | rfl | rfl | rfl) | (h | h | h | h)) <;> try tauto
        · right; have := congrArg (· + r1) h; simpa [add_assoc, hr11] using this
        · right; have := congrArg (· + r1) h; simpa [add_assoc, hr11] using this
        · left; have := congrArg (· + r1) h; simpa [add_assoc, hr11] using this
        · left; have := congrArg (· + r1) h; simpa [add_assoc, hr11] using this
      · intro hx; left; rcases hx with rfl | rfl <;> tauto
  · have hr1 : r1 ≠ 0 := fun h => h00 ⟨h0, h⟩
    push Not at h0r2
    have h4 : ({0, r1, r2, r1 + r2} : Finset Vec3).card = 4 := by
      have hne1 : (0 : Vec3) ≠ r1 := hr1.symm
      have hne2 : (0 : Vec3) ≠ r2 := h0r2.1.symm
      have hne3 : (0 : Vec3) ≠ r1 + r2 := by
        intro h; apply h0r2.2
        have := congrArg (· + r1) h.symm
        simpa [add_comm r1 r2, add_assoc, show r1 + r1 = 0 from funext fun i => f2_add_self (r1 i)] using this
      have hne4 : r1 ≠ r2 := Ne.symm h0r2.2
      have hne5 : r1 ≠ r1 + r2 := by
        intro h; apply h0r2.1
        have := congrArg (r1 + ·) h.symm
        simpa [← add_assoc, show r1 + r1 = 0 from funext fun i => f2_add_self (r1 i)] using this
      have hne6 : r2 ≠ r1 + r2 := by
        intro h; apply hr1
        have := congrArg (· + r2) h.symm
        simpa [add_assoc, show r2 + r2 = 0 from funext fun i => f2_add_self (r2 i)] using this
      rw [card_insert_of_notMem, card_insert_of_notMem, card_insert_of_notMem, card_singleton]
      · simp [hne6]
      · simp [hne4, hne5]
      · simp [hne1, hne2, hne3]
    apply finrank_of_card _ 2
    refine (card_sub_eq _ {0, r1, r2, r1 + r2} fun x => ?_).trans h4
    rw [h0]
    simp only [mem_span3, mem_span2, zero_add, mem_insert, mem_singleton]
    have hr22 : r2 + r2 = 0 := funext fun i => f2_add_self (r2 i)
    constructor
    · rintro ((rfl | rfl | rfl | rfl) | (h | h | h | h))
      · exact Or.inl rfl
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inl rfl)
      · right; right; left; have := congrArg (· + r2) h; simpa [add_assoc, hr22] using this
      · right; right; left; have := congrArg (· + r2) h; simpa [add_assoc, hr22] using this
      · right; right; right; have := congrArg (· + r2) h; simpa [add_assoc, hr22] using this
      · right; right; right; have := congrArg (· + r2) h; simpa [add_assoc, hr22] using this
    · rintro (rfl | rfl | rfl | rfl)
      · exact Or.inl (Or.inl rfl)
      · exact Or.inl (Or.inr (Or.inr (Or.inl rfl)))
      · exact Or.inr (Or.inl hr22)
      · exact Or.inr (Or.inr (Or.inr (Or.inl (by rw [add_assoc, hr22, add_zero]))))
  · apply finrank_of_card _ 1
    refine (card_sub_eq _ {0, r0} fun x => ?_).trans (by rw [card_pair (Ne.symm h0)]; norm_num)
    have hr00 : r0 + r0 = 0 := funext fun i => f2_add_self (r0 i)
    simp only [mem_span3, mem_span2, mem_insert, mem_singleton]
    have hsp : ∀ y : Vec3, (y = 0 ∨ y = r0 ∨ y = r1 ∨ y = r0 + r1) ↔ (y = 0 ∨ y = r0) := by
      intro y; rcases h1 with hr1 | hr1
      · rw [hr1]; simp; tauto
      · rw [hr1, hr00]; simp; tauto
    simp only [hsp]
    rcases h1r2 with hr2 | hr2
    · rw [hr2]; simp [add_zero]
    · rw [hr2]
      constructor
      · rintro ((rfl | rfl) | (h | h))
        · exact Or.inl rfl
        · exact Or.inr rfl
        · right; have := congrArg (· + r0) h; simpa [add_assoc, hr00] using this
        · left; have := congrArg (· + r0) h; simpa [add_assoc, hr00] using this
      · intro hx; exact Or.inl hx
  · push Not at h1r2
    have hr00 : r0 + r0 = 0 := funext fun i => f2_add_self (r0 i)
    have hr22 : r2 + r2 = 0 := funext fun i => f2_add_self (r2 i)
    have h4 : ({0, r0, r2, r0 + r2} : Finset Vec3).card = 4 := by
      have hne1 : (0 : Vec3) ≠ r0 := Ne.symm h0
      have hne2 : (0 : Vec3) ≠ r2 := h1r2.1.symm
      have hne3 : (0 : Vec3) ≠ r0 + r2 := by
        intro h; apply h1r2.2
        have := congrArg (· + r0) h.symm
        simpa [add_comm r0 r2, add_assoc, hr00] using this
      have hne4 : r0 ≠ r2 := Ne.symm h1r2.2
      have hne5 : r0 ≠ r0 + r2 := by
        intro h; apply h1r2.1
        have := congrArg (r0 + ·) h.symm
        simpa [← add_assoc, hr00] using this
      have hne6 : r2 ≠ r0 + r2 := by
        intro h; apply h0
        have := congrArg (· + r2) h.symm
        simpa [add_assoc, hr22] using this
      rw [card_insert_of_notMem, card_insert_of_notMem, card_insert_of_notMem, card_singleton]
      · simp [hne6]
      · simp [hne4, hne5]
      · simp [hne1, hne2, hne3]
    apply finrank_of_card _ 2
    refine (card_sub_eq _ {0, r0, r2, r0 + r2} fun x => ?_).trans h4
    simp only [mem_span3, mem_span2, mem_insert, mem_singleton]
    have hsp : ∀ y : Vec3, (y = 0 ∨ y = r0 ∨ y = r1 ∨ y = r0 + r1) ↔ (y = 0 ∨ y = r0) := by
      intro y; rcases h1 with rfl | rfl <;> simp [hr00] <;> tauto
    simp only [hsp]
    constructor
    · rintro ((rfl | rfl) | (h | h))
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · right; right; left; have := congrArg (· + r2) h; simpa [add_assoc, hr22] using this
      · right; right; right; have := congrArg (· + r2) h; simpa [add_assoc, hr22] using this
    · rintro (rfl | rfl | rfl | rfl)
      · exact Or.inl (Or.inl rfl)
      · exact Or.inl (Or.inr rfl)
      · exact Or.inr (Or.inl hr22)
      · exact Or.inr (Or.inr (by rw [add_assoc, hr22, add_zero]))
  · push Not at h1
    have hr00 : r0 + r0 = 0 := funext fun i => f2_add_self (r0 i)
    have hr11 : r1 + r1 = 0 := funext fun i => f2_add_self (r1 i)
    have h4 : ({0, r0, r1, r0 + r1} : Finset Vec3).card = 4 := by
      have hne1 : (0 : Vec3) ≠ r0 := Ne.symm h0
      have hne2 : (0 : Vec3) ≠ r1 := h1.1.symm
      have hne3 : (0 : Vec3) ≠ r0 + r1 := by
        intro h; apply h1.2
        have := congrArg (· + r0) h.symm
        simpa [add_comm r0 r1, add_assoc, hr00] using this
      have hne4 : r0 ≠ r1 := Ne.symm h1.2
      have hne5 : r0 ≠ r0 + r1 := by
        intro h; apply h1.1
        have := congrArg (r0 + ·) h.symm
        simpa [← add_assoc, hr00] using this
      have hne6 : r1 ≠ r0 + r1 := by
        intro h; apply h0
        have := congrArg (· + r1) h.symm
        simpa [add_assoc, hr11] using this
      rw [card_insert_of_notMem, card_insert_of_notMem, card_insert_of_notMem, card_singleton]
      · simp [hne6]
      · simp [hne4, hne5]
      · simp [hne1, hne2, hne3]
    apply finrank_of_card _ 2
    refine (card_sub_eq _ {0, r0, r1, r0 + r1} fun x => ?_).trans h4
    have hS : Submodule.span F2 ({r0, r1, r2} : Set Vec3) = Submodule.span F2 ({r0, r1} : Set Vec3) := by
      apply le_antisymm
      · rw [Submodule.span_le]
        rintro v (rfl | rfl | rfl)
        · exact Submodule.subset_span (by simp)
        · exact Submodule.subset_span (by simp)
        · change v ∈ Submodule.span F2 ({r0, r1} : Set Vec3)
          rw [mem_span2]; exact h2r2
      · exact Submodule.span_mono (by intro v hv; simp at hv ⊢; tauto)
    rw [hS, mem_span2 r0 r1 x]; simp
  · push Not at h1 h2r2
    have hcardS : Fintype.card (Submodule.span F2 ({r0, r1} : Set Vec3)) = 4 := by
      have hr00 : r0 + r0 = 0 := funext fun i => f2_add_self (r0 i)
      have hr11 : r1 + r1 = 0 := funext fun i => f2_add_self (r1 i)
      have h4 : ({0, r0, r1, r0 + r1} : Finset Vec3).card = 4 := by
        have hne1 : (0 : Vec3) ≠ r0 := Ne.symm h0
        have hne2 : (0 : Vec3) ≠ r1 := h1.1.symm
        have hne3 : (0 : Vec3) ≠ r0 + r1 := by
          intro h; apply h1.2
          have := congrArg (· + r0) h.symm
          simpa [add_comm r0 r1, add_assoc, hr00] using this
        have hne4 : r0 ≠ r1 := Ne.symm h1.2
        have hne5 : r0 ≠ r0 + r1 := by
          intro h; apply h1.1
          have := congrArg (r0 + ·) h.symm
          simpa [← add_assoc, hr00] using this
        have hne6 : r1 ≠ r0 + r1 := by
          intro h; apply h0
          have := congrArg (· + r1) h.symm
          simpa [add_assoc, hr11] using this
        rw [card_insert_of_notMem, card_insert_of_notMem, card_insert_of_notMem, card_singleton]
        · simp [hne6]
        · simp [hne4, hne5]
        · simp [hne1, hne2, hne3]
      exact (card_sub_eq _ {0, r0, r1, r0 + r1} fun x => by rw [mem_span2 r0 r1 x]; simp).trans h4
    have hfinS : Module.finrank F2 (Submodule.span F2 ({r0, r1} : Set Vec3)) = 2 :=
      finrank_of_card _ 2 hcardS
    have hlt : Module.finrank F2 (Submodule.span F2 ({r0, r1} : Set Vec3)) <
        Module.finrank F2 (Submodule.span F2 ({r0, r1, r2} : Set Vec3)) := by
      apply Submodule.finrank_lt_finrank_of_lt
      refine lt_of_le_of_ne (Submodule.span_mono (by intro v hv; simp at hv ⊢; tauto)) ?_
      intro heq
      have hr2mem : r2 ∈ Submodule.span F2 ({r0, r1} : Set Vec3) := by
        rw [heq]; exact Submodule.subset_span (by simp)
      rw [mem_span2] at hr2mem
      tauto
    have hle : Module.finrank F2 (Submodule.span F2 ({r0, r1, r2} : Set Vec3)) ≤ 3 := by
      calc Module.finrank F2 (Submodule.span F2 ({r0, r1, r2} : Set Vec3))
          ≤ Module.finrank F2 Vec3 := Submodule.finrank_le _
        _ = 3 := by rw [Module.finrank_pi, Fintype.card_fin]
    have hge : 3 ≤ Module.finrank F2 (Submodule.span F2 ({r0, r1, r2} : Set Vec3)) := by
      rw [hfinS] at hlt; exact hlt
    exact le_antisymm hle hge

private theorem sum_r2_of_pair (r0 r1 : Vec3) :
    ∑ r2 : Vec3, √(((mkMat3 r0 r1 r2).rank : ℕ) : ℝ) =
      if r0 = 0 ∧ r1 = 0 then (7 : ℝ)
      else if r0 = 0 ∨ r1 = 0 ∨ r1 = r0 then (2 : ℝ) + 6 * √2
      else (4 : ℝ) * √2 + 4 * √3 := by
  have hcardV : Fintype.card Vec3 = 8 := by simp [Vec3, ZMod.card]
  have hcard_univ : (univ : Finset Vec3).card = 8 := by rw [card_univ, hcardV]
  have hsum_ite : ∀ (S : Finset Vec3) (a b : ℝ),
      (∑ r2 : Vec3, if r2 ∈ S then a else b) = (S.card : ℝ) * a + ((8 - S.card : ℕ) : ℝ) * b := by
    intro S a b
    rw [Finset.sum_ite, Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
    have h1 : (univ.filter fun r2 : Vec3 => r2 ∈ S) = S := by ext x; simp
    have h2 : (univ.filter fun r2 : Vec3 => r2 ∉ S) = univ \ S := by ext x; simp
    rw [h1, h2, Finset.card_sdiff_of_subset (subset_univ S), hcard_univ]
  have hterm : ∀ r2 : Vec3, √(((mkMat3 r0 r1 r2).rank : ℕ) : ℝ) =
      if r0 = 0 ∧ r1 = 0 then (if r2 ∈ ({0} : Finset Vec3) then 0 else 1)
      else if r0 = 0 then (if r2 ∈ ({0, r1} : Finset Vec3) then 1 else √2)
      else if r1 = 0 ∨ r1 = r0 then (if r2 ∈ ({0, r0} : Finset Vec3) then 1 else √2)
      else (if r2 ∈ ({0, r0, r1, r0 + r1} : Finset Vec3) then √2 else √3) := by
    intro r2
    rw [rank_mkMat3_eq]
    split_ifs <;> simp_all
  simp_rw [hterm]
  by_cases h00 : r0 = 0 ∧ r1 = 0
  · simp only [if_pos h00]
    rw [hsum_ite ({0} : Finset Vec3) 0 1]
    norm_num
  · simp only [if_neg h00]
    by_cases h0 : r0 = 0
    · have hr1 : r1 ≠ 0 := fun h => h00 ⟨h0, h⟩
      simp only [if_pos h0, Or.inl h0, if_true]
      rw [hsum_ite ({0, r1} : Finset Vec3) 1 √2, card_pair (Ne.symm hr1)]
      norm_num
    · simp only [if_neg h0]
      by_cases h1 : r1 = 0 ∨ r1 = r0
      · simp only [if_pos h1, show (r0 = 0 ∨ r1 = 0 ∨ r1 = r0) from Or.inr h1, if_true]
        rw [hsum_ite ({0, r0} : Finset Vec3) 1 √2, card_pair (Ne.symm h0)]
        norm_num
      · simp only [if_neg h1, show ¬(r0 = 0 ∨ r1 = 0 ∨ r1 = r0) by tauto, if_false]
        push Not at h1
        have hr00 : r0 + r0 = 0 := funext fun i => f2_add_self (r0 i)
        have hr11 : r1 + r1 = 0 := funext fun i => f2_add_self (r1 i)
        have h4 : ({0, r0, r1, r0 + r1} : Finset Vec3).card = 4 := by
          have hne1 : (0 : Vec3) ≠ r0 := Ne.symm h0
          have hne2 : (0 : Vec3) ≠ r1 := h1.1.symm
          have hne3 : (0 : Vec3) ≠ r0 + r1 := by
            intro h; apply h1.2
            have := congrArg (· + r0) h.symm
            simpa [add_comm r0 r1, add_assoc, hr00] using this
          have hne4 : r0 ≠ r1 := Ne.symm h1.2
          have hne5 : r0 ≠ r0 + r1 := by
            intro h; apply h1.1
            have := congrArg (r0 + ·) h.symm
            simpa [← add_assoc, hr00] using this
          have hne6 : r1 ≠ r0 + r1 := by
            intro h; apply h0
            have := congrArg (· + r1) h.symm
            simpa [add_assoc, hr11] using this
          rw [card_insert_of_notMem, card_insert_of_notMem, card_insert_of_notMem, card_singleton]
          · simp [hne6]
          · simp [hne4, hne5]
          · simp [hne1, hne2, hne3]
        rw [hsum_ite ({0, r0, r1, r0 + r1} : Finset Vec3) √2 √3, h4]
        norm_num

private def vec3OfFin (n : Fin 8) : Vec3 :=
  fun i => if i = 0 then ((n.1 / 4) % 2 : ℕ) else if i = 1 then ((n.1 / 2) % 2 : ℕ) else (n.1 % 2 : ℕ)

private def finOfVec3 (v : Vec3) : Fin 8 :=
  ⟨4 * (v 0).val + 2 * (v 1).val + (v 2).val, by
    have h0 := (v 0).val_lt; have h1 := (v 1).val_lt; have h2 := (v 2).val_lt; omega⟩

private def vec3EquivFin8 : Fin 8 ≃ Vec3 where
  toFun := vec3OfFin
  invFun := finOfVec3
  left_inv n := by fin_cases n <;> decide
  right_inv v := by
    ext i
    have hv0 := (v 0).val_lt; have hv1 := (v 1).val_lt; have hv2 := (v 2).val_lt
    fin_cases i
    · change (((4 * (v 0).val + 2 * (v 1).val + (v 2).val) / 4 % 2 : ℕ) : ZMod 2) = v 0
      have : (4 * (v 0).val + 2 * (v 1).val + (v 2).val) / 4 % 2 = (v 0).val := by omega
      rw [this, ZMod.natCast_zmod_val]
    · change (((4 * (v 0).val + 2 * (v 1).val + (v 2).val) / 2 % 2 : ℕ) : ZMod 2) = v 1
      have : (4 * (v 0).val + 2 * (v 1).val + (v 2).val) / 2 % 2 = (v 1).val := by omega
      rw [this, ZMod.natCast_zmod_val]
    · change (((4 * (v 0).val + 2 * (v 1).val + (v 2).val) % 2 : ℕ) : ZMod 2) = v 2
      have : (4 * (v 0).val + 2 * (v 1).val + (v 2).val) % 2 = (v 2).val := by omega
      rw [this, ZMod.natCast_zmod_val]

private theorem sum_chi2_sqrt_rank_mt3 :
    ∑ W : Mt 3, chi2Mt3 W * √((W.rank : ℕ) : ℝ) = 1 - 10 * √2 + 8 * √3 := by
  rw [← Equiv.sum_comp mt3RowEquiv]
  simp_rw [Fintype.sum_prod_type]
  have hchi_indep : ∀ r0 r1 r2 : Vec3,
      chi2Mt3 (mt3RowEquiv (r0, r1, r2)) = if r0 0 + r1 1 = 0 then (1 : ℝ) else -1 := by
    intro r0 r1 r2; rfl
  simp_rw [hchi_indep, ← Finset.mul_sum]
  change ∑ r0 : Vec3, ∑ r1 : Vec3, (if r0 0 + r1 1 = 0 then (1 : ℝ) else -1) *
      (∑ r2 : Vec3, √(((mkMat3 r0 r1 r2).rank : ℕ) : ℝ)) = 1 - 10 * √2 + 8 * √3
  simp_rw [sum_r2_of_pair]
  have hsplit : ∀ r0 r1 : Vec3,
      (if r0 0 + r1 1 = 0 then (1 : ℝ) else -1) *
        (if r0 = 0 ∧ r1 = 0 then (7 : ℝ)
         else if r0 = 0 ∨ r1 = 0 ∨ r1 = r0 then (2 : ℝ) + 6 * √2
         else (4 : ℝ) * √2 + 4 * √3) =
      ((if r0 = 0 ∧ r1 = 0 then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) : ℝ) * 7 +
      ((if ¬(r0 = 0 ∧ r1 = 0) ∧ (r0 = 0 ∨ r1 = 0 ∨ r1 = r0) then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) : ℝ) * (2 + 6 * √2) +
      ((if ¬(r0 = 0 ∧ r1 = 0) ∧ ¬(r0 = 0 ∨ r1 = 0 ∨ r1 = r0) then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) : ℝ) * (4 * √2 + 4 * √3) := by
    intro r0 r1
    by_cases h00 : r0 = 0 ∧ r1 = 0 <;> by_cases h1 : r0 = 0 ∨ r1 = 0 ∨ r1 = r0 <;>
      by_cases hc : r0 0 + r1 1 = 0 <;> simp [h00, h1, hc]
  simp_rw [hsplit, Finset.sum_add_distrib, ← Finset.sum_mul]
  have hc0 : (∑ r0 : Vec3, ∑ r1 : Vec3,
      if r0 = 0 ∧ r1 = 0 then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) = 1 := by
    rw [← Equiv.sum_comp vec3EquivFin8]
    simp_rw [← Equiv.sum_comp vec3EquivFin8]
    decide
  have hc1 : (∑ r0 : Vec3, ∑ r1 : Vec3,
      if ¬(r0 = 0 ∧ r1 = 0) ∧ (r0 = 0 ∨ r1 = 0 ∨ r1 = r0) then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) = -3 := by
    rw [← Equiv.sum_comp vec3EquivFin8]
    simp_rw [← Equiv.sum_comp vec3EquivFin8]
    decide
  have hc2 : (∑ r0 : Vec3, ∑ r1 : Vec3,
      if ¬(r0 = 0 ∧ r1 = 0) ∧ ¬(r0 = 0 ∨ r1 = 0 ∨ r1 = r0) then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) = 2 := by
    rw [← Equiv.sum_comp vec3EquivFin8]
    simp_rw [← Equiv.sum_comp vec3EquivFin8]
    decide
  have hcast0 : (∑ r0 : Vec3, ∑ r1 : Vec3,
      ((if r0 = 0 ∧ r1 = 0 then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) : ℝ)) = 1 := by
    exact_mod_cast hc0
  have hcast1 : (∑ r0 : Vec3, ∑ r1 : Vec3,
      ((if ¬(r0 = 0 ∧ r1 = 0) ∧ (r0 = 0 ∨ r1 = 0 ∨ r1 = r0) then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) : ℝ)) = -3 := by
    exact_mod_cast hc1
  have hcast2 : (∑ r0 : Vec3, ∑ r1 : Vec3,
      ((if ¬(r0 = 0 ∧ r1 = 0) ∧ ¬(r0 = 0 ∨ r1 = 0 ∨ r1 = r0) then (if r0 0 + r1 1 = 0 then (1 : ℤ) else -1) else 0) : ℝ)) = 2 := by
    exact_mod_cast hc2
  rw [hcast0, hcast1, hcast2]
  ring

/-- **Negative Control 1:** The rank metric `√rk(A - B)` on `Mat_3(F_2)` strictly violates negative type. -/
theorem neg_ctrl_rank_mt3_violates_negType :
    ¬ IsNegativeType (fun a b : Nc.Flag.Mt 3 => √(((a - b).rank : ℕ) : ℝ)) := by
  intro hnt
  have hle := hnt chi2Mt3 sum_chi2Mt3_eq_zero
  have hrew : ∑ a : Mt 3, ∑ b : Mt 3, chi2Mt3 a * chi2Mt3 b * √(((a - b).rank : ℕ) : ℝ) =
      (Fintype.card (Mt 3) : ℝ) * ∑ W : Mt 3, chi2Mt3 W * √((W.rank : ℕ) : ℝ) := by
    have hinner : ∀ a : Mt 3,
        ∑ b : Mt 3, chi2Mt3 a * chi2Mt3 b * √(((a - b).rank : ℕ) : ℝ) =
        ∑ W : Mt 3, chi2Mt3 W * √((W.rank : ℕ) : ℝ) := by
      intro a
      rw [← Equiv.sum_comp (Equiv.addLeft a)]
      refine Finset.sum_congr rfl fun W _ => ?_
      change chi2Mt3 a * chi2Mt3 (a + W) * √(((a - (a + W)).rank : ℕ) : ℝ) = _
      have hsub : a - (a + W) = W := by
        rw [mt_sub_eq_add, ← add_assoc, mt_add_self, zero_add]
      rw [hsub, chi2Mt3_add, ← mul_assoc, chi2Mt3_sq, one_mul]
    simp_rw [hinner, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [hrew, sum_chi2_sqrt_rank_mt3] at hle
  have hcard : (0 : ℝ) < Fintype.card (Mt 3) := by exact_mod_cast Fintype.card_pos (α := Mt 3)
  have hpos : (0 : ℝ) < 1 - 10 * √2 + 8 * √3 := by
    have hs2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    have hs3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have h2pos : 0 ≤ √2 := Real.sqrt_nonneg 2
    have h3pos : 0 ≤ √3 := Real.sqrt_nonneg 3
    nlinarith [sq_nonneg (16 * √3 - 7), sq_nonneg (1 + 8 * √3 - 10 * √2)]
  nlinarith

/-- **Theorem 1 (Sharp `μ = 3` Negative-Type Collapse):** -/
theorem negType3_forces_contracting_and_upgrade (K : Type) [Field K]
    (hNT : AllPricesNegativeType3 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := by
  apply contracting_to_approx_upgrade
  by_contra hK
  obtain ⟨w, hw, hrk⟩ := rank_price_mt3_of_not_contracting hK
  have hfun : w = fun a b : Mt 3 => √(((a - b).rank : ℕ) : ℝ) := funext fun a => funext fun b => hrk a b
  have hnt := hNT w hw
  rw [hfun] at hnt
  exact neg_ctrl_rank_mt3_violates_negType hnt

/-! ### Pillar 2b: `R`-Tree / `0`-Hyperbolic / Rank-1 Bruhat-Tits Collapse at `μ = 3` -/

/-- **Theorem 2 (`R`-Tree / `0`-Hyperbolic / Rank-1 Bruhat-Tits Collapse at `μ = 3`):** -/
theorem tree3_forces_contracting_and_upgrade (K : Type) [Field K]
    (hTree : AllPricesTree3 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := by
  apply contracting_to_approx_upgrade
  by_contra hK
  obtain ⟨w, hw, hrk⟩ := rank_price_mt3_of_not_contracting hK
  have hzh := hTree w hw
  let a : Mt 3 := dg ∅
  let b : Mt 3 := dg ({0, 1} : Finset (Fin 3))
  let c : Mt 3 := dg ({0} : Finset (Fin 3))
  let d : Mt 3 := dg ({1} : Finset (Fin 3))
  have h4 := hzh a b c d
  simp only [hrk, a, b, c, d, Paper.dg_sub_dg, Paper.rank_dg] at h4
  have hc1 : (symmDiff (∅ : Finset (Fin 3)) {0, 1}).card = 2 := by decide
  have hc2 : (symmDiff ({0} : Finset (Fin 3)) {1}).card = 2 := by decide
  have hc3 : (symmDiff (∅ : Finset (Fin 3)) {0}).card = 1 := by decide
  have hc4 : (symmDiff ({0, 1} : Finset (Fin 3)) {1}).card = 1 := by decide
  have hc5 : (symmDiff (∅ : Finset (Fin 3)) {1}).card = 1 := by decide
  have hc6 : (symmDiff ({0, 1} : Finset (Fin 3)) {0}).card = 1 := by decide
  rw [hc1, hc2, hc3, hc4, hc5, hc6] at h4
  norm_num at h4
  have hs2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  nlinarith [Real.sqrt_nonneg 2]

/-! ### Pillar 2c: Genuine Geometric `CAT(-κ)` Collapse at `μ = 3` (arbitrary per-price `κ > 0`) -/

private theorem cosh_sqrt2_lt_cosh_sq {t : ℝ} (ht : 0 < t) :
    Real.cosh (√2 * t) < Real.cosh t ^ 2 := by
  let g1 : ℝ → ℝ := fun x => Real.sinh (2 * x) - √2 * Real.sinh (√2 * x)
  let g : ℝ → ℝ := fun x => Real.cosh x * Real.cosh x - Real.cosh (√2 * x)
  have hg1_deriv : ∀ x : ℝ, HasDerivAt g1 (2 * Real.cosh (2 * x) - 2 * Real.cosh (√2 * x)) x := by
    intro x
    have h2x : HasDerivAt (fun y : ℝ => 2 * y) 2 x := by
      simpa using (hasDerivAt_id x).const_mul (2 : ℝ)
    have hrx : HasDerivAt (fun y : ℝ => √2 * y) √2 x := by
      simpa using (hasDerivAt_id x).const_mul √2
    have h1 : HasDerivAt (fun y : ℝ => Real.sinh (2 * y)) (Real.cosh (2 * x) * 2) x :=
      (Real.hasDerivAt_sinh (2 * x)).comp x h2x
    have h2 : HasDerivAt (fun y : ℝ => √2 * Real.sinh (√2 * y)) (√2 * (Real.cosh (√2 * x) * √2)) x :=
      ((Real.hasDerivAt_sinh (√2 * x)).comp x hrx).const_mul √2
    refine (h1.sub h2).congr_deriv ?_
    have hs : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
    linear_combination -Real.cosh (√2 * x) * hs
  have hg_deriv : ∀ x : ℝ, HasDerivAt g (g1 x) x := by
    intro x
    have hrx : HasDerivAt (fun y : ℝ => √2 * y) √2 x := by
      simpa using (hasDerivAt_id x).const_mul √2
    have h1 : HasDerivAt (fun y : ℝ => Real.cosh y * Real.cosh y)
        (Real.sinh x * Real.cosh x + Real.cosh x * Real.sinh x) x :=
      (Real.hasDerivAt_cosh x).mul (Real.hasDerivAt_cosh x)
    have h2 : HasDerivAt (fun y : ℝ => Real.cosh (√2 * y)) (Real.sinh (√2 * x) * √2) x :=
      (Real.hasDerivAt_cosh (√2 * x)).comp x hrx
    refine (h1.sub h2).congr_deriv ?_
    dsimp [g1]
    rw [Real.sinh_two_mul]
    ring
  have hg1_pos : ∀ x : ℝ, 0 < x → 0 < g1 x := by
    intro x hx
    have hmono : StrictMonoOn g1 (Set.Ici 0) := by
      apply strictMonoOn_of_deriv_pos (convex_Ici 0)
      · exact fun y _ => (hg1_deriv y).continuousAt.continuousWithinAt
      · intro y hy
        rw [interior_Ici, Set.mem_Ioi] at hy
        rw [(hg1_deriv y).deriv]
        have hs2 : √2 < 2 := by
          have : √2 ^ 2 < 2 ^ 2 := by rw [Real.sq_sqrt (by norm_num)]; norm_num
          nlinarith [Real.sqrt_nonneg 2]
        have hlt : Real.cosh (√2 * y) < Real.cosh (2 * y) := by
          rw [Real.cosh_lt_cosh, abs_of_pos (by positivity), abs_of_pos (by positivity)]
          nlinarith
        linarith
    have h0 : g1 0 = 0 := by simp [g1]
    rw [← h0]
    exact hmono (Set.mem_Ici.2 le_rfl) (le_of_lt hx) hx
  have hg_mono : StrictMonoOn g (Set.Ici 0) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici 0)
    · exact fun y _ => (hg_deriv y).continuousAt.continuousWithinAt
    · intro y hy
      rw [interior_Ici, Set.mem_Ioi] at hy
      rw [(hg_deriv y).deriv]
      exact hg1_pos y hy
  have hg0 : g 0 = 0 := by simp [g]
  have hgt : 0 < g t := by
    rw [← hg0]
    exact hg_mono (Set.mem_Ici.2 le_rfl) (le_of_lt ht) ht
  dsimp [g] at hgt
  rw [sq]; linarith

/-- **Theorem 3 (Strictly Negatively Curved `CAT(-κ)` Collapse at `μ = 3`, arbitrary per-price `κ > 0`):** -/
theorem catNegKappa3_forces_contracting_and_upgrade (K : Type) [Field K]
    (hCat : AllPricesCatNegKappa3 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := by
  apply contracting_to_approx_upgrade
  by_contra hK
  obtain ⟨w, hw, hrk⟩ := rank_price_mt3_of_not_contracting hK
  obtain ⟨κ, Y, _, φ, hκ, hφ, hmid⟩ := hCat w hw
  let a : Mt 3 := dg ∅
  let b : Mt 3 := dg ({0, 1} : Finset (Fin 3))
  let c : Mt 3 := dg ({0} : Finset (Fin 3))
  let d : Mt 3 := dg ({1} : Finset (Fin 3))
  have hdist : ∀ u v : Mt 3, dist (φ u) (φ v) = √(((u - v).rank : ℕ) : ℝ) := fun u v => by
    rw [← hφ u v, hrk u v]
  have hab : dist (φ a) (φ b) = √2 := by
    rw [hdist]; dsimp [a, b]; rw [Paper.dg_sub_dg, Paper.rank_dg]
    have : (symmDiff (∅ : Finset (Fin 3)) {0, 1}).card = 2 := by decide
    rw [this]; norm_num
  have hcd : dist (φ c) (φ d) = √2 := by
    rw [hdist]; dsimp [c, d]; rw [Paper.dg_sub_dg, Paper.rank_dg]
    have : (symmDiff ({0} : Finset (Fin 3)) {1}).card = 2 := by decide
    rw [this]; norm_num
  have hca : dist (φ c) (φ a) = 1 := by
    rw [hdist]; dsimp [c, a]; rw [Paper.dg_sub_dg, Paper.rank_dg]
    have : (symmDiff ({0} : Finset (Fin 3)) ∅).card = 1 := by decide
    rw [this]; norm_num
  have hcb : dist (φ c) (φ b) = 1 := by
    rw [hdist]; dsimp [c, b]; rw [Paper.dg_sub_dg, Paper.rank_dg]
    have : (symmDiff ({0} : Finset (Fin 3)) {0, 1}).card = 1 := by decide
    rw [this]; norm_num
  have hda : dist (φ d) (φ a) = 1 := by
    rw [hdist]; dsimp [d, a]; rw [Paper.dg_sub_dg, Paper.rank_dg]
    have : (symmDiff ({1} : Finset (Fin 3)) ∅).card = 1 := by decide
    rw [this]; norm_num
  have hdb : dist (φ d) (φ b) = 1 := by
    rw [hdist]; dsimp [d, b]; rw [Paper.dg_sub_dg, Paper.rank_dg]
    have : (symmDiff ({1} : Finset (Fin 3)) {0, 1}).card = 1 := by decide
    rw [this]; norm_num
  obtain ⟨m, -, -, hcm⟩ := hmid (φ a) (φ b)
  have h1 := hcm (φ c)
  have h2 := hcm (φ d)
  rw [hab, hca, hcb] at h1
  rw [hab, hda, hdb] at h2
  have htri : √2 ≤ dist (φ c) m + dist (φ d) m := by
    calc √2 = dist (φ c) (φ d) := hcd.symm
      _ ≤ dist (φ c) m + dist m (φ d) := dist_triangle _ _ _
      _ = dist (φ c) m + dist (φ d) m := by rw [dist_comm m (φ d)]
  set t : ℝ := √κ * (√2 / 2) with ht_def
  have ht_pos : 0 < t := by positivity
  have hsqrt2_t : √2 * t = √κ := by
    rw [ht_def]
    have hs : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
    linear_combination (√κ / 2) * hs
  have hge_half : √2 / 2 ≤ dist (φ c) m ∨ √2 / 2 ≤ dist (φ d) m := by
    by_contra h
    push Not at h
    linarith
  have hle_cosh : Real.cosh t ^ 2 ≤ Real.cosh (√2 * t) := by
    rw [hsqrt2_t]
    rw [mul_one] at h1 h2
    rcases hge_half with hc_ge | hd_ge
    · have hmon : Real.cosh t ≤ Real.cosh (√κ * dist (φ c) m) := by
        rw [Real.cosh_le_cosh, abs_of_pos ht_pos, abs_of_nonneg (by positivity)]
        exact mul_le_mul_of_nonneg_left hc_ge (Real.sqrt_nonneg _)
      have hpos_ct : 0 ≤ Real.cosh t := le_of_lt (Real.cosh_pos t)
      have hmul := mul_le_mul_of_nonneg_right hmon hpos_ct
      rw [sq]; linarith
    · have hmon : Real.cosh t ≤ Real.cosh (√κ * dist (φ d) m) := by
        rw [Real.cosh_le_cosh, abs_of_pos ht_pos, abs_of_nonneg (by positivity)]
        exact mul_le_mul_of_nonneg_left hd_ge (Real.sqrt_nonneg _)
      have hpos_ct : 0 ≤ Real.cosh t := le_of_lt (Real.cosh_pos t)
      have hmul := mul_le_mul_of_nonneg_right hmon hpos_ct
      rw [sq]; linarith
  linarith [cosh_sqrt2_lt_cosh_sq ht_pos]

/-! ### Pillar 3: Constructive Finite Ultrametric Hilbert Embedding & `Mat_2(F_2)` Contraction -/

theorem finite_ultrametric_embeds_euclidean {V : Type*} [Fintype V] [DecidableEq V]
    (w : V → V → ℝ) (hw : IsUltrametric w) :
    ∃ (d : ℕ) (f : V → EuclideanSpace ℝ (Fin d)), ∀ a b, dist (f a) (f b) = w a b := by
  classical
  rcases hw with ⟨hself, hnn, hsym, hult⟩
  let S : Finset ℝ := insert (0 : ℝ) ((univ : Finset (V × V)).image fun p => w p.1 p.2 ^ 2)
  let L : List ℝ := S.sort (· ≤ ·)
  have hmemL : ∀ x : ℝ, x ∈ L ↔ x ∈ S := fun x => Finset.mem_sort (· ≤ ·)
  have hL_nonempty : 0 < L.length := by
    have h0 : (0 : ℝ) ∈ L := (hmemL 0).2 (mem_insert_self _ _)
    exact List.length_pos_of_mem h0
  have hL_mono : ∀ (i j : ℕ) (hi : i < L.length) (hj : j < L.length), i < j → L[i]'hi < L[j]'hj := by
    intro i j hi hj hij
    have hle : L[i]'hi ≤ L[j]'hj :=
      List.pairwise_iff_getElem.1 (S.pairwise_sort (· ≤ ·)) i j hi hj hij
    have hne : L[i]'hi ≠ L[j]'hj := by
      intro heq
      have heq' : (⟨i, hi⟩ : Fin L.length) = ⟨j, hj⟩ :=
        (List.nodup_iff_injective_getElem.1 (S.sort_nodup (· ≤ ·))) heq
      exact Nat.ne_of_lt hij (congrArg Fin.val heq')
    exact lt_of_le_of_ne hle hne
  have hL_nonneg : ∀ (i : ℕ) (hi : i < L.length), 0 ≤ L[i]'hi := by
    intro i hi
    have hmem : L[i]'hi ∈ S := (hmemL _).1 (List.getElem_mem hi)
    simp only [S, mem_insert, mem_image, mem_univ, true_and] at hmem
    rcases hmem with h0 | ⟨p, hp⟩
    · rw [h0]
    · rw [← hp]; exact sq_nonneg _
  have hL0 : L[0]'hL_nonempty = 0 := by
    have h0mem : (0 : ℝ) ∈ L := (hmemL 0).2 (mem_insert_self _ _)
    obtain ⟨j, hj, hj0⟩ := List.mem_iff_getElem.1 h0mem
    by_cases hjeq : j = 0
    · subst hjeq; exact hj0
    · have hlt := hL_mono 0 j hL_nonempty hj (Nat.pos_of_ne_zero hjeq)
      have hge := hL_nonneg 0 hL_nonempty
      linarith
  let m : ℕ := L.length - 1
  let ball (k : Fin m) (a : V) : Finset V :=
    univ.filter fun c => w a c ^ 2 ≤ L[k.1]'(by omega)
  have hball_eq : ∀ (k : Fin m) (a b : V), ball k a = ball k b ↔ w a b ^ 2 ≤ L[k.1]'(by omega) := by
    intro k a b
    constructor
    · intro heq
      have hb : b ∈ ball k b := by
        simp only [ball, mem_filter, mem_univ, true_and, hself b, sq, mul_zero]
        exact hL_nonneg k.1 (by omega)
      rw [← heq] at hb
      exact (mem_filter.1 hb).2
    · intro hab
      ext c
      simp only [ball, mem_filter, mem_univ, true_and]
      constructor
      · intro hac
        have h1 : w b c ≤ max (w b a) (w a c) := hult b a c
        rw [hsym b a] at h1
        rcases le_max_iff.1 h1 with hle | hle
        · exact le_trans (pow_le_pow_left₀ (hnn b c) hle 2) hab
        · exact le_trans (pow_le_pow_left₀ (hnn b c) hle 2) hac
      · intro hbc
        have h1 : w a c ≤ max (w a b) (w b c) := hult a b c
        rcases le_max_iff.1 h1 with hle | hle
        · exact le_trans (pow_le_pow_left₀ (hnn a c) hle 2) hab
        · exact le_trans (pow_le_pow_left₀ (hnn a c) hle 2) hbc
  let ι := Fin m × Finset V
  let e : ι ≃ Fin (Fintype.card ι) := Fintype.equivFin ι
  let jump (k : Fin m) : ℝ := L[k.1 + 1]'(by omega) - L[k.1]'(by omega)
  have hjump_pos : ∀ k : Fin m, 0 < jump k := fun k => by
    dsimp [jump]
    have hlt := hL_mono k.1 (k.1 + 1) (by omega) (by omega) (by omega)
    linarith
  let g (a : V) : ι → ℝ := fun p => if p.2 = ball p.1 a then √(jump p.1 / 2) else 0
  let f (a : V) : EuclideanSpace ℝ (Fin (Fintype.card ι)) := WithLp.toLp 2 (fun i => g a (e.symm i))
  refine ⟨Fintype.card ι, f, fun a b => ?_⟩
  have hsq : dist (f a) (f b) ^ 2 = w a b ^ 2 := by
    rw [EuclideanSpace.dist_eq, Real.sq_sqrt (sum_nonneg fun _ _ => sq_nonneg _)]
    have hre : ∑ i : Fin (Fintype.card ι), dist (f a i) (f b i) ^ 2 =
        ∑ p : ι, (g a p - g b p) ^ 2 := by
      rw [← Equiv.sum_comp e]
      refine Finset.sum_congr rfl fun p _ => ?_
      change dist (g a (e.symm (e p))) (g b (e.symm (e p))) ^ 2 = (g a p - g b p) ^ 2
      rw [Equiv.symm_apply_apply, Real.dist_eq, sq_abs]
    rw [hre, Fintype.sum_prod_type]
    have hlevel : ∀ k : Fin m,
        ∑ B : Finset V, (g a (k, B) - g b (k, B)) ^ 2 =
          if w a b ^ 2 ≤ L[k.1]'(by omega) then 0 else jump k := by
      intro k
      by_cases hle : w a b ^ 2 ≤ L[k.1]'(by omega)
      · rw [if_pos hle]
        have heq := (hball_eq k a b).2 hle
        refine Finset.sum_eq_zero fun B _ => ?_
        dsimp [g]; rw [heq, sub_self, zero_pow two_ne_zero]
      · rw [if_neg hle]
        have hne : ball k a ≠ ball k b := fun h => hle ((hball_eq k a b).1 h)
        have hsub : ∑ B : Finset V, (g a (k, B) - g b (k, B)) ^ 2 =
            ∑ B ∈ ({ball k a, ball k b} : Finset (Finset V)), (g a (k, B) - g b (k, B)) ^ 2 := by
          symm
          refine Finset.sum_subset (subset_univ _) fun B _ hB => ?_
          simp only [mem_insert, mem_singleton, not_or] at hB
          dsimp [g]; rw [if_neg hB.1, if_neg hB.2]; norm_num
        rw [hsub, Finset.sum_pair hne]
        dsimp [g]
        rw [if_pos rfl, if_neg hne, if_neg hne.symm, if_pos rfl, sub_zero, zero_sub, neg_sq]
        rw [Real.sq_sqrt (by linarith [hjump_pos k])]
        ring
    simp_rw [hlevel]
    have hmem_ab : w a b ^ 2 ∈ L := (hmemL _).2 (mem_insert_of_mem (mem_image.2 ⟨(a, b), mem_univ _, rfl⟩))
    obtain ⟨j, hj, hj_eq⟩ := List.mem_iff_getElem.1 hmem_ab
    have hstep : ∀ k : Fin m,
        (if w a b ^ 2 ≤ L[k.1]'(by omega) then (0 : ℝ) else jump k) =
          if k.1 < j then jump k else 0 := by
      intro k
      rw [← hj_eq]
      by_cases hkj : k.1 < j
      · rw [if_pos hkj, if_neg]
        have hlt := hL_mono k.1 j (by omega) hj hkj
        linarith
      · rw [if_neg hkj, if_pos]
        rcases eq_or_lt_of_le (Nat.le_of_not_lt hkj) with heq | hlt
        · subst heq; exact le_rfl
        · exact le_of_lt (hL_mono j k.1 hj (by omega) hlt)
    simp_rw [hstep]
    have htele : ∀ r : ℕ, (hr : r ≤ m) →
        ∑ k : Fin m, (if k.1 < r then jump k else (0 : ℝ)) = L[r]'(by omega) - L[0]'hL_nonempty := by
      intro r
      induction r with
      | zero => intro _; simp
      | succ r ih =>
        intro hr
        have hsplit : ∀ k : Fin m,
            (if k.1 < r + 1 then jump k else (0 : ℝ)) =
              (if k.1 < r then jump k else 0) + (if k.1 = r then jump k else 0) := by
          intro k; by_cases h1 : k.1 < r
          · rw [if_pos (by omega), if_pos h1, if_neg (by omega), add_zero]
          · by_cases h2 : k.1 = r
            · rw [if_pos (by omega), if_neg h1, if_pos h2, zero_add]
            · rw [if_neg (by omega), if_neg h1, if_neg h2, add_zero]
        simp_rw [hsplit, Finset.sum_add_distrib]
        rw [ih (by omega)]
        have hsingle : (∑ k : Fin m, if k.1 = r then jump k else (0 : ℝ)) =
            L[r + 1]'(by omega) - L[r]'(by omega) := by
          rw [Finset.sum_eq_single ⟨r, by omega⟩]
          · simp [jump]
          · intro k _ hk; rw [if_neg (fun h => hk (Fin.ext h))]
          · intro h; exact absurd (mem_univ _) h
        rw [hsingle]; ring
    rw [htele j (by omega), hj_eq, hL0, sub_zero]
  exact (pow_left_inj₀ dist_nonneg (hnn a b) two_ne_zero).1 hsq

/-! ### Pillar 3b & 4: Fast `Fin 16 ≃ Mt 2` Walsh-Fourier Contraction, Ultrametric & Star-Tree Laws -/

private def mt2OfFin (n : Fin 16) : Mt 2 :=
  Matrix.of ![![((n.1 / 8) % 2 : ℕ), ((n.1 / 4) % 2 : ℕ)], ![((n.1 / 2) % 2 : ℕ), (n.1 % 2 : ℕ)]]

private def finOfMt2 (A : Mt 2) : Fin 16 :=
  ⟨8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val, by
    have h0 := (A 0 0).val_lt; have h1 := (A 0 1).val_lt
    have h2 := (A 1 0).val_lt; have h3 := (A 1 1).val_lt; omega⟩

private def mt2Equiv : Fin 16 ≃ Mt 2 where
  toFun := mt2OfFin
  invFun := finOfMt2
  left_inv n := by fin_cases n <;> decide
  right_inv A := by
    ext i j
    have h0 := (A 0 0).val_lt; have h1 := (A 0 1).val_lt
    have h2 := (A 1 0).val_lt; have h3 := (A 1 1).val_lt
    fin_cases i <;> fin_cases j
    · change (((8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val) / 8 % 2 : ℕ) : ZMod 2) = A 0 0
      have : (8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val) / 8 % 2 = (A 0 0).val := by omega
      rw [this, ZMod.natCast_zmod_val]
    · change (((8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val) / 4 % 2 : ℕ) : ZMod 2) = A 0 1
      have : (8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val) / 4 % 2 = (A 0 1).val := by omega
      rw [this, ZMod.natCast_zmod_val]
    · change (((8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val) / 2 % 2 : ℕ) : ZMod 2) = A 1 0
      have : (8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val) / 2 % 2 = (A 1 0).val := by omega
      rw [this, ZMod.natCast_zmod_val]
    · change (((8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val) % 2 : ℕ) : ZMod 2) = A 1 1
      have : (8 * (A 0 0).val + 4 * (A 0 1).val + 2 * (A 1 0).val + (A 1 1).val) % 2 = (A 1 1).val := by omega
      rw [this, ZMod.natCast_zmod_val]

private def rk2Nat (n : ℕ) : ℕ :=
  if n == 0 then 0 else if (((n / 8) % 2) * (n % 2) + ((n / 4) % 2) * ((n / 2) % 2)) % 2 == 1 then 2 else 1

private theorem mt2_rank_eq_row_cases (A : Mt 2) :
    A.rank = if A 0 = 0 ∧ A 1 = 0 then 0 else if A 0 = 0 ∨ A 1 = 0 ∨ A 0 = A 1 then 1 else 2 := by
  classical
  have hrow : rowSpace A = Submodule.span F2 ({A 0, A 1} : Set (Fin 2 → F2)) := by
    unfold rowSpace; congr 1; ext v
    simp only [Set.mem_range, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨i, rfl⟩; fin_cases i
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro (rfl | rfl)
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
  rw [← Nc.Flag.finrank_rowSpace, hrow]
  have hcard_finrank : ∀ S : Submodule F2 (Fin 2 → F2), Fintype.card S = 2 ^ Module.finrank F2 S := by
    intro S; simpa [ZMod.card] using Module.card_eq_pow_finrank (K := F2) (V := S)
  have finrank_of_card : ∀ (S : Submodule F2 (Fin 2 → F2)) (k : ℕ),
      Fintype.card S = 2 ^ k → Module.finrank F2 S = k := by
    intro S k hk
    have h := hcard_finrank S; rw [hk] at h
    exact Nat.pow_right_injective (by decide : 1 < 2) h.symm
  have card_sub_eq : ∀ (S : Submodule F2 (Fin 2 → F2)) (T : Finset (Fin 2 → F2)),
      (∀ x, x ∈ S ↔ x ∈ T) → Fintype.card S = T.card := by
    intro S T hT; rw [Fintype.card_subtype]; congr 1; ext x; simp [hT]
  have mem_span2 : ∀ (a b x : Fin 2 → F2),
      x ∈ Submodule.span F2 ({a, b} : Set (Fin 2 → F2)) ↔ x = 0 ∨ x = a ∨ x = b ∨ x = a + b := by
    intro a b x; rw [Submodule.mem_span_pair]
    constructor
    · rintro ⟨c, d, rfl⟩
      rcases f2_smul_cases c a with hc | hc <;> rcases f2_smul_cases d b with hd | hd <;>
        rw [hc, hd] <;> simp
    · rintro (rfl | rfl | rfl | rfl)
      · exact ⟨0, 0, by simp⟩
      · exact ⟨1, 0, by simp⟩
      · exact ⟨0, 1, by simp⟩
      · exact ⟨1, 1, by simp⟩
  split_ifs with h00 h1
  · apply finrank_of_card _ 0
    refine (card_sub_eq _ {0} fun x => ?_).trans (by norm_num)
    rw [mem_span2, h00.1, h00.2]; simp
  · rcases h1 with h0 | h1 | heq
    · have hne : A 1 ≠ 0 := fun h => h00 ⟨h0, h⟩
      apply finrank_of_card _ 1
      refine (card_sub_eq _ {0, A 1} fun x => ?_).trans (by rw [card_pair (Ne.symm hne)]; norm_num)
      rw [mem_span2, h0]; simp
    · have hne : A 0 ≠ 0 := fun h => h00 ⟨h, h1⟩
      apply finrank_of_card _ 1
      refine (card_sub_eq _ {0, A 0} fun x => ?_).trans (by rw [card_pair (Ne.symm hne)]; norm_num)
      rw [mem_span2, h1]; simp; tauto
    · have hne : A 0 ≠ 0 := fun h => h00 ⟨h, by rw [← heq, h]⟩
      have haa : A 0 + A 0 = 0 := funext fun i => f2_add_self (A 0 i)
      apply finrank_of_card _ 1
      refine (card_sub_eq _ {0, A 0} fun x => ?_).trans (by rw [card_pair (Ne.symm hne)]; norm_num)
      rw [mem_span2, ← heq, haa]; simp; tauto
  · push Not at h1
    have h00a : A 0 + A 0 = 0 := funext fun i => f2_add_self (A 0 i)
    have h11a : A 1 + A 1 = 0 := funext fun i => f2_add_self (A 1 i)
    have h4 : ({0, A 0, A 1, A 0 + A 1} : Finset (Fin 2 → F2)).card = 4 := by
      have hne1 : (0 : Fin 2 → F2) ≠ A 0 := Ne.symm h1.1
      have hne2 : (0 : Fin 2 → F2) ≠ A 1 := Ne.symm h1.2.1
      have hne3 : (0 : Fin 2 → F2) ≠ A 0 + A 1 := by
        intro h; apply h1.2.2
        have := congrArg (· + A 1) h.symm
        simpa [add_assoc, h11a] using this
      have hne4 : A 0 ≠ A 1 := h1.2.2
      have hne5 : A 0 ≠ A 0 + A 1 := by
        intro h; apply h1.2.1
        have := congrArg (A 0 + ·) h.symm
        simpa [← add_assoc, h00a] using this
      have hne6 : A 1 ≠ A 0 + A 1 := by
        intro h; apply h1.1
        have := congrArg (· + A 1) h.symm
        simpa [add_assoc, h11a] using this
      rw [card_insert_of_notMem, card_insert_of_notMem, card_insert_of_notMem, card_singleton]
      · simp [hne6]
      · simp [hne4, hne5]
      · simp [hne1, hne2, hne3]
    apply finrank_of_card _ 2
    refine (card_sub_eq _ {0, A 0, A 1, A 0 + A 1} fun x => ?_).trans h4
    rw [mem_span2]; simp

private theorem mt2_rank_eq_rk2Nat (n : Fin 16) : (mt2OfFin n).rank = rk2Nat n.1 := by
  rw [mt2_rank_eq_row_cases]
  revert n; decide

private theorem card_mt2_fast : Fintype.card (Mt 2) = 16 := by
  rw [Fintype.card_congr mt2Equiv.symm, Fintype.card_fin]

private theorem card_rank_mt2_fast (r : ℕ) (hr : r = 1 ∨ r = 2) :
    ((univ : Finset (Mt 2)).filter fun W => W.rank = r).card = if r = 1 then 9 else 6 := by
  have hbij : ((univ : Finset (Mt 2)).filter fun W => W.rank = r).card =
      ((univ : Finset (Fin 16)).filter fun n => rk2Nat n.1 = r).card := by
    refine Finset.card_bij (fun W _ => mt2Equiv.symm W) ?_ ?_ ?_
    · intro W hW
      simp only [mem_filter, mem_univ, true_and] at hW ⊢
      rw [← mt2_rank_eq_rk2Nat, show mt2OfFin (mt2Equiv.symm W) = mt2Equiv (mt2Equiv.symm W) from rfl,
        Equiv.apply_symm_apply]
      exact hW
    · intro W1 _ W2 _ h; exact mt2Equiv.symm.injective h
    · intro n hn
      simp only [mem_filter, mem_univ, true_and] at hn
      refine ⟨mt2Equiv n, ?_, Equiv.symm_apply_apply _ _⟩
      simp only [mem_filter, mem_univ, true_and]
      exact (mt2_rank_eq_rk2Nat n).trans hn
  rw [hbij]
  rcases hr with rfl | rfl <;> decide

private def xor16 (a b : Fin 16) : Fin 16 :=
  ⟨(a.1 ^^^ b.1) % 16, Nat.mod_lt _ (by decide)⟩

private theorem xor16_involutive (a : Fin 16) : Function.Involutive (xor16 a) := by
  intro b; revert a b; decide

private theorem xor16_self_rk0 (a : Fin 16) : rk2Nat (xor16 a a).1 = 0 := by
  revert a; decide

private theorem mt2OfFin_add (a b : Fin 16) : mt2OfFin a + mt2OfFin b = mt2OfFin (xor16 a b) := by
  apply mt2Equiv.symm.injective
  have h1 : mt2Equiv.symm (mt2OfFin (xor16 a b)) = xor16 a b := Equiv.symm_apply_apply mt2Equiv _
  rw [h1]
  change finOfMt2 (mt2OfFin a + mt2OfFin b) = xor16 a b
  revert a b; decide

private def chi2_16 (m a : Fin 16) : ℝ :=
  if ((((m.1 / 8) % 2) * ((a.1 / 8) % 2) + ((m.1 / 4) % 2) * ((a.1 / 4) % 2) +
       ((m.1 / 2) % 2) * ((a.1 / 2) % 2) + (m.1 % 2) * (a.1 % 2)) % 2) == 0 then 1 else -1

private theorem mat2_scalar_hilbert_contraction (g : Mt 2 → ℝ) :
    Paper.meanSq (fun a b => |g a - g b|) 2 ≤ (3 / 2 : ℝ) * Paper.meanSq (fun a b => |g a - g b|) 1 := by
  let h : Fin 16 → ℝ := fun a => g (mt2OfFin a)
  have hmean : ∀ r : ℕ, r = 1 ∨ r = 2 →
      Paper.meanSq (fun a b => |g a - g b|) r =
        (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then (h a - h b) ^ 2 else 0) /
          (16 * (if r = 1 then (9 : ℝ) else 6)) := by
    intro r hr
    unfold Paper.meanSq
    rw [card_mt2_fast, card_rank_mt2_fast r hr]
    congr 1
    · rw [← Equiv.sum_comp mt2Equiv]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.sum_filter, ← Equiv.sum_comp mt2Equiv]
      rw [← Equiv.sum_comp (xor16_involutive a).toPerm]
      refine Finset.sum_congr rfl fun b _ => ?_
      change (if (mt2OfFin (xor16 a b)).rank = r then |g (mt2OfFin a) - g (mt2OfFin a + mt2OfFin (xor16 a b))| ^ 2 else 0) = _
      rw [mt2_rank_eq_rk2Nat, mt2OfFin_add, xor16_involutive a b, sq_abs]
    · rcases hr with rfl | rfl <;> norm_num
  rw [hmean 1 (Or.inl rfl), hmean 2 (Or.inr rfl)]
  norm_num
  have hsos : (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then (h a - h b) ^ 2 else 0) -
      (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 2 then (h a - h b) ^ 2 else 0) =
      ∑ m : Fin 16, if rk2Nat m.1 = 2 then (∑ a : Fin 16, chi2_16 m a * h a) ^ 2 else 0 := by
    have hcoeff : ∀ a b : Fin 16,
        ((if rk2Nat (xor16 a b).1 = 0 then (6 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then -2 else 2)) =
          ∑ m : Fin 16, if rk2Nat m.1 = 2 then chi2_16 m a * chi2_16 m b else 0 := by
      intro a b
      have hint : (if rk2Nat (xor16 a b).1 = 0 then (6 : ℤ) else if rk2Nat (xor16 a b).1 = 1 then -2 else 2) =
          ∑ m : Fin 16, if rk2Nat m.1 = 2 then
            (if ((((m.1 / 8) % 2) * ((a.1 / 8) % 2) + ((m.1 / 4) % 2) * ((a.1 / 4) % 2) +
                 ((m.1 / 2) % 2) * ((a.1 / 2) % 2) + (m.1 % 2) * (a.1 % 2)) % 2) == 0 then (1 : ℤ) else -1) *
            (if ((((m.1 / 8) % 2) * ((b.1 / 8) % 2) + ((m.1 / 4) % 2) * ((b.1 / 4) % 2) +
                 ((m.1 / 2) % 2) * ((b.1 / 2) % 2) + (m.1 % 2) * (b.1 % 2)) % 2) == 0 then (1 : ℤ) else -1)
          else 0 := by
        revert a b; decide
      have hcast : ((if rk2Nat (xor16 a b).1 = 0 then (6 : ℤ) else if rk2Nat (xor16 a b).1 = 1 then -2 else 2) : ℝ) =
          ((∑ m : Fin 16, if rk2Nat m.1 = 2 then
            (if ((((m.1 / 8) % 2) * ((a.1 / 8) % 2) + ((m.1 / 4) % 2) * ((a.1 / 4) % 2) +
                 ((m.1 / 2) % 2) * ((a.1 / 2) % 2) + (m.1 % 2) * (a.1 % 2)) % 2) == 0 then (1 : ℤ) else -1) *
            (if ((((m.1 / 8) % 2) * ((b.1 / 8) % 2) + ((m.1 / 4) % 2) * ((b.1 / 4) % 2) +
                 ((m.1 / 2) % 2) * ((b.1 / 2) % 2) + (m.1 % 2) * (b.1 % 2)) % 2) == 0 then (1 : ℤ) else -1)
          else 0 : ℤ) : ℝ) := by exact_mod_cast hint
      simpa [chi2_16] using hcast
    have hRHS : (∑ m : Fin 16, if rk2Nat m.1 = 2 then (∑ a : Fin 16, chi2_16 m a * h a) ^ 2 else 0) =
        ∑ a : Fin 16, ∑ b : Fin 16,
          (if rk2Nat (xor16 a b).1 = 0 then (6 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then -2 else 2) * (h a * h b) := by
      simp_rw [hcoeff, Finset.sum_mul]
      calc (∑ m : Fin 16, if rk2Nat m.1 = 2 then (∑ a : Fin 16, chi2_16 m a * h a) ^ 2 else 0)
          = ∑ m : Fin 16, ∑ a : Fin 16, ∑ b : Fin 16,
              if rk2Nat m.1 = 2 then (chi2_16 m a * chi2_16 m b) * (h a * h b) else 0 := by
            refine Finset.sum_congr rfl fun m _ => ?_
            by_cases hm : rk2Nat m.1 = 2
            · simp only [if_pos hm, sq, Finset.sum_mul, Finset.mul_sum]
              refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
            · simp [if_neg hm]
        _ = ∑ a : Fin 16, ∑ b : Fin 16, ∑ m : Fin 16,
              (if rk2Nat m.1 = 2 then chi2_16 m a * chi2_16 m b else 0) * (h a * h b) := by
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun a _ => ?_
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun m _ => by
              split_ifs <;> ring
    rw [hRHS]
    have hdeg1 : ∀ a : Fin 16, (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then (1 : ℝ) else 0) = 9 := by
      intro a
      have : (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then (1 : ℕ) else 0) = 9 := by revert a; decide
      exact_mod_cast this
    have hdeg2 : ∀ a : Fin 16, (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 2 then (1 : ℝ) else 0) = 6 := by
      intro a
      have : (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 2 then (1 : ℕ) else 0) = 6 := by revert a; decide
      exact_mod_cast this
    have hxor_sym : ∀ a b : Fin 16, xor16 a b = xor16 b a := by decide
    have hxor_zero : ∀ a b : Fin 16, rk2Nat (xor16 a b).1 = 0 ↔ a = b := by decide
    have hexp : ∀ r : ℕ, (r = 1 ∨ r = 2) →
        (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then (h a - h b) ^ 2 else 0) =
          2 * (if r = 1 then (9 : ℝ) else 6) * (∑ a : Fin 16, h a ^ 2) -
          2 * (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then h a * h b else 0) := by
      intro r hr
      have h1 : ∀ a b : Fin 16, (if rk2Nat (xor16 a b).1 = r then (h a - h b) ^ 2 else 0) =
          (if rk2Nat (xor16 a b).1 = r then h a ^ 2 else 0) +
          (if rk2Nat (xor16 a b).1 = r then h b ^ 2 else 0) -
          2 * (if rk2Nat (xor16 a b).1 = r then h a * h b else 0) := by
        intro a b; split_ifs <;> ring
      simp_rw [h1, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
      have hha : (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then h a ^ 2 else 0) =
          (if r = 1 then (9 : ℝ) else 6) * ∑ a : Fin 16, h a ^ 2 := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun a _ => ?_
        have : (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then h a ^ 2 else 0) =
            (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then (1 : ℝ) else 0) * h a ^ 2 := by
          rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun b _ => by split_ifs <;> ring
        rw [this]
        rcases hr with rfl | rfl
        · rw [hdeg1 a]; norm_num
        · rw [hdeg2 a]; norm_num
      have hhb : (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then h b ^ 2 else 0) =
          (if r = 1 then (9 : ℝ) else 6) * ∑ a : Fin 16, h a ^ 2 := by
        rw [Finset.sum_comm]; simp_rw [hxor_sym]; exact hha
      rw [hha, hhb]; ring
    have hdiag : (6 : ℝ) * ∑ a : Fin 16, h a ^ 2 =
        ∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 0 then 6 * (h a * h b) else 0 := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.sum_eq_single a]
      · rw [if_pos ((hxor_zero a a).2 rfl)]; ring
      · intro b _ hba; rw [if_neg (fun h => hba ((hxor_zero a b).1 h).symm)]
      · intro ha; exact absurd (mem_univ a) ha
    have hpart : ∀ a b : Fin 16,
        (if rk2Nat (xor16 a b).1 = 0 then (6 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then -2 else 2) * (h a * h b) =
          (if rk2Nat (xor16 a b).1 = 0 then 6 * (h a * h b) else 0) -
          2 * (if rk2Nat (xor16 a b).1 = 1 then h a * h b else 0) +
          2 * (if rk2Nat (xor16 a b).1 = 2 then h a * h b else 0) := by
      intro a b
      have hrk : rk2Nat (xor16 a b).1 = 0 ∨ rk2Nat (xor16 a b).1 = 1 ∨ rk2Nat (xor16 a b).1 = 2 := by
        revert a b; decide
      rcases hrk with h0 | h1 | h2
      · simp [h0]
      · simp [h1]
      · simp [h2]
    have hcomb : (∑ a : Fin 16, ∑ b : Fin 16,
        (if rk2Nat (xor16 a b).1 = 0 then (6 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then -2 else 2) * (h a * h b)) =
        6 * (∑ a : Fin 16, h a ^ 2) -
        2 * (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then h a * h b else 0) +
        2 * (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 2 then h a * h b else 0) := by
      simp_rw [hpart, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
      rw [← hdiag]
    rw [hexp 1 (Or.inl rfl), hexp 2 (Or.inr rfl), hcomb]
    norm_num
    ring
  have hnonneg : 0 ≤ ∑ m : Fin 16, if rk2Nat m.1 = 2 then (∑ a : Fin 16, chi2_16 m a * h a) ^ 2 else 0 :=
    Finset.sum_nonneg fun m _ => by split_ifs; exact sq_nonneg _; exact le_rfl
  linarith

private theorem euclidean_mat2_contracts (d : ℕ) (f : Mt 2 → EuclideanSpace ℝ (Fin d)) :
    Paper.distAtRank (fun a b => dist (f a) (f b)) 2 ≤
      √(3 / 2 : ℝ) * Paper.distAtRank (fun a b => dist (f a) (f b)) 1 := by
  have hsq_le : Paper.meanSq (fun a b => dist (f a) (f b)) 2 ≤
      (3 / 2 : ℝ) * Paper.meanSq (fun a b => dist (f a) (f b)) 1 := by
    have hdecomp : ∀ r : ℕ, Paper.meanSq (fun a b => dist (f a) (f b)) r =
        ∑ i : Fin d, Paper.meanSq (fun a b => |f a i - f b i|) r := by
      intro r
      unfold Paper.meanSq
      rw [← Finset.sum_div]
      congr 1
      have hcoord : ∀ a b : Mt 2, dist (f a) (f b) ^ 2 = ∑ i : Fin d, |f a i - f b i| ^ 2 := by
        intro a b
        rw [EuclideanSpace.dist_eq, Real.sq_sqrt (sum_nonneg fun _ _ => sq_nonneg _)]
        refine Finset.sum_congr rfl fun i _ => by rw [Real.dist_eq]
      simp_rw [hcoord]
      calc (∑ a : Mt 2, ∑ W ∈ univ.filter (fun W : Mt 2 => W.rank = r), ∑ i : Fin d, |f a i - f (a + W) i| ^ 2)
          = ∑ a : Mt 2, ∑ i : Fin d, ∑ W ∈ univ.filter (fun W : Mt 2 => W.rank = r), |f a i - f (a + W) i| ^ 2 :=
            Finset.sum_congr rfl fun a _ => Finset.sum_comm
        _ = ∑ i : Fin d, ∑ a : Mt 2, ∑ W ∈ univ.filter (fun W : Mt 2 => W.rank = r), |f a i - f (a + W) i| ^ 2 :=
            Finset.sum_comm
    rw [hdecomp 2, hdecomp 1, Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => mat2_scalar_hilbert_contraction (fun a => f a i)
  unfold Paper.distAtRank
  rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 3 / 2)]
  exact Real.sqrt_le_sqrt hsq_le

/-- **Theorem 5 (Constructive `μ = 2, s = √(3/2)` Ultrametric Contraction & Upgrade):** -/
theorem ultrametric2_contracts_and_upgrades (K : Type) [Field K]
    (hUlt : AllPricesUltrametric2 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := by
  apply contracting_to_approx_upgrade
  refine ⟨2, √(3 / 2 : ℝ), le_rfl, Real.one_le_sqrt.2 (by norm_num), ?_, ?_⟩
  · rw [Real.sq_sqrt (by norm_num)]; norm_num
  · intro w hw
    obtain ⟨d, f, hf⟩ := finite_ultrametric_embeds_euclidean w (hUlt w hw)
    have hfun : w = fun a b => dist (f a) (f b) := funext fun a => funext fun b => (hf a b).symm
    rw [hfun]
    exact euclidean_mat2_contracts d f

/-- **Theorem 6 (Constructive `P + N` Star-Tree Contraction at `μ = 2, s = √(3/2)` & Upgrade):** -/
theorem starTree2_contracts_and_upgrades (K : Type) [Field K]
    (hStar : AllPricesStarTree2 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := by
  apply contracting_to_approx_upgrade
  refine ⟨2, √(3 / 2 : ℝ), le_rfl, Real.one_le_sqrt.2 (by norm_num), ?_, ?_⟩
  · rw [Real.sq_sqrt (by norm_num)]; norm_num
  · intro w hw
    obtain ⟨f, hf0, hfw⟩ := hStar w hw
    let h : Fin 16 → ℝ := fun a => f (mt2OfFin a)
    have hh0 : ∀ a : Fin 16, 0 ≤ h a := fun a => hf0 (mt2OfFin a)
    have hsq_le : Paper.meanSq w 2 ≤ (3 / 2 : ℝ) * Paper.meanSq w 1 := by
      have hmean : ∀ r : ℕ, r = 1 ∨ r = 2 →
          Paper.meanSq w r =
            (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then (h a + h b) ^ 2 else 0) /
              (16 * (if r = 1 then (9 : ℝ) else 6)) := by
        intro r hr
        unfold Paper.meanSq
        rw [card_mt2_fast, card_rank_mt2_fast r hr]
        congr 1
        · rw [← Equiv.sum_comp mt2Equiv]
          refine Finset.sum_congr rfl fun a _ => ?_
          rw [Finset.sum_filter, ← Equiv.sum_comp mt2Equiv]
          rw [← Equiv.sum_comp (xor16_involutive a).toPerm]
          refine Finset.sum_congr rfl fun b _ => ?_
          change (if (mt2OfFin (xor16 a b)).rank = r then w (mt2OfFin a) (mt2OfFin a + mt2OfFin (xor16 a b)) ^ 2 else 0) = _
          rw [mt2_rank_eq_rk2Nat, mt2OfFin_add, xor16_involutive a b]
          split_ifs with hcond
          · have hne : mt2OfFin a ≠ mt2OfFin b := by
              intro heq
              have hab : a = b := mt2Equiv.injective heq
              subst hab
              have h00 := xor16_self_rk0 a
              rcases hr with rfl | rfl <;> omega
            rw [hfw, if_neg hne]
          · rfl
        · rcases hr with rfl | rfl <;> norm_num
      rw [hmean 1 (Or.inl rfl), hmean 2 (Or.inr rfl)]
      norm_num
      have hdeg1 : ∀ a : Fin 16, (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then (1 : ℝ) else 0) = 9 := by
        intro a; have : (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then (1 : ℕ) else 0) = 9 := by revert a; decide
        exact_mod_cast this
      have hdeg2 : ∀ a : Fin 16, (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 2 then (1 : ℝ) else 0) = 6 := by
        intro a; have : (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 2 then (1 : ℕ) else 0) = 6 := by revert a; decide
        exact_mod_cast this
      have hxor_sym : ∀ a b : Fin 16, xor16 a b = xor16 b a := by decide
      have hxor_zero : ∀ a b : Fin 16, rk2Nat (xor16 a b).1 = 0 ↔ a = b := by decide
      have hexp : ∀ r : ℕ, (r = 1 ∨ r = 2) →
          (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then (h a + h b) ^ 2 else 0) =
            2 * (if r = 1 then (9 : ℝ) else 6) * (∑ a : Fin 16, h a ^ 2) +
            2 * (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then h a * h b else 0) := by
        intro r hr
        have h1 : ∀ a b : Fin 16, (if rk2Nat (xor16 a b).1 = r then (h a + h b) ^ 2 else 0) =
            (if rk2Nat (xor16 a b).1 = r then h a ^ 2 else 0) +
            (if rk2Nat (xor16 a b).1 = r then h b ^ 2 else 0) +
            2 * (if rk2Nat (xor16 a b).1 = r then h a * h b else 0) := by
          intro a b; split_ifs <;> ring
        simp_rw [h1, Finset.sum_add_distrib, ← Finset.mul_sum]
        have hha : (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then h a ^ 2 else 0) =
            (if r = 1 then (9 : ℝ) else 6) * ∑ a : Fin 16, h a ^ 2 := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun a _ => ?_
          have : (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then h a ^ 2 else 0) =
              (∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then (1 : ℝ) else 0) * h a ^ 2 := by
            rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun b _ => by split_ifs <;> ring
          rw [this]
          rcases hr with rfl | rfl
          · rw [hdeg1 a]; norm_num
          · rw [hdeg2 a]; norm_num
        have hhb : (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then h b ^ 2 else 0) =
            (if r = 1 then (9 : ℝ) else 6) * ∑ a : Fin 16, h a ^ 2 := by
          rw [Finset.sum_comm]; simp_rw [hxor_sym]; exact hha
        rw [hha, hhb]; ring
      have hp2 : ∀ a b : Fin 16,
          (if rk2Nat (xor16 a b).1 = 0 then (9 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then 1 else -3) =
            ∑ m : Fin 16, if rk2Nat m.1 = 1 then chi2_16 m a * chi2_16 m b else 0 := by
        intro a b
        have hint : (if rk2Nat (xor16 a b).1 = 0 then (9 : ℤ) else if rk2Nat (xor16 a b).1 = 1 then 1 else -3) =
            ∑ m : Fin 16, if rk2Nat m.1 = 1 then
              (if ((((m.1 / 8) % 2) * ((a.1 / 8) % 2) + ((m.1 / 4) % 2) * ((a.1 / 4) % 2) +
                   ((m.1 / 2) % 2) * ((a.1 / 2) % 2) + (m.1 % 2) * (a.1 % 2)) % 2) == 0 then (1 : ℤ) else -1) *
              (if ((((m.1 / 8) % 2) * ((b.1 / 8) % 2) + ((m.1 / 4) % 2) * ((b.1 / 4) % 2) +
                   ((m.1 / 2) % 2) * ((b.1 / 2) % 2) + (m.1 % 2) * (b.1 % 2)) % 2) == 0 then (1 : ℤ) else -1)
            else 0 := by
          revert a b; decide
        have hcast : ((if rk2Nat (xor16 a b).1 = 0 then (9 : ℤ) else if rk2Nat (xor16 a b).1 = 1 then 1 else -3) : ℝ) =
            ((∑ m : Fin 16, if rk2Nat m.1 = 1 then
              (if ((((m.1 / 8) % 2) * ((a.1 / 8) % 2) + ((m.1 / 4) % 2) * ((a.1 / 4) % 2) +
                   ((m.1 / 2) % 2) * ((a.1 / 2) % 2) + (m.1 % 2) * (a.1 % 2)) % 2) == 0 then (1 : ℤ) else -1) *
              (if ((((m.1 / 8) % 2) * ((b.1 / 8) % 2) + ((m.1 / 4) % 2) * ((b.1 / 4) % 2) +
                   ((m.1 / 2) % 2) * ((b.1 / 2) % 2) + (m.1 % 2) * (b.1 % 2)) % 2) == 0 then (1 : ℤ) else -1)
            else 0 : ℤ) : ℝ) := by exact_mod_cast hint
        simpa [chi2_16] using hcast
      have hP2_nn : 0 ≤ ∑ a : Fin 16, ∑ b : Fin 16,
          (if rk2Nat (xor16 a b).1 = 0 then (9 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then 1 else -3) * (h a * h b) := by
        have hEq : (∑ a : Fin 16, ∑ b : Fin 16,
            (if rk2Nat (xor16 a b).1 = 0 then (9 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then 1 else -3) * (h a * h b)) =
            ∑ m : Fin 16, if rk2Nat m.1 = 1 then (∑ a : Fin 16, chi2_16 m a * h a) ^ 2 else 0 := by
          simp_rw [hp2, Finset.sum_mul]
          symm
          calc (∑ m : Fin 16, if rk2Nat m.1 = 1 then (∑ a : Fin 16, chi2_16 m a * h a) ^ 2 else 0)
              = ∑ m : Fin 16, ∑ a : Fin 16, ∑ b : Fin 16,
                  if rk2Nat m.1 = 1 then (chi2_16 m a * chi2_16 m b) * (h a * h b) else 0 := by
                refine Finset.sum_congr rfl fun m _ => ?_
                by_cases hm : rk2Nat m.1 = 1
                · simp only [if_pos hm, sq, Finset.sum_mul, Finset.mul_sum]
                  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
                · simp [if_neg hm]
            _ = ∑ a : Fin 16, ∑ b : Fin 16, ∑ m : Fin 16,
                  (if rk2Nat m.1 = 1 then chi2_16 m a * chi2_16 m b else 0) * (h a * h b) := by
                rw [Finset.sum_comm]
                refine Finset.sum_congr rfl fun a _ => ?_
                rw [Finset.sum_comm]
                refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun m _ => by
                  split_ifs <;> ring
        rw [hEq]
        exact Finset.sum_nonneg fun m _ => by split_ifs; exact sq_nonneg _; exact le_rfl
      have hN_nn : 0 ≤ ∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then h a * h b else 0 :=
        Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun b _ => by
          split_ifs; exact mul_nonneg (hh0 a) (hh0 b); exact le_rfl
      have hdiag : (9 : ℝ) * ∑ a : Fin 16, h a ^ 2 =
          ∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 0 then 9 * (h a * h b) else 0 := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Finset.sum_eq_single a]
        · rw [if_pos ((hxor_zero a a).2 rfl)]; ring
        · intro b _ hba; rw [if_neg (fun h => hba ((hxor_zero a b).1 h).symm)]
        · intro ha; exact absurd (mem_univ a) ha
      have hcomb : (∑ a : Fin 16, ∑ b : Fin 16,
          (if rk2Nat (xor16 a b).1 = 0 then (9 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then 1 else -3) * (h a * h b)) =
          9 * (∑ a : Fin 16, h a ^ 2) +
          (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then h a * h b else 0) -
          3 * (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 2 then h a * h b else 0) := by
        have hpart : ∀ a b : Fin 16,
            (if rk2Nat (xor16 a b).1 = 0 then (9 : ℝ) else if rk2Nat (xor16 a b).1 = 1 then 1 else -3) * (h a * h b) =
              (if rk2Nat (xor16 a b).1 = 0 then 9 * (h a * h b) else 0) +
              (if rk2Nat (xor16 a b).1 = 1 then h a * h b else 0) -
              3 * (if rk2Nat (xor16 a b).1 = 2 then h a * h b else 0) := by
          intro a b
          have hrk : rk2Nat (xor16 a b).1 = 0 ∨ rk2Nat (xor16 a b).1 = 1 ∨ rk2Nat (xor16 a b).1 = 2 := by
            revert a b; decide
          rcases hrk with h0 | h1 | h2
          · simp [h0]
          · simp [h1]
          · simp [h2]
        simp_rw [hpart, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
        rw [← hdiag]
      rw [hexp 1 (Or.inl rfl), hexp 2 (Or.inr rfl)]
      norm_num
      linarith
    unfold Paper.distAtRank
    rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 3 / 2)]
    exact Real.sqrt_le_sqrt hsq_le

/-! ### Negative Control 2: Explicit 5-Edge 2-Hub `R`-Tree on `Mt 2` Beating `3/2` (`124/77 > 3/2`) -/

private def inS1_16 (x : Fin 16) : ℕ :=
  if x.1 == 0 || x.1 == 2 || x.1 == 4 || x.1 == 8 || x.1 == 10 || x.1 == 11 || x.1 == 12 || x.1 == 13 || x.1 == 14
  then 1 else 0

private def isLeaf_16 (x : Fin 16) : ℕ :=
  if x.1 == 8 || x.1 == 14 || x.1 == 3 || x.1 == 5 then 1 else 0

private def treeDist16 (x y : Fin 16) : ℕ :=
  if x == y then 0 else
    (if inS1_16 x != inS1_16 y then 1 else 0) + 2 * isLeaf_16 x + 2 * isLeaf_16 y

/-- **Negative Control 2:** On `Mat_2(F_2)`, the explicit 5-edge 2-hub `R`-tree satisfies exact
`0`-hyperbolicity AND strictly beats the Hilbert `√(3/2)` ceiling (`D(2)^2 / D(1)^2 = 124/77 > 3/2`). -/
theorem neg_ctrl_two_hub_tree_beats_3_2 :
    ∃ w : Nc.Flag.Mt 2 → Nc.Flag.Mt 2 → ℝ,
      IsZeroHyperbolic w ∧ √(3 / 2 : ℝ) * Paper.distAtRank w 1 < Paper.distAtRank w 2 := by
  let w : Mt 2 → Mt 2 → ℝ := fun a b => (treeDist16 (mt2Equiv.symm a) (mt2Equiv.symm b) : ℝ)
  refine ⟨w, ?_, ?_⟩
  · intro a b c d
    have hnat : ∀ x y z u : Fin 16,
        treeDist16 x y + treeDist16 z u ≤ max (treeDist16 x z + treeDist16 y u) (treeDist16 x u + treeDist16 y z) := by
      intro x y z u
      let cls (v : Fin 16) : Fin 6 :=
        if v.1 = 8 then 1 else if v.1 = 14 then 2 else if v.1 = 3 then 3 else if v.1 = 5 then 4
        else if inS1_16 v = 1 then 0 else 5
      let dCls (i j : Fin 6) : ℕ :=
        if i = j then 0 else
          let side (k : Fin 6) : ℕ := if k.1 = 0 || k.1 = 1 || k.1 = 2 then 1 else 0
          let lf (k : Fin 6) : ℕ := if k.1 = 1 || k.1 = 2 || k.1 = 3 || k.1 = 4 then 1 else 0
          (if side i != side j then 1 else 0) + 2 * lf i + 2 * lf j
      have hfactor : ∀ v1 v2 : Fin 16, treeDist16 v1 v2 = dCls (cls v1) (cls v2) := by decide
      rw [hfactor x y, hfactor z u, hfactor x z, hfactor y u, hfactor x u, hfactor y z]
      have h6 : ∀ i j k l : Fin 6, dCls i j + dCls k l ≤ max (dCls i k + dCls j l) (dCls i l + dCls j k) := by decide
      exact h6 (cls x) (cls y) (cls z) (cls u)
    have hcast := hnat (mt2Equiv.symm a) (mt2Equiv.symm b) (mt2Equiv.symm c) (mt2Equiv.symm d)
    dsimp [w]
    exact_mod_cast hcast
  · have hmean : ∀ r : ℕ, r = 1 ∨ r = 2 →
        Paper.meanSq w r =
          ((∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then (treeDist16 a b) ^ 2 else 0 : ℕ) : ℝ) /
            (16 * (if r = 1 then (9 : ℝ) else 6)) := by
      intro r hr
      unfold Paper.meanSq
      rw [card_mt2_fast, card_rank_mt2_fast r hr]
      congr 1
      · rw [← Equiv.sum_comp mt2Equiv]
        have hsum : (∑ a : Fin 16, ∑ W ∈ univ.filter (fun W : Mt 2 => W.rank = r), w (mt2Equiv a) (mt2Equiv a + W) ^ 2) =
            ∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = r then (treeDist16 a b : ℝ) ^ 2 else 0 := by
          refine Finset.sum_congr rfl fun a _ => ?_
          rw [Finset.sum_filter, ← Equiv.sum_comp mt2Equiv]
          rw [← Equiv.sum_comp (xor16_involutive a).toPerm]
          refine Finset.sum_congr rfl fun b _ => ?_
          change (if (mt2OfFin (xor16 a b)).rank = r then
            (treeDist16 (mt2Equiv.symm (mt2OfFin a)) (mt2Equiv.symm (mt2OfFin a + mt2OfFin (xor16 a b))) : ℝ) ^ 2 else 0) = _
          rw [mt2_rank_eq_rk2Nat, mt2OfFin_add, xor16_involutive a b,
            show mt2Equiv.symm (mt2OfFin a) = a from Equiv.symm_apply_apply mt2Equiv a,
            show mt2Equiv.symm (mt2OfFin b) = b from Equiv.symm_apply_apply mt2Equiv b]
        rw [hsum]
        push_cast; rfl
      · rcases hr with rfl | rfl <;> norm_num
    have hs1 : (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 1 then (treeDist16 a b) ^ 2 else 0) = 462 := by
      decide
    have hs2 : (∑ a : Fin 16, ∑ b : Fin 16, if rk2Nat (xor16 a b).1 = 2 then (treeDist16 a b) ^ 2 else 0) = 496 := by
      decide
    unfold Paper.distAtRank
    rw [hmean 1 (Or.inl rfl), hmean 2 (Or.inr rfl), hs1, hs2]
    rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 3 / 2)]
    apply Real.sqrt_lt_sqrt (by norm_num)
    norm_num

end Cat0Solution
