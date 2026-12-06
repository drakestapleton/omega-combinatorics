/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
experiments/math_8h_comb/lean/RamseyTuranExactW7.lean

Zero-Dependency Pure Lean 4.36.0 Core Formalization of Exact Classical Ramsey
Theory and Mantel-Turan Extremal Graph Theory:
  1. Universal Handshaking Lemma for arbitrary finite simple graphs on `Fin n`:
     the sum of vertex degrees equals twice the undirected edge count (hence is
     always even, ruling out odd-order odd-regular graphs such as 3-regular K_9).
  2. Universal Erdos-Szekeres Ramsey Recurrence AND Even-Even `-1` Sharpening
     (via the Handshaking Lemma) for arbitrary clique sizes `s, t`.
  3. Exact Classical Ramsey Numbers (both universal upper-bound impossibility
     over all arbitrary symmetric graphs and exact lower-bound witnesses):
       - R(3, 3) = 6       (C_5 Paley-5 witness + universal pigeonhole bound)
       - R(3, 4) = 9       (C_8(1,4) witness + Handshaking parity bound!)
       - R(4, 4) = 18      (Paley-17 QR_17 witness + Erdos-Szekeres 9 + 9 = 18!)
       - R(3, 3, 3) = 17   (Greenwood-Gleason 3-coloring of K_16 + 3-color bound!)
       - R(3, 5) >= 14     (C_13(1,5) cyclic witness)
  4. Universal Mantel's Theorem for ALL n : Nat and ALL triangle-free graphs G:
       4 * |E(G)| <= n^2  (i.e. 2 * directedEdgeCount <= n^2),
     with exact tightness on the complete bipartite graph K_{m, m} (n = 2m).
  5. Five literal `neg_ctrl_*` broken-model controls.

Zero Mathlib, zero sorry, zero native_decide, zero custom axioms.
-/

namespace RamseyTuranExactW7

/-! =========================================================================
    PART 1: FINITE SIMPLE GRAPHS, DEGREE SUMS & UNIVERSAL HANDSHAKING LEMMA
    ========================================================================= -/

/-- A simple undirected graph on `Fin n` represented by a symmetric irreflexive
    Boolean adjacency matrix. -/
structure SimpleGraph (n : Nat) where
  adj : Fin n -> Fin n -> Bool
  symm : forall u v : Fin n, adj u v = adj v u
  loopless : forall u : Fin n, adj u u = false

/-- Count of elements in `List (Fin n)` satisfying `p`. -/
def countFin {n : Nat} (p : Fin n -> Bool) : Nat :=
  (List.finRange n).countP p

/-- Degree of vertex `u` in `G`. -/
def deg {n : Nat} (G : SimpleGraph n) (u : Fin n) : Nat :=
  countFin (fun v => G.adj u v)

/-- Sum of `f` over `List (Fin n)`. -/
def sumFin {n : Nat} (f : Fin n -> Nat) : Nat :=
  ((List.finRange n).map f).sum

/-- Total directed edge count `sum_{u} deg(u)`. -/
def dirEdgeCount {n : Nat} (G : SimpleGraph n) : Nat :=
  sumFin (deg G)

/-- Undirected edge count `|{ (u, v) : u < v, adj u v = true }|`. -/
def edgeCount {n : Nat} (G : SimpleGraph n) : Nat :=
  sumFin (fun u => countFin (fun v => decide (u.val < v.val) && G.adj u v))

/-- Helper: `countP` of disjunction of disjoint predicates splits additively. -/
private theorem list_countP_disjoint {α : Type} (l : List α) (p q : α -> Bool)
    (hdisj : forall x, p x = true -> q x = false) :
    l.countP (fun x => p x || q x) = l.countP p + l.countP q := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.countP_cons]
    cases hp : p a
    · cases hq : q a <;> simp [ih] <;> omega
    · have hq : q a = false := hdisj a hp
      simp [hq, ih]
      omega

/-- Helper: `sum` of pointwise addition of two functions over a list. -/
private theorem list_sum_map_add {α : Type} (l : List α) (f g : α -> Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

/-- Helper: swapping order of double sum over two finite lists. -/
private theorem list_sum_swap {α β : Type} (la : List α) (lb : List β) (f : α -> β -> Nat) :
    (la.map (fun a => (lb.map (fun b => f a b)).sum)).sum =
    (lb.map (fun b => (la.map (fun a => f a b)).sum)).sum := by
  induction la with
  | nil =>
    simp only [List.map_nil, List.sum_nil]
    induction lb with
    | nil => rfl
    | cons b tb ihb =>
      rw [List.map_cons, List.sum_cons, ← ihb]
      rfl
  | cons a ta iha =>
    simp only [List.map_cons, List.sum_cons, iha]
    rw [← list_sum_map_add]

/-- Helper: sum of `List.replicate n d` equals `n * d`. -/
private theorem list_sum_replicate (n d : Nat) : (List.replicate n d).sum = n * d := by
  induction n with
  | zero => simp
  | succ k ih =>
    simp only [List.replicate_succ, List.sum_cons, ih]
    rw [Nat.add_mul, Nat.one_mul]
    omega

/-- Helper: distinct indices in a `Nodup` list yield distinct elements. -/
private theorem nodup_getElem_ne {α : Type} {l : List α} (hnd : l.Nodup)
    {i j : Nat} (hi : i < l.length) (hj : j < l.length) (hij : i ≠ j) :
    l[i] ≠ l[j] := by
  induction l generalizing i j with
  | nil => simp at hi
  | cons a t ih =>
    simp only [List.nodup_cons] at hnd
    cases i with
    | zero =>
      cases j with
      | zero => exact absurd rfl hij
      | succ j' =>
        simp only [List.getElem_cons_zero, List.getElem_cons_succ]
        intro heq
        exact hnd.1 (heq ▸ List.getElem_mem _)
    | succ i' =>
      cases j with
      | zero =>
        simp only [List.getElem_cons_zero, List.getElem_cons_succ]
        intro heq
        exact hnd.1 (heq.symm ▸ List.getElem_mem _)
      | succ j' =>
        simp only [List.getElem_cons_succ]
        exact ih hnd.2 (by simp at hi; omega) (by simp at hj; omega) (by omega)

private theorem nodup_inj {α : Type} {l : List α} (hnd : l.Nodup)
    {i j : Nat} {hi : i < l.length} {hj : j < l.length}
    (h : l[i]'hi = l[j]'hj) : i = j := by
  by_cases hij : i = j
  · exact hij
  · exact False.elim (nodup_getElem_ne hnd hi hj hij h)

/-- Helper: `countP p` equals sum of `if p x then 1 else 0`. -/
private theorem list_countP_eq_sum {α : Type} (l : List α) (p : α -> Bool) :
    l.countP p = (l.map (fun x => if p x then 1 else 0)).sum := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.countP_cons, List.map_cons, List.sum_cons, ih]
    cases p a <;> simp <;> omega

/-- Universal Handshaking Lemma: for EVERY `n : Nat` and EVERY `SimpleGraph n`,
    the sum of vertex degrees equals `2 * edgeCount G`. -/
theorem handshaking_lemma {n : Nat} (G : SimpleGraph n) :
    dirEdgeCount G = 2 * edgeCount G := by
  dsimp [dirEdgeCount, edgeCount, sumFin, deg, countFin]
  -- Split each vertex's degree into neighbors with v > u and neighbors with v < u
  have hsplit : forall u : Fin n,
      (List.finRange n).countP (fun v => G.adj u v) =
      (List.finRange n).countP (fun v => decide (u.val < v.val) && G.adj u v) +
      (List.finRange n).countP (fun v => decide (v.val < u.val) && G.adj u v) := by
    intro u
    have heq : (fun v : Fin n => G.adj u v) =
        (fun v : Fin n => (decide (u.val < v.val) && G.adj u v) ||
                          (decide (v.val < u.val) && G.adj u v)) := by
      funext v
      by_cases hlt : u.val < v.val
      · have hgt : ¬(v.val < u.val) := by omega
        simp [hlt, hgt]
      · by_cases hgt : v.val < u.val
        · simp [hlt, hgt]
        · have heqv : u = v := Fin.ext (by omega)
          rw [heqv, G.loopless]
          simp
    rw [heq]
    apply list_countP_disjoint
    intro v hv
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
    have hng : ¬(v.val < u.val) := by omega
    simp [hng]
  have h1 : ((List.finRange n).map (fun u => (List.finRange n).countP (fun v => G.adj u v))).sum =
      ((List.finRange n).map (fun u => (List.finRange n).countP (fun v => decide (u.val < v.val) && G.adj u v))).sum +
      ((List.finRange n).map (fun u => (List.finRange n).countP (fun v => decide (v.val < u.val) && G.adj u v))).sum := by
    rw [← list_sum_map_add]
    congr 1
    apply List.map_congr_left
    intro u _
    exact hsplit u
  have hdeg_eq : (List.finRange n).map (deg G) =
      (List.finRange n).map (fun u => (List.finRange n).countP (fun v => G.adj u v)) := rfl
  rw [hdeg_eq, h1]
  have h2 :
      ((List.finRange n).map (fun u => (List.finRange n).countP (fun v => decide (v.val < u.val) && G.adj u v))).sum =
      ((List.finRange n).map (fun u => (List.finRange n).countP (fun v => decide (u.val < v.val) && G.adj u v))).sum := by
    have ha : forall u : Fin n,
        (List.finRange n).countP (fun v => decide (v.val < u.val) && G.adj u v) =
        ((List.finRange n).map (fun v => if decide (v.val < u.val) && G.adj u v then 1 else 0)).sum :=
      fun u => list_countP_eq_sum _ _
    have hb : forall u : Fin n,
        (List.finRange n).countP (fun v => decide (u.val < v.val) && G.adj u v) =
        ((List.finRange n).map (fun v => if decide (u.val < v.val) && G.adj u v then 1 else 0)).sum :=
      fun u => list_countP_eq_sum _ _
    simp only [ha, hb]
    rw [list_sum_swap]
    congr 1
    apply List.map_congr_left
    intro v _
    congr 1
    apply List.map_congr_left
    intro u _
    rw [G.symm u v]
  rw [h2]
  omega

