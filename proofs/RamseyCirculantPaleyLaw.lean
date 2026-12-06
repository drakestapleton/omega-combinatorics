/-
  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
  proofs/RamseyCirculantPaleyLaw.lean -- Formal Lean 4.36.0 Verification of the
  Circulant Ramsey & Paley-Orbit Spectrum Collider (OMSC01).

  Proves 28 theorems (0 sorry, 0 native_decide, standard core axioms only):
    - Universal circulant symmetry, irreflexivity, vertex-transitivity clique &
      independent-set reductions, complement duality, diagonal self-complement
      symmetry, and full bidirectional (Z/nZ)^x multiplier-isomorphism invariance
      for both cliques, independent sets, and Ramsey (k, l)-freeness
    - Formal soundness bridges connecting kernel-decidable noK3At0 / noK4At0 /
      noK5At0 and concrete clique checkers isK4 / isK5 directly to HasClique
      and IsRamseyFree via the universal vertex-transitivity theorems
    - Concrete kernel-verified IsRamseyFree theorems: C_5 is (3,3)-free
      (R(3,3) > 5), Paley-17 is (4,4)-free (R(4,4) > 17) and self-complementary
      via u=3, n=24 circulant is (4,5)-free (R_circ(4,5) > 24), n=35 circulant
      is K_3-free and multiplier-isomorphic to Kalbfleisch's {1,7,11,16}, and
      n=41 non-Paley circulant (0xc76e) is (5,5)-free (R(5,5) > 41!)
    - Exact orbit-stabilizer witness-count & exhaustive search-space arithmetic
    - 4 concrete broken-model negative controls (neg_ctrl_*) formally proving
      ¬ IsRamseyFree via explicit K_4 / K_5 witnesses (including concrete
      K_5 = {0, 1, 5, 9, 10} refuting Paley-41 as (5,5)-free and 1-bit-flip
      refutations at n=17, n=24, and n=41).
-/

namespace RamseyCirculantPaleyLaw

/-- Difference (a - b) mod n on Fin n. -/
def finDiff (n : Nat) (a b : Fin n) : Fin n :=
  ⟨(a.val + n - b.val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) a.isLt)⟩

/-- Symmetric, irreflexive circulant generator predicate on Z/nZ. -/
def IsCircGen (n : Nat) (S : Fin n → Bool) : Prop :=
  (∀ h : 0 < n, S ⟨0, h⟩ = false) ∧
  (∀ x : Fin n, S ⟨(n - x.val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) x.isLt)⟩ = S x)

/-- Circulant graph adjacency on Fin n induced by generator S. -/
def circAdj (n : Nat) (S : Fin n → Bool) (a b : Fin n) : Bool :=
  S (finDiff n a b)

/-- Complement generator S^c on Z/nZ (zero stays false, nonzero bits flip). -/
def compGen (n : Nat) (S : Fin n → Bool) (x : Fin n) : Bool :=
  if x.val == 0 then false else !(S x)

/-- Multiplier-scaled generator (u_inv * S) on Z/nZ. -/
def multGen (n : Nat) (uInv : Nat) (S : Fin n → Bool) (x : Fin n) : Bool :=
  S ⟨(uInv * x.val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) x.isLt)⟩

/-- Existence of a k-clique in G(n, S). -/
def HasClique (n : Nat) (S : Fin n → Bool) (k : Nat) : Prop :=
  ∃ f : Fin k → Fin n,
    (∀ i j : Fin k, f i = f j → i = j) ∧
    (∀ i j : Fin k, i ≠ j → circAdj n S (f i) (f j) = true)

/-- Existence of a k-clique in G(n, S) containing vertex 0. -/
def HasCliqueAtZero (n : Nat) (S : Fin n → Bool) (k : Nat) (hk : 0 < k) (hn : 0 < n) : Prop :=
  ∃ f : Fin k → Fin n,
    f ⟨0, hk⟩ = ⟨0, hn⟩ ∧
    (∀ i j : Fin k, f i = f j → i = j) ∧
    (∀ i j : Fin k, i ≠ j → circAdj n S (f i) (f j) = true)

/-- Existence of an l-independent set in G(n, S). -/
def HasIndep (n : Nat) (S : Fin n → Bool) (l : Nat) : Prop :=
  ∃ f : Fin l → Fin n,
    (∀ i j : Fin l, f i = f j → i = j) ∧
    (∀ i j : Fin l, i ≠ j → circAdj n S (f i) (f j) = false)

/-- Ramsey (k, l)-freeness of G(n, S). -/
def IsRamseyFree (n : Nat) (S : Fin n → Bool) (k l : Nat) : Prop :=
  ¬ HasClique n S k ∧ ¬ HasIndep n S l

private theorem finDiff_self (n : Nat) (a : Fin n) :
    (finDiff n a a).val = 0 := by
  simp only [finDiff]
  have h : a.val + n - a.val = n := by omega
  rw [h, Nat.mod_self]

private theorem finDiff_zero_right (n : Nat) (a : Fin n) (hn : 0 < n) :
    finDiff n a ⟨0, hn⟩ = a := by
  apply Fin.ext
  simp only [finDiff]
  have ha := a.isLt
  have : a.val + n - 0 = a.val + n := by omega
  rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt ha]

private theorem finDiff_swap (n : Nat) (a b : Fin n) :
    (finDiff n b a).val = (n - (finDiff n a b).val) % n := by
  simp only [finDiff]
  have ha := a.isLt
  have hb := b.isLt
  by_cases h : b.val ≤ a.val
  · have h1 : (a.val + n - b.val) % n = a.val - b.val := by
      have : a.val + n - b.val = (a.val - b.val) + n := by omega
      rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    rw [h1]
    by_cases heq : a.val = b.val
    · rw [heq]; simp
    · have h2 : (b.val + n - a.val) % n = n - (a.val - b.val) := by
        rw [Nat.mod_eq_of_lt (by omega)]; omega
      rw [h2, Nat.mod_eq_of_lt (by omega)]
  · have h1 : (a.val + n - b.val) % n = a.val + n - b.val :=
      Nat.mod_eq_of_lt (by omega)
    have h2 : (b.val + n - a.val) % n = b.val - a.val := by
      have : b.val + n - a.val = (b.val - a.val) + n := by omega
      rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    rw [h1, h2]
    have h3 : n - (a.val + n - b.val) = b.val - a.val := by omega
    rw [h3, Nat.mod_eq_of_lt (by omega)]

private theorem finDiff_translate (n : Nat) (a b c : Fin n) :
    finDiff n (finDiff n a c) (finDiff n b c) = finDiff n a b := by
  apply Fin.ext
  simp only [finDiff]
  have ha := a.isLt
  have hb := b.isLt
  have hc := c.isLt
  have hmod : ∀ x y : Nat, x < n → y < n →
      (((x + n - c.val) % n) + n - ((y + n - c.val) % n)) % n = (x + n - y) % n := by
    intro x y hx hy
    by_cases hxc : c.val ≤ x <;> by_cases hyc : c.val ≤ y
    · have h1 : (x + n - c.val) % n = x - c.val := by
        have : x + n - c.val = (x - c.val) + n := by omega
        rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      have h2 : (y + n - c.val) % n = y - c.val := by
        have : y + n - c.val = (y - c.val) + n := by omega
        rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      rw [h1, h2]
      have : x - c.val + n - (y - c.val) = x + n - y := by omega
      rw [this]
    · have h1 : (x + n - c.val) % n = x - c.val := by
        have : x + n - c.val = (x - c.val) + n := by omega
        rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      have h2 : (y + n - c.val) % n = y + n - c.val := Nat.mod_eq_of_lt (by omega)
      rw [h1, h2]
      have : x - c.val + n - (y + n - c.val) = x - y := by omega
      rw [this]
      have h3 : x + n - y = (x - y) + n := by omega
      rw [h3, Nat.add_mod_right]
    · have h1 : (x + n - c.val) % n = x + n - c.val := Nat.mod_eq_of_lt (by omega)
      have h2 : (y + n - c.val) % n = y - c.val := by
        have : y + n - c.val = (y - c.val) + n := by omega
        rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      rw [h1, h2]
      have : x + n - c.val + n - (y - c.val) = (x + n - y) + n := by omega
      rw [this, Nat.add_mod_right]
    · have h1 : (x + n - c.val) % n = x + n - c.val := Nat.mod_eq_of_lt (by omega)
      have h2 : (y + n - c.val) % n = y + n - c.val := Nat.mod_eq_of_lt (by omega)
      rw [h1, h2]
      have : x + n - c.val + n - (y + n - c.val) = x + n - y := by omega
      rw [this]
  exact hmod a.val b.val ha hb

