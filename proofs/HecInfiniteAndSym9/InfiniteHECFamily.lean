/-
  InfiniteHECFamily.lean
  Universal All-N Holographic Entropy Cone (HEC) Infinite Family in Standalone Lean 4.36.0.

  Proves:
    1. Universal One-Step MMI Contraction Gadget (`f_mmi`) and exact 3-cube contraction.
    2. Universal Contraction-Preserving Telescoping Gluing Operator `G^k(I_0)` for ALL `k : Nat`,
       preserving purifier `0`, all `N_0 + k` boundary occurrence vectors, and all-pairs
       weighted Hamming contraction over arbitrary finite nonnegative-weighted graphs
       `(V, verts, w, bdry)` in ANY `OrderedAddCommMonoid W` (covering `ℝ≥0`, `ℚ≥0`, `ℕ`).
    3. Canonical Closed-Form All-`N` Family `G^k(C_5)` for ALL `k : Nat` (`N = 5 + k`,
       covering every integer `N ≥ 5`, both even and odd `N`):
         - `infinite_hec_family_soundness` (general `OrderedAddCommMonoid W`)
         - `infinite_hec_family_soundness_nat` and `infinite_hec_family_soundness_QNonneg`
         - `infinite_hec_family_all_pair_sep` (strictly non-lift: all `(N+1) choose 2` pairs separated)
         - `infinite_hec_family_superbalanced` (0 Bell-pair violations for all `k : Nat`)
         - `infinite_hec_family_vsep_violates` (`dot(G^k(C_5), v_sep k) = -1 < 0` for all `k : Nat`)
         - `infinite_hec_family_vsep_satisfies_SA_SSA_MMI` (passes all SA, SSA, MMI for all `k : Nat`)
    4. Three broken-model negative controls (`neg_ctrl_1_tampered_mmi_gadget_fails`,
       `neg_ctrl_2_trivial_lift_fails_all_pair_sep`, `neg_ctrl_3_tampered_vsep_violates_mmi`).

  Honest Scope: For `k ≥ 1`, `G^k(C_5)` is a glued sum `C_5 + ∑ MMI_t` with exact term
  cancellation (valid, superbalanced, strictly non-lift, SA+SSA+MMI-separating for all `N ≥ 5`,
  and NOT claimed to be an extreme facet for `k ≥ 1`).

  Strictly kernel-checked, zero compiler warnings, standard core axioms only.
-/

import HECArbitraryGraph
import ScaledContractionSoundness

namespace InfiniteHECFamily
open HECArbitraryGraph
open ScaledContractionSoundness

/-! ### Section 1: One-Step MMI Contraction Gadget (`f_mmi`) -/

def bdist1 (a b : Bool) : Nat := if a != b then 1 else 0

/-- Closed-form MMI contraction gadget `f_mmi : {0,1}^3 → {0,1}^4`:
    `(z, u, v) ↦ (z ∧ v ∧ ¬u, z ∧ u ∧ ¬v, u ∧ v ∧ ¬z, z ∨ u ∨ v)`. -/
def f_mmi (z u v : Bool) : Bool × Bool × Bool × Bool :=
  (z && v && !u, z && u && !v, u && v && !z, z || u || v)

def bdist4 (a b : Bool × Bool × Bool × Bool) : Nat :=
  bdist1 a.1 b.1 + bdist1 a.2.1 b.2.1 + bdist1 a.2.2.1 b.2.2.1 + bdist1 a.2.2.2 b.2.2.2

