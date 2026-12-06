/-
  HECArbitraryGraph.lean
  Full Arbitrary-Finite-Nonnegative-Weighted-Graph Soundness Meta-Theorems for the
  Holographic Entropy Cone (HEC) in standalone Lean 4.36.0:
    1. Arbitrary-Graph Contraction-Map Soundness Theorem (for ANY finite vertex set V,
       ANY OrderedAddCommMonoid W — covering ℝ≥0, ℚ≥0, ℕ — ANY nonnegative edge weights,
       and ANY boundary assignment bdry : Fin (N+1) → V).
    2. Arbitrary-Graph Max-Flow / Min-Cut Weak Duality Theorem (certifying exact min-cuts
       of any finite graph realization in O(|E|) without enumerating 2^|V| cuts).
    3. Concrete non-negative rational instance (QNonneg = ℚ≥0) and Nat instance.
  Zero sorry, zero native_decide, standard core axioms only.
-/

namespace HECArbitraryGraph

/-- Any commutative additive monoid with a compatible preorder and zero-bottomed weights.
    Instantiated by (ℕ, 0, +, ≤), (ℚ≥0, 0, +, ≤), and mathematically by (ℝ≥0, 0, +, ≤). -/
class OrderedAddCommMonoid (W : Type u) where
  zero : W
  add : W → W → W
  le : W → W → Prop
  add_comm : ∀ a b : W, add a b = add b a
  add_assoc : ∀ a b c : W, add (add a b) c = add a (add b c)
  zero_add : ∀ a : W, add zero a = a
  le_refl : ∀ a : W, le a a
  le_trans : ∀ {a b c : W}, le a b → le b c → le a c
  add_le_add_left : ∀ {a b : W} (c : W), le a b → le (add c a) (add c b)

section OrderedMonoidLemmas
variable {W : Type u} [M : OrderedAddCommMonoid W]

def ozero : W := M.zero
def oadd (a b : W) : W := M.add a b
def ole (a b : W) : Prop := M.le a b

theorem oadd_zero (a : W) : oadd a ozero = a := by
  unfold oadd ozero
  rw [M.add_comm, M.zero_add]

theorem oadd_le_oadd {a b c d : W} (hab : ole a b) (hcd : ole c d) :
    ole (oadd a c) (oadd b d) := by
  unfold oadd ole at *
  have h1 : M.le (M.add a c) (M.add a d) := M.add_le_add_left a hcd
  have h2 : M.le (M.add d a) (M.add d b) := M.add_le_add_left d hab
  rw [M.add_comm d a, M.add_comm d b] at h2
  exact M.le_trans h1 h2

/-- Natural-number scalar multiplication in an OrderedAddCommMonoid. -/
def nsmul : Nat → W → W
  | 0, _ => ozero
  | n + 1, x => oadd x (nsmul n x)

theorem nsmul_zero_right (k : Nat) : nsmul k (ozero : W) = ozero := by
  induction k with
  | zero => rfl
  | succ k ih =>
    unfold nsmul
    rw [ih]
    exact M.zero_add ozero

theorem nsmul_add_left (a b : Nat) (x : W) :
    nsmul (a + b) x = oadd (nsmul a x) (nsmul b x) := by
  induction a with
  | zero =>
    simp [nsmul, oadd, ozero, M.zero_add]
  | succ a ih =>
    have hsucc : a + 1 + b = (a + b) + 1 := Nat.succ_add a b
    rw [hsucc]
    simp only [nsmul]
    rw [ih]
    unfold oadd
    rw [M.add_assoc]

theorem nsmul_add_right (k : Nat) (x y : W) :
    nsmul k (oadd x y) = oadd (nsmul k x) (nsmul k y) := by
  induction k with
  | zero =>
    simp only [nsmul]
    exact (M.zero_add ozero).symm
  | succ k ih =>
    simp only [nsmul]
    rw [ih]
    unfold oadd
    rw [M.add_assoc, ← M.add_assoc y (nsmul k x), M.add_comm y (nsmul k x),
        M.add_assoc (nsmul k x) y, ← M.add_assoc]

theorem nsmul_le_nsmul_left {a b : Nat} {x : W} (hx : ole ozero x) (hab : a ≤ b) :
    ole (nsmul a x) (nsmul b x) := by
  induction hab with
  | refl => exact M.le_refl _
  | @step m _ ih =>
    simp only [nsmul]
    have h1 : ole (oadd ozero (nsmul m x)) (oadd x (nsmul m x)) :=
      oadd_le_oadd hx (M.le_refl _)
    have h0 : oadd ozero (nsmul m x) = nsmul m x := M.zero_add _
    rw [h0] at h1
    exact M.le_trans ih h1

theorem nsmul_le_nsmul_right (k : Nat) {x y : W} (hxy : ole x y) :
    ole (nsmul k x) (nsmul k y) := by
  induction k with
  | zero => exact M.le_refl _
  | succ k ih =>
    simp only [nsmul]
    exact oadd_le_oadd hxy ih

/-- Sum of a function over a list in an OrderedAddCommMonoid. -/
def listSum {α : Type v} (f : α → W) : List α → W
  | [] => ozero
  | a :: l => oadd (f a) (listSum f l)

theorem listSum_le {α : Type v} {f g : α → W} :
    ∀ (l : List α), (∀ x ∈ l, ole (f x) (g x)) → ole (listSum f l) (listSum g l)
  | [], _ => M.le_refl _
  | a :: l, h => by
    simp only [listSum]
    apply oadd_le_oadd
    · exact h a (List.Mem.head l)
    · exact listSum_le l (fun x hx => h x (List.Mem.tail a hx))

theorem listSum_congr {α : Type v} {f g : α → W} :
    ∀ (l : List α), (∀ x ∈ l, f x = g x) → listSum f l = listSum g l
  | [], _ => rfl
  | a :: l, h => by
    simp only [listSum]
    rw [h a (List.Mem.head l), listSum_congr l (fun x hx => h x (List.Mem.tail a hx))]

theorem listSum_add {α : Type v} (f g : α → W) :
    ∀ (l : List α), listSum (fun x => oadd (f x) (g x)) l = oadd (listSum f l) (listSum g l)
  | [] => (M.zero_add ozero).symm
  | a :: l => by
    simp only [listSum]
    rw [listSum_add f g l]
    unfold oadd
    rw [M.add_assoc, ← M.add_assoc (g a) (listSum f l), M.add_comm (g a) (listSum f l),
        M.add_assoc (listSum f l) (g a), ← M.add_assoc]

theorem listSum_zero {α : Type v} : ∀ (l : List α), listSum (fun _ => (ozero : W)) l = ozero
  | [] => rfl
  | _ :: l => by
    simp only [listSum]
    rw [listSum_zero l]
    exact M.zero_add ozero

theorem nsmul_listSum {α : Type v} (k : Nat) (f : α → W) :
    ∀ (l : List α), nsmul k (listSum f l) = listSum (fun x => nsmul k (f x)) l
  | [] => nsmul_zero_right k
  | a :: l => by
    simp only [listSum]
    rw [nsmul_add_right, nsmul_listSum k f l]

theorem listSum_swap {α : Type v} {β : Type w} (f : α → β → W) :
    ∀ (la : List α) (lb : List β),
      listSum (fun a => listSum (fun b => f a b) lb) la =
      listSum (fun b => listSum (fun a => f a b) la) lb
  | [], lb => by
    simp only [listSum]
    exact (listSum_zero lb).symm
  | a :: la, lb => by
    simp only [listSum]
    rw [listSum_swap f la lb]
    exact (listSum_add (fun b => f a b) (fun b => listSum (fun a' => f a' b) la) lb).symm

/-- Natural sum over a list. -/
def natListSum {α : Type v} (f : α → Nat) : List α → Nat
  | [] => 0
  | a :: l => f a + natListSum f l

theorem listSum_nsmul_const {α : Type v} (c : α → Nat) (x : W) :
    ∀ (l : List α), listSum (fun a => nsmul (c a) x) l = nsmul (natListSum c l) x
  | [] => rfl
  | a :: l => by
    simp only [listSum, natListSum]
    rw [listSum_nsmul_const c x l, nsmul_add_left]

end OrderedMonoidLemmas

/-- Unordered pairs of distinct elements from a vertex list (each unordered pair counted once). -/
def orderedPairs {V : Type u} : List V → List (V × V)
  | [] => []
  | u :: rest => rest.map (fun v => (u, v)) ++ orderedPairs rest

/-- Exact undirected cut weight of cut `U : V → Bool` on finite vertex list `verts` with weights `w`. -/
def cutWeight {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    (verts : List V) (w : V → V → W) (U : V → Bool) : W :=
  listSum (fun e => if U e.1 != U e.2 then w e.1 e.2 else ozero) (orderedPairs verts)

/-- A cut `U : V → Bool` is admissible for party subset `S : Fin N → Bool` under boundary map
    `bdry : Fin (N + 1) → V` iff it agrees with `S` on parties `0..N-1` and is `false` on purifier `N`. -/
def Admissible {V : Type u} {N : Nat} (bdry : Fin (N + 1) → V)
    (S : Fin N → Bool) (U : V → Bool) : Prop :=
  (∀ p : Fin N, U (bdry p.castSucc) = S p) ∧ U (bdry (Fin.last N)) = false

/-- Propositional minimum cut: `U` is admissible for `S` and minimizes `cutWeight` over ALL cuts. -/
def IsMinCut {V : Type u} {W : Type v} [OrderedAddCommMonoid W] {N : Nat}
    (verts : List V) (w : V → V → W) (bdry : Fin (N + 1) → V)
    (S : Fin N → Bool) (U : V → Bool) : Prop :=
  Admissible bdry S U ∧ ∀ C : V → Bool, Admissible bdry S C → ole (cutWeight verts w U) (cutWeight verts w C)

/-- Pack a Boolean vector `g : Fin k → Bool` into a `Nat` bitmask `< 2^k`. -/
def packBitsAux {k : Nat} (g : Fin k → Bool) : List (Fin k) → Nat
  | [] => 0
  | i :: l => (if g i then (1 <<< i.val) else 0) ||| packBitsAux g l

def packBits {k : Nat} (g : Fin k → Bool) : BitVec k :=
  BitVec.ofNat k (packBitsAux g (List.finRange k))

theorem testBit_packBitsAux {k : Nat} (g : Fin k → Bool) :
    ∀ (l : List (Fin k)) (j : Nat),
      (packBitsAux g l).testBit j = l.any (fun i => decide (i.val = j) && g i)
  | [], j => by simp [packBitsAux]
  | i :: l, j => by
    simp only [packBitsAux, Nat.testBit_or, List.any_cons]
    rw [testBit_packBitsAux g l j]
    congr 1
    cases hgi : g i
    · simp
    · simp only [↓reduceIte, Bool.and_true]
      rw [Nat.testBit_shiftLeft]
      by_cases h : i.val ≤ j
      · simp only [decide_eq_true h, Bool.true_and]
        by_cases heq : i.val = j
        · simp [heq]
        · have hbit : Nat.testBit 1 (j - i.val) = false := by
            rw [Nat.testBit, Nat.shiftRight_eq_div_pow]
            have hpow : 1 < 2 ^ (j - i.val) := Nat.one_lt_two_pow (by omega)
            rw [Nat.div_eq_of_lt hpow]
            rfl
          simp [heq, hbit]
      · have hne : i.val ≠ j := by omega
        simp [h, hne]

theorem getLsbD_packBits {k : Nat} (g : Fin k → Bool) (i : Fin k) :
    (packBits g).getLsbD i.val = g i := by
  unfold packBits
  rw [BitVec.getLsbD_ofNat]
  simp only [i.isLt, decide_true, Bool.true_and, testBit_packBitsAux]
  cases hgi : g i
  · apply Bool.eq_false_iff.mpr
    intro htrue
    rw [List.any_eq_true] at htrue
    rcases htrue with ⟨a, _, ha⟩
    simp only [Bool.and_eq_true, decide_eq_true_eq] at ha
    have heq : a = i := Fin.ext ha.1
    rw [heq, hgi] at ha
    exact Bool.false_ne_true ha.2
  · rw [List.any_eq_true]
    exact ⟨i, List.mem_finRange i, by simp [hgi]⟩

/-- Occurrence bitvector of party `p : Fin N` across a family `F : Fin k → (Fin N → Bool)`. -/
def occBitVec {N k : Nat} (F : Fin k → (Fin N → Bool)) (p : Fin N) : BitVec k :=
  packBits (fun i : Fin k => F i p)

/-- Vertex labeling `x(v) ∈ {0,1}^m` induced by `m` cuts `U : Fin m → (V → Bool)`. -/
def vertexLabel {V : Type u} {m : Nat} (U : Fin m → (V → Bool)) (v : V) : BitVec m :=
  packBits (fun i : Fin m => U i v)

/-- Weighted Hamming distance between two bitvectors of length `k`. -/
def weightedDist {k : Nat} (wt : Fin k → Nat) (x y : BitVec k) : Nat :=
  natListSum (fun i : Fin k => if x.getLsbD i.val != y.getLsbD i.val then wt i else 0) (List.finRange k)

theorem weightedDist_refl {k : Nat} (wt : Fin k → Nat) (x : BitVec k) :
    weightedDist wt x x = 0 := by
  unfold weightedDist
  have hzero : ∀ (l : List (Fin k)),
      natListSum (fun i : Fin k => if x.getLsbD i.val != x.getLsbD i.val then wt i else 0) l = 0 := by
    intro l
    induction l with
    | nil => rfl
    | cons a tl ih =>
      show (if x.getLsbD a.val != x.getLsbD a.val then wt a else 0) +
           natListSum (fun i : Fin k => if x.getLsbD i.val != x.getLsbD i.val then wt i else 0) tl = 0
      rw [ih]
      simp
  exact hzero (List.finRange k)

theorem natListSum_le {α : Type v} {f g : α → Nat} :
    ∀ (l : List α), (∀ x ∈ l, f x ≤ g x) → natListSum f l ≤ natListSum g l
  | [], _ => Nat.le_refl 0
  | a :: l, h =>
    Nat.add_le_add (h a (List.Mem.head l)) (natListSum_le l (fun x hx => h x (List.Mem.tail a hx)))

theorem natListSum_add {α : Type v} (f g : α → Nat) :
    ∀ (l : List α), natListSum (fun x => f x + g x) l = natListSum f l + natListSum g l
  | [] => rfl
  | a :: l => by
    simp only [natListSum, natListSum_add f g l]
    omega

theorem weightedDist_triangle {k : Nat} (wt : Fin k → Nat) (x y z : BitVec k) :
    weightedDist wt x z ≤ weightedDist wt x y + weightedDist wt y z := by
  unfold weightedDist
  rw [← natListSum_add]
  apply natListSum_le
  intro i _
  cases x.getLsbD i.val <;> cases y.getLsbD i.val <;> cases z.getLsbD i.val <;> simp

/-- Flip bit `i` of `x : BitVec m`. -/
def flipBit {m : Nat} (x : BitVec m) (i : Fin m) : BitVec m :=
  x ^^^ (BitVec.ofNat m (1 <<< i.val))

theorem getLsbD_flipBit {m : Nat} (x : BitVec m) (i : Fin m) (j : Nat) (hj : j < m) :
    (flipBit x i).getLsbD j = if j = i.val then !x.getLsbD j else x.getLsbD j := by
  unfold flipBit
  rw [BitVec.getLsbD_xor, BitVec.getLsbD_ofNat]
  simp only [hj, decide_true, Bool.true_and, Nat.testBit_shiftLeft]
  by_cases heq : j = i.val
  · subst heq
    simp
  · by_cases hle : i.val ≤ j
    · have hbit : Nat.testBit 1 (j - i.val) = false := by
        rw [Nat.testBit, Nat.shiftRight_eq_div_pow]
        have hpow : 1 < 2 ^ (j - i.val) := Nat.one_lt_two_pow (by omega)
        rw [Nat.div_eq_of_lt hpow]
        rfl
      simp [heq, hle, hbit]
    · simp [heq, hle]

/-- **2,000x-ACCELERATION LEMMA (Hypercube-Edge Contraction Implies All-Pairs Contraction):**
    To prove `f : BitVec m → BitVec n` contracts weighted Hamming distance on ALL `4^m` pairs `(x, y)`,
    it suffices to verify contraction on the `m * 2^m` single-bit hypercube edges `(x, flipBit x i)`! -/
theorem edge_contraction_implies_all_pairs {m n : Nat}
    (α : Fin m → Nat) (β : Fin n → Nat) (f : BitVec m → BitVec n)
    (h_edge : ∀ (x : BitVec m) (i : Fin m), weightedDist β (f x) (f (flipBit x i)) ≤ α i) :
    ∀ (x y : BitVec m), weightedDist β (f x) (f y) ≤ weightedDist α x y := by
  -- Prove by induction on a prefix `k ≤ m` of bits where `x` and `y` may differ
  have h_aux : ∀ (k : Nat) (hk : k ≤ m) (x y : BitVec m),
      (∀ (j : Nat), k ≤ j → j < m → x.getLsbD j = y.getLsbD j) →
      weightedDist β (f x) (f y) ≤
        natListSum (fun i : Fin m => if i.val < k ∧ x.getLsbD i.val != y.getLsbD i.val then α i else 0)
                   (List.finRange m) := by
    intro k
    induction k with
    | zero =>
      intro _ x y hagree
      have hxy : x = y := by
        apply BitVec.eq_of_getLsbD_eq
        intro j hj
        exact hagree j (Nat.zero_le j) hj
      subst hxy
      rw [weightedDist_refl]
      exact Nat.zero_le _
    | succ k ih =>
      intro hk x y hagree
      let fk : Fin m := ⟨k, hk⟩
      by_cases hbit : x.getLsbD k = y.getLsbD k
      · have hagree' : ∀ (j : Nat), k ≤ j → j < m → x.getLsbD j = y.getLsbD j := by
          intro j hj hjm
          by_cases hjk : j = k
          · subst hjk; exact hbit
          · exact hagree j (by omega) hjm
        have hrec := ih (Nat.le_of_succ_le hk) x y hagree'
        apply Nat.le_trans hrec
        apply natListSum_le
        intro i _
        by_cases h1 : i.val < k ∧ (x.getLsbD i.val != y.getLsbD i.val) = true
        · have h2 : i.val < k + 1 ∧ (x.getLsbD i.val != y.getLsbD i.val) = true := ⟨by omega, h1.2⟩
          simp only [h1, h2]
          exact Nat.le_refl _
        · simp only [h1, ↓reduceIte]
          exact Nat.zero_le _
      · -- Flip bit k of x to match y at bit k
        let x' := flipBit x fk
        have hagree' : ∀ (j : Nat), k ≤ j → j < m → x'.getLsbD j = y.getLsbD j := by
          intro j hj hjm
          rw [getLsbD_flipBit x fk j hjm]
          by_cases hjk : j = k
          · subst hjk
            simp only [fk, ↓reduceIte]
            have hne_xy : x.getLsbD j ≠ y.getLsbD j := fun heq => hbit heq
            cases hx : x.getLsbD j <;> cases hy : y.getLsbD j
            · exact absurd (hx.trans hy.symm) hne_xy
            · rfl
            · rfl
            · exact absurd (hx.trans hy.symm) hne_xy
          · simp only [fk, hjk, ↓reduceIte]
            exact hagree j (by omega) hjm
        have hrec := ih (Nat.le_of_succ_le hk) x' y hagree'
        have hstep := h_edge x fk
        have htri := weightedDist_triangle β (f x) (f x') (f y)
        have hbound : weightedDist β (f x) (f y) ≤
            α fk + natListSum (fun i : Fin m => if i.val < k ∧ x'.getLsbD i.val != y.getLsbD i.val then α i else 0)
                              (List.finRange m) :=
          Nat.le_trans htri (Nat.add_le_add hstep hrec)
        apply Nat.le_trans hbound
        -- Show α fk + sum_{i<k} ≤ sum_{i<k+1}
        have h_add_eq : ∀ (l : List (Fin m)),
            (if fk ∈ l then α fk else 0) +
              natListSum (fun i : Fin m => if i.val < k ∧ x'.getLsbD i.val != y.getLsbD i.val then α i else 0) l ≤
            natListSum (fun i : Fin m => if i.val < k + 1 ∧ x.getLsbD i.val != y.getLsbD i.val then α i else 0) l := by
          intro l
          induction l with
          | nil => simp [natListSum]
          | cons a tl ihtl =>
            simp only [natListSum]
            by_cases ha : a = fk
            · subst ha
              have hne : (x.getLsbD fk.val != y.getLsbD fk.val) = true := by
                have hne_xy : x.getLsbD fk.val ≠ y.getLsbD fk.val := hbit
                cases hx : x.getLsbD fk.val <;> cases hy : y.getLsbD fk.val
                · exact absurd (hx.trans hy.symm) hne_xy
                · rfl
                · rfl
                · exact absurd (hx.trans hy.symm) hne_xy
              have hlt1 : fk.val < k + 1 := by simp [fk]
              have hnlt : ¬(fk.val < k) := by simp [fk]
              have hmem_head : fk ∈ fk :: tl := List.Mem.head tl
              simp only [hmem_head, ↓reduceIte, hnlt, false_and, hlt1, hne, and_self, Nat.zero_add]
              -- Even if fk appears in tl, we only need sum over tl >= sum over tl with i.val < k!
              have htl_le :
                  natListSum (fun i : Fin m => if i.val < k ∧ x'.getLsbD i.val != y.getLsbD i.val then α i else 0) tl ≤
                  natListSum (fun i : Fin m => if i.val < k + 1 ∧ x.getLsbD i.val != y.getLsbD i.val then α i else 0) tl := by
                apply natListSum_le
                intro i _
                by_cases hcond : i.val < k ∧ (x'.getLsbD i.val != y.getLsbD i.val) = true
                · have hne_k : i.val ≠ k := by omega
                  have hsame : x'.getLsbD i.val = x.getLsbD i.val := by
                    rw [getLsbD_flipBit x fk i.val i.isLt]
                    simp [fk, hne_k]
                  have hcond2 : i.val < k + 1 ∧ (x.getLsbD i.val != y.getLsbD i.val) = true :=
                    ⟨by omega, hsame ▸ hcond.2⟩
                  simp only [hcond, hcond2]
                  exact Nat.le_refl _
                · simp only [hcond, ↓reduceIte]
                  exact Nat.zero_le _
              exact Nat.add_le_add_left htl_le (α fk)
            · have hmem_iff : (fk ∈ a :: tl) ↔ (fk ∈ tl) := by
                constructor
                · intro hm; cases hm with
                  | head => exact absurd rfl ha
                  | tail _ h => exact h
                · intro h; exact List.Mem.tail a h
              have ha_le :
                  (if a.val < k ∧ x'.getLsbD a.val != y.getLsbD a.val then α a else 0) ≤
                  (if a.val < k + 1 ∧ x.getLsbD a.val != y.getLsbD a.val then α a else 0) := by
                by_cases hcond : a.val < k ∧ (x'.getLsbD a.val != y.getLsbD a.val) = true
                · have hne_k : a.val ≠ k := by omega
                  have hsame : x'.getLsbD a.val = x.getLsbD a.val := by
                    rw [getLsbD_flipBit x fk a.val a.isLt]
                    simp [fk, hne_k]
                  have hcond2 : a.val < k + 1 ∧ (x.getLsbD a.val != y.getLsbD a.val) = true :=
                    ⟨by omega, hsame ▸ hcond.2⟩
                  simp only [hcond, hcond2]
                  exact Nat.le_refl _
                · simp only [hcond, ↓reduceIte]
                  exact Nat.zero_le _
              have hmem_dec : (if fk ∈ a :: tl then α fk else 0) = (if fk ∈ tl then α fk else 0) := by
                by_cases h : fk ∈ tl
                · simp [hmem_iff.mpr h, h]
                · simp [mt hmem_iff.mp h, h]
              rw [hmem_dec]
              omega
        have hfull := h_add_eq (List.finRange m)
        have hmem_fk : fk ∈ List.finRange m := List.mem_finRange fk
        simp only [hmem_fk, ↓reduceIte] at hfull
        exact hfull
  intro x y
  have hfin := h_aux m (Nat.le_refl m) x y (fun j hj hjm => absurd hj (Nat.not_le_of_lt hjm))
  apply Nat.le_trans hfin
  unfold weightedDist
  apply natListSum_le
  intro i _
  simp [i.isLt]

theorem vertexLabel_at_party {V : Type u} {N m : Nat}
    (bdry : Fin (N + 1) → V) (I : Fin m → (Fin N → Bool))
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i))
    (p : Fin N) :
    vertexLabel U (bdry p.castSucc) = occBitVec I p := by
  apply BitVec.eq_of_getLsbD_eq
  intro idx hidx
  let fi : Fin m := ⟨idx, hidx⟩
  show (packBits (fun i : Fin m => U i (bdry p.castSucc))).getLsbD fi.val =
       (packBits (fun i : Fin m => I i p)).getLsbD fi.val
  rw [getLsbD_packBits, getLsbD_packBits]
  exact (hU fi).1 p

theorem vertexLabel_at_purifier {V : Type u} {N m : Nat}
    (bdry : Fin (N + 1) → V) (I : Fin m → (Fin N → Bool))
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i)) :
    vertexLabel U (bdry (Fin.last N)) = 0 := by
  apply BitVec.eq_of_getLsbD_eq
  intro idx hidx
  let fi : Fin m := ⟨idx, hidx⟩
  show (packBits (fun i : Fin m => U i (bdry (Fin.last N)))).getLsbD fi.val = (0 : BitVec m).getLsbD idx
  rw [getLsbD_packBits]
  simp [(hU fi).2]

/-- Core identity: weighted sum of cut weights equals edge-sum of weighted Hamming distances. -/
theorem sum_cutWeight_eq_edge_weightedDist
    {V : Type u} {W : Type v} [OrderedAddCommMonoid W] {k : Nat}
    (verts : List V) (w : V → V → W)
    (wt : Fin k → Nat) (C : Fin k → (V → Bool))
    (lbl : V → BitVec k) (hlbl : ∀ (j : Fin k) (v : V), (lbl v).getLsbD j.val = C j v) :
    listSum (fun j : Fin k => nsmul (wt j) (cutWeight verts w (C j))) (List.finRange k) =
    listSum (fun e : V × V => nsmul (weightedDist wt (lbl e.1) (lbl e.2)) (w e.1 e.2))
            (orderedPairs verts) := by
  have h1 :
      listSum (fun j : Fin k => nsmul (wt j) (cutWeight verts w (C j))) (List.finRange k) =
      listSum (fun j : Fin k =>
        listSum (fun e : V × V => nsmul (wt j) (if C j e.1 != C j e.2 then w e.1 e.2 else ozero))
                (orderedPairs verts)) (List.finRange k) := by
    apply listSum_congr
    intro j _
    exact nsmul_listSum (wt j) _ (orderedPairs verts)
  rw [h1, listSum_swap]
  apply listSum_congr
  intro e _
  have h2 :
      listSum (fun j : Fin k => nsmul (wt j) (if C j e.1 != C j e.2 then w e.1 e.2 else ozero))
              (List.finRange k) =
      listSum (fun j : Fin k =>
        nsmul (if (lbl e.1).getLsbD j.val != (lbl e.2).getLsbD j.val then wt j else 0) (w e.1 e.2))
              (List.finRange k) := by
    apply listSum_congr
    intro j _
    rw [hlbl j e.1, hlbl j e.2]
    cases (C j e.1 != C j e.2)
    · simp only [Bool.false_eq_true, ↓reduceIte]
      exact nsmul_zero_right (wt j)
    · simp only [↓reduceIte]
  rw [h2]
  exact listSum_nsmul_const _ (w e.1 e.2) (List.finRange k)

/-- **MAIN UNIVERSAL META-THEOREM (Arbitrary Finite Nonnegative-Weighted Graphs):**
    If `f : BitVec m → BitVec n` is a valid contraction map between `(I, α)` and `(J, β)`
    (preserving purifier `0` and all `N` party occurrence vectors, and contracting weighted
    Hamming distance on all pairs `(x, y)`), then for EVERY finite graph `(V, verts, w)`
    with nonnegative weights `0 ≤ w u v` in ANY `OrderedAddCommMonoid W` (including `ℝ≥0`, `ℚ≥0`, `ℕ`)
    and EVERY boundary assignment `bdry`, the Ryu-Takayanagi min-cut inequality holds:
        `∑_j β_j • cutWeight(M_j) ≤ ∑_i α_i • cutWeight(U_i)`. -/
theorem contraction_map_soundness
    {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    {N m n : Nat}
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin (N + 1) → V)
    (I : Fin m → (Fin N → Bool)) (α : Fin m → Nat)
    (J : Fin n → (Fin N → Bool)) (β : Fin n → Nat)
    (f : BitVec m → BitVec n)
    (h_zero : f 0 = 0)
    (h_bdry : ∀ p : Fin N, f (occBitVec I p) = occBitVec J p)
    (h_contr : ∀ x y : BitVec m, weightedDist β (f x) (f y) ≤ weightedDist α x y)
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i))
    (M : Fin n → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (J j) (M j)) :
    ole (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (M j))) (List.finRange n))
        (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) := by
  let C : Fin n → (V → Bool) := fun j v => (f (vertexLabel U v)).getLsbD j.val
  have hC_adm : ∀ j : Fin n, Admissible bdry (J j) (C j) := by
    intro j
    constructor
    · intro p
      change (f (vertexLabel U (bdry p.castSucc))).getLsbD j.val = J j p
      rw [vertexLabel_at_party bdry I U hU p, h_bdry p]
      exact getLsbD_packBits (fun j' => J j' p) j
    · change (f (vertexLabel U (bdry (Fin.last N)))).getLsbD j.val = false
      rw [vertexLabel_at_purifier bdry I U hU, h_zero]
      simp
  have h_min :
      ole (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (M j))) (List.finRange n))
          (listSum (fun j : Fin n => nsmul (β j) (cutWeight verts w (C j))) (List.finRange n)) := by
    apply listSum_le
    intro j _
    exact nsmul_le_nsmul_right (β j) ((hM j).2 (C j) (hC_adm j))
  have h_rhs_eq := sum_cutWeight_eq_edge_weightedDist verts w β C (fun v => f (vertexLabel U v)) (fun _ _ => rfl)
  have h_lhs_eq := sum_cutWeight_eq_edge_weightedDist verts w α U (vertexLabel U) (fun i v => getLsbD_packBits (fun i' => U i' v) i)
  have h_edge :
      ole (listSum (fun e : V × V => nsmul (weightedDist β (f (vertexLabel U e.1)) (f (vertexLabel U e.2))) (w e.1 e.2))
                   (orderedPairs verts))
          (listSum (fun e : V × V => nsmul (weightedDist α (vertexLabel U e.1) (vertexLabel U e.2)) (w e.1 e.2))
                   (orderedPairs verts)) := by
    apply listSum_le
    intro e _
    exact nsmul_le_nsmul_left (hw e.1 e.2) (h_contr (vertexLabel U e.1) (vertexLabel U e.2))
  rw [← h_rhs_eq, ← h_lhs_eq] at h_edge
  exact OrderedAddCommMonoid.le_trans h_min h_edge