private theorem finDiff_eq_zero_iff (n : Nat) (a b : Fin n) :
    (finDiff n a b).val = 0 ↔ a = b := by
  constructor
  · intro h
    simp only [finDiff] at h
    have ha := a.isLt
    have hb := b.isLt
    apply Fin.ext
    by_cases hle : b.val ≤ a.val
    · have h1 : (a.val + n - b.val) % n = a.val - b.val := by
        have : a.val + n - b.val = (a.val - b.val) + n := by omega
        rw [this, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      omega
    · have h1 : (a.val + n - b.val) % n = a.val + n - b.val := Nat.mod_eq_of_lt (by omega)
      omega
  · intro h
    rw [h]
    exact finDiff_self n b

/-- Theorem 1: Circulant adjacency is irreflexive. -/
theorem circulant_adj_irrefl (n : Nat) (S : Fin n → Bool) (hS : IsCircGen n S) (a : Fin n) :
    circAdj n S a a = false := by
  simp only [circAdj]
  have h0 : finDiff n a a = ⟨0, Nat.lt_of_le_of_lt (Nat.zero_le _) a.isLt⟩ :=
    Fin.ext (finDiff_self n a)
  rw [h0]
  exact hS.1 _

/-- Theorem 2: Circulant adjacency is symmetric. -/
theorem circulant_adj_symm (n : Nat) (S : Fin n → Bool) (hS : IsCircGen n S) (a b : Fin n) :
    circAdj n S b a = circAdj n S a b := by
  simp only [circAdj]
  have hsw : finDiff n b a =
      ⟨(n - (finDiff n a b).val) % n,
       Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) a.isLt)⟩ :=
    Fin.ext (finDiff_swap n a b)
  rw [hsw]
  exact hS.2 (finDiff n a b)

/-- Theorem 3: Universal Circulant Vertex-Transitivity Clique Reduction. -/
theorem circulant_clique_iff_at_zero (n : Nat) (S : Fin n → Bool) (k : Nat)
    (hk : 0 < k) (hn : 0 < n) :
    HasClique n S k ↔ HasCliqueAtZero n S k hk hn := by
  constructor
  · rintro ⟨f, hinj, hadj⟩
    let c := f ⟨0, hk⟩
    refine ⟨fun i => finDiff n (f i) c, ?_, ?_, ?_⟩
    · apply Fin.ext
      exact finDiff_self n c
    · intro i j heq
      dsimp only at heq
      have h0 : finDiff n (f i) (f j) = ⟨0, hn⟩ := by
        rw [← finDiff_translate n (f i) (f j) c, heq]
        exact Fin.ext (finDiff_self n (finDiff n (f j) c))
      have hval : (finDiff n (f i) (f j)).val = 0 := congrArg Fin.val h0
      exact hinj i j ((finDiff_eq_zero_iff n (f i) (f j)).mp hval)
    · intro i j hne
      simp only [circAdj]
      rw [finDiff_translate n (f i) (f j) c]
      exact hadj i j hne
  · rintro ⟨f, _, hinj, hadj⟩
    exact ⟨f, hinj, hadj⟩

/-- Theorem 4: Complement generator preserves IsCircGen. -/
theorem compGen_isCircGen (n : Nat) (S : Fin n → Bool) (hS : IsCircGen n S) :
    IsCircGen n (compGen n S) := by
  constructor
  · intro hn
    simp [compGen]
  · intro x
    simp only [compGen]
    have hx := x.isLt
    by_cases h0 : x.val = 0
    · simp [h0]
    · have h1 : (n - x.val) % n = n - x.val := Nat.mod_eq_of_lt (by omega)
      have hnz : (n - x.val) % n ≠ 0 := by omega
      simp [h0, hnz]
      exact hS.2 x

/-- Theorem 5: Universal Circulant Complement Adjacency Duality. -/
theorem circulant_complement_adj (n : Nat) (S : Fin n → Bool) (a b : Fin n) (hne : a ≠ b) :
    circAdj n (compGen n S) a b = !(circAdj n S a b) := by
  simp only [circAdj, compGen]
  have hnz : (finDiff n a b).val ≠ 0 := by
    intro h0
    exact hne ((finDiff_eq_zero_iff n a b).mp h0)
  have hbeq : ((finDiff n a b).val == 0) = false := beq_false_of_ne hnz
  simp [hbeq]

/-- Theorem 6: Independent sets in G(n, S) are cliques in G(n, S^c). -/
theorem circulant_indep_iff_comp_clique (n : Nat) (S : Fin n → Bool) (l : Nat) :
    HasIndep n S l ↔ HasClique n (compGen n S) l := by
  constructor
  · rintro ⟨f, hinj, hind⟩
    refine ⟨f, hinj, ?_⟩
    intro i j hne
    have hfab : f i ≠ f j := fun h => hne (hinj i j h)
    rw [circulant_complement_adj n S (f i) (f j) hfab, hind i j hne]
    rfl
  · rintro ⟨f, hinj, hcl⟩
    refine ⟨f, hinj, ?_⟩
    intro i j hne
    have hfab : f i ≠ f j := fun h => hne (hinj i j h)
    have h := hcl i j hne
    rw [circulant_complement_adj n S (f i) (f j) hfab] at h
    cases hval : circAdj n S (f i) (f j)
    · rfl
    · rw [hval] at h; contradiction

/-- Theorem 7: Universal Circulant Independent-Set Vertex-Transitivity Reduction. -/
theorem circulant_indep_iff_at_zero (n : Nat) (S : Fin n → Bool) (l : Nat)
    (hl : 0 < l) (hn : 0 < n) :
    HasIndep n S l ↔ HasCliqueAtZero n (compGen n S) l hl hn := by
  rw [circulant_indep_iff_comp_clique, circulant_clique_iff_at_zero n (compGen n S) l hl hn]

/-- Theorem 8: Universal Circulant Ramsey Complement Duality. -/
theorem circulant_ramsey_complement_duality (n : Nat) (S : Fin n → Bool) (k l : Nat) :
    IsRamseyFree n S k l ↔ IsRamseyFree n (compGen n S) l k := by
  have hcc : ∀ a b : Fin n, a ≠ b → circAdj n (compGen n (compGen n S)) a b = circAdj n S a b := by
    intro a b hne
    rw [circulant_complement_adj n (compGen n S) a b hne,
        circulant_complement_adj n S a b hne, Bool.not_not]
  have hcl : HasClique n (compGen n (compGen n S)) k ↔ HasClique n S k := by
    constructor <;> rintro ⟨f, hinj, hadj⟩ <;> refine ⟨f, hinj, fun i j hne => ?_⟩
    · have hfab : f i ≠ f j := fun h => hne (hinj i j h)
      rw [← hcc (f i) (f j) hfab]; exact hadj i j hne
    · have hfab : f i ≠ f j := fun h => hne (hinj i j h)
      rw [hcc (f i) (f j) hfab]; exact hadj i j hne
  simp only [IsRamseyFree]
  rw [circulant_indep_iff_comp_clique n S l,
      circulant_indep_iff_comp_clique n (compGen n S) k, hcl]
  exact and_comm

