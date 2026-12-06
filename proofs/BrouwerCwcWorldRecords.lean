/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
experiments/brouwer_cwc_records/BrouwerCwcWorldRecords.lean

Zero-Mathlib, purely kernel-reduced Lean 4.36.0 semantic proof certifying
live Dec 1, 2026 Brouwer constant-weight code A(n, d, w) world records discovered
by Pure Seeded OM-2 + live 48-SM Blackwell GB10 HMMA.16816.F32.BF16 collision search:
  1. A(30, 12, 15) >= 304  (beats live Brouwer 302sb, +2)
  2. A(32, 12, 13) >= 435  (beats live Brouwer 434,   +1)
  3. A(32, 12, 15) >= 630  (beats live Brouwer 629,   +1)

Proof structure (100% kernel-reduced, standard core logic only):
  * Canonical bitwise weight `weightN` & Hamming distance `hammingDistN`
  * Exact identity `hammingDistN n x y + 2 * overlapN n x y = weightN n x + weightN n y`
  * Permutation isometry (`applyPullback`), XOR coset isometry, coordinate-shortening isometry,
    Orbit-Isometry preservation, and Banded Self-Complementary Doubling soundness
  * Linearity & exhaustive minimum weight (>= 12) of the [32, 11, 12] extended dual BCH code
  * Exact O(M) certification of every BCH coset base + exhaustive kernel certification of
    all cross pairs (Ext x Base) and extension pairs (Ext x Ext)
  * 5 broken-model negative controls (`neg_ctrl_*`)
-/

set_option maxRecDepth 16384

namespace BrouwerCwcWorldRecords

-- ============================================================
-- 1. Canonical Bitwise Constant-Weight Code Semantics
-- ============================================================

def bitVal (x i : Nat) : Nat :=
  if x.testBit i then 1 else 0

def weightN : Nat → Nat → Nat
  | 0, _ => 0
  | n + 1, x => weightN n x + bitVal x n

def hammingDistN (n x y : Nat) : Nat :=
  weightN n (x ^^^ y)

def overlapN (n x y : Nat) : Nat :=
  weightN n (x &&& y)

/-- Canonical semantic predicate: C is an (n, d, w) constant-weight binary code. -/
def IsConstantWeightCode (n d w : Nat) (C : List Nat) : Prop :=
  (∀ x ∈ C, x < 2 ^ n ∧ weightN n x = w) ∧
  C.Pairwise (fun x y => x ≠ y ∧ d ≤ hammingDistN n x y)

-- ============================================================
-- 2. Fundamental Bitwise Identities & Isometries
-- ============================================================

theorem weightN_zero (n : Nat) : weightN n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ k ih => simp [weightN, bitVal, ih]

theorem hammingDistN_self (n x : Nat) : hammingDistN n x x = 0 := by
  unfold hammingDistN
  rw [Nat.xor_self]
  exact weightN_zero n

theorem bitVal_xor_add_two_and (x y i : Nat) :
    bitVal (x ^^^ y) i + 2 * bitVal (x &&& y) i = bitVal x i + bitVal y i := by
  simp only [bitVal, Nat.testBit_xor, Nat.testBit_and]
  cases x.testBit i <;> cases y.testBit i <;> rfl

theorem hammingDist_add_two_overlap (n x y : Nat) :
    hammingDistN n x y + 2 * overlapN n x y = weightN n x + weightN n y := by
  unfold hammingDistN overlapN
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [weightN]
    have hb := bitVal_xor_add_two_and x y k
    omega

theorem hammingDistN_comm (n x y : Nat) :
    hammingDistN n x y = hammingDistN n y x := by
  unfold hammingDistN
  rw [Nat.xor_comm]

theorem xor_coset_isometry (n e a b : Nat) :
    hammingDistN n (e ^^^ a) (e ^^^ b) = hammingDistN n a b := by
  unfold hammingDistN
  have h : (e ^^^ a) ^^^ (e ^^^ b) = a ^^^ b := by
    rw [Nat.xor_comm e a, Nat.xor_assoc, ← Nat.xor_assoc e e b, Nat.xor_self, Nat.zero_xor]
  rw [h]

theorem weightN_lt_pow2_of_eq (n x y : Nat)
    (h : ∀ i, i < n → x.testBit i = y.testBit i) :
    weightN n x = weightN n y := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [weightN, bitVal]
    rw [ih (fun i hi => h i (Nat.lt_succ_of_lt hi)), h k (Nat.lt_succ_self k)]

theorem weightN_eq_range_sum (n z : Nat) :
    weightN n z = ((List.range n).map (fun i => bitVal z i)).sum := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ← ih]
    simp [weightN]

