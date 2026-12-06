/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
Cat0Challenge.lean -- Public Challenge Statements for Paper #75 (vpvnp_cat0_contraction),
extending Anthropic's `VP ≠ VNP Over Every Field` (commit db8472ee).
-/
import Statement
import Paper.Alternative
import Paper.Approximate

open MvPolynomial

universe u

namespace Cat0Solution

/-- Classical Schoenberg negative-type condition on a finite metric space `(V, w)`:
for every balanced weight vector `∑ x_v = 0`, `∑_{a, b} x_a x_b w(a, b) ≤ 0`.
Subsumes every Hilbert space, every `L^1` space, every `L^p` (`1 ≤ p ≤ 2`), every `R`-tree
(rank-1 Bruhat-Tits building `B(SL_2)`), every ultrametric, every hyperbolic space `H^n`,
and every `CAT(0)` cube complex with its `ℓ_1` metric. -/
def IsNegativeType {V : Type*} [Fintype V] (w : V → V → ℝ) : Prop :=
  ∀ x : V → ℝ, (∑ v : V, x v) = 0 → ∑ a : V, ∑ b : V, x a * x b * w a b ≤ 0

/-- Buneman's 4-point `0`-hyperbolicity condition characterizing `R`-tree / rank-1 Bruhat-Tits metrics. -/
def IsZeroHyperbolic {V : Type*} (w : V → V → ℝ) : Prop :=
  ∀ a b c d : V, w a b + w c d ≤ max (w a c + w b d) (w a d + w b c)

/-- Ultrametric strong triangle inequality (non-Archimedean valuation metrics). -/
def IsUltrametric {V : Type*} (w : V → V → ℝ) : Prop :=
  (∀ a, w a a = 0) ∧ (∀ a b, 0 ≤ w a b) ∧ (∀ a b, w a b = w b a) ∧
  (∀ a b c, w a c ≤ max (w a b) (w b c))

/-- Weighted star-tree metric `d(a, b) = f(a) + f(b)` (`a ≠ b`, `f ≥ 0`). -/
def IsStarTreeMetric {V : Type*} [DecidableEq V] (w : V → V → ℝ) : Prop :=
  ∃ f : V → ℝ, (∀ v, 0 ≤ f v) ∧ ∀ a b, w a b = if a = b then 0 else f a + f b

/-- Genuine geometric `CAT(-κ)` (`κ > 0`) isometric embeddability via the exact hyperbolic
midpoint comparison inequality in `H^2(-κ)` (`cosh(√κ d(z, m)) cosh(√κ d(x, y)/2) ≤ (cosh(√κ d(z, x)) + cosh(√κ d(z, y)))/2`).
Subsumes all real hyperbolic spaces `H^n` at arbitrary per-price scale `κ > 0`. -/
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

/-- **Theorem 1 (Sharp `μ = 3` Negative-Type Collapse):**
If every price over `K` on `Mat_3(F_2)` is of negative type (subsuming all `L^1`, `L^p` for `1 ≤ p ≤ 2`,
`R`-trees, ultrametrics, `H^n`, and `ℓ_1` CAT(0) cube complexes), then `Paper.Contracting K` holds
automatically, upgrading `Approximates (hc K m)` to `2^(c (log_2 m)^2 / log_2 log_2 m)`. -/
theorem negType3_forces_contracting_and_upgrade (K : Type) [Field K]
    (hNT : AllPricesNegativeType3 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := sorry

/-- **Theorem 2 (`R`-Tree / `0`-Hyperbolic / Rank-1 Bruhat-Tits Collapse at `μ = 3`):** -/
theorem tree3_forces_contracting_and_upgrade (K : Type) [Field K]
    (hTree : AllPricesTree3 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := sorry

/-- **Theorem 3 (Strictly Negatively Curved `CAT(-κ)` Collapse at `μ = 3`, arbitrary per-price `κ > 0`):** -/
theorem catNegKappa3_forces_contracting_and_upgrade (K : Type) [Field K]
    (hCat : AllPricesCatNegKappa3 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := sorry

/-- **Theorem 4 (Constructive Timan-Vestfrid / Lemin Finite Ultrametric Hilbert Embedding):**
Every ultrametric on a finite type embeds isometrically into `EuclideanSpace ℝ (Fin d)`. -/
theorem finite_ultrametric_embeds_euclidean {V : Type*} [Fintype V] [DecidableEq V]
    (w : V → V → ℝ) (hw : IsUltrametric w) :
    ∃ (d : ℕ) (f : V → EuclideanSpace ℝ (Fin d)), ∀ a b, dist (f a) (f b) = w a b := sorry

/-- **Theorem 5 (Constructive `μ = 2, s = √(3/2)` Ultrametric Contraction & Upgrade):** -/
theorem ultrametric2_contracts_and_upgrades (K : Type) [Field K]
    (hUlt : AllPricesUltrametric2 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := sorry

/-- **Theorem 6 (Constructive `P + N` Star-Tree Contraction at `μ = 2, s = √(3/2)` & Upgrade):** -/
theorem starTree2_contracts_and_upgrades (K : Type) [Field K]
    (hStar : AllPricesStarTree2 K) :
    Paper.Contracting K ∧
      ∃ c : ℝ, 0 < c ∧ ∃ m₀ : ℕ, ∀ m ≥ m₀, ∀ s : ℕ,
        Statement.Approximates (Statement.hc K m) s →
          (2 : ℝ) ^ (c * Real.logb 2 m ^ 2 / Real.logb 2 (Real.logb 2 m)) < s := sorry

/-- **Negative Control 1:** The rank metric `√rk(A - B)` on `Mat_3(F_2)` strictly violates negative type. -/
theorem neg_ctrl_rank_mt3_violates_negType :
    ¬ IsNegativeType (fun a b : Nc.Flag.Mt 3 => √(((a - b).rank : ℕ) : ℝ)) := sorry

/-- **Negative Control 2:** On `Mat_2(F_2)`, an explicit 5-edge 2-hub `R`-tree satisfies exact
`0`-hyperbolicity AND strictly beats the Hilbert `√(3/2)` ceiling (`124/77 > 3/2`). -/
theorem neg_ctrl_two_hub_tree_beats_3_2 :
    ∃ w : Nc.Flag.Mt 2 → Nc.Flag.Mt 2 → ℝ,
      IsZeroHyperbolic w ∧ √(3 / 2 : ℝ) * Paper.distAtRank w 1 < Paper.distAtRank w 2 := sorry

end Cat0Solution