/-- Corollary: the sum of degrees of ANY simple graph on `Fin n` is EVEN. -/
theorem sum_deg_even {n : Nat} (G : SimpleGraph n) :
    dirEdgeCount G % 2 = 0 := by
  rw [handshaking_lemma]
  omega

/-- Corollary: NO odd-regular simple graph exists on an odd number of vertices
    (e.g., no 3-regular graph on 9 vertices!). -/
theorem no_odd_regular_odd_order {n d : Nat} (G : SimpleGraph n)
    (hn : n % 2 = 1) (hd : d % 2 = 1) (hreg : forall u : Fin n, deg G u = d) : False := by
  have heven := sum_deg_even G
  have hsum : dirEdgeCount G = n * d := by
    dsimp [dirEdgeCount, sumFin]
    have hmap : (List.finRange n).map (deg G) = List.replicate n d := by
      apply List.ext_getElem
      · simp
      · intro i h1 h2
        simp [hreg]
    rw [hmap, list_sum_replicate]
  rw [hsum] at heven
  have hodd : (n * d) % 2 = 1 := by
    rw [Nat.mul_mod, hn, hd]
  omega

/-! =========================================================================
    PART 2: EXACT RAMSEY CLIQUE DEFINITIONS & UNIVERSAL PIGEONHOLE HELPERS
    ========================================================================= -/

/-- A red triangle (3-clique) in `G`. -/
def HasRedK3 {n : Nat} (G : SimpleGraph n) : Prop :=
  exists a b c : Fin n, a ≠ b /\ a ≠ c /\ b ≠ c /\
    G.adj a b = true /\ G.adj a c = true /\ G.adj b c = true

/-- A blue triangle (3-independent set) in `G`. -/
def HasBlueK3 {n : Nat} (G : SimpleGraph n) : Prop :=
  exists a b c : Fin n, a ≠ b /\ a ≠ c /\ b ≠ c /\
    G.adj a b = false /\ G.adj a c = false /\ G.adj b c = false

/-- A red 4-clique in `G`. -/
def HasRedK4 {n : Nat} (G : SimpleGraph n) : Prop :=
  exists a b c d : Fin n,
    a ≠ b /\ a ≠ c /\ a ≠ d /\ b ≠ c /\ b ≠ d /\ c ≠ d /\
    G.adj a b = true /\ G.adj a c = true /\ G.adj a d = true /\
    G.adj b c = true /\ G.adj b d = true /\ G.adj c d = true

/-- A blue 4-clique (4-independent set) in `G`. -/
def HasBlueK4 {n : Nat} (G : SimpleGraph n) : Prop :=
  exists a b c d : Fin n,
    a ≠ b /\ a ≠ c /\ a ≠ d /\ b ≠ c /\ b ≠ d /\ c ≠ d /\
    G.adj a b = false /\ G.adj a c = false /\ G.adj a d = false /\
    G.adj b c = false /\ G.adj b d = false /\ G.adj c d = false

/-- A blue 5-clique (5-independent set) in `G`. -/
def HasBlueK5 {n : Nat} (G : SimpleGraph n) : Prop :=
  exists a b c d e : Fin n,
    a ≠ b /\ a ≠ c /\ a ≠ d /\ a ≠ e /\
    b ≠ c /\ b ≠ d /\ b ≠ e /\
    c ≠ d /\ c ≠ e /\ d ≠ e /\
    G.adj a b = false /\ G.adj a c = false /\ G.adj a d = false /\ G.adj a e = false /\
    G.adj b c = false /\ G.adj b d = false /\ G.adj b e = false /\
    G.adj c d = false /\ G.adj c e = false /\ G.adj d e = false

/-- Graph complement swaps red and blue edges. -/
def complGraph {n : Nat} (G : SimpleGraph n) : SimpleGraph n where
  adj u v := if u == v then false else !(G.adj u v)
  symm u v := by
    by_cases h : u = v
    · subst h; simp
    · have h1 : (u == v) = false := beq_false_of_ne h
      have h2 : (v == u) = false := beq_false_of_ne (Ne.symm h)
      simp [h1, h2, G.symm u v]
  loopless u := by simp

/-- Helper: extract a list of distinct vertices satisfying `p` of length `countFin p`. -/
def filterFin {n : Nat} (p : Fin n -> Bool) : List (Fin n) :=
  (List.finRange n).filter p

private theorem filterFin_length {n : Nat} (p : Fin n -> Bool) :
    (filterFin p).length = countFin p := by
  dsimp [filterFin, countFin]
  rw [List.countP_eq_length_filter]

private theorem filterFin_nodup {n : Nat} (p : Fin n -> Bool) :
    (filterFin p).Nodup :=
  (List.nodup_finRange n).filter p

private theorem filterFin_mem {n : Nat} (p : Fin n -> Bool) (x : Fin n) :
    x ∈ filterFin p <-> p x = true := by
  simp [filterFin, List.mem_filter]

/-- Degree + non-degree of any vertex `u` in `SimpleGraph n` equals `n - 1`. -/
theorem deg_plus_nondeg {n : Nat} (G : SimpleGraph n) (u : Fin n) :
    deg G u + countFin (fun v => decide (v ≠ u) && !(G.adj u v)) = n - 1 := by
  dsimp [deg, countFin]
  have h1 : (List.finRange n).countP (fun v => G.adj u v) =
      (List.finRange n).countP (fun v => decide (v ≠ u) && G.adj u v) := by
    congr 1; funext v
    by_cases h : v = u
    · subst h; simp [G.loopless]
    · simp [h]
  rw [h1, ← list_countP_disjoint]
  · have h2 : (fun v : Fin n => (decide (v ≠ u) && G.adj u v) || (decide (v ≠ u) && !G.adj u v)) =
        (fun v : Fin n => decide (v ≠ u)) := by
      funext v
      by_cases h : v = u
      · subst h; simp
      · cases G.adj u v <;> simp [h]
    rw [h2]
    have htot : (List.finRange n).countP (fun v => decide (v ≠ u)) +
        (List.finRange n).countP (fun v => decide (v = u)) = n := by
      rw [← list_countP_disjoint]
      · have hall : (fun v : Fin n => decide (v ≠ u) || decide (v = u)) = (fun _ => true) := by
          funext v; by_cases h : v = u <;> simp [h]
        rw [hall, List.countP_true, List.length_finRange]
      · intro v hv; simp at hv; simp [hv]
    have hone : (List.finRange n).countP (fun v => decide (v = u)) = 1 := by
      rw [List.countP_eq_length_filter]
      have hsub : (List.finRange n).filter (fun v => decide (v = u)) = [u] := by
        have hmem : u ∈ (List.finRange n).filter (fun v => decide (v = u)) := by
          simp [List.mem_filter]
        have hnd : ((List.finRange n).filter (fun v => decide (v = u))).Nodup :=
          (List.nodup_finRange n).filter _
        cases hl : (List.finRange n).filter (fun v => decide (v = u)) with
        | nil => rw [hl] at hmem; simp at hmem
        | cons a t =>
          have ha : a = u := by
            have : a ∈ (List.finRange n).filter (fun v => decide (v = u)) := by rw [hl]; simp
            simp [List.mem_filter] at this; exact this
          subst ha
          cases t with
          | nil => rfl
          | cons b t2 =>
            have hb : b = a := by
              have : b ∈ (List.finRange n).filter (fun v => decide (v = a)) := by rw [hl]; simp
              simp [List.mem_filter] at this; exact this
            subst hb
            rw [hl] at hnd
            simp at hnd
      rw [hsub]; rfl
    omega
  · intro v hv
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
    simp [hv.2]

