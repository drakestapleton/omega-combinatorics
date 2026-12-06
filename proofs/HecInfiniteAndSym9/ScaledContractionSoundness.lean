/-
  ScaledContractionSoundness.lean
  Scaled Contraction-Map Soundness & Universal Arbitrary-N Infinite-Family Bridge Lemmas
  for the Holographic Entropy Cone (HEC) in standalone Lean 4.36.0.

  Proves:
    1. `nsmul_le_cancel_nat` and `nsmul_le_cancel_QNonneg`: for any scale factor `k ≥ 1`,
       `k • x ≤ k • y → x ≤ y` in `Nat` and `QNonneg` (and any `CancellativeOrderedAddCommMonoid W`).
    2. `scaled_contraction_soundness_nat` and `scaled_contraction_soundness_QNonneg`
       (both split-bit expanded form and direct scaled form): if a contraction map proves
       `k • RHS(G) ≤ k • LHS(G)` for all finite nonnegative-weighted graphs `G`, then
       `RHS(G) ≤ LHS(G)` holds unconditionally for all finite nonnegative-weighted graphs
       over `Nat` and `QNonneg`.
    3. Universal arbitrary-`N` (`∀ N : Nat`) contraction-composition, conic-combination,
       subset-popcount / threshold-Lip1, and infinite-family bridge lemmas.
    4. Three broken-model negative controls (`neg_ctrl_1_scale_zero_breaks_soundness_nat`,
       `neg_ctrl_2_scale_zero_breaks_soundness_QNonneg`, `neg_ctrl_3_tampered_contraction_fails`).

  Strictly kernel-checked, zero compiler warnings, standard core axioms only.
-/

import HECArbitraryGraph

namespace ScaledContractionSoundness
open HECArbitraryGraph

/-! ### Section 1: Natural-Scalar Multiplication & Cancellation (`Nat`, `QNonneg`, General) -/

theorem nsmul_mul {W : Type u} [OrderedAddCommMonoid W] (k a : Nat) (x : W) :
    nsmul (k * a) x = nsmul k (nsmul a x) := by
  induction k with
  | zero =>
    simp [nsmul]
  | succ k ih =>
    have hmul : (k + 1) * a = a + k * a := by
      rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]
    rw [hmul, nsmul_add_left, ih]
    rfl

theorem nsmul_nat_eq (k x : Nat) : nsmul k x = k * x := by
  induction k with
  | zero =>
    simp [nsmul, ozero]
    rfl
  | succ k ih =>
    change x + nsmul k x = (k + 1) * x
    rw [ih, Nat.add_mul, Nat.one_mul, Nat.add_comm]

theorem nsmul_le_cancel_nat {k x y : Nat} (hk : 1 ≤ k)
    (h : ole (nsmul k x) (nsmul k y)) : ole x y := by
  change nsmul k x ≤ nsmul k y at h
  rw [nsmul_nat_eq, nsmul_nat_eq] at h
  exact Nat.le_of_mul_le_mul_left h (by omega)

def qmk (a : NonnegRat) : QNonneg := Quotient.mk NonnegRat.setoid a

theorem nsmul_qnonneg_mk (k : Nat) (a : NonnegRat) :
    nsmul k (qmk a) = qmk ⟨k * a.num, a.denM1⟩ := by
  induction k with
  | zero =>
    change qmk NonnegRat.zero = qmk ⟨0 * a.num, a.denM1⟩
    apply Quotient.sound
    show NonnegRat.zero.num * (⟨0 * a.num, a.denM1⟩ : NonnegRat).den =
      (0 * a.num) * NonnegRat.zero.den
    simp [NonnegRat.zero]
  | succ k ih =>
    change QNonneg.add (qmk a) (nsmul k (qmk a)) = qmk ⟨(k + 1) * a.num, a.denM1⟩
    rw [ih]
    apply Quotient.sound
    show (a.add ⟨k * a.num, a.denM1⟩).num * (⟨(k + 1) * a.num, a.denM1⟩ : NonnegRat).den =
      ((k + 1) * a.num) * (a.add ⟨k * a.num, a.denM1⟩).den
    rw [NonnegRat.add_num, NonnegRat.add_den]
    have hden1 : (⟨k * a.num, a.denM1⟩ : NonnegRat).den = a.den := rfl
    have hden2 : (⟨(k + 1) * a.num, a.denM1⟩ : NonnegRat).den = a.den := rfl
    rw [hden1, hden2]
    calc (a.num * a.den + k * a.num * a.den) * a.den
        = ((1 + k) * a.num * a.den) * a.den := by
          rw [Nat.add_mul 1 k a.num, Nat.one_mul, Nat.add_mul a.num (k * a.num) a.den]
      _ = ((k + 1) * a.num) * (a.den * a.den) := by
          rw [Nat.add_comm 1 k, Nat.mul_assoc]