/-! ### Concrete Instances: `Nat` and `QNonneg` (ℚ≥0) -/

instance : OrderedAddCommMonoid Nat where
  zero := 0
  add := Nat.add
  le := Nat.le
  add_comm := Nat.add_comm
  add_assoc := Nat.add_assoc
  zero_add := Nat.zero_add
  le_refl := Nat.le_refl
  le_trans := Nat.le_trans
  add_le_add_left := fun c h => Nat.add_le_add_left h c

/-- Exact nonnegative rational representatives `num / (denM1 + 1)`. -/
structure NonnegRat where
  num : Nat
  denM1 : Nat
  deriving DecidableEq

def NonnegRat.den (q : NonnegRat) : Nat := q.denM1 + 1
def NonnegRat.zero : NonnegRat := ⟨0, 0⟩
def NonnegRat.add (a b : NonnegRat) : NonnegRat :=
  ⟨a.num * b.den + b.num * a.den, a.den * b.den - 1⟩
def NonnegRat.le (a b : NonnegRat) : Prop :=
  a.num * b.den ≤ b.num * a.den

theorem NonnegRat.den_pos (q : NonnegRat) : 0 < q.den := Nat.succ_pos q.denM1

theorem NonnegRat.add_den (a b : NonnegRat) : (a.add b).den = a.den * b.den := by
  change (a.den * b.den - 1) + 1 = a.den * b.den
  exact Nat.sub_add_cancel (Nat.mul_pos a.den_pos b.den_pos)

theorem NonnegRat.add_num (a b : NonnegRat) : (a.add b).num = a.num * b.den + b.num * a.den := rfl

def NonnegRat.equiv (a b : NonnegRat) : Prop :=
  a.num * b.den = b.num * a.den

theorem NonnegRat.equiv_refl (a : NonnegRat) : a.equiv a := rfl
theorem NonnegRat.equiv_symm {a b : NonnegRat} (h : a.equiv b) : b.equiv a := h.symm
theorem NonnegRat.equiv_trans {a b c : NonnegRat} (hab : a.equiv b) (hbc : b.equiv c) :
    a.equiv c := by
  unfold NonnegRat.equiv at *
  have h1 : a.num * c.den * b.den = c.num * a.den * b.den := by
    calc a.num * c.den * b.den
        = (a.num * b.den) * c.den := by rw [Nat.mul_right_comm]
      _ = (b.num * a.den) * c.den := by rw [hab]
      _ = (b.num * c.den) * a.den := by rw [Nat.mul_right_comm]
      _ = (c.num * b.den) * a.den := by rw [hbc]
      _ = c.num * a.den * b.den := by rw [Nat.mul_right_comm]
  exact Nat.eq_of_mul_eq_mul_right b.den_pos h1

instance NonnegRat.setoid : Setoid NonnegRat where
  r := NonnegRat.equiv
  iseqv := ⟨NonnegRat.equiv_refl, NonnegRat.equiv_symm, NonnegRat.equiv_trans⟩

def QNonneg : Type := Quotient NonnegRat.setoid

def QNonneg.zero : QNonneg := Quotient.mk _ NonnegRat.zero

def QNonneg.add : QNonneg → QNonneg → QNonneg :=
  Quotient.lift₂ (fun a b => Quotient.mk _ (a.add b)) (by
    intro a₁ b₁ a₂ b₂ ha hb
    apply Quotient.sound
    show (a₁.add b₁).num * (a₂.add b₂).den = (a₂.add b₂).num * (a₁.add b₁).den
    rw [NonnegRat.add_num, NonnegRat.add_num, NonnegRat.add_den, NonnegRat.add_den]
    have ha' : a₁.num * a₂.den = a₂.num * a₁.den := ha
    have hb' : b₁.num * b₂.den = b₂.num * b₁.den := hb
    calc (a₁.num * b₁.den + b₁.num * a₁.den) * (a₂.den * b₂.den)
        = (a₁.num * a₂.den) * (b₁.den * b₂.den) + (b₁.num * b₂.den) * (a₁.den * a₂.den) := by
          rw [Nat.add_mul]
          congr 1
          · simp only [Nat.mul_assoc, Nat.mul_left_comm]
          · simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ = (a₂.num * a₁.den) * (b₁.den * b₂.den) + (b₂.num * b₁.den) * (a₁.den * a₂.den) := by
          rw [ha', hb']
      _ = (a₂.num * b₂.den + b₂.num * a₂.den) * (a₁.den * b₁.den) := by
          rw [Nat.add_mul]
          congr 1
          · simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
          · simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm])