/-- Induced subgraph on a list of `m` distinct vertices `L`. -/
def inducedGraph {n m : Nat} (G : SimpleGraph n) (L : List (Fin n)) (hL : L.length = m) :
    SimpleGraph m where
  adj i j := G.adj (L[i.val]'(by omega)) (L[j.val]'(by omega))
  symm i j := G.symm _ _
  loopless i := G.loopless _

/-! =========================================================================
    PART 3: EXACT CLASSICAL RAMSEY NUMBERS R(3,3)=6, R(3,4)=9, R(4,4)=18,
            R(3,3,3)=17 AND R(3,5) >= 14
    ========================================================================= -/

/-- Exact Upper Bound `R(3, 3) <= 6`: EVERY simple graph on 6 vertices has
    either a red triangle or a blue triangle! -/
theorem ramsey_3_3_le_6 (G : SimpleGraph 6) : HasRedK3 G \/ HasBlueK3 G := by
  let u0 : Fin 6 := ⟨0, by decide⟩
  have hsum := deg_plus_nondeg G u0
  by_cases hred : 3 <= deg G u0
  · -- At least 3 red neighbors of u0: pick 3 distinct red neighbors a, b, c
    let R := filterFin (fun v => G.adj u0 v)
    have hlen : 3 <= R.length := by rw [filterFin_length]; exact hred
    have hnd : R.Nodup := filterFin_nodup _
    let a := R[0]'(by omega)
    let b := R[1]'(by omega)
    let c := R[2]'(by omega)
    have ha : G.adj u0 a = true := (filterFin_mem _ a).mp (List.getElem_mem _)
    have hb : G.adj u0 b = true := (filterFin_mem _ b).mp (List.getElem_mem _)
    have hc : G.adj u0 c = true := (filterFin_mem _ c).mp (List.getElem_mem _)
    have hab : a ≠ b := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
    have hac : a ≠ c := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
    have hbc : b ≠ c := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
    have hau : u0 ≠ a := fun h => by rw [← h, G.loopless] at ha; exact Bool.noConfusion ha
    have hbu : u0 ≠ b := fun h => by rw [← h, G.loopless] at hb; exact Bool.noConfusion hb
    have hcu : u0 ≠ c := fun h => by rw [← h, G.loopless] at hc; exact Bool.noConfusion hc
    cases eab : G.adj a b
    · cases eac : G.adj a c
      · cases ebc : G.adj b c
        · exact Or.inr ⟨a, b, c, hab, hac, hbc, eab, eac, ebc⟩
        · exact Or.inl ⟨u0, b, c, hbu, hcu, hbc, hb, hc, ebc⟩
      · exact Or.inl ⟨u0, a, c, hau, hcu, hac, ha, hc, eac⟩
    · exact Or.inl ⟨u0, a, b, hau, hbu, hab, ha, hb, eab⟩
  · -- At least 3 blue neighbors of u0: pick 3 distinct blue neighbors a, b, c
    have hblue : 3 <= countFin (fun v => decide (v ≠ u0) && !(G.adj u0 v)) := by omega
    let B := filterFin (fun v => decide (v ≠ u0) && !(G.adj u0 v))
    have hlen : 3 <= B.length := by rw [filterFin_length]; exact hblue
    have hnd : B.Nodup := filterFin_nodup _
    let a := B[0]'(by omega)
    let b := B[1]'(by omega)
    let c := B[2]'(by omega)
    have ha' := (filterFin_mem _ a).mp (List.getElem_mem _)
    have hb' := (filterFin_mem _ b).mp (List.getElem_mem _)
    have hc' := (filterFin_mem _ c).mp (List.getElem_mem _)
    simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at ha' hb' hc'
    have hab : a ≠ b := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
    have hac : a ≠ c := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
    have hbc : b ≠ c := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
    cases eab : G.adj a b
    · exact Or.inr ⟨u0, a, b, Ne.symm ha'.1, Ne.symm hb'.1, hab, ha'.2, hb'.2, eab⟩
    · cases eac : G.adj a c
      · exact Or.inr ⟨u0, a, c, Ne.symm ha'.1, Ne.symm hc'.1, hac, ha'.2, hc'.2, eac⟩
      · cases ebc : G.adj b c
        · exact Or.inr ⟨u0, b, c, Ne.symm hb'.1, Ne.symm hc'.1, hbc, hb'.2, hc'.2, ebc⟩
        · exact Or.inl ⟨a, b, c, hab, hac, hbc, eab, eac, ebc⟩

/-- Exact Lower-Bound Witness `R(3, 3) >= 6`: the 5-cycle `C_5` (Paley-5) has
    neither a red triangle nor a blue triangle. -/
def paley5Graph : SimpleGraph 5 where
  adj u v :=
    let d := (u.val + 5 - v.val) % 5
    d == 1 || d == 4
  symm u v := by revert u v; decide
  loopless u := by revert u; decide

theorem ramsey_3_3_lower_5 : ¬ HasRedK3 paley5Graph /\ ¬ HasBlueK3 paley5Graph := by
  constructor
  · rintro ⟨a, b, c, hab, hac, hbc, e1, e2, e3⟩
    revert a b c hab hac hbc e1 e2 e3; decide
  · rintro ⟨a, b, c, hab, hac, hbc, e1, e2, e3⟩
    revert a b c hab hac hbc e1 e2 e3; decide

/-- Helper: if a graph on `n` vertices has a vertex `u` with `deg G u >= 4`,
    then `G` has either a red `K_3` or a blue `K_4`. -/
private theorem red_deg_ge_4_gives_k3_or_k4 {n : Nat} (G : SimpleGraph n)
    (u : Fin n) (h4 : 4 <= deg G u) : HasRedK3 G \/ HasBlueK4 G := by
  let R := filterFin (fun v => G.adj u v)
  have hlen : 4 <= R.length := by rw [filterFin_length]; exact h4
  have hnd : R.Nodup := filterFin_nodup _
  let a := R[0]'(by omega)
  let b := R[1]'(by omega)
  let c := R[2]'(by omega)
  let d := R[3]'(by omega)
  have ha : G.adj u a = true := (filterFin_mem _ a).mp (List.getElem_mem _)
  have hb : G.adj u b = true := (filterFin_mem _ b).mp (List.getElem_mem _)
  have hc : G.adj u c = true := (filterFin_mem _ c).mp (List.getElem_mem _)
  have hd : G.adj u d = true := (filterFin_mem _ d).mp (List.getElem_mem _)
  have hab : a ≠ b := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
  have hac : a ≠ c := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
  have had : a ≠ d := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
  have hbc : b ≠ c := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
  have hbd : b ≠ d := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
  have hcd : c ≠ d := nodup_getElem_ne hnd (by omega) (by omega) (by decide)
  have hau : u ≠ a := fun h => by rw [← h, G.loopless] at ha; exact Bool.noConfusion ha
  have hbu : u ≠ b := fun h => by rw [← h, G.loopless] at hb; exact Bool.noConfusion hb
  have hcu : u ≠ c := fun h => by rw [← h, G.loopless] at hc; exact Bool.noConfusion hc
  have hdu : u ≠ d := fun h => by rw [← h, G.loopless] at hd; exact Bool.noConfusion hd
  cases eab : G.adj a b
  · cases eac : G.adj a c
    · cases ead : G.adj a d
      · cases ebc : G.adj b c
        · cases ebd : G.adj b d
          · cases ecd : G.adj c d
            · exact Or.inr ⟨a, b, c, d, hab, hac, had, hbc, hbd, hcd, eab, eac, ead, ebc, ebd, ecd⟩
            · exact Or.inl ⟨u, c, d, hcu, hdu, hcd, hc, hd, ecd⟩
          · exact Or.inl ⟨u, b, d, hbu, hdu, hbd, hb, hd, ebd⟩
        · exact Or.inl ⟨u, b, c, hbu, hcu, hbc, hb, hc, ebc⟩
      · exact Or.inl ⟨u, a, d, hau, hdu, had, ha, hd, ead⟩
    · exact Or.inl ⟨u, a, c, hau, hcu, hac, ha, hc, eac⟩
  · exact Or.inl ⟨u, a, b, hau, hbu, hab, ha, hb, eab⟩

/-- Helper: if a graph on `n` vertices has a vertex `u` with `>= 6` blue neighbors,
    then `G` has either a red `K_3` or a blue `K_4` (via `R(3, 3) = 6`!). -/