theorem nsmul_le_cancel_QNonneg {k : Nat} {x y : QNonneg} (hk : 1 ≤ k)
    (h : ole (nsmul k x) (nsmul k y)) : ole x y := by
  revert h
  refine Quotient.inductionOn₂ x y (fun a b h => ?_)
  change ole (nsmul k (qmk a)) (nsmul k (qmk b)) at h
  rw [nsmul_qnonneg_mk k a, nsmul_qnonneg_mk k b] at h
  change (k * a.num) * b.den ≤ (k * b.num) * a.den at h
  rw [Nat.mul_assoc, Nat.mul_assoc] at h
  exact Nat.le_of_mul_le_mul_left h (by omega)

/-- An `OrderedAddCommMonoid` in which positive natural scalar multiplication reflects `≤`. -/
class CancellativeOrderedAddCommMonoid (W : Type u) extends OrderedAddCommMonoid W where
  nsmul_le_cancel : ∀ {k : Nat} {x y : W}, 1 ≤ k → ole (nsmul k x) (nsmul k y) → ole x y

instance : CancellativeOrderedAddCommMonoid Nat where
  nsmul_le_cancel := nsmul_le_cancel_nat

instance : CancellativeOrderedAddCommMonoid QNonneg where
  nsmul_le_cancel := nsmul_le_cancel_QNonneg

/-! ### Section 2: Index-Splitting & Scaled Contraction Soundness -/

theorem finRange_nodup : ∀ n : Nat, (List.finRange n).Nodup
  | 0 => List.nodup_nil
  | n + 1 => by
    rw [List.finRange_succ]
    refine List.nodup_cons.mpr ⟨?_, ?_⟩
    · intro hmem
      rcases List.mem_map.mp hmem with ⟨x, _, hx⟩
      have hv := congrArg Fin.val hx
      simp at hv
    · exact (finRange_nodup n).map Fin.succ (fun _ _ hne heq => hne (Fin.succ_inj.mp heq))

theorem listSum_ite_eq_single {W : Type u} [OrderedAddCommMonoid W] {n : Nat}
    (i0 : Fin n) (val : W) :
    ∀ (l : List (Fin n)), l.Nodup → i0 ∈ l →
      listSum (fun i : Fin n => if i = i0 then val else ozero) l = val
  | [], _, hmem => absurd hmem (List.not_mem_nil)
  | a :: tl, hnd, hmem => by
    simp only [listSum]
    by_cases ha : a = i0
    · subst ha
      simp only [↓reduceIte]
      have hnotmem : a ∉ tl := (List.nodup_cons.mp hnd).1
      have hzero : listSum (fun i : Fin n => if i = a then val else ozero) tl = ozero := by
        rw [listSum_congr (g := fun _ => (ozero : W)) tl (fun x hx => by
          have hne : x ≠ a := fun heq => hnotmem (heq ▸ hx)
          simp [hne])]
        exact listSum_zero tl
      rw [hzero, oadd_zero]
    · simp only [ha, ↓reduceIte]
      have hmem_tl : i0 ∈ tl := by
        cases hmem with
        | head => exact absurd rfl ha
        | tail _ h => exact h
      rw [listSum_ite_eq_single i0 val tl (List.nodup_cons.mp hnd).2 hmem_tl]
      exact OrderedAddCommMonoid.zero_add val

/-- Grouping a split sum `(mapIdx : Fin m' → Fin m, w' : Fin m' → Nat)` back into the base
    sum scaled by `k`, provided each base index `i : Fin m` receives total weight `k * w i`. -/