def QNonneg.le : QNonneg → QNonneg → Prop :=
  Quotient.lift₂ NonnegRat.le (by
    intro a₁ b₁ a₂ b₂ ha hb
    apply propext
    have ha' : a₁.num * a₂.den = a₂.num * a₁.den := ha
    have hb' : b₁.num * b₂.den = b₂.num * b₁.den := hb
    have hpos : 0 < a₂.den * b₂.den := Nat.mul_pos a₂.den_pos b₂.den_pos
    have hpos1 : 0 < a₁.den * b₁.den := Nat.mul_pos a₁.den_pos b₁.den_pos
    constructor
    · intro h
      have hmul : a₁.num * b₁.den * (a₂.den * b₂.den) ≤ b₁.num * a₁.den * (a₂.den * b₂.den) :=
        Nat.mul_le_mul_right _ h
      have hl : a₁.num * b₁.den * (a₂.den * b₂.den) = (a₂.num * b₂.den) * (a₁.den * b₁.den) := by
        calc a₁.num * b₁.den * (a₂.den * b₂.den)
            = (a₁.num * a₂.den) * (b₁.den * b₂.den) := by simp only [Nat.mul_assoc, Nat.mul_left_comm]
          _ = (a₂.num * a₁.den) * (b₁.den * b₂.den) := by rw [ha']
          _ = (a₂.num * b₂.den) * (a₁.den * b₁.den) := by simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      have hr : b₁.num * a₁.den * (a₂.den * b₂.den) = (b₂.num * a₂.den) * (a₁.den * b₁.den) := by
        calc b₁.num * a₁.den * (a₂.den * b₂.den)
            = (b₁.num * b₂.den) * (a₁.den * a₂.den) := by simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
          _ = (b₂.num * b₁.den) * (a₁.den * a₂.den) := by rw [hb']
          _ = (b₂.num * a₂.den) * (a₁.den * b₁.den) := by simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      rw [hl, hr] at hmul
      exact Nat.le_of_mul_le_mul_right hmul hpos1
    · intro h
      have hmul : a₂.num * b₂.den * (a₁.den * b₁.den) ≤ b₂.num * a₂.den * (a₁.den * b₁.den) :=
        Nat.mul_le_mul_right _ h
      have hl : a₂.num * b₂.den * (a₁.den * b₁.den) = (a₁.num * b₁.den) * (a₂.den * b₂.den) := by
        calc a₂.num * b₂.den * (a₁.den * b₁.den)
            = (a₂.num * a₁.den) * (b₂.den * b₁.den) := by simp only [Nat.mul_assoc, Nat.mul_left_comm]
          _ = (a₁.num * a₂.den) * (b₂.den * b₁.den) := by rw [← ha']
          _ = (a₁.num * b₁.den) * (a₂.den * b₂.den) := by simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      have hr : b₂.num * a₂.den * (a₁.den * b₁.den) = (b₁.num * a₁.den) * (a₂.den * b₂.den) := by
        calc b₂.num * a₂.den * (a₁.den * b₁.den)
            = (b₂.num * b₁.den) * (a₂.den * a₁.den) := by simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
          _ = (b₁.num * b₂.den) * (a₂.den * a₁.den) := by rw [← hb']
          _ = (b₁.num * a₁.den) * (a₂.den * b₂.den) := by simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      rw [hl, hr] at hmul
      exact Nat.le_of_mul_le_mul_right hmul hpos)

instance : OrderedAddCommMonoid QNonneg where
  zero := QNonneg.zero
  add := QNonneg.add
  le := QNonneg.le
  add_comm := fun x y => Quotient.inductionOn₂ x y (fun a b => by
    apply Quotient.sound
    show (a.add b).num * (b.add a).den = (b.add a).num * (a.add b).den
    rw [NonnegRat.add_num, NonnegRat.add_num, NonnegRat.add_den, NonnegRat.add_den]
    rw [Nat.add_comm (a.num * b.den) (b.num * a.den), Nat.mul_comm b.den a.den])
  add_assoc := fun x y z => Quotient.inductionOn₃ x y z (fun a b c => by
    apply Quotient.sound
    show ((a.add b).add c).num * (a.add (b.add c)).den = (a.add (b.add c)).num * ((a.add b).add c).den
    rw [NonnegRat.add_num, NonnegRat.add_num, NonnegRat.add_num, NonnegRat.add_num,
        NonnegRat.add_den, NonnegRat.add_den, NonnegRat.add_den, NonnegRat.add_den,
        NonnegRat.add_den]
    have hden : a.den * b.den * c.den = a.den * (b.den * c.den) := Nat.mul_assoc _ _ _
    rw [hden]
    congr 1
    rw [Nat.add_mul, Nat.add_mul, Nat.add_assoc]
    congr 1
    · exact Nat.mul_assoc _ _ _
    · congr 1
      · rw [Nat.mul_assoc, Nat.mul_assoc, Nat.mul_comm a.den c.den]
      · simp only [Nat.mul_left_comm, Nat.mul_comm])
  zero_add := fun x => Quotient.inductionOn x (fun a => by
    apply Quotient.sound
    show (NonnegRat.zero.add a).num * a.den = a.num * (NonnegRat.zero.add a).den
    rw [NonnegRat.add_num, NonnegRat.add_den]
    have hznum : NonnegRat.zero.num = 0 := rfl
    have hzden : NonnegRat.zero.den = 1 := rfl
    rw [hznum, hzden]
    simp only [Nat.zero_mul, Nat.zero_add, Nat.mul_one, Nat.one_mul])
  le_refl := fun x => Quotient.inductionOn x (fun a => Nat.le_refl _)
  le_trans := fun {x y z} => Quotient.inductionOn₃ x y z (fun a b c hab hbc => by
    show a.num * c.den ≤ c.num * a.den
    have h1 : a.num * b.den * c.den ≤ b.num * a.den * c.den := Nat.mul_le_mul_right _ hab
    have h2 : b.num * c.den * a.den ≤ c.num * b.den * a.den := Nat.mul_le_mul_right _ hbc
    have heq1 : b.num * a.den * c.den = b.num * c.den * a.den := Nat.mul_right_comm _ _ _
    have h3 : a.num * c.den * b.den ≤ c.num * a.den * b.den := by
      rw [Nat.mul_right_comm a.num c.den b.den, Nat.mul_right_comm c.num a.den b.den]
      exact Nat.le_trans h1 (heq1 ▸ h2)
    exact Nat.le_of_mul_le_mul_right h3 b.den_pos)
  add_le_add_left := fun {x y} z => Quotient.inductionOn₃ x y z (fun a b c hab => by
    show (c.add a).num * (c.add b).den ≤ (c.add b).num * (c.add a).den
    rw [NonnegRat.add_num, NonnegRat.add_num, NonnegRat.add_den, NonnegRat.add_den]
    have h1 : a.num * b.den * (c.den * c.den) ≤ b.num * a.den * (c.den * c.den) :=
      Nat.mul_le_mul_right _ hab
    have hl : (c.num * a.den + a.num * c.den) * (c.den * b.den) =
              c.num * c.den * (a.den * b.den) + a.num * b.den * (c.den * c.den) := by
      rw [Nat.add_mul]
      congr 1
      · simp only [Nat.mul_assoc, Nat.mul_left_comm]
      · simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    have hr : (c.num * b.den + b.num * c.den) * (c.den * a.den) =
              c.num * c.den * (a.den * b.den) + b.num * a.den * (c.den * c.den) := by
      rw [Nat.add_mul]
      congr 1
      · simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      · simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    rw [hl, hr]
    exact Nat.add_le_add_left h1 _)

theorem qnonneg_zero_le (q : QNonneg) : ole (ozero : QNonneg) q :=
  Quotient.inductionOn q (fun a => by
    show NonnegRat.zero.num * a.den ≤ a.num * NonnegRat.zero.den
    simp [NonnegRat.zero])

/-! ### Exact Max-Flow / Min-Cut Weak Duality (for Finite Graph Realizations) -/

def intListSum {α : Type v} (f : α → Int) : List α → Int
  | [] => 0
  | a :: l => f a + intListSum f l

theorem intListSum_congr {α : Type v} {f g : α → Int} :
    ∀ (l : List α), (∀ x ∈ l, f x = g x) → intListSum f l = intListSum g l
  | [], _ => rfl
  | a :: l, h => by
    simp only [intListSum]
    rw [h a (List.Mem.head l), intListSum_congr l (fun x hx => h x (List.Mem.tail a hx))]

theorem intListSum_zero_fn {α : Type v} {f : α → Int} :
    ∀ (l : List α), (∀ x ∈ l, f x = 0) → intListSum f l = 0
  | [], _ => rfl
  | a :: l, h => by
    simp only [intListSum]
    rw [h a (List.Mem.head l), intListSum_zero_fn l (fun x hx => h x (List.Mem.tail a hx))]
    rfl

theorem intListSum_le {α : Type v} {f g : α → Int} :
    ∀ (l : List α), (∀ x ∈ l, f x ≤ g x) → intListSum f l ≤ intListSum g l
  | [], _ => Int.le_refl 0
  | a :: l, h => by
    simp only [intListSum]
    exact Int.add_le_add (h a (List.Mem.head l)) (intListSum_le l (fun x hx => h x (List.Mem.tail a hx)))

theorem intListSum_add {α : Type v} (f g : α → Int) :
    ∀ (l : List α), intListSum (fun x => f x + g x) l = intListSum f l + intListSum g l
  | [] => rfl
  | a :: l => by
    simp only [intListSum]
    rw [intListSum_add f g l]
    omega

theorem intListSum_swap {α : Type v} {β : Type w} (f : α → β → Int) :
    ∀ (la : List α) (lb : List β),
      intListSum (fun a => intListSum (fun b => f a b) lb) la =
      intListSum (fun b => intListSum (fun a => f a b) la) lb
  | [], lb => by
    simp only [intListSum]
    exact (intListSum_zero_fn lb (fun _ _ => rfl)).symm
  | a :: la, lb => by
    simp only [intListSum]
    rw [intListSum_swap f la lb]
    exact (intListSum_add (fun b => f a b) (fun b => intListSum (fun a' => f a' b) la) lb).symm

/-- Net flow out of vertex `u`: `∑_v (fl u v - fl v u)`. -/
def netOut {K : Nat} (fl : Fin K → Fin K → Int) (u : Fin K) : Int :=
  intListSum (fun v => fl u v - fl v u) (List.finRange K)

/-- Exact undirected cut capacity for symmetric `cap : Fin K → Fin K → Int`. -/
def cutCap {K : Nat} (cap : Fin K → Fin K → Int) (U : Fin K → Bool) : Int :=
  intListSum (fun u => intListSum (fun v => if U u && !U v then cap u v else 0) (List.finRange K))
             (List.finRange K)

/-- Weak Max-Flow / Min-Cut Duality: for ANY flow `fl` respecting capacities
    `fl u v - fl v u ≤ cap u v` and ANY cut `U : Fin K → Bool`,
    the total net flow leaving `U` is at most `cutCap cap U`. -/
theorem weak_maxflow_mincut {K : Nat}
    (cap : Fin K → Fin K → Int)
    (fl : Fin K → Fin K → Int)
    (h_cap : ∀ u v, fl u v - fl v u ≤ cap u v)
    (U : Fin K → Bool) :
    intListSum (fun u => if U u then netOut fl u else 0) (List.finRange K) ≤ cutCap cap U := by
  let d : Fin K → Fin K → Int := fun u v => fl u v - fl v u
  have h_lhs :
      intListSum (fun u => if U u then netOut fl u else 0) (List.finRange K) =
      intListSum (fun u => intListSum (fun v => if U u then d u v else 0) (List.finRange K))
                 (List.finRange K) := by
    apply intListSum_congr
    intro u _
    cases hu : U u
    · simp only [Bool.false_eq_true, ↓reduceIte]
      exact (intListSum_zero_fn (List.finRange K) (fun _ _ => rfl)).symm
    · simp only [↓reduceIte, netOut, d]
  have h_split :
      intListSum (fun u => intListSum (fun v => if U u then d u v else 0) (List.finRange K)) (List.finRange K) =
      intListSum (fun u => intListSum (fun v => if U u && U v then d u v else 0) (List.finRange K)) (List.finRange K) +
      intListSum (fun u => intListSum (fun v => if U u && !U v then d u v else 0) (List.finRange K)) (List.finRange K) := by
    rw [← intListSum_add]
    apply intListSum_congr
    intro u _
    rw [← intListSum_add]
    apply intListSum_congr
    intro v _
    cases U u <;> cases U v <;> simp
  have h_cancel :
      intListSum (fun u => intListSum (fun v => if U u && U v then d u v else 0) (List.finRange K)) (List.finRange K) = 0 := by
    let S := intListSum (fun u => intListSum (fun v => if U u && U v then d u v else 0) (List.finRange K)) (List.finRange K)
    have h2 : S + S = 0 := by
      have hswap : S = intListSum (fun u => intListSum (fun v => if U v && U u then d v u else 0) (List.finRange K)) (List.finRange K) :=
        intListSum_swap (fun u v => if U u && U v then d u v else 0) (List.finRange K) (List.finRange K)
      calc S + S
          = S + intListSum (fun u => intListSum (fun v => if U v && U u then d v u else 0) (List.finRange K)) (List.finRange K) := by
            rw [← hswap]
        _ = intListSum (fun u => intListSum (fun v =>
              (if U u && U v then d u v else 0) + (if U v && U u then d v u else 0)) (List.finRange K)) (List.finRange K) := by
            rw [← intListSum_add]
            apply intListSum_congr; intro u _
            rw [← intListSum_add]
        _ = 0 := by
            apply intListSum_zero_fn
            intro u _
            apply intListSum_zero_fn
            intro v _
            cases U u <;> cases U v <;> simp [d] <;> omega
    omega
  have h_cross :
      intListSum (fun u => intListSum (fun v => if U u && !U v then d u v else 0) (List.finRange K)) (List.finRange K) ≤
      cutCap cap U := by
    apply intListSum_le
    intro u _
    apply intListSum_le
    intro v _
    cases U u <;> cases U v
    · exact Int.le_refl 0
    · exact Int.le_refl 0
    · simp only [Bool.not_false, Bool.and_self, ↓reduceIte]
      exact h_cap u v
    · exact Int.le_refl 0
  rw [h_lhs, h_split, h_cancel, Int.zero_add]
  exact h_cross

/-! ### Ultra-Fast Zero-`native_decide` Complete Binary Tree Contraction Reflection -/

/-- Exact popcount of a 4-bit nibble (`v % 16`). -/
def pop4 (v : Nat) : Nat :=
  match v % 16 with
  | 0 => 0
  | 1 | 2 | 4 | 8 => 1
  | 3 | 5 | 6 | 9 | 10 | 12 => 2
  | 7 | 11 | 13 | 14 => 3
  | _ => 4

/-- Bit-by-bit popcount of the low `k` bits of `v`. -/
def popBits : Nat → Nat → Nat
  | 0, _ => 0
  | k + 1, v => (if v.testBit 0 then 1 else 0) + popBits k (v >>> 1)

/-- 4-bit nibble popcount of the low `4 * nibs` bits of `v`. -/
def popNibbles : Nat → Nat → Nat
  | 0, _ => 0
  | k + 1, v => pop4 v + popNibbles k (v >>> 4)

theorem pop4_eq_popBits4 (v : Nat) : pop4 v = popBits 4 v := by
  have hmod16 : v % 16 = v % 2 ^ 4 := rfl
  have hbit : ∀ k < 4, (v >>> k).testBit 0 = ((v % 16) >>> k).testBit 0 := by
    intro k hk
    simp only [Nat.testBit_shiftRight, Nat.add_zero, hmod16, Nat.testBit_mod_two_pow, hk,
               decide_true, Bool.true_and]
  have h0 : v.testBit 0 = (v % 16).testBit 0 := by
    have := hbit 0 (by omega); simp only [Nat.shiftRight_zero] at this; exact this
  have h1 : (v >>> 1).testBit 0 = ((v % 16) >>> 1).testBit 0 := hbit 1 (by omega)
  have h2 : ((v >>> 1) >>> 1).testBit 0 = (((v % 16) >>> 1) >>> 1).testBit 0 := by
    rw [← Nat.shiftRight_add, ← Nat.shiftRight_add]; exact hbit 2 (by omega)
  have h3 : (((v >>> 1) >>> 1) >>> 1).testBit 0 = ((((v % 16) >>> 1) >>> 1) >>> 1).testBit 0 := by
    rw [← Nat.shiftRight_add, ← Nat.shiftRight_add, ← Nat.shiftRight_add, ← Nat.shiftRight_add]
    exact hbit 3 (by omega)
  have hbits : popBits 4 v = popBits 4 (v % 16) := by
    simp only [popBits, h0, h1, h2, h3]
  rw [hbits]
  have hlt : v % 16 < 16 := Nat.mod_lt v (by omega)
  unfold pop4
  generalize h : v % 16 = r at hlt ⊢
  match r with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 => rfl
  | r + 16 => omega

theorem popBits_add (a b v : Nat) : popBits (a + b) v = popBits a v + popBits b (v >>> a) := by
  induction a generalizing v with
  | zero =>
    simp [popBits]
  | succ a ih =>
    have hsucc : a + 1 + b = (a + b) + 1 := Nat.succ_add a b
    rw [hsucc]
    simp only [popBits]
    rw [ih (v >>> 1), Nat.add_assoc]
    congr 2
    rw [← Nat.shiftRight_add, Nat.add_comm 1 a]

theorem popNibbles_eq_popBits (k v : Nat) : popNibbles k v = popBits (4 * k) v := by
  induction k generalizing v with
  | zero => rfl
  | succ k ih =>
    have h4 : 4 * (k + 1) = 4 + 4 * k := by omega
    rw [h4, popBits_add]
    simp only [popNibbles]
    rw [pop4_eq_popBits4, ih (v >>> 4)]

theorem popBits_zero_of_lt {k v : Nat} (hv : v < 2 ^ k) (extra : Nat) :
    popBits (k + extra) v = popBits k v := by
  rw [popBits_add]
  have hshift : v >>> k = 0 := by
    rw [Nat.shiftRight_eq_div_pow]
    exact Nat.div_eq_of_lt hv
  rw [hshift]
  have hz : ∀ e, popBits e 0 = 0 := by
    intro e
    induction e with
    | zero => rfl
    | succ e ih => simp [popBits, ih]
  rw [hz extra, Nat.add_zero]

/-- Auxiliary: `popBits k (v >>> s)` equals `natListSum` over `Fin k` shifted by `s`. -/
theorem popBits_eq_natListSum_aux :
    ∀ (k s v : Nat),
      popBits k (v >>> s) =
      natListSum (fun i : Fin k => if v.testBit (s + i.val) then 1 else 0) (List.finRange k)
  | 0, _, _ => rfl
  | k + 1, s, v => by
    rw [List.finRange_succ]
    simp only [popBits, natListSum]
    have h0 : (v >>> s).testBit 0 = v.testBit s := by
      rw [Nat.testBit_shiftRight]
      simp
    rw [h0]
    congr 1
    have hsh : (v >>> s) >>> 1 = v >>> (s + 1) := by
      rw [Nat.shiftRight_add]
    rw [hsh, popBits_eq_natListSum_aux k (s + 1) v]
    -- Show natListSum over List.map Fin.succ agrees with s + 1 + i.val
    have hmap : ∀ (l : List (Fin k)),
        natListSum (fun i : Fin k => if v.testBit (s + 1 + i.val) then 1 else 0) l =
        natListSum (fun i : Fin (k + 1) => if v.testBit (s + i.val) then 1 else 0) (l.map Fin.succ) := by
      intro l
      induction l with
      | nil => rfl
      | cons a tl ih =>
        simp only [List.map_cons, natListSum, Fin.val_succ, ih]
        congr 1
        have heq : s + 1 + a.val = s + (a.val + 1) := by omega
        exact congrArg (fun x => if v.testBit x then 1 else 0) heq
    exact hmap (List.finRange k)

/-- Exact identity: for `n ≤ 4 * nibs` and `a, b < 2^n`, `popNibbles nibs (a ^^^ b)` equals
    `weightedDist (fun _ => 1) (BitVec.ofNat n a) (BitVec.ofNat n b)`! -/
theorem popNibbles_eq_weightedDist_unit {nibs n : Nat} (hn : n ≤ 4 * nibs) (a b : Nat)
    (ha : a < 2 ^ n) (hb : b < 2 ^ n) :
    popNibbles nibs (a ^^^ b) =
    weightedDist (fun _ : Fin n => 1) (BitVec.ofNat n a) (BitVec.ofNat n b) := by
  have hxor_lt : a ^^^ b < 2 ^ n := Nat.xor_lt_two_pow ha hb
  rw [popNibbles_eq_popBits]
  have h4n : 4 * nibs = n + (4 * nibs - n) := by omega
  rw [h4n, popBits_zero_of_lt hxor_lt (4 * nibs - n)]
  have h0 : a ^^^ b = (a ^^^ b) >>> 0 := by simp
  rw [h0, popBits_eq_natListSum_aux n 0 (a ^^^ b)]
  unfold weightedDist
  have hcongr : ∀ (l : List (Fin n)),
      natListSum (fun i : Fin n => if (a ^^^ b).testBit (0 + i.val) then 1 else 0) l =
      natListSum (fun i : Fin n =>
        if (BitVec.ofNat n a).getLsbD i.val != (BitVec.ofNat n b).getLsbD i.val then 1 else 0) l := by
    intro l
    induction l with
    | nil => rfl
    | cons i tl ih =>
      simp only [natListSum, ih]
      congr 1
      rw [Nat.zero_add, Nat.testBit_xor, BitVec.getLsbD_ofNat, BitVec.getLsbD_ofNat]
      simp [i.isLt]
  exact hcongr (List.finRange n)

/-- Complete binary tree of depth `d` encoding a table `BitVec d → Nat`. -/
inductive BTree : Nat → Type
  | leaf : Nat → BTree 0
  | node : {d : Nat} → BTree d → BTree d → BTree (d + 1)

/-- O(d) bit-by-bit lookup in a `BTree d` (MSB at root, bit `d` selects left/right). -/
def BTree.get : {d : Nat} → BTree d → BitVec d → Nat
  | 0, .leaf v, _ => v
  | d + 1, .node l r, x =>
    if x.getLsbD d then r.get (x.truncate d) else l.get (x.truncate d)

/-- Check every leaf is strictly below `lim` (`2^n`). -/
def BTree.checkBound (lim : Nat) : {d : Nat} → BTree d → Bool
  | 0, .leaf v => decide (v < lim)
  | _ + 1, .node l r => BTree.checkBound lim l && BTree.checkBound lim r

theorem BTree.checkBound_sound {lim : Nat} :
    ∀ {d : Nat} (t : BTree d), t.checkBound lim = true → ∀ x : BitVec d, t.get x < lim
  | 0, .leaf v, h, _ => by
    simpa [BTree.checkBound, BTree.get] using h
  | d + 1, .node l r, h, x => by
    simp only [BTree.checkBound, Bool.and_eq_true] at h
    simp only [BTree.get]
    cases x.getLsbD d
    · exact BTree.checkBound_sound l h.1 (x.truncate d)
    · exact BTree.checkBound_sound r h.2 (x.truncate d)

/-- Check all crossing pairs between two depth-`d` subtrees under `popNibbles nibs` bound. -/
def BTree.checkZip (nibs bound : Nat) : {d : Nat} → BTree d → BTree d → Bool
  | 0, .leaf a, .leaf b => decide (popNibbles nibs (a ^^^ b) ≤ bound)
  | _ + 1, .node l1 r1, .node l2 r2 =>
    BTree.checkZip nibs bound l1 l2 && BTree.checkZip nibs bound r1 r2

theorem BTree.checkZip_sound {nibs bound : Nat} :
    ∀ {d : Nat} (t1 t2 : BTree d),
      BTree.checkZip nibs bound t1 t2 = true →
      ∀ x : BitVec d, popNibbles nibs (t1.get x ^^^ t2.get x) ≤ bound
  | 0, .leaf a, .leaf b, h, _ => by
    simpa [BTree.checkZip, BTree.get] using h
  | d + 1, .node l1 r1, .node l2 r2, h, x => by
    simp only [BTree.checkZip, Bool.and_eq_true] at h
    simp only [BTree.get]
    cases x.getLsbD d
    · exact BTree.checkZip_sound l1 l2 h.1 (x.truncate d)
    · exact BTree.checkZip_sound r1 r2 h.2 (x.truncate d)

/-- Check ALL `d * 2^(d-1)` hypercube edges of `t : BTree d` in one structural pass! -/
def BTree.checkAllEdges (nibs : Nat) (α : Nat → Nat) : {d : Nat} → BTree d → Bool
  | 0, .leaf _ => true
  | d + 1, .node l r =>
    BTree.checkAllEdges nibs α l && BTree.checkAllEdges nibs α r && BTree.checkZip nibs (α d) l r

theorem truncate_flipBit_lt {d : Nat} (x : BitVec (d + 1)) (i : Fin (d + 1)) (hi : i.val < d) :
    (flipBit x i).truncate d = flipBit (x.truncate d) ⟨i.val, hi⟩ := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  simp only [BitVec.truncate, BitVec.getLsbD_setWidth, hj, decide_true, Bool.true_and]
  rw [getLsbD_flipBit x i j (by omega), getLsbD_flipBit (BitVec.setWidth d x) ⟨i.val, hi⟩ j hj]
  simp only [BitVec.getLsbD_setWidth, hj, decide_true, Bool.true_and]

theorem truncate_flipBit_top {d : Nat} (x : BitVec (d + 1)) (i : Fin (d + 1)) (hi : i.val = d) :
    (flipBit x i).truncate d = x.truncate d := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  simp only [BitVec.truncate, BitVec.getLsbD_setWidth, hj, decide_true, Bool.true_and]
  rw [getLsbD_flipBit x i j (by omega)]
  have hne : j ≠ i.val := by omega
  simp [hne]

theorem BTree.checkAllEdges_sound {nibs : Nat} {α : Nat → Nat} :
    ∀ {d : Nat} (t : BTree d),
      t.checkAllEdges nibs α = true →
      ∀ (x : BitVec d) (i : Fin d),
        popNibbles nibs (t.get x ^^^ t.get (flipBit x i)) ≤ α i.val
  | 0, .leaf _, _, _, i => nomatch i
  | d + 1, .node l r, h, x, i => by
    simp only [BTree.checkAllEdges, Bool.and_eq_true] at h
    have hl := h.1.1
    have hr := h.1.2
    have hzip := h.2
    by_cases htop : i.val = d
    · have htr : (flipBit x i).truncate d = x.truncate d := truncate_flipBit_top x i htop
      have hbit : (flipBit x i).getLsbD d = !x.getLsbD d := by
        rw [getLsbD_flipBit x i d (by omega)]
        simp [htop]
      simp only [BTree.get, hbit, htr]
      cases x.getLsbD d
      · simp only [Bool.not_false, ↓reduceIte, Bool.false_eq_true]
        rw [htop]
        exact BTree.checkZip_sound l r hzip (x.truncate d)
      · simp only [Bool.not_true, ↓reduceIte, Bool.false_eq_true]
        rw [htop, Nat.xor_comm]
        exact BTree.checkZip_sound l r hzip (x.truncate d)
    · have hlt : i.val < d := by omega
      have htr : (flipBit x i).truncate d = flipBit (x.truncate d) ⟨i.val, hlt⟩ :=
        truncate_flipBit_lt x i hlt
      have hbit : (flipBit x i).getLsbD d = x.getLsbD d := by
        rw [getLsbD_flipBit x i d (by omega)]
        have hne : d ≠ i.val := by omega
        simp [hne]
      simp only [BTree.get, hbit, htr]
      cases x.getLsbD d
      · exact BTree.checkAllEdges_sound l hl (x.truncate d) ⟨i.val, hlt⟩
      · exact BTree.checkAllEdges_sound r hr (x.truncate d) ⟨i.val, hlt⟩

theorem btree_contraction_soundness
    {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    {N m n nibs : Nat} (hn : n ≤ 4 * nibs)
    (verts : List V) (w : V → V → W) (hw : ∀ u v : V, ole ozero (w u v))
    (bdry : Fin (N + 1) → V)
    (I : Fin m → (Fin N → Bool)) (α : Fin m → Nat)
    (J : Fin n → (Fin N → Bool))
    (t : BTree m)
    (h_bnd : t.checkBound (2 ^ n) = true)
    (h_edges : t.checkAllEdges nibs (fun i => if hi : i < m then α ⟨i, hi⟩ else 0) = true)
    (h_zero : t.get 0 = 0)
    (h_bdry : ∀ p : Fin N, t.get (occBitVec I p) = (occBitVec J p).toNat)
    (U : Fin m → (V → Bool)) (hU : ∀ i, Admissible bdry (I i) (U i))
    (M : Fin n → (V → Bool)) (hM : ∀ j, IsMinCut verts w bdry (J j) (M j)) :
    ole (listSum (fun j : Fin n => nsmul 1 (cutWeight verts w (M j))) (List.finRange n))
        (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) := by
  let f : BitVec m → BitVec n := fun x => BitVec.ofNat n (t.get x)
  have hf_zero : f 0 = 0 := by
    show BitVec.ofNat n (t.get 0) = 0
    rw [h_zero]
    rfl
  have hf_bdry : ∀ p : Fin N, f (occBitVec I p) = occBitVec J p := by
    intro p
    show BitVec.ofNat n (t.get (occBitVec I p)) = occBitVec J p
    rw [h_bdry p]
    simp
  have hf_edge : ∀ (x : BitVec m) (i : Fin m),
      weightedDist (fun _ : Fin n => 1) (f x) (f (flipBit x i)) ≤ α i := by
    intro x i
    have h1 := BTree.checkAllEdges_sound t h_edges x i
    simp only [i.isLt, ↓reduceDIte] at h1
    have ha := BTree.checkBound_sound t h_bnd x
    have hb := BTree.checkBound_sound t h_bnd (flipBit x i)
    rw [← popNibbles_eq_weightedDist_unit hn (t.get x) (t.get (flipBit x i)) ha hb]
    exact h1
  have hf_contr := edge_contraction_implies_all_pairs α (fun _ : Fin n => 1) f hf_edge
  exact contraction_map_soundness verts w hw bdry I α J (fun _ => 1) f hf_zero hf_bdry hf_contr U hU M hM

/-! ### Exact Mod-`p` Right-Inverse Rank Certificate (Proves Linear Independence over ℤ / ℚ / ℝ) -/

theorem intListSum_mul_left {α : Type v} (c : Int) (f : α → Int) :
    ∀ (l : List α), intListSum (fun x => c * f x) l = c * intListSum f l
  | [] => by simp [intListSum]
  | a :: l => by
    simp only [intListSum, intListSum_mul_left c f l, Int.mul_add]

theorem intListSum_mul_right {α : Type v} (f : α → Int) (c : Int) :
    ∀ (l : List α), intListSum (fun x => f x * c) l = intListSum f l * c
  | [] => by simp [intListSum]
  | a :: l => by
    simp only [intListSum, intListSum_mul_right f c l, Int.add_mul]

theorem intListSum_emod {α : Type v} (f : α → Int) (p : Int) :
    ∀ (l : List α),
      (intListSum f l) % p = (intListSum (fun x => f x % p) l) % p
  | [] => by simp [intListSum]
  | a :: l => by
    simp only [intListSum]
    calc (f a + intListSum f l) % p
        = (f a % p + intListSum f l % p) % p := Int.add_emod _ _ _
      _ = (f a % p + intListSum (fun x => f x % p) l % p) % p := by rw [intListSum_emod f p l]
      _ = (f a % p % p + intListSum (fun x => f x % p) l % p) % p := by rw [Int.emod_emod]
      _ = (f a % p + intListSum (fun x => f x % p) l) % p := (Int.add_emod _ _ _).symm

theorem finRange_nodup : ∀ k : Nat, (List.finRange k).Nodup
  | 0 => List.nodup_nil
  | k + 1 => by
    rw [List.finRange_succ, List.nodup_cons]
    refine ⟨?_, ?_⟩
    · intro hmem
      rcases List.mem_map.mp hmem with ⟨a, _, ha⟩
      exact Fin.succ_ne_zero a ha
    · have hih := finRange_nodup k
      have hmap : ∀ (l : List (Fin k)), l.Nodup → (l.map Fin.succ).Nodup := by
        intro l
        induction l with
        | nil => intro _; exact List.nodup_nil
        | cons a tl ih =>
          intro hnd
          rw [List.nodup_cons] at hnd
          rw [List.map_cons, List.nodup_cons]
          refine ⟨?_, ih hnd.2⟩
          intro hmem
          rcases List.mem_map.mp hmem with ⟨b, hb, hba⟩
          have heq : b = a := Fin.succ_inj.mp hba
          exact hnd.1 (heq ▸ hb)
      exact hmap (List.finRange k) hih

theorem intListSum_single_fin {k : Nat} (j : Fin k) (v : Int) :
    intListSum (fun i : Fin k => if i = j then v else 0) (List.finRange k) = v := by
  have haux : ∀ (l : List (Fin k)), l.Nodup →
      intListSum (fun i : Fin k => if i = j then v else 0) l = if j ∈ l then v else 0 := by
    intro l hnd
    induction l with
    | nil => simp [intListSum]
    | cons a tl ih =>
      have hnd' := List.nodup_cons.mp hnd
      simp only [intListSum, ih hnd'.2]
      by_cases haj : a = j
      · subst haj
        have hnot : a ∉ tl := hnd'.1
        have hmem : a ∈ a :: tl := List.Mem.head tl
        simp [hnot, hmem]
      · have hja : j ≠ a := Ne.symm haj
        have hiff : (j ∈ a :: tl) ↔ (j ∈ tl) := by
          constructor
          · intro h; cases h with
            | head => exact absurd rfl hja
            | tail _ ht => exact ht
          · intro ht; exact List.Mem.tail a ht
        by_cases htl : j ∈ tl
        · simp [haj, htl, hiff.mpr htl]
        · simp [haj, htl, mt hiff.mp htl]
  have h := haux (List.finRange k) (finRange_nodup k)
  simp [List.mem_finRange] at h
  exact h

/-- **EXACT LINEAR INDEPENDENCE OVER ℤ (HENCE ℚ AND ℝ) VIA MOD-`p` RIGHT-INVERSE CERTIFICATE:**
    If `R : Fin k → Fin D → Int` has a `k × k` submatrix (columns `cols`) with a right-inverse `W`
    modulo `p > 1`, then ANY integer vector `c : Fin k → Int` satisfying `∑_i c_i R(i, d) = 0`
    for all `d : Fin D` MUST be identically zero (`∀ j, c j = 0`)! -/
theorem mod_inv_implies_linear_indep {k D : Nat} (p : Int) (hp : 1 < p)
    (R : Fin k → Fin D → Int) (cols : Fin k → Fin D) (W : Fin k → Fin k → Int)
    (h_inv : ∀ i j : Fin k,
      (intListSum (fun c : Fin k => R i (cols c) * W c j) (List.finRange k)) % p =
      if i = j then 1 else 0) :
    ∀ c : Fin k → Int,
      (∀ d : Fin D, intListSum (fun i : Fin k => c i * R i d) (List.finRange k) = 0) →
      ∀ j : Fin k, c j = 0 := by
  -- Step 1: Any nullspace vector c satisfies p ∣ c j for all j
  have h_div : ∀ c : Fin k → Int,
      (∀ d : Fin D, intListSum (fun i : Fin k => c i * R i d) (List.finRange k) = 0) →
      ∀ j : Fin k, c j % p = 0 := by
    intro c hc j
    have hzero :
        intListSum (fun col : Fin k =>
          intListSum (fun i : Fin k => c i * R i (cols col)) (List.finRange k) * W col j) (List.finRange k) = 0 := by
      apply intListSum_zero_fn
      intro col _
      rw [hc (cols col), Int.zero_mul]
    have hrew :
        intListSum (fun col : Fin k =>
          intListSum (fun i : Fin k => c i * R i (cols col)) (List.finRange k) * W col j) (List.finRange k) =
        intListSum (fun i : Fin k =>
          c i * intListSum (fun col : Fin k => R i (cols col) * W col j) (List.finRange k)) (List.finRange k) := by
      calc intListSum (fun col : Fin k =>
              intListSum (fun i : Fin k => c i * R i (cols col)) (List.finRange k) * W col j) (List.finRange k)
          = intListSum (fun col : Fin k =>
              intListSum (fun i : Fin k => c i * R i (cols col) * W col j) (List.finRange k)) (List.finRange k) := by
            apply intListSum_congr; intro col _
            exact (intListSum_mul_right _ _ _).symm
        _ = intListSum (fun i : Fin k =>
              intListSum (fun col : Fin k => c i * (R i (cols col) * W col j)) (List.finRange k)) (List.finRange k) := by
            rw [intListSum_swap]
            apply intListSum_congr; intro i _
            apply intListSum_congr; intro col _
            exact Int.mul_assoc _ _ _
        _ = intListSum (fun i : Fin k =>
              c i * intListSum (fun col : Fin k => R i (cols col) * W col j) (List.finRange k)) (List.finRange k) := by
            apply intListSum_congr; intro i _
            exact intListSum_mul_left _ _ _
    rw [hrew] at hzero
    have hmod : (intListSum (fun i : Fin k =>
        c i * intListSum (fun col : Fin k => R i (cols col) * W col j) (List.finRange k)) (List.finRange k)) % p = 0 := by
      rw [hzero]; simp
    rw [intListSum_emod] at hmod
    have hstep :
        intListSum (fun i : Fin k =>
          (c i * intListSum (fun col : Fin k => R i (cols col) * W col j) (List.finRange k)) % p) (List.finRange k) =
        intListSum (fun i : Fin k => if i = j then c i % p else 0) (List.finRange k) := by
      apply intListSum_congr
      intro i _
      rw [Int.mul_emod, h_inv i j]
      by_cases hij : i = j
      · simp [hij, Int.mul_one]
      · simp [hij]
    rw [hstep] at hmod
    have hsing : intListSum (fun i : Fin k => if i = j then c i % p else 0) (List.finRange k) = c j % p := by
      have hcon : intListSum (fun i : Fin k => if i = j then c i % p else 0) (List.finRange k) =
                  intListSum (fun i : Fin k => if i = j then c j % p else 0) (List.finRange k) := by
        apply intListSum_congr
        intro i _
        by_cases hij : i = j
        · subst hij; simp
        · simp [hij]
      rw [hcon]
      exact intListSum_single_fin j (c j % p)
    rw [hsing, Int.emod_emod] at hmod
    exact hmod
  -- Step 2: Infinite descent on `natAbs (c j)`!
  have h_desc : ∀ (bound : Nat) (c : Fin k → Int),
      (∀ d : Fin D, intListSum (fun i : Fin k => c i * R i d) (List.finRange k) = 0) →
      (∀ j : Fin k, (c j).natAbs ≤ bound) →
      ∀ j : Fin k, c j = 0 := by
    intro bound
    induction bound using Nat.strongRecOn with
    | ind b ih =>
      intro c hc hle j
      by_cases hb0 : b = 0
      · subst hb0
        have := hle j
        omega
      · -- Divide every c i by p
        let c' : Fin k → Int := fun i => c i / p
        have hmul : ∀ i : Fin k, c i = p * c' i := by
          intro i
          have h0 := h_div c hc i
          have hdm := Int.mul_ediv_add_emod (c i) p
          rw [h0, Int.add_zero] at hdm
          exact hdm.symm
        have hc' : ∀ d : Fin D, intListSum (fun i : Fin k => c' i * R i d) (List.finRange k) = 0 := by
          intro d
          have h0 := hc d
          have hfac : intListSum (fun i : Fin k => c i * R i d) (List.finRange k) =
                      p * intListSum (fun i : Fin k => c' i * R i d) (List.finRange k) := by
            rw [← intListSum_mul_left]
            apply intListSum_congr
            intro i _
            rw [hmul i, Int.mul_assoc]
          rw [hfac] at h0
          have hpne : p ≠ 0 := by omega
          exact (Int.mul_eq_zero.mp h0).resolve_left hpne
        have hle' : ∀ i : Fin k, (c' i).natAbs ≤ b / 2 := by
          intro i
          have h1 := hmul i
          have h2 := hle i
          have hp2 : 2 ≤ p.natAbs := by omega
          have hnat : (c i).natAbs = p.natAbs * (c' i).natAbs := by
            rw [h1, Int.natAbs_mul]
          have hmul2 : 2 * (c' i).natAbs ≤ b := by
            exact Nat.le_trans (Nat.mul_le_mul_right _ hp2) (hnat ▸ h2)
          omega
        have hlt : b / 2 < b := by omega
        have hzero' := ih (b / 2) hlt c' hc' hle' j
        rw [hmul j, hzero', Int.mul_zero]
  intro c hc j
  let maxB : Nat := natListSum (fun i : Fin k => (c i).natAbs) (List.finRange k)
  have hle : ∀ i : Fin k, (c i).natAbs ≤ maxB := by
    intro i
    have haux : ∀ (l : List (Fin k)), i ∈ l → (c i).natAbs ≤ natListSum (fun a => (c a).natAbs) l := by
      intro l hm
      induction l with
      | nil => cases hm
      | cons a tl ihtl =>
        simp only [natListSum]
        cases hm with
        | head => omega
        | tail _ ht => have := ihtl ht; omega
    exact haux (List.finRange k) (List.mem_finRange i)
  exact h_desc maxB c hc hle j

/-! ### Exact S_{N+1} Boundary-Relabeling Symmetry & Small-Bulk Exact Min-Cut Certifier -/

/-- Complementing a cut preserves its undirected cut weight unconditionally (even without symmetry of `w`). -/
theorem cutWeight_xor_const {V : Type u} {W : Type v} [OrderedAddCommMonoid W]
    (verts : List V) (w : V → V → W) (U : V → Bool) (flip : Bool) :
    cutWeight verts w (fun v => U v != flip) = cutWeight verts w U := by
  unfold cutWeight
  apply listSum_congr
  intro e _
  dsimp only
  have hb : ((U e.1 != flip) != (U e.2 != flip)) = (U e.1 != U e.2) := by
    cases U e.1 <;> cases U e.2 <;> cases flip <;> rfl
  rw [hb]

/-- Full `(N+1)`-party indicator extending `S : Fin N → Bool` with `false` on purifier `Fin.last N`. -/
def fullInd {N : Nat} (S : Fin N → Bool) (i : Fin (N + 1)) : Bool :=
  if h : i.val < N then S ⟨i.val, h⟩ else false

/-- Image of subset `S : Fin N → Bool` under boundary relabeling `π` (with inverse `π_inv`),
    oriented so purifier `Fin.last N` stays `false`. -/
def permSubset {N : Nat} (π_inv : Fin (N + 1) → Fin (N + 1)) (S : Fin N → Bool) : Fin N → Bool :=
  let flip := fullInd S (π_inv (Fin.last N))
  fun p => fullInd S (π_inv p.castSucc) != flip

/-- Exact boundary-relabeling symmetry of `Admissible`:
    a cut `C` is admissible for `(bdry ∘ π, S)` iff `C != flip` is admissible for `(bdry, permSubset π_inv S)`. -/
theorem admissible_permute_iff {V : Type u} {N : Nat}
    (bdry : Fin (N + 1) → V)
    (π π_inv : Fin (N + 1) → Fin (N + 1))
    (h_left : ∀ i, π_inv (π i) = i)
    (h_right : ∀ j, π (π_inv j) = j)
    (S : Fin N → Bool) (C : V → Bool) :
    Admissible (fun i => bdry (π i)) S C ↔
    Admissible bdry (permSubset π_inv S) (fun v => C v != fullInd S (π_inv (Fin.last N))) := by
  have hfull_eq : ∀ (D : V → Bool) (b : Fin (N + 1) → V) (T : Fin N → Bool),
      Admissible b T D ↔ ∀ i : Fin (N + 1), D (b i) = fullInd T i := by
    intro D b T
    constructor
    · intro ⟨h1, h2⟩ i
      unfold fullInd
      by_cases hi : i.val < N
      · simp only [hi, ↓reduceDIte]
        have h := h1 ⟨i.val, hi⟩
        have heq : (⟨i.val, hi⟩ : Fin N).castSucc = i := Fin.ext rfl
        rw [heq] at h
        exact h
      · simp only [hi, ↓reduceDIte]
        have heq : i = Fin.last N := Fin.ext (by simp [Fin.val_last]; omega)
        rw [heq]
        exact h2
    · intro hall
      refine ⟨fun p => ?_, ?_⟩
      · have h := hall p.castSucc
        unfold fullInd at h
        simp only [Fin.val_castSucc, p.isLt, ↓reduceDIte] at h
        exact h
      · have h := hall (Fin.last N)
        unfold fullInd at h
        have hnot : ¬((Fin.last N).val < N) := by simp
        simp only [hnot, ↓reduceDIte] at h
        exact h
  rw [hfull_eq, hfull_eq]
  constructor
  · intro hall j
    have h1 := hall (π_inv j)
    rw [h_right j] at h1
    rw [h1]
    by_cases hj : j.val < N
    · unfold fullInd
      simp only [hj, ↓reduceDIte, permSubset]
      have heq : (⟨j.val, hj⟩ : Fin N).castSucc = j := Fin.ext rfl
      rw [heq]
      rfl
    · have heq : j = Fin.last N := Fin.ext (by simp [Fin.val_last]; omega)
      rw [heq]
      change (fullInd S (π_inv (Fin.last N)) != fullInd S (π_inv (Fin.last N))) =
             fullInd (permSubset π_inv S) (Fin.last N)
      have hlast : fullInd (permSubset π_inv S) (Fin.last N) = false := by
        unfold fullInd; simp
      rw [hlast]
      cases fullInd S (π_inv (Fin.last N)) <;> rfl
  · intro hall i
    have h1 := hall (π i)
    by_cases hpi : (π i).val < N
    · unfold fullInd at h1
      simp only [hpi, ↓reduceDIte, permSubset] at h1
      have heq : (⟨(π i).val, hpi⟩ : Fin N).castSucc = π i := Fin.ext rfl
      rw [heq, h_left i] at h1
      change (C (bdry (π i)) != fullInd S (π_inv (Fin.last N))) =
             (fullInd S i != fullInd S (π_inv (Fin.last N))) at h1
      cases hc : C (bdry (π i)) <;> cases hs : fullInd S i <;>
        cases hf : fullInd S (π_inv (Fin.last N)) <;> simp_all
    · have heq : π i = Fin.last N := Fin.ext (by simp [Fin.val_last]; omega)
      rw [heq] at h1
      have hlast : fullInd (permSubset π_inv S) (Fin.last N) = false := by
        unfold fullInd; simp
      rw [hlast] at h1
      have hi_eq : i = π_inv (Fin.last N) := by rw [← heq, h_left i]
      rw [heq, hi_eq]
      cases hc : C (bdry (Fin.last N)) <;> cases hf : fullInd S (π_inv (Fin.last N)) <;> simp_all

/-- **EXACT S_{N+1} PERMUTATION INVARIANCE OF `IsMinCut`:**
    Certifying `IsMinCut` ONCE for a base graph `(verts, w, bdry)` automatically certifies
    `IsMinCut` AND identical cut weight for EVERY `S_{N+1}` boundary relabeling `bdry ∘ π`! -/
theorem isMinCut_permute_bdry {V : Type u} {W : Type v} [OrderedAddCommMonoid W] {N : Nat}
    (verts : List V) (w : V → V → W) (bdry : Fin (N + 1) → V)
    (π π_inv : Fin (N + 1) → Fin (N + 1))
    (h_left : ∀ i, π_inv (π i) = i)
    (h_right : ∀ j, π (π_inv j) = j)
    (S : Fin N → Bool) (U : V → Bool)
    (hU : IsMinCut verts w bdry (permSubset π_inv S) U) :
    IsMinCut verts w (fun i => bdry (π i)) S (fun v => U v != fullInd S (π_inv (Fin.last N))) := by
  let flip := fullInd S (π_inv (Fin.last N))
  have h_inv_flip : ∀ b : Bool, ((b != flip) != flip) = b := by
    intro b; cases b <;> cases flip <;> rfl
  refine ⟨?_, ?_⟩
  · rw [admissible_permute_iff bdry π π_inv h_left h_right S]
    have hfun : (fun v => ((U v != flip) != flip)) = U := funext (fun v => h_inv_flip (U v))
    rw [hfun]
    exact hU.1
  · intro C hC
    have hC' : Admissible bdry (permSubset π_inv S) (fun v => C v != flip) :=
      (admissible_permute_iff bdry π π_inv h_left h_right S C).mp hC
    have hle := hU.2 (fun v => C v != flip) hC'
    rw [cutWeight_xor_const verts w U flip, ← cutWeight_xor_const verts w C flip]
    exact hle

/-- Canonical boundary embedding of `N + 1` parties into `Fin ((N + 1) + B)`. -/
def bdryPrefix (N B : Nat) (i : Fin (N + 1)) : Fin ((N + 1) + B) :=
  ⟨i.val, by omega⟩

/-- Construct the unique cut on `Fin ((N + 1) + B)` matching subset `S` on boundaries `0..N`
    and bitmask `b` on bulk vertices `(N + 1)..(N + B)`. -/
def mkBulkCut (N B : Nat) (S : Fin N → Bool) (b : Nat) (v : Fin ((N + 1) + B)) : Bool :=
  if h : v.val < N then S ⟨v.val, h⟩
  else if v.val = N then false
  else b.testBit (v.val - (N + 1))

theorem mkBulkCut_admissible (N B : Nat) (S : Fin N → Bool) (b : Nat) :
    Admissible (bdryPrefix N B) S (mkBulkCut N B S b) := by
  refine ⟨fun p => ?_, ?_⟩
  · unfold mkBulkCut bdryPrefix
    simp only [Fin.val_castSucc, p.isLt, ↓reduceDIte]
  · unfold mkBulkCut bdryPrefix
    simp only [Fin.val_last, Nat.lt_irrefl, ↓reduceDIte, ↓reduceIte]

/-- Every admissible cut on `Fin ((N + 1) + B)` equals `mkBulkCut N B S b` for some `b < 2^B`. -/
theorem exists_bulkMask_eq (N B : Nat) (S : Fin N → Bool) (C : Fin ((N + 1) + B) → Bool)
    (hC : Admissible (bdryPrefix N B) S C) :
    ∃ b < 2 ^ B, C = mkBulkCut N B S b := by
  let g : Fin B → Bool := fun j => C ⟨(N + 1) + j.val, by omega⟩
  let bv : BitVec B := packBits g
  refine ⟨bv.toNat, bv.isLt, funext fun v => ?_⟩
  unfold mkBulkCut
  by_cases h1 : v.val < N
  · simp only [h1, ↓reduceDIte]
    have h := hC.1 ⟨v.val, h1⟩
    have hEq : bdryPrefix N B (⟨v.val, h1⟩ : Fin N).castSucc = v := Fin.ext rfl
    rw [hEq] at h
    exact h
  · simp only [h1, ↓reduceDIte]
    by_cases h2 : v.val = N
    · simp only [h2, ↓reduceIte]
      have h := hC.2
      have hEq : bdryPrefix N B (Fin.last N) = v := Fin.ext (by simp [bdryPrefix, h2])
      rw [hEq] at h
      exact h
    · simp only [h2, ↓reduceIte]
      have hlt : v.val - (N + 1) < B := by omega
      have hbit : bv.toNat.testBit (v.val - (N + 1)) = bv.getLsbD (v.val - (N + 1)) := rfl
      rw [hbit]
      have hpack := getLsbD_packBits g ⟨v.val - (N + 1), hlt⟩
      change C v = (packBits g).getLsbD (v.val - (N + 1))
      rw [hpack]
      have hEq : (⟨(N + 1) + (v.val - (N + 1)), by omega⟩ : Fin ((N + 1) + B)) = v :=
        Fin.ext (by dsimp only; omega)
      simp only [g, hEq]

/-- **ZERO-`native_decide` SMALL-BULK EXACT MIN-CUT CERTIFIER:**
    If `cutWeight (mkBulkCut N B S bestB) ≤ cutWeight (mkBulkCut N B S b)` for all `b < 2^B`,
    then `mkBulkCut N B S bestB` is PROPOSITIONALLY `IsMinCut` over ALL cuts `C : Fin ((N+1)+B) → Bool`! -/
theorem small_bulk_isMinCut (N B : Nat) (w : Fin ((N + 1) + B) → Fin ((N + 1) + B) → Nat)
    (S : Fin N → Bool) (bestB : Nat)
    (h_min : (List.range (2 ^ B)).all
      (fun b => decide (cutWeight (List.finRange ((N + 1) + B)) w (mkBulkCut N B S bestB) ≤
                        cutWeight (List.finRange ((N + 1) + B)) w (mkBulkCut N B S b))) = true) :
    IsMinCut (List.finRange ((N + 1) + B)) w (bdryPrefix N B) S (mkBulkCut N B S bestB) := by
  refine ⟨mkBulkCut_admissible N B S bestB, fun C hC => ?_⟩
  rcases exists_bulkMask_eq N B S C hC with ⟨b, hb_lt, rfl⟩
  have hmem : b ∈ List.range (2 ^ B) := List.mem_range.mpr hb_lt
  have hall := List.all_eq_true.mp h_min b hmem
  show cutWeight (List.finRange ((N + 1) + B)) w (mkBulkCut N B S bestB) ≤
       cutWeight (List.finRange ((N + 1) + B)) w (mkBulkCut N B S b)
  exact of_decide_eq_true hall

/-! ### Fast Kernel-Native `Nat` Mod-`p` Right-Inverse Checker (Zero `native_decide`) -/

/-- Fast `Nat` sum over `Fin k` without allocating intermediate lists. -/
def natSumFin : {k : Nat} → (Fin k → Nat) → Nat
  | 0, _ => 0
  | _ + 1, f => f 0 + natSumFin (fun i => f i.succ)

theorem natListSum_map {α β : Type v} (g : α → β) (f : β → Nat) :
    ∀ (l : List α), natListSum f (l.map g) = natListSum (fun x => f (g x)) l
  | [] => rfl
  | a :: l => by simp only [List.map_cons, natListSum, natListSum_map g f l]

theorem natSumFin_eq_natListSum :
    ∀ {k : Nat} (f : Fin k → Nat),
      natSumFin f = natListSum f (List.finRange k)
  | 0, _ => rfl
  | k + 1, f => by
    rw [List.finRange_succ]
    simp only [natSumFin, natListSum, natListSum_map, natSumFin_eq_natListSum]

theorem intListSum_ofNat {α : Type v} (f : α → Nat) :
    ∀ (l : List α), intListSum (fun x => (f x : Int)) l = (natListSum f l : Int)
  | [] => rfl
  | a :: l => by
    simp only [intListSum, natListSum, intListSum_ofNat f l, Int.natCast_add]

/-- Check `∀ i < m, P i = true` via tight structural recursion on `Nat`. -/
def allFinAux (k : Nat) (P : Fin k → Bool) : (m : Nat) → m ≤ k → Bool
  | 0, _ => true
  | m + 1, h => P ⟨m, h⟩ && allFinAux k P m (Nat.le_of_succ_le h)

theorem allFinAux_sound (k : Nat) (P : Fin k → Bool) :
    ∀ (m : Nat) (h : m ≤ k), allFinAux k P m h = true → ∀ (i : Fin k), i.val < m → P i = true
  | 0, _, _, i, hi => absurd hi (Nat.not_lt_zero _)
  | m + 1, h, hall, i, hi => by
    simp only [allFinAux, Bool.and_eq_true] at hall
    by_cases htop : i.val = m
    · have heq : i = ⟨m, h⟩ := Fin.ext htop
      rw [heq]; exact hall.1
    · exact allFinAux_sound k P m (Nat.le_of_succ_le h) hall.2 i (by omega)

/-- Fast `Nat` right-inverse certificate checker: verifies `(R * W) % p = I_k` in pure kernel `Nat`! -/
def checkModInvNat {k D : Nat} (p : Nat)
    (R : Fin k → Fin D → Nat) (cols : Fin k → Fin D) (W : Fin k → Fin k → Nat) : Bool :=
  allFinAux k (fun i =>
    allFinAux k (fun j =>
      decide ((natSumFin (fun c => R i (cols c) * W c j)) % p =
              if i = j then 1 else 0)) k (Nat.le_refl k)) k (Nat.le_refl k)

/-- **FAST KERNEL-NATIVE LINEAR INDEPENDENCE OVER ℤ (HENCE ℚ AND ℝ) FOR `Nat` MATRICES:**
    Single `rfl` check `checkModInvNat p R cols W = true` proves full rank `k` over `ℤ`/`ℚ`/`ℝ`! -/
theorem mod_inv_nat_implies_linear_indep {k D : Nat} (p : Nat) (hp : 1 < p)
    (R : Fin k → Fin D → Nat) (cols : Fin k → Fin D) (W : Fin k → Fin k → Nat)
    (h_chk : checkModInvNat p R cols W = true) :
    ∀ c : Fin k → Int,
      (∀ d : Fin D, intListSum (fun i : Fin k => c i * (R i d : Int)) (List.finRange k) = 0) →
      ∀ j : Fin k, c j = 0 := by
  have hpInt : (1 : Int) < (p : Int) := by omega
  apply mod_inv_implies_linear_indep (p : Int) hpInt (fun i d => (R i d : Int)) cols (fun a b => (W a b : Int))
  intro i j
  have hi := allFinAux_sound k _ k (Nat.le_refl k) h_chk i i.isLt
  have hij := allFinAux_sound k _ k (Nat.le_refl k) hi j j.isLt
  have hnat : (natSumFin (fun c => R i (cols c) * W c j)) % p =
              if i = j then 1 else 0 := of_decide_eq_true hij
  have hsum_eq :
      intListSum (fun c : Fin k => (R i (cols c) : Int) * (W c j : Int)) (List.finRange k) =
      ((natSumFin (fun c => R i (cols c) * W c j) : Nat) : Int) := by
    rw [natSumFin_eq_natListSum]
    rw [← intListSum_ofNat]
    apply intListSum_congr
    intro c _
    exact (Int.natCast_mul _ _).symm
  rw [hsum_eq, ← Int.natCast_emod, hnat]
  by_cases h : i = j <;> simp [h]

/-- Closure-free tail-flat `Nat` sum over `0..n-1` (`n ≤ k`): zero nested lambda overhead in kernel! -/
def natSumUp (k : Nat) (f : Fin k → Nat) : (n : Nat) → n ≤ k → Nat
  | 0, _ => 0
  | n + 1, h => natSumUp k f n (Nat.le_of_succ_le h) + f ⟨n, h⟩

theorem natListSum_append {α : Type v} (f : α → Nat) :
    ∀ (l1 l2 : List α), natListSum f (l1 ++ l2) = natListSum f l1 + natListSum f l2
  | [], _ => by simp [natListSum]
  | a :: l1, l2 => by
    simp only [List.cons_append, natListSum, natListSum_append f l1 l2, Nat.add_assoc]

theorem finRange_eq_castSucc_append_last (m : Nat) :
    List.finRange (m + 1) = (List.finRange m).map Fin.castSucc ++ [Fin.last m] := by
  apply List.ext_getElem
  · simp
  · intro i h1 h2
    simp only [List.getElem_finRange]
    by_cases him : i < m
    · rw [List.getElem_append_left (by simp [him])]
      simp [Fin.castSucc]
    · have hieq : i = m := by simp at h1; omega
      subst hieq
      rw [List.getElem_append_right (by simp)]
      simp [Fin.last]

theorem natSumUp_eq_natListSum (k : Nat) (f : Fin k → Nat) :
    ∀ (n : Nat) (h : n ≤ k),
      natSumUp k f n h =
      natListSum (fun i : Fin n => f ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩) (List.finRange n)
  | 0, _ => rfl
  | n + 1, h => by
    rw [finRange_eq_castSucc_append_last n, natListSum_append]
    simp only [natSumUp, natListSum, Nat.add_zero]
    rw [natSumUp_eq_natListSum k f n (Nat.le_of_succ_le h), natListSum_map]
    congr 1

/-- Row-wise `Nat` right-inverse checker for row `i : Fin k` (closure-free, kernel-native!). -/
def checkModInvRowNat {k D : Nat} (p : Nat)
    (R : Fin k → Fin D → Nat) (cols : Fin k → Fin D) (W : Fin k → Fin k → Nat) (i : Fin k) : Bool :=
  allFinAux k (fun j =>
    decide ((natSumUp k (fun c => R i (cols c) * W c j) k (Nat.le_refl k)) % p =
            if i = j then 1 else 0)) k (Nat.le_refl k)

/-- **ROW-WISE KERNEL-NATIVE LINEAR INDEPENDENCE OVER ℤ (HENCE ℚ AND ℝ) FOR `Nat` MATRICES:**
    Proving `checkModInvRowNat p R cols W i = true` per row `i : Fin k` by `rfl` avoids deep recursion
    and proves full rank `k` over `ℤ`/`ℚ`/`ℝ` in seconds with ZERO `native_decide`! -/
theorem mod_inv_nat_rows_implies_linear_indep {k D : Nat} (p : Nat) (hp : 1 < p)
    (R : Fin k → Fin D → Nat) (cols : Fin k → Fin D) (W : Fin k → Fin k → Nat)
    (h_rows : ∀ i : Fin k, checkModInvRowNat p R cols W i = true) :
    ∀ c : Fin k → Int,
      (∀ d : Fin D, intListSum (fun i : Fin k => c i * (R i d : Int)) (List.finRange k) = 0) →
      ∀ j : Fin k, c j = 0 := by
  have hpInt : (1 : Int) < (p : Int) := by omega
  apply mod_inv_implies_linear_indep (p : Int) hpInt (fun i d => (R i d : Int)) cols (fun a b => (W a b : Int))
  intro i j
  have hij := allFinAux_sound k _ k (Nat.le_refl k) (h_rows i) j j.isLt
  have hnat : (natSumUp k (fun c => R i (cols c) * W c j) k (Nat.le_refl k)) % p =
              if i = j then 1 else 0 := of_decide_eq_true hij
  have hsum_eq :
      intListSum (fun c : Fin k => (R i (cols c) : Int) * (W c j : Int)) (List.finRange k) =
      ((natSumUp k (fun c => R i (cols c) * W c j) k (Nat.le_refl k) : Nat) : Int) := by
    rw [natSumUp_eq_natListSum k _ k (Nat.le_refl k)]
    rw [← intListSum_ofNat]
    apply intListSum_congr
    intro c _
    exact (Int.natCast_mul _ _).symm
  rw [hsum_eq, ← Int.natCast_emod, hnat]
  by_cases h : i = j <;> simp [h]

/-! ### Ultra-Fast Depth-6 `BTree.dot` Linear Independence Certifier (Recursion Depth ≤ 12!) -/

/-- Exact dot product of two depth-`d` `BTree`s in recursion depth `d` (6 for 64 elements!). -/
def BTree.dot : {d : Nat} → BTree d → BTree d → Nat
  | 0, .leaf a, .leaf b => a * b
  | _ + 1, .node l1 r1, .node l2 r2 => BTree.dot l1 l2 + BTree.dot r1 r2

theorem finRange_add (a b : Nat) :
    List.finRange (a + b) =
    (List.finRange a).map (fun x => ⟨x.val, by omega⟩) ++
    (List.finRange b).map (fun x => ⟨a + x.val, by omega⟩) := by
  apply List.ext_getElem
  · simp
  · intro i h1 h2
    simp only [List.getElem_finRange]
    by_cases hia : i < a
    · rw [List.getElem_append_left (by simp [hia])]
      simp
    · rw [List.getElem_append_right (by simp; omega)]
      simp only [List.getElem_map, List.getElem_finRange, List.length_map, List.length_finRange]
      apply Fin.ext
      simp only [Fin.val_cast]
      omega

theorem bitvec_ofNat_succ_low {d x : Nat} (hx : x < 2 ^ d) :
    (BitVec.ofNat (d + 1) x).getLsbD d = false ∧
    (BitVec.ofNat (d + 1) x).truncate d = BitVec.ofNat d x := by
  constructor
  · rw [BitVec.getLsbD_ofNat]
    have hlt : d < d + 1 := Nat.lt_succ_self d
    simp only [hlt, decide_true, Bool.true_and]
    rw [Nat.testBit, Nat.shiftRight_eq_div_pow, Nat.div_eq_of_lt hx]
    rfl
  · apply BitVec.eq_of_getLsbD_eq
    intro j hj
    simp only [BitVec.truncate, BitVec.getLsbD_setWidth, hj, decide_true, Bool.true_and,
               BitVec.getLsbD_ofNat, Nat.lt_trans hj (Nat.lt_succ_self d)]

theorem bitvec_ofNat_succ_high {d x : Nat} (hx : x < 2 ^ d) :
    (BitVec.ofNat (d + 1) (2 ^ d + x)).getLsbD d = true ∧
    (BitVec.ofNat (d + 1) (2 ^ d + x)).truncate d = BitVec.ofNat d x := by
  constructor
  · rw [BitVec.getLsbD_ofNat]
    have hlt : d < d + 1 := Nat.lt_succ_self d
    simp only [hlt, decide_true, Bool.true_and]
    rw [Nat.testBit, Nat.shiftRight_eq_div_pow]
    have hdiv : (2 ^ d + x) / 2 ^ d = 1 := by
      have hpos : 0 < 2 ^ d := Nat.two_pow_pos d
      rw [Nat.add_comm, Nat.add_div_right _ hpos, Nat.div_eq_of_lt hx]
    rw [hdiv]
    rfl
  · apply BitVec.eq_of_getLsbD_eq
    intro j hj
    simp only [BitVec.truncate, BitVec.getLsbD_setWidth, hj, decide_true, Bool.true_and,
               BitVec.getLsbD_ofNat, Nat.lt_trans hj (Nat.lt_succ_self d)]
    have hmod : (2 ^ d + x) % 2 ^ d = x := by
      rw [Nat.add_comm, Nat.add_mod_right, Nat.mod_eq_of_lt hx]
    have h1 := Nat.testBit_mod_two_pow (2 ^ d + x) d j
    rw [hmod] at h1
    simp only [hj, decide_true, Bool.true_and] at h1
    exact h1.symm

theorem BTree.dot_eq_natListSum :
    ∀ {d : Nat} (t1 t2 : BTree d),
      BTree.dot t1 t2 =
      natListSum (fun x : Fin (2 ^ d) => t1.get (BitVec.ofNat d x.val) * t2.get (BitVec.ofNat d x.val))
                 (List.finRange (2 ^ d))
  | 0, .leaf a, .leaf b => by
    simp [BTree.dot, BTree.get, natListSum, List.finRange]
  | d + 1, .node l1 r1, .node l2 r2 => by
    have hpow : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by
      rw [Nat.pow_succ, Nat.mul_two]
    have hsplit :
        natListSum (fun x : Fin (2 ^ (d + 1)) =>
          (BTree.node l1 r1).get (BitVec.ofNat (d + 1) x.val) *
          (BTree.node l2 r2).get (BitVec.ofNat (d + 1) x.val)) (List.finRange (2 ^ (d + 1))) =
        natListSum (fun x : Fin (2 ^ d) =>
          (BTree.node l1 r1).get (BitVec.ofNat (d + 1) x.val) *
          (BTree.node l2 r2).get (BitVec.ofNat (d + 1) x.val)) (List.finRange (2 ^ d)) +
        natListSum (fun x : Fin (2 ^ d) =>
          (BTree.node l1 r1).get (BitVec.ofNat (d + 1) (2 ^ d + x.val)) *
          (BTree.node l2 r2).get (BitVec.ofNat (d + 1) (2 ^ d + x.val))) (List.finRange (2 ^ d)) := by
      have hcast : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
          natListSum g (List.finRange n) =
          natListSum (fun x : Fin m => g ⟨x.val, hnm ▸ x.isLt⟩) (List.finRange m) := by
        intro n m hnm g; subst hnm; rfl
      rw [hcast (2 ^ (d + 1)) (2 ^ d + 2 ^ d) hpow, finRange_add, natListSum_append,
          natListSum_map, natListSum_map]
    rw [hsplit, BTree.dot, BTree.dot_eq_natListSum l1 l2, BTree.dot_eq_natListSum r1 r2]
    congr 1
    · apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
      funext x
      have hl := bitvec_ofNat_succ_low x.isLt
      simp only [BTree.get, hl.1, hl.2, Bool.false_eq_true, ↓reduceIte]
    · apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
      funext x
      have hh := bitvec_ofNat_succ_high x.isLt
      simp only [BTree.get, hh.1, hh.2, ↓reduceIte]

/-- Check row `i` against all 62 columns `W_col j` using depth-6 `BTree.dot` (ZERO deep recursion!). -/
def checkBTreeInvRow (p : Nat) (R_sub : BTree 6) (W_col : Fin 62 → BTree 6) (i : Fin 62) : Bool :=
  allFinAux 62 (fun j =>
    decide (BTree.dot R_sub (W_col j) % p = if i = j then 1 else 0)) 62 (Nat.le_refl 62)

/-- **ULTRA-FAST DEPTH-6 `BTree.dot` LINEAR INDEPENDENCE THEOREM (`k = 62`, `D = 63`):**
    Proves exact linear independence over `ℤ` (hence `ℚ` and `ℝ`) in `< 1s` with ZERO `native_decide`! -/
theorem mod_inv_btree62_implies_linear_indep (p : Nat) (hp : 1 < p)
    (R : Fin 62 → Fin 63 → Nat) (cols : Fin 62 → Fin 63)
    (R_sub : Fin 62 → BTree 6) (W_col : Fin 62 → BTree 6)
    (h_match : ∀ i : Fin 62,
      allFinAux 62 (fun c => decide ((R_sub i).get (BitVec.ofNat 6 c.val) = R i (cols c))) 62 (Nat.le_refl 62) = true ∧
      (R_sub i).get (BitVec.ofNat 6 62) = 0 ∧
      (R_sub i).get (BitVec.ofNat 6 63) = 0)
    (h_inv : ∀ i : Fin 62, checkBTreeInvRow p (R_sub i) W_col i = true) :
    ∀ c : Fin 62 → Int,
      (∀ d : Fin 63, intListSum (fun i : Fin 62 => c i * (R i d : Int)) (List.finRange 62) = 0) →
      ∀ j : Fin 62, c j = 0 := by
  have hpInt : (1 : Int) < (p : Int) := by omega
  let W : Fin 62 → Fin 62 → Int := fun c j => ((W_col j).get (BitVec.ofNat 6 c.val) : Int)
  apply mod_inv_implies_linear_indep (p : Int) hpInt (fun i d => (R i d : Int)) cols W
  intro i j
  have hij := allFinAux_sound 62 _ 62 (Nat.le_refl 62) (h_inv i) j j.isLt
  have hdot_mod : BTree.dot (R_sub i) (W_col j) % p = if i = j then 1 else 0 := of_decide_eq_true hij
  have hm := h_match i
  have hdot_eq :
      BTree.dot (R_sub i) (W_col j) =
      natListSum (fun c : Fin 62 => R i (cols c) * (W_col j).get (BitVec.ofNat 6 c.val)) (List.finRange 62) := by
    rw [BTree.dot_eq_natListSum (R_sub i) (W_col j)]
    have h64 : 2 ^ 6 = 62 + 2 := rfl
    have hcast :
        natListSum (fun x : Fin (2 ^ 6) => (R_sub i).get (BitVec.ofNat 6 x.val) * (W_col j).get (BitVec.ofNat 6 x.val)) (List.finRange (2 ^ 6)) =
        natListSum (fun x : Fin (62 + 2) => (R_sub i).get (BitVec.ofNat 6 x.val) * (W_col j).get (BitVec.ofNat 6 x.val)) (List.finRange (62 + 2)) := rfl
    rw [hcast, finRange_add 62 2, natListSum_append, natListSum_map, natListSum_map]
    have htail :
        natListSum (fun x : Fin 2 => (R_sub i).get (BitVec.ofNat 6 (62 + x.val)) * (W_col j).get (BitVec.ofNat 6 (62 + x.val))) (List.finRange 2) = 0 := by
      simp only [List.finRange, List.ofFn]
      change (R_sub i).get (BitVec.ofNat 6 62) * (W_col j).get (BitVec.ofNat 6 62) +
             ((R_sub i).get (BitVec.ofNat 6 63) * (W_col j).get (BitVec.ofNat 6 63) + 0) = 0
      rw [hm.2.1, hm.2.2]
      simp
    rw [htail, Nat.add_zero]
    apply congrArg (fun fn => natListSum fn (List.finRange 62))
    funext c
    have hc := of_decide_eq_true (allFinAux_sound 62 _ 62 (Nat.le_refl 62) hm.1 c c.isLt)
    rw [hc]
  have hsum_eq :
      intListSum (fun c : Fin 62 => (R i (cols c) : Int) * W c j) (List.finRange 62) =
      ((BTree.dot (R_sub i) (W_col j) : Nat) : Int) := by
    rw [hdot_eq, ← intListSum_ofNat]
    apply intListSum_congr
    intro c _
    exact (Int.natCast_mul _ _).symm
  rw [hsum_eq, ← Int.natCast_emod, hdot_mod]
  by_cases h : i = j <;> simp [h]
/-- Depth-`d` balanced binary tree quantifier over `[lo, lo + 2^d)`: recursion depth is `O(d)` instead of `2^d`! -/
def allPow2 : Nat → Nat → (Nat → Bool) → Bool
  | 0, lo, P => P lo
  | d + 1, lo, P => allPow2 d lo P && allPow2 d (lo + 2 ^ d) P

theorem allPow2_sound : ∀ (d lo : Nat) (P : Nat → Bool),
    allPow2 d lo P = true → ∀ k, k < 2 ^ d → P (lo + k) = true
  | 0, lo, P, h, k, hk => by
    have hk0 : k = 0 := by omega
    subst hk0; simpa [allPow2] using h
  | d + 1, lo, P, h, k, hk => by
    simp only [allPow2, Bool.and_eq_true] at h
    by_cases hlt : k < 2 ^ d
    · exact allPow2_sound d lo P h.1 k hlt
    · have hk' : k - 2 ^ d < 2 ^ d := by
        have h2 : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
        omega
      have hres := allPow2_sound d (lo + 2 ^ d) P h.2 (k - 2 ^ d) hk'
      have heq : lo + 2 ^ d + (k - 2 ^ d) = lo + k := by omega
      rwa [heq] at hres

def allFin126 (P : Fin 126 → Bool) : Bool :=
  allPow2 7 0 (fun i => if hi : i < 126 then P ⟨i, hi⟩ else true)

theorem allFin126_sound (P : Fin 126 → Bool) (h : allFin126 P = true) : ∀ s : Fin 126, P s = true := by
  intro s
  have h1 := allPow2_sound 7 0 (fun i => if hi : i < 126 then P ⟨i, hi⟩ else true) h s.val (by omega)
  simp only [Nat.zero_add, s.isLt, ↓reduceDIte] at h1
  exact h1

def allFin127 (P : Fin 127 → Bool) : Bool :=
  allPow2 7 0 (fun i => if hi : i < 127 then P ⟨i, hi⟩ else true)

theorem allFin127_sound (P : Fin 127 → Bool) (h : allFin127 P = true) : ∀ s : Fin 127, P s = true := by
  intro s
  have h1 := allPow2_sound 7 0 (fun i => if hi : i < 127 then P ⟨i, hi⟩ else true) h s.val (by omega)
  simp only [Nat.zero_add, s.isLt, ↓reduceDIte] at h1
  exact h1

/-- Check row `i` against all 126 columns `W_col j` using depth-7 `allFin126` + depth-7 `BTree.dot` (ZERO deep recursion!). -/
def checkBTreeInvRow126 (p : Nat) (R_sub : BTree 7) (W_col : Fin 126 → BTree 7) (i : Fin 126) : Bool :=
  allFin126 (fun j =>
    decide (BTree.dot R_sub (W_col j) % p = if i = j then 1 else 0))

/-- **ULTRA-FAST DEPTH-7 `BTree.dot` LINEAR INDEPENDENCE THEOREM (`k = 126`, `D = 127`, `N = 7` HEC):**
    Proves exact linear independence over `ℤ` (hence `ℚ` and `ℝ`) of 126 realized 8-party graphs! -/
theorem mod_inv_btree126_implies_linear_indep (p : Nat) (hp : 1 < p)
    (R : Fin 126 → Fin 127 → Nat) (cols : Fin 126 → Fin 127)
    (R_sub : Fin 126 → BTree 7) (W_col : Fin 126 → BTree 7)
    (h_match : ∀ i : Fin 126,
      allFin126 (fun c => decide ((R_sub i).get (BitVec.ofNat 7 c.val) = R i (cols c))) = true ∧
      (R_sub i).get (BitVec.ofNat 7 126) = 0 ∧
      (R_sub i).get (BitVec.ofNat 7 127) = 0)
    (h_inv : ∀ i : Fin 126, checkBTreeInvRow126 p (R_sub i) W_col i = true) :
    ∀ c : Fin 126 → Int,
      (∀ d : Fin 127, intListSum (fun i : Fin 126 => c i * (R i d : Int)) (List.finRange 126) = 0) →
      ∀ j : Fin 126, c j = 0 := by
  have hpInt : (1 : Int) < (p : Int) := by omega
  let W : Fin 126 → Fin 126 → Int := fun c j => ((W_col j).get (BitVec.ofNat 7 c.val) : Int)
  apply mod_inv_implies_linear_indep (p : Int) hpInt (fun i d => (R i d : Int)) cols W
  intro i j
  have hij := allFin126_sound _ (h_inv i) j
  have hdot_mod : BTree.dot (R_sub i) (W_col j) % p = if i = j then 1 else 0 := of_decide_eq_true hij
  have hm := h_match i
  have hdot_eq :
      BTree.dot (R_sub i) (W_col j) =
      natListSum (fun c : Fin 126 => R i (cols c) * (W_col j).get (BitVec.ofNat 7 c.val)) (List.finRange 126) := by
    rw [BTree.dot_eq_natListSum (R_sub i) (W_col j)]
    have hcast :
        natListSum (fun x : Fin (2 ^ 7) => (R_sub i).get (BitVec.ofNat 7 x.val) * (W_col j).get (BitVec.ofNat 7 x.val)) (List.finRange (2 ^ 7)) =
        natListSum (fun x : Fin (126 + 2) => (R_sub i).get (BitVec.ofNat 7 x.val) * (W_col j).get (BitVec.ofNat 7 x.val)) (List.finRange (126 + 2)) := rfl
    rw [hcast, finRange_add 126 2, natListSum_append, natListSum_map, natListSum_map]
    have htail :
        natListSum (fun x : Fin 2 => (R_sub i).get (BitVec.ofNat 7 (126 + x.val)) * (W_col j).get (BitVec.ofNat 7 (126 + x.val))) (List.finRange 2) = 0 := by
      simp only [List.finRange, List.ofFn]
      change (R_sub i).get (BitVec.ofNat 7 126) * (W_col j).get (BitVec.ofNat 7 126) +
             ((R_sub i).get (BitVec.ofNat 7 127) * (W_col j).get (BitVec.ofNat 7 127) + 0) = 0
      rw [hm.2.1, hm.2.2]
      simp
    rw [htail, Nat.add_zero]
    apply congrArg (fun fn => natListSum fn (List.finRange 126))
    funext c
    have hc := of_decide_eq_true (allFin126_sound _ hm.1 c)
    rw [hc]
  have hsum_eq :
      intListSum (fun c : Fin 126 => (R i (cols c) : Int) * W c j) (List.finRange 126) =
      ((BTree.dot (R_sub i) (W_col j) : Nat) : Int) := by
    rw [hdot_eq, ← intListSum_ofNat]
    apply intListSum_congr
    intro c _
    exact (Int.natCast_mul _ _).symm
  rw [hsum_eq, ← Int.natCast_emod, hdot_mod]
  by_cases h : i = j <;> simp [h]

/-! ### Ultra-Fast Base-1024 Kronecker GMP Linear Independence (`k = 126`, `D = 127`, `p = 3`) -/

/-- Repeated squaring `1024 ^ (2 ^ d)` for O(7)-depth base-1024 packing verification. -/
def pow1024Pow2 : Nat → Nat
  | 0 => 1024
  | d + 1 => let p := pow1024Pow2 d; p * p

theorem pow1024Pow2_eq : ∀ d : Nat, pow1024Pow2 d = 1024 ^ (2 ^ d)
  | 0 => rfl
  | d + 1 => by
    simp only [pow1024Pow2, pow1024Pow2_eq d]
    rw [← Nat.pow_add, Nat.pow_succ, Nat.mul_two]

/-- Depth-`d` binary check that `x = ∑_{k < 2^d} f (off + k) * 1024^k` with every `f (off + k) < 1024`. -/
def checkPackPow2 : (d : Nat) → Nat → Nat → (Nat → Nat) → Bool
  | 0, x, off, f => decide (x = f off) && decide (x < 1024)
  | d + 1, x, off, f =>
    let B := pow1024Pow2 d
    checkPackPow2 d (x % B) off f && checkPackPow2 d (x / B) (off + 2 ^ d) f

theorem natListSum_mul_const_right {α : Type v} (f : α → Nat) (c : Nat) :
    ∀ (l : List α), natListSum (fun x => f x * c) l = natListSum f l * c
  | [] => by simp [natListSum]
  | a :: l => by
    simp only [natListSum, natListSum_mul_const_right f c l, Nat.add_mul]

theorem natListSum_mul_const_left {α : Type v} (c : Nat) (f : α → Nat) :
    ∀ (l : List α), natListSum (fun x => c * f x) l = c * natListSum f l
  | [] => by simp [natListSum]
  | a :: l => by
    simp only [natListSum, natListSum_mul_const_left c f l, Nat.mul_add]

theorem natListSum_le_const {α : Type v} (f : α → Nat) (M : Nat) :
    ∀ (l : List α), (∀ x ∈ l, f x ≤ M) → natListSum f l ≤ l.length * M
  | [], _ => by simp [natListSum]
  | a :: l, h => by
    simp only [natListSum, List.length_cons]
    have h1 : f a ≤ M := h a (List.Mem.head l)
    have h2 : natListSum f l ≤ l.length * M := natListSum_le_const f M l (fun x hx => h x (List.Mem.tail a hx))
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem natListSum_le_natListSum {α : Type v} (f g : α → Nat) :
    ∀ (l : List α), (∀ x ∈ l, f x ≤ g x) → natListSum f l ≤ natListSum g l
  | [], _ => Nat.le_refl 0
  | a :: l, h => by
    simp only [natListSum]
    exact Nat.add_le_add (h a (List.Mem.head l))
      (natListSum_le_natListSum f g l (fun x hx => h x (List.Mem.tail a hx)))

theorem natListSum_zero_fn {α : Type v} (f : α → Nat) :
    ∀ (l : List α), (∀ x ∈ l, f x = 0) → natListSum f l = 0
  | [], _ => rfl
  | a :: l, h => by
    simp only [natListSum, h a (List.Mem.head l), natListSum_zero_fn f l (fun x hx => h x (List.Mem.tail a hx))]

theorem natListSum_single_fin {n : Nat} (i0 : Fin n) (v : Nat) :
    natListSum (fun i : Fin n => if i = i0 then v else 0) (List.finRange n) = v := by
  have h := intListSum_single_fin i0 (v : Int)
  have h1 : intListSum (fun i : Fin n => if i = i0 then (v : Int) else 0) (List.finRange n) =
            ((natListSum (fun i : Fin n => if i = i0 then v else 0) (List.finRange n) : Nat) : Int) := by
    rw [← intListSum_ofNat]
    apply intListSum_congr; intro i _
    by_cases he : i = i0 <;> simp [he]
  rw [h1] at h
  exact Int.ofNat.inj h

theorem finRange_one : List.finRange 1 = [⟨0, by omega⟩] := rfl

theorem checkPackPow2_sound : ∀ (d x off : Nat) (f : Nat → Nat),
    checkPackPow2 d x off f = true →
    x = natListSum (fun k : Fin (2 ^ d) => f (off + k.val) * 1024 ^ k.val) (List.finRange (2 ^ d))
  | 0, x, off, f, h => by
    simp only [checkPackPow2, Bool.and_eq_true] at h
    have hx := of_decide_eq_true h.1
    change x = natListSum (fun k : Fin 1 => f (off + k.val) * 1024 ^ k.val) (List.finRange 1)
    rw [finRange_one]
    simp only [natListSum, Nat.add_zero, Nat.pow_zero, Nat.mul_one]
    exact hx
  | d + 1, x, off, f, h => by
    simp only [checkPackPow2, Bool.and_eq_true] at h
    have hL := checkPackPow2_sound d (x % pow1024Pow2 d) off f h.1
    have hR := checkPackPow2_sound d (x / pow1024Pow2 d) (off + 2 ^ d) f h.2
    have hdiv : x = x % pow1024Pow2 d + (x / pow1024Pow2 d) * pow1024Pow2 d := by
      have := Nat.div_add_mod x (pow1024Pow2 d)
      rw [Nat.mul_comm] at this
      omega
    rw [hdiv, hL, hR, pow1024Pow2_eq d]
    have hpow : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
    have hcast : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
        natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
      intro n m hnm g; subst hnm; rfl
    rw [hcast (2 ^ (d + 1)) (2 ^ d + 2 ^ d) hpow, finRange_add, natListSum_append, natListSum_map, natListSum_map]
    congr 1
    rw [← natListSum_mul_const_right]
    apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
    funext k
    simp only [Nat.add_assoc, Nat.mul_assoc, ← Nat.pow_add, Nat.add_comm k.val (2 ^ d)]

/-- Depth-`d` binary check that `x` is a base-1024 polynomial of length `< 2^d` with every digit `< 3`
    (and digits `≥ 126` equal to `0`). -/
def checkPackLt3 : (d : Nat) → Nat → Nat → Bool
  | 0, x, pos => if pos < 126 then decide (x < 3) else decide (x = 0)
  | d + 1, x, pos =>
    let B := pow1024Pow2 d
    checkPackLt3 d (x % B) pos && checkPackLt3 d (x / B) (pos + 2 ^ d)

theorem checkPackLt3_sound : ∀ (d x pos : Nat),
    checkPackLt3 d x pos = true →
    (∀ k, k < 2 ^ d →
      let dig := (x / 1024 ^ k) % 1024
      if pos + k < 126 then dig < 3 else dig = 0) ∧
    x = natListSum (fun k : Fin (2 ^ d) => ((x / 1024 ^ k.val) % 1024) * 1024 ^ k.val) (List.finRange (2 ^ d))
  | 0, x, pos, h => by
    simp only [checkPackLt3] at h
    have hxlt : x < 1024 := by
      by_cases hp : pos < 126
      · simp only [hp, ↓reduceIte] at h; have := of_decide_eq_true h; omega
      · simp only [hp, ↓reduceIte] at h; have := of_decide_eq_true h; omega
    constructor
    · intro k hk
      have hk0 : k = 0 := by omega
      subst hk0
      simp only [Nat.pow_zero, Nat.div_one, Nat.mod_eq_of_lt hxlt, Nat.add_zero]
      by_cases hp : pos < 126
      · simp only [hp, ↓reduceIte] at h ⊢; exact of_decide_eq_true h
      · simp only [hp, ↓reduceIte] at h ⊢; exact of_decide_eq_true h
    · change x = natListSum (fun k : Fin 1 => ((x / 1024 ^ k.val) % 1024) * 1024 ^ k.val) (List.finRange 1)
      rw [finRange_one]
      simp only [natListSum, Nat.pow_zero, Nat.div_one, Nat.mod_eq_of_lt hxlt, Nat.mul_one, Nat.add_zero]
  | d + 1, x, pos, h => by
    simp only [checkPackLt3, Bool.and_eq_true] at h
    have hL := checkPackLt3_sound d (x % pow1024Pow2 d) pos h.1
    have hR := checkPackLt3_sound d (x / pow1024Pow2 d) (pos + 2 ^ d) h.2
    have hB : pow1024Pow2 d = 1024 ^ (2 ^ d) := pow1024Pow2_eq d
    have hdigL : ∀ k < 2 ^ d, ((x % pow1024Pow2 d) / 1024 ^ k) % 1024 = (x / 1024 ^ k) % 1024 := by
      intro k hk
      rw [hB]
      have hsplit : 2 ^ d = k + 1 + (2 ^ d - k - 1) := by omega
      have hpow : 1024 ^ (2 ^ d) = 1024 ^ k * (1024 * 1024 ^ (2 ^ d - k - 1)) := by
        conv => lhs; rw [hsplit, Nat.pow_add, Nat.pow_add, Nat.pow_one]
        rw [Nat.mul_assoc]
      have hdiv_mod : (x % (1024 ^ k * (1024 * 1024 ^ (2 ^ d - k - 1)))) / 1024 ^ k =
                      (x / 1024 ^ k) % (1024 * 1024 ^ (2 ^ d - k - 1)) := by
        rw [Nat.mod_mul_right_div_self]
      rw [hpow, hdiv_mod, Nat.mod_mul_right_mod]
    have hdigR : ∀ k < 2 ^ d, ((x / pow1024Pow2 d) / 1024 ^ k) % 1024 = (x / 1024 ^ (2 ^ d + k)) % 1024 := by
      intro k _
      rw [hB, Nat.div_div_eq_div_mul, ← Nat.pow_add]
    constructor
    · intro k hk
      by_cases hlt : k < 2 ^ d
      · have := hL.1 k hlt
        rwa [hdigL k hlt] at this
      · have hk' : k - 2 ^ d < 2 ^ d := by
          have : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
          omega
        have := hR.1 (k - 2 ^ d) hk'
        rw [hdigR (k - 2 ^ d) hk'] at this
        have heq1 : 2 ^ d + (k - 2 ^ d) = k := by omega
        have heq2 : pos + 2 ^ d + (k - 2 ^ d) = pos + k := by omega
        rwa [heq1, heq2] at this
    · have hdiv : x = x % pow1024Pow2 d + (x / pow1024Pow2 d) * pow1024Pow2 d := by
        have := Nat.div_add_mod x (pow1024Pow2 d)
        rw [Nat.mul_comm] at this; omega
      have hpow : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hcast : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
          natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
        intro n m hnm g; subst hnm; rfl
      rw [hcast (2 ^ (d + 1)) (2 ^ d + 2 ^ d) hpow, finRange_add, natListSum_append, natListSum_map, natListSum_map]
      conv => lhs; rw [hdiv, hL.2, hR.2]
      congr 1
      · apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
        funext k; rw [hdigL k.val k.isLt]
      · rw [← natListSum_mul_const_right]
        apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
        funext k
        rw [hdigR k.val k.isLt, hB, Nat.mul_assoc, ← Nat.pow_add, Nat.add_comm k.val (2 ^ d)]

/-- Exact Kronecker middle-coefficient extraction for length-126 mod-3 polynomials in base 1024. -/
theorem kron126_dot_extract (a b : Fin 126 → Nat)
    (ha : ∀ c, a c < 3) (hb : ∀ c, b c < 3) :
    let A := natListSum (fun c : Fin 126 => a c * 1024 ^ c.val) (List.finRange 126)
    let C := natListSum (fun d : Fin 126 => b d * 1024 ^ (125 - d.val)) (List.finRange 126)
    (((A * C) >>> 1250) % 1024) = natListSum (fun c : Fin 126 => a c * b c) (List.finRange 126) := by
  intro A C
  have hshift_gen : ∀ (x e : Nat), x >>> (10 * e) = x / 1024 ^ e := fun x e => by
    rw [Nat.shiftRight_eq_div_pow, Nat.pow_mul]
  have hshift : (A * C) >>> 1250 = (A * C) / 1024 ^ 125 := hshift_gen (A * C) 125
  rw [hshift]
  have hprod : A * C =
      natListSum (fun c : Fin 126 =>
        natListSum (fun d : Fin 126 => (a c * b d) * 1024 ^ (c.val + (125 - d.val))) (List.finRange 126))
        (List.finRange 126) := by
    show natListSum (fun c : Fin 126 => a c * 1024 ^ c.val) (List.finRange 126) * C = _
    rw [← natListSum_mul_const_right]
    apply congrArg (fun fn => natListSum fn (List.finRange 126))
    funext c
    show (a c * 1024 ^ c.val) * natListSum (fun d : Fin 126 => b d * 1024 ^ (125 - d.val)) (List.finRange 126) = _
    rw [← natListSum_mul_const_left]
    apply congrArg (fun fn => natListSum fn (List.finRange 126))
    funext d
    rw [Nat.pow_add]
    simp only [Nat.mul_assoc, Nat.mul_left_comm]
  let L := natListSum (fun c : Fin 126 =>
    natListSum (fun d : Fin 126 => if c.val < d.val then (a c * b d) * 1024 ^ (c.val + (125 - d.val)) else 0) (List.finRange 126)) (List.finRange 126)
  let M := natListSum (fun c : Fin 126 => a c * b c) (List.finRange 126)
  let H := natListSum (fun c : Fin 126 =>
    natListSum (fun d : Fin 126 => if d.val < c.val then (a c * b d) * 1024 ^ (c.val - d.val - 1) else 0) (List.finRange 126)) (List.finRange 126)
  have hdecomp : A * C = L + M * 1024 ^ 125 + H * 1024 ^ 126 := by
    rw [hprod]
    have hM_exp : M * 1024 ^ 125 =
        natListSum (fun c : Fin 126 =>
          natListSum (fun d : Fin 126 => if c.val = d.val then (a c * b d) * 1024 ^ (c.val + (125 - d.val)) else 0) (List.finRange 126)) (List.finRange 126) := by
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 126))
      funext c
      have hcon :
          natListSum (fun d : Fin 126 => if c.val = d.val then (a c * b d) * 1024 ^ (c.val + (125 - d.val)) else 0) (List.finRange 126) =
          natListSum (fun d : Fin 126 => if d = c then (a c * b c) * 1024 ^ 125 else 0) (List.finRange 126) := by
        apply congrArg (fun fn => natListSum fn (List.finRange 126))
        funext d
        by_cases he : d = c
        · subst he
          have he2 : d.val + (125 - d.val) = 125 := by omega
          simp [he2]
        · have hne : c.val ≠ d.val := fun h => he (Fin.ext h.symm)
          simp [he, hne]
      rw [hcon, natListSum_single_fin]
    have hH_exp : H * 1024 ^ 126 =
        natListSum (fun c : Fin 126 =>
          natListSum (fun d : Fin 126 => if d.val < c.val then (a c * b d) * 1024 ^ (c.val + (125 - d.val)) else 0) (List.finRange 126)) (List.finRange 126) := by
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 126))
      funext c
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 126))
      funext d
      by_cases hlt : d.val < c.val
      · simp only [hlt, ↓reduceIte, Nat.mul_assoc, ← Nat.pow_add]
        have heq : c.val - d.val - 1 + 126 = c.val + (125 - d.val) := by omega
        rw [heq]
      · simp [hlt]
    rw [hM_exp, hH_exp, ← natListSum_add, ← natListSum_add]
    apply congrArg (fun fn => natListSum fn (List.finRange 126))
    funext c
    rw [← natListSum_add, ← natListSum_add]
    apply congrArg (fun fn => natListSum fn (List.finRange 126))
    funext d
    by_cases h1 : c.val < d.val
    · have h2 : ¬ c.val = d.val := by omega
      have h3 : ¬ d.val < c.val := by omega
      simp [h1, h2, h3]
    · by_cases h2 : c.val = d.val
      · simp [h2]
      · have h3 : d.val < c.val := by omega
        simp [h1, h2, h3]
  have hL_lt : L < 1024 ^ 125 := by
    have hrow : ∀ c : Fin 126,
        natListSum (fun d : Fin 126 => if c.val < d.val then (a c * b d) * 1024 ^ (c.val + (125 - d.val)) else 0) (List.finRange 126)
        ≤ 5 * 1024 ^ 124 := by
      intro c
      have hsplit :
          natListSum (fun d : Fin 126 => if c.val < d.val then (a c * b d) * 1024 ^ (c.val + (125 - d.val)) else 0) (List.finRange 126) ≤
          natListSum (fun d : Fin 126 => if d.val = c.val + 1 then 4 * 1024 ^ 124 else 0) (List.finRange 126) +
          natListSum (fun d : Fin 126 => if c.val + 1 < d.val then 4 * 1024 ^ 123 else 0) (List.finRange 126) := by
        rw [← natListSum_add]
        apply natListSum_le_natListSum
        intro d _
        have hab : a c * b d ≤ 4 := by
          have ha2 : a c ≤ 2 := Nat.le_of_lt_succ (ha c)
          have hb2 : b d ≤ 2 := Nat.le_of_lt_succ (hb d)
          exact Nat.mul_le_mul ha2 hb2
        by_cases h1 : c.val < d.val
        · by_cases h2 : d.val = c.val + 1
          · have h3 : ¬ c.val + 1 < d.val := by omega
            have hexp : c.val + (125 - d.val) = 124 := by omega
            have hl : (if c.val < d.val then a c * b d * 1024 ^ (c.val + (125 - d.val)) else 0) = a c * b d * 1024 ^ 124 := by
              simp [h1, hexp]
            have hr : (if d.val = c.val + 1 then 4 * 1024 ^ 124 else 0) + (if c.val + 1 < d.val then 4 * 1024 ^ 123 else 0) = 4 * 1024 ^ 124 := by
              simp [h2]
            rw [hl, hr]
            exact Nat.mul_le_mul_right _ hab
          · have h3 : c.val + 1 < d.val := by omega
            have hexp : c.val + (125 - d.val) ≤ 123 := by omega
            simp only [h1, h2, h3, ↓reduceIte, Nat.zero_add]
            exact Nat.mul_le_mul hab (Nat.pow_le_pow_right (by omega) hexp)
        · simp [h1]
      have hp1 : natListSum (fun d : Fin 126 => if d.val = c.val + 1 then 4 * 1024 ^ 124 else 0) (List.finRange 126) ≤ 4 * 1024 ^ 124 := by
        by_cases hlt : c.val + 1 < 126
        · let d0 : Fin 126 := ⟨c.val + 1, hlt⟩
          have hcon : natListSum (fun d : Fin 126 => if d.val = c.val + 1 then 4 * 1024 ^ 124 else 0) (List.finRange 126) =
                      natListSum (fun d : Fin 126 => if d = d0 then 4 * 1024 ^ 124 else 0) (List.finRange 126) := by
            apply congrArg (fun fn => natListSum fn (List.finRange 126))
            funext d
            by_cases he : d = d0
            · subst he; simp [d0]
            · have hne : d.val ≠ c.val + 1 := fun h => he (Fin.ext h)
              simp [he, hne]
          rw [hcon, natListSum_single_fin]
          exact Nat.le_refl _
        · have hz : natListSum (fun d : Fin 126 => if d.val = c.val + 1 then 4 * 1024 ^ 124 else 0) (List.finRange 126) = 0 := by
            apply natListSum_zero_fn; intro d _
            have hne : d.val ≠ c.val + 1 := by omega
            simp [hne]
          rw [hz]; exact Nat.zero_le _
      have hp2 : natListSum (fun d : Fin 126 => if c.val + 1 < d.val then 4 * 1024 ^ 123 else 0) (List.finRange 126) ≤ 1024 ^ 124 := by
        have hle := natListSum_le_const (fun d : Fin 126 => if c.val + 1 < d.val then 4 * 1024 ^ 123 else 0)
          (4 * 1024 ^ 123) (List.finRange 126) (fun d _ => by split <;> omega)
        rw [List.length_finRange] at hle
        have h124 : 1024 ^ 124 = 1024 * 1024 ^ 123 := by rw [Nat.pow_succ, Nat.mul_comm]
        rw [h124]
        calc _ ≤ 126 * (4 * 1024 ^ 123) := hle
          _ = (126 * 4) * 1024 ^ 123 := (Nat.mul_assoc _ _ _).symm
          _ ≤ 1024 * 1024 ^ 123 := Nat.mul_le_mul_right _ (by omega)
      omega
    have hLle := natListSum_le_const _ (5 * 1024 ^ 124) (List.finRange 126) (fun c _ => hrow c)
    rw [List.length_finRange] at hLle
    have h125 : 1024 ^ 125 = 1024 * 1024 ^ 124 := by rw [Nat.pow_succ, Nat.mul_comm]
    rw [h125]
    have hpos : 0 < 1024 ^ 124 := Nat.pos_of_ne_zero (Nat.ne_of_gt (Nat.pow_pos (by omega)))
    calc L ≤ 126 * (5 * 1024 ^ 124) := hLle
      _ = 630 * 1024 ^ 124 := by rw [← Nat.mul_assoc]
      _ < 1024 * 1024 ^ 124 := Nat.mul_lt_mul_of_pos_right (by omega) hpos
  have hM_lt : M < 1024 := by
    have hle := natListSum_le_const (fun c : Fin 126 => a c * b c) 4 (List.finRange 126) (fun c _ =>
      Nat.mul_le_mul (Nat.le_of_lt_succ (ha c)) (Nat.le_of_lt_succ (hb c)))
    rw [List.length_finRange] at hle
    omega
  rw [hdecomp]
  have h126 : 1024 ^ 126 = 1024 * 1024 ^ 125 := by rw [Nat.pow_succ, Nat.mul_comm]
  have hpos : 0 < 1024 ^ 125 := Nat.pow_pos (by omega)
  have hgrp : L + M * 1024 ^ 125 + H * 1024 ^ 126 = L + (M + H * 1024) * 1024 ^ 125 := by
    rw [h126, Nat.add_assoc, ← Nat.mul_assoc, ← Nat.add_mul]
  rw [hgrp, Nat.add_mul_div_right _ _ hpos, Nat.div_eq_of_lt hL_lt, Nat.zero_add,
      Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hM_lt]

/-- Fast direct-traversal check of one row `Rp` against all 126 columns in `WTree : BTree 7` mod 3. -/
def checkKronWTree (rp : Nat) (rowIdx : Nat) : (d : Nat) → BTree d → Nat → Bool
  | 0, .leaf wp, j =>
    if j < 126 then decide ((((rp * wp) >>> 1250) % 1024) % 3 = if rowIdx = j then 1 else 0) else true
  | d + 1, .node l r, j =>
    checkKronWTree rp rowIdx d l j && checkKronWTree rp rowIdx d r (j + 2 ^ d)

theorem checkKronWTree_sound : ∀ (d : Nat) (t : BTree d) (rp rowIdx off : Nat),
    checkKronWTree rp rowIdx d t off = true →
    ∀ k, k < 2 ^ d → off + k < 126 →
      (((rp * t.get (BitVec.ofNat d k)) >>> 1250) % 1024) % 3 = if rowIdx = off + k then 1 else 0
  | 0, .leaf wp, rp, rowIdx, off, h, k, hk, hlt => by
    have hk0 : k = 0 := by omega
    subst hk0
    simp only [Nat.add_zero] at hlt ⊢
    simp only [checkKronWTree, hlt, ↓reduceIte] at h
    exact of_decide_eq_true h
  | d + 1, .node l r, rp, rowIdx, off, h, k, hk, hlt => by
    simp only [checkKronWTree, Bool.and_eq_true] at h
    by_cases hlow : k < 2 ^ d
    · have hl := bitvec_ofNat_succ_low hlow
      simp only [BTree.get, hl.1, hl.2, Bool.false_eq_true, ↓reduceIte]
      exact checkKronWTree_sound d l rp rowIdx off h.1 k hlow hlt
    · have h2 : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hk' : k - 2 ^ d < 2 ^ d := by omega
      have heq_k : 2 ^ d + (k - 2 ^ d) = k := by omega
      have hh := bitvec_ofNat_succ_high hk'
      rw [heq_k] at hh
      simp only [BTree.get, hh.1, hh.2, ↓reduceIte]
      have hres := checkKronWTree_sound d r rp rowIdx (off + 2 ^ d) h.2 (k - 2 ^ d) hk' (by omega)
      have heq_off : off + 2 ^ d + (k - 2 ^ d) = off + k := by omega
      rwa [heq_off] at hres

/-- Check every leaf `j < 126` of `WTree : BTree 7` is a valid base-1024 polynomial with digits `< 3`. -/
def checkWTreeValid : (d : Nat) → BTree d → Nat → Bool
  | 0, .leaf wp, j => if j < 126 then checkPackLt3 7 wp 0 else true
  | d + 1, .node l r, j => checkWTreeValid d l j && checkWTreeValid d r (j + 2 ^ d)

theorem checkWTreeValid_sound : ∀ (d : Nat) (t : BTree d) (off : Nat),
    checkWTreeValid d t off = true →
    ∀ k, k < 2 ^ d → off + k < 126 →
      checkPackLt3 7 (t.get (BitVec.ofNat d k)) 0 = true
  | 0, .leaf wp, off, h, k, hk, hlt => by
    have hk0 : k = 0 := by omega
    subst hk0
    simp only [Nat.add_zero] at hlt
    simp only [checkWTreeValid, hlt, ↓reduceIte] at h
    exact h
  | d + 1, .node l r, off, h, k, hk, hlt => by
    simp only [checkWTreeValid, Bool.and_eq_true] at h
    by_cases hlow : k < 2 ^ d
    · have hl := bitvec_ofNat_succ_low hlow
      simp only [BTree.get, hl.1, hl.2, Bool.false_eq_true, ↓reduceIte]
      exact checkWTreeValid_sound d l off h.1 k hlow hlt
    · have h2 : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hk' : k - 2 ^ d < 2 ^ d := by omega
      have heq_k : 2 ^ d + (k - 2 ^ d) = k := by omega
      have hh := bitvec_ofNat_succ_high hk'
      rw [heq_k] at hh
      simp only [BTree.get, hh.1, hh.2, ↓reduceIte]
      exact checkWTreeValid_sound d r (off + 2 ^ d) h.2 (k - 2 ^ d) hk' (by omega)

/-- **50x-FASTER KRONECKER GMP LINEAR INDEPENDENCE THEOREM (`k = 126`, `D = 127`, `p = 3`):**
    Proves exact linear independence over `ℤ` (hence `ℚ` and `ℝ`) of 126 realized 8-party graphs! -/
theorem mod3_kron126_implies_linear_indep
    (R : Fin 126 → Fin 127 → Nat) (cols : Fin 126 → Fin 127)
    (Rp : Fin 126 → Nat) (WTree : BTree 7)
    (h_W : checkWTreeValid 7 WTree 0 = true)
    (h_match : ∀ i : Fin 126,
      checkPackPow2 7 (Rp i) 0 (fun c => if hc : c < 126 then R i (cols ⟨c, hc⟩) % 3 else 0) = true)
    (h_inv : ∀ i : Fin 126, checkKronWTree (Rp i) i.val 7 WTree 0 = true) :
    ∀ c : Fin 126 → Int,
      (∀ d : Fin 127, intListSum (fun i : Fin 126 => c i * (R i d : Int)) (List.finRange 126) = 0) →
      ∀ j : Fin 126, c j = 0 := by
  let wdig : Fin 126 → Fin 126 → Nat := fun c j =>
    ((WTree.get (BitVec.ofNat 7 j.val) / 1024 ^ (125 - c.val)) % 1024)
  apply mod_inv_implies_linear_indep (3 : Int) (by omega) (fun i d => (R i d : Int)) cols (fun c j => (wdig c j : Int))
  intro i j
  have hcast_fin : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
      natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
    intro n m hnm g; subst hnm; rfl
  have h128eq : (2 : Nat) ^ 7 = 126 + 2 := rfl
  have hRp_eq : Rp i = natListSum (fun c : Fin 126 => (R i (cols c) % 3) * 1024 ^ c.val) (List.finRange 126) := by
    have h128 := checkPackPow2_sound 7 (Rp i) 0 (fun c => if hc : c < 126 then R i (cols ⟨c, hc⟩) % 3 else 0) (h_match i)
    rw [h128, hcast_fin (2 ^ 7) (126 + 2) h128eq, finRange_add 126 2, natListSum_append, natListSum_map, natListSum_map]
    have htail : natListSum (fun k : Fin 2 => (if hc : 0 + (126 + k.val) < 126 then R i (cols ⟨0 + (126 + k.val), hc⟩) % 3 else 0) * 1024 ^ (126 + k.val)) (List.finRange 2) = 0 := by
      apply natListSum_zero_fn; intro k _
      have hne : ¬ 126 + k.val < 126 := by omega
      simp only [Nat.zero_add, hne, ↓reduceDIte, Nat.zero_mul]
    rw [htail, Nat.add_zero]
    apply congrArg (fun fn => natListSum fn (List.finRange 126))
    funext c; simp [c.isLt]
  have hWj_chk := checkWTreeValid_sound 7 WTree 0 h_W j.val (by omega) (by omega)
  have hWj_s := checkPackLt3_sound 7 (WTree.get (BitVec.ofNat 7 j.val)) 0 hWj_chk
  have hWj_lt3 : ∀ c : Fin 126, wdig c j < 3 := by
    intro c
    have h := hWj_s.1 (125 - c.val) (by omega)
    have hlt : 0 + (125 - c.val) < 126 := by omega
    simp only [hlt, ↓reduceIte] at h
    exact h
  have hWj_eq : WTree.get (BitVec.ofNat 7 j.val) =
      natListSum (fun d : Fin 126 => wdig d j * 1024 ^ (125 - d.val)) (List.finRange 126) := by
    let wp := WTree.get (BitVec.ofNat 7 j.val)
    show wp = natListSum (fun d : Fin 126 => wdig d j * 1024 ^ (125 - d.val)) (List.finRange 126)
    have h128 : wp = natListSum (fun k : Fin (2 ^ 7) => ((wp / 1024 ^ k.val) % 1024) * 1024 ^ k.val) (List.finRange (2 ^ 7)) := hWj_s.2
    rw [h128, hcast_fin (2 ^ 7) (126 + 2) h128eq, finRange_add 126 2, natListSum_append, natListSum_map, natListSum_map]
    have htail : natListSum (fun k : Fin 2 => ((wp / 1024 ^ (126 + k.val)) % 1024) * 1024 ^ (126 + k.val)) (List.finRange 2) = 0 := by
      apply natListSum_zero_fn; intro k _
      have h := hWj_s.1 (126 + k.val) (by omega)
      have hge : ¬ 0 + (126 + k.val) < 126 := by omega
      simp only [hge, ↓reduceIte] at h
      simp [wp, h]
    rw [htail, Nat.add_zero]
    have hrev : ∀ (f : Fin 126 → Nat),
        natListSum f (List.finRange 126) =
        natListSum (fun d : Fin 126 => f ⟨125 - d.val, by omega⟩) (List.finRange 126) := by
      intro f
      have hsub : ∀ (m : Nat) (hm : m ≤ 126),
          natListSum (fun k : Fin m => f ⟨k.val, by omega⟩) (List.finRange m) =
          natListSum (fun k : Fin m => f ⟨m - 1 - k.val, by omega⟩) (List.finRange m) := by
        intro m hm
        induction m with
        | zero => rfl
        | succ m ih =>
          have h1 : natListSum (fun k : Fin (m + 1) => f ⟨k.val, by omega⟩) (List.finRange (m + 1)) =
                    natListSum (fun k : Fin m => f ⟨k.val, by omega⟩) (List.finRange m) + f ⟨m, by omega⟩ := by
            rw [finRange_add m 1, natListSum_append, natListSum_map, natListSum_map, finRange_one]
            simp [natListSum]
          have h2 : natListSum (fun k : Fin (m + 1) => f ⟨m + 1 - 1 - k.val, by omega⟩) (List.finRange (m + 1)) =
                    f ⟨m, by omega⟩ + natListSum (fun k : Fin m => f ⟨m - 1 - k.val, by omega⟩) (List.finRange m) := by
            rw [List.finRange_succ, natListSum, natListSum_map]
            congr 1
            apply congrArg (fun fn => natListSum fn (List.finRange m))
            funext k
            apply congrArg f; apply Fin.ext; simp only [Fin.val_succ]; omega
          rw [h1, h2, ih (by omega), Nat.add_comm]
      exact hsub 126 (Nat.le_refl 126)
    exact hrev (fun k : Fin 126 => ((wp / 1024 ^ k.val) % 1024) * 1024 ^ k.val)
  have hkron := kron126_dot_extract (fun c => R i (cols c) % 3) (fun d => wdig d j)
    (fun c => Nat.mod_lt _ (by omega)) hWj_lt3
  rw [← hRp_eq, ← hWj_eq] at hkron
  have hchk := checkKronWTree_sound 7 WTree (Rp i) i.val 0 (h_inv i) j.val (by omega) (by omega)
  simp only [Nat.zero_add] at hchk
  rw [hkron] at hchk
  have hmod_sum :
      natListSum (fun c : Fin 126 => R i (cols c) * wdig c j) (List.finRange 126) % 3 =
      natListSum (fun c : Fin 126 => (R i (cols c) % 3) * wdig c j) (List.finRange 126) % 3 := by
    have hgen : ∀ (l : List (Fin 126)),
        natListSum (fun c => R i (cols c) * wdig c j) l % 3 =
        natListSum (fun c => (R i (cols c) % 3) * wdig c j) l % 3 := by
      intro l
      induction l with
      | nil => rfl
      | cons a tl ih =>
        simp only [natListSum]
        rw [Nat.add_mod, ih, ← Nat.add_mod]
        have hm : (R i (cols a) * wdig a j) % 3 = ((R i (cols a) % 3) * wdig a j) % 3 := by
          conv => lhs; rw [Nat.mul_mod]
          conv => rhs; rw [Nat.mul_mod, Nat.mod_mod]
        rw [Nat.add_mod, hm, ← Nat.add_mod]
    exact hgen (List.finRange 126)
  have hsum_int :
      intListSum (fun c : Fin 126 => (R i (cols c) : Int) * (wdig c j : Int)) (List.finRange 126) =
      ((natListSum (fun c : Fin 126 => R i (cols c) * wdig c j) (List.finRange 126) : Nat) : Int) := by
    rw [← intListSum_ofNat]
    apply intListSum_congr; intro c _; exact (Int.natCast_mul _ _).symm
  rw [hsum_int]
  change ((natListSum (fun c : Fin 126 => R i (cols c) * wdig c j) (List.finRange 126) : Nat) : Int) % ((3 : Nat) : Int) = _
  rw [← Int.natCast_emod, hmod_sum, hchk]
  by_cases h : i = j
  · subst h; simp
  · have hne : i.val ≠ j.val := fun hv => h (Fin.ext hv)
    simp [h, hne]

/-! ### Ultra-Fast Base-2048 Kronecker GMP Linear Independence (`k = 254`, `D = 255`, `N = 8` HEC, `p = 3`) -/

def allFin254 (P : Fin 254 → Bool) : Bool :=
  allPow2 8 0 (fun i => if hi : i < 254 then P ⟨i, hi⟩ else true)

theorem allFin254_sound (P : Fin 254 → Bool) (h : allFin254 P = true) : ∀ s : Fin 254, P s = true := by
  intro s
  have h1 := allPow2_sound 8 0 (fun i => if hi : i < 254 then P ⟨i, hi⟩ else true) h s.val (by omega)
  simp only [Nat.zero_add, s.isLt, ↓reduceDIte] at h1
  exact h1

def allFin255 (P : Fin 255 → Bool) : Bool :=
  allPow2 8 0 (fun i => if hi : i < 255 then P ⟨i, hi⟩ else true)

theorem allFin255_sound (P : Fin 255 → Bool) (h : allFin255 P = true) : ∀ s : Fin 255, P s = true := by
  intro s
  have h1 := allPow2_sound 8 0 (fun i => if hi : i < 255 then P ⟨i, hi⟩ else true) h s.val (by omega)
  simp only [Nat.zero_add, s.isLt, ↓reduceDIte] at h1
  exact h1

/-- Repeated squaring `2048 ^ (2 ^ d)` for O(8)-depth base-2048 packing verification. -/
def pow2048Pow2 : Nat → Nat
  | 0 => 2048
  | d + 1 => let p := pow2048Pow2 d; p * p

theorem pow2048Pow2_eq : ∀ d : Nat, pow2048Pow2 d = 2048 ^ (2 ^ d)
  | 0 => rfl
  | d + 1 => by
    simp only [pow2048Pow2, pow2048Pow2_eq d]
    rw [← Nat.pow_add, Nat.pow_succ, Nat.mul_two]

/-- Depth-`d` binary check that `x = ∑_{k < 2^d} f (off + k) * 2048^k` with every `f (off + k) < 2048`. -/
def checkPackPow2_2048 : (d : Nat) → Nat → Nat → (Nat → Nat) → Bool
  | 0, x, off, f => decide (x = f off) && decide (x < 2048)
  | d + 1, x, off, f =>
    let B := pow2048Pow2 d
    checkPackPow2_2048 d (x % B) off f && checkPackPow2_2048 d (x / B) (off + 2 ^ d) f

theorem checkPackPow2_2048_sound : ∀ (d x off : Nat) (f : Nat → Nat),
    checkPackPow2_2048 d x off f = true →
    x = natListSum (fun k : Fin (2 ^ d) => f (off + k.val) * 2048 ^ k.val) (List.finRange (2 ^ d))
  | 0, x, off, f, h => by
    simp only [checkPackPow2_2048, Bool.and_eq_true] at h
    have hx := of_decide_eq_true h.1
    change x = natListSum (fun k : Fin 1 => f (off + k.val) * 2048 ^ k.val) (List.finRange 1)
    rw [finRange_one]
    simp only [natListSum, Nat.add_zero, Nat.pow_zero, Nat.mul_one]
    exact hx
  | d + 1, x, off, f, h => by
    simp only [checkPackPow2_2048, Bool.and_eq_true] at h
    have hL := checkPackPow2_2048_sound d (x % pow2048Pow2 d) off f h.1
    have hR := checkPackPow2_2048_sound d (x / pow2048Pow2 d) (off + 2 ^ d) f h.2
    have hdiv : x = x % pow2048Pow2 d + (x / pow2048Pow2 d) * pow2048Pow2 d := by
      have := Nat.div_add_mod x (pow2048Pow2 d)
      rw [Nat.mul_comm] at this
      omega
    rw [hdiv, hL, hR, pow2048Pow2_eq d]
    have hpow : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
    have hcast : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
        natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
      intro n m hnm g; subst hnm; rfl
    rw [hcast (2 ^ (d + 1)) (2 ^ d + 2 ^ d) hpow, finRange_add, natListSum_append, natListSum_map, natListSum_map]
    congr 1
    rw [← natListSum_mul_const_right]
    apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
    funext k
    simp only [Nat.add_assoc, Nat.mul_assoc, ← Nat.pow_add, Nat.add_comm k.val (2 ^ d)]

/-- Depth-`d` binary check that `x` is a base-2048 polynomial of length `< 2^d` with every digit `< 3`
    (and digits `≥ 254` equal to `0`). -/
def checkPackLt3_254 : (d : Nat) → Nat → Nat → Bool
  | 0, x, pos => if pos < 254 then decide (x < 3) else decide (x = 0)
  | d + 1, x, pos =>
    let B := pow2048Pow2 d
    checkPackLt3_254 d (x % B) pos && checkPackLt3_254 d (x / B) (pos + 2 ^ d)

theorem checkPackLt3_254_sound : ∀ (d x pos : Nat),
    checkPackLt3_254 d x pos = true →
    (∀ k, k < 2 ^ d →
      let dig := (x / 2048 ^ k) % 2048
      if pos + k < 254 then dig < 3 else dig = 0) ∧
    x = natListSum (fun k : Fin (2 ^ d) => ((x / 2048 ^ k.val) % 2048) * 2048 ^ k.val) (List.finRange (2 ^ d))
  | 0, x, pos, h => by
    simp only [checkPackLt3_254] at h
    have hxlt : x < 2048 := by
      by_cases hp : pos < 254
      · simp only [hp, ↓reduceIte] at h; have := of_decide_eq_true h; omega
      · simp only [hp, ↓reduceIte] at h; have := of_decide_eq_true h; omega
    constructor
    · intro k hk
      have hk0 : k = 0 := by omega
      subst hk0
      simp only [Nat.pow_zero, Nat.div_one, Nat.mod_eq_of_lt hxlt, Nat.add_zero]
      by_cases hp : pos < 254
      · simp only [hp, ↓reduceIte] at h ⊢; exact of_decide_eq_true h
      · simp only [hp, ↓reduceIte] at h ⊢; exact of_decide_eq_true h
    · change x = natListSum (fun k : Fin 1 => ((x / 2048 ^ k.val) % 2048) * 2048 ^ k.val) (List.finRange 1)
      rw [finRange_one]
      simp only [natListSum, Nat.pow_zero, Nat.div_one, Nat.mod_eq_of_lt hxlt, Nat.mul_one, Nat.add_zero]
  | d + 1, x, pos, h => by
    simp only [checkPackLt3_254, Bool.and_eq_true] at h
    have hL := checkPackLt3_254_sound d (x % pow2048Pow2 d) pos h.1
    have hR := checkPackLt3_254_sound d (x / pow2048Pow2 d) (pos + 2 ^ d) h.2
    have hB : pow2048Pow2 d = 2048 ^ (2 ^ d) := pow2048Pow2_eq d
    have hdigL : ∀ k < 2 ^ d, ((x % pow2048Pow2 d) / 2048 ^ k) % 2048 = (x / 2048 ^ k) % 2048 := by
      intro k hk
      rw [hB]
      have hsplit : 2 ^ d = k + 1 + (2 ^ d - k - 1) := by omega
      have hpow : 2048 ^ (2 ^ d) = 2048 ^ k * (2048 * 2048 ^ (2 ^ d - k - 1)) := by
        conv => lhs; rw [hsplit, Nat.pow_add, Nat.pow_add, Nat.pow_one]
        rw [Nat.mul_assoc]
      have hdiv_mod : (x % (2048 ^ k * (2048 * 2048 ^ (2 ^ d - k - 1)))) / 2048 ^ k =
                      (x / 2048 ^ k) % (2048 * 2048 ^ (2 ^ d - k - 1)) := by
        rw [Nat.mod_mul_right_div_self]
      rw [hpow, hdiv_mod, Nat.mod_mul_right_mod]
    have hdigR : ∀ k < 2 ^ d, ((x / pow2048Pow2 d) / 2048 ^ k) % 2048 = (x / 2048 ^ (2 ^ d + k)) % 2048 := by
      intro k _
      rw [hB, Nat.div_div_eq_div_mul, ← Nat.pow_add]
    constructor
    · intro k hk
      by_cases hlt : k < 2 ^ d
      · have := hL.1 k hlt
        rwa [hdigL k hlt] at this
      · have hk' : k - 2 ^ d < 2 ^ d := by
          have : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
          omega
        have := hR.1 (k - 2 ^ d) hk'
        rw [hdigR (k - 2 ^ d) hk'] at this
        have heq1 : 2 ^ d + (k - 2 ^ d) = k := by omega
        have heq2 : pos + 2 ^ d + (k - 2 ^ d) = pos + k := by omega
        rwa [heq1, heq2] at this
    · have hdiv : x = x % pow2048Pow2 d + (x / pow2048Pow2 d) * pow2048Pow2 d := by
        have := Nat.div_add_mod x (pow2048Pow2 d)
        rw [Nat.mul_comm] at this; omega
      have hpow : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hcast : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
          natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
        intro n m hnm g; subst hnm; rfl
      rw [hcast (2 ^ (d + 1)) (2 ^ d + 2 ^ d) hpow, finRange_add, natListSum_append, natListSum_map, natListSum_map]
      conv => lhs; rw [hdiv, hL.2, hR.2]
      congr 1
      · apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
        funext k; rw [hdigL k.val k.isLt]
      · rw [← natListSum_mul_const_right]
        apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
        funext k
        rw [hdigR k.val k.isLt, hB, Nat.mul_assoc, ← Nat.pow_add, Nat.add_comm k.val (2 ^ d)]

/-- Exact Kronecker middle-coefficient extraction for length-254 mod-3 polynomials in base 2048 (`2^11`). -/
theorem kron254_dot_extract (a b : Fin 254 → Nat)
    (ha : ∀ c, a c < 3) (hb : ∀ c, b c < 3) :
    let A := natListSum (fun c : Fin 254 => a c * 2048 ^ c.val) (List.finRange 254)
    let C := natListSum (fun d : Fin 254 => b d * 2048 ^ (253 - d.val)) (List.finRange 254)
    (((A * C) >>> 2783) % 2048) = natListSum (fun c : Fin 254 => a c * b c) (List.finRange 254) := by
  intro A C
  have hshift_gen : ∀ (x e : Nat), x >>> (11 * e) = x / 2048 ^ e := fun x e => by
    rw [Nat.shiftRight_eq_div_pow, Nat.pow_mul]
  have hshift : (A * C) >>> 2783 = (A * C) / 2048 ^ 253 := hshift_gen (A * C) 253
  rw [hshift]
  have hprod : A * C =
      natListSum (fun c : Fin 254 =>
        natListSum (fun d : Fin 254 => (a c * b d) * 2048 ^ (c.val + (253 - d.val))) (List.finRange 254))
        (List.finRange 254) := by
    show natListSum (fun c : Fin 254 => a c * 2048 ^ c.val) (List.finRange 254) * C = _
    rw [← natListSum_mul_const_right]
    apply congrArg (fun fn => natListSum fn (List.finRange 254))
    funext c
    show (a c * 2048 ^ c.val) * natListSum (fun d : Fin 254 => b d * 2048 ^ (253 - d.val)) (List.finRange 254) = _
    rw [← natListSum_mul_const_left]
    apply congrArg (fun fn => natListSum fn (List.finRange 254))
    funext d
    rw [Nat.pow_add]
    simp only [Nat.mul_assoc, Nat.mul_left_comm]
  let L := natListSum (fun c : Fin 254 =>
    natListSum (fun d : Fin 254 => if c.val < d.val then (a c * b d) * 2048 ^ (c.val + (253 - d.val)) else 0) (List.finRange 254)) (List.finRange 254)
  let M := natListSum (fun c : Fin 254 => a c * b c) (List.finRange 254)
  let H := natListSum (fun c : Fin 254 =>
    natListSum (fun d : Fin 254 => if d.val < c.val then (a c * b d) * 2048 ^ (c.val - d.val - 1) else 0) (List.finRange 254)) (List.finRange 254)
  have hdecomp : A * C = L + M * 2048 ^ 253 + H * 2048 ^ 254 := by
    rw [hprod]
    have hM_exp : M * 2048 ^ 253 =
        natListSum (fun c : Fin 254 =>
          natListSum (fun d : Fin 254 => if c.val = d.val then (a c * b d) * 2048 ^ (c.val + (253 - d.val)) else 0) (List.finRange 254)) (List.finRange 254) := by
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 254))
      funext c
      have hcon :
          natListSum (fun d : Fin 254 => if c.val = d.val then (a c * b d) * 2048 ^ (c.val + (253 - d.val)) else 0) (List.finRange 254) =
          natListSum (fun d : Fin 254 => if d = c then (a c * b c) * 2048 ^ 253 else 0) (List.finRange 254) := by
        apply congrArg (fun fn => natListSum fn (List.finRange 254))
        funext d
        by_cases he : d = c
        · subst he
          have he2 : d.val + (253 - d.val) = 253 := by omega
          simp [he2]
        · have hne : c.val ≠ d.val := fun h => he (Fin.ext h.symm)
          simp [he, hne]
      rw [hcon, natListSum_single_fin]
    have hH_exp : H * 2048 ^ 254 =
        natListSum (fun c : Fin 254 =>
          natListSum (fun d : Fin 254 => if d.val < c.val then (a c * b d) * 2048 ^ (c.val + (253 - d.val)) else 0) (List.finRange 254)) (List.finRange 254) := by
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 254))
      funext c
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 254))
      funext d
      by_cases hlt : d.val < c.val
      · simp only [hlt, ↓reduceIte, Nat.mul_assoc, ← Nat.pow_add]
        have heq : c.val - d.val - 1 + 254 = c.val + (253 - d.val) := by omega
        rw [heq]
      · simp [hlt]
    rw [hM_exp, hH_exp, ← natListSum_add, ← natListSum_add]
    apply congrArg (fun fn => natListSum fn (List.finRange 254))
    funext c
    rw [← natListSum_add, ← natListSum_add]
    apply congrArg (fun fn => natListSum fn (List.finRange 254))
    funext d
    by_cases h1 : c.val < d.val
    · have h2 : ¬ c.val = d.val := by omega
      have h3 : ¬ d.val < c.val := by omega
      simp [h1, h2, h3]
    · by_cases h2 : c.val = d.val
      · simp [h2]
      · have h3 : d.val < c.val := by omega
        simp [h1, h2, h3]
  have hL_lt : L < 2048 ^ 253 := by
    have hrow : ∀ c : Fin 254,
        natListSum (fun d : Fin 254 => if c.val < d.val then (a c * b d) * 2048 ^ (c.val + (253 - d.val)) else 0) (List.finRange 254)
        ≤ 5 * 2048 ^ 252 := by
      intro c
      have hsplit :
          natListSum (fun d : Fin 254 => if c.val < d.val then (a c * b d) * 2048 ^ (c.val + (253 - d.val)) else 0) (List.finRange 254) ≤
          natListSum (fun d : Fin 254 => if d.val = c.val + 1 then 4 * 2048 ^ 252 else 0) (List.finRange 254) +
          natListSum (fun d : Fin 254 => if c.val + 1 < d.val then 4 * 2048 ^ 251 else 0) (List.finRange 254) := by
        rw [← natListSum_add]
        apply natListSum_le_natListSum
        intro d _
        have hab : a c * b d ≤ 4 := by
          have ha2 : a c ≤ 2 := Nat.le_of_lt_succ (ha c)
          have hb2 : b d ≤ 2 := Nat.le_of_lt_succ (hb d)
          exact Nat.mul_le_mul ha2 hb2
        by_cases h1 : c.val < d.val
        · by_cases h2 : d.val = c.val + 1
          · have h3 : ¬ c.val + 1 < d.val := by omega
            have hexp : c.val + (253 - d.val) = 252 := by omega
            have hl : (if c.val < d.val then a c * b d * 2048 ^ (c.val + (253 - d.val)) else 0) = a c * b d * 2048 ^ 252 := by
              simp [h1, hexp]
            have hr : (if d.val = c.val + 1 then 4 * 2048 ^ 252 else 0) + (if c.val + 1 < d.val then 4 * 2048 ^ 251 else 0) = 4 * 2048 ^ 252 := by
              simp [h2]
            rw [hl, hr]
            exact Nat.mul_le_mul_right _ hab
          · have h3 : c.val + 1 < d.val := by omega
            have hexp : c.val + (253 - d.val) ≤ 251 := by omega
            simp only [h1, h2, h3, ↓reduceIte, Nat.zero_add]
            exact Nat.mul_le_mul hab (Nat.pow_le_pow_right (by omega) hexp)
        · simp [h1]
      have hp1 : natListSum (fun d : Fin 254 => if d.val = c.val + 1 then 4 * 2048 ^ 252 else 0) (List.finRange 254) ≤ 4 * 2048 ^ 252 := by
        by_cases hlt : c.val + 1 < 254
        · let d0 : Fin 254 := ⟨c.val + 1, hlt⟩
          have hcon : natListSum (fun d : Fin 254 => if d.val = c.val + 1 then 4 * 2048 ^ 252 else 0) (List.finRange 254) =
                      natListSum (fun d : Fin 254 => if d = d0 then 4 * 2048 ^ 252 else 0) (List.finRange 254) := by
            apply congrArg (fun fn => natListSum fn (List.finRange 254))
            funext d
            by_cases he : d = d0
            · subst he; simp [d0]
            · have hne : d.val ≠ c.val + 1 := fun h => he (Fin.ext h)
              simp [he, hne]
          rw [hcon, natListSum_single_fin]
          exact Nat.le_refl _
        · have hz : natListSum (fun d : Fin 254 => if d.val = c.val + 1 then 4 * 2048 ^ 252 else 0) (List.finRange 254) = 0 := by
            apply natListSum_zero_fn; intro d _
            have hne : d.val ≠ c.val + 1 := by omega
            simp [hne]
          rw [hz]; exact Nat.zero_le _
      have hp2 : natListSum (fun d : Fin 254 => if c.val + 1 < d.val then 4 * 2048 ^ 251 else 0) (List.finRange 254) ≤ 2048 ^ 252 := by
        have hle := natListSum_le_const (fun d : Fin 254 => if c.val + 1 < d.val then 4 * 2048 ^ 251 else 0)
          (4 * 2048 ^ 251) (List.finRange 254) (fun d _ => by split <;> omega)
        rw [List.length_finRange] at hle
        have h252 : 2048 ^ 252 = 2048 * 2048 ^ 251 := by rw [Nat.pow_succ, Nat.mul_comm]
        rw [h252]
        calc _ ≤ 254 * (4 * 2048 ^ 251) := hle
          _ = (254 * 4) * 2048 ^ 251 := (Nat.mul_assoc _ _ _).symm
          _ ≤ 2048 * 2048 ^ 251 := Nat.mul_le_mul_right _ (by omega)
      omega
    have hLle := natListSum_le_const _ (5 * 2048 ^ 252) (List.finRange 254) (fun c _ => hrow c)
    rw [List.length_finRange] at hLle
    have h253 : 2048 ^ 253 = 2048 * 2048 ^ 252 := by rw [Nat.pow_succ, Nat.mul_comm]
    rw [h253]
    have hpos : 0 < 2048 ^ 252 := Nat.pos_of_ne_zero (Nat.ne_of_gt (Nat.pow_pos (by omega)))
    calc L ≤ 254 * (5 * 2048 ^ 252) := hLle
      _ = 1270 * 2048 ^ 252 := by rw [← Nat.mul_assoc]
      _ < 2048 * 2048 ^ 252 := Nat.mul_lt_mul_of_pos_right (by omega) hpos
  have hM_lt : M < 2048 := by
    have hle := natListSum_le_const (fun c : Fin 254 => a c * b c) 4 (List.finRange 254) (fun c _ =>
      Nat.mul_le_mul (Nat.le_of_lt_succ (ha c)) (Nat.le_of_lt_succ (hb c)))
    rw [List.length_finRange] at hle
    omega
  rw [hdecomp]
  have h254 : 2048 ^ 254 = 2048 * 2048 ^ 253 := by rw [Nat.pow_succ, Nat.mul_comm]
  have hpos : 0 < 2048 ^ 253 := Nat.pow_pos (by omega)
  have hgrp : L + M * 2048 ^ 253 + H * 2048 ^ 254 = L + (M + H * 2048) * 2048 ^ 253 := by
    rw [h254, Nat.add_assoc, ← Nat.mul_assoc, ← Nat.add_mul]
  rw [hgrp, Nat.add_mul_div_right _ _ hpos, Nat.div_eq_of_lt hL_lt, Nat.zero_add,
      Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hM_lt]