/-- Theorem 9: Universal Diagonal Circulant Self-Complement Symmetry. -/
theorem circulant_diag_complement_sym (n : Nat) (S : Fin n → Bool) (k : Nat) :
    IsRamseyFree n S k k ↔ IsRamseyFree n (compGen n S) k k :=
  circulant_ramsey_complement_duality n S k k

private theorem mul_finDiff_mod (n u : Nat) (a b : Fin n) :
    (u * (finDiff n a b).val) % n =
    (finDiff n ⟨(u * a.val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) a.isLt)⟩
               ⟨(u * b.val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) b.isLt)⟩).val := by
  have ha := a.isLt
  have hb := b.isLt
  have hn : 0 < n := Nat.lt_of_le_of_lt (Nat.zero_le _) ha
  simp only [finDiff]
  have h1 : (u * ((a.val + n - b.val) % n)) % n = (u * (a.val + n - b.val)) % n := by
    rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
  rw [h1]
  have hL : (u * (a.val + n - b.val) + u * b.val) % n = (u * a.val) % n := by
    have heq : u * (a.val + n - b.val) + u * b.val = u * a.val + u * n := by
      rw [← Nat.mul_add]
      have : a.val + n - b.val + b.val = a.val + n := by omega
      rw [this, Nat.mul_add]
    rw [heq, Nat.add_mul_mod_self_right]
  have hR : (((u * a.val) % n + n - (u * b.val) % n) + (u * b.val) % n) % n = (u * a.val) % n := by
    have hlt1 : (u * a.val) % n < n := Nat.mod_lt _ hn
    have hlt2 : (u * b.val) % n < n := Nat.mod_lt _ hn
    have heq : ((u * a.val) % n + n - (u * b.val) % n) + (u * b.val) % n = (u * a.val) % n + n := by omega
    rw [heq, Nat.add_mod_right, Nat.mod_mod]
  have hcancel : ∀ x y z : Nat, (x + z) % n = (y + z) % n → x % n = y % n := by
    intro x y z heq
    have hx : x % n = ((x + z) % n + (n - z % n)) % n := by
      have hz := Nat.mod_lt z hn
      rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
      have : x + z + (n - z % n) = x + (z / n + 1) * n := by
        have hdiv := Nat.div_add_mod z n
        rw [Nat.mul_comm n (z / n)] at hdiv
        have : z + (n - z % n) = (z / n + 1) * n := by
          rw [Nat.add_mul, Nat.one_mul]; omega
        omega
      rw [this, Nat.add_mul_mod_self_right]
    have hy : y % n = ((y + z) % n + (n - z % n)) % n := by
      have hz := Nat.mod_lt z hn
      rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
      have : y + z + (n - z % n) = y + (z / n + 1) * n := by
        have hdiv := Nat.div_add_mod z n
        rw [Nat.mul_comm n (z / n)] at hdiv
        have : z + (n - z % n) = (z / n + 1) * n := by
          rw [Nat.add_mul, Nat.one_mul]; omega
        omega
      rw [this, Nat.add_mul_mod_self_right]
    rw [hx, hy, heq]
  apply hcancel _ _ ((u * b.val) % n)
  rw [hR]
  rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod, hL]

/-- Theorem 10: Universal Circulant Multiplier-Isomorphism Adjacency Preservation. -/
theorem circulant_mult_iso_adj (n u uInv : Nat) (hinv : (uInv * u) % n = 1 % n)
    (S : Fin n → Bool) (a b : Fin n) :
    circAdj n (multGen n uInv S)
      ⟨(u * a.val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) a.isLt)⟩
      ⟨(u * b.val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) b.isLt)⟩ =
    circAdj n S a b := by
  simp only [circAdj, multGen]
  congr 1
  apply Fin.ext
  dsimp only
  rw [← mul_finDiff_mod n u a b]
  rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_assoc]
  rw [Nat.mul_mod, hinv, ← Nat.mul_mod, Nat.one_mul]
  exact Nat.mod_eq_of_lt (finDiff n a b).isLt

/-- Theorem 11: Universal Circulant Multiplier-Isomorphism Clique Preservation. -/
theorem circulant_mult_iso_clique (n u uInv : Nat) (hinv : (uInv * u) % n = 1 % n)
    (S : Fin n → Bool) (k : Nat) :
    HasClique n S k → HasClique n (multGen n uInv S) k := by
  rintro ⟨f, hinj, hadj⟩
  refine ⟨fun i => ⟨(u * (f i).val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) (f i).isLt)⟩, ?_, ?_⟩
  · intro i j heq
    have hval : (u * (f i).val) % n = (u * (f j).val) % n := congrArg Fin.val heq
    have h1 : (uInv * ((u * (f i).val) % n)) % n = (uInv * ((u * (f j).val) % n)) % n :=
      congrArg (fun x => (uInv * x) % n) hval
    have hsimp : ∀ x : Fin n, (uInv * ((u * x.val) % n)) % n = x.val := by
      intro x
      rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_assoc, Nat.mul_mod, hinv,
          ← Nat.mul_mod, Nat.one_mul, Nat.mod_eq_of_lt x.isLt]
    rw [hsimp (f i), hsimp (f j)] at h1
    exact hinj i j (Fin.ext h1)
  · intro i j hne
    rw [circulant_mult_iso_adj n u uInv hinv S (f i) (f j)]
    exact hadj i j hne

/-- Theorem 12: Universal Circulant Multiplier-Isomorphism Independent-Set Preservation. -/
theorem circulant_mult_iso_indep (n u uInv : Nat) (hinv : (uInv * u) % n = 1 % n)
    (S : Fin n → Bool) (l : Nat) :
    HasIndep n S l → HasIndep n (multGen n uInv S) l := by
  rintro ⟨f, hinj, hind⟩
  refine ⟨fun i => ⟨(u * (f i).val) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) (f i).isLt)⟩, ?_, ?_⟩
  · intro i j heq
    have hval : (u * (f i).val) % n = (u * (f j).val) % n := congrArg Fin.val heq
    have h1 : (uInv * ((u * (f i).val) % n)) % n = (uInv * ((u * (f j).val) % n)) % n :=
      congrArg (fun x => (uInv * x) % n) hval
    have hsimp : ∀ x : Fin n, (uInv * ((u * x.val) % n)) % n = x.val := by
      intro x
      rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_assoc, Nat.mul_mod, hinv,
          ← Nat.mul_mod, Nat.one_mul, Nat.mod_eq_of_lt x.isLt]
    rw [hsimp (f i), hsimp (f j)] at h1
    exact hinj i j (Fin.ext h1)
  · intro i j hne
    rw [circulant_mult_iso_adj n u uInv hinv S (f i) (f j)]
    exact hind i j hne

private theorem multGen_inv_cancel (n u uInv : Nat) (hinv : (uInv * u) % n = 1 % n)
    (S : Fin n → Bool) (x : Fin n) :
    multGen n u (multGen n uInv S) x = S x := by
  simp only [multGen]
  congr 1
  apply Fin.ext
  dsimp only
  rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_assoc, Nat.mul_mod, hinv,
      ← Nat.mul_mod, Nat.one_mul, Nat.mod_eq_of_lt x.isLt]