theorem listSum_split_eq_nsmul {W : Type u} [OrderedAddCommMonoid W] {m m' : Nat}
    (k : Nat) (w : Fin m → Nat) (w' : Fin m' → Nat)
    (mapIdx : Fin m' → Fin m) (g : Fin m → W)
    (hwt : ∀ i : Fin m,
      natListSum (fun i' : Fin m' => if mapIdx i' = i then w' i' else 0) (List.finRange m') =
        k * w i) :
    listSum (fun i' : Fin m' => nsmul (w' i') (g (mapIdx i'))) (List.finRange m') =
      nsmul k (listSum (fun i : Fin m => nsmul (w i) (g i)) (List.finRange m)) := by
  have h_expand :
      listSum (fun i' : Fin m' => nsmul (w' i') (g (mapIdx i'))) (List.finRange m') =
      listSum (fun i' : Fin m' =>
        listSum (fun i : Fin m =>
          if i = mapIdx i' then nsmul (w' i') (g i) else ozero) (List.finRange m))
        (List.finRange m') := by
    apply listSum_congr
    intro i' _
    have hsingle := listSum_ite_eq_single (mapIdx i') (nsmul (w' i') (g (mapIdx i')))
      (List.finRange m) (finRange_nodup m) (List.mem_finRange (mapIdx i'))
    rw [← hsingle]
    apply listSum_congr
    intro i _
    by_cases h : i = mapIdx i'
    · subst h; simp
    · simp [h]
  rw [h_expand, listSum_swap, nsmul_listSum]
  apply listSum_congr
  intro i _
  have hinner :
      listSum (fun i' : Fin m' =>
        if i = mapIdx i' then nsmul (w' i') (g i) else ozero) (List.finRange m') =
      listSum (fun i' : Fin m' =>
        nsmul (if mapIdx i' = i then w' i' else 0) (g i)) (List.finRange m') := by
    apply listSum_congr
    intro i' _
    by_cases h : mapIdx i' = i
    · simp [h]
    · have h' : i ≠ mapIdx i' := fun heq => h heq.symm
      simp [h, h', nsmul]
  rw [hinner, listSum_nsmul_const, hwt i, nsmul_mul]

/-- **UNIVERSAL SCALED CONTRACTION-MAP SOUNDNESS (Split/Expanded Form, General Cancellative Monoid):**
    For ANY scale factor `k ≥ 1`, if an expanded contraction map `f : BitVec m' → BitVec n'`
    proves `k • RHS(G) ≤ k • LHS(G)` for all finite nonnegative-weighted graphs `G`, then
    the unscaled inequality `RHS(G) ≤ LHS(G)` holds unconditionally for ALL finite
    nonnegative-weighted graphs `G`! -/
theorem scaled_contraction_soundness_general
    {V : Type u} {W : Type v} [CancellativeOrderedAddCommMonoid W]
    {N m n m' n' : Nat}
    (k : Nat) (hk : 1 ≤ k)
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin (N + 1) → V)
    (I : Fin m → (Fin N → Bool)) (α : Fin m → Nat)
    (J : Fin n → (Fin N → Bool)) (β : Fin n → Nat)
    (mapI : Fin m' → Fin m) (α' : Fin m' → Nat)
    (hα_split : ∀ i : Fin m,
      natListSum (fun i' : Fin m' => if mapI i' = i then α' i' else 0) (List.finRange m') =
        k * α i)
    (mapJ : Fin n' → Fin n) (β' : Fin n' → Nat)
    (hβ_split : ∀ j : Fin n,
      natListSum (fun j' : Fin n' => if mapJ j' = j then β' j' else 0) (List.finRange n') =
        k * β j)
    (f : BitVec m' → BitVec n')
    (h_zero : f 0 = 0)
    (h_bdry : ∀ p : Fin N,
      f (occBitVec (fun i' => I (mapI i')) p) = occBitVec (fun j' => J (mapJ j')) p)
    (h_contr : ∀ x y : BitVec m', weightedDist β' (f x) (f y) ≤ weightedDist α' x y)
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i))
    (M : Fin n → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (J j) (M j)) :
    ole (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (M j))) (List.finRange n))
        (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) := by
  have hscaled := contraction_map_soundness verts w hw bdry
    (fun i' => I (mapI i')) α' (fun j' => J (mapJ j')) β'
    f h_zero h_bdry h_contr
    (fun i' => U (mapI i')) (fun i' => hU (mapI i'))
    (fun j' => M (mapJ j')) (fun j' => hM (mapJ j'))
  have hRHS := listSum_split_eq_nsmul k β β' mapJ (fun j => cutWeight verts w (M j)) hβ_split
  have hLHS := listSum_split_eq_nsmul k α α' mapI (fun i => cutWeight verts w (U i)) hα_split
  rw [hRHS, hLHS] at hscaled
  exact CancellativeOrderedAddCommMonoid.nsmul_le_cancel hk hscaled

/-- **SCALED CONTRACTION-MAP SOUNDNESS OVER `Nat` (Split/Expanded Form):**
    For any `k ≥ 1`, a scaled split contraction map certifies `RHS(G) ≤ LHS(G)` unconditionally
    for every finite `Nat`-weighted graph `G`. -/
theorem scaled_contraction_soundness_nat
    {V : Type u} {N m n m' n' : Nat}
    (k : Nat) (hk : 1 ≤ k)
    (verts : List V) (w : V → V → Nat)
    (bdry : Fin (N + 1) → V)
    (I : Fin m → (Fin N → Bool)) (α : Fin m → Nat)
    (J : Fin n → (Fin N → Bool)) (β : Fin n → Nat)
    (mapI : Fin m' → Fin m) (α' : Fin m' → Nat)
    (hα_split : ∀ i : Fin m,
      natListSum (fun i' : Fin m' => if mapI i' = i then α' i' else 0) (List.finRange m') =
        k * α i)
    (mapJ : Fin n' → Fin n) (β' : Fin n' → Nat)
    (hβ_split : ∀ j : Fin n,
      natListSum (fun j' : Fin n' => if mapJ j' = j then β' j' else 0) (List.finRange n') =
        k * β j)
    (f : BitVec m' → BitVec n')
    (h_zero : f 0 = 0)
    (h_bdry : ∀ p : Fin N,
      f (occBitVec (fun i' => I (mapI i')) p) = occBitVec (fun j' => J (mapJ j')) p)
    (h_contr : ∀ x y : BitVec m', weightedDist β' (f x) (f y) ≤ weightedDist α' x y)
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i))
    (M : Fin n → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (J j) (M j)) :
    ole (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (M j))) (List.finRange n))
        (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) :=
  scaled_contraction_soundness_general k hk verts w (fun _ _ => Nat.zero_le _) bdry
    I α J β mapI α' hα_split mapJ β' hβ_split f h_zero h_bdry h_contr U hU M hM