/-- Fast direct-traversal check of one row `Rp` against all 254 columns in `WTree : BTree 8` mod 3. -/
def checkKronWTree254 (rp : Nat) (rowIdx : Nat) : (d : Nat) → BTree d → Nat → Bool
  | 0, .leaf wp, j =>
    if j < 254 then decide ((((rp * wp) >>> 2783) % 2048) % 3 = if rowIdx = j then 1 else 0) else true
  | d + 1, .node l r, j =>
    checkKronWTree254 rp rowIdx d l j && checkKronWTree254 rp rowIdx d r (j + 2 ^ d)

theorem checkKronWTree254_sound : ∀ (d : Nat) (t : BTree d) (rp rowIdx off : Nat),
    checkKronWTree254 rp rowIdx d t off = true →
    ∀ k, k < 2 ^ d → off + k < 254 →
      (((rp * t.get (BitVec.ofNat d k)) >>> 2783) % 2048) % 3 = if rowIdx = off + k then 1 else 0
  | 0, .leaf wp, rp, rowIdx, off, h, k, hk, hlt => by
    have hk0 : k = 0 := by omega
    subst hk0
    simp only [Nat.add_zero] at hlt ⊢
    simp only [checkKronWTree254, hlt, ↓reduceIte] at h
    exact of_decide_eq_true h
  | d + 1, .node l r, rp, rowIdx, off, h, k, hk, hlt => by
    simp only [checkKronWTree254, Bool.and_eq_true] at h
    by_cases hlow : k < 2 ^ d
    · have hl := bitvec_ofNat_succ_low hlow
      simp only [BTree.get, hl.1, hl.2, Bool.false_eq_true, ↓reduceIte]
      exact checkKronWTree254_sound d l rp rowIdx off h.1 k hlow hlt
    · have h2 : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hk' : k - 2 ^ d < 2 ^ d := by omega
      have heq_k : 2 ^ d + (k - 2 ^ d) = k := by omega
      have hh := bitvec_ofNat_succ_high hk'
      rw [heq_k] at hh
      simp only [BTree.get, hh.1, hh.2, ↓reduceIte]
      have hres := checkKronWTree254_sound d r rp rowIdx (off + 2 ^ d) h.2 (k - 2 ^ d) hk' (by omega)
      have heq_off : off + 2 ^ d + (k - 2 ^ d) = off + k := by omega
      rwa [heq_off] at hres