/-- Exact 3-cube all-pairs contraction for `f_mmi`. -/
theorem f_mmi_contraction :
    ∀ (z u v z' u' v' : Bool),
      bdist4 (f_mmi z u v) (f_mmi z' u' v') ≤ bdist1 z z' + bdist1 u u' + bdist1 v v' := by
  decide

theorem f_mmi_zero : f_mmi false false false = (false, false, false, false) := rfl
theorem f_mmi_Q : f_mmi true false true = (true, false, false, true) := rfl
theorem f_mmi_P : f_mmi true true false = (false, true, false, true) := rfl
theorem f_mmi_X : f_mmi false true true = (false, false, true, true) := rfl

/-! ### Section 2: BitVec & WeightedDist Decomposition Helpers -/

theorem weightedDist_eq_sum {k : Nat} (wt : Fin k → Nat) (x y : BitVec k) :
    weightedDist wt x y =
      natListSum (fun i : Fin k => if x.getLsbD i.val != y.getLsbD i.val then wt i else 0)
        (List.finRange k) := rfl

theorem natListSum_finRange_succ {n : Nat} (f : Fin (n + 1) → Nat) :
    natListSum f (List.finRange (n + 1)) =
      natListSum (fun i : Fin n => f i.castSucc) (List.finRange n) + f (Fin.last n) := by
  rw [finRange_eq_castSucc_append_last, natListSum_append]
  simp only [natListSum, Nat.add_zero]
  rw [natListSum_map]

theorem natListSum_finRange_add2 {n : Nat} (f : Fin (n + 2) → Nat) :
    natListSum f (List.finRange (n + 2)) =
      natListSum (fun i : Fin n => f ⟨i.val, by omega⟩) (List.finRange n) +
      f ⟨n, by omega⟩ + f ⟨n + 1, by omega⟩ := by
  rw [natListSum_finRange_succ, natListSum_finRange_succ]
  rfl

theorem natListSum_finRange_add4 {n : Nat} (f : Fin (n + 4) → Nat) :
    natListSum f (List.finRange (n + 4)) =
      natListSum (fun i : Fin n => f ⟨i.val, by omega⟩) (List.finRange n) +
      f ⟨n, by omega⟩ + f ⟨n + 1, by omega⟩ + f ⟨n + 2, by omega⟩ + f ⟨n + 3, by omega⟩ := by
  rw [natListSum_finRange_succ, natListSum_finRange_succ,
      natListSum_finRange_succ, natListSum_finRange_succ]
  rfl

/-! ### Section 3: Universal Contraction-Preserving Telescoping Gluing Operator `G^k(I_0)` -/

/-- A bundled contraction-certified HEC inequality state ready for MMI-gluing:
    - `N` parties (`Fin N`, purifier `N`), `m` LHS terms, `n + 1` unit-weight RHS terms,
    - Distinguished disjoint subsets `Q, P : Fin N → Bool` whose union `Q ∪ P` is the
      last RHS term `J (Fin.last n)`,
    - A verified contraction map `f : BitVec m → BitVec (n + 1)`. -/
structure GlueState where
  N : Nat
  m : Nat
  n : Nat
  I : Fin m → (Fin N → Bool)
  α : Fin m → Nat
  J : Fin (n + 1) → (Fin N → Bool)
  Q : Fin N → Bool
  P : Fin N → Bool
  hDisj : ∀ p : Fin N, ¬ (Q p = true ∧ P p = true)
  hLast : ∀ p : Fin N, J (Fin.last n) p = (Q p || P p)
  f : BitVec m → BitVec (n + 1)
  hZero : f 0 = 0
  hBdry : ∀ p : Fin N, f (occBitVec I p) = occBitVec J p
  hContr : ∀ x y : BitVec m, weightedDist (fun _ => 1) (f x) (f y) ≤ weightedDist α x y

/-- Extend a subset `S : Fin N → Bool` to `Fin (N + 1) → Bool` by setting the new party `N` to `b`. -/
def extSub {N : Nat} (S : Fin N → Bool) (b : Bool) (p : Fin (N + 1)) : Bool :=
  if h : p.val < N then S ⟨p.val, h⟩ else b

/-- Singleton subset `{Fin.last N}` on `Fin (N + 1)`. -/
def lastSingleton (N : Nat) (p : Fin (N + 1)) : Bool :=
  decide (p.val = N)

/-- One-step MMI gluing operator on any `GlueState`:
    adds 1 new party `X = Fin.last N`, 2 unit-weight LHS terms (`P ∪ {X}`, `Q ∪ {X}`),
    and replaces the last RHS term `Q ∪ P` with 4 unit-weight RHS terms
    (`Q`, `P`, `{X}`, `Q ∪ P ∪ {X}`). -/
def glueStep (st : GlueState) : GlueState where
  N := st.N + 1
  m := st.m + 2
  n := st.n + 3
  I := fun i =>
    if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
    else if i.val = st.m then extSub st.P true
    else extSub st.Q true
  α := fun i =>
    if h : i.val < st.m then st.α ⟨i.val, h⟩ else 1
  J := fun j =>
    if h : j.val < st.n then extSub (st.J ⟨j.val, by omega⟩) false
    else if j.val = st.n then extSub st.Q false
    else if j.val = st.n + 1 then extSub st.P false
    else if j.val = st.n + 2 then lastSingleton st.N
    else extSub (fun q => st.Q q || st.P q) true
  Q := extSub (fun q => st.Q q || st.P q) false
  P := lastSingleton st.N
  hDisj := by
    intro p h
    rcases h with ⟨hQ, hP⟩
    unfold extSub at hQ
    unfold lastSingleton at hP
    by_cases hp : p.val < st.N
    · simp only [decide_eq_true_eq] at hP
      omega
    · simp only [hp, ↓reduceDIte] at hQ
      exact Bool.false_ne_true hQ
  hLast := by
    intro p
    simp only [Fin.last]
    have h1 : ¬ (st.n + 3 < st.n) := by omega
    have h2 : ¬ (st.n + 3 = st.n) := by omega
    have h3 : ¬ (st.n + 3 = st.n + 1) := by omega
    have h4 : ¬ (st.n + 3 = st.n + 2) := by omega
    simp only [h1, h2, h3, h4, ↓reduceDIte, ↓reduceIte, extSub, lastSingleton]
    by_cases hp : p.val < st.N
    · have hne : p.val ≠ st.N := by omega
      simp [hp, hne]
    · have heq : p.val = st.N := by omega
      simp [heq]
  f := fun x =>
    let x0 : BitVec st.m := packBits (fun i : Fin st.m => x.getLsbD i.val)
    let y0 : BitVec (st.n + 1) := st.f x0
    let z := y0.getLsbD st.n
    let u := x.getLsbD st.m
    let v := x.getLsbD (st.m + 1)
    let out := f_mmi z u v
    packBits (fun j : Fin (st.n + 4) =>
      if j.val < st.n then y0.getLsbD j.val
      else if j.val = st.n then out.1
      else if j.val = st.n + 1 then out.2.1
      else if j.val = st.n + 2 then out.2.2.1
      else out.2.2.2)
  hZero := by
    apply BitVec.eq_of_getLsbD_eq
    intro idx hidx
    let fj : Fin (st.n + 4) := ⟨idx, hidx⟩
    change (packBits _).getLsbD fj.val = (0 : BitVec (st.n + 4)).getLsbD idx
    rw [getLsbD_packBits]
    have hx0 : (packBits (fun i : Fin st.m => (0 : BitVec (st.m + 2)).getLsbD i.val)) = 0 := by
      apply BitVec.eq_of_getLsbD_eq
      intro k hk
      let fk : Fin st.m := ⟨k, hk⟩
      change (packBits _).getLsbD fk.val = (0 : BitVec st.m).getLsbD k
      rw [getLsbD_packBits]; simp
    rw [hx0, st.hZero]
    by_cases h1 : fj.val < st.n
    · simp [h1]
    · simp only [h1, ↓reduceIte]
      by_cases h2 : fj.val = st.n
      · simp [h2, f_mmi_zero]
      · simp only [h2, ↓reduceIte]
        by_cases h3 : fj.val = st.n + 1
        · simp [h3, f_mmi_zero]
        · simp only [h3, ↓reduceIte]
          by_cases h4 : fj.val = st.n + 2 <;> simp [h4, f_mmi_zero]
  hBdry := by
    intro p
    apply BitVec.eq_of_getLsbD_eq
    intro idx hidx
    let fj : Fin (st.n + 4) := ⟨idx, hidx⟩
    change (packBits _).getLsbD fj.val = (occBitVec _ p).getLsbD fj.val
    rw [getLsbD_packBits]
    have hR : (occBitVec (fun j : Fin (st.n + 4) =>
        if h : j.val < st.n then extSub (st.J ⟨j.val, by omega⟩) false
        else if j.val = st.n then extSub st.Q false
        else if j.val = st.n + 1 then extSub st.P false
        else if j.val = st.n + 2 then lastSingleton st.N
        else extSub (fun q => st.Q q || st.P q) true) p).getLsbD fj.val =
      (if h : fj.val < st.n then extSub (st.J ⟨fj.val, by omega⟩) false p
       else if fj.val = st.n then extSub st.Q false p
       else if fj.val = st.n + 1 then extSub st.P false p
       else if fj.val = st.n + 2 then lastSingleton st.N p
       else extSub (fun q => st.Q q || st.P q) true p) := by
      unfold occBitVec
      rw [getLsbD_packBits]
      by_cases h1 : fj.val < st.n
      · simp only [h1, ↓reduceDIte]
      · simp only [h1, ↓reduceDIte]
        by_cases h2 : fj.val = st.n
        · simp only [h2, ↓reduceIte]
        · simp only [h2, ↓reduceIte]
          by_cases h3 : fj.val = st.n + 1
          · simp only [h3, ↓reduceIte]
          · simp only [h3, ↓reduceIte]
            by_cases h4 : fj.val = st.n + 2 <;> simp only [h4, ↓reduceIte]
    rw [hR]
    by_cases hp : p.val < st.N
    · let p0 : Fin st.N := ⟨p.val, hp⟩
      have hx0 : packBits (fun i : Fin st.m =>
          (occBitVec (fun i : Fin (st.m + 2) =>
            if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
            else if i.val = st.m then extSub st.P true
            else extSub st.Q true) p).getLsbD i.val) = occBitVec st.I p0 := by
        apply BitVec.eq_of_getLsbD_eq
        intro k hk
        let fk : Fin st.m := ⟨k, hk⟩
        let fk' : Fin (st.m + 2) := ⟨k, by omega⟩
        change (packBits _).getLsbD fk.val = (occBitVec st.I p0).getLsbD fk.val
        rw [getLsbD_packBits]
        change (occBitVec _ p).getLsbD fk'.val = (occBitVec st.I p0).getLsbD fk.val
        unfold occBitVec
        rw [getLsbD_packBits, getLsbD_packBits]
        simp only [fk', hk, ↓reduceDIte, extSub, hp]
        rfl
      have hu : (occBitVec (fun i : Fin (st.m + 2) =>
          if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
          else if i.val = st.m then extSub st.P true
          else extSub st.Q true) p).getLsbD st.m = st.P p0 := by
        let fm : Fin (st.m + 2) := ⟨st.m, by omega⟩
        change (occBitVec _ p).getLsbD fm.val = st.P p0
        rw [occBitVec, getLsbD_packBits]
        have h1 : ¬ (st.m < st.m) := by omega
        simp only [fm, h1, ↓reduceDIte, ↓reduceIte, extSub, hp]
        rfl
      have hv : (occBitVec (fun i : Fin (st.m + 2) =>
          if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
          else if i.val = st.m then extSub st.P true
          else extSub st.Q true) p).getLsbD (st.m + 1) = st.Q p0 := by
        let fm1 : Fin (st.m + 2) := ⟨st.m + 1, by omega⟩
        change (occBitVec _ p).getLsbD fm1.val = st.Q p0
        rw [occBitVec, getLsbD_packBits]
        have h1 : ¬ (st.m + 1 < st.m) := by omega
        have h2 : ¬ (st.m + 1 = st.m) := by omega
        simp only [fm1, h1, h2, ↓reduceDIte, ↓reduceIte, extSub, hp]
        rfl
      have hz : (st.f (occBitVec st.I p0)).getLsbD st.n = (st.Q p0 || st.P p0) := by
        rw [st.hBdry p0]
        let flast : Fin (st.n + 1) := Fin.last st.n
        change (occBitVec st.J p0).getLsbD flast.val = _
        rw [occBitVec, getLsbD_packBits]
        exact st.hLast p0
      rw [hx0, hu, hv, hz]
      by_cases hlt : idx < st.n
      · have hlt' : fj.val < st.n := hlt
        simp only [hlt', ↓reduceIte, ↓reduceDIte, st.hBdry p0, extSub, hp]
        let fk : Fin (st.n + 1) := ⟨idx, by omega⟩
        change (occBitVec st.J p0).getLsbD fk.val = st.J ⟨idx, by omega⟩ p0
        rw [occBitVec, getLsbD_packBits]
      · simp only [fj, hlt, ↓reduceIte, ↓reduceDIte, extSub, hp, lastSingleton]
        have hneN : p.val ≠ st.N := by omega
        have hdisj := st.hDisj p0
        cases hQp : st.Q p0 <;> cases hPp : st.P p0
        · simp [f_mmi_zero, hneN]
        · simp [f_mmi_P, hneN]
        · simp [f_mmi_Q, hneN]
        · exact absurd ⟨hQp, hPp⟩ hdisj
    · have hpN : p.val = st.N := by omega
      have hx0 : packBits (fun i : Fin st.m =>
          (occBitVec (fun i : Fin (st.m + 2) =>
            if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
            else if i.val = st.m then extSub st.P true
            else extSub st.Q true) p).getLsbD i.val) = 0 := by
        apply BitVec.eq_of_getLsbD_eq
        intro k hk
        let fk : Fin st.m := ⟨k, hk⟩
        let fk' : Fin (st.m + 2) := ⟨k, by omega⟩
        change (packBits _).getLsbD fk.val = (0 : BitVec st.m).getLsbD k
        rw [getLsbD_packBits]
        change (occBitVec _ p).getLsbD fk'.val = (0 : BitVec st.m).getLsbD k
        unfold occBitVec
        rw [getLsbD_packBits]
        simp [fk', hk, extSub, hp]
      have hu : (occBitVec (fun i : Fin (st.m + 2) =>
          if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
          else if i.val = st.m then extSub st.P true
          else extSub st.Q true) p).getLsbD st.m = true := by
        let fm : Fin (st.m + 2) := ⟨st.m, by omega⟩
        change (occBitVec _ p).getLsbD fm.val = true
        rw [occBitVec, getLsbD_packBits]
        have h1 : ¬ (st.m < st.m) := by omega
        simp only [fm, h1, ↓reduceDIte, ↓reduceIte, extSub, hp]
      have hv : (occBitVec (fun i : Fin (st.m + 2) =>
          if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
          else if i.val = st.m then extSub st.P true
          else extSub st.Q true) p).getLsbD (st.m + 1) = true := by
        let fm1 : Fin (st.m + 2) := ⟨st.m + 1, by omega⟩
        change (occBitVec _ p).getLsbD fm1.val = true
        rw [occBitVec, getLsbD_packBits]
        have h1 : ¬ (st.m + 1 < st.m) := by omega
        have h2 : ¬ (st.m + 1 = st.m) := by omega
        simp only [fm1, h1, h2, ↓reduceDIte, ↓reduceIte, extSub, hp]
      rw [hx0, hu, hv, st.hZero]
      by_cases hlt : idx < st.n
      · simp [fj, hlt, extSub, hp]
      · simp only [fj, hlt, ↓reduceIte, ↓reduceDIte, extSub, lastSingleton, hpN, decide_true]
        by_cases h2 : idx = st.n
        · simp [h2, f_mmi_X]
        · by_cases h3 : idx = st.n + 1
          · simp [h3, f_mmi_X]
          · by_cases h4 : idx = st.n + 2 <;> simp [h2, h3, h4, f_mmi_X]
  hContr := by
    intro x y
    let x0 : BitVec st.m := packBits (fun i : Fin st.m => x.getLsbD i.val)
    let y0 : BitVec st.m := packBits (fun i : Fin st.m => y.getLsbD i.val)
    let fx0 := st.f x0
    let fy0 := st.f y0
    have h0 := st.hContr x0 y0
    have hmmi := f_mmi_contraction (fx0.getLsbD st.n) (x.getLsbD st.m) (x.getLsbD (st.m + 1))
                                   (fy0.getLsbD st.n) (y.getLsbD st.m) (y.getLsbD (st.m + 1))
    let outX := f_mmi (fx0.getLsbD st.n) (x.getLsbD st.m) (x.getLsbD (st.m + 1))
    let outY := f_mmi (fy0.getLsbD st.n) (y.getLsbD st.m) (y.getLsbD (st.m + 1))
    let gx : Fin (st.n + 4) → Bool := fun j =>
      if j.val < st.n then fx0.getLsbD j.val
      else if j.val = st.n then outX.1
      else if j.val = st.n + 1 then outX.2.1
      else if j.val = st.n + 2 then outX.2.2.1
      else outX.2.2.2
    let gy : Fin (st.n + 4) → Bool := fun j =>
      if j.val < st.n then fy0.getLsbD j.val
      else if j.val = st.n then outY.1
      else if j.val = st.n + 1 then outY.2.1
      else if j.val = st.n + 2 then outY.2.2.1
      else outY.2.2.2
    have hRHS :
        weightedDist (fun _ : Fin (st.n + 4) => 1) (packBits gx) (packBits gy) =
        natListSum (fun j : Fin st.n => if fx0.getLsbD j.val != fy0.getLsbD j.val then 1 else 0) (List.finRange st.n) +
        bdist4 outX outY := by
      unfold weightedDist
      rw [natListSum_finRange_add4]
      have hprefix :
          natListSum (fun j : Fin st.n =>
            if (packBits gx).getLsbD j.val != (packBits gy).getLsbD j.val then 1 else 0) (List.finRange st.n) =
          natListSum (fun j : Fin st.n => if fx0.getLsbD j.val != fy0.getLsbD j.val then 1 else 0) (List.finRange st.n) := by
        apply congrArg (fun fn => natListSum fn (List.finRange st.n))
        funext j
        let fj : Fin (st.n + 4) := ⟨j.val, by omega⟩
        change (if (packBits gx).getLsbD fj.val != (packBits gy).getLsbD fj.val then 1 else 0) = _
        rw [getLsbD_packBits, getLsbD_packBits]
        simp [gx, gy, fj, j.isLt]
      rw [hprefix]
      have hn1 : ¬ (st.n + 1 < st.n) := by omega
      have hn2 : ¬ (st.n + 2 < st.n) := by omega
      have hn3 : ¬ (st.n + 3 < st.n) := by omega
      have hb0 : (if (packBits gx).getLsbD (⟨st.n, by omega⟩ : Fin (st.n + 4)).val !=
                      (packBits gy).getLsbD (⟨st.n, by omega⟩ : Fin (st.n + 4)).val then 1 else 0) =
                 bdist1 outX.1 outY.1 := by
        rw [getLsbD_packBits, getLsbD_packBits]; simp [gx, gy, bdist1]
      have hb1 : (if (packBits gx).getLsbD (⟨st.n + 1, by omega⟩ : Fin (st.n + 4)).val !=
                      (packBits gy).getLsbD (⟨st.n + 1, by omega⟩ : Fin (st.n + 4)).val then 1 else 0) =
                 bdist1 outX.2.1 outY.2.1 := by
        rw [getLsbD_packBits, getLsbD_packBits]; simp [gx, gy, bdist1, hn1]
      have hb2 : (if (packBits gx).getLsbD (⟨st.n + 2, by omega⟩ : Fin (st.n + 4)).val !=
                      (packBits gy).getLsbD (⟨st.n + 2, by omega⟩ : Fin (st.n + 4)).val then 1 else 0) =
                 bdist1 outX.2.2.1 outY.2.2.1 := by
        rw [getLsbD_packBits, getLsbD_packBits]; simp [gx, gy, bdist1, hn2]
      have hb3 : (if (packBits gx).getLsbD (⟨st.n + 3, by omega⟩ : Fin (st.n + 4)).val !=
                      (packBits gy).getLsbD (⟨st.n + 3, by omega⟩ : Fin (st.n + 4)).val then 1 else 0) =
                 bdist1 outX.2.2.2 outY.2.2.2 := by
        rw [getLsbD_packBits, getLsbD_packBits]; simp [gx, gy, bdist1, hn3]
      rw [hb0, hb1, hb2, hb3]
      unfold bdist4
      omega
    -- Decompose base contraction h0 over Fin (st.n + 1)
    have h0_decomp :
        natListSum (fun j : Fin st.n => if fx0.getLsbD j.val != fy0.getLsbD j.val then 1 else 0) (List.finRange st.n) +
        bdist1 (fx0.getLsbD st.n) (fy0.getLsbD st.n) ≤ weightedDist st.α x0 y0 := by
      have h0' : weightedDist (fun _ : Fin (st.n + 1) => 1) fx0 fy0 =
          natListSum (fun j : Fin st.n => if fx0.getLsbD j.val != fy0.getLsbD j.val then 1 else 0) (List.finRange st.n) +
          bdist1 (fx0.getLsbD st.n) (fy0.getLsbD st.n) := by
        unfold weightedDist
        rw [natListSum_finRange_succ]
        rfl
      rw [← h0']
      exact h0
    -- Decompose LHS weightedDist over Fin (st.m + 2)
    have hLHS :
        weightedDist (fun i : Fin (st.m + 2) => if h : i.val < st.m then st.α ⟨i.val, h⟩ else 1) x y =
        weightedDist st.α x0 y0 + bdist1 (x.getLsbD st.m) (y.getLsbD st.m) +
        bdist1 (x.getLsbD (st.m + 1)) (y.getLsbD (st.m + 1)) := by
      unfold weightedDist
      rw [natListSum_finRange_add2]
      have hpref :
          natListSum (fun i : Fin st.m =>
            if x.getLsbD i.val != y.getLsbD i.val then
              (if h : i.val < st.m then st.α ⟨i.val, h⟩ else 1)
            else 0) (List.finRange st.m) =
          natListSum (fun i : Fin st.m => if x0.getLsbD i.val != y0.getLsbD i.val then st.α i else 0) (List.finRange st.m) := by
        apply congrArg (fun fn => natListSum fn (List.finRange st.m))
        funext i
        have hx0i : x0.getLsbD i.val = x.getLsbD i.val := getLsbD_packBits _ i
        have hy0i : y0.getLsbD i.val = y.getLsbD i.val := getLsbD_packBits _ i
        rw [hx0i, hy0i]
        simp only [i.isLt, ↓reduceDIte]
      rw [hpref]
      have hm0 : ¬ (st.m < st.m) := by omega
      have hm1 : ¬ (st.m + 1 < st.m) := by omega
      simp [hm0, hm1, bdist1]
    change bdist4 outX outY ≤
      bdist1 (fx0.getLsbD st.n) (fy0.getLsbD st.n) +
      bdist1 (x.getLsbD st.m) (y.getLsbD st.m) +
      bdist1 (x.getLsbD (st.m + 1)) (y.getLsbD (st.m + 1)) at hmmi
    dsimp only
    rw [hRHS, hLHS]
    omega

/-- Iterate `glueStep` `k` times on any base `GlueState`. -/
def glueIter (st₀ : GlueState) : Nat → GlueState
  | 0 => st₀
  | k + 1 => glueStep (glueIter st₀ k)

theorem glueIter_N (st₀ : GlueState) : ∀ k : Nat, (glueIter st₀ k).N = st₀.N + k
  | 0 => rfl
  | k + 1 => by simp only [glueIter, glueStep, glueIter_N st₀ k]; omega

theorem glueIter_m (st₀ : GlueState) : ∀ k : Nat, (glueIter st₀ k).m = st₀.m + 2 * k
  | 0 => rfl
  | k + 1 => by simp only [glueIter, glueStep, glueIter_m st₀ k]; omega

theorem glueIter_n (st₀ : GlueState) : ∀ k : Nat, (glueIter st₀ k).n = st₀.n + 3 * k
  | 0 => rfl
  | k + 1 => by simp only [glueIter, glueStep, glueIter_n st₀ k]; omega

/-- **UNIVERSAL CONTRACTION-PRESERVING GLUING SOUNDNESS THEOREM:**
    For EVERY base `GlueState` `st₀`, EVERY `k : Nat`, EVERY finite graph `(V, verts, w)`
    with nonnegative weights in ANY `OrderedAddCommMonoid W` (including `ℝ≥0`, `ℚ≥0`, `ℕ`),
    and EVERY boundary map `bdry : Fin ((glueIter st₀ k).N + 1) → V`, the glued inequality
    `G^k(st₀)` holds unconditionally! -/
theorem glueIter_soundness (st₀ : GlueState) (k : Nat)
    {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin ((glueIter st₀ k).N + 1) → V)
    (U : Fin (glueIter st₀ k).m → (V → Bool))
    (hU : ∀ i, Admissible bdry ((glueIter st₀ k).I i) (U i))
    (M : Fin ((glueIter st₀ k).n + 1) → (V → Bool))
    (hM : ∀ j, IsMinCut verts w bdry ((glueIter st₀ k).J j) (M j)) :
    ole (listSum (fun j : Fin ((glueIter st₀ k).n + 1) =>
           nsmul 1 (cutWeight verts w (M j))) (List.finRange ((glueIter st₀ k).n + 1)))
        (listSum (fun i : Fin (glueIter st₀ k).m =>
           nsmul ((glueIter st₀ k).α i) (cutWeight verts w (U i))) (List.finRange (glueIter st₀ k).m)) :=
  contraction_map_soundness verts w hw bdry
    (glueIter st₀ k).I (glueIter st₀ k).α
    (glueIter st₀ k).J (fun _ => 1)
    (glueIter st₀ k).f (glueIter st₀ k).hZero (glueIter st₀ k).hBdry (glueIter st₀ k).hContr
    U hU M hM

/-! ### Section 4: Canonical All-`N` Family `G^k(C_5)` (`N = 5 + k`, ALL `k : Nat`) -/

/-- Base `C_5` LHS terms: `ABC, BCD, CDE, DEA, EAB` on `Fin 5`. -/
def c5I : Fin 5 → (Fin 5 → Bool)
  | ⟨0, _⟩ => fun p => p.val == 0 || p.val == 1 || p.val == 2
  | ⟨1, _⟩ => fun p => p.val == 1 || p.val == 2 || p.val == 3
  | ⟨2, _⟩ => fun p => p.val == 2 || p.val == 3 || p.val == 4
  | ⟨3, _⟩ => fun p => p.val == 3 || p.val == 4 || p.val == 0
  | ⟨4, _⟩ => fun p => p.val == 4 || p.val == 0 || p.val == 1

/-- Base `C_5` RHS terms: `BC, CD, DE, EA, ABCDE, AB` (last term `5` is `AB = P₀ ⊔ P₁`). -/
def c5J : Fin 6 → (Fin 5 → Bool)
  | ⟨0, _⟩ => fun p => p.val == 1 || p.val == 2
  | ⟨1, _⟩ => fun p => p.val == 2 || p.val == 3
  | ⟨2, _⟩ => fun p => p.val == 3 || p.val == 4
  | ⟨3, _⟩ => fun p => p.val == 4 || p.val == 0
  | ⟨4, _⟩ => fun _ => true
  | ⟨5, _⟩ => fun p => p.val == 0 || p.val == 1

def c5Q : Fin 5 → Bool := fun p => p.val == 0
def c5P : Fin 5 → Bool := fun p => p.val == 1

/-- Exact 32-entry contraction table `f_0 : BitVec 5 → BitVec 6` for `C_5`. -/
def c5Table : Nat → Nat
  | 0 => 0 | 1 => 16 | 2 => 16 | 3 => 17 | 4 => 16 | 5 => 17 | 6 => 18 | 7 => 19
  | 8 => 16 | 9 => 24 | 10 => 18 | 11 => 16 | 12 => 20 | 13 => 16 | 14 => 22 | 15 => 18
  | 16 => 16 | 17 => 48 | 18 => 17 | 19 => 49 | 20 => 20 | 21 => 16 | 22 => 16 | 23 => 17
  | 24 => 24 | 25 => 56 | 26 => 16 | 27 => 48 | 28 => 28 | 29 => 24 | 30 => 20 | 31 => 16
  | _ => 0

def c5F (x : BitVec 5) : BitVec 6 := BitVec.ofNat 6 (c5Table x.toNat)

theorem c5_hDisj : ∀ p : Fin 5, ¬ (c5Q p = true ∧ c5P p = true) := by decide
theorem c5_hLast : ∀ p : Fin 5, c5J (Fin.last 5) p = (c5Q p || c5P p) := by decide
theorem c5_hZero : c5F 0 = 0 := rfl
theorem c5_hBdry : ∀ p : Fin 5, c5F (occBitVec c5I p) = occBitVec c5J p := by decide
theorem c5_hContr : ∀ x y : BitVec 5,
    weightedDist (fun _ => 1) (c5F x) (c5F y) ≤ weightedDist (fun _ => 1) x y := by decide

def c5Base : GlueState where
  N := 5
  m := 5
  n := 5
  I := c5I
  α := fun _ => 1
  J := c5J
  Q := c5Q
  P := c5P
  hDisj := c5_hDisj
  hLast := c5_hLast
  f := c5F
  hZero := c5_hZero
  hBdry := c5_hBdry
  hContr := c5_hContr

/-- The canonical all-`N` holographic inequality family `G^k(C_5)` (`N = 5 + k`, all `k : Nat`). -/
def c5Glue (k : Nat) : GlueState := glueIter c5Base k

/-- **UNIVERSAL ALL-`N` ARBITRARY-GRAPH SOUNDNESS (`G^k(C_5)`, ALL `k : Nat`, ANY `OrderedAddCommMonoid W`):** -/
theorem infinite_hec_family_soundness (k : Nat)
    {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin ((c5Glue k).N + 1) → V)
    (U : Fin (c5Glue k).m → (V → Bool))
    (hU : ∀ i, Admissible bdry ((c5Glue k).I i) (U i))
    (M : Fin ((c5Glue k).n + 1) → (V → Bool))
    (hM : ∀ j, IsMinCut verts w bdry ((c5Glue k).J j) (M j)) :
    ole (listSum (fun j : Fin ((c5Glue k).n + 1) =>
           nsmul 1 (cutWeight verts w (M j))) (List.finRange ((c5Glue k).n + 1)))
        (listSum (fun i : Fin (c5Glue k).m =>
           nsmul ((c5Glue k).α i) (cutWeight verts w (U i))) (List.finRange (c5Glue k).m)) :=
  glueIter_soundness c5Base k verts w hw bdry U hU M hM

theorem infinite_hec_family_soundness_nat (k : Nat)
    {V : Type u} (verts : List V) (w : V → V → Nat)
    (bdry : Fin ((c5Glue k).N + 1) → V)
    (U : Fin (c5Glue k).m → (V → Bool))
    (hU : ∀ i, Admissible bdry ((c5Glue k).I i) (U i))
    (M : Fin ((c5Glue k).n + 1) → (V → Bool))
    (hM : ∀ j, IsMinCut verts w bdry ((c5Glue k).J j) (M j)) :
    ole (listSum (fun j : Fin ((c5Glue k).n + 1) =>
           nsmul 1 (cutWeight verts w (M j))) (List.finRange ((c5Glue k).n + 1)))
        (listSum (fun i : Fin (c5Glue k).m =>
           nsmul ((c5Glue k).α i) (cutWeight verts w (U i))) (List.finRange (c5Glue k).m)) :=
  infinite_hec_family_soundness k verts w (fun _ _ => Nat.zero_le _) bdry U hU M hM

theorem infinite_hec_family_soundness_QNonneg (k : Nat)
    {V : Type u} (verts : List V) (w : V → V → QNonneg)
    (bdry : Fin ((c5Glue k).N + 1) → V)
    (U : Fin (c5Glue k).m → (V → Bool))
    (hU : ∀ i, Admissible bdry ((c5Glue k).I i) (U i))
    (M : Fin ((c5Glue k).n + 1) → (V → Bool))
    (hM : ∀ j, IsMinCut verts w bdry ((c5Glue k).J j) (M j)) :
    ole (listSum (fun j : Fin ((c5Glue k).n + 1) =>
           nsmul 1 (cutWeight verts w (M j))) (List.finRange ((c5Glue k).n + 1)))
        (listSum (fun i : Fin (c5Glue k).m =>
           nsmul ((c5Glue k).α i) (cutWeight verts w (U i))) (List.finRange (c5Glue k).m)) :=
  infinite_hec_family_soundness k verts w (fun u v => qnonneg_zero_le (w u v)) bdry U hU M hM

/-! ### Section 5: Universal All-Pair Non-Lift Separation (ALL `k : Nat`) -/

/-- A `GlueState` separates all `N + 1` parties (including purifier `N`) if every party `p : Fin N`
    appears in some LHS or RHS term, and every distinct pair `p ≠ q : Fin N` is separated by
    some LHS or RHS term. -/
def StateSeparatesAllPairs (st : GlueState) : Prop :=
  (∀ p : Fin st.N, (∃ i : Fin st.m, st.I i p = true) ∨ (∃ j : Fin (st.n + 1), st.J j p = true)) ∧
  (∀ p q : Fin st.N, p ≠ q →
    (∃ i : Fin st.m, st.I i p ≠ st.I i q) ∨ (∃ j : Fin (st.n + 1), st.J j p ≠ st.J j q))

theorem glueStep_preserves_all_pair_sep (st : GlueState)
    (hsep : StateSeparatesAllPairs st) :
    StateSeparatesAllPairs (glueStep st) := by
  unfold StateSeparatesAllPairs
  dsimp only [glueStep]
  constructor
  · intro p
    by_cases hp : p.val < st.N
    · let p0 : Fin st.N := ⟨p.val, hp⟩
      rcases hsep.1 p0 with ⟨i, hi⟩ | ⟨j, hj⟩
      · left
        refine ⟨⟨i.val, by omega⟩, ?_⟩
        simp only [i.isLt, ↓reduceDIte, extSub, hp]
        exact hi
      · by_cases hjn : j.val < st.n
        · right
          refine ⟨⟨j.val, by omega⟩, ?_⟩
          simp only [hjn, ↓reduceDIte, extSub, hp]
          exact hj
        · have hjlast : j = Fin.last st.n := Fin.ext (by simp [Fin.last]; omega)
          rw [hjlast, st.hLast p0] at hj
          right
          refine ⟨⟨st.n + 3, by omega⟩, ?_⟩
          have h1 : ¬ (st.n + 3 < st.n) := by omega
          have h2 : ¬ (st.n + 3 = st.n) := by omega
          have h3 : ¬ (st.n + 3 = st.n + 1) := by omega
          have h4 : ¬ (st.n + 3 = st.n + 2) := by omega
          simp only [h1, h2, h3, h4, ↓reduceDIte, ↓reduceIte, extSub, hp]
          exact hj
    · -- New party p = Fin.last st.N is separated from purifier by singleton RHS term `st.n + 2`!
      right
      refine ⟨⟨st.n + 2, by omega⟩, ?_⟩
      have h1 : ¬ (st.n + 2 < st.n) := by omega
      have hpN : p.val = st.N := by omega
      simp [h1, lastSingleton, hpN]
  · intro p q hpq
    by_cases hp : p.val < st.N
    · by_cases hq : q.val < st.N
      · let p0 : Fin st.N := ⟨p.val, hp⟩
        let q0 : Fin st.N := ⟨q.val, hq⟩
        have hpq0 : p0 ≠ q0 := fun heq => hpq (Fin.ext (by
          have hv : p0.val = q0.val := congrArg Fin.val heq
          exact hv))
        rcases hsep.2 p0 q0 hpq0 with ⟨i, hi⟩ | ⟨j, hj⟩
        · left
          refine ⟨⟨i.val, by omega⟩, ?_⟩
          simp only [i.isLt, ↓reduceDIte, extSub, hp, hq]
          exact hi
        · by_cases hjn : j.val < st.n
          · right
            refine ⟨⟨j.val, by omega⟩, ?_⟩
            simp only [hjn, ↓reduceDIte, extSub, hp, hq]
            exact hj
          · have hjlast : j = Fin.last st.n := Fin.ext (by simp [Fin.last]; omega)
            rw [hjlast, st.hLast p0, st.hLast q0] at hj
            right
            refine ⟨⟨st.n + 3, by omega⟩, ?_⟩
            have h1 : ¬ (st.n + 3 < st.n) := by omega
            have h2 : ¬ (st.n + 3 = st.n) := by omega
            have h3 : ¬ (st.n + 3 = st.n + 1) := by omega
            have h4 : ¬ (st.n + 3 = st.n + 2) := by omega
            simp only [h1, h2, h3, h4, ↓reduceDIte, ↓reduceIte, extSub, hp, hq]
            exact hj
      · -- p < N, q = N: separated by singleton `{N}` at RHS index `st.n + 2`!
        right
        refine ⟨⟨st.n + 2, by omega⟩, ?_⟩
        have h1 : ¬ (st.n + 2 < st.n) := by omega
        have hpne : p.val ≠ st.N := by omega
        have hqeq : q.val = st.N := by omega
        simp [h1, lastSingleton, hpne, hqeq]
    · -- p = N, so q < N (since p ≠ q): separated by singleton `{N}` at RHS index `st.n + 2`!
      have hpeq : p.val = st.N := by omega
      have hqne : q.val ≠ st.N := fun h => hpq (Fin.ext (by omega))
      right
      refine ⟨⟨st.n + 2, by omega⟩, ?_⟩
      have h1 : ¬ (st.n + 2 < st.n) := by omega
      simp [h1, lastSingleton, hpeq, hqne]

theorem c5Base_all_pair_sep : StateSeparatesAllPairs c5Base := by
  constructor
  · intro p; left; revert p; decide
  · intro p q hpq; left; revert p q hpq; decide

/-- **UNIVERSAL ALL-PAIR NON-LIFT SEPARATION (`G^k(C_5)`, ALL `k : Nat`):**
    For every `k : Nat` (`N = 5 + k`), all `(N+1) choose 2` distinct pairs of parties
    (including the purifier `O = N`) are separated by `G^k(C_5)`. -/
theorem infinite_hec_family_all_pair_sep : ∀ k : Nat, StateSeparatesAllPairs (c5Glue k)
  | 0 => c5Base_all_pair_sep
  | k + 1 => glueStep_preserves_all_pair_sep (c5Glue k) (infinite_hec_family_all_pair_sep k)

/-! ### Section 6: Universal Exact Superbalance (0 Bell-Pair Violations for ALL `k : Nat`) -/

/-- Bell-pair entropy function on `N + 1` parties (`p, q : Fin (N + 1)`, purifier = `N`). -/
def bellEntropy {N : Nat} (p q : Fin (N + 1)) (S : Fin N → Bool) : Nat :=
  let sp := if h : p.val < N then S ⟨p.val, h⟩ else false
  let sq := if h : q.val < N then S ⟨q.val, h⟩ else false
  if sp != sq then 1 else 0

def stateLHS (st : GlueState) (v : (Fin st.N → Bool) → Nat) : Nat :=
  natListSum (fun i : Fin st.m => st.α i * v (st.I i)) (List.finRange st.m)

def stateRHS (st : GlueState) (v : (Fin st.N → Bool) → Nat) : Nat :=
  natListSum (fun j : Fin (st.n + 1) => v (st.J j)) (List.finRange (st.n + 1))

def StateSuperbalanced (st : GlueState) : Prop :=
  ∀ p q : Fin (st.N + 1), stateLHS st (bellEntropy p q) = stateRHS st (bellEntropy p q)

theorem glueStep_preserves_superbalanced (st : GlueState)
    (hsb : StateSuperbalanced st) :
    StateSuperbalanced (glueStep st) := by
  intro (p : Fin (st.N + 1 + 1)) (q : Fin (st.N + 1 + 1))
  -- Evaluate LHS and RHS of `glueStep st` on `bellEntropy p q`
  let v : (Fin (st.N + 1) → Bool) → Nat := bellEntropy (N := st.N + 1) p q
  have hLHS : stateLHS (glueStep st) v =
      natListSum (fun i : Fin st.m => st.α i * v (extSub (st.I i) false)) (List.finRange st.m) +
      v (extSub st.P true) + v (extSub st.Q true) := by
    unfold stateLHS glueStep
    dsimp only
    rw [natListSum_finRange_add2]
    have hpref :
        natListSum (fun i : Fin st.m =>
          (if h : i.val < st.m then st.α ⟨i.val, h⟩ else 1) *
            v (if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
               else if i.val = st.m then extSub st.P true else extSub st.Q true)) (List.finRange st.m) =
        natListSum (fun i : Fin st.m => st.α i * v (extSub (st.I i) false)) (List.finRange st.m) := by
      apply congrArg (fun fn => natListSum fn (List.finRange st.m))
      funext i; simp [i.isLt]
    rw [hpref]
    have hm0 : ¬ (st.m < st.m) := by omega
    have hm1 : ¬ (st.m + 1 < st.m) := by omega
    simp [hm0, hm1]
  have hRHS : stateRHS (glueStep st) v =
      natListSum (fun j : Fin st.n => v (extSub (st.J ⟨j.val, by omega⟩) false)) (List.finRange st.n) +
      v (extSub st.Q false) + v (extSub st.P false) + v (lastSingleton st.N) +
      v (extSub (fun r => st.Q r || st.P r) true) := by
    unfold stateRHS glueStep
    dsimp only
    rw [natListSum_finRange_add4]
    have hpref :
        natListSum (fun j : Fin st.n =>
          v (if h : j.val < st.n then extSub (st.J ⟨j.val, by omega⟩) false
             else if j.val = st.n then extSub st.Q false
             else if j.val = st.n + 1 then extSub st.P false
             else if j.val = st.n + 2 then lastSingleton st.N
             else extSub (fun r => st.Q r || st.P r) true)) (List.finRange st.n) =
        natListSum (fun j : Fin st.n => v (extSub (st.J ⟨j.val, by omega⟩) false)) (List.finRange st.n) := by
      apply congrArg (fun fn => natListSum fn (List.finRange st.n))
      funext j; simp [j.isLt]
    rw [hpref]
    have h0 : ¬ (st.n < st.n) := by omega
    have h1 : ¬ (st.n + 1 < st.n) := by omega
    have h2 : ¬ (st.n + 2 < st.n) := by omega
    have h3 : ¬ (st.n + 3 < st.n) := by omega
    simp [h0, h1, h2, h3]
  -- Project p, q to Fin (st.N + 1) (mapping both st.N and st.N+1 to purifier st.N)
  let p0 : Fin (st.N + 1) := if h : p.val < st.N then ⟨p.val, by omega⟩ else Fin.last st.N
  let q0 : Fin (st.N + 1) := if h : q.val < st.N then ⟨q.val, by omega⟩ else Fin.last st.N
  have hExtEq : ∀ S : Fin st.N → Bool, v (extSub S false) = bellEntropy p0 q0 S := by
    intro S
    unfold v bellEntropy extSub
    have hp_eq : (if h : p.val < st.N + 1 then (if h' : p.val < st.N then S ⟨p.val, h'⟩ else false) else false) =
                 (if h : p0.val < st.N then S ⟨p0.val, h⟩ else false) := by
      by_cases hp : p.val < st.N
      · have hp1 : p.val < st.N + 1 := by omega
        simp [p0, hp, hp1]
      · simp [p0, hp, Fin.last]
    have hq_eq : (if h : q.val < st.N + 1 then (if h' : q.val < st.N then S ⟨q.val, h'⟩ else false) else false) =
                 (if h : q0.val < st.N then S ⟨q0.val, h⟩ else false) := by
      by_cases hq : q.val < st.N
      · have hq1 : q.val < st.N + 1 := by omega
        simp [q0, hq, hq1]
      · simp [q0, hq, Fin.last]
    rw [hp_eq, hq_eq]
  have hBase := hsb p0 q0
  have hBaseLHS :
      natListSum (fun i : Fin st.m => st.α i * v (extSub (st.I i) false)) (List.finRange st.m) =
      stateLHS st (bellEntropy p0 q0) := by
    unfold stateLHS
    apply congrArg (fun fn => natListSum fn (List.finRange st.m))
    funext i; rw [hExtEq]
  have hBaseRHS :
      natListSum (fun j : Fin st.n => v (extSub (st.J ⟨j.val, by omega⟩) false)) (List.finRange st.n) +
      bellEntropy p0 q0 (fun r => st.Q r || st.P r) =
      stateRHS st (bellEntropy p0 q0) := by
    unfold stateRHS
    rw [natListSum_finRange_succ]
    congr 1
    · apply congrArg (fun fn => natListSum fn (List.finRange st.n))
      funext j; rw [hExtEq]; rfl
    · have hEq : st.J (Fin.last st.n) = fun r => st.Q r || st.P r := funext st.hLast
      rw [hEq]
  -- Exact MMI Bell-pair identity:
  -- v(Q ∪ P) + v(P ∪ {N}) + v(Q ∪ {N}) = v(Q) + v(P) + v({N}) + v(Q ∪ P ∪ {N})
  have hMMI :
      bellEntropy p0 q0 (fun r => st.Q r || st.P r) + v (extSub st.P true) + v (extSub st.Q true) =
      v (extSub st.Q false) + v (extSub st.P false) + v (lastSingleton st.N) +
      v (extSub (fun r => st.Q r || st.P r) true) := by
    rw [← hExtEq (fun r => st.Q r || st.P r)]
    -- Reduce to 4 booleans: Q(p), P(p), X(p) and Q(q), P(q), X(q) (with disjointness!)
    let qp := if h : p.val < st.N then st.Q ⟨p.val, h⟩ else false
    let pp := if h : p.val < st.N then st.P ⟨p.val, h⟩ else false
    let xp := decide (p.val = st.N)
    let qq := if h : q.val < st.N then st.Q ⟨q.val, h⟩ else false
    let pq := if h : q.val < st.N then st.P ⟨q.val, h⟩ else false
    let xq := decide (q.val = st.N)
    have hdp : ¬ (qp = true ∧ pp = true) := by
      by_cases h : p.val < st.N
      · simp only [qp, pp, h, ↓reduceDIte]; exact st.hDisj ⟨p.val, h⟩
      · simp [qp, pp, h]
    have hdq : ¬ (qq = true ∧ pq = true) := by
      by_cases h : q.val < st.N
      · simp only [qq, pq, h, ↓reduceDIte]; exact st.hDisj ⟨q.val, h⟩
      · simp [qq, pq, h]
    have hpxp : ¬ ((qp = true ∨ pp = true) ∧ xp = true) := by
      by_cases h : p.val < st.N
      · simp only [xp, decide_eq_true_eq]; omega
      · simp [qp, pp, h]
    have hqxq : ¬ ((qq = true ∨ pq = true) ∧ xq = true) := by
      by_cases h : q.val < st.N
      · simp only [xq, decide_eq_true_eq]; omega
      · simp [qq, pq, h]
    have eval_ext : ∀ (S : Fin st.N → Bool) (b : Bool) (r : Fin (st.N + 2)),
        (if h : r.val < st.N + 1 then extSub S b ⟨r.val, h⟩ else false) =
        ((if h : r.val < st.N then S ⟨r.val, h⟩ else false) || (b && decide (r.val = st.N))) := by
      intro S b r
      unfold extSub
      by_cases hr : r.val < st.N
      · have hr1 : r.val < st.N + 1 := by omega
        have hrne : r.val ≠ st.N := by omega
        simp [hr, hr1, hrne]
      · by_cases hrN : r.val = st.N
        · simp [hrN]
        · have hr1 : ¬ (r.val < st.N + 1) := by omega
          simp [hr, hr1, hrN]
    have eval_or : ∀ r : Fin (st.N + 2),
        (if h : r.val < st.N then (st.Q ⟨r.val, h⟩ || st.P ⟨r.val, h⟩) else false) =
        ((if h : r.val < st.N then st.Q ⟨r.val, h⟩ else false) ||
         (if h : r.val < st.N then st.P ⟨r.val, h⟩ else false)) := by
      intro r; by_cases h : r.val < st.N <;> simp [h]
    have eval_sing : ∀ r : Fin (st.N + 2),
        (if h : r.val < st.N + 1 then lastSingleton st.N ⟨r.val, h⟩ else false) =
        decide (r.val = st.N) := by
      intro r; unfold lastSingleton
      by_cases hrN : r.val = st.N
      · simp [hrN]
      · by_cases hr1 : r.val < st.N + 1 <;> simp [hrN]
    unfold v bellEntropy
    rw [eval_ext, eval_ext, eval_ext, eval_ext, eval_ext, eval_ext, eval_ext, eval_ext,
        eval_ext, eval_ext, eval_ext, eval_ext, eval_sing, eval_sing, eval_or, eval_or]
    change (if ((qp || pp) || false && xp) != ((qq || pq) || false && xq) then 1 else 0) +
           (if (pp || true && xp) != (pq || true && xq) then 1 else 0) +
           (if (qp || true && xp) != (qq || true && xq) then 1 else 0) =
           (if (qp || false && xp) != (qq || false && xq) then 1 else 0) +
           (if (pp || false && xp) != (pq || false && xq) then 1 else 0) +
           (if xp != xq then 1 else 0) +
           (if ((qp || pp) || true && xp) != ((qq || pq) || true && xq) then 1 else 0)
    revert hdp hdq hpxp hqxq
    cases qp <;> cases pp <;> cases xp <;> cases qq <;> cases pq <;> cases xq <;> decide
  change stateLHS (glueStep st) v = stateRHS (glueStep st) v
  rw [hLHS, hRHS, hBaseLHS]
  omega

theorem c5Base_superbalanced : StateSuperbalanced c5Base := by
  intro p q; revert p q; decide

/-- **UNIVERSAL EXACT SUPERBALANCE (`G^k(C_5)`, ALL `k : Nat`):**
    0 Bell-pair violations across all `(5 + k + 1) choose 2` pairs for every `k : Nat`. -/
theorem infinite_hec_family_superbalanced : ∀ k : Nat, StateSuperbalanced (c5Glue k)
  | 0 => c5Base_superbalanced
  | k + 1 => glueStep_preserves_superbalanced (c5Glue k) (infinite_hec_family_superbalanced k)

/-! ### Section 7: Universal All-`k` Separating Vector `v_sep(k)` (SA+SSA+MMI-Separating) -/

/-- Count how many of the 5 base parties `{0, 1, 2, 3, 4}` belong to subset `S : Fin N → Bool`. -/
def c5Count {N : Nat} (S : Fin N → Bool) : Nat :=
  natListSum (fun r : Fin 5 => if h : r.val < N then (if S ⟨r.val, h⟩ then 1 else 0) else 0)
    (List.finRange 5)

/-- Explicit closed-form separating vector `v_sep(k)(S) = min(c(S), 6 - c(S), 2)`. -/
def vSepVal (c : Nat) : Nat := min c (min (6 - c) 2)

def vSep {N : Nat} (S : Fin N → Bool) : Nat := vSepVal (c5Count S)

theorem c5Count_extSub {N : Nat} (hN : 5 ≤ N) (S : Fin N → Bool) (b : Bool) :
    c5Count (extSub S b) = c5Count S := by
  unfold c5Count
  apply congrArg (fun fn => natListSum fn (List.finRange 5))
  funext r
  have hr : r.val < N := by omega
  have hr1 : r.val < N + 1 := by omega
  simp [extSub, hr, hr1]

theorem c5Count_lastSingleton {N : Nat} (hN : 5 ≤ N) :
    c5Count (lastSingleton N) = 0 := by
  unfold c5Count
  apply natListSum_zero_fn
  intro r _
  have hr1 : r.val < N + 1 := by omega
  have hrne : r.val ≠ N := by omega
  simp [lastSingleton, hr1, hrne]

theorem vSep_glueStep_delta (st : GlueState) (hN : 5 ≤ st.N) :
    stateLHS (glueStep st) vSep + stateRHS st vSep =
    stateRHS (glueStep st) vSep + stateLHS st vSep := by
  have hLHS : stateLHS (glueStep st) vSep =
      stateLHS st vSep + vSep st.P + vSep st.Q := by
    unfold stateLHS glueStep
    dsimp only
    rw [natListSum_finRange_add2]
    have hpref :
        natListSum (fun i : Fin st.m =>
          (if h : i.val < st.m then st.α ⟨i.val, h⟩ else 1) *
            vSep (if h : i.val < st.m then extSub (st.I ⟨i.val, h⟩) false
                  else if i.val = st.m then extSub st.P true else extSub st.Q true)) (List.finRange st.m) =
        natListSum (fun i : Fin st.m => st.α i * vSep (st.I i)) (List.finRange st.m) := by
      apply congrArg (fun fn => natListSum fn (List.finRange st.m))
      funext i
      simp only [i.isLt, ↓reduceDIte, vSep, c5Count_extSub hN]
    rw [hpref]
    have hm0 : ¬ (st.m < st.m) := by omega
    have hm1 : ¬ (st.m + 1 < st.m) := by omega
    have hm2 : ¬ (st.m + 1 = st.m) := by omega
    simp only [hm0, hm1, hm2, ↓reduceDIte, ↓reduceIte, Nat.one_mul, vSep, c5Count_extSub hN]
  have hRHS : stateRHS (glueStep st) vSep =
      natListSum (fun j : Fin st.n => vSep (st.J ⟨j.val, by omega⟩)) (List.finRange st.n) +
      vSep st.Q + vSep st.P + 0 + vSep (fun r => st.Q r || st.P r) := by
    unfold stateRHS glueStep
    dsimp only
    rw [natListSum_finRange_add4]
    have hpref :
        natListSum (fun j : Fin st.n =>
          vSep (if h : j.val < st.n then extSub (st.J ⟨j.val, by omega⟩) false
                else if j.val = st.n then extSub st.Q false
                else if j.val = st.n + 1 then extSub st.P false
                else if j.val = st.n + 2 then lastSingleton st.N
                else extSub (fun r => st.Q r || st.P r) true)) (List.finRange st.n) =
        natListSum (fun j : Fin st.n => vSep (st.J ⟨j.val, by omega⟩)) (List.finRange st.n) := by
      apply congrArg (fun fn => natListSum fn (List.finRange st.n))
      funext j
      simp only [j.isLt, ↓reduceDIte, vSep, c5Count_extSub hN]
    rw [hpref]
    have h0 : ¬ (st.n < st.n) := by omega
    have h1 : ¬ (st.n + 1 < st.n) := by omega
    have h2 : ¬ (st.n + 2 < st.n) := by omega
    have h3 : ¬ (st.n + 3 < st.n) := by omega
    have h10 : st.n + 1 ≠ st.n := by omega
    have h20 : st.n + 2 ≠ st.n := by omega
    have h21 : st.n + 2 ≠ st.n + 1 := by omega
    have h30 : st.n + 3 ≠ st.n := by omega
    have h31 : st.n + 3 ≠ st.n + 1 := by omega
    have h32 : st.n + 3 ≠ st.n + 2 := by omega
    simp only [h0, h1, h2, h3, h10, h20, h21, h30, h31, h32, ↓reduceDIte, ↓reduceIte,
      vSep, c5Count_extSub hN, c5Count_lastSingleton hN]
    rfl
  have hBaseRHS : stateRHS st vSep =
      natListSum (fun j : Fin st.n => vSep (st.J ⟨j.val, by omega⟩)) (List.finRange st.n) +
      vSep (fun r => st.Q r || st.P r) := by
    unfold stateRHS
    rw [natListSum_finRange_succ]
    congr 1
    have hEq : st.J (Fin.last st.n) = fun r => st.Q r || st.P r := funext st.hLast
    rw [hEq]
  rw [hLHS, hRHS, hBaseRHS]
  omega

theorem c5Base_vSep_violates : stateLHS c5Base vSep + 1 = stateRHS c5Base vSep := by decide

/-- **UNIVERSAL STRICT VIOLATION BY `v_sep(k)` (`G^k(C_5) · v_sep(k) = -1 < 0`, ALL `k : Nat`):** -/
theorem infinite_hec_family_vsep_violates :
    ∀ k : Nat, stateLHS (c5Glue k) vSep + 1 = stateRHS (c5Glue k) vSep
  | 0 => c5Base_vSep_violates
  | k + 1 => by
    have ih := infinite_hec_family_vsep_violates k
    have hN : 5 ≤ (c5Glue k).N := by rw [c5Glue, glueIter_N]; simp [c5Base]
    have hdelta := vSep_glueStep_delta (c5Glue k) hN
    change stateLHS (glueStep (c5Glue k)) vSep + 1 = stateRHS (glueStep (c5Glue k)) vSep
    omega

private theorem bool_or_disj_nat (a b : Bool) (h : ¬ (a = true ∧ b = true)) :
    (if (a || b) = true then 1 else 0) = (if a = true then 1 else 0) + (if b = true then 1 else 0) := by
  cases a <;> cases b
  · rfl
  · rfl
  · rfl
  · exact absurd ⟨rfl, rfl⟩ h

/-- Disjoint union additivity of `c5Count` and bound `c5Count ≤ 5`. -/
theorem c5Count_disj_union {N : Nat} (A B : Fin N → Bool)
    (hdisj : ∀ p : Fin N, ¬ (A p = true ∧ B p = true)) :
    c5Count (fun p => A p || B p) = c5Count A + c5Count B := by
  unfold c5Count
  rw [← natListSum_add]
  apply congrArg (fun fn => natListSum fn (List.finRange 5))
  funext r
  by_cases hr : r.val < N
  · simp only [hr, ↓reduceDIte]
    exact bool_or_disj_nat (A ⟨r.val, hr⟩) (B ⟨r.val, hr⟩) (hdisj ⟨r.val, hr⟩)
  · simp [hr]

theorem c5Count_le_five {N : Nat} (S : Fin N → Bool) : c5Count S ≤ 5 := by
  unfold c5Count
  have h := natListSum_le_const
    (fun r : Fin 5 => if h : r.val < N then (if S ⟨r.val, h⟩ then 1 else 0) else 0)
    1 (List.finRange 5) (by
      intro r _
      by_cases hr : r.val < N
      · simp only [hr, ↓reduceDIte]; cases S ⟨r.val, hr⟩ <;> simp
      · simp [hr])
  have hlen : (List.finRange 5).length * 1 = 5 := by
    rw [List.length_finRange]
  rw [hlen] at h
  exact h

private theorem vSepVal_sa_ssa_mmi : ∀ a b c : Fin 6, a.val + b.val + c.val ≤ 5 →
    (vSepVal (a.val + b.val) ≤ vSepVal a.val + vSepVal b.val) ∧
    (vSepVal b.val + vSepVal (a.val + b.val + c.val) ≤
      vSepVal (a.val + b.val) + vSepVal (b.val + c.val)) ∧
    (vSepVal a.val + vSepVal b.val + vSepVal c.val + vSepVal (a.val + b.val + c.val) ≤
      vSepVal (a.val + b.val) + vSepVal (b.val + c.val) + vSepVal (a.val + c.val)) := by
  decide

/-- **UNIVERSAL SA, SSA, AND MMI CLEARANCE OF `v_sep(k)` (ALL `N`, ALL DISJOINT `A, B, C`):** -/
theorem infinite_hec_family_vsep_satisfies_SA_SSA_MMI {N : Nat}
    (A B C : Fin N → Bool)
    (hAB : ∀ p, ¬ (A p = true ∧ B p = true))
    (hBC : ∀ p, ¬ (B p = true ∧ C p = true))
    (hAC : ∀ p, ¬ (A p = true ∧ C p = true)) :
    (vSep (fun p => A p || B p) ≤ vSep A + vSep B) ∧
    (vSep B + vSep (fun p => A p || B p || C p) ≤
      vSep (fun p => A p || B p) + vSep (fun p => B p || C p)) ∧
    (vSep A + vSep B + vSep C + vSep (fun p => A p || B p || C p) ≤
      vSep (fun p => A p || B p) + vSep (fun p => B p || C p) + vSep (fun p => A p || C p)) := by
  have hAB_C : ∀ p, ¬ ((A p || B p) = true ∧ C p = true) := by
    intro p h
    rcases h with ⟨hab, hc⟩
    cases hA : A p
    · rw [hA, Bool.false_or] at hab; exact hBC p ⟨hab, hc⟩
    · exact hAC p ⟨hA, hc⟩
  have hcAB := c5Count_disj_union A B hAB
  have hcBC := c5Count_disj_union B C hBC
  have hcAC := c5Count_disj_union A C hAC
  have hcABC : c5Count (fun p => A p || B p || C p) = c5Count A + c5Count B + c5Count C := by
    have h1 := c5Count_disj_union (fun p => A p || B p) C hAB_C
    rw [hcAB] at h1
    exact h1
  have hbound : c5Count A + c5Count B + c5Count C ≤ 5 := by
    rw [← hcABC]; exact c5Count_le_five _
  unfold vSep
  rw [hcAB, hcBC, hcAC, hcABC]
  exact vSepVal_sa_ssa_mmi ⟨c5Count A, by omega⟩ ⟨c5Count B, by omega⟩ ⟨c5Count C, by omega⟩ hbound

/-! ### Section 8: Broken-Model Negative Controls (`neg_ctrl_*`) -/

/-- **Negative Control 1 (`NC1_tamper_mmi_map`):**
    Replacing `z' = z ∨ u ∨ v` in `f_mmi` with `maj3(z, u, v)` violates the 3-cube contraction
    condition at edge `(0, 0, 1) → (1, 0, 1)` (output Hamming distance `2 > 1`). -/
def f_mmi_tampered (z u v : Bool) : Bool × Bool × Bool × Bool :=
  (z && v && !u, z && u && !v, u && v && !z, (z && u) || (u && v) || (z && v))

theorem neg_ctrl_1_tampered_mmi_gadget_fails :
    ∃ z u v z' u' v' : Bool,
      bdist1 z z' + bdist1 u u' + bdist1 v v' <
      bdist4 (f_mmi_tampered z u v) (f_mmi_tampered z' u' v') :=
  ⟨false, false, true, true, false, true, by decide⟩

/-- **Negative Control 2 (`NC2_lift_not_all_sep`):**
    Trivially lifting `C_5` to `N = 6` parties (setting party `5` to `false` in all terms)
    leaves party `5` completely unseparated from the purifier `O = 6`, failing `StateSeparatesAllPairs`. -/
def c5TrivialLift6I : Fin 5 → (Fin 6 → Bool) := fun i => extSub (c5I i) false
def c5TrivialLift6J : Fin 6 → (Fin 6 → Bool) := fun j => extSub (c5J j) false

theorem neg_ctrl_2_trivial_lift_fails_all_pair_sep :
    ¬ ((∃ i : Fin 5, c5TrivialLift6I i ⟨5, by omega⟩ = true) ∨
       (∃ j : Fin 6, c5TrivialLift6J j ⟨5, by omega⟩ = true)) := by
  decide

/-- **Negative Control 3 (`NC3_tamper_vsep_breaks_mmi`):**
    Replacing `v_sep(M) = min(c(M), 6 - c(M), 2)` with the uniform indicator `u(M) = 1[c(M) > 0]`
    still violates `C_5` (`5 - 6 = -1 < 0`), yet FAILS MMI on singletons `{0}, {1}, {2}` (`4 > 3`). -/
def uUniform {N : Nat} (S : Fin N → Bool) : Nat := if 0 < c5Count S then 1 else 0

theorem neg_ctrl_3_tampered_vsep_violates_mmi :
    (stateLHS c5Base uUniform + 1 = stateRHS c5Base uUniform) ∧
    (let A : Fin 5 → Bool := fun p => p.val == 0
     let B : Fin 5 → Bool := fun p => p.val == 1
     let C : Fin 5 → Bool := fun p => p.val == 2
     uUniform (fun p => A p || B p) + uUniform (fun p => B p || C p) + uUniform (fun p => A p || C p) <
     uUniform A + uUniform B + uUniform C + uUniform (fun p => A p || B p || C p)) := by
  decide

end InfiniteHECFamily

#print axioms InfiniteHECFamily.glueIter_soundness
#print axioms InfiniteHECFamily.infinite_hec_family_soundness
#print axioms InfiniteHECFamily.infinite_hec_family_soundness_nat
#print axioms InfiniteHECFamily.infinite_hec_family_soundness_QNonneg
#print axioms InfiniteHECFamily.infinite_hec_family_all_pair_sep
#print axioms InfiniteHECFamily.infinite_hec_family_superbalanced
#print axioms InfiniteHECFamily.infinite_hec_family_vsep_violates
#print axioms InfiniteHECFamily.infinite_hec_family_vsep_satisfies_SA_SSA_MMI
#print axioms InfiniteHECFamily.neg_ctrl_1_tampered_mmi_gadget_fails
#print axioms InfiniteHECFamily.neg_ctrl_2_trivial_lift_fails_all_pair_sep
#print axioms InfiniteHECFamily.neg_ctrl_3_tampered_vsep_violates_mmi