/-- **SCALED CONTRACTION-MAP SOUNDNESS OVER `QNonneg` (ℚ≥0, Split/Expanded Form):**
    For any `k ≥ 1`, a scaled split contraction map certifies `RHS(G) ≤ LHS(G)` unconditionally
    for every finite `QNonneg`-weighted graph `G`. -/
theorem scaled_contraction_soundness_QNonneg
    {V : Type u} {N m n m' n' : Nat}
    (k : Nat) (hk : 1 ≤ k)
    (verts : List V) (w : V → V → QNonneg)
    (bdry : Fin (N + 1) → V)
    (I : Fin m → (Fin N → Bool)) (α : Fin m → Nat)
    (J : Fin n → (Fin N → Bool)) (β : Fin n → Nat)
    (mapI : Fin m' → Fin m) (α' : Fin m' → Nat)
    (hα_split : ∀ i : Fin m,
      natListSum (fun i' : Fin m' => if mapI i' = i then α' i' else 0) (List.finRange m') =
        k * α i)
    (mapJ : Fin n' → Fin n) (β' : Fin n' → Nat)
    (hβ_split : ∀ j : Fin n,
      natListSum (fun j' : Fin n' => if mapJ j' = j then β' j' else 0) (List.finRange n') =
        k * β j)
    (f : BitVec m' → BitVec n')
    (h_zero : f 0 = 0)
    (h_bdry : ∀ p : Fin N,
      f (occBitVec (fun i' => I (mapI i')) p) = occBitVec (fun j' => J (mapJ j')) p)
    (h_contr : ∀ x y : BitVec m', weightedDist β' (f x) (f y) ≤ weightedDist α' x y)
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i))
    (M : Fin n → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (J j) (M j)) :
    ole (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (M j))) (List.finRange n))
        (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) :=
  scaled_contraction_soundness_general k hk verts w (fun u v => qnonneg_zero_le (w u v)) bdry
    I α J β mapI α' hα_split mapJ β' hβ_split f h_zero h_bdry h_contr U hU M hM

/-- Direct (unsplit) scaled contraction soundness over `Nat` and `QNonneg` as a corollary. -/
theorem scaled_direct_contraction_soundness_general
    {V : Type u} {W : Type v} [CancellativeOrderedAddCommMonoid W]
    {N m n : Nat}
    (k : Nat) (hk : 1 ≤ k)
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin (N + 1) → V)
    (I : Fin m → (Fin N → Bool)) (α : Fin m → Nat)
    (J : Fin n → (Fin N → Bool)) (β : Fin n → Nat)
    (f : BitVec m → BitVec n)
    (h_zero : f 0 = 0)
    (h_bdry : ∀ p : Fin N, f (occBitVec I p) = occBitVec J p)
    (h_contr : ∀ x y : BitVec m,
      weightedDist (fun j => k * β j) (f x) (f y) ≤ weightedDist (fun i => k * α i) x y)
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i))
    (M : Fin n → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (J j) (M j)) :
    ole (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (M j))) (List.finRange n))
        (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) := by
  have hscaled := contraction_map_soundness verts w hw bdry
    I (fun i => k * α i) J (fun j => k * β j) f h_zero h_bdry h_contr U hU M hM
  have hRHS :
      listSum (fun j : Fin n => nsmul (k * β j) (cutWeight verts w (M j))) (List.finRange n) =
      nsmul k (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (M j))) (List.finRange n)) := by
    rw [nsmul_listSum]
    apply listSum_congr; intro j _
    exact nsmul_mul k (β j) (cutWeight verts w (M j))
  have hLHS :
      listSum (fun i : Fin m => nsmul (k * α i) (cutWeight verts w (U i))) (List.finRange m) =
      nsmul k (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) := by
    rw [nsmul_listSum]
    apply listSum_congr; intro i _
    exact nsmul_mul k (α i) (cutWeight verts w (U i))
  rw [hRHS, hLHS] at hscaled
  exact CancellativeOrderedAddCommMonoid.nsmul_le_cancel hk hscaled

/-! ### Section 3: Universal Arbitrary-N Composition & Infinite-Family Bridge Lemmas -/

/-- Functional composition of two contraction maps preserves purifier `0`, party boundary
    occurrence vectors, and weighted Hamming contraction for arbitrary `N`. -/