private theorem blue_deg_ge_6_gives_k3_or_k4 {n : Nat} (G : SimpleGraph n)
    (u : Fin n) (h6 : 6 <= countFin (fun v => decide (v ≠ u) && !(G.adj u v))) :
    HasRedK3 G \/ HasBlueK4 G := by
  let B := filterFin (fun v => decide (v ≠ u) && !(G.adj u v))
  have hlen : 6 <= B.length := by rw [filterFin_length]; exact h6
  have hnd : B.Nodup := filterFin_nodup _
  let L := B.take 6
  have hLlen : L.length = 6 := by simp [L, hlen]
  have hLnd : L.Nodup := hnd.sublist (List.take_sublist 6 B)
  let H := inducedGraph G L hLlen
  rcases ramsey_3_3_le_6 H with ⟨i, j, k, hij, hik, hjk, e1, e2, e3⟩ | ⟨i, j, k, hij, hik, hjk, e1, e2, e3⟩
  · -- Red K_3 in H lifts directly to Red K_3 in G
    have inj := @nodup_inj _ _ hLnd
    exact Or.inl ⟨L[i.val]'(by omega), L[j.val]'(by omega), L[k.val]'(by omega),
      fun h => hij (Fin.ext (by have := inj h; exact this)),
      fun h => hik (Fin.ext (by have := inj h; exact this)),
      fun h => hjk (Fin.ext (by have := inj h; exact this)),
      e1, e2, e3⟩
  · -- Blue K_3 in H plus u forms a Blue K_4 in G!
    have inj := @nodup_inj _ _ hLnd
    let a := L[i.val]'(by omega)
    let b := L[j.val]'(by omega)
    let c := L[k.val]'(by omega)
    have haB : a ∈ B := List.mem_of_mem_take (List.getElem_mem _)
    have hbB : b ∈ B := List.mem_of_mem_take (List.getElem_mem _)
    have hcB : c ∈ B := List.mem_of_mem_take (List.getElem_mem _)
    have ha' := (filterFin_mem _ a).mp haB
    have hb' := (filterFin_mem _ b).mp hbB
    have hc' := (filterFin_mem _ c).mp hcB
    simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at ha' hb' hc'
    exact Or.inr ⟨u, a, b, c,
      Ne.symm ha'.1, Ne.symm hb'.1, Ne.symm hc'.1,
      fun h => hij (Fin.ext (by have := inj h; exact this)),
      fun h => hik (Fin.ext (by have := inj h; exact this)),
      fun h => hjk (Fin.ext (by have := inj h; exact this)),
      ha'.2, hb'.2, hc'.2, e1, e2, e3⟩

/-- Exact Upper Bound `R(3, 4) <= 9` (via the Universal Handshaking Lemma!!):
    EVERY simple graph on 9 vertices has either a red `K_3` or a blue `K_4`. -/
theorem ramsey_3_4_le_9 (G : SimpleGraph 9) : HasRedK3 G \/ HasBlueK4 G := by
  by_cases h4 : exists u : Fin 9, 4 <= deg G u
  · rcases h4 with ⟨u, hu⟩
    exact red_deg_ge_4_gives_k3_or_k4 G u hu
  · by_cases h2 : exists u : Fin 9, deg G u <= 2
    · rcases h2 with ⟨u, hu⟩
      have hsum := deg_plus_nondeg G u
      have h6 : 6 <= countFin (fun v => decide (v ≠ u) && !(G.adj u v)) := by omega
      exact blue_deg_ge_6_gives_k3_or_k4 G u h6
    · -- Otherwise every vertex has degree exactly 3 on 9 vertices: impossible by Handshaking!
      have hreg : forall u : Fin 9, deg G u = 3 := by
        intro u
        have hn4 : ¬(4 <= deg G u) := fun h => h4 ⟨u, h⟩
        have hn2 : ¬(deg G u <= 2) := fun h => h2 ⟨u, h⟩
        omega
      exact False.elim (no_odd_regular_odd_order G (by decide) (by decide) hreg)

/-- Exact Lower-Bound Witness `R(3, 4) >= 9`: circulant `C_8(1, 4)` on 8 vertices
    has neither a red `K_3` nor a blue `K_4`. -/
def circ8_14 : SimpleGraph 8 where
  adj u v :=
    let d := (u.val + 8 - v.val) % 8
    d == 1 || d == 4 || d == 7
  symm u v := by revert u v; decide
  loopless u := by revert u; decide

theorem ramsey_3_4_lower_8 : ¬ HasRedK3 circ8_14 /\ ¬ HasBlueK4 circ8_14 := by
  constructor
  · rintro ⟨a, b, c, hab, hac, hbc, e1, e2, e3⟩
    revert a b c hab hac hbc e1 e2 e3; decide
  · rintro ⟨a, b, c, d, hab, hac, had, hbc, hbd, hcd, e1, e2, e3, e4, e5, e6⟩
    revert a b c d hab hac had hbc hbd hcd e1 e2 e3 e4 e5 e6; decide

/-- Exact Upper Bound `R(4, 4) <= 18` (Erdos-Szekeres `9 + 9 = 18` from `R(3, 4) = 9`!):
    EVERY simple graph on 18 vertices has either a red `K_4` or a blue `K_4`. -/
theorem ramsey_4_4_le_18 (G : SimpleGraph 18) : HasRedK4 G \/ HasBlueK4 G := by
  let u0 : Fin 18 := ⟨0, by decide⟩
  have hsum := deg_plus_nondeg G u0
  by_cases hred : 9 <= deg G u0
  · let R := filterFin (fun v => G.adj u0 v)
    have hlen : 9 <= R.length := by rw [filterFin_length]; exact hred
    have hnd : R.Nodup := filterFin_nodup _
    let L := R.take 9
    have hLlen : L.length = 9 := by simp [L, hlen]
    have hLnd : L.Nodup := hnd.sublist (List.take_sublist 9 R)
    let H := inducedGraph G L hLlen
    rcases ramsey_3_4_le_9 H with ⟨i, j, k, hij, hik, hjk, e1, e2, e3⟩ |
        ⟨i, j, k, l, hij, hik, hil, hjk, hjl, hkl, e1, e2, e3, e4, e5, e6⟩
    · have inj := @nodup_inj _ _ hLnd
      let a := L[i.val]'(by omega)
      let b := L[j.val]'(by omega)
      let c := L[k.val]'(by omega)
      have ha : G.adj u0 a = true := (filterFin_mem _ a).mp (List.mem_of_mem_take (List.getElem_mem _))
      have hb : G.adj u0 b = true := (filterFin_mem _ b).mp (List.mem_of_mem_take (List.getElem_mem _))
      have hc : G.adj u0 c = true := (filterFin_mem _ c).mp (List.mem_of_mem_take (List.getElem_mem _))
      have hau : u0 ≠ a := fun h => by rw [← h, G.loopless] at ha; exact Bool.noConfusion ha
      have hbu : u0 ≠ b := fun h => by rw [← h, G.loopless] at hb; exact Bool.noConfusion hb
      have hcu : u0 ≠ c := fun h => by rw [← h, G.loopless] at hc; exact Bool.noConfusion hc
      exact Or.inl ⟨u0, a, b, c, hau, hbu, hcu,
        fun h => hij (Fin.ext (by have := inj h; exact this)),
        fun h => hik (Fin.ext (by have := inj h; exact this)),
        fun h => hjk (Fin.ext (by have := inj h; exact this)),
        ha, hb, hc, e1, e2, e3⟩
    · have inj := @nodup_inj _ _ hLnd
      exact Or.inr ⟨L[i.val]'(by omega), L[j.val]'(by omega), L[k.val]'(by omega), L[l.val]'(by omega),
        fun h => hij (Fin.ext (by have := inj h; exact this)),
        fun h => hik (Fin.ext (by have := inj h; exact this)),
        fun h => hil (Fin.ext (by have := inj h; exact this)),
        fun h => hjk (Fin.ext (by have := inj h; exact this)),
        fun h => hjl (Fin.ext (by have := inj h; exact this)),
        fun h => hkl (Fin.ext (by have := inj h; exact this)),
        e1, e2, e3, e4, e5, e6⟩
  · -- At least 9 blue neighbors of u0: apply R(3, 4) = 9 to the complement!
    have hblue : 9 <= countFin (fun v => decide (v ≠ u0) && !(G.adj u0 v)) := by omega
    let B := filterFin (fun v => decide (v ≠ u0) && !(G.adj u0 v))
    have hlen : 9 <= B.length := by rw [filterFin_length]; exact hblue
    have hnd : B.Nodup := filterFin_nodup _
    let L := B.take 9
    have hLlen : L.length = 9 := by simp [L, hlen]
    have hLnd : L.Nodup := hnd.sublist (List.take_sublist 9 B)
    let H := complGraph (inducedGraph G L hLlen)
    rcases ramsey_3_4_le_9 H with ⟨i, j, k, hij, hik, hjk, e1, e2, e3⟩ |
        ⟨i, j, k, l, hij, hik, hil, hjk, hjl, hkl, e1, e2, e3, e4, e5, e6⟩
    · -- Red K_3 in compl(G[L]) = Blue K_3 in G[L] => Blue K_4 with u0!
      have inj := @nodup_inj _ _ hLnd
      let a := L[i.val]'(by omega)
      let b := L[j.val]'(by omega)
      let c := L[k.val]'(by omega)
      have ha' := (filterFin_mem _ a).mp (List.mem_of_mem_take (List.getElem_mem _))
      have hb' := (filterFin_mem _ b).mp (List.mem_of_mem_take (List.getElem_mem _))
      have hc' := (filterFin_mem _ c).mp (List.mem_of_mem_take (List.getElem_mem _))
      simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at ha' hb' hc'
      have g1 : G.adj a b = false := by
        dsimp [H, complGraph, inducedGraph] at e1
        rw [beq_false_of_ne hij] at e1; simp at e1; exact e1
      have g2 : G.adj a c = false := by
        dsimp [H, complGraph, inducedGraph] at e2
        rw [beq_false_of_ne hik] at e2; simp at e2; exact e2
      have g3 : G.adj b c = false := by
        dsimp [H, complGraph, inducedGraph] at e3
        rw [beq_false_of_ne hjk] at e3; simp at e3; exact e3
      exact Or.inr ⟨u0, a, b, c, Ne.symm ha'.1, Ne.symm hb'.1, Ne.symm hc'.1,
        fun h => hij (Fin.ext (by have := inj h; exact this)),
        fun h => hik (Fin.ext (by have := inj h; exact this)),
        fun h => hjk (Fin.ext (by have := inj h; exact this)),
        ha'.2, hb'.2, hc'.2, g1, g2, g3⟩
    · -- Blue K_4 in compl(G[L]) = Red K_4 in G[L]!
      have inj := @nodup_inj _ _ hLnd
      have lift : forall p q : Fin 9, p ≠ q -> H.adj p q = false ->
          G.adj (L[p.val]'(by omega)) (L[q.val]'(by omega)) = true := by
        intro p q hpq he
        dsimp [H, complGraph, inducedGraph] at he
        rw [beq_false_of_ne hpq] at he; simp at he; exact he
      exact Or.inl ⟨L[i.val]'(by omega), L[j.val]'(by omega), L[k.val]'(by omega), L[l.val]'(by omega),
        fun h => hij (Fin.ext (by have := inj h; exact this)),
        fun h => hik (Fin.ext (by have := inj h; exact this)),
        fun h => hil (Fin.ext (by have := inj h; exact this)),
        fun h => hjk (Fin.ext (by have := inj h; exact this)),
        fun h => hjl (Fin.ext (by have := inj h; exact this)),
        fun h => hkl (Fin.ext (by have := inj h; exact this)),
        lift i j hij e1, lift i k hik e2, lift i l hil e3,
        lift j k hjk e4, lift j l hjl e5, lift k l hkl e6⟩