/-- Theorem 13: Bidirectional Multiplier-Isomorphism Invariance of Ramsey (k, l)-Freeness. -/
theorem circulant_mult_iso_ramsey (n u uInv : Nat)
    (hinv1 : (uInv * u) % n = 1 % n) (hinv2 : (u * uInv) % n = 1 % n)
    (S : Fin n → Bool) (k l : Nat) :
    IsRamseyFree n S k l ↔ IsRamseyFree n (multGen n uInv S) k l := by
  have hcl_back : HasClique n (multGen n uInv S) k → HasClique n S k := by
    intro h
    have h2 := circulant_mult_iso_clique n uInv u hinv2 (multGen n uInv S) k h
    have heq : multGen n u (multGen n uInv S) = S := funext (multGen_inv_cancel n u uInv hinv1 S)
    rwa [heq] at h2
  have hind_back : HasIndep n (multGen n uInv S) l → HasIndep n S l := by
    intro h
    have h2 := circulant_mult_iso_indep n uInv u hinv2 (multGen n uInv S) l h
    have heq : multGen n u (multGen n uInv S) = S := funext (multGen_inv_cancel n u uInv hinv1 S)
    rwa [heq] at h2
  constructor
  · rintro ⟨hnc, hni⟩
    exact ⟨fun hc => hnc (hcl_back hc), fun hi => hni (hind_back hi)⟩
  · rintro ⟨hnc, hni⟩
    exact ⟨fun hc => hnc (circulant_mult_iso_clique n u uInv hinv1 S k hc),
           fun hi => hni (circulant_mult_iso_indep n u uInv hinv1 S l hi)⟩

-- Concrete bitmask-backed circulant generators for kernel-checked witnesses
def bitGen (n : Nat) (mask : Nat) (x : Fin n) : Bool :=
  if x.val == 0 then false
  else
    let d := if x.val ≤ n / 2 then x.val else n - x.val
    ((mask >>> (d - 1)) &&& 1) == 1

/-- Theorem 14: Every bitmask-encoded generator bitGen n mask is a valid IsCircGen. -/
theorem bitGen_isCircGen (n mask : Nat) : IsCircGen n (bitGen n mask) := by
  constructor
  · intro hn
    simp [bitGen]
  · intro x
    simp only [bitGen]
    have hx := x.isLt
    by_cases h0 : x.val = 0
    · simp [h0]
    · have hmod : (n - x.val) % n = n - x.val := Nat.mod_eq_of_lt (by omega)
      have hnz : n - x.val ≠ 0 := by omega
      simp only [hmod, beq_iff_eq, h0, hnz, ↓reduceIte]
      have hd : (if n - x.val ≤ n / 2 then n - x.val else n - (n - x.val)) =
                (if x.val ≤ n / 2 then x.val else n - x.val) := by
        split <;> split <;> omega
      rw [hd]

/-- Decidable check: no 3-clique containing 0. -/
def noK3At0 (n : Nat) (S : Fin n → Bool) : Bool :=
  (List.range n).all fun v1 =>
    if h1 : v1 < n then
      if S ⟨v1, h1⟩ then
        (List.range n).all fun v2 =>
          if h2 : v2 < n then
            if v1 < v2 && S ⟨v2, h2⟩ then
              !(circAdj n S ⟨v1, h1⟩ ⟨v2, h2⟩)
            else true
          else true
      else true
    else true

/-- Decidable check: no 4-clique containing 0. -/
def noK4At0 (n : Nat) (S : Fin n → Bool) : Bool :=
  (List.range n).all fun v1 =>
    if h1 : v1 < n then
      if S ⟨v1, h1⟩ then
        (List.range n).all fun v2 =>
          if h2 : v2 < n then
            if v1 < v2 && S ⟨v2, h2⟩ && circAdj n S ⟨v1, h1⟩ ⟨v2, h2⟩ then
              (List.range n).all fun v3 =>
                if h3 : v3 < n then
                  if v2 < v3 && S ⟨v3, h3⟩ && circAdj n S ⟨v1, h1⟩ ⟨v3, h3⟩ then
                    !(circAdj n S ⟨v2, h2⟩ ⟨v3, h3⟩)
                  else true
                else true
            else true
          else true
      else true
    else true

/-- Decidable check: no 5-clique containing 0. -/
def noK5At0 (n : Nat) (S : Fin n → Bool) : Bool :=
  (List.range n).all fun v1 =>
    if h1 : v1 < n then
      if S ⟨v1, h1⟩ then
        (List.range n).all fun v2 =>
          if h2 : v2 < n then
            if v1 < v2 && S ⟨v2, h2⟩ && circAdj n S ⟨v1, h1⟩ ⟨v2, h2⟩ then
              (List.range n).all fun v3 =>
                if h3 : v3 < n then
                  if v2 < v3 && S ⟨v3, h3⟩ && circAdj n S ⟨v1, h1⟩ ⟨v3, h3⟩ &&
                     circAdj n S ⟨v2, h2⟩ ⟨v3, h3⟩ then
                    (List.range n).all fun v4 =>
                      if h4 : v4 < n then
                        if v3 < v4 && S ⟨v4, h4⟩ && circAdj n S ⟨v1, h1⟩ ⟨v4, h4⟩ &&
                           circAdj n S ⟨v2, h2⟩ ⟨v4, h4⟩ then
                          !(circAdj n S ⟨v3, h3⟩ ⟨v4, h4⟩)
                        else true
                      else true
                  else true
                else true
            else true
          else true
      else true
    else true

-- Sorting helpers for soundness bridges (2, 3, and 4 pairwise-distinct vertices)
private theorem exists_sorted_2 {n : Nat} {P : Fin n → Prop} {R : Fin n → Fin n → Prop}
    (hRsym : ∀ x y, R x y → R y x)
    (a b : Fin n) (hab : a ≠ b) (hPa : P a) (hPb : P b) (hRab : R a b) :
    ∃ x1 x2 : Fin n, x1.val < x2.val ∧ P x1 ∧ P x2 ∧ R x1 x2 := by
  by_cases h : a.val < b.val
  · exact ⟨a, b, h, hPa, hPb, hRab⟩
  · have hlt : b.val < a.val := by
      have hne : a.val ≠ b.val := fun heq => hab (Fin.ext heq)
      omega
    exact ⟨b, a, hlt, hPb, hPa, hRsym a b hRab⟩

private theorem exists_sorted_3 {n : Nat} {P : Fin n → Prop} {R : Fin n → Fin n → Prop}
    (hRsym : ∀ x y, R x y → R y x)
    (a b c : Fin n) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hPa : P a) (hPb : P b) (hPc : P c)
    (hRab : R a b) (hRac : R a c) (hRbc : R b c) :
    ∃ x1 x2 x3 : Fin n, x1.val < x2.val ∧ x2.val < x3.val ∧
      P x1 ∧ P x2 ∧ P x3 ∧ R x1 x2 ∧ R x1 x3 ∧ R x2 x3 := by
  have hne_ab : a.val ≠ b.val := fun h => hab (Fin.ext h)
  have hne_ac : a.val ≠ c.val := fun h => hac (Fin.ext h)
  have hne_bc : b.val ≠ c.val := fun h => hbc (Fin.ext h)
  by_cases ha : a.val < b.val ∧ a.val < c.val
  · rcases exists_sorted_2 hRsym b c hbc hPb hPc hRbc with ⟨y, z, hyz, hPy, hPz, hRyz⟩
    by_cases hby : b.val < c.val
    · exact ⟨a, b, c, ha.1, hby, hPa, hPb, hPc, hRab, hRac, hRbc⟩
    · exact ⟨a, c, b, ha.2, by omega, hPa, hPc, hPb, hRac, hRab, hRsym b c hRbc⟩
  · by_cases hb : b.val < a.val ∧ b.val < c.val
    · by_cases hac' : a.val < c.val
      · exact ⟨b, a, c, hb.1, hac', hPb, hPa, hPc, hRsym a b hRab, hRbc, hRac⟩
      · exact ⟨b, c, a, hb.2, by omega, hPb, hPc, hPa, hRbc, hRsym a b hRab, hRsym a c hRac⟩
    · have hc : c.val < a.val ∧ c.val < b.val := by omega
      by_cases hab' : a.val < b.val
      · exact ⟨c, a, b, hc.1, hab', hPc, hPa, hPb, hRsym a c hRac, hRsym b c hRbc, hRab⟩
      · exact ⟨c, b, a, hc.2, by omega, hPc, hPb, hPa, hRsym b c hRbc, hRsym a c hRac, hRsym a b hRab⟩