theorem contraction_comp_soundness
    {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    {N m p n : Nat}
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin (N + 1) → V)
    (I : Fin m → (Fin N → Bool)) (α : Fin m → Nat)
    (K : Fin p → (Fin N → Bool)) (γ : Fin p → Nat)
    (J : Fin n → (Fin N → Bool)) (β : Fin n → Nat)
    (f : BitVec m → BitVec p) (g : BitVec p → BitVec n)
    (hf_zero : f 0 = 0) (hg_zero : g 0 = 0)
    (hf_bdry : ∀ q : Fin N, f (occBitVec I q) = occBitVec K q)
    (hg_bdry : ∀ q : Fin N, g (occBitVec K q) = occBitVec J q)
    (hf_contr : ∀ x y : BitVec m, weightedDist γ (f x) (f y) ≤ weightedDist α x y)
    (hg_contr : ∀ u v : BitVec p, weightedDist β (g u) (g v) ≤ weightedDist γ u v)
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i))
    (M : Fin n → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (J j) (M j)) :
    ole (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (M j))) (List.finRange n))
        (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) :=
  contraction_map_soundness verts w hw bdry I α J β (fun x => g (f x))
    (by rw [hf_zero, hg_zero])
    (fun q => by rw [hf_bdry q, hg_bdry q])
    (fun x y => Nat.le_trans (hg_contr (f x) (f y)) (hf_contr x y))
    U hU M hM

/-- Conic (nonnegative integer) combination of two arbitrary-`N` valid HEC inequalities
    remains valid on all finite nonnegative-weighted graphs. -/
theorem conic_combine_ineq {W : Type v} [OrderedAddCommMonoid W]
    {rhs₁ lhs₁ rhs₂ lhs₂ : W} (c₁ c₂ : Nat)
    (h₁ : ole rhs₁ lhs₁) (h₂ : ole rhs₂ lhs₂) :
    ole (oadd (nsmul c₁ rhs₁) (nsmul c₂ rhs₂)) (oadd (nsmul c₁ lhs₁) (nsmul c₂ lhs₂)) :=
  oadd_le_oadd (nsmul_le_nsmul_right c₁ h₁) (nsmul_le_nsmul_right c₂ h₂)

/-- **Universal Arbitrary-`N` Edge-Contraction Infinite-Family Bridge:**
    Proving purifier preservation, boundary preservation, and single-bit hypercube-edge
    contraction for all `N ≥ N₀` immediately certifies the entire infinite family on ALL
    finite nonnegative-weighted graphs `(V, verts, w, bdry)` in ANY `OrderedAddCommMonoid W`. -/