/-- Check every leaf `j < 254` of `WTree : BTree 8` is a valid base-2048 polynomial with digits `< 3`. -/
def checkWTreeValid254 : (d : Nat) → BTree d → Nat → Bool
  | 0, .leaf wp, j => if j < 254 then checkPackLt3_254 8 wp 0 else true
  | d + 1, .node l r, j => checkWTreeValid254 d l j && checkWTreeValid254 d r (j + 2 ^ d)

theorem checkWTreeValid254_sound : ∀ (d : Nat) (t : BTree d) (off : Nat),
    checkWTreeValid254 d t off = true →
    ∀ k, k < 2 ^ d → off + k < 254 →
      checkPackLt3_254 8 (t.get (BitVec.ofNat d k)) 0 = true
  | 0, .leaf wp, off, h, k, hk, hlt => by
    have hk0 : k = 0 := by omega
    subst hk0
    simp only [Nat.add_zero] at hlt
    simp only [checkWTreeValid254, hlt, ↓reduceIte] at h
    exact h
  | d + 1, .node l r, off, h, k, hk, hlt => by
    simp only [checkWTreeValid254, Bool.and_eq_true] at h
    by_cases hlow : k < 2 ^ d
    · have hl := bitvec_ofNat_succ_low hlow
      simp only [BTree.get, hl.1, hl.2, Bool.false_eq_true, ↓reduceIte]
      exact checkWTreeValid254_sound d l off h.1 k hlow hlt
    · have h2 : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hk' : k - 2 ^ d < 2 ^ d := by omega
      have heq_k : 2 ^ d + (k - 2 ^ d) = k := by omega
      have hh := bitvec_ofNat_succ_high hk'
      rw [heq_k] at hh
      simp only [BTree.get, hh.1, hh.2, ↓reduceIte]
      exact checkWTreeValid254_sound d r (off + 2 ^ d) h.2 (k - 2 ^ d) hk' (by omega)