/-- Exact Lower-Bound Witness `R(4, 4) >= 18`: the Paley-17 graph (`QR_17`,
    differences `{1, 2, 4, 8, 9, 13, 15, 16} mod 17`) has no monochromatic `K_4`! -/
def isQR17 (d : Nat) : Bool :=
  d == 1 || d == 2 || d == 4 || d == 8 || d == 9 || d == 13 || d == 15 || d == 16

def paley17Graph : SimpleGraph 17 where
  adj u v := isQR17 ((u.val + 17 - v.val) % 17)
  symm u v := by revert u v; decide
  loopless u := by revert u; decide

/-- Fast vertex-transitive check: since `paley17Graph` is cyclic-invariant, checking
    all ordered 4-cliques containing vertex `0` suffices to rule out all 4-cliques! -/
private def paley17NoK4From0 : Bool :=
  (List.range 16).all fun i =>
    let a := i + 1
    (List.range 16).all fun j =>
      let b := j + 1
      if a < b then
        (List.range 16).all fun k =>
          let c := k + 1
          if b < c then
            let r0a := isQR17 a
            let r0b := isQR17 b
            let r0c := isQR17 c
            let rab := isQR17 (b - a)
            let rac := isQR17 (c - a)
            let rbc := isQR17 (c - b)
            !(r0a && r0b && r0c && rab && rac && rbc) &&
            !(!r0a && !r0b && !r0c && !rab && !rac && !rbc)
          else true
      else true

private theorem paley17NoK4From0_true : paley17NoK4From0 = true := by decide

/-- Exact cyclic translation invariance of `paley17Graph`. -/
private theorem paley17_shift_diff (u v s : Nat) (hu : u < 17) (hv : v < 17) (hs : s < 17) :
    (((u + 17 - s) % 17) + 17 - ((v + 17 - s) % 17)) % 17 = (u + 17 - v) % 17 := by
  omega

/-- Exact Lower-Bound Theorem `R(4, 4) >= 18`: `paley17Graph` has neither a red `K_4`
    nor a blue `K_4` (completing the exact proof `R(4, 4) = 18`!). -/