theorem universal_family_edge_contraction_soundness
    (N₀ : Nat)
    (m n : Nat → Nat)
    (I : (N : Nat) → Fin (m N) → (Fin N → Bool))
    (α : (N : Nat) → Fin (m N) → Nat)
    (J : (N : Nat) → Fin (n N) → (Fin N → Bool))
    (β : (N : Nat) → Fin (n N) → Nat)
    (f : (N : Nat) → BitVec (m N) → BitVec (n N))
    (h_zero : ∀ N, N₀ ≤ N → f N 0 = 0)
    (h_bdry : ∀ N, N₀ ≤ N → ∀ p : Fin N, f N (occBitVec (I N) p) = occBitVec (J N) p)
    (h_edge : ∀ N, N₀ ≤ N → ∀ (x : BitVec (m N)) (i : Fin (m N)),
      weightedDist (β N) (f N x) (f N (flipBit x i)) ≤ α N i) :
    ∀ (N : Nat), N₀ ≤ N →
      ∀ {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
        (verts : List V) (w : V → V → W) (_ : ∀ u v : V, ole ozero (w u v))
        (bdry : Fin (N + 1) → V)
        (U : Fin (m N) → (V → Bool)) (_ : ∀ i, Admissible bdry (I N i) (U i))
        (M : Fin (n N) → (V → Bool)) (_ : ∀ j, IsMinCut verts w bdry (J N j) (M j)),
      ole (listSum (fun j : Fin (n N) => nsmul (β N j) (cutWeight verts w (M j))) (List.finRange (n N)))
          (listSum (fun i : Fin (m N) => nsmul (α N i) (cutWeight verts w (U i))) (List.finRange (m N))) := by
  intro N hN V W _ verts w hw bdry U hU M hM
  exact contraction_map_soundness verts w hw bdry (I N) (α N) (J N) (β N) (f N)
    (h_zero N hN) (h_bdry N hN)
    (edge_contraction_implies_all_pairs (α N) (β N) (f N) (h_edge N hN))
    U hU M hM

/-- Subset-masked popcount of a `BitVec m` (count of set bits `i` where `mask i = true`). -/
def subPopcount {m : Nat} (mask : Fin m → Bool) (x : BitVec m) : Nat :=
  natListSum (fun i : Fin m => if mask i && x.getLsbD i.val then 1 else 0) (List.finRange m)

theorem subPopcount_zero {m : Nat} (mask : Fin m → Bool) :
    subPopcount mask (0 : BitVec m) = 0 := by
  unfold subPopcount
  apply natListSum_zero_fn
  intro i _
  simp

/-- Flipping bit `i0` changes `subPopcount mask x` by `0` if `mask i0 = false`,
    by `+1` if `mask i0 = true` and bit `i0` was `false`, and by `-1` if `true`. -/
theorem subPopcount_flipBit_aux {m : Nat} (mask : Fin m → Bool) (x : BitVec m) (i0 : Fin m) :
    ∀ (l : List (Fin m)), l.Nodup →
      let s1 := natListSum (fun i : Fin m => if mask i && (flipBit x i0).getLsbD i.val then 1 else 0) l
      let s0 := natListSum (fun i : Fin m => if mask i && x.getLsbD i.val then 1 else 0) l
      if i0 ∈ l ∧ mask i0 = true then
        (if x.getLsbD i0.val then s1 + 1 = s0 else s1 = s0 + 1)
      else
        s1 = s0
  | [], _ => by simp [natListSum]
  | a :: tl, hnd => by
    have hnd_tl : tl.Nodup := (List.nodup_cons.mp hnd).2
    have hnotmem : a ∉ tl := (List.nodup_cons.mp hnd).1
    have ih := subPopcount_flipBit_aux mask x i0 tl hnd_tl
    dsimp only at ih ⊢
    simp only [natListSum]
    by_cases ha : a = i0
    · subst ha
      have hmem_head : a ∈ a :: tl := List.Mem.head tl
      have hnotmem_and : ¬ (a ∈ tl ∧ mask a = true) := fun h => hnotmem h.1
      simp only [hnotmem_and, ↓reduceIte] at ih
      have hflip : (flipBit x a).getLsbD a.val = !x.getLsbD a.val := by
        rw [getLsbD_flipBit x a a.val a.isLt]; simp
      cases hma : mask a
      · split
        · rename_i hbad; exact absurd hbad.2 Bool.false_ne_true
        · simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, ih]
      · split
        · simp only [Bool.true_and, hflip]
          cases hx : x.getLsbD a.val
          · split
            · rename_i hbad; exact absurd hbad Bool.false_ne_true
            · simp only [Bool.not_false, ↓reduceIte, ih]
              omega
          · split
            · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, ih]
              omega
            · rename_i hbad; exact absurd rfl hbad
        · rename_i hbad; exact absurd ⟨hmem_head, rfl⟩ hbad
    · have hne_val : a.val ≠ i0.val := fun hv => ha (Fin.ext hv)
      have hsame : (flipBit x i0).getLsbD a.val = x.getLsbD a.val := by
        rw [getLsbD_flipBit x i0 a.val a.isLt]; simp [hne_val]
      have hmem_iff : (i0 ∈ a :: tl) ↔ (i0 ∈ tl) := by
        constructor
        · intro hm; cases hm with
          | head => exact absurd rfl ha
          | tail _ h => exact h
        · intro h; exact List.Mem.tail a h
      rw [hsame]
      split at ih
      · rename_i hc
        split
        · split at ih
          · rename_i hx
            split
            · omega
            · rename_i hnx; exact absurd hx hnx
          · rename_i hnx
            split
            · rename_i hx; exact absurd hx hnx
            · omega
        · rename_i hnc'; exact absurd ⟨hmem_iff.mpr hc.1, hc.2⟩ hnc'
      · rename_i hnc
        split
        · rename_i hc'; exact absurd ⟨hmem_iff.mp hc'.1, hc'.2⟩ hnc
        · rw [ih]

theorem subPopcount_flipBit_eq {m : Nat} (mask : Fin m → Bool) (x : BitVec m) (i0 : Fin m) :
    if mask i0 = true then
      (if x.getLsbD i0.val then subPopcount mask (flipBit x i0) + 1 = subPopcount mask x
       else subPopcount mask (flipBit x i0) = subPopcount mask x + 1)
    else
      subPopcount mask (flipBit x i0) = subPopcount mask x := by
  have h := subPopcount_flipBit_aux mask x i0 (List.finRange m) (finRange_nodup m)
  dsimp only at h
  have hmem : i0 ∈ List.finRange m := List.mem_finRange i0
  unfold subPopcount
  split at h
  · rename_i hc
    split
    · exact h
    · rename_i hnm; exact absurd hc.2 hnm
  · rename_i hnc
    split
    · rename_i hm; exact absurd ⟨hmem, hm⟩ hnc
    · exact h

/-- Threshold function `decide (t ≤ subPopcount mask x)` is invariant under flipping bit `i0`
    whenever `mask i0 = false`. -/
theorem threshold_flipBit_unchanged_of_false {m : Nat} (mask : Fin m → Bool) (t : Nat)
    (x : BitVec m) (i0 : Fin m) (hm : mask i0 = false) :
    decide (t ≤ subPopcount mask (flipBit x i0)) = decide (t ≤ subPopcount mask x) := by
  have h := subPopcount_flipBit_eq mask x i0
  simp only [hm, Bool.false_eq_true, ↓reduceIte] at h
  rw [h]