/-- Fast `16 × 16` nested dispatch for `Fin 254` proofs (closed `Fin.ofNat` so `16*q+r` has zero FVars and reduces immediately!). -/
theorem fin254_by_16 (P : Fin 254 → Prop)
    (h : ∀ (q r : Nat), q < 16 → r < 16 → 16 * q + r < 254 → P (Fin.ofNat 254 (16 * q + r))) :
    ∀ i : Fin 254, P i := fun ⟨iv, hlt⟩ => by
  have hq : iv / 16 < 16 := by omega
  have hr : iv % 16 < 16 := Nat.mod_lt iv (by omega)
  have heq : 16 * (iv / 16) + iv % 16 = iv := Nat.div_add_mod iv 16
  have hlt' : 16 * (iv / 16) + iv % 16 < 254 := by omega
  have hres := h (iv / 16) (iv % 16) hq hr hlt'
  have hfin : Fin.ofNat 254 (16 * (iv / 16) + iv % 16) = ⟨iv, hlt⟩ := by
    apply Fin.ext; simp [Fin.ofNat, heq, Nat.mod_eq_of_lt hlt]
  exact hfin ▸ hres

/-- **ULTRA-FAST BASE-2048 KRONECKER GMP LINEAR INDEPENDENCE THEOREM (`k = 254`, `D = 255`, `N = 8` HEC, `p = 3`):**
    Proves exact linear independence over `ℤ` (hence `ℚ` and `ℝ`) of 254 realized 9-party graphs! -/