theorem list_perm_sum_eq : ∀ {l1 l2 : List Nat}, l1.Perm l2 → l1.sum = l2.sum := by
  intro l1 l2 h
  induction h with
  | nil => rfl
  | cons a _ ih => simp [List.sum_cons, ih]
  | swap a b l => simp [List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact Eq.trans ih1 ih2

theorem nodup_map_of_inj_on {f : Nat → Nat} :
    ∀ (l : List Nat), l.Nodup → (∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) → (l.map f).Nodup := by
  intro l hnd hinj
  induction l with
  | nil => exact List.Pairwise.nil
  | cons a t ih =>
    rw [List.map_cons, List.nodup_cons]
    have hnd' := List.nodup_cons.mp hnd
    constructor
    · intro hmem
      rcases List.mem_map.mp hmem with ⟨b, hb, hfab⟩
      have hab : a = b := hinj a (List.mem_cons_self ..) b (List.mem_cons_of_mem a hb) hfab.symm
      subst hab
      exact hnd'.1 hb
    · exact ih hnd'.2 (fun u hu v hv => hinj u (List.mem_cons_of_mem a hu) v (List.mem_cons_of_mem a hv))

-- Permutation Isometry via pullback on n-bit coordinates
def applyPullbackAux (π : Nat → Nat) (x : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 =>
    let rest := applyPullbackAux π x k
    if x.testBit (π k) then rest ||| (1 <<< k) else rest

def applyPullback (n : Nat) (π : Nat → Nat) (x : Nat) : Nat :=
  applyPullbackAux π x n

theorem testBit_applyPullbackAux (π : Nat → Nat) (x k i : Nat) :
    (applyPullbackAux π x k).testBit i = (decide (i < k) && x.testBit (π i)) := by
  induction k with
  | zero => simp [applyPullbackAux]
  | succ m ih =>
    simp only [applyPullbackAux]
    split
    · next hxm =>
      rw [Nat.testBit_or, ih, Nat.testBit_shiftLeft]
      by_cases hi : i < m
      · have hne : ¬ (m ≤ i) := by omega
        have hlt : i < m + 1 := by omega
        simp [hi, hne, hlt]
      · by_cases heq : i = m
        · subst heq
          simp [hxm]
        · have hge : m ≤ i := by omega
          have hsub : i - m ≠ 0 := by omega
          have hlt2 : ¬ (i < m + 1) := by omega
          have h1 : (1 : Nat).testBit (i - m) = false := by
            cases hsub' : i - m with
            | zero => exact False.elim (hsub hsub')
            | succ d => simp [Nat.testBit_succ]
          simp [hi, hge, hlt2, h1]
    · next hxm =>
      rw [ih]
      by_cases hi : i < m
      · have hlt : i < m + 1 := by omega
        simp [hi, hlt]
      · by_cases heq : i = m
        · subst heq
          simp [hxm]
        · have hlt2 : ¬ (i < m + 1) := by omega
          simp [hi, hlt2]

theorem applyPullback_xor (n : Nat) (π : Nat → Nat) (x y : Nat) (i : Nat) (hi : i < n) :
    (applyPullback n π x ^^^ applyPullback n π y).testBit i =
    (applyPullback n π (x ^^^ y)).testBit i := by
  unfold applyPullback
  rw [Nat.testBit_xor, testBit_applyPullbackAux, testBit_applyPullbackAux,
      testBit_applyPullbackAux, Nat.testBit_xor]
  simp [hi]

theorem applyPullback_map_sum (n : Nat) (π : Nat → Nat) (x : Nat) :
    ∀ (S : List Nat), (∀ i ∈ S, i < n) →
      (S.map (fun i => bitVal (applyPullback n π x) i)).sum =
      ((S.map π).map (fun j => bitVal x j)).sum := by
  intro S hS
  induction S with
  | nil => rfl
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have ha : a < n := hS a (List.mem_cons_self ..)
    have hbit : bitVal (applyPullback n π x) a = bitVal x (π a) := by
      unfold bitVal applyPullback
      rw [testBit_applyPullbackAux]
      simp [ha]
    rw [hbit, ih (fun i hi => hS i (List.mem_cons_of_mem a hi))]

theorem applyPullback_weight_inv (n : Nat) (π σ : Nat → Nat)
    (hπ : ∀ i < n, π i < n) (hσ : ∀ i < n, σ i < n)
    (h1 : ∀ i < n, σ (π i) = i) (h2 : ∀ i < n, π (σ i) = i)
    (x : Nat) :
    weightN n (applyPullback n π x) = weightN n x := by
  rw [weightN_eq_range_sum, weightN_eq_range_sum]
  rw [applyPullback_map_sum n π x (List.range n) (fun i hi => List.mem_range.mp hi)]
  have hperm : ((List.range n).map π).Perm (List.range n) := by
    refine (List.perm_ext_iff_of_nodup ?_ List.nodup_range).mpr ?_
    · refine nodup_map_of_inj_on (List.range n) List.nodup_range ?_
      intro a ha b hb hab
      have ha' := List.mem_range.mp ha
      have hb' := List.mem_range.mp hb
      calc a = σ (π a) := (h1 a ha').symm
        _ = σ (π b) := by rw [hab]
        _ = b := h1 b hb'
    · intro j
      constructor
      · intro hj
        rcases List.mem_map.mp hj with ⟨i, hi, rfl⟩
        exact List.mem_range.mpr (hπ i (List.mem_range.mp hi))
      · intro hj
        have hj' := List.mem_range.mp hj
        exact List.mem_map.mpr ⟨σ j, List.mem_range.mpr (hσ j hj'), h2 j hj'⟩
  exact list_perm_sum_eq (hperm.map (fun j => bitVal x j))

theorem permutation_isometry (n : Nat) (π σ : Nat → Nat)
    (hπ : ∀ i < n, π i < n) (hσ : ∀ i < n, σ i < n)
    (h1 : ∀ i < n, σ (π i) = i) (h2 : ∀ i < n, π (σ i) = i)
    (x y : Nat) :
    hammingDistN n (applyPullback n π x) (applyPullback n π y) = hammingDistN n x y := by
  unfold hammingDistN
  rw [weightN_lt_pow2_of_eq n _ (applyPullback n π (x ^^^ y)) (applyPullback_xor n π x y)]
  exact applyPullback_weight_inv n π σ hπ hσ h1 h2 (x ^^^ y)

/-- Orbit Isometry Soundness: applying any coordinate-isometry group action g preserves
    code validity (length, constant weight w, and all pairwise distances >= d). -/
theorem orbit_isometry_preserves_code (n d w : Nat) (g : Nat → Nat)
    (hIso : ∀ x y, hammingDistN n (g x) (g y) = hammingDistN n x y)
    (hWt : ∀ x, x < 2 ^ n → g x < 2 ^ n ∧ weightN n (g x) = weightN n x)
    (hd : 1 ≤ d) (C : List Nat) (hC : IsConstantWeightCode n d w C) :
    IsConstantWeightCode n d w (C.map g) ∧ (C.map g).length = C.length := by
  constructor
  · constructor
    · intro z hz
      rcases List.mem_map.mp hz with ⟨x, hx, rfl⟩
      have hxv := hC.1 x hx
      have hgw := hWt x hxv.1
      exact ⟨hgw.1, by rw [hgw.2, hxv.2]⟩
    · rw [List.pairwise_map]
      refine hC.2.imp ?_
      intro x y ⟨_, hdist⟩
      have hgdist : d ≤ hammingDistN n (g x) (g y) := by rw [hIso]; exact hdist
      have hgne : g x ≠ g y := by
        intro heq
        rw [heq, hammingDistN_self] at hgdist
        omega
      exact ⟨hgne, hgdist⟩
  · exact List.length_map ..

/-- Banded Self-Complementary Doubling Soundness: if C is an (n, d, w) code with n = 2w
    and every pair (x, y) in C satisfies hammingDistN n x y + d <= n, then C ++ C.map comp
    is an (n, d, w) code of size 2 * C.length. -/
def compWord (n x : Nat) : Nat := ((2 ^ n) - 1) ^^^ x

theorem bitVal_compWord (n x i : Nat) (hi : i < n) :
    bitVal (compWord n x) i = 1 - bitVal x i := by
  unfold bitVal compWord
  rw [Nat.testBit_xor, Nat.testBit_two_pow_sub_one]
  simp only [hi, decide_true]
  cases x.testBit i <;> rfl

theorem weightN_compWord (n x : Nat) :
    weightN n (compWord n x) + weightN n x = n := by
  suffices h : ∀ k ≤ n, weightN k (compWord n x) + weightN k x = k from h n (Nat.le_refl n)
  intro k hk
  induction k with
  | zero => rfl
  | succ m ih =>
    simp only [weightN]
    have hm : m < n := by omega
    have hb := bitVal_compWord n x m hm
    have hbv : bitVal x m ≤ 1 := by unfold bitVal; cases x.testBit m <;> decide
    have ihm := ih (by omega)
    omega

theorem hammingDistN_comp_right (n x y : Nat) :
    hammingDistN n x (compWord n y) + hammingDistN n x y = n := by
  unfold hammingDistN
  have heq : ∀ i < n, (x ^^^ compWord n y).testBit i = (compWord n (x ^^^ y)).testBit i := by
    intro i hi
    unfold compWord
    rw [Nat.testBit_xor, Nat.testBit_xor, Nat.testBit_xor, Nat.testBit_xor, Nat.testBit_two_pow_sub_one]
    simp only [hi, decide_true]
    cases x.testBit i <;> cases y.testBit i <;> rfl
  rw [weightN_lt_pow2_of_eq n _ _ heq]
  exact weightN_compWord n (x ^^^ y)

theorem banded_doubling_sound (n d w : Nat) (h2w : n = 2 * w) (hd : 1 ≤ d)
    (C : List Nat) (hC : IsConstantWeightCode n d w C)
    (hBand : ∀ x ∈ C, ∀ y ∈ C, hammingDistN n x y + d ≤ n) :
    IsConstantWeightCode n d w (C ++ C.map (compWord n)) ∧
    (C ++ C.map (compWord n)).length = 2 * C.length := by
  constructor
  · constructor
    · intro z hz
      rcases List.mem_append.mp hz with hzC | hzM
      · exact hC.1 z hzC
      · rcases List.mem_map.mp hzM with ⟨x, hxC, rfl⟩
        have hx := hC.1 x hxC
        constructor
        · unfold compWord
          exact Nat.xor_lt_two_pow (by omega) hx.1
        · have hwc := weightN_compWord n x
          omega
    · rw [List.pairwise_append]
      refine ⟨hC.2, ?_, ?_⟩
      · rw [List.pairwise_map]
        refine hC.2.imp ?_
        intro x y ⟨hne, hdist⟩
        constructor
        · intro heq
          have h1 : compWord n (compWord n x) = compWord n (compWord n y) := congrArg (compWord n) heq
          have hinv : ∀ u, compWord n (compWord n u) = u := by
            intro u; unfold compWord
            rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
          rw [hinv, hinv] at h1
          exact hne h1
        · unfold hammingDistN compWord
          have hcc : ((2 ^ n - 1) ^^^ x) ^^^ ((2 ^ n - 1) ^^^ y) = x ^^^ y := by
            rw [Nat.xor_comm (2 ^ n - 1) x, Nat.xor_assoc, ← Nat.xor_assoc (2 ^ n - 1),
                Nat.xor_self, Nat.zero_xor]
          rw [hcc]
          exact hdist
      · intro x hxC z hzM
        rcases List.mem_map.mp hzM with ⟨y, hyC, rfl⟩
        have hb := hBand x hxC y hyC
        have hcr := hammingDistN_comp_right n x y
        have hdist : d ≤ hammingDistN n x (compWord n y) := by omega
        constructor
        · intro heq
          rw [heq, hammingDistN_self] at hdist
          omega
        · exact hdist
  · simp [List.length_append, List.length_map]; omega

-- ============================================================
-- 3. Fast Kernel-Reduced Popcount32 & Soundness into weightN
-- ============================================================

def popcount8 (b : Nat) : Nat :=
  let b := b &&& 0xFF
  let b := (b &&& 0x55) + ((b >>> 1) &&& 0x55)
  let b := (b &&& 0x33) + ((b >>> 2) &&& 0x33)
  (b + (b >>> 4)) &&& 0x0F

def popcount32 (x : Nat) : Nat :=
  popcount8 (x &&& 0xFF) +
  popcount8 ((x >>> 8) &&& 0xFF) +
  popcount8 ((x >>> 16) &&& 0xFF) +
  popcount8 ((x >>> 24) &&& 0xFF)

def checkPop8 : Nat → Bool
  | 0 => true
  | k + 1 => if popcount8 k == weightN 8 k then checkPop8 k else false

theorem checkPop8_ok : checkPop8 256 = true := rfl

theorem checkPop8_sound (m : Nat) (h : checkPop8 m = true) :
    ∀ b < m, popcount8 b = weightN 8 b := by
  induction m with
  | zero => intro b hb; omega
  | succ k ih =>
    unfold checkPop8 at h
    split at h
    · next hEq =>
      intro b hb
      by_cases hbk : b = k
      · subst hbk; exact beq_iff_eq.mp hEq
      · exact ih h b (by omega)
    · cases h

theorem popcount8_eq_weightN8 (b : Nat) (hb : b < 256) :
    popcount8 b = weightN 8 b :=
  checkPop8_sound 256 checkPop8_ok b hb

theorem weightN_shift_add (a b x : Nat) :
    weightN (a + b) x = weightN a x + weightN b (x >>> a) := by
  induction b with
  | zero => simp [weightN]
  | succ k ih =>
    rw [← Nat.add_assoc, weightN, ih, weightN]
    have hbit : bitVal x (a + k) = bitVal (x >>> a) k := by
      unfold bitVal
      rw [Nat.testBit_shiftRight]
    rw [hbit]
    omega

theorem weightN_and_mask8 (x : Nat) :
    weightN 8 (x &&& 0xFF) = weightN 8 x := by
  apply weightN_lt_pow2_of_eq
  intro i hi
  rw [Nat.testBit_and]
  have hff : (0xFF : Nat).testBit i = true := by
    have : (0xFF : Nat) = 2 ^ 8 - 1 := rfl
    rw [this, Nat.testBit_two_pow_sub_one]
    simp [hi]
  simp [hff]

theorem and_0xFF_lt_256 (x : Nat) : (x &&& 0xFF) < 256 := by
  have : 256 = 2 ^ 8 := rfl
  rw [this]
  exact Nat.and_lt_two_pow x (by decide : 0xFF < 2 ^ 8)

theorem popcount32_eq_weightN32 (x : Nat) : popcount32 x = weightN 32 x := by
  unfold popcount32
  rw [popcount8_eq_weightN8 _ (and_0xFF_lt_256 _),
      popcount8_eq_weightN8 _ (and_0xFF_lt_256 _),
      popcount8_eq_weightN8 _ (and_0xFF_lt_256 _),
      popcount8_eq_weightN8 _ (and_0xFF_lt_256 _)]
  rw [weightN_and_mask8, weightN_and_mask8, weightN_and_mask8, weightN_and_mask8]
  have h1 : weightN 32 x = weightN 24 x + weightN 8 (x >>> 24) := weightN_shift_add 24 8 x
  have h2 : weightN 24 x = weightN 16 x + weightN 8 (x >>> 16) := weightN_shift_add 16 8 x
  have h3 : weightN 16 x = weightN 8 x + weightN 8 (x >>> 8) := weightN_shift_add 8 8 x
  omega

theorem weightN_eq_popcount32_of_lt (n x : Nat) (hn : n ≤ 32) (hx : x < 2 ^ n) :
    weightN n x = popcount32 x := by
  rw [popcount32_eq_weightN32]
  have hsub : 32 = n + (32 - n) := by omega
  rw [hsub, weightN_shift_add]
  have hz : x >>> n = 0 := by
    rw [Nat.shiftRight_eq_div_pow]
    exact Nat.div_eq_of_lt hx
  rw [hz, weightN_zero]
  omega

-- ============================================================
-- 4. Coordinate Compression (Shortening) Isometry
-- ============================================================

def compressAux (x dropMask : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | b + 1, src =>
    if dropMask.testBit src then
      compressAux x dropMask b (src + 1)
    else
      let rest := compressAux x dropMask b (src + 1)
      (if x.testBit src then 1 else 0) + 2 * rest

def compressWord (x dropMask : Nat) : Nat :=
  compressAux x dropMask 32 0

def keepCount (dropMask : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | b + 1, src =>
    (if dropMask.testBit src then 0 else 1) + keepCount dropMask b (src + 1)

theorem testBit_zero_or_one_add_two (bit rest i : Nat) (hb : bit ≤ 1) :
    (bit + 2 * rest).testBit i =
    match i with
    | 0 => decide (bit = 1)
    | j + 1 => rest.testBit j := by
  cases i with
  | zero =>
    simp only [Nat.testBit_zero]
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hb with rfl | rfl
    · simp
    · simp
  | succ j =>
    rw [Nat.testBit_succ]
    have hdiv : (bit + 2 * rest) / 2 = rest := by
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hb with rfl | rfl <;> omega
    rw [hdiv]

theorem compressAux_xor (x y dropMask b src : Nat) :
    compressAux (x ^^^ y) dropMask b src =
    compressAux x dropMask b src ^^^ compressAux y dropMask b src := by
  induction b generalizing src with
  | zero => simp [compressAux]
  | succ k ih =>
    simp only [compressAux]
    split
    · exact ih (src + 1)
    · rw [ih (src + 1)]
      apply Nat.eq_of_testBit_eq
      intro i
      have hbx : (if x.testBit src then 1 else 0) ≤ 1 := by split <;> decide
      have hby : (if y.testBit src then 1 else 0) ≤ 1 := by split <;> decide
      have hbxy : (if (x ^^^ y).testBit src then 1 else 0) ≤ 1 := by split <;> decide
      have hl := testBit_zero_or_one_add_two (if (x ^^^ y).testBit src then 1 else 0)
        (compressAux x dropMask k (src + 1) ^^^ compressAux y dropMask k (src + 1)) i hbxy
      have hr : (((if x.testBit src then 1 else 0) + 2 * compressAux x dropMask k (src + 1)) ^^^
                 ((if y.testBit src then 1 else 0) + 2 * compressAux y dropMask k (src + 1))).testBit i =
                (((if x.testBit src then 1 else 0) + 2 * compressAux x dropMask k (src + 1)).testBit i ^^
                 ((if y.testBit src then 1 else 0) + 2 * compressAux y dropMask k (src + 1)).testBit i) :=
        Nat.testBit_xor ..
      rw [hl, hr, testBit_zero_or_one_add_two _ _ i hbx, testBit_zero_or_one_add_two _ _ i hby]
      cases i with
      | zero =>
        dsimp only
        rw [Nat.testBit_xor]
        cases x.testBit src <;> cases y.testBit src <;> rfl
      | succ j =>
        dsimp only
        rw [Nat.testBit_xor]

theorem weightN_one_add_two (bit rest k : Nat) (hb : bit ≤ 1) :
    weightN (k + 1) (bit + 2 * rest) = bit + weightN k rest := by
  have h1 : weightN (1 + k) (bit + 2 * rest) = weightN 1 (bit + 2 * rest) + weightN k ((bit + 2 * rest) >>> 1) :=
    weightN_shift_add 1 k (bit + 2 * rest)
  have hadd : k + 1 = 1 + k := by omega
  rw [hadd, h1]
  have hlow : weightN 1 (bit + 2 * rest) = bit := by
    simp only [weightN, bitVal, Nat.zero_add, Nat.testBit_zero]
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hb with rfl | rfl
    · simp
    · simp
  have hshr : (bit + 2 * rest) >>> 1 = rest := by
    rw [Nat.shiftRight_eq_div_pow, Nat.pow_one]
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hb with rfl | rfl <;> omega
  rw [hlow, hshr]

theorem compressAux_weight_eq (z dropMask b src : Nat)
    (hzero : ∀ i, src ≤ i → i < src + b → dropMask.testBit i = true → z.testBit i = false) :
    weightN (keepCount dropMask b src) (compressAux z dropMask b src) =
    weightN b (z >>> src) := by
  induction b generalizing src with
  | zero => rfl
  | succ k ih =>
    simp only [compressAux, keepCount]
    have hstep : weightN (k + 1) (z >>> src) = bitVal z src + weightN k (z >>> (src + 1)) := by
      have h1 : weightN (1 + k) (z >>> src) = weightN 1 (z >>> src) + weightN k ((z >>> src) >>> 1) :=
        weightN_shift_add 1 k (z >>> src)
      have hadd : k + 1 = 1 + k := by omega
      rw [hadd, h1]
      have hlow : weightN 1 (z >>> src) = bitVal z src := by
        simp [weightN, bitVal]
      have hshr : (z >>> src) >>> 1 = z >>> (src + 1) := by
        rw [Nat.shiftRight_add]
      rw [hlow, hshr]
    rw [hstep]
    have hih := ih (src + 1) (fun i hi1 hi2 hd => hzero i (by omega) (by omega) hd)
    split
    · next hd =>
      simp only [Nat.zero_add]
      have hz0 : z.testBit src = false := hzero src (Nat.le_refl src) (by omega) hd
      have hbv0 : bitVal z src = 0 := by simp [bitVal, hz0]
      rw [hbv0, Nat.zero_add, hih]
    · have hadd : 1 + keepCount dropMask k (src + 1) = keepCount dropMask k (src + 1) + 1 := by omega
      rw [hadd, weightN_one_add_two _ _ _ (by split <;> decide), hih]
      unfold bitVal
      rfl

theorem compressWord_isometry (x y dropMask : Nat)
    (hagree : (x &&& dropMask) = (y &&& dropMask)) :
    hammingDistN (keepCount dropMask 32 0) (compressWord x dropMask) (compressWord y dropMask) =
    hammingDistN 32 x y := by
  unfold hammingDistN compressWord
  rw [← compressAux_xor]
  have hzero : ∀ i, 0 ≤ i → i < 0 + 32 → dropMask.testBit i = true → (x ^^^ y).testBit i = false := by
    intro i _ _ hd
    have hbit : (x &&& dropMask).testBit i = (y &&& dropMask).testBit i :=
      congrArg (fun u => u.testBit i) hagree
    rw [Nat.testBit_and, Nat.testBit_and, hd, Bool.and_true, Bool.and_true] at hbit
    rw [Nat.testBit_xor, hbit]
    cases y.testBit i <;> rfl
  have hw := compressAux_weight_eq (x ^^^ y) dropMask 32 0 hzero
  simpa using hw

-- ============================================================
-- 5. Pure [32, 11, 12] Extended Dual BCH Code & Linearity Proof
-- ============================================================

def bchBasis : List Nat :=
  [0x5763e69, 0x42bb1f34, 0x215d8f9a, 0x10aec7cd, 0x485763e6, 0x130b51df, 0x2d477c98, 0x1df2616a, 0x4985a8ef, 0x16a3be4c, 0xffffffff]

def linComb : Nat → List Nat → Nat
  | _, [] => 0
  | m, v :: vs => (if m.testBit 0 then v else 0) ^^^ linComb (m >>> 1) vs

def bchWord (m : Nat) : Nat := linComb m bchBasis

theorem xor_interleave (a b c d : Nat) :
    (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  rw [Nat.xor_assoc, ← Nat.xor_assoc b c d, Nat.xor_comm b c, Nat.xor_assoc c b d, ← Nat.xor_assoc]

theorem linComb_xor : ∀ (vs : List Nat) (a b : Nat),
    linComb a vs ^^^ linComb b vs = linComb (a ^^^ b) vs := by
  intro vs
  induction vs with
  | nil => intro a b; simp [linComb]
  | cons v rest ih =>
    intro a b
    simp only [linComb]
    rw [xor_interleave, ih]
    have hbit : (if a.testBit 0 then v else 0) ^^^ (if b.testBit 0 then v else 0) =
                (if (a ^^^ b).testBit 0 then v else 0) := by
      rw [Nat.testBit_xor]
      cases a.testBit 0 <;> cases b.testBit 0 <;> simp
    have hshr : (a >>> 1) ^^^ (b >>> 1) = (a ^^^ b) >>> 1 := by
      apply Nat.eq_of_testBit_eq
      intro i
      simp [Nat.testBit_xor, Nat.testBit_shiftRight]
    rw [hbit, hshr]

theorem bchWord_xor (a b : Nat) :
    bchWord a ^^^ bchWord b = bchWord (a ^^^ b) :=
  linComb_xor bchBasis a b

def checkBchMinWeight : Nat → Bool
  | 0 => true
  | k + 1 =>
    if 12 ≤ popcount32 (bchWord (k + 1)) then checkBchMinWeight k else false

theorem checkBchMinWeight_ok : checkBchMinWeight 2047 = true := rfl

theorem checkBchMinWeight_sound (M : Nat) (h : checkBchMinWeight M = true) :
    ∀ m, 1 ≤ m → m ≤ M → 12 ≤ weightN 32 (bchWord m) := by
  induction M with
  | zero => intro m h1 h2; omega
  | succ k ih =>
    unfold checkBchMinWeight at h
    split at h
    · next hge =>
      intro m h1 h2
      by_cases hmk : m = k + 1
      · subst hmk
        rw [← popcount32_eq_weightN32]
        exact hge
      · exact ih h m h1 (by omega)
    · cases h

theorem bch32_min_weight (m : Nat) (h1 : 1 ≤ m) (h2 : m < 2048) :
    12 ≤ weightN 32 (bchWord m) :=
  checkBchMinWeight_sound 2047 checkBchMinWeight_ok m h1 (by omega)

-- ============================================================
-- 6. Generic O(M) BCH-Coset-Base + Exhaustive Extension Verifier
-- ============================================================

def checkBaseOne (e sm sv w n m : Nat) : Bool :=
  let y := e ^^^ bchWord m
  let z := compressWord y sm
  (m < 2048) && ((y &&& sm) == sv) && (popcount32 z == w) && (z < 2 ^ n)

def checkBaseIdxs (e sm sv w n : Nat) : List Nat → Bool
  | [] => true
  | [m] => checkBaseOne e sm sv w n m
  | m1 :: m2 :: rest =>
    if checkBaseOne e sm sv w n m1 then
      if m1 < m2 then checkBaseIdxs e sm sv w n (m2 :: rest) else false
    else false

def checkWordValid (n w x : Nat) : Bool :=
  (x < 2 ^ n) && (popcount32 x == w)

def checkDistAgainst (d x : Nat) : List Nat → Bool
  | [] => true
  | y :: ys => if d ≤ popcount32 (x ^^^ y) then checkDistAgainst d x ys else false

def checkExtPairs (d : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkDistAgainst d x xs then checkExtPairs d xs else false

def checkExtCross (d : Nat) (base : List Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkDistAgainst d x base then checkExtCross d base xs else false

def checkExtValid (n w : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkWordValid n w x then checkExtValid n w xs else false

theorem checkBaseOne_sound (e sm sv w n m : Nat) (h : checkBaseOne e sm sv w n m = true) :
    m < 2048 ∧ ((e ^^^ bchWord m) &&& sm) = sv ∧
    compressWord (e ^^^ bchWord m) sm < 2 ^ n ∧
    popcount32 (compressWord (e ^^^ bchWord m) sm) = w := by
  unfold checkBaseOne at h
  dsimp only at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  exact ⟨h.1.1.1, h.1.1.2, h.2, h.1.2⟩

theorem checkBaseIdxs_lt_ord (e sm sv w n : Nat) :
    ∀ L, checkBaseIdxs e sm sv w n L = true →
      L.Pairwise (· < ·) ∧
      (∀ m ∈ L, m < 2048 ∧ ((e ^^^ bchWord m) &&& sm) = sv ∧
                compressWord (e ^^^ bchWord m) sm < 2 ^ n ∧
                popcount32 (compressWord (e ^^^ bchWord m) sm) = w) := by
  intro L
  induction L with
  | nil => intro _; exact ⟨List.Pairwise.nil, by intro _ h; cases h⟩
  | cons a rest ih =>
    cases rest with
    | nil =>
      intro h
      unfold checkBaseIdxs at h
      have ha := checkBaseOne_sound e sm sv w n a h
      refine ⟨List.pairwise_singleton .., ?_⟩
      intro m hm
      rcases List.mem_cons.mp hm with rfl | hnil
      · exact ha
      · cases hnil
    | cons c cs =>
      intro h
      unfold checkBaseIdxs at h
      split at h
      · next ha1 =>
        split at h
        · next hac =>
          have ha := checkBaseOne_sound e sm sv w n a ha1
          rcases ih h with ⟨hpw, hmem⟩
          have hcpw : ∀ u ∈ cs, c < u := (List.pairwise_cons.mp hpw).1
          have hall : ∀ b ∈ c :: cs, a < b := by
            intro b hb
            rcases List.mem_cons.mp hb with rfl | hcs
            · exact hac
            · exact Nat.lt_trans hac (hcpw b hcs)
          refine ⟨List.pairwise_cons.mpr ⟨hall, hpw⟩, ?_⟩
          intro m hm
          rcases List.mem_cons.mp hm with rfl | hrest
          · exact ha
          · exact hmem m hrest
        · cases h
      · cases h

theorem checkDistAgainst_sound (n d x : Nat) (hn : n ≤ 32) (hx : x < 2 ^ n)
    (hd : 1 ≤ d) :
    ∀ L, (∀ y ∈ L, y < 2 ^ n) → checkDistAgainst d x L = true →
      ∀ y ∈ L, x ≠ y ∧ d ≤ hammingDistN n x y := by
  intro L hL hchk
  induction L with
  | nil => intro _ h; cases h
  | cons y ys ih =>
    unfold checkDistAgainst at hchk
    split at hchk
    · next hge =>
      have hy : y < 2 ^ n := hL y (List.mem_cons_self ..)
      have hxy : (x ^^^ y) < 2 ^ n := Nat.xor_lt_two_pow hx hy
      have hdist : d ≤ hammingDistN n x y := by
        unfold hammingDistN
        rw [weightN_eq_popcount32_of_lt n (x ^^^ y) hn hxy]
        exact hge
      have hne : x ≠ y := by
        intro heq
        subst heq
        rw [hammingDistN_self] at hdist
        omega
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hys
      · exact ⟨hne, hdist⟩
      · exact ih (fun u hu => hL u (List.mem_cons_of_mem y hu)) hchk z hys
    · cases hchk

theorem checkExtValid_sound (n w : Nat) (hn : n ≤ 32) :
    ∀ L, checkExtValid n w L = true → ∀ x ∈ L, x < 2 ^ n ∧ weightN n x = w := by
  intro L h
  induction L with
  | nil => intro _ hm; cases hm
  | cons x xs ih =>
    unfold checkExtValid at h
    split at h
    · next hxv =>
      simp only [checkWordValid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hxv
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hxs
      · exact ⟨hxv.1, by rw [weightN_eq_popcount32_of_lt n z hn hxv.1]; exact hxv.2⟩
      · exact ih h z hxs
    · cases h

theorem checkExtPairs_sound (n d : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) :
    ∀ L, (∀ x ∈ L, x < 2 ^ n) → checkExtPairs d L = true →
      L.Pairwise (fun x y => x ≠ y ∧ d ≤ hammingDistN n x y) := by
  intro L hL hchk
  induction L with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    unfold checkExtPairs at hchk
    split at hchk
    · next hda =>
      have hx : x < 2 ^ n := hL x (List.mem_cons_self ..)
      have hxs : ∀ y ∈ xs, y < 2 ^ n := fun y hy => hL y (List.mem_cons_of_mem x hy)
      exact List.pairwise_cons.mpr ⟨checkDistAgainst_sound n d x hn hx hd xs hxs hda, ih hxs hchk⟩
    · cases hchk

theorem checkExtCross_sound (n d : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) (base : List Nat)
    (hBase : ∀ y ∈ base, y < 2 ^ n) :
    ∀ ext, (∀ x ∈ ext, x < 2 ^ n) → checkExtCross d base ext = true →
      ∀ x ∈ ext, ∀ y ∈ base, x ≠ y ∧ d ≤ hammingDistN n x y := by
  intro ext hExt hchk
  induction ext with
  | nil => intro _ hx; cases hx
  | cons x xs ih =>
    unfold checkExtCross at hchk
    split at hchk
    · next hda =>
      have hx : x < 2 ^ n := hExt x (List.mem_cons_self ..)
      have hxs : ∀ u ∈ xs, u < 2 ^ n := fun u hu => hExt u (List.mem_cons_of_mem x hu)
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hmem
      · exact checkDistAgainst_sound n d z hn hx hd base hBase hda
      · exact ih hxs hchk z hmem
    · cases hchk

theorem bch_extension_sound (n w e sm sv : Nat)
    (hn : n ≤ 32) (hkn : keepCount sm 32 0 = n)
    (idxs baseWords ext : List Nat)
    (hBaseEq : idxs.map (fun m => compressWord (e ^^^ bchWord m) sm) = baseWords)
    (hBase : checkBaseIdxs e sm sv w n idxs = true)
    (hExtV : checkExtValid n w ext = true)
    (hExtP : checkExtPairs 12 ext = true)
    (hCross : checkExtCross 12 baseWords ext = true) :
    IsConstantWeightCode n 12 w (baseWords ++ ext) := by
  subst hBaseEq
  rcases checkBaseIdxs_lt_ord e sm sv w n idxs hBase with ⟨hIdxsPw, hIdxsInfo⟩
  have hBaseValid : ∀ z ∈ idxs.map (fun m => compressWord (e ^^^ bchWord m) sm), z < 2 ^ n ∧ weightN n z = w := by
    intro z hz
    rcases List.mem_map.mp hz with ⟨m, hm, rfl⟩
    rcases hIdxsInfo m hm with ⟨_, _, hlt, hpop⟩
    exact ⟨hlt, by rw [weightN_eq_popcount32_of_lt n _ hn hlt]; exact hpop⟩
  have hExtValid : ∀ z ∈ ext, z < 2 ^ n ∧ weightN n z = w :=
    checkExtValid_sound n w hn ext hExtV
  constructor
  · intro z hz
    rcases List.mem_append.mp hz with hb | he
    · exact hBaseValid z hb
    · exact hExtValid z he
  · rw [List.pairwise_append]
    refine ⟨?_, ?_, ?_⟩
    · rw [List.pairwise_map]
      refine List.Pairwise.imp_of_mem ?_ hIdxsPw
      intro m1 m2 hm1 hm2 hlt12
      rcases hIdxsInfo m1 hm1 with ⟨hm1lt, hag1, _, _⟩
      rcases hIdxsInfo m2 hm2 with ⟨hm2lt, hag2, _, _⟩
      have hagree : ((e ^^^ bchWord m1) &&& sm) = ((e ^^^ bchWord m2) &&& sm) := by
        rw [hag1, hag2]
      have hdist : 12 ≤ hammingDistN n (compressWord (e ^^^ bchWord m1) sm)
                                       (compressWord (e ^^^ bchWord m2) sm) := by
        rw [← hkn, compressWord_isometry _ _ sm hagree, xor_coset_isometry]
        unfold hammingDistN
        rw [bchWord_xor]
        have hxor_ne : m1 ^^^ m2 ≠ 0 := by
          intro h0
          have heq : m1 = m2 := by
            have := congrArg (· ^^^ m2) h0
            rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero, Nat.zero_xor] at this
            exact this
          omega
        have hxor_lt : m1 ^^^ m2 < 2 ^ 11 :=
          Nat.xor_lt_two_pow (n := 11) (by omega) (by omega)
        exact bch32_min_weight (m1 ^^^ m2) (by omega) hxor_lt
      have hne : compressWord (e ^^^ bchWord m1) sm ≠ compressWord (e ^^^ bchWord m2) sm := by
        intro heq
        rw [heq, hammingDistN_self] at hdist
        omega
      exact ⟨hne, hdist⟩
    · exact checkExtPairs_sound n 12 hn (by decide) ext (fun x hx => (hExtValid x hx).1) hExtP
    · have hc := checkExtCross_sound n 12 hn (by decide)
        (idxs.map (fun m => compressWord (e ^^^ bchWord m) sm))
        (fun y hy => (hBaseValid y hy).1) ext (fun x hx => (hExtValid x hx).1) hCross
      intro y hy x hx
      rcases hc x hx y hy with ⟨hne, hd⟩
      exact ⟨hne.symm, by rw [hammingDistN_comm]; exact hd⟩

-- ============================================================
-- 7. Live Dec 1, 2026 Brouwer World-Record Witnesses & Theorems
-- ============================================================

-- --- Record: A_30_12_15 -> M = 304 > 302 (base=302 + ext=2) ---
def idxs_A_30_12_15 : List Nat :=
[
  5, 7, 13, 15, 21, 23, 29, 31, 33, 35, 36, 38, 41, 44, 49, 51,
  52, 54, 57, 59, 60, 62, 67, 68, 70, 73, 75, 78, 81, 83, 84, 86,
  89, 91, 92, 94, 98, 101, 103, 104, 106, 109, 111, 114, 117, 119, 120, 122,
  125, 127, 132, 134, 140, 142, 145, 147, 153, 155, 160, 162, 165, 167, 168, 173,
  175, 176, 178, 183, 184, 186, 189, 191, 192, 199, 202, 205, 208, 215, 218, 221,
  225, 230, 235, 236, 243, 244, 249, 254, 257, 259, 260, 262, 281, 283, 284, 286,
  288, 290, 293, 295, 296, 298, 301, 303, 304, 306, 309, 311, 312, 314, 317, 319,
  320, 322, 325, 328, 330, 333, 336, 338, 341, 343, 344, 346, 349, 351, 353, 355,
  364, 366, 372, 374, 377, 379, 384, 386, 389, 391, 392, 394, 397, 399, 425, 427,
  428, 430, 433, 435, 436, 438, 449, 454, 457, 462, 467, 468, 475, 476, 482, 487,
  488, 493, 496, 501, 506, 511, 514, 517, 520, 527, 530, 533, 536, 543, 545, 547,
  548, 550, 553, 555, 556, 558, 561, 563, 564, 566, 569, 571, 572, 574, 577, 579,
  585, 587, 596, 598, 604, 606, 610, 613, 616, 623, 624, 631, 634, 637, 649, 651,
  652, 654, 665, 667, 668, 670, 672, 679, 680, 687, 690, 693, 698, 701, 709, 711,
  712, 714, 725, 727, 728, 730, 737, 742, 745, 750, 755, 756, 763, 764, 769, 772,
  779, 782, 787, 790, 793, 796, 800, 802, 805, 807, 816, 818, 821, 823, 837, 839,
  840, 842, 848, 850, 861, 863, 865, 868, 875, 878, 881, 884, 891, 894, 896, 898,
  904, 906, 912, 914, 920, 922, 931, 932, 939, 940, 947, 948, 955, 956, 961, 963,
  972, 974, 980, 982, 985, 987, 992, 997, 1002, 1007, 1010, 1015, 1016, 1021
]

def baseWords_A_30_12_15 : List Nat :=
[
  0x2338f343, 0x0283ec77, 0x2b96348e, 0x0a2d2bba, 0x076f90a5, 0x26d48f91, 0x0fc15768, 0x2e7a485c,
  0x3a6e2d06, 0x1bd53232, 0x28459cf5, 0x09fe83c1, 0x32c0eacb, 0x20eb5b38, 0x1e394ee0, 0x3f8251d4,
  0x0c12ff13, 0x2da9e027, 0x1697892d, 0x372c9619, 0x04bc38de, 0x250727ea, 0x04991f75, 0x3709b1b2,
  0x16b2ae86, 0x2d8cc78c, 0x0c37d8b8, 0x1e1c694b, 0x017563a7, 0x20ce7c93, 0x135ed254, 0x32e5cd60,
  0x09dba46a, 0x2860bb5e, 0x1bf01599, 0x3a4b0aad, 0x0fe470c3, 0x3c74de04, 0x1dcfc130, 0x26f1a83a,
  0x074ab70e, 0x34da19c9, 0x156106fd, 0x2bb31325, 0x1823bde2, 0x3998a2d6, 0x02a6cbdc, 0x231dd4e8,
  0x108d7a2f, 0x3136651b, 0x2fbcac40, 0x0e07b374, 0x27126b8d, 0x06a974b9, 0x19c07e55, 0x387b6161,
  0x116eb998, 0x30d5a6ac, 0x36ea7205, 0x17516d31, 0x24c1c3f6, 0x057adcc2, 0x3e44b5c8, 0x2c6f043b,
  0x0dd41b0f, 0x12bd11e3, 0x33060ed7, 0x212dbf24, 0x1a13d62e, 0x3ba8c91a, 0x083867dd, 0x298378e9,
  0x29a65f42, 0x1a36f185, 0x00b387bb, 0x3323297c, 0x0df13ca4, 0x3e619263, 0x24e4e45d, 0x17744a9a,
  0x22db30f4, 0x114b9e33, 0x0bcee80d, 0x385e46ca, 0x27374c26, 0x14a7e2e1, 0x0e2294df, 0x3db23a18,
  0x17e0d436, 0x365bcb02, 0x05cb65c5, 0x24707af1, 0x3b19701d, 0x1aa26f29, 0x2932c1ee, 0x0889deda,
  0x1c9dbb80, 0x3d26a4b4, 0x0eb60a73, 0x2f0d1547, 0x14337c4d, 0x35886379, 0x0618cdbe, 0x27a3d28a,
  0x38cad866, 0x1971c752, 0x2ae16995, 0x0b5a76a1, 0x30641fab, 0x11df009f, 0x224fae58, 0x03f4b16c,
  0x03d196c7, 0x226a89f3, 0x11fa2734, 0x0b7f510a, 0x2ac44e3e, 0x1954e0f9, 0x2786f521, 0x063dea15,
  0x35ad44d2, 0x14165be6, 0x2f2832ec, 0x0e932dd8, 0x3d03831f, 0x1cb89c2b, 0x08acf971, 0x2917e645,
  0x12298f4f, 0x3392907b, 0x3ed02b64, 0x1f6b3450, 0x24555d5a, 0x05ee426e, 0x1b648b35, 0x3adf9401,
  0x094f3ac6, 0x28f425f2, 0x13ca4cf8, 0x327153cc, 0x01e1fd0b, 0x205ae23f, 0x18b7234e, 0x390c3c7a,
  0x0a9c92bd, 0x2b278d89, 0x344e8765, 0x15f59851, 0x26653696, 0x07de29a2, 0x0f55c9c4, 0x3cc56703,
  0x07fb0e09, 0x346ba0ce, 0x0ab9b516, 0x39291bd1, 0x021772db, 0x3187dc1c, 0x2593b946, 0x37b808b5,
  0x0c8661bf, 0x1eadd04c, 0x207fc594, 0x32547467, 0x096a1d6d, 0x1b41ac9e, 0x1b0be3c8, 0x289b4d0f,
  0x321e3b31, 0x018e95f6, 0x3f5c802e, 0x0ccc2ee9, 0x164958d7, 0x25d9f610, 0x31cd934a, 0x10768c7e,
  0x23e622b9, 0x025d3d8d, 0x39635487, 0x18d84bb3, 0x2b48e574, 0x0af3fa40, 0x159af0ac, 0x3421ef98,
  0x07b1415f, 0x260a5e6b, 0x1d343761, 0x3c8f2855, 0x0f1f8692, 0x2ea499a6, 0x2e81be0d, 0x0f3aa139,
  0x262f79c0, 0x079466f4, 0x18fd6c18, 0x3946732c, 0x1053abd5, 0x31e8b4e1, 0x0447ce8f, 0x37d76048,
  0x2d521676, 0x1ec2b8b1, 0x01abb25d, 0x323b1c9a, 0x28be6aa4, 0x1b2ec463, 0x3e9a6432, 0x1f217b06,
  0x2cb1d5c1, 0x0d0acaf5, 0x1acd07d4, 0x3b7618e0, 0x08e6b627, 0x295da913, 0x3d49cc49, 0x0ed9628e,
  0x35e70b84, 0x0677a543, 0x38a5b09b, 0x0b351e5c, 0x300b7756, 0x039bd991, 0x302e50fd, 0x11954fc9,
  0x2aab26c3, 0x0b1039f7, 0x1479331b, 0x35c22c2f, 0x0efc4525, 0x2f475a11, 0x29788eb8, 0x1ae8207f,
  0x21d64975, 0x1246e7b2, 0x2c94f26a, 0x1f045cad, 0x243a35a7, 0x17aa9b60, 0x1c436a7a, 0x0e68db89,
  0x3556b283, 0x277d0370, 0x19af16a8, 0x0b84a75b, 0x30bace51, 0x22917fa2, 0x173e05cc, 0x36851af8,
  0x0515b43f, 0x24aeab0b, 0x3369662a, 0x12d2791e, 0x2142d7d9, 0x00f9c8ed, 0x1a599978, 0x3be2864c,
  0x00dcef46, 0x2167f072, 0x2c254b6d, 0x0d9e5459, 0x36a03d53, 0x171b2267, 0x030f473d, 0x1124f6ce,
  0x2a1a9fc4, 0x38312e37, 0x275824db, 0x35739528, 0x0e4dfc22, 0x1c664dd1, 0x10c73579, 0x317c2a4d,
  0x1869f2b4, 0x39d2ed80, 0x3490569f, 0x152b49ab, 0x3c3e9152, 0x1d858e66, 0x3a0145fb, 0x0991eb3c,
  0x32af8236, 0x013f2cf1, 0x1e56261d, 0x2dc688da, 0x16f8e1d0, 0x25684f17, 0x04f67788, 0x254d68bc,
  0x1e7301b6, 0x3fc81e82, 0x328aa59d, 0x1331baa9, 0x280fd3a3, 0x09b4cc97, 0x0f8b183e, 0x1da0a9cd,
  0x269ec0c7, 0x34b57134, 0x0a6764ec, 0x184cd51f, 0x2372bc15, 0x31590de6
]

def ext_A_30_12_15 : List Nat :=
[
  0x22e7184f, 0x23c851af
]

def code_A_30_12_15 : List Nat :=
  baseWords_A_30_12_15 ++ ext_A_30_12_15

theorem baseWords_eq_A_30_12_15 :
    idxs_A_30_12_15.map (fun m => compressWord (0xe21342b0 ^^^ bchWord m) 0x81000000) = baseWords_A_30_12_15 := rfl

theorem checkBase_A_30_12_15 :
    checkBaseIdxs 0xe21342b0 0x81000000 0x80000000 15 30 idxs_A_30_12_15 = true := rfl

theorem checkExtV_A_30_12_15 :
    checkExtValid 30 15 ext_A_30_12_15 = true := rfl

theorem checkExtP_A_30_12_15 :
    checkExtPairs 12 ext_A_30_12_15 = true := rfl

theorem checkCross_A_30_12_15 :
    checkExtCross 12 baseWords_A_30_12_15 ext_A_30_12_15 = true := rfl

theorem world_record_A_30_12_15 :
    ∃ C : List Nat, IsConstantWeightCode 30 12 15 C ∧ C.length = 304 ∧ 304 > 302 := by
  refine ⟨code_A_30_12_15, ?_, ?_, by decide⟩
  · exact bch_extension_sound 30 15 0xe21342b0 0x81000000 0x80000000
      (by decide) rfl idxs_A_30_12_15 baseWords_A_30_12_15 ext_A_30_12_15
      baseWords_eq_A_30_12_15 checkBase_A_30_12_15 checkExtV_A_30_12_15 checkExtP_A_30_12_15 checkCross_A_30_12_15
  · rfl

-- --- Record: A_32_12_13 -> M = 435 > 434 (base=400 + ext=35) ---
def idxs_A_32_12_13 : List Nat :=
[
  0, 10, 17, 22, 23, 34, 35, 37, 46, 50, 53, 56, 57, 64, 70, 71,
  75, 86, 87, 90, 92, 93, 99, 101, 104, 105, 111, 116, 120, 121, 127, 135,
  138, 139, 151, 157, 163, 169, 179, 184, 190, 198, 204, 214, 218, 219, 221, 226,
  228, 229, 233, 244, 245, 248, 254, 255, 256, 257, 263, 268, 272, 273, 279, 282,
  283, 290, 292, 293, 297, 306, 308, 312, 318, 319, 321, 330, 332, 333, 337, 347,
  357, 360, 361, 366, 373, 383, 384, 385, 391, 396, 401, 407, 410, 411, 413, 418,
  420, 421, 425, 435, 441, 458, 460, 461, 464, 470, 471, 474, 476, 477, 483, 484,
  495, 498, 499, 500, 504, 505, 510, 512, 513, 519, 522, 523, 525, 528, 529, 540,
  546, 548, 549, 563, 569, 576, 587, 588, 589, 592, 602, 612, 626, 627, 629, 638,
  641, 657, 666, 668, 669, 674, 675, 686, 690, 691, 693, 696, 697, 703, 711, 715,
  716, 720, 721, 726, 731, 732, 738, 741, 744, 750, 751, 755, 760, 766, 767, 768,
  778, 785, 790, 791, 794, 802, 803, 805, 808, 809, 820, 825, 831, 833, 838, 839,
  843, 844, 845, 855, 858, 866, 867, 868, 872, 873, 878, 882, 884, 895, 896, 907,
  908, 912, 922, 932, 936, 937, 943, 946, 947, 949, 952, 959, 961, 967, 970, 977,
  982, 983, 987, 988, 989, 994, 996, 1007, 1013, 1023, 1029, 1033, 1038, 1045, 1055, 1057,
  1067, 1072, 1078, 1079, 1092, 1102, 1107, 1118, 1121, 1130, 1133, 1147, 1154, 1160, 1171, 1172,
  1173, 1184, 1191, 1196, 1206, 1212, 1219, 1224, 1234, 1237, 1240, 1246, 1247, 1249, 1259, 1261,
  1270, 1274, 1275, 1277, 1283, 1289, 1301, 1305, 1318, 1324, 1328, 1335, 1346, 1352, 1353, 1359,
  1364, 1368, 1369, 1386, 1393, 1398, 1402, 1426, 1428, 1429, 1433, 1446, 1462, 1466, 1467, 1476,
  1486, 1492, 1496, 1497, 1503, 1514, 1521, 1527, 1530, 1538, 1540, 1541, 1555, 1574, 1580, 1590,
  1595, 1597, 1605, 1615, 1618, 1619, 1633, 1642, 1644, 1645, 1659, 1667, 1669, 1678, 1684, 1694,
  1696, 1702, 1703, 1709, 1713, 1722, 1725, 1736, 1746, 1753, 1758, 1759, 1760, 1772, 1776, 1777,
  1783, 1786, 1787, 1794, 1795, 1796, 1807, 1810, 1812, 1822, 1825, 1834, 1836, 1837, 1841, 1858,
  1859, 1871, 1877, 1887, 1888, 1899, 1900, 1905, 1915, 1916, 1917, 1935, 1938, 1939, 1940, 1951,
  1953, 1969, 1980, 1981, 1986, 1987, 1993, 1998, 2008, 2009, 2014, 2016, 2026, 2032, 2044, 2045
]

def baseWords_A_32_12_13 : List Nat :=
[
  0x43a7c488, 0x11b21c71, 0x0e869907, 0x681637c0, 0x6d6009a9, 0x12178a63, 0x1761b40a, 0x748724a4,
  0x23e4c234, 0x5a40e985, 0x3cd04742, 0x0855317c, 0x0d230f15, 0x6ee0b810, 0x0d0628be, 0x087016d7,
  0x39835e80, 0x45514b58, 0x40277531, 0x74a2030f, 0x174493a1, 0x1232adc8, 0x3a26c892, 0x59c0583c,
  0x6d452e02, 0x6833106b, 0x0bd580c5, 0x14e105b3, 0x25124de4, 0x2064738d, 0x4382e323, 0x38c50b25,
  0x0c407d1b, 0x09364372, 0x709268c3, 0x2287b03a, 0x0a93d560, 0x58860d99, 0x42c4b686, 0x15a75016,
  0x7641c0b8, 0x10f449d4, 0x42e1912d, 0x58a32a32, 0x69506265, 0x6c265c0c, 0x0fc0cca2, 0x22a29791,
  0x4144073f, 0x44323956, 0x75c17101, 0x091364d9, 0x0c655ab0, 0x38e02c8e, 0x5b06bc20, 0x5e708249,
  0x0a226c67, 0x0f54520e, 0x6cb2c2a0, 0x3bd12430, 0x42750f81, 0x470331e8, 0x24e5a146, 0x1060d778,
  0x1516e911, 0x5b92228c, 0x3874b222, 0x3d028c4b, 0x0cf1c41c, 0x13c5416a, 0x7023d1c4, 0x41d09993,
  0x2236093d, 0x27403754, 0x22132e96, 0x7570c806, 0x169658a8, 0x13e066c1, 0x6a444d70, 0x38519589,
  0x1045f0d3, 0x24c086ed, 0x21b6b884, 0x47261643, 0x58129335, 0x0a074bcc, 0x17d00d0d, 0x12a63364,
  0x7140a3ca, 0x2623455a, 0x5af15082, 0x3917c02c, 0x0d92b612, 0x08e4887b, 0x6b0218d5, 0x466043e6,
  0x2586d348, 0x20f0ed21, 0x1103a576, 0x0b411e69, 0x5954c690, 0x6882a96c, 0x0b6439c2, 0x0e1207ab,
  0x72c01273, 0x112682dd, 0x1450bcb4, 0x20d5ca8a, 0x43335a24, 0x4645644d, 0x6e510117, 0x08c1afd0,
  0x5fa24940, 0x23705c98, 0x260662f1, 0x4096cc36, 0x71658461, 0x7413ba08, 0x128314cf, 0x55047ac4,
  0x507244ad, 0x3394d403, 0x0711a23d, 0x02679c54, 0x61810cfa, 0x1d531922, 0x1825274b, 0x2ca05175,
  0x04b4342f, 0x6752a481, 0x62249ae8, 0x499569a0, 0x1b80b159, 0x7843065c, 0x2f20e0cc, 0x49b04e0b,
  0x4cc67062, 0x301465ba, 0x6201bd43, 0x4a15d819, 0x61a42b51, 0x64d21538, 0x07348596, 0x50576306,
  0x4d8025c7, 0x05d74621, 0x52b4a0b1, 0x3152301f, 0x34240e76, 0x19465545, 0x1c306b2c, 0x28b51d12,
  0x511136a3, 0x546708ca, 0x37819864, 0x0304ee5a, 0x0672d033, 0x6594409d, 0x0321c9f1, 0x32d281a6,
  0x54422f61, 0x2de604d0, 0x28903ab9, 0x4e00947e, 0x7a85e240, 0x1c154c87, 0x340129dd, 0x5291871a,
  0x6614f124, 0x05f2618a, 0x00845fe3, 0x79207452, 0x2e4392c2, 0x4da5026c, 0x48d33c05, 0x1c81d22b,
  0x4e940ad2, 0x51a08fa4, 0x37302163, 0x32461f0a, 0x06c36934, 0x4d319cc0, 0x4847a2a9, 0x2ba13207,
  0x1f244439, 0x1a527a50, 0x66806f88, 0x520519b6, 0x31e38918, 0x34b090da, 0x52203e1d, 0x57560074,
  0x66a54823, 0x0035e6e4, 0x0543d88d, 0x1f016392, 0x2b8415ac, 0x6076e058, 0x6500de31, 0x039070f6,
  0x326338a1, 0x371506c8, 0x5185a80f, 0x282183be, 0x4bc71310, 0x1ca4f580, 0x0173b341, 0x561055d1,
  0x3080fb16, 0x4924d0a7, 0x1b31085e, 0x33256d04, 0x02d62553, 0x07a01b3a, 0x64468b94, 0x18949e4c,
  0x1de2a025, 0x7e04308b, 0x4a8146b5, 0x2c11e872, 0x2942f1b0, 0x4aa4611e, 0x7e211720, 0x61159256,
  0x07853c91, 0x02f302f8, 0x33004aaf, 0x5590e468, 0x50e6da01, 0x7d848132, 0x1e62119c, 0x4901f70c,
  0x53434c13, 0x015694ea, 0x98738a84, 0xa980c2d3, 0xcf106c14, 0xd024e962, 0x8231319b, 0xaa2554c1,
  0xf8308c38, 0xe704094e, 0x84e299e0, 0x8194a789, 0xb042c875, 0xe257108c, 0x9e850554, 0xaa00736a,
  0x87622859, 0xd001cec9, 0xb691600e, 0x9d209346, 0xe3114529, 0xb1049dd0, 0xae3018a6, 0xc8a0b661,
  0xcdd68808, 0xb2a10bc2, 0xd431a505, 0x83524395, 0x9910f88a, 0xcb052073, 0xcb2007d8, 0x9c43e148,
  0x86015a57, 0xe091f490, 0xd41482ae, 0xb7f21200, 0xb2842c69, 0x9a904933, 0xc88591ca, 0xab630164,
  0xb4578412, 0x85a4cc45, 0x80d2f22c, 0xe3346282, 0xb210b2c5, 0xe0056a3c, 0x99a1418d, 0xa85209da,
  0x853052e9, 0xd7258a10, 0xae81a1a1, 0xc8110f66, 0x9a21f034, 0xc83428cd, 0xcd4216a4, 0xaea4860a,
  0xb190037c, 0x80634b2b, 0x85157542, 0x99846626, 0x86b0e350, 0xe0204d97, 0xd1d305c0, 0xe2c38e20,
  0x81251e8e, 0x845320e7, 0xb5a068b0, 0x98c23383, 0xd0955065, 0xe1661832, 0xe410265b, 0xe43501f0,
  0xb620d909, 0xac626216, 0x9d912a41, 0x98e71428, 0xfb018486, 0x8476074c, 0x9b42823a, 0xf8a41294,
  0xcc2164aa, 0xe8409a0f, 0x8ba60aa1, 0x8ed034c8, 0xa561c780, 0xda16444a, 0x88039cb3, 0x924127ac,
  0xa6c45192, 0xc522c13c, 0xa3974850, 0xf18290a9, 0x8d508571, 0x8826bb18, 0x91c19615, 0xc6a27085,
  0xa544e02b, 0xa032de42, 0x8b832d0a, 0xf0c4c50c, 0x932255a2, 0xc441b332, 0xde03082d, 0x8c16d0d4,
  0xa402b58e, 0xc7e42520, 0xc2921b49, 0x9087c3b0, 0xe923e801, 0xbe400e91, 0xd8d0a056, 0x8ae05f04,
  0x90a2e41b, 0xc7c1028b, 0xa151ac4c, 0xa4279225, 0x8945c916, 0xb8b68141, 0xc112aaf0, 0xc4649499,
  0xa7820437, 0x93077209, 0x96714c60, 0xa1c532e0, 0xa4b30c89, 0xc223a24e, 0x954044de, 0xe9925106,
  0x8a74c1a8, 0xd8611951, 0xf5034262, 0xa260a4f2, 0xc186345c, 0xc4f00a35, 0xbd542184, 0x8c824e78,
  0x89f47011, 0xb8073846, 0xa2458359, 0xf0505ba0, 0xdd320093, 0x8a51e603, 0xecc148c4, 0x90135d1c,
  0xc20685e5, 0xa4962b22, 0xa1e0154b, 0x88b225b4, 0xf460306c, 0xf1160e05, 0x9786a0c2, 0xc0e54652,
  0xe8f12308, 0xa0a640ee, 0x942336d0, 0x915508b9, 0x91702f12, 0x9406117b, 0xc613c982, 0xa0836745,
  0x8b32940d, 0x8e44aa64, 0xe8d404a3, 0xc0c061f9, 0x92d5b900, 0x8897021f, 0xb9644a48, 0xbc127421
]

def ext_A_32_12_13 : List Nat :=
[
  0x011d9d25, 0x018a495f, 0x062ecf20, 0x16cf820c, 0x247c2893, 0x26ca5c41, 0x2968a619, 0x29b88466,
  0x2a4d60a6, 0x2a9ae015, 0x2d2a3a60, 0x3139530a, 0x345c8968, 0x439c4744, 0x449b2391, 0x453fa022,
  0x47483827, 0x516cb114, 0x551c1c1a, 0x582a968a, 0x5a6e0123, 0x5d09c055, 0x800eea87, 0x80de1e90,
  0x81a9b852, 0x8238463e, 0x82788947, 0xa5881b85, 0xabc9d008, 0xae1d3210, 0xb8481536, 0xc4888d2b,
  0xe3492990, 0xf0aa3d00, 0xf2694205
]

def code_A_32_12_13 : List Nat :=
  baseWords_A_32_12_13 ++ ext_A_32_12_13

theorem baseWords_eq_A_32_12_13 :
    idxs_A_32_12_13.map (fun m => compressWord (0x43a7c488 ^^^ bchWord m) 0x0) = baseWords_A_32_12_13 := rfl

theorem checkBase_A_32_12_13 :
    checkBaseIdxs 0x43a7c488 0x0 0x0 13 32 idxs_A_32_12_13 = true := rfl

theorem checkExtV_A_32_12_13 :
    checkExtValid 32 13 ext_A_32_12_13 = true := rfl

theorem checkExtP_A_32_12_13 :
    checkExtPairs 12 ext_A_32_12_13 = true := rfl

set_option maxHeartbeats 1200000 in
theorem checkCross_A_32_12_13 :
    checkExtCross 12 baseWords_A_32_12_13 ext_A_32_12_13 = true := rfl

theorem world_record_A_32_12_13 :
    ∃ C : List Nat, IsConstantWeightCode 32 12 13 C ∧ C.length = 435 ∧ 435 > 434 := by
  refine ⟨code_A_32_12_13, ?_, ?_, by decide⟩
  · exact bch_extension_sound 32 13 0x43a7c488 0x0 0x0
      (by decide) rfl idxs_A_32_12_13 baseWords_A_32_12_13 ext_A_32_12_13
      baseWords_eq_A_32_12_13 checkBase_A_32_12_13 checkExtV_A_32_12_13 checkExtP_A_32_12_13 checkCross_A_32_12_13
  · rfl

-- --- Record: A_32_12_15 -> M = 630 > 629 (base=572 + ext=58) ---
def idxs_A_32_12_15 : List Nat :=
[
  3, 7, 8, 12, 25, 27, 29, 31, 32, 43, 47, 56, 58, 60, 62, 67,
  69, 72, 78, 80, 82, 93, 95, 96, 100, 107, 111, 113, 115, 117, 119, 128,
  132, 139, 143, 145, 147, 149, 151, 163, 167, 172, 185, 187, 189, 191, 192, 194,
  196, 198, 201, 205, 207, 209, 213, 216, 220, 229, 231, 236, 238, 242, 244, 251,
  253, 258, 260, 267, 269, 277, 279, 284, 286, 289, 293, 298, 302, 304, 306, 308,
  310, 326, 331, 335, 337, 339, 341, 343, 344, 346, 348, 350, 355, 359, 364, 368,
  370, 372, 374, 385, 389, 392, 396, 400, 402, 404, 406, 409, 411, 413, 416, 422,
  427, 429, 437, 439, 440, 442, 456, 458, 460, 462, 466, 470, 473, 477, 480, 482,
  484, 486, 489, 491, 493, 495, 499, 503, 506, 510, 512, 514, 516, 518, 529, 533,
  538, 542, 547, 551, 554, 558, 560, 564, 566, 569, 571, 573, 575, 576, 582, 587,
  589, 597, 599, 600, 602, 609, 611, 613, 615, 616, 618, 620, 622, 624, 628, 633,
  637, 643, 645, 648, 654, 656, 658, 669, 671, 672, 674, 681, 683, 691, 693, 698,
  700, 705, 711, 712, 718, 724, 726, 733, 735, 738, 740, 742, 755, 759, 760, 764,
  773, 775, 776, 778, 786, 788, 793, 799, 800, 804, 811, 815, 817, 819, 823, 835,
  839, 840, 844, 848, 850, 852, 854, 864, 866, 868, 870, 883, 887, 888, 892, 898,
  900, 905, 911, 913, 915, 924, 926, 936, 938, 940, 946, 950, 953, 957, 962, 964,
  971, 973, 977, 979, 984, 986, 997, 999, 1004, 1006, 1010, 1012, 1019, 1021, 1024, 1026,
  1028, 1030, 1033, 1035, 1037, 1039, 1043, 1050, 1054, 1057, 1059, 1061, 1063, 1064, 1066, 1068,
  1070, 1072, 1076, 1081, 1085, 1088, 1090, 1097, 1099, 1105, 1111, 1112, 1118, 1121, 1125, 1127,
  1128, 1130, 1132, 1134, 1138, 1142, 1147, 1151, 1153, 1155, 1157, 1159, 1160, 1162, 1164, 1166,
  1170, 1179, 1183, 1184, 1186, 1188, 1190, 1193, 1195, 1197, 1199, 1203, 1207, 1210, 1214, 1217,
  1221, 1226, 1230, 1241, 1243, 1245, 1247, 1248, 1254, 1259, 1261, 1269, 1271, 1272, 1274, 1281,
  1283, 1292, 1294, 1298, 1300, 1305, 1311, 1312, 1314, 1316, 1321, 1323, 1325, 1327, 1331, 1335,
  1338, 1342, 1352, 1354, 1356, 1358, 1362, 1366, 1369, 1373, 1376, 1378, 1380, 1382, 1385, 1387,
  1389, 1391, 1393, 1397, 1400, 1404, 1417, 1419, 1421, 1423, 1425, 1429, 1434, 1438, 1441, 1443,
  1448, 1450, 1456, 1462, 1465, 1471, 1474, 1478, 1487, 1489, 1491, 1493, 1495, 1496, 1498, 1500,
  1502, 1507, 1511, 1512, 1529, 1531, 1533, 1535, 1539, 1543, 1546, 1550, 1552, 1554, 1556, 1558,
  1563, 1565, 1567, 1577, 1579, 1581, 1583, 1587, 1591, 1592, 1596, 1601, 1603, 1608, 1610, 1616,
  1622, 1625, 1631, 1634, 1638, 1641, 1645, 1649, 1653, 1655, 1668, 1670, 1677, 1679, 1683, 1685,
  1690, 1692, 1699, 1701, 1704, 1710, 1716, 1718, 1721, 1723, 1732, 1734, 1737, 1739, 1747, 1749,
  1752, 1758, 1761, 1765, 1768, 1772, 1776, 1778, 1780, 1782, 1785, 1787, 1789, 1791, 1792, 1798,
  1801, 1807, 1813, 1815, 1820, 1822, 1825, 1827, 1829, 1831, 1832, 1834, 1836, 1838, 1842, 1846,
  1851, 1855, 1856, 1858, 1860, 1862, 1865, 1867, 1869, 1873, 1877, 1880, 1884, 1889, 1893, 1896,
  1900, 1904, 1906, 1908, 1910, 1913, 1915, 1919, 1921, 1923, 1928, 1930, 1936, 1942, 1945, 1951,
  1954, 1958, 1963, 1967, 1969, 1971, 1973, 1975, 1976, 1978, 1980, 1982, 1985, 1987, 1996, 1998,
  2000, 2006, 2011, 2013, 2018, 2020, 2025, 2031, 2033, 2035, 2044, 2046
]

def baseWords_A_32_12_15 : List Nat :=
[
  0x9e650d83, 0xbf388219, 0xc906eb13, 0xe85b6489, 0x8427b69c, 0xc69ca9a8, 0xa57a3906, 0xe7c12632,
  0xcaa37d01, 0x9dc09b91, 0xbc9d140b, 0x925ad92a, 0xd0e1c61e, 0xb30756b0, 0xf1bc4984, 0xb322711b,
  0xd0c4e1b5, 0xe441978b, 0x87a70725, 0xbcb833a0, 0xfe032c94, 0x883d459e, 0xca865aaa, 0xe7e40199,
  0xc6b98e03, 0xb087e709, 0x91da6893, 0xaac55c16, 0xe87e4322, 0x8b98d38c, 0xc923ccb8, 0xc45a4db4,
  0xe507c22e, 0x9339ab24, 0xb26424be, 0x897b103b, 0xcbc00f0f, 0xa8269fa1, 0xea9d8095, 0x909c3d36,
  0xb1c1b2ac, 0xe6a2543c, 0x8ade8629, 0xc865991d, 0xab8309b3, 0xe9381687, 0xe91d312c, 0xaba62e18,
  0xc840beb6, 0x8afba182, 0xfcc5c888, 0xdd984712, 0x9f235826, 0xa43c6ca3, 0x8561e339, 0xb1e49507,
  0x90b91a9d, 0xde3dd100, 0x9c86ce34, 0xcbe528a4, 0x895e3790, 0xf0fa1c21, 0x931c8c8f, 0xe522e585,
  0x86c4752b, 0xd2969b05, 0xb1700bab, 0xc74e62a1, 0xa4a8f20f, 0xfc515624, 0xbeea4910, 0xe989af80,
  0xab32b0b4, 0x8650eb87, 0xa70d641d, 0xd1330d17, 0xf06e828d, 0xcb71b608, 0x89caa93c, 0xea2c3992,
  0xa89726a6, 0xde8c6807, 0xea091e39, 0xcb5491a3, 0xf04ba526, 0xb2f0ba12, 0xd1162abc, 0x93ad3588,
  0xe5935c82, 0xa72843b6, 0xc4ced318, 0x8675cc2c, 0xe9ac882b, 0xc8f107b1, 0x9f92e121, 0xe636ca90,
  0xa48dd5a4, 0xc76b450a, 0x85d05a3e, 0x88a9db32, 0xa9f454a8, 0x9d712296, 0xbc2cad0c, 0xc58886bd,
  0x87339989, 0xe4d50927, 0xa66e1613, 0xd0507f19, 0x92eb602d, 0xf10df083, 0x9ed4b484, 0xfd32242a,
  0xc9b75214, 0xaa51c2ba, 0xf2a86691, 0xb01379a5, 0xc62d10af, 0x84960f9b, 0xb0365e0e, 0xf28d413a,
  0x916bd194, 0xd3d0cea0, 0xaa74e511, 0x8b296a8b, 0xfd170381, 0xdc4a8c1b, 0xb393c81c, 0xf128d728,
  0x92ce4786, 0xd07558b2, 0xa64b31b8, 0xe4f02e8c, 0x8716be22, 0xc5ada116, 0xbc098aa7, 0x9d54053d,
  0xa9d17303, 0x888cfc99, 0xcf0b9292, 0x8db08da6, 0xee561d08, 0xaced023c, 0x822acf1d, 0xa3774087,
  0xd549298d, 0xf414a617, 0x9bcde210, 0xba906d8a, 0x8e151bb4, 0xaf48942e, 0x9457a0ab, 0xb50a2f31,
  0xf7b13005, 0x818f590f, 0xc334463b, 0xa0d2d695, 0xe269c9a1, 0xe24cee0a, 0x81aa7ea4, 0xb52f089a,
  0xd6c99834, 0x8e303c1f, 0xcc8b232b, 0xbab54a21, 0xf80e5515, 0xf43181bc, 0xb68a9e88, 0xd56c0e26,
  0x97d71112, 0xe1e97818, 0xa352672c, 0xc0b4f782, 0x820fe8b6, 0xb910dc33, 0x984d53a9, 0xacc82597,
  0x8d95aa0d, 0x9534d2a5, 0xf6d2420b, 0xc2573435, 0xa1b1a49b, 0x9aae901e, 0xd8158f2a, 0xae2be620,
  0xec90f914, 0xc1f2a227, 0x8349bd13, 0xd42a5b83, 0x969144b7, 0xce68e09c, 0xad8e7032, 0xdbb01938,
  0xb8568996, 0xfac8b109, 0x992e21a7, 0xef1048ad, 0x8cf6d803, 0x96b4631c, 0xd40f7c28, 0x836c9ab8,
  0xc1d7858c, 0xae0ec18b, 0xcde85125, 0x8f534e11, 0xe32f9c04, 0xc272139e, 0xb44c7a94, 0x9511f50e,
  0xa2a58b8e, 0xe01e94ba, 0x9620fdb0, 0xd49be284, 0x8c6246af, 0xef84d601, 0xdb01a03f, 0xb8e73091,
  0x95856ba2, 0xb4d8e438, 0xc2e68d32, 0xe3bb02a8, 0xd8a4362d, 0x9a1f2919, 0xbb42a683, 0xec0467b8,
  0xcd59e822, 0xbb678128, 0x9a3a0eb2, 0xe39e2503, 0xa1253a37, 0xc2c3aa99, 0x8078b5ad, 0xb8c2173a,
  0xfa79080e, 0x999f98a0, 0xdb248794, 0xb7585581, 0x9605da1b, 0xe03bb311, 0xc1663c8b, 0xd9c74423,
  0xba21d48d, 0x8ea4a2b3, 0xed42321d, 0xd65d0698, 0x94e619ac, 0xe2d870a6, 0xa0636f92, 0x98d9cd05,
  0xda62d231, 0xb984429f, 0x829b761a, 0xa3c6f980, 0xd5f8908a, 0xf4a51f10, 0xf48038bb, 0x9766a815,
  0xe158c11f, 0x82be51b1, 0xfb1a7a00, 0xb9a16534, 0xeec283a4, 0xac799c90, 0x811bc7a3, 0xc3a0d897,
  0x94c33e07, 0xd6782133, 0xafdc0a82, 0xcc3a9a2c, 0xba04f326, 0xd9e26388, 0x2657d321, 0x64eccc15,
  0x070a5cbb, 0x45b1438f, 0x338f2a85, 0x713435b1, 0x12d2a51f, 0x5069ba2b, 0x29cd919a, 0x3c15683e,
  0x1d48e7a4, 0x302abc97, 0x7291a3a3, 0x1177330d, 0x53cc2c39, 0x25f24533, 0x67495a07, 0x04afcaa9,
  0x4614d59d, 0x7d0be118, 0x5c566e82, 0x68d318bc, 0x498e9726, 0x0b10afb9, 0x49abb08d, 0x1ec8561d,
  0x5c734929, 0x4631f236, 0x25d76298, 0x53e90b92, 0x300f9b3c, 0x1d6dc00f, 0x3c304f95, 0x7e8b50a1,
  0x08b539ab, 0x4a0e269f, 0x29e8b631, 0x6b53a905, 0x12f782b4, 0x33aa0d2e, 0x072f7b10, 0x2672f48a,
  0x3ed38c22, 0x7c689316, 0x1f8e03b8, 0x5d351c8c, 0x2b0b7586, 0x69b06ab2, 0x0a56fa1c, 0x48ede528,
  0x3149ce99, 0x2491373d, 0x05ccb8a7, 0x28aee394, 0x6a15fca0, 0x09f36c0e, 0x4b48733a, 0x3d761a30,
  0x7fcd0504, 0x1c2b95aa, 0x5e908a9e, 0x2734a12f, 0x06692eb5, 0x32ec588b, 0x13b1d711, 0x1394f0ba,
  0x32c97f20, 0x44f7162a, 0x65aa99b0, 0x4b6d5491, 0x09d64ba5, 0x6a30db0b, 0x288bc43f, 0x05e99f0c,
  0x660f0fa2, 0x528a799c, 0x316ce932, 0x69954d19, 0x2b2e522d, 0x5d103b27, 0x1fab2413, 0x6aa445a7,
  0x281f5a93, 0x5e213399, 0x1c9a2cad, 0x653e071c, 0x06d897b2, 0x325de18c, 0x51bb7122, 0x7cd92a11,
  0x3e623525, 0x5d84a58b, 0x6901d3b5, 0x2bbacc81, 0x485c5c2f, 0x0ae7431b, 0x734368aa, 0x521ee730,
  0x669b910e, 0x47c61e94, 0x523bc09b, 0x1080dfaf, 0x73664f01, 0x31dd5035, 0x48797b84, 0x6924f41e,
  0x1f1a9d14, 0x3e47128e, 0x519e5689, 0x132549bd, 0x70c3d913, 0x3278c627, 0x4446af2d, 0x06fdb019,
  0x651b20b7, 0x27a03f83, 0x1cbf0b06, 0x3de2849c, 0x0967f2a2, 0x283a7d38, 0x67f8e300, 0x2543fc34,
  0x46a56c9a, 0x041e73ae, 0x3f01472b, 0x1e5cc8b1, 0x6862a1bb, 0x493f2e21, 0x645d7512, 0x26e66a26,
  0x71858cb6, 0x333e9382, 0x297c289d, 0x4a9ab833, 0x3ca4d139, 0x5f424197, 0x1ddc7908, 0x3c81f692,
  0x29590f36, 0x12463bb3, 0x50fd2487, 0x331bb429, 0x71a0ab1d, 0x079ec217, 0x4525dd23, 0x26c34d8d,
  0x647852b9, 0x0ba116be, 0x2afc9924, 0x5cc2f02e, 0x11e3ada1, 0x5358b295, 0x30be223b, 0x72053d0f,
  0x77394c30, 0x5664c3aa, 0x62e1b594, 0x43bc3a0e, 0x78a30e8b, 0x3a1811bf, 0x59fe8111, 0x1b459e25,
  0x2fc0e81b, 0x4c2678b5, 0x0e9d6781, 0x3627c516, 0x749cda22, 0x177a4a8c, 0x55c155b8, 0x2c657e09,
  0x0d38f193, 0x7b069899, 0x5a5b1703, 0x18c52f9c, 0x5a7e30a8, 0x0d1dd638, 0x4fa6c90c, 0x55e47213,
  0x3602e2bd, 0x403c8bb7, 0x23da1b19, 0x4c035f1e, 0x6d5ed084, 0x1b60b98e, 0x3a3d3614, 0x43991da5,
  0x62c4923f, 0x207f8d0b, 0x0c5b839d, 0x4ee09ca9, 0x19837a39, 0x5b38650d, 0x229c4ebc, 0x417ade12,
  0x3744b718, 0x54a227b6, 0x79c07c85, 0x1a26ec2b, 0x2ea39a15, 0x4d450abb, 0x5707b1a4, 0x15bcae90,
  0x6382c79a, 0x2139d8ae, 0x211cff05, 0x63a7e031, 0x1599893b, 0x5722960f, 0x0fdb3224, 0x6c3da28a,
  0x58b8d4b4, 0x3b5e441a, 0x163c1f29, 0x376190b3, 0x03e4e68d, 0x22b96917, 0x5b1d42a6, 0x19a65d92,
  0x7a40cd3c, 0x38fbd208, 0x4ec5bb02, 0x0c7ea436, 0x6f983498, 0x2d232bac, 0x7971c582, 0x1a97552c,
  0x6ca93c26, 0x0f4fac88, 0x150d1797, 0x57b608a3, 0x00d5ee33, 0x426ef107, 0x6f0caa34, 0x2db7b500,
  0x4e5125ae, 0x0cea3a9a, 0x7ad45390, 0x386f4ca4, 0x5b89dc0a, 0x1932c33e, 0x6096e88f, 0x41cb6715,
  0x754e112b, 0x54139eb1, 0x5436b91a, 0x168da62e, 0x756b3680, 0x37d029b4, 0x41ee40be, 0x03555f8a,
  0x60b3cf24, 0x1917e495, 0x384a6b0f, 0x0ccf1d31, 0x2d9292ab, 0x424bd6ac, 0x63165936, 0x57932f08,
  0x76cea092, 0x0f6a8b23, 0x4dd19417, 0x2e3704b9, 0x6c8c1b8d, 0x1ab27287, 0x58096db3, 0x7954e229,
  0x61f59a81, 0x234e85b5, 0x742d6325, 0x36967c11, 0x2cd4c70e, 0x4f3257a0, 0x390c3eaa, 0x5aeaae04,
  0x3533ea03, 0x146e6599, 0x20eb13a7, 0x01b69c3d, 0x3aa9a8b8, 0x7812b78c, 0x1bf42722, 0x594f3816,
  0x2f71511c, 0x6dca4e28, 0x0e2cde86, 0x4c97c1b2, 0x4cb2e619, 0x0e09f92d, 0x78379027, 0x3a8c8f13,
  0x0193bb96, 0x62752b38, 0x56f05d06, 0x3516cda8, 0x1874969b, 0x7b920635, 0x4f17700b, 0x2cf1e0a5,
  0x17eed420, 0x5555cb14, 0x236ba21e, 0x61d0bd2a
]

def ext_A_32_12_15 : List Nat :=
[
  0x03739566, 0x073e34c5, 0x0d2c197e, 0x11cbca66, 0x19f901ec, 0x228d34f3, 0x2419ebf0, 0x24f488fa,
  0x275006df, 0x30e8a7ca, 0x31562c67, 0x341b54dc, 0x4351d879, 0x44c7f4c1, 0x4827adc6, 0x4a9b4a4d,
  0x4af26174, 0x4e61c745, 0x4f81e2e8, 0x5663a478, 0x584a99e5, 0x5da848d9, 0x627a2ac3, 0x62b88579,
  0x658c66c6, 0x660a7749, 0x69601fd8, 0x73c23346, 0x7451b8c6, 0x7e2806ec, 0x84b365e8, 0x855f0b68,
  0x870585fa, 0x880da775, 0x8bea02d5, 0x8c5c625b, 0x91c6745c, 0x9452b374, 0x9e4278c9, 0xa3809f74,
  0xa403a95f, 0xa4eea161, 0xa5c940eb, 0xa9c39c49, 0xaa60aa6d, 0xab486cf0, 0xae753062, 0xb01533da,
  0xb744494e, 0xc5193e54, 0xd03ce06e, 0xd2a153e4, 0xd78f8049, 0xde262b60, 0xe0647d64, 0xf2b284c6,
  0xf935a850, 0xfd819162
]

def code_A_32_12_15 : List Nat :=
  baseWords_A_32_12_15 ++ ext_A_32_12_15

theorem baseWords_eq_A_32_12_15 :
    idxs_A_32_12_15.map (fun m => compressWord (0xd9a82cde ^^^ bchWord m) 0x0) = baseWords_A_32_12_15 := rfl

theorem checkBase_A_32_12_15 :
    checkBaseIdxs 0xd9a82cde 0x0 0x0 15 32 idxs_A_32_12_15 = true := rfl

theorem checkExtV_A_32_12_15 :
    checkExtValid 32 15 ext_A_32_12_15 = true := rfl

theorem checkExtP_A_32_12_15 :
    checkExtPairs 12 ext_A_32_12_15 = true := rfl

set_option maxHeartbeats 1200000 in
theorem checkCross_A_32_12_15 :
    checkExtCross 12 baseWords_A_32_12_15 ext_A_32_12_15 = true := rfl

theorem world_record_A_32_12_15 :
    ∃ C : List Nat, IsConstantWeightCode 32 12 15 C ∧ C.length = 630 ∧ 630 > 629 := by
  refine ⟨code_A_32_12_15, ?_, ?_, by decide⟩
  · exact bch_extension_sound 32 15 0xd9a82cde 0x0 0x0
      (by decide) rfl idxs_A_32_12_15 baseWords_A_32_12_15 ext_A_32_12_15
      baseWords_eq_A_32_12_15 checkBase_A_32_12_15 checkExtV_A_32_12_15 checkExtP_A_32_12_15 checkCross_A_32_12_15
  · rfl

-- ============================================================
-- 8. Broken-Model Negative Controls (5 Independent Failure Modes)
-- ============================================================

theorem neg_ctrl_duplicate_word :
    ¬ IsConstantWeightCode 30 12 15 [0x22e7184f, 0x22e7184f] := by
  intro ⟨_, hpw⟩
  have hne : (0x22e7184f : Nat) ≠ 0x22e7184f :=
    ((List.pairwise_cons.mp hpw).1 0x22e7184f (List.mem_cons_self ..)).1
  exact hne rfl

theorem neg_ctrl_wrong_weight :
    ¬ IsConstantWeightCode 30 12 15 [0x22e7184e] := by
  intro ⟨hv, _⟩
  have hw := (hv 0x22e7184e (List.mem_cons_self ..)).2
  have h14 : weightN 30 0x22e7184e = 14 := by
    rw [weightN_eq_popcount32_of_lt 30 0x22e7184e (by decide) (by decide)]
    rfl
  omega

theorem neg_ctrl_distance_violation :
    ¬ IsConstantWeightCode 32 12 13 [0x11d9d25, 0x11d98da] := by
  intro ⟨_, hpw⟩
  have hd : 12 ≤ hammingDistN 32 0x11d9d25 0x11d98da :=
    ((List.pairwise_cons.mp hpw).1 0x11d98da (List.mem_cons_self ..)).2
  have h10 : hammingDistN 32 0x11d9d25 0x11d98da = 10 := by
    unfold hammingDistN
    rw [← popcount32_eq_weightN32]
    rfl
  omega

theorem neg_ctrl_out_of_range_bit :
    ¬ IsConstantWeightCode 30 12 15 [0x62e7184e] := by
  intro ⟨hv, _⟩
  have hlt := (hv 0x62e7184e (List.mem_cons_self ..)).1
  have hge : 2 ^ 30 ≤ 0x62e7184e := by decide
  omega

theorem neg_ctrl_corrupted_record_ext :
    ¬ IsConstantWeightCode 32 12 15 (0x3739564 :: baseWords_A_32_12_15) := by
  intro ⟨hv, _⟩
  have hw := (hv 0x3739564 (List.mem_cons_self ..)).2
  have h14 : weightN 32 0x3739564 = 14 := by
    rw [← popcount32_eq_weightN32]
    rfl
  omega

end BrouwerCwcWorldRecords

#print axioms BrouwerCwcWorldRecords.hammingDist_add_two_overlap
#print axioms BrouwerCwcWorldRecords.permutation_isometry
#print axioms BrouwerCwcWorldRecords.xor_coset_isometry
#print axioms BrouwerCwcWorldRecords.compressWord_isometry
#print axioms BrouwerCwcWorldRecords.orbit_isometry_preserves_code
#print axioms BrouwerCwcWorldRecords.banded_doubling_sound
#print axioms BrouwerCwcWorldRecords.bch32_min_weight
#print axioms BrouwerCwcWorldRecords.world_record_A_30_12_15
#print axioms BrouwerCwcWorldRecords.world_record_A_32_12_13
#print axioms BrouwerCwcWorldRecords.world_record_A_32_12_15
#print axioms BrouwerCwcWorldRecords.neg_ctrl_duplicate_word
#print axioms BrouwerCwcWorldRecords.neg_ctrl_wrong_weight
#print axioms BrouwerCwcWorldRecords.neg_ctrl_distance_violation
#print axioms BrouwerCwcWorldRecords.neg_ctrl_out_of_range_bit
#print axioms BrouwerCwcWorldRecords.neg_ctrl_corrupted_record_ext