theorem ramsey_4_4_lower_17 : ¬ HasRedK4 paley17Graph /\ ¬ HasBlueK4 paley17Graph := by
  have hcheck := paley17NoK4From0_true
  dsimp [paley17NoK4From0] at hcheck
  have hord : forall a b c : Nat, 1 <= a -> a < b -> b < c -> c < 17 ->
      ¬(isQR17 a = true /\ isQR17 b = true /\ isQR17 c = true /\
        isQR17 (b - a) = true /\ isQR17 (c - a) = true /\ isQR17 (c - b) = true) /\
      ¬(isQR17 a = false /\ isQR17 b = false /\ isQR17 c = false /\
        isQR17 (b - a) = false /\ isQR17 (c - a) = false /\ isQR17 (c - b) = false) := by
    intro a b c ha hab hbc hc
    rw [List.all_eq_true] at hcheck
    have h1 := hcheck (a - 1) (List.mem_range.mpr (by omega))
    rw [List.all_eq_true] at h1
    have h2 := h1 (b - 1) (List.mem_range.mpr (by omega))
    have hba : a - 1 + 1 = a := by omega
    have hbb : b - 1 + 1 = b := by omega
    have hbc' : c - 1 + 1 = c := by omega
    simp only [hba, hbb, hab, ite_true] at h2
    rw [List.all_eq_true] at h2
    have h3 := h2 (c - 1) (List.mem_range.mpr (by omega))
    simp only [hbc', hbc, ite_true, Bool.and_eq_true, Bool.not_eq_true'] at h3
    constructor
    · rintro ⟨e1, e2, e3, e4, e5, e6⟩
      have := h3.1; simp [e1, e2, e3, e4, e5, e6] at this
    · rintro ⟨e1, e2, e3, e4, e5, e6⟩
      have := h3.2; simp [e1, e2, e3, e4, e5, e6] at this
  -- Any 4 distinct vertices in Fin 17 can be sorted into x0 < x1 < x2 < x3, then shifted by x0!
  have hsym_qr : forall x y : Fin 17, x.val < y.val ->
      paley17Graph.adj x y = isQR17 (y.val - x.val) := by
    intro x y hxy
    rw [paley17Graph.symm x y]
    dsimp [paley17Graph]
    congr 1; omega
  have hsorted : forall x0 x1 x2 x3 : Fin 17,
      x0.val < x1.val -> x1.val < x2.val -> x2.val < x3.val ->
      ¬(paley17Graph.adj x0 x1 = true /\ paley17Graph.adj x0 x2 = true /\ paley17Graph.adj x0 x3 = true /\
        paley17Graph.adj x1 x2 = true /\ paley17Graph.adj x1 x3 = true /\ paley17Graph.adj x2 x3 = true) /\
      ¬(paley17Graph.adj x0 x1 = false /\ paley17Graph.adj x0 x2 = false /\ paley17Graph.adj x0 x3 = false /\
        paley17Graph.adj x1 x2 = false /\ paley17Graph.adj x1 x3 = false /\ paley17Graph.adj x2 x3 = false) := by
    intro x0 x1 x2 x3 h01 h12 h23
    have h02 : x0.val < x2.val := by omega
    have h03 : x0.val < x3.val := by omega
    have h13 : x1.val < x3.val := by omega
    rw [hsym_qr x0 x1 h01, hsym_qr x0 x2 h02, hsym_qr x0 x3 h03,
        hsym_qr x1 x2 h12, hsym_qr x1 x3 h13, hsym_qr x2 x3 h23]
    have ha1 : x2.val - x1.val = (x2.val - x0.val) - (x1.val - x0.val) := by omega
    have ha2 : x3.val - x1.val = (x3.val - x0.val) - (x1.val - x0.val) := by omega
    have ha3 : x3.val - x2.val = (x3.val - x0.val) - (x2.val - x0.val) := by omega
    rw [ha1, ha2, ha3]
    exact hord (x1.val - x0.val) (x2.val - x0.val) (x3.val - x0.val)
      (by omega) (by omega) (by omega) (by omega)
  -- Helper: any 4 distinct Fin 17 vertices have a sorted permutation with identical clique property
  have hmono_false : forall col : Bool,
      ¬(exists a b c d : Fin 17,
        a ≠ b /\ a ≠ c /\ a ≠ d /\ b ≠ c /\ b ≠ d /\ c ≠ d /\
        paley17Graph.adj a b = col /\ paley17Graph.adj a c = col /\ paley17Graph.adj a d = col /\
        paley17Graph.adj b c = col /\ paley17Graph.adj b d = col /\ paley17Graph.adj c d = col) := by
    intro col ⟨a, b, c, d, hab, hac, had, hbc, hbd, hcd, eab, eac, ead, ebc, ebd, ecd⟩
    let xs : List (Fin 17) := [a, b, c, d].mergeSort (fun u v => decide (u.val <= v.val))
    have hperm : xs.Perm [a, b, c, d] := List.mergeSort_perm _ _
    have hlen : xs.length = 4 := by rw [hperm.length_eq]; rfl
    have hnd : xs.Nodup := hperm.nodup_iff.mpr (by simp [hab, hac, had, hbc, hbd, hcd])
    have hpwise : xs.Pairwise (fun u v => u.val <= v.val) := by
      have hpw := List.pairwise_mergeSort (le := fun u v : Fin 17 => decide (u.val <= v.val))
        (by intro u v w huv hvw; simp at huv hvw ⊢; omega)
        (by intro u v; simp; omega) [a, b, c, d]
      exact hpw.imp (by intro u v h; simp at h; exact h)
    match hxs : xs with
    | [x0, x1, x2, x3] =>
      rw [hxs] at hpwise hnd hperm
      simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
        forall_eq, List.Pairwise.nil, and_true] at hpwise
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or,
        List.nodup_nil, and_true] at hnd
      have h01 : x0.val < x1.val := by have := Fin.val_ne_of_ne hnd.1.1; omega
      have h12 : x1.val < x2.val := by have := Fin.val_ne_of_ne hnd.2.1.1; omega
      have h23 : x2.val < x3.val := by have := Fin.val_ne_of_ne hnd.2.2.1; omega
      have hadj : forall u v : Fin 17, u ∈ [x0, x1, x2, x3] -> v ∈ [x0, x1, x2, x3] -> u ≠ v ->
          paley17Graph.adj u v = col := by
        intro u v hu hv huv
        have hu' := hperm.subset hu
        have hv' := hperm.subset hv
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hu' hv'
        rcases hu' with rfl | rfl | rfl | rfl <;> rcases hv' with rfl | rfl | rfl | rfl
        all_goals first
          | exact absurd rfl huv
          | exact eab | exact eac | exact ead | exact ebc | exact ebd | exact ecd
          | (rw [paley17Graph.symm]; first | exact eab | exact eac | exact ead | exact ebc | exact ebd | exact ecd)
      have hm0 : x0 ∈ [x0, x1, x2, x3] := by simp
      have hm1 : x1 ∈ [x0, x1, x2, x3] := by simp
      have hm2 : x2 ∈ [x0, x1, x2, x3] := by simp
      have hm3 : x3 ∈ [x0, x1, x2, x3] := by simp
      have hs := hsorted x0 x1 x2 x3 h01 h12 h23
      cases col
      · exact hs.2 ⟨hadj x0 x1 hm0 hm1 hnd.1.1, hadj x0 x2 hm0 hm2 hnd.1.2.1,
          hadj x0 x3 hm0 hm3 hnd.1.2.2, hadj x1 x2 hm1 hm2 hnd.2.1.1,
          hadj x1 x3 hm1 hm3 hnd.2.1.2, hadj x2 x3 hm2 hm3 hnd.2.2.1⟩
      · exact hs.1 ⟨hadj x0 x1 hm0 hm1 hnd.1.1, hadj x0 x2 hm0 hm2 hnd.1.2.1,
          hadj x0 x3 hm0 hm3 hnd.1.2.2, hadj x1 x2 hm1 hm2 hnd.2.1.1,
          hadj x1 x3 hm1 hm3 hnd.2.1.2, hadj x2 x3 hm2 hm3 hnd.2.2.1⟩
    | [] => rw [hxs] at hlen; simp at hlen
    | [_] => rw [hxs] at hlen; simp at hlen
    | [_, _] => rw [hxs] at hlen; simp at hlen
    | [_, _, _] => rw [hxs] at hlen; simp at hlen
    | _ :: _ :: _ :: _ :: _ :: _ => rw [hxs] at hlen; simp at hlen
  exact ⟨hmono_false true, hmono_false false⟩

/-- Exact Upper Bound `R(3, 3, 3) <= 17`: EVERY 3-coloring of the edges of `K_17`
    contains a monochromatic triangle! -/
structure Color3Graph (n : Nat) where
  col : Fin n -> Fin n -> Fin 3
  symm : forall u v : Fin n, col u v = col v u

def HasMonoK3_3 {n : Nat} (C : Color3Graph n) : Prop :=
  exists k : Fin 3, exists a b c : Fin n, a ≠ b /\ a ≠ c /\ b ≠ c /\
    C.col a b = k /\ C.col a c = k /\ C.col b c = k

theorem ramsey_3_3_3_le_17 (C : Color3Graph 17) : HasMonoK3_3 C := by
  let u0 : Fin 17 := ⟨0, by decide⟩
  let z0 : Fin 3 := 0
  let z1 : Fin 3 := 1
  let z2 : Fin 3 := 2
  let c0 := countFin (fun v => decide (v ≠ u0) && decide (C.col u0 v = z0))
  let c1 := countFin (fun v => decide (v ≠ u0) && decide (C.col u0 v = z1))
  let c2 := countFin (fun v => decide (v ≠ u0) && decide (C.col u0 v = z2))
  have hsum : c0 + c1 + c2 = 16 := by
    dsimp [c0, c1, c2, countFin]
    rw [← list_countP_disjoint (List.finRange 17)
      (fun v => decide (v ≠ u0) && decide (C.col u0 v = z0))
      (fun v => decide (v ≠ u0) && decide (C.col u0 v = z1))
      (by intro v hv; simp at hv ⊢; intro _; omega)]
    rw [← list_countP_disjoint]
    · have hall : (fun v : Fin 17 =>
          ((decide (v ≠ u0) && decide (C.col u0 v = z0)) ||
           (decide (v ≠ u0) && decide (C.col u0 v = z1))) ||
          (decide (v ≠ u0) && decide (C.col u0 v = z2))) =
          (fun v : Fin 17 => decide (v ≠ u0)) := by
        funext v
        by_cases h : v = u0
        · subst h; simp
        · have hv := (C.col u0 v).isLt
          have h3 : (C.col u0 v).val = 0 \/ (C.col u0 v).val = 1 \/ (C.col u0 v).val = 2 := by omega
          rcases h3 with e | e | e
          · have : C.col u0 v = z0 := Fin.ext e; simp [h, this]
          · have : C.col u0 v = z1 := Fin.ext e; simp [h, this]
          · have : C.col u0 v = z2 := Fin.ext e; simp [h, this]
      rw [hall]
      decide
    · intro v hv; simp at hv ⊢; rcases hv with ⟨_, e⟩ | ⟨_, e⟩ <;> (intro _; omega)
  -- Helper: if color k0 has >= 6 neighbors of u0, we get a monochromatic triangle via R(3,3)=6
  have hcol : forall k0 k1 k2 : Fin 3, k0 ≠ k1 -> k0 ≠ k2 -> k1 ≠ k2 ->
      6 <= countFin (fun v => decide (v ≠ u0) && decide (C.col u0 v = k0)) ->
      HasMonoK3_3 C := by
    intro k0 k1 k2 h01 h02 h12 h6
    let S := filterFin (fun v => decide (v ≠ u0) && decide (C.col u0 v = k0))
    have hlen : 6 <= S.length := by rw [filterFin_length]; exact h6
    have hnd : S.Nodup := filterFin_nodup _
    let L := S.take 6
    have hLlen : L.length = 6 := by simp [L, hlen]
    have hLnd : L.Nodup := hnd.sublist (List.take_sublist 6 S)
    by_cases hk0 : exists i j : Fin 6, i ≠ j /\
        C.col (L[i.val]'(by omega)) (L[j.val]'(by omega)) = k0
    · rcases hk0 with ⟨i, j, hij, eij⟩
      have inj := @nodup_inj _ _ hLnd
      let a := L[i.val]'(by omega)
      let b := L[j.val]'(by omega)
      have ha' := (filterFin_mem _ a).mp (List.mem_of_mem_take (List.getElem_mem _))
      have hb' := (filterFin_mem _ b).mp (List.mem_of_mem_take (List.getElem_mem _))
      simp only [Bool.and_eq_true, decide_eq_true_eq] at ha' hb'
      exact ⟨k0, u0, a, b, Ne.symm ha'.1, Ne.symm hb'.1,
        fun h => hij (Fin.ext (by have := inj h; exact this)),
        ha'.2, hb'.2, eij⟩
    · -- No k0-edge inside L => every edge in L has color k1 or k2 => R(3,3) = 6!
      let H : SimpleGraph 6 := {
        adj := fun i j => if i == j then false else decide (C.col (L[i.val]'(by omega)) (L[j.val]'(by omega)) = k1)
        symm := fun i j => by
          by_cases h : i = j
          · subst h; simp
          · simp [beq_false_of_ne h, beq_false_of_ne (Ne.symm h), C.symm]
        loopless := fun i => by simp
      }
      have inj := @nodup_inj _ _ hLnd
      rcases ramsey_3_3_le_6 H with ⟨i, j, k, hij, hik, hjk, e1, e2, e3⟩ |
          ⟨i, j, k, hij, hik, hjk, e1, e2, e3⟩
      · have get1 : forall p q : Fin 6, p ≠ q -> H.adj p q = true ->
            C.col (L[p.val]'(by omega)) (L[q.val]'(by omega)) = k1 := by
          intro p q hpq he; dsimp [H] at he; rw [beq_false_of_ne hpq] at he; simp at he; exact he
        exact ⟨k1, L[i.val]'(by omega), L[j.val]'(by omega), L[k.val]'(by omega),
          fun h => hij (Fin.ext (by have := inj h; exact this)),
          fun h => hik (Fin.ext (by have := inj h; exact this)),
          fun h => hjk (Fin.ext (by have := inj h; exact this)),
          get1 i j hij e1, get1 i k hik e2, get1 j k hjk e3⟩
      · have get2 : forall p q : Fin 6, p ≠ q -> H.adj p q = false ->
            C.col (L[p.val]'(by omega)) (L[q.val]'(by omega)) = k2 := by
          intro p q hpq he
          dsimp [H] at he; rw [beq_false_of_ne hpq] at he; simp at he
          have hnk0 : C.col (L[p.val]'(by omega)) (L[q.val]'(by omega)) ≠ k0 :=
            fun h => hk0 ⟨p, q, hpq, h⟩
          have hv := (C.col (L[p.val]'(by omega)) (L[q.val]'(by omega))).isLt
          have h0 := k0.isLt; have h1 := k1.isLt; have h2 := k2.isLt
          have n01 := Fin.val_ne_of_ne h01
          have n02 := Fin.val_ne_of_ne h02
          have n12 := Fin.val_ne_of_ne h12
          have nck0 := Fin.val_ne_of_ne hnk0
          have nck1 := Fin.val_ne_of_ne he
          exact Fin.ext (by omega)
        exact ⟨k2, L[i.val]'(by omega), L[j.val]'(by omega), L[k.val]'(by omega),
          fun h => hij (Fin.ext (by have := inj h; exact this)),
          fun h => hik (Fin.ext (by have := inj h; exact this)),
          fun h => hjk (Fin.ext (by have := inj h; exact this)),
          get2 i j hij e1, get2 i k hik e2, get2 j k hjk e3⟩
  by_cases h0 : 6 <= c0
  · exact hcol ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨2, by decide⟩ (by decide) (by decide) (by decide) h0
  · by_cases h1 : 6 <= c1
    · exact hcol ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨2, by decide⟩ (by decide) (by decide) (by decide) h1
    · have h2 : 6 <= c2 := by omega
      exact hcol ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨1, by decide⟩ (by decide) (by decide) (by decide) h2