theorem mod3_kron254_implies_linear_indep
    (R : Fin 254 → Fin 255 → Nat) (cols : Fin 254 → Fin 255)
    (Rp : Fin 254 → Nat) (WTree : BTree 8)
    (h_W : ∀ j : Fin 254, checkPackLt3_254 8 (WTree.get (BitVec.ofNat 8 j.val)) 0 = true)
    (h_match : ∀ i : Fin 254,
      checkPackPow2_2048 8 (Rp i) 0 (fun c => if hc : c < 254 then R i (cols ⟨c, hc⟩) % 3 else 0) = true)
    (h_inv : ∀ i : Fin 254, checkKronWTree254 (Rp i) i.val 8 WTree 0 = true) :
    ∀ c : Fin 254 → Int,
      (∀ d : Fin 255, intListSum (fun i : Fin 254 => c i * (R i d : Int)) (List.finRange 254) = 0) →
      ∀ j : Fin 254, c j = 0 := by
  let wdig : Fin 254 → Fin 254 → Nat := fun c j =>
    ((WTree.get (BitVec.ofNat 8 j.val) / 2048 ^ (253 - c.val)) % 2048)
  apply mod_inv_implies_linear_indep (3 : Int) (by omega) (fun i d => (R i d : Int)) cols (fun c j => (wdig c j : Int))
  intro i j
  have hcast_fin : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
      natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
    intro n m hnm g; subst hnm; rfl
  have h256eq : (2 : Nat) ^ 8 = 254 + 2 := rfl
  have hRp_eq : Rp i = natListSum (fun c : Fin 254 => (R i (cols c) % 3) * 2048 ^ c.val) (List.finRange 254) := by
    have h256 := checkPackPow2_2048_sound 8 (Rp i) 0 (fun c => if hc : c < 254 then R i (cols ⟨c, hc⟩) % 3 else 0) (h_match i)
    rw [h256, hcast_fin (2 ^ 8) (254 + 2) h256eq, finRange_add 254 2, natListSum_append, natListSum_map, natListSum_map]
    have htail : natListSum (fun k : Fin 2 => (if hc : 0 + (254 + k.val) < 254 then R i (cols ⟨0 + (254 + k.val), hc⟩) % 3 else 0) * 2048 ^ (254 + k.val)) (List.finRange 2) = 0 := by
      apply natListSum_zero_fn; intro k _
      have hne : ¬ 254 + k.val < 254 := by omega
      simp only [Nat.zero_add, hne, ↓reduceDIte, Nat.zero_mul]
    rw [htail, Nat.add_zero]
    apply congrArg (fun fn => natListSum fn (List.finRange 254))
    funext c; simp [c.isLt]
  have hWj_s := checkPackLt3_254_sound 8 (WTree.get (BitVec.ofNat 8 j.val)) 0 (h_W j)
  have hWj_lt3 : ∀ c : Fin 254, wdig c j < 3 := by
    intro c
    have h := hWj_s.1 (253 - c.val) (by omega)
    have hlt : 0 + (253 - c.val) < 254 := by omega
    simp only [hlt, ↓reduceIte] at h
    exact h
  have hWj_eq : WTree.get (BitVec.ofNat 8 j.val) =
      natListSum (fun d : Fin 254 => wdig d j * 2048 ^ (253 - d.val)) (List.finRange 254) := by
    let wp := WTree.get (BitVec.ofNat 8 j.val)
    show wp = natListSum (fun d : Fin 254 => wdig d j * 2048 ^ (253 - d.val)) (List.finRange 254)
    have h256 : wp = natListSum (fun k : Fin (2 ^ 8) => ((wp / 2048 ^ k.val) % 2048) * 2048 ^ k.val) (List.finRange (2 ^ 8)) := hWj_s.2
    rw [h256, hcast_fin (2 ^ 8) (254 + 2) h256eq, finRange_add 254 2, natListSum_append, natListSum_map, natListSum_map]
    have htail : natListSum (fun k : Fin 2 => ((wp / 2048 ^ (254 + k.val)) % 2048) * 2048 ^ (254 + k.val)) (List.finRange 2) = 0 := by
      apply natListSum_zero_fn; intro k _
      have h := hWj_s.1 (254 + k.val) (by omega)
      have hge : ¬ 0 + (254 + k.val) < 254 := by omega
      simp only [hge, ↓reduceIte] at h
      simp [wp, h]
    rw [htail, Nat.add_zero]
    have hrev : ∀ (f : Fin 254 → Nat),
        natListSum f (List.finRange 254) =
        natListSum (fun d : Fin 254 => f ⟨253 - d.val, by omega⟩) (List.finRange 254) := by
      intro f
      have hsub : ∀ (m : Nat) (hm : m ≤ 254),
          natListSum (fun k : Fin m => f ⟨k.val, by omega⟩) (List.finRange m) =
          natListSum (fun k : Fin m => f ⟨m - 1 - k.val, by omega⟩) (List.finRange m) := by
        intro m hm
        induction m with
        | zero => rfl
        | succ m ih =>
          have h1 : natListSum (fun k : Fin (m + 1) => f ⟨k.val, by omega⟩) (List.finRange (m + 1)) =
                    natListSum (fun k : Fin m => f ⟨k.val, by omega⟩) (List.finRange m) + f ⟨m, by omega⟩ := by
            rw [finRange_add m 1, natListSum_append, natListSum_map, natListSum_map, finRange_one]
            simp [natListSum]
          have h2 : natListSum (fun k : Fin (m + 1) => f ⟨m + 1 - 1 - k.val, by omega⟩) (List.finRange (m + 1)) =
                    f ⟨m, by omega⟩ + natListSum (fun k : Fin m => f ⟨m - 1 - k.val, by omega⟩) (List.finRange m) := by
            rw [List.finRange_succ, natListSum, natListSum_map]
            congr 1
            apply congrArg (fun fn => natListSum fn (List.finRange m))
            funext k
            apply congrArg f; apply Fin.ext; simp only [Fin.val_succ]; omega
          rw [h1, h2, ih (by omega), Nat.add_comm]
      exact hsub 254 (Nat.le_refl 254)
    exact hrev (fun k : Fin 254 => ((wp / 2048 ^ k.val) % 2048) * 2048 ^ k.val)
  have hkron := kron254_dot_extract (fun c => R i (cols c) % 3) (fun d => wdig d j)
    (fun c => Nat.mod_lt _ (by omega)) hWj_lt3
  rw [← hRp_eq, ← hWj_eq] at hkron
  have hchk := checkKronWTree254_sound 8 WTree (Rp i) i.val 0 (h_inv i) j.val (by omega) (by omega)
  simp only [Nat.zero_add] at hchk
  rw [hkron] at hchk
  have hmod_sum :
      natListSum (fun c : Fin 254 => R i (cols c) * wdig c j) (List.finRange 254) % 3 =
      natListSum (fun c : Fin 254 => (R i (cols c) % 3) * wdig c j) (List.finRange 254) % 3 := by
    have hgen : ∀ (l : List (Fin 254)),
        natListSum (fun c => R i (cols c) * wdig c j) l % 3 =
        natListSum (fun c => (R i (cols c) % 3) * wdig c j) l % 3 := by
      intro l
      induction l with
      | nil => rfl
      | cons a tl ih =>
        simp only [natListSum]
        rw [Nat.add_mod, ih, ← Nat.add_mod]
        have hm : (R i (cols a) * wdig a j) % 3 = ((R i (cols a) % 3) * wdig a j) % 3 := by
          conv => lhs; rw [Nat.mul_mod]
          conv => rhs; rw [Nat.mul_mod, Nat.mod_mod]
        rw [Nat.add_mod, hm, ← Nat.add_mod]
    exact hgen (List.finRange 254)
  have hsum_int :
      intListSum (fun c : Fin 254 => (R i (cols c) : Int) * (wdig c j : Int)) (List.finRange 254) =
      ((natListSum (fun c : Fin 254 => R i (cols c) * wdig c j) (List.finRange 254) : Nat) : Int) := by
    rw [← intListSum_ofNat]
    apply intListSum_congr; intro c _; exact (Int.natCast_mul _ _).symm
  rw [hsum_int]
  change ((natListSum (fun c : Fin 254 => R i (cols c) * wdig c j) (List.finRange 254) : Nat) : Int) % ((3 : Nat) : Int) = _
  rw [← Int.natCast_emod, hmod_sum, hchk]
  by_cases h : i = j
  · subst h; simp
  · have hne : i.val ≠ j.val := fun hv => h (Fin.ext hv)
    simp [h, hne]

end HECArbitraryGraph

#print axioms HECArbitraryGraph.contraction_map_soundness
#print axioms HECArbitraryGraph.btree_contraction_soundness
#print axioms HECArbitraryGraph.weak_maxflow_mincut
#print axioms HECArbitraryGraph.mod_inv_implies_linear_indep
#print axioms HECArbitraryGraph.mod_inv_nat_implies_linear_indep
#print axioms HECArbitraryGraph.mod_inv_nat_rows_implies_linear_indep
#print axioms HECArbitraryGraph.mod_inv_btree62_implies_linear_indep
#print axioms HECArbitraryGraph.mod_inv_btree126_implies_linear_indep
#print axioms HECArbitraryGraph.isMinCut_permute_bdry
#print axioms HECArbitraryGraph.small_bulk_isMinCut
#print axioms HECArbitraryGraph.mod3_kron126_implies_linear_indep
#print axioms HECArbitraryGraph.mod3_kron254_implies_linear_indep