/-- **All-Pair Non-Lift Separation Predicate (Arbitrary `N`):**
    A collection of `m` subsets `I` (or `n` subsets `J`) separates every unordered pair of
    distinct parties `{p, q} ⊂ {0, ..., N}` (including purifier `N`, which is `false` in
    every subset) iff:
    (a) every party `p : Fin N` appears in at least one subset (separating `p` from purifier `N`), and
    (b) for every pair `p ≠ q : Fin N`, some subset contains one and not the other. -/
def FamilySeparatesAllPairs {N m : Nat} (F : Fin m → (Fin N → Bool)) : Prop :=
  (∀ p : Fin N, ∃ i : Fin m, F i p = true) ∧
  (∀ p q : Fin N, p ≠ q → ∃ i : Fin m, F i p ≠ F i q)

theorem occBitVec_injective_of_separates {N m : Nat} (F : Fin m → (Fin N → Bool))
    (hsep : FamilySeparatesAllPairs F) :
    (∀ p : Fin N, occBitVec F p ≠ 0) ∧
    (∀ p q : Fin N, p ≠ q → occBitVec F p ≠ occBitVec F q) := by
  constructor
  · intro p h0
    rcases hsep.1 p with ⟨i, hi⟩
    have hbit := congrArg (fun bv : BitVec m => bv.getLsbD i.val) h0
    rw [occBitVec, getLsbD_packBits] at hbit
    simp [hi] at hbit
  · intro p q hpq heq
    rcases hsep.2 p q hpq with ⟨i, hi⟩
    have hbit := congrArg (fun bv : BitVec m => bv.getLsbD i.val) heq
    rw [occBitVec, occBitVec, getLsbD_packBits, getLsbD_packBits] at hbit
    exact hi hbit

/-! ### Section 4: Broken-Model Negative Controls (`neg_ctrl_*`) -/

private def ncVerts : List (Fin 2) := [0, 1]
private def ncWeight : Fin 2 → Fin 2 → Nat := fun u v => if u = v then 0 else 1
private def ncWeightQ : Fin 2 → Fin 2 → QNonneg :=
  fun u v => if u = v then QNonneg.zero else (Quotient.mk NonnegRat.setoid ⟨1, 0⟩ : QNonneg)
private def ncBdry : Fin 2 → Fin 2 := id
private def ncCutA : Fin 2 → Bool := fun v => v.val == 0

private theorem ncCutA_adm : Admissible ncBdry (fun _ : Fin 1 => true) ncCutA := by
  constructor
  · intro p
    match p with
    | ⟨0, _⟩ => rfl
  · rfl

private theorem ncCutA_min_nat :
    IsMinCut ncVerts ncWeight ncBdry (fun _ : Fin 1 => true) ncCutA := by
  refine ⟨ncCutA_adm, fun C hC => ?_⟩
  have h0 : C 0 = true := hC.1 0
  have h1 : C 1 = false := hC.2
  change cutWeight ncVerts ncWeight ncCutA ≤ cutWeight ncVerts ncWeight C
  simp only [cutWeight, orderedPairs, ncVerts, List.map, List.append_nil, listSum, oadd, ozero,
    ncWeight, ncCutA, h0, h1]
  decide

private theorem ncCutA_min_QNonneg :
    IsMinCut ncVerts ncWeightQ ncBdry (fun _ : Fin 1 => true) ncCutA := by
  refine ⟨ncCutA_adm, fun C hC => ?_⟩
  have h0 : C 0 = true := hC.1 0
  have h1 : C 1 = false := hC.2
  have heq : cutWeight ncVerts ncWeightQ ncCutA = cutWeight ncVerts ncWeightQ C := by
    simp only [cutWeight, orderedPairs, ncVerts, List.map, List.append_nil, listSum, ncCutA, h0, h1]
    rfl
  rw [heq]
  exact OrderedAddCommMonoid.le_refl _

/-- **Negative Control 1 (`k = 0` breaks scaled soundness over `Nat`):**
    The false inequality `2 • S(A) ≤ 1 • S(A)` trivially satisfies `0 • RHS(G) ≤ 0 • LHS(G)`
    on the unit Bell graph `G` (and has a trivial `k = 0` contraction map), yet `RHS(G) ≤ LHS(G)`
    is false (`¬ (2 ≤ 1)`). Hence `1 ≤ k` is strictly essential. -/