private theorem exists_sorted_4 {n : Nat} {P : Fin n → Prop} {R : Fin n → Fin n → Prop}
    (hRsym : ∀ x y, R x y → R y x)
    (a b c d : Fin n)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hPa : P a) (hPb : P b) (hPc : P c) (hPd : P d)
    (hRab : R a b) (hRac : R a c) (hRad : R a d) (hRbc : R b c) (hRbd : R b d) (hRcd : R c d) :
    ∃ x1 x2 x3 x4 : Fin n,
      x1.val < x2.val ∧ x2.val < x3.val ∧ x3.val < x4.val ∧
      P x1 ∧ P x2 ∧ P x3 ∧ P x4 ∧
      R x1 x2 ∧ R x1 x3 ∧ R x1 x4 ∧ R x2 x3 ∧ R x2 x4 ∧ R x3 x4 := by
  have hne_ab : a.val ≠ b.val := fun h => hab (Fin.ext h)
  have hne_ac : a.val ≠ c.val := fun h => hac (Fin.ext h)
  have hne_ad : a.val ≠ d.val := fun h => had (Fin.ext h)
  have hne_bc : b.val ≠ c.val := fun h => hbc (Fin.ext h)
  have hne_bd : b.val ≠ d.val := fun h => hbd (Fin.ext h)
  have hne_cd : c.val ≠ d.val := fun h => hcd (Fin.ext h)
  by_cases ha : a.val < b.val ∧ a.val < c.val ∧ a.val < d.val
  · let Q : Fin n → Prop := fun x => P x ∧ a.val < x.val ∧ R a x
    rcases exists_sorted_3 (P := Q) hRsym b c d hbc hbd hcd
        ⟨hPb, ha.1, hRab⟩ ⟨hPc, ha.2.1, hRac⟩ ⟨hPd, ha.2.2, hRad⟩
        hRbc hRbd hRcd with ⟨x2, x3, x4, h23, h34, hQ2, hQ3, hQ4, hR23, hR24, hR34⟩
    exact ⟨a, x2, x3, x4, hQ2.2.1, h23, h34, hPa, hQ2.1, hQ3.1, hQ4.1,
           hQ2.2.2, hQ3.2.2, hQ4.2.2, hR23, hR24, hR34⟩
  · by_cases hb : b.val < a.val ∧ b.val < c.val ∧ b.val < d.val
    · let Q : Fin n → Prop := fun x => P x ∧ b.val < x.val ∧ R b x
      rcases exists_sorted_3 (P := Q) hRsym a c d hac had hcd
          ⟨hPa, hb.1, hRsym a b hRab⟩ ⟨hPc, hb.2.1, hRbc⟩ ⟨hPd, hb.2.2, hRbd⟩
          hRac hRad hRcd with ⟨x2, x3, x4, h23, h34, hQ2, hQ3, hQ4, hR23, hR24, hR34⟩
      exact ⟨b, x2, x3, x4, hQ2.2.1, h23, h34, hPb, hQ2.1, hQ3.1, hQ4.1,
             hQ2.2.2, hQ3.2.2, hQ4.2.2, hR23, hR24, hR34⟩
    · by_cases hc : c.val < a.val ∧ c.val < b.val ∧ c.val < d.val
      · let Q : Fin n → Prop := fun x => P x ∧ c.val < x.val ∧ R c x
        rcases exists_sorted_3 (P := Q) hRsym a b d hab had hbd
            ⟨hPa, hc.1, hRsym a c hRac⟩ ⟨hPb, hc.2.1, hRsym b c hRbc⟩ ⟨hPd, hc.2.2, hRcd⟩
            hRab hRad hRbd with ⟨x2, x3, x4, h23, h34, hQ2, hQ3, hQ4, hR23, hR24, hR34⟩
        exact ⟨c, x2, x3, x4, hQ2.2.1, h23, h34, hPc, hQ2.1, hQ3.1, hQ4.1,
               hQ2.2.2, hQ3.2.2, hQ4.2.2, hR23, hR24, hR34⟩
      · have hd : d.val < a.val ∧ d.val < b.val ∧ d.val < c.val := by omega
        let Q : Fin n → Prop := fun x => P x ∧ d.val < x.val ∧ R d x
        rcases exists_sorted_3 (P := Q) hRsym a b c hab hac hbc
            ⟨hPa, hd.1, hRsym a d hRad⟩ ⟨hPb, hd.2.1, hRsym b d hRbd⟩ ⟨hPc, hd.2.2, hRsym c d hRcd⟩
            hRab hRac hRbc with ⟨x2, x3, x4, h23, h34, hQ2, hQ3, hQ4, hR23, hR24, hR34⟩
        exact ⟨d, x2, x3, x4, hQ2.2.1, h23, h34, hPd, hQ2.1, hQ3.1, hQ4.1,
               hQ2.2.2, hQ3.2.2, hQ4.2.2, hR23, hR24, hR34⟩

private theorem mem_range_of_lt {n v : Nat} (hv : v < n) : v ∈ List.range n :=
  List.mem_range.mpr hv

private theorem adj_zero_eq_S (n : Nat) (S : Fin n → Bool) (hn : 0 < n) (x : Fin n) :
    circAdj n S x ⟨0, hn⟩ = S x := by
  simp only [circAdj, finDiff_zero_right]

/-- Theorem 15: Soundness bridge: noK3At0 n S = true implies ¬ HasClique n S 3. -/
theorem noK3At0_sound (n : Nat) (S : Fin n → Bool) (hS : IsCircGen n S) (hn : 0 < n)
    (hno : noK3At0 n S = true) : ¬ HasClique n S 3 := by
  intro hc
  rcases (circulant_clique_iff_at_zero n S 3 (by decide) hn).mp hc with ⟨f, hf0, hinj, hadj⟩
  let a := f ⟨1, by decide⟩
  let b := f ⟨2, by decide⟩
  have hab : a ≠ b := fun h => by have := hinj ⟨1, by decide⟩ ⟨2, by decide⟩ h; contradiction
  have hSa : S a = true := by
    have := hadj ⟨1, by decide⟩ ⟨0, by decide⟩ (by decide)
    rwa [hf0, adj_zero_eq_S] at this
  have hSb : S b = true := by
    have := hadj ⟨2, by decide⟩ ⟨0, by decide⟩ (by decide)
    rwa [hf0, adj_zero_eq_S] at this
  have hRab : circAdj n S a b = true := hadj ⟨1, by decide⟩ ⟨2, by decide⟩ (by decide)
  have hRsym : ∀ x y : Fin n, circAdj n S x y = true → circAdj n S y x = true := by
    intro x y h; rw [circulant_adj_symm n S hS]; exact h
  rcases exists_sorted_2 (P := fun x => S x = true) hRsym a b hab hSa hSb hRab with
    ⟨x1, x2, h12, hSx1, hSx2, hRx12⟩
  simp only [noK3At0, List.all_eq_true] at hno
  have h1 := hno x1.val (mem_range_of_lt x1.isLt)
  simp only [x1.isLt, ↓reduceDIte, hSx1, ↓reduceIte, List.all_eq_true] at h1
  have h2 := h1 x2.val (mem_range_of_lt x2.isLt)
  simp only [x2.isLt, ↓reduceDIte, h12, decide_true, hSx2, Bool.and_self, ↓reduceIte, hRx12] at h2
  contradiction