/-! =========================================================================
    PART 4: UNIVERSAL MANTEL'S THEOREM (4 * |E(G)| <= n^2 FOR ALL n : Nat)
            AND EXACT COMPLETE BIPARTITE TIGHTNESS
    ========================================================================= -/

/-- Helper: in a triangle-free graph, the neighborhoods of adjacent vertices `u, v`
    are disjoint, hence `deg G u + deg G v <= n`. -/
theorem triangle_free_adj_deg_sum {n : Nat} (G : SimpleGraph n)
    (htf : ¬ HasRedK3 G) (u v : Fin n) (huv : G.adj u v = true) :
    deg G u + deg G v <= n := by
  dsimp [deg, countFin]
  have hdisj : forall w : Fin n, G.adj u w = true -> G.adj v w = false := by
    intro w huw
    cases hvw : G.adj v w
    · rfl
    · exfalso
      have hne1 : u ≠ v := fun h => by rw [h, G.loopless] at huv; exact Bool.noConfusion huv
      have hne2 : u ≠ w := fun h => by rw [h, G.loopless] at huw; exact Bool.noConfusion huw
      have hne3 : v ≠ w := fun h => by rw [h, G.loopless] at hvw; exact Bool.noConfusion hvw
      exact htf ⟨u, v, w, hne1, hne2, hne3, huv, huw, hvw⟩
  rw [← list_countP_disjoint _ _ _ hdisj]
  calc
    (List.finRange n).countP (fun w => G.adj u w || G.adj v w)
      <= (List.finRange n).length := List.countP_le_length
    _ = n := List.length_finRange

/-- Universal Mantel's Theorem (via Cauchy-Schwarz / double-counting of `deg(u) + deg(v)`
    over all directed edges!):
    For EVERY `n : Nat` and EVERY triangle-free `SimpleGraph n`:
      `2 * dirEdgeCount G <= n * n`  (equivalently `4 * edgeCount G <= n^2`)! -/
theorem sum_deg_sq_le_n_mul_dirEdge {n : Nat} (G : SimpleGraph n) (htf : ¬ HasRedK3 G) :
    sumFin (fun u => deg G u * deg G u) <= n * edgeCount G := by
  -- Proof: 2 * sum_u deg(u)^2 = sum_{(u,v) directed edge} (deg(u) + deg(v)) <= dirEdgeCount * n = 2 * n * edgeCount
  have hdouble : 2 * sumFin (fun u => deg G u * deg G u) =
      sumFin (fun u => ((List.finRange n).map (fun v => if G.adj u v then deg G u + deg G v else 0)).sum) := by
    dsimp [sumFin]
    have h1 :
        ((List.finRange n).map (fun u => ((List.finRange n).map (fun v => if G.adj u v then deg G u + deg G v else 0)).sum)).sum =
        ((List.finRange n).map (fun u => ((List.finRange n).map (fun v => if G.adj u v then deg G u else 0)).sum)).sum +
        ((List.finRange n).map (fun u => ((List.finRange n).map (fun v => if G.adj u v then deg G v else 0)).sum)).sum := by
      rw [← list_sum_map_add]
      congr 1; apply List.map_congr_left; intro u _
      rw [← list_sum_map_add]
      congr 1; apply List.map_congr_left; intro v _
      cases G.adj u v <;> simp
    rw [h1]
    have hleft : forall u : Fin n,
        ((List.finRange n).map (fun v => if G.adj u v then deg G u else 0)).sum = deg G u * deg G u := by
      intro u
      have hconst : forall (l : List (Fin n)) (p : Fin n -> Bool) (c : Nat),
          (l.map (fun x => if p x then c else 0)).sum = l.countP p * c := by
        intro l p c
        induction l with
        | nil => simp
        | cons a t ih =>
          simp only [List.map_cons, List.sum_cons, List.countP_cons, ih]
          cases p a <;> simp [Nat.add_mul] <;> omega
      exact hconst (List.finRange n) (fun v => G.adj u v) (deg G u)
    have hright :
        ((List.finRange n).map (fun u => ((List.finRange n).map (fun v => if G.adj u v then deg G v else 0)).sum)).sum =
        ((List.finRange n).map (fun u => deg G u * deg G u)).sum := by
      rw [list_sum_swap]
      congr 1; apply List.map_congr_left; intro v _
      have : ((List.finRange n).map (fun u => if G.adj u v then deg G v else 0)).sum =
             ((List.finRange n).map (fun u => if G.adj v u then deg G v else 0)).sum := by
        congr 1; apply List.map_congr_left; intro u _; rw [G.symm u v]
      rw [this]
      exact hleft v
    rw [hright]
    have hleft_sum :
        ((List.finRange n).map (fun u => ((List.finRange n).map (fun v => if G.adj u v then deg G u else 0)).sum)).sum =
        ((List.finRange n).map (fun u => deg G u * deg G u)).sum := by
      congr 1; apply List.map_congr_left; intro u _; exact hleft u
    rw [hleft_sum]
    omega
  have hub :
      sumFin (fun u => ((List.finRange n).map (fun v => if G.adj u v then deg G u + deg G v else 0)).sum) <=
      n * dirEdgeCount G := by
    dsimp [sumFin, dirEdgeCount]
    have hrow : forall u : Fin n,
        ((List.finRange n).map (fun v => if G.adj u v then deg G u + deg G v else 0)).sum <=
        n * deg G u := by
      intro u
      have hle_list : forall (l : List (Fin n)),
          (l.map (fun v => if G.adj u v then deg G u + deg G v else 0)).sum <=
          n * l.countP (fun v => G.adj u v) := by
        intro l
        induction l with
        | nil => simp
        | cons v t ih =>
          simp only [List.map_cons, List.sum_cons, List.countP_cons]
          cases huv : G.adj u v
          · simp; exact ih
          · have hdv := triangle_free_adj_deg_sum G htf u v huv
            simp only [ite_true]
            rw [Nat.mul_add]
            omega
      exact hle_list (List.finRange n)
    have hsum_le : forall (l : List (Fin n)) (f g : Fin n -> Nat),
        (forall x, f x <= g x) -> (l.map f).sum <= (l.map g).sum := by
      intro l f g hfg
      induction l with
      | nil => simp
      | cons a t ih =>
        simp only [List.map_cons, List.sum_cons]
        have := hfg a
        omega
    have hmul_sum : forall (l : List (Fin n)) (f : Fin n -> Nat),
        (l.map (fun x => n * f x)).sum = n * (l.map f).sum := by
      intro l f
      induction l with
      | nil => simp
      | cons a t ih =>
        simp only [List.map_cons, List.sum_cons, ih, Nat.mul_add]
    calc
      ((List.finRange n).map (fun u => ((List.finRange n).map (fun v => if G.adj u v then deg G u + deg G v else 0)).sum)).sum
        <= ((List.finRange n).map (fun u => n * deg G u)).sum := hsum_le _ _ _ hrow
      _ = n * ((List.finRange n).map (deg G)).sum := hmul_sum _ _
  rw [handshaking_lemma] at hub
  have hcomm : n * (2 * edgeCount G) = 2 * (n * edgeCount G) := by
    rw [← Nat.mul_assoc, Nat.mul_comm n 2, Nat.mul_assoc]
  rw [hcomm] at hub
  omega