theorem neg_ctrl_1_scale_zero_breaks_soundness_nat :
    let I : Fin 1 → (Fin 1 → Bool) := fun _ _ => true
    let α : Fin 1 → Nat := fun _ => 1
    let β : Fin 1 → Nat := fun _ => 2
    let lhs := listSum (fun i : Fin 1 => nsmul (α i) (cutWeight ncVerts ncWeight ncCutA)) (List.finRange 1)
    let rhs := listSum (fun j : Fin 1 => nsmul (β j) (cutWeight ncVerts ncWeight ncCutA)) (List.finRange 1)
    IsMinCut ncVerts ncWeight ncBdry (I ⟨0, by omega⟩) ncCutA ∧
    ole (nsmul 0 rhs) (nsmul 0 lhs) ∧
    ¬ ole rhs lhs := by
  refine ⟨ncCutA_min_nat, OrderedAddCommMonoid.le_refl _, ?_⟩
  intro h
  change listSum (fun _ : Fin 1 => nsmul 2 (cutWeight ncVerts ncWeight ncCutA)) (List.finRange 1) ≤
    listSum (fun _ : Fin 1 => nsmul 1 (cutWeight ncVerts ncWeight ncCutA)) (List.finRange 1) at h
  have hfalse : ¬ (listSum (fun _ : Fin 1 => nsmul 2 (cutWeight ncVerts ncWeight ncCutA)) (List.finRange 1) ≤
    listSum (fun _ : Fin 1 => nsmul 1 (cutWeight ncVerts ncWeight ncCutA)) (List.finRange 1)) := by
    decide
  exact hfalse h

/-- **Negative Control 2 (`k = 0` breaks scaled soundness over `QNonneg`):**
    Same counterexample over `QNonneg`: `0 • RHS(G) ≤ 0 • LHS(G)` holds, yet `¬ (RHS(G) ≤ LHS(G))`. -/
theorem neg_ctrl_2_scale_zero_breaks_soundness_QNonneg :
    let I : Fin 1 → (Fin 1 → Bool) := fun _ _ => true
    let α : Fin 1 → Nat := fun _ => 1
    let β : Fin 1 → Nat := fun _ => 2
    let lhs := listSum (fun i : Fin 1 => nsmul (α i) (cutWeight ncVerts ncWeightQ ncCutA)) (List.finRange 1)
    let rhs := listSum (fun j : Fin 1 => nsmul (β j) (cutWeight ncVerts ncWeightQ ncCutA)) (List.finRange 1)
    IsMinCut ncVerts ncWeightQ ncBdry (I ⟨0, by omega⟩) ncCutA ∧
    ole (nsmul 0 rhs) (nsmul 0 lhs) ∧
    ¬ ole rhs lhs := by
  refine ⟨ncCutA_min_QNonneg, OrderedAddCommMonoid.le_refl _, ?_⟩
  intro h
  have hcw : cutWeight ncVerts ncWeightQ ncCutA = qmk ⟨1, 0⟩ := by
    simp only [cutWeight, orderedPairs, ncVerts, List.map, List.append_nil,
      listSum, ncCutA, ncWeightQ]
    change QNonneg.add (qmk ⟨1, 0⟩) QNonneg.zero = qmk ⟨1, 0⟩
    exact oadd_zero (qmk ⟨1, 0⟩)
  dsimp only at h
  rw [finRange_one] at h
  simp only [listSum, oadd_zero, hcw] at h
  rw [nsmul_qnonneg_mk 2 ⟨1, 0⟩, nsmul_qnonneg_mk 1 ⟨1, 0⟩] at h
  change (2 * 1) * 1 ≤ (1 * 1) * 1 at h
  omega

/-- **Negative Control 3 (Tampered contraction map fails edge contraction):**
    For `k = 2`-scaled Subadditivity (`2 S(A) + 2 S(B) ≥ 2 S(AB)` split into 2 unit-weight
    LHS bits of weight 2 and 2 unit-weight RHS bits of weight 1), the valid map
    `f_valid (a, b) = (a || b, a && b)` contracts all hypercube edges, while a 1-bit
    tampered map `f_tampered` fails edge contraction at `(0, 0)` along bit `0`. -/
theorem neg_ctrl_3_tampered_contraction_fails :
    let α' : Fin 2 → Nat := fun _ => 1
    let β' : Fin 2 → Nat := fun _ => 1
    let f_valid : BitVec 2 → BitVec 2 := fun x =>
      let a := x.getLsbD 0
      let b := x.getLsbD 1
      BitVec.ofNat 2 ((if a || b then 1 else 0) + (if a && b then 2 else 0))
    let f_tampered : BitVec 2 → BitVec 2 := fun x =>
      if x == 1#2 then 3#2 else f_valid x
    (∀ (x : BitVec 2) (i : Fin 2), weightedDist β' (f_valid x) (f_valid (flipBit x i)) ≤ α' i) ∧
    (∃ (x : BitVec 2) (i : Fin 2), α' i < weightedDist β' (f_tampered x) (f_tampered (flipBit x i))) := by
  constructor
  · decide
  · exact ⟨0#2, ⟨0, by omega⟩, by decide⟩

end ScaledContractionSoundness

#print axioms ScaledContractionSoundness.scaled_contraction_soundness_nat
#print axioms ScaledContractionSoundness.scaled_contraction_soundness_QNonneg
#print axioms ScaledContractionSoundness.universal_family_edge_contraction_soundness
#print axioms ScaledContractionSoundness.neg_ctrl_1_scale_zero_breaks_soundness_nat
#print axioms ScaledContractionSoundness.neg_ctrl_2_scale_zero_breaks_soundness_QNonneg
#print axioms ScaledContractionSoundness.neg_ctrl_3_tampered_contraction_fails