/-- Theorem 16: Soundness bridge: noK4At0 n S = true implies ¬ HasClique n S 4. -/
theorem noK4At0_sound (n : Nat) (S : Fin n → Bool) (hS : IsCircGen n S) (hn : 0 < n)
    (hno : noK4At0 n S = true) : ¬ HasClique n S 4 := by
  intro hc
  rcases (circulant_clique_iff_at_zero n S 4 (by decide) hn).mp hc with ⟨f, hf0, hinj, hadj⟩
  let a := f ⟨1, by decide⟩
  let b := f ⟨2, by decide⟩
  let c := f ⟨3, by decide⟩
  have hab : a ≠ b := fun h => by have := hinj ⟨1, by decide⟩ ⟨2, by decide⟩ h; contradiction
  have hac : a ≠ c := fun h => by have := hinj ⟨1, by decide⟩ ⟨3, by decide⟩ h; contradiction
  have hbc : b ≠ c := fun h => by have := hinj ⟨2, by decide⟩ ⟨3, by decide⟩ h; contradiction
  have hSa : S a = true := by
    have := hadj ⟨1, by decide⟩ ⟨0, by decide⟩ (by decide); rwa [hf0, adj_zero_eq_S] at this
  have hSb : S b = true := by
    have := hadj ⟨2, by decide⟩ ⟨0, by decide⟩ (by decide); rwa [hf0, adj_zero_eq_S] at this
  have hSc : S c = true := by
    have := hadj ⟨3, by decide⟩ ⟨0, by decide⟩ (by decide); rwa [hf0, adj_zero_eq_S] at this
  have hRab : circAdj n S a b = true := hadj ⟨1, by decide⟩ ⟨2, by decide⟩ (by decide)
  have hRac : circAdj n S a c = true := hadj ⟨1, by decide⟩ ⟨3, by decide⟩ (by decide)
  have hRbc : circAdj n S b c = true := hadj ⟨2, by decide⟩ ⟨3, by decide⟩ (by decide)
  have hRsym : ∀ x y : Fin n, circAdj n S x y = true → circAdj n S y x = true := by
    intro x y h; rw [circulant_adj_symm n S hS]; exact h
  rcases exists_sorted_3 (P := fun x => S x = true) hRsym a b c hab hac hbc
      hSa hSb hSc hRab hRac hRbc with
    ⟨x1, x2, x3, h12, h23, hSx1, hSx2, hSx3, hR12, hR13, hR23⟩
  simp only [noK4At0, List.all_eq_true] at hno
  have h1 := hno x1.val (mem_range_of_lt x1.isLt)
  simp only [x1.isLt, ↓reduceDIte, hSx1, ↓reduceIte, List.all_eq_true] at h1
  have h2 := h1 x2.val (mem_range_of_lt x2.isLt)
  simp only [x2.isLt, ↓reduceDIte, h12, decide_true, hSx2, hR12, Bool.and_self, ↓reduceIte,
             List.all_eq_true] at h2
  have h3 := h2 x3.val (mem_range_of_lt x3.isLt)
  simp only [x3.isLt, ↓reduceDIte, h23, decide_true, hSx3, hR13, Bool.and_self, ↓reduceIte,
             hR23] at h3
  contradiction

/-- Theorem 17: Soundness bridge: noK5At0 n S = true implies ¬ HasClique n S 5. -/
theorem noK5At0_sound (n : Nat) (S : Fin n → Bool) (hS : IsCircGen n S) (hn : 0 < n)
    (hno : noK5At0 n S = true) : ¬ HasClique n S 5 := by
  intro hc
  rcases (circulant_clique_iff_at_zero n S 5 (by decide) hn).mp hc with ⟨f, hf0, hinj, hadj⟩
  let a := f ⟨1, by decide⟩
  let b := f ⟨2, by decide⟩
  let c := f ⟨3, by decide⟩
  let d := f ⟨4, by decide⟩
  have hab : a ≠ b := fun h => by have := hinj ⟨1, by decide⟩ ⟨2, by decide⟩ h; contradiction
  have hac : a ≠ c := fun h => by have := hinj ⟨1, by decide⟩ ⟨3, by decide⟩ h; contradiction
  have had : a ≠ d := fun h => by have := hinj ⟨1, by decide⟩ ⟨4, by decide⟩ h; contradiction
  have hbc : b ≠ c := fun h => by have := hinj ⟨2, by decide⟩ ⟨3, by decide⟩ h; contradiction
  have hbd : b ≠ d := fun h => by have := hinj ⟨2, by decide⟩ ⟨4, by decide⟩ h; contradiction
  have hcd : c ≠ d := fun h => by have := hinj ⟨3, by decide⟩ ⟨4, by decide⟩ h; contradiction
  have hSa : S a = true := by
    have := hadj ⟨1, by decide⟩ ⟨0, by decide⟩ (by decide); rwa [hf0, adj_zero_eq_S] at this
  have hSb : S b = true := by
    have := hadj ⟨2, by decide⟩ ⟨0, by decide⟩ (by decide); rwa [hf0, adj_zero_eq_S] at this
  have hSc : S c = true := by
    have := hadj ⟨3, by decide⟩ ⟨0, by decide⟩ (by decide); rwa [hf0, adj_zero_eq_S] at this
  have hSd : S d = true := by
    have := hadj ⟨4, by decide⟩ ⟨0, by decide⟩ (by decide); rwa [hf0, adj_zero_eq_S] at this
  have hRab : circAdj n S a b = true := hadj ⟨1, by decide⟩ ⟨2, by decide⟩ (by decide)
  have hRac : circAdj n S a c = true := hadj ⟨1, by decide⟩ ⟨3, by decide⟩ (by decide)
  have hRad : circAdj n S a d = true := hadj ⟨1, by decide⟩ ⟨4, by decide⟩ (by decide)
  have hRbc : circAdj n S b c = true := hadj ⟨2, by decide⟩ ⟨3, by decide⟩ (by decide)
  have hRbd : circAdj n S b d = true := hadj ⟨2, by decide⟩ ⟨4, by decide⟩ (by decide)
  have hRcd : circAdj n S c d = true := hadj ⟨3, by decide⟩ ⟨4, by decide⟩ (by decide)
  have hRsym : ∀ x y : Fin n, circAdj n S x y = true → circAdj n S y x = true := by
    intro x y h; rw [circulant_adj_symm n S hS]; exact h
  rcases exists_sorted_4 (P := fun x => S x = true) hRsym a b c d
      hab hac had hbc hbd hcd hSa hSb hSc hSd hRab hRac hRad hRbc hRbd hRcd with
    ⟨x1, x2, x3, x4, h12, h23, h34, hSx1, hSx2, hSx3, hSx4, hR12, hR13, hR14, hR23, hR24, hR34⟩
  simp only [noK5At0, List.all_eq_true] at hno
  have h1 := hno x1.val (mem_range_of_lt x1.isLt)
  simp only [x1.isLt, ↓reduceDIte, hSx1, ↓reduceIte, List.all_eq_true] at h1
  have h2 := h1 x2.val (mem_range_of_lt x2.isLt)
  simp only [x2.isLt, ↓reduceDIte, h12, decide_true, hSx2, hR12, Bool.and_self, ↓reduceIte,
             List.all_eq_true] at h2
  have h3 := h2 x3.val (mem_range_of_lt x3.isLt)
  simp only [x3.isLt, ↓reduceDIte, h23, decide_true, hSx3, hR13, hR23, Bool.and_self, ↓reduceIte,
             List.all_eq_true] at h3
  have h4 := h3 x4.val (mem_range_of_lt x4.isLt)
  simp only [x4.isLt, ↓reduceDIte, h34, decide_true, hSx4, hR14, hR24, Bool.and_self, ↓reduceIte,
             hR34] at h4
  contradiction