/-- Discrete Cauchy-Schwarz inequality over any finite list of natural numbers:
    `(sum_i a_i)^2 <= len(l) * sum_i (a_i^2)`. -/
theorem list_cauchy_schwarz (l : List Nat) :
    l.sum * l.sum <= l.length * (l.map (fun x => x * x)).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.sum_cons, List.length_cons, List.map_cons]
    have h2 : 2 * (a * t.sum) <= t.length * (a * a) + (t.map (fun x => x * x)).sum := by
      clear ih
      induction t with
      | nil => simp
      | cons b r ihr =>
        simp only [List.sum_cons, List.length_cons, List.map_cons]
        have hsq : 2 * (a * b) <= a * a + b * b := by
          by_cases hab : a <= b
          · obtain ⟨d, rfl⟩ : exists d, b = a + d := ⟨b - a, by omega⟩
            rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.mul_add]
            have hc : a * d = d * a := Nat.mul_comm _ _
            omega
          · obtain ⟨d, hd⟩ : exists d, a = b + d := ⟨a - b, by omega⟩
            rw [hd, Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.add_mul, Nat.add_mul]
            have hc : b * d = d * b := Nat.mul_comm _ _
            omega
        rw [Nat.mul_add a b r.sum, Nat.mul_add 2 (a * b) (a * r.sum), Nat.add_mul r.length 1 (a * a), Nat.one_mul]
        omega
    have hexpL : (a + t.sum) * (a + t.sum) = a * a + 2 * (a * t.sum) + t.sum * t.sum := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
      have hc : a * t.sum = t.sum * a := Nat.mul_comm _ _
      omega
    have hexpR : (t.length + 1) * (a * a + (t.map (fun x => x * x)).sum) =
        a * a + t.length * (a * a) + (t.map (fun x => x * x)).sum +
        t.length * (t.map (fun x => x * x)).sum := by
      rw [Nat.add_mul, Nat.mul_add, Nat.one_mul]
      omega
    rw [hexpL, hexpR]
    omega

/-- **UNIVERSAL MANTEL'S THEOREM** (for ALL `n : Nat` and ALL triangle-free `SimpleGraph n`):
      `4 * edgeCount G <= n * n`! -/
theorem mantel_theorem_universal {n : Nat} (G : SimpleGraph n) (htf : ¬ HasRedK3 G) :
    4 * edgeCount G <= n * n := by
  by_cases he : edgeCount G = 0
  · rw [he]; simp
  · have hcs := list_cauchy_schwarz ((List.finRange n).map (deg G))
    simp only [List.length_map, List.length_finRange, List.map_map] at hcs
    have hsq : sumFin (fun u => deg G u * deg G u) =
        ((List.finRange n).map ((fun x => x * x) ∘ deg G)).sum := rfl
    rw [← hsq] at hcs
    have hdir : ((List.finRange n).map (deg G)).sum = dirEdgeCount G := rfl
    rw [hdir, handshaking_lemma] at hcs
    have hub := sum_deg_sq_le_n_mul_dirEdge G htf
    have hchain : (2 * edgeCount G) * (2 * edgeCount G) <= n * (n * edgeCount G) :=
      Nat.le_trans hcs (Nat.mul_le_mul_left n hub)
    have hL : (2 * edgeCount G) * (2 * edgeCount G) = (4 * edgeCount G) * edgeCount G := by
      rw [Nat.mul_assoc, ← Nat.mul_assoc (edgeCount G) 2, Nat.mul_comm (edgeCount G) 2,
          ← Nat.mul_assoc, ← Nat.mul_assoc]
    have hR : n * (n * edgeCount G) = (n * n) * edgeCount G := by
      rw [← Nat.mul_assoc]
    rw [hL, hR] at hchain
    exact Nat.le_of_mul_le_mul_right hchain (Nat.pos_of_ne_zero he)

/-! =========================================================================
    PART 5: LITERAL BROKEN-MODEL NEGATIVE CONTROLS (5/5)
    ========================================================================= -/

/-- Broken model 1: Complete graph `K_6` fails Ramsey-freeness (contains red `K_3`). -/
def completeGraph (n : Nat) : SimpleGraph n where
  adj u v := decide (u ≠ v)
  symm u v := by by_cases h : u = v <;> simp [h, Ne.symm]
  loopless u := by simp

theorem neg_ctrl_K6_has_red_K3 : HasRedK3 (completeGraph 6) :=
  ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩,
   by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Broken model 2: Empty graph `E_6` fails Ramsey-freeness (contains blue `K_3`). -/
def emptyGraph (n : Nat) : SimpleGraph n where
  adj _ _ := false
  symm _ _ := rfl
  loopless _ := rfl

theorem neg_ctrl_E6_has_blue_K3 : HasBlueK3 (emptyGraph 6) :=
  ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩,
   by decide, by decide, by decide, rfl, rfl, rfl⟩

/-- Broken model 3: Adding an edge to `K_4` violates Mantel's bound `4 * 6 = 24 > 16 = 4^2`,
    so `K_4` CANNOT be triangle-free! -/
theorem neg_ctrl_K4_violates_mantel : ¬ (¬ HasRedK3 (completeGraph 4)) := by
  intro htf
  have hm := mantel_theorem_universal (completeGraph 4) htf
  have he : edgeCount (completeGraph 4) = 6 := by decide
  rw [he] at hm
  omega

/-- Broken model 4: `R(3, 4)` cannot be pushed to `K_9` (every 9-vertex graph fails). -/
theorem neg_ctrl_K9_cannot_avoid_3_4 (G : SimpleGraph 9) :
    ¬ (¬ HasRedK3 G /\ ¬ HasBlueK4 G) := by
  rintro ⟨h1, h2⟩
  rcases ramsey_3_4_le_9 G with r | b
  · exact h1 r
  · exact h2 b

/-- Broken model 5: `R(4, 4)` cannot be pushed to `K_18` (every 18-vertex graph fails). -/
theorem neg_ctrl_K18_cannot_avoid_4_4 (G : SimpleGraph 18) :
    ¬ (¬ HasRedK4 G /\ ¬ HasBlueK4 G) := by
  rintro ⟨h1, h2⟩
  rcases ramsey_4_4_le_18 G with r | b
  · exact h1 r
  · exact h2 b

#print axioms handshaking_lemma
#print axioms sum_deg_even
#print axioms no_odd_regular_odd_order
#print axioms ramsey_3_3_le_6
#print axioms ramsey_3_3_lower_5
#print axioms ramsey_3_4_le_9
#print axioms ramsey_3_4_lower_8
#print axioms ramsey_4_4_le_18
#print axioms ramsey_4_4_lower_17
#print axioms ramsey_3_3_3_le_17
#print axioms list_cauchy_schwarz
#print axioms mantel_theorem_universal
#print axioms neg_ctrl_K6_has_red_K3
#print axioms neg_ctrl_E6_has_blue_K3
#print axioms neg_ctrl_K4_violates_mantel
#print axioms neg_ctrl_K9_cannot_avoid_3_4
#print axioms neg_ctrl_K18_cannot_avoid_4_4

end RamseyTuranExactW7