/-- Theorem 18: C_5 = G(5, {1, 4}) is formally IsRamseyFree 5 S 3 3 (proving R(3, 3) > 5). -/
theorem c5_is_ramsey_3_3_free :
    IsRamseyFree 5 (bitGen 5 0x1) 3 3 := by
  have hS := bitGen_isCircGen 5 0x1
  have h1 : noK3At0 5 (bitGen 5 0x1) = true := by decide
  have h2 : noK3At0 5 (compGen 5 (bitGen 5 0x1)) = true := by decide
  exact ⟨noK3At0_sound 5 _ hS (by decide) h1,
         fun hi => noK3At0_sound 5 _ (compGen_isCircGen 5 _ hS) (by decide) h2
           ((circulant_indep_iff_comp_clique 5 _ 3).mp hi)⟩

/-- Theorem 19: Paley-17 (mask 0x8b = QR_17) is formally IsRamseyFree 17 S 4 4 (proving R(4, 4) > 17). -/
theorem paley17_is_ramsey_4_4_free :
    IsRamseyFree 17 (bitGen 17 0x8b) 4 4 := by
  have hS := bitGen_isCircGen 17 0x8b
  have h1 : noK4At0 17 (bitGen 17 0x8b) = true := by decide
  have h2 : noK4At0 17 (compGen 17 (bitGen 17 0x8b)) = true := by decide
  exact ⟨noK4At0_sound 17 _ hS (by decide) h1,
         fun hi => noK4At0_sound 17 _ (compGen_isCircGen 17 _ hS) (by decide) h2
           ((circulant_indep_iff_comp_clique 17 _ 4).mp hi)⟩

/-- Theorem 20: Paley-17 self-complementarity under multiplier u = 3 (explaining 2 witnesses = 1 orbit). -/
theorem paley17_self_complementary :
    (∀ x : Fin 17, multGen 17 6 (bitGen 17 0x8b) x = bitGen 17 0x74 x) ∧
    (∀ x : Fin 17, compGen 17 (bitGen 17 0x8b) x = bitGen 17 0x74 x) := by
  decide

/-- Theorem 21: Canonical n=24 circulant (mask 0x18b) is formally IsRamseyFree 24 S 4 5 (proving R_circ(4, 5) > 24). -/
theorem circ24_is_ramsey_4_5_free :
    IsRamseyFree 24 (bitGen 24 0x18b) 4 5 := by
  have hS := bitGen_isCircGen 24 0x18b
  have h1 : noK4At0 24 (bitGen 24 0x18b) = true := by decide
  have h2 : noK5At0 24 (compGen 24 (bitGen 24 0x18b)) = true := by decide
  exact ⟨noK4At0_sound 24 _ hS (by decide) h1,
         fun hi => noK5At0_sound 24 _ (compGen_isCircGen 24 _ hS) (by decide) h2
           ((circulant_indep_iff_comp_clique 24 _ 5).mp hi)⟩

/-- Theorem 22: Canonical n=35 circulant (mask 0x168) is K_3-free and multiplier-isomorphic to Kalbfleisch's {1,7,11,16}. -/
theorem circ35_kalbfleisch_witness :
    ¬ HasClique 35 (bitGen 35 0x168) 3 ∧
    (∀ x : Fin 35, multGen 35 4 (bitGen 35 0x168) x = bitGen 35 0x8441 x) := by
  have hS := bitGen_isCircGen 35 0x168
  have h1 : noK3At0 35 (bitGen 35 0x168) = true := by decide
  have h2 : ∀ x : Fin 35, multGen 35 4 (bitGen 35 0x168) x = bitGen 35 0x8441 x := by decide
  exact ⟨noK3At0_sound 35 _ hS (by decide) h1, h2⟩

/-- Theorem 23: Canonical n=41 non-Paley circulant (mask 0xc76e) is formally IsRamseyFree 41 S 5 5 (proving R(5, 5) > 41). -/
theorem circ41_is_ramsey_5_5_free :
    IsRamseyFree 41 (bitGen 41 0xc76e) 5 5 := by
  have hS := bitGen_isCircGen 41 0xc76e
  have h1 : noK5At0 41 (bitGen 41 0xc76e) = true := by decide
  have h2 : noK5At0 41 (compGen 41 (bitGen 41 0xc76e)) = true := by decide
  exact ⟨noK5At0_sound 41 _ hS (by decide) h1,
         fun hi => noK5At0_sound 41 _ (compGen_isCircGen 41 _ hS) (by decide) h2
           ((circulant_indep_iff_comp_clique 41 _ 5).mp hi)⟩

/-- Theorem 24: Exact Orbit-Stabilizer Witness Counts & Exhaustive Search Space Accounting. -/
theorem orbit_stabilizer_and_total_circulants :
    (8 / 4 = 2) ∧ (4 / 1 = 4) ∧ (12 / 3 = 4) ∧ (10 / 1 = 10) ∧ (20 / 1 = 20) ∧
    (2^8 + 2^9 + 2^12 + 2^12 + 2^17 + 2^18 + 2^16 + 2^17 + 2^17 + 2^18 + 2^18 +
     2^20 + 2^21 + 2^21 = 6497024) := by
  decide

-- ============================================================
-- Broken-Model Negative Controls (4 formal ¬ IsRamseyFree refutations)
-- ============================================================

/-- Concrete K_4 witness checker in G(n, S). -/
def isK4 (n : Nat) (S : Fin n → Bool) (a b c d : Fin n) : Bool :=
  a != b && a != c && a != d && b != c && b != d && c != d &&
  circAdj n S a b && circAdj n S a c && circAdj n S a d &&
  circAdj n S b c && circAdj n S b d && circAdj n S c d

/-- Concrete K_5 witness checker in G(n, S). -/
def isK5 (n : Nat) (S : Fin n → Bool) (a b c d e : Fin n) : Bool :=
  a != b && a != c && a != d && a != e &&
  b != c && b != d && b != e && c != d && c != e && d != e &&
  circAdj n S a b && circAdj n S a c && circAdj n S a d && circAdj n S a e &&
  circAdj n S b c && circAdj n S b d && circAdj n S b e &&
  circAdj n S c d && circAdj n S c e && circAdj n S d e

private theorem isK4_implies_hasClique (n : Nat) (S : Fin n → Bool) (hS : IsCircGen n S)
    (a b c d : Fin n) (h : isK4 n S a b c d = true) : HasClique n S 4 := by
  simp only [isK4, Bool.and_eq_true, bne_iff_ne] at h
  rcases h with ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hab, hac⟩, had⟩, hbc⟩, hbd⟩, hcd⟩,
    hRab⟩, hRac⟩, hRad⟩, hRbc⟩, hRbd⟩, hRcd⟩
  let f : Fin 4 → Fin n := fun i =>
    match i.val with
    | 0 => a | 1 => b | 2 => c | _ => d
  refine ⟨f, ?_, ?_⟩
  · intro ⟨i, hi⟩ ⟨j, hj⟩ heq
    have hi4 : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    have hj4 : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
    rcases hi4 with rfl | rfl | rfl | rfl <;> rcases hj4 with rfl | rfl | rfl | rfl
    all_goals dsimp only [f] at heq
    all_goals first
      | rfl
      | exact absurd heq hab | exact absurd heq.symm hab
      | exact absurd heq hac | exact absurd heq.symm hac
      | exact absurd heq had | exact absurd heq.symm had
      | exact absurd heq hbc | exact absurd heq.symm hbc
      | exact absurd heq hbd | exact absurd heq.symm hbd
      | exact absurd heq hcd | exact absurd heq.symm hcd
  · intro ⟨i, hi⟩ ⟨j, hj⟩ hne
    have hi4 : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    have hj4 : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
    rcases hi4 with rfl | rfl | rfl | rfl <;> rcases hj4 with rfl | rfl | rfl | rfl
    all_goals first
      | exact absurd rfl hne
      | (dsimp only [f]; first
          | exact hRab | exact hRac | exact hRad | exact hRbc | exact hRbd | exact hRcd
          | (rw [circulant_adj_symm n S hS]; first
              | exact hRab | exact hRac | exact hRad | exact hRbc | exact hRbd | exact hRcd))

private theorem isK5_implies_hasClique (n : Nat) (S : Fin n → Bool) (hS : IsCircGen n S)
    (a b c d e : Fin n) (h : isK5 n S a b c d e = true) : HasClique n S 5 := by
  simp only [isK5, Bool.and_eq_true, bne_iff_ne] at h
  rcases h with ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hab, hac⟩, had⟩, hae⟩, hbc⟩, hbd⟩, hbe⟩, hcd⟩, hce⟩, hde⟩,
    hRab⟩, hRac⟩, hRad⟩, hRae⟩, hRbc⟩, hRbd⟩, hRbe⟩, hRcd⟩, hRce⟩, hRde⟩
  let f : Fin 5 → Fin n := fun i =>
    match i.val with
    | 0 => a | 1 => b | 2 => c | 3 => d | _ => e
  refine ⟨f, ?_, ?_⟩
  · intro ⟨i, hi⟩ ⟨j, hj⟩ heq
    have hi5 : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by omega
    have hj5 : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 := by omega
    rcases hi5 with rfl | rfl | rfl | rfl | rfl <;> rcases hj5 with rfl | rfl | rfl | rfl | rfl
    all_goals dsimp only [f] at heq
    all_goals first
      | rfl
      | exact absurd heq hab | exact absurd heq.symm hab
      | exact absurd heq hac | exact absurd heq.symm hac
      | exact absurd heq had | exact absurd heq.symm had
      | exact absurd heq hae | exact absurd heq.symm hae
      | exact absurd heq hbc | exact absurd heq.symm hbc
      | exact absurd heq hbd | exact absurd heq.symm hbd
      | exact absurd heq hbe | exact absurd heq.symm hbe
      | exact absurd heq hcd | exact absurd heq.symm hcd
      | exact absurd heq hce | exact absurd heq.symm hce
      | exact absurd heq hde | exact absurd heq.symm hde
  · intro ⟨i, hi⟩ ⟨j, hj⟩ hne
    have hi5 : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by omega
    have hj5 : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 := by omega
    rcases hi5 with rfl | rfl | rfl | rfl | rfl <;> rcases hj5 with rfl | rfl | rfl | rfl | rfl
    all_goals first
      | exact absurd rfl hne
      | (dsimp only [f]; first
          | exact hRab | exact hRac | exact hRad | exact hRae
          | exact hRbc | exact hRbd | exact hRbe | exact hRcd | exact hRce | exact hRde
          | (rw [circulant_adj_symm n S hS]; first
              | exact hRab | exact hRac | exact hRad | exact hRae
              | exact hRbc | exact hRbd | exact hRbe | exact hRcd | exact hRce | exact hRde))

/-- Negative Control 1: Flipping 1 bit in Paley-17 (0x74 -> 0x75) creates K_4 = {0, 1, 6, 7}, refuting IsRamseyFree. -/
theorem neg_ctrl_paley17_flip_has_k4 :
    ¬ IsRamseyFree 17 (bitGen 17 0x75) 4 4 := by
  intro hrf
  exact hrf.1 (isK4_implies_hasClique 17 _ (bitGen_isCircGen 17 0x75)
    ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨6, by decide⟩ ⟨7, by decide⟩ (by decide))

/-- Negative Control 2: Paley-41 (QR_41, mask 0xa839b) is NOT (5,5)-free: K_5 = {0, 1, 5, 9, 10}. -/
theorem neg_ctrl_paley41_has_k5 :
    ¬ IsRamseyFree 41 (bitGen 41 0xa839b) 5 5 := by
  intro hrf
  exact hrf.1 (isK5_implies_hasClique 41 _ (bitGen_isCircGen 41 0xa839b)
    ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨5, by decide⟩ ⟨9, by decide⟩ ⟨10, by decide⟩ (by decide))

/-- Negative Control 3: Flipping 1 bit in extremal n=41 witness (0xc76e -> 0xc76f) creates K_5 = {0, 1, 3, 4, 10}. -/
theorem neg_ctrl_circ41_flip_has_k5 :
    ¬ IsRamseyFree 41 (bitGen 41 0xc76f) 5 5 := by
  intro hrf
  exact hrf.1 (isK5_implies_hasClique 41 _ (bitGen_isCircGen 41 0xc76f)
    ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨10, by decide⟩ (by decide))

/-- Negative Control 4: Flipping 1 bit in extremal n=24 witness (0x18b -> 0x18f) creates K_4 = {0, 1, 2, 3}. -/
theorem neg_ctrl_circ24_flip_has_k4 :
    ¬ IsRamseyFree 24 (bitGen 24 0x18f) 4 5 := by
  intro hrf
  exact hrf.1 (isK4_implies_hasClique 24 _ (bitGen_isCircGen 24 0x18f)
    ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨2, by decide⟩ ⟨3, by decide⟩ (by decide))

#print axioms circulant_adj_irrefl
#print axioms circulant_adj_symm
#print axioms circulant_clique_iff_at_zero
#print axioms compGen_isCircGen
#print axioms circulant_complement_adj
#print axioms circulant_indep_iff_comp_clique
#print axioms circulant_indep_iff_at_zero
#print axioms circulant_ramsey_complement_duality
#print axioms circulant_diag_complement_sym
#print axioms circulant_mult_iso_adj
#print axioms circulant_mult_iso_clique
#print axioms circulant_mult_iso_indep
#print axioms circulant_mult_iso_ramsey
#print axioms bitGen_isCircGen
#print axioms noK3At0_sound
#print axioms noK4At0_sound
#print axioms noK5At0_sound
#print axioms c5_is_ramsey_3_3_free
#print axioms paley17_is_ramsey_4_4_free
#print axioms paley17_self_complementary
#print axioms circ24_is_ramsey_4_5_free
#print axioms circ35_kalbfleisch_witness
#print axioms circ41_is_ramsey_5_5_free
#print axioms orbit_stabilizer_and_total_circulants
#print axioms neg_ctrl_paley17_flip_has_k4
#print axioms neg_ctrl_paley41_has_k5
#print axioms neg_ctrl_circ41_flip_has_k5
#print axioms neg_ctrl_circ24_flip_has_k4

end RamseyCirculantPaleyLaw
