/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
proofs/BrouwerCwcD12Wave2WorldRecords.lean

Zero-Mathlib, purely kernel-reduced Lean 4.36.0 semantic proof certifying
live December 2026 Brouwer constant-weight code A(n, 12, w) world records
discovered by Pure Seeded OM-2 + live 48-SM Blackwell GB10 (SM121):
  1. A(32, 12, 15) >= 642 (beats live Brouwer 630 by +12, beats Dot 633)
  2. A(32, 12, 13) >= 441 (beats live Brouwer 435 by +6)
  3. A(30, 12, 15) >= 309 (beats live Brouwer 304 by +5)
  4. A(30, 12, 14) >= 290 (beats live Brouwer 289 by +1)
  5. A(32, 12, 11) >= 217 (beats live Brouwer 215 by +2)
  6. A(29, 12, 14) >= 176 (beats live Brouwer 174 by +2)
  7. A(29, 12, 13) >= 155 (beats live Brouwer 154 by +1)
  8. A(29, 12, 12) >= 129 (beats live Brouwer 121 by +8)
  9. A(28, 12, 11) >= 71 (beats live Brouwer 65 by +6)
  10. A(27, 12, 11) >= 58 (beats live Brouwer 54 by +4)

Proof architecture (100% kernel-reduced, 0 sorry, 0 native_decide, standard core axioms only):
  * Canonical bitwise semantics: weightN, hammingDistN, overlapN, IsConstantWeightCode
  * Exact identity: hammingDistN n x y + 2 * overlapN n x y = weightN n x + weightN n y
  * Verified fast popcount32 soundness into weightN
  * Linearity & exhaustive minimum weight (>= 12) of the [32, 11, 12] extended dual BCH code
  * Chunked kernel-reduced soundness bridges:
      - bch_extension_sound (O(M) BCH coset base + chunked cross/ext verification)
      - direct_code_sound (chunked exhaustive C(M,2) verification for arbitrary non-BCH codes)
  * 5 broken-model negative controls (`neg_ctrl_*`)
-/

set_option maxRecDepth 32768

namespace BrouwerCwcD12Wave2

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

-- ============================================================
-- 2. Fast Kernel-Reduced Popcount32 & Soundness into weightN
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
-- 3. Pure [32, 11, 12] Extended Dual BCH Code & Linearity Proof
-- ============================================================

def bchBasis : List Nat :=
  [0x6b208368, 0x25a4063a, 0x11e3881a, 0x08368d64, 0x05e02785, 0x03f6c26e, 0x011086fd, 0x009e142f, 0x0075f3e5, 0x002caea3, 0xffffffff]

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
-- 4. Generic Chunked Kernel Verifiers (BCH-Core & General Direct)
-- ============================================================

def checkWordValid (n w x : Nat) : Bool :=
  (x < 2 ^ n) && (popcount32 x == w)

def checkDistAgainst (d x : Nat) : List Nat → Bool
  | [] => true
  | y :: ys => if d ≤ popcount32 (x ^^^ y) then checkDistAgainst d x ys else false

def checkPairs (d : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkDistAgainst d x xs then checkPairs d xs else false

def checkCross (d : Nat) (rhs : List Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkDistAgainst d x rhs then checkCross d rhs xs else false

def checkValidList (n w : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkWordValid n w x then checkValidList n w xs else false

def checkBchBaseOne (e w m : Nat) : Bool :=
  let y := e ^^^ bchWord m
  (m < 2048) && (y < 2 ^ 32) && (popcount32 y == w)

def checkBchBaseIdxs (e w : Nat) : List Nat → Bool
  | [] => true
  | [m] => checkBchBaseOne e w m
  | m1 :: m2 :: rest =>
    if checkBchBaseOne e w m1 then
      if m1 < m2 then checkBchBaseIdxs e w (m2 :: rest) else false
    else false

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

theorem checkValidList_sound (n w : Nat) (hn : n ≤ 32) :
    ∀ L, checkValidList n w L = true → ∀ x ∈ L, x < 2 ^ n ∧ weightN n x = w := by
  intro L h
  induction L with
  | nil => intro _ hm; cases hm
  | cons x xs ih =>
    unfold checkValidList at h
    split at h
    · next hxv =>
      simp only [checkWordValid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hxv
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hxs
      · exact ⟨hxv.1, by rw [weightN_eq_popcount32_of_lt n z hn hxv.1]; exact hxv.2⟩
      · exact ih h z hxs
    · cases h

theorem checkPairs_sound (n d : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) :
    ∀ L, (∀ x ∈ L, x < 2 ^ n) → checkPairs d L = true →
      L.Pairwise (fun x y => x ≠ y ∧ d ≤ hammingDistN n x y) := by
  intro L hL hchk
  induction L with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    unfold checkPairs at hchk
    split at hchk
    · next hda =>
      have hx : x < 2 ^ n := hL x (List.mem_cons_self ..)
      have hxs : ∀ y ∈ xs, y < 2 ^ n := fun y hy => hL y (List.mem_cons_of_mem x hy)
      exact List.pairwise_cons.mpr ⟨checkDistAgainst_sound n d x hn hx hd xs hxs hda, ih hxs hchk⟩
    · cases hchk

theorem checkCross_sound (n d : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) (rhs : List Nat)
    (hrhs : ∀ y ∈ rhs, y < 2 ^ n) :
    ∀ lhs, (∀ x ∈ lhs, x < 2 ^ n) → checkCross d rhs lhs = true →
      ∀ x ∈ lhs, ∀ y ∈ rhs, x ≠ y ∧ d ≤ hammingDistN n x y := by
  intro lhs hlhs hchk
  induction lhs with
  | nil => intro _ h; cases h
  | cons x xs ih =>
    unfold checkCross at hchk
    split at hchk
    · next hda =>
      have hx : x < 2 ^ n := hlhs x (List.mem_cons_self ..)
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hxs
      · exact checkDistAgainst_sound n d z hn hx hd rhs hrhs hda
      · exact ih (fun u hu => hlhs u (List.mem_cons_of_mem x hu)) hchk z hxs
    · cases hchk

theorem checkCross_append_left (d : Nat) (rhs L1 L2 : List Nat)
    (h1 : checkCross d rhs L1 = true) (h2 : checkCross d rhs L2 = true) :
    checkCross d rhs (L1 ++ L2) = true := by
  induction L1 with
  | nil => exact h2
  | cons x xs ih =>
    rw [List.cons_append]
    unfold checkCross at h1 ⊢
    split at h1
    · next hda =>
      simp only [hda, ↓reduceIte]
      exact ih h1
    · cases h1

theorem checkValidList_append (n w : Nat) (L1 L2 : List Nat)
    (h1 : checkValidList n w L1 = true) (h2 : checkValidList n w L2 = true) :
    checkValidList n w (L1 ++ L2) = true := by
  induction L1 with
  | nil => exact h2
  | cons x xs ih =>
    rw [List.cons_append]
    unfold checkValidList at h1 ⊢
    split at h1
    · next hv =>
      simp only [hv, ↓reduceIte]
      exact ih h1
    · cases h1

theorem code_append_sound (n d w : Nat) (C1 C2 : List Nat)
    (h1 : IsConstantWeightCode n d w C1)
    (h2 : IsConstantWeightCode n d w C2)
    (hc : ∀ x ∈ C1, ∀ y ∈ C2, x ≠ y ∧ d ≤ hammingDistN n x y) :
    IsConstantWeightCode n d w (C1 ++ C2) := by
  constructor
  · intro z hz
    rcases List.mem_append.mp hz with hz1 | hz2
    · exact h1.1 z hz1
    · exact h2.1 z hz2
  · rw [List.pairwise_append]
    exact ⟨h1.2, h2.2, hc⟩

theorem direct_chunk_sound (n d w : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) (C : List Nat)
    (hv : checkValidList n w C = true) (hp : checkPairs d C = true) :
    IsConstantWeightCode n d w C := by
  have hval := checkValidList_sound n w hn C hv
  exact ⟨hval, checkPairs_sound n d hn hd C (fun x hx => (hval x hx).1) hp⟩

theorem checkBchBaseOne_sound (e w m : Nat) (h : checkBchBaseOne e w m = true) :
    m < 2048 ∧ (e ^^^ bchWord m) < 2 ^ 32 ∧ popcount32 (e ^^^ bchWord m) = w := by
  unfold checkBchBaseOne at h
  dsimp only at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem checkBchBaseIdxs_sound (e w : Nat) :
    ∀ L, checkBchBaseIdxs e w L = true →
      L.Pairwise (· < ·) ∧
      (∀ m ∈ L, m < 2048 ∧ (e ^^^ bchWord m) < 2 ^ 32 ∧ popcount32 (e ^^^ bchWord m) = w) := by
  intro L
  induction L with
  | nil => intro _; exact ⟨List.Pairwise.nil, by intro _ h; cases h⟩
  | cons a rest ih =>
    cases rest with
    | nil =>
      intro h
      unfold checkBchBaseIdxs at h
      have ha := checkBchBaseOne_sound e w a h
      refine ⟨List.pairwise_singleton .., ?_⟩
      intro m hm
      rcases List.mem_cons.mp hm with rfl | hnil
      · exact ha
      · cases hnil
    | cons c cs =>
      intro h
      unfold checkBchBaseIdxs at h
      split at h
      · next ha1 =>
        split at h
        · next hac =>
          have ha := checkBchBaseOne_sound e w a ha1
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

theorem bch_base_code_sound (w e : Nat) (idxs baseWords : List Nat)
    (hBaseEq : idxs.map (fun m => e ^^^ bchWord m) = baseWords)
    (hBaseOk : checkBchBaseIdxs e w idxs = true) :
    IsConstantWeightCode 32 12 w baseWords := by
  rcases checkBchBaseIdxs_sound e w idxs hBaseOk with ⟨hlt, hmem⟩
  rw [← hBaseEq]
  constructor
  · intro z hz
    rcases List.mem_map.mp hz with ⟨m, hm, rfl⟩
    rcases hmem m hm with ⟨_, hlt32, hpop⟩
    exact ⟨hlt32, by rw [← popcount32_eq_weightN32]; exact hpop⟩
  · rw [List.pairwise_map]
    have himp : idxs.Pairwise (fun m1 m2 => m1 < m2 ∧ m1 < 2048 ∧ m2 < 2048) := by
      clear hBaseEq hBaseOk
      induction idxs with
      | nil => exact List.Pairwise.nil
      | cons a t ih =>
        have hpw := List.pairwise_cons.mp hlt
        have ha := (hmem a (List.mem_cons_self ..)).1
        refine List.pairwise_cons.mpr ⟨?_, ih hpw.2 (fun u hu => hmem u (List.mem_cons_of_mem a hu))⟩
        intro b hb
        exact ⟨hpw.1 b hb, ha, (hmem b (List.mem_cons_of_mem a hb)).1⟩
    refine himp.imp ?_
    intro m1 m2 ⟨h12, hm1, hm2⟩
    have hxor_ne : m1 ^^^ m2 ≠ 0 := by
      intro h0
      have heq : m1 = m2 := by
        have := congrArg (· ^^^ m2) h0
        rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero, Nat.zero_xor] at this
        exact this
      omega
    have hxor_lt : m1 ^^^ m2 < 2048 := by
      have h2048 : 2048 = 2 ^ 11 := rfl
      rw [h2048] at hm1 hm2 ⊢
      exact Nat.xor_lt_two_pow hm1 hm2
    have hdist : 12 ≤ hammingDistN 32 (e ^^^ bchWord m1) (e ^^^ bchWord m2) := by
      rw [xor_coset_isometry]
      unfold hammingDistN
      rw [bchWord_xor]
      exact bch32_min_weight (m1 ^^^ m2) (by omega) hxor_lt
    have hne : (e ^^^ bchWord m1) ≠ (e ^^^ bchWord m2) := by
      intro heq
      rw [heq, hammingDistN_self] at hdist
      omega
    exact ⟨hne, hdist⟩

theorem bch_extension_sound (w e : Nat) (idxs baseWords ext : List Nat)
    (hBaseEq : idxs.map (fun m => e ^^^ bchWord m) = baseWords)
    (hBaseOk : checkBchBaseIdxs e w idxs = true)
    (hExtOk : IsConstantWeightCode 32 12 w ext)
    (hCross : checkCross 12 baseWords ext = true) :
    IsConstantWeightCode 32 12 w (baseWords ++ ext) := by
  have hBase := bch_base_code_sound w e idxs baseWords hBaseEq hBaseOk
  have hCrossRel := checkCross_sound 32 12 (by decide) (by decide) baseWords
    (fun b hb => (hBase.1 b hb).1) ext (fun u hu => (hExtOk.1 u hu).1) hCross
  refine code_append_sound 32 12 w baseWords ext hBase hExtOk ?_
  intro b hb u hu
  have hrel := hCrossRel u hu b hb
  exact ⟨Ne.symm hrel.1, by rw [hammingDistN_comm]; exact hrel.2⟩


-- ============================================================
-- Record: A(32, 12, 15) >= 642 (beats 633, Brouwer=630)
-- ============================================================

def idxs_A_32_12_15 : List Nat :=
[
  0, 1, 2, 3, 4, 5, 8, 9, 15, 16, 17, 19, 20, 21, 22, 23,
  24, 25, 26, 28, 29, 30, 31, 33, 34, 35, 37, 39, 41, 43, 45, 46,
  55, 60, 61, 63, 65, 68, 69, 70, 72, 73, 74, 75, 77, 81, 82, 86,
  87, 88, 89, 90, 93, 94, 96, 97, 98, 100, 102, 106, 107, 110, 111, 113,
  115, 116, 117, 119, 124, 126, 127, 129, 130, 132, 133, 134, 138, 139, 140, 144,
  146, 147, 148, 149, 150, 151, 152, 153, 154, 157, 158, 160, 161, 163, 165, 166,
  169, 174, 175, 177, 179, 182, 184, 185, 188, 192, 193, 198, 202, 203, 207, 208,
  209, 211, 218, 220, 221, 225, 226, 227, 229, 231, 232, 234, 235, 236, 241, 244,
  245, 247, 252, 253, 255, 256, 257, 259, 261, 263, 265, 266, 267, 268, 271, 272,
  274, 276, 278, 279, 280, 281, 282, 283, 284, 285, 287, 292, 293, 294, 298, 300,
  302, 303, 306, 308, 309, 310, 311, 312, 314, 315, 316, 318, 320, 322, 323, 324,
  325, 326, 327, 329, 334, 335, 336, 337, 338, 339, 341, 342, 343, 344, 345, 346,
  347, 348, 350, 351, 353, 354, 360, 362, 367, 368, 374, 375, 376, 378, 379, 382,
  383, 384, 385, 386, 389, 391, 394, 396, 401, 402, 407, 409, 412, 421, 422, 423,
  424, 425, 426, 427, 429, 432, 433, 435, 437, 438, 440, 441, 443, 445, 447, 450,
  451, 458, 460, 461, 464, 465, 466, 467, 468, 469, 470, 472, 475, 476, 478, 479,
  481, 483, 485, 494, 496, 498, 499, 503, 507, 508, 509, 510, 511, 512, 519, 523,
  526, 527, 529, 530, 532, 534, 535, 536, 537, 538, 539, 540, 541, 542, 545, 551,
  553, 554, 557, 558, 559, 561, 563, 565, 566, 568, 569, 572, 573, 574, 575, 580,
  581, 582, 583, 585, 588, 589, 590, 593, 595, 599, 600, 603, 604, 605, 606, 610,
  611, 613, 614, 615, 619, 621, 625, 630, 631, 633, 636, 637, 638, 639, 640, 642,
  643, 644, 645, 648, 650, 651, 656, 658, 660, 661, 662, 664, 666, 668, 669, 671,
  674, 675, 676, 680, 681, 682, 683, 685, 686, 687, 689, 691, 692, 694, 695, 696,
  698, 699, 700, 701, 702, 703, 705, 706, 707, 708, 711, 714, 716, 717, 718, 719,
  720, 722, 724, 729, 730, 731, 735, 740, 741, 743, 745, 746, 749, 750, 751, 753,
  754, 755, 758, 763, 766, 767, 769, 771, 773, 774, 775, 777, 779, 781, 787, 788,
  789, 790, 791, 792, 793, 794, 796, 797, 800, 802, 803, 804, 806, 809, 810, 811,
  812, 814, 816, 818, 821, 822, 823, 824, 827, 829, 830, 831, 833, 835, 836, 837,
  838, 840, 841, 842, 843, 844, 850, 852, 854, 857, 858, 859, 860, 861, 865, 870,
  871, 872, 873, 875, 876, 879, 880, 883, 884, 885, 887, 888, 889, 890, 891, 893,
  894, 895, 898, 899, 901, 902, 903, 904, 906, 910, 912, 916, 917, 918, 919, 920,
  921, 922, 924, 926, 931, 933, 934, 936, 938, 939, 940, 941, 942, 943, 944, 945,
  946, 947, 948, 950, 951, 952, 954, 958, 960, 961, 962, 963, 964, 965, 967, 968,
  969, 972, 973, 975, 981, 982, 985, 989, 990, 994, 996, 1000, 1001, 1003, 1004, 1005,
  1006, 1007, 1009, 1010, 1011, 1012, 1013, 1015, 1016, 1017, 1018, 1019, 1020, 1021
]

def baseWords_A_32_12_15 : List Nat :=
[
  0x7c679680, 0x174715e8, 0x59c390ba, 0x32e313d2, 0x6d841e9a, 0x06a49df2, 0x74511be4, 0x1f71988c,
  0x2b3616ac, 0x7987b105, 0x12a7326d, 0x37033457, 0x6864391f, 0x0344ba77, 0x4dc03f25, 0x26e0bc4d,
  0x71b13c61, 0x1a91bf09, 0x54153a5b, 0x6052b47b, 0x0b723713, 0x45f6b241, 0x2ed63129, 0x14b1d786,
  0x5a3552d4, 0x3115d1bc, 0x05525f9c, 0x20f659a6, 0x1c875ae2, 0x39235cd8, 0x0d64d2f8, 0x43e057aa,
  0x25167e23, 0x63a47615, 0x0884f57d, 0x2d20f347, 0x16579315, 0x6c949867, 0x07b41b0f, 0x49309e5d,
  0x75419d19, 0x1e611e71, 0x50e59b23, 0x3bc5184b, 0x0f82966b, 0x13b7b490, 0x5d3331c2, 0x4cd0b9d8,
  0x27f03ab0, 0x70a1ba9c, 0x1b8139f4, 0x5505bca6, 0x0a62b1ee, 0x44e634bc, 0x7e81d213, 0x15a1517b,
  0x5b25d429, 0x6f625a09, 0x4ac65c33, 0x5313594d, 0x3833da25, 0x42f0d157, 0x29d0523f, 0x104176fe,
  0x35e570c4, 0x6a827d8c, 0x01a2fee4, 0x2406f8de, 0x62b4f0e8, 0x4710f6d2, 0x2c3075ba, 0x17d901c7,
  0x595d8495, 0x6d1a0ab5, 0x063a89dd, 0x48be0c8f, 0x516b09f1, 0x3a4b8a99, 0x652c87d1, 0x7919a52a,
  0x5cbda310, 0x379d2078, 0x68fa2d30, 0x03daae58, 0x4d5e2b0a, 0x267ea862, 0x712f284e, 0x1a0fab26,
  0x548b2e74, 0x0bec233c, 0x4568a66e, 0x7f0f40c1, 0x142fc3a9, 0x318bc593, 0x05cc4bb3, 0x4b48cee1,
  0x1c194ecd, 0x437e4385, 0x285ec0ed, 0x11cfe42c, 0x346be216, 0x4ea8e964, 0x72d9ea20, 0x19f96948,
  0x633a623a, 0x7de90452, 0x16c9873a, 0x49ae8a72, 0x507b8f0c, 0x3b5b0c64, 0x2ab8847e, 0x780923d7,
  0x1329a0bf, 0x368da685, 0x559ba889, 0x61dc26a9, 0x0afca5c1, 0x153f4554, 0x5bbbc006, 0x309b436e,
  0x04dccd4e, 0x2178cb74, 0x76294b58, 0x538d4d62, 0x38adce0a, 0x67cac342, 0x10df62d1, 0x6a1c69a3,
  0x013ceacb, 0x2498ecf1, 0x622ae4c7, 0x090a67af, 0x2cae6195, 0x7c126565, 0x1732e60d, 0x3296e037,
  0x06d16e17, 0x2375682d, 0x1f046b69, 0x5180ee3b, 0x3aa06d53, 0x65c7601b, 0x2b43e549, 0x79f242e0,
  0x5c5644da, 0x6811cafa, 0x4db5ccc0, 0x26954fa8, 0x71c4cf84, 0x1ae44cec, 0x5460c9be, 0x3f404ad6,
  0x6027479e, 0x0b07c4f6, 0x2ea3c2cc, 0x6e072f11, 0x0527ac79, 0x4ba3292b, 0x52762c55, 0x6631a275,
  0x4395a44f, 0x28b52727, 0x5fa086b4, 0x6be70894, 0x00c78bfc, 0x4e430eae, 0x25638dc6, 0x72320dea,
  0x57960bd0, 0x3cb688b8, 0x63d185f0, 0x467583ca, 0x7d02e398, 0x58a6e5a2, 0x338666ca, 0x6ce16b82,
  0x07c1e8ea, 0x49456db8, 0x2265eed0, 0x1e14ed94, 0x4173e0dc, 0x2a5363b4, 0x78e2c41d, 0x13c24775,
  0x5d46c227, 0x3666414f, 0x0221cf6f, 0x4ca54a3d, 0x2785c955, 0x70d44979, 0x1bf4ca11, 0x55704f43,
  0x3e50cc2b, 0x6137c163, 0x4493c759, 0x2fb34431, 0x15d4a29e, 0x5b5027cc, 0x76c2ac92, 0x5366aaa8,
  0x29a5a1da, 0x7b140673, 0x4f538853, 0x24730b3b, 0x73228b17, 0x56868d2d, 0x3da60e45, 0x47650537,
  0x2c45865f, 0x7c8c714a, 0x17acf222, 0x59287770, 0x064f7a38, 0x23eb7c02, 0x511efa14, 0x65597434,
  0x124cd5a7, 0x5cc850f5, 0x260b5b87, 0x1a7a58c3, 0x60b953b1, 0x05b9b856, 0x4b3d3d04, 0x201dbe6c,
  0x774c3e40, 0x1c6cbd28, 0x52e8387a, 0x39c8bb12, 0x0d8f3532, 0x7a9a94a1, 0x11ba17c9, 0x341e11f3,
  0x00599fd3, 0x4edd1a81, 0x72ac19c5, 0x198c9aad, 0x3c289c97, 0x086f12b7, 0x2dcb148d, 0x5838f18d,
  0x331872e5, 0x500e7ce9, 0x6449f2c9, 0x0f6971a1, 0x787cd032, 0x135c535a, 0x5dd8d608, 0x36f85560,
  0x699f5828, 0x02bfdb40, 0x4c3b5e12, 0x704a5d56, 0x3eced804, 0x61a9d54c, 0x440dd376, 0x2f2d501e,
  0x154ab6b1, 0x30eeb08b, 0x04a93eab, 0x421b369d, 0x7b8a125c, 0x5e2e1466, 0x350e970e, 0x24ed1f14,
  0x3d381a6a, 0x625f1722, 0x097f944a, 0x47fb1118, 0x2cdb9270, 0x7c4b3823, 0x232c356b, 0x3af93015,
  0x403a3b67, 0x2b1ab80f, 0x128b9cce, 0x5c0f199c, 0x684897bc, 0x4dec9186, 0x26cc12ee, 0x719d92c2,
  0x1abd11aa, 0x543994f8, 0x3f191790, 0x607e1ad8, 0x0b5e99b0, 0x45da1ce2, 0x149d7925, 0x20daf705,
  0x1cabf441, 0x522f7113, 0x0d487c5b, 0x43ccf909, 0x28ec7a61, 0x117d5ea0, 0x34d9589a, 0x009ed6ba,
  0x4e1a53e8, 0x726b50ac, 0x194bd3c4, 0x6388d8b6, 0x08a85bde, 0x462cde8c, 0x2d0c5de4, 0x6cb836c4,
  0x0798b5ac, 0x491c30fe, 0x223cb396, 0x1e4db0d2, 0x648ebba0, 0x0fae38c8, 0x412abd9a, 0x139b1a33,
  0x363f1c09, 0x27dc9413, 0x708d143f, 0x3e09916d, 0x616e9c25, 0x0a4e1f4d, 0x44ca9a1f, 0x5b097a8a,
  0x3029f9e2, 0x046e77c2, 0x4aeaf290, 0x21ca71f8, 0x381f7486, 0x0c58faa6, 0x106dd85d, 0x4f0ad515,
  0x242a567d, 0x185b5539, 0x62985e4b, 0x09b8dd23, 0x473c5871, 0x2c1cdb19, 0x7cd52c0c, 0x59712a36,
  0x3251a95e, 0x6d36a416, 0x0616277e, 0x74e3a168, 0x5147a752, 0x3a67243a, 0x79350b89, 0x5c910db3,
  0x68d68393, 0x03f600fb, 0x4d7285a9, 0x710386ed, 0x54a780d7, 0x60e00ef7, 0x0bc08d9f, 0x2e648ba5,
  0x5a87e858, 0x31a76b30, 0x6ec06678, 0x77156306, 0x1c35e06e, 0x52b1653c, 0x3991e654, 0x0dd66874,
  0x4352ed26, 0x28726e4e, 0x11e34a8f, 0x34474cb5, 0x6b2041fd, 0x4e8447c7, 0x25a4c4af, 0x72f54483,
  0x575142b9, 0x3c71c1d1, 0x6316cc99, 0x08364ff1, 0x46b2caa3, 0x2d9249cb, 0x16e52999, 0x5861accb,
  0x33412fa3, 0x6c2622eb, 0x22a2a7b9, 0x505721af, 0x6410af8f, 0x0f302ce7, 0x41b4a9b5, 0x2a942add,
  0x78258d74, 0x5d818b4e, 0x69c6056e, 0x1b338378, 0x55b7062a, 0x3e978542, 0x2f740d58, 0x6fd0e085,
  0x04f063ed, 0x215465d7, 0x1d256693, 0x53a1e3c1, 0x0cc6ee89, 0x42426bdb, 0x2962e8b3, 0x10f3cc72,
  0x5e774920, 0x3557ca48, 0x4f94c13a, 0x3d61472c, 0x47a24c5e, 0x2c82cf36, 0x171e48ae, 0x32ba4e94,
  0x06fdc0b4, 0x487945e6, 0x2359c68e, 0x1f28c5ca, 0x3a8cc3f0, 0x0ecb4dd0, 0x375a6911, 0x683d6459,
  0x031de731, 0x4d996263, 0x26b9e10b, 0x71e86127, 0x1ac8e24f, 0x544c671d, 0x600be93d, 0x0b2b6a55,
  0x7fc809a8, 0x5a6c0f92, 0x314c8cfa, 0x6e2b81b2, 0x4b8f8788, 0x1cde07a4, 0x525a82f6, 0x397a019e,
  0x661d0cd6, 0x43b90aec, 0x7a282e2d, 0x5f8c2817, 0x00eb255f, 0x4e6fa00d, 0x254f2365, 0x721ea349,
  0x3c9a261b, 0x08dda83b, 0x46592d69, 0x2d79ae01, 0x160ece53, 0x33aac869, 0x6ccdc521, 0x07ed4649,
  0x4969c31b, 0x7518c05f, 0x1e384337, 0x50bcc665, 0x3b9c450d, 0x64fb4845, 0x5d6a6c84, 0x692de2a4,
  0x4c89e49e, 0x1bd864b2, 0x555ce1e0, 0x3e7c6288, 0x611b6fc0, 0x0a3beca8, 0x15f80c3d, 0x4a9f0175,
  0x21bf821d, 0x76ee0231, 0x1dce8159, 0x386a8763, 0x670d8a2b, 0x29890f79, 0x7b38a8d0, 0x35bc2d82,
  0x6adb20ca, 0x01fba3a2, 0x245fa598, 0x730e25b4, 0x182ea6dc, 0x56aa238e, 0x3d8aa0e6, 0x09cd2ec6,
  0x4749ab94, 0x2c6928fc, 0x5904d9d3, 0x32245abb, 0x0663d49b, 0x48e751c9, 0x23c7d2a1, 0x7496528d,
  0x513254b7, 0x40d1dcad, 0x7940f86c, 0x68a37076, 0x0383f31e, 0x4d07764c, 0x2627f524, 0x71767508,
  0x1a56f660, 0x54d27332, 0x6095fd12, 0x4531fb28, 0x31d298d5, 0x059516f5, 0x4b1193a7, 0x776090e3,
  0x52c496d9, 0x39e415b1, 0x668318f9, 0x0da39b91, 0x43271ec3, 0x28079dab, 0x7ab63a02, 0x1196b96a,
  0x5f123c38, 0x3432bf50, 0x6b55b218, 0x4ef1b422, 0x25d1374a, 0x7280b766, 0x5724b15c, 0x46c73946,
  0x7db05914, 0x1690da7c, 0x58145f2e, 0x3334dc46, 0x6c53d10e, 0x07735266, 0x22d7545c, 0x7586d470,
  0x1ea65718, 0x64655c6a, 0x0f45df02, 0x2ae1d938, 0x029375e3, 0x4c17f0b1, 0x1b46709d, 0x0aa5f887,
  0x44217dd5, 0x5be29d40, 0x6fa51360, 0x7670161e, 0x1d509576, 0x38f4934c, 0x67939e04, 0x0cb31d6c,
  0x4237983e, 0x29171b56, 0x10863f97, 0x5e02bac5, 0x352239ad, 0x6a4534e5, 0x0165b78d, 0x24c1b1b7,
  0x7390319b, 0x18b0b2f3, 0x563437a1, 0x3d14b4c9, 0x6273b981, 0x09533ae9
]

theorem baseWords_eq_A_32_12_15 :
    idxs_A_32_12_15.map (fun m => 0x7c679680 ^^^ bchWord m) = baseWords_A_32_12_15 := rfl

theorem checkBase_A_32_12_15 :
    checkBchBaseIdxs 0x7c679680 15 idxs_A_32_12_15 = true := rfl

def ext_A_32_12_15_c0 : List Nat :=
[
  0x8063f371, 0x8139173e, 0x838eaca3, 0x8578d4c5, 0x8857e9c2, 0x8a5d06f8, 0x8b948f64, 0x8e36681b,
  0x8e91519d, 0x8eac9255, 0x9074e4b9, 0x937da244, 0x9501cff0, 0x95ea5a50, 0x964879cc, 0x96b12b62,
  0x99262177, 0x99433d0e, 0x9a183e56, 0x9af2868a, 0x9b205f85, 0x9c42aa7a, 0xa1ae14d6, 0xa24d4d1b
]

theorem ext_A_32_12_15_v0 : checkValidList 32 15 ext_A_32_12_15_c0 = true := rfl
theorem ext_A_32_12_15_p0 : checkPairs 12 ext_A_32_12_15_c0 = true := rfl
theorem ext_A_32_12_15_ok0 : IsConstantWeightCode 32 12 15 ext_A_32_12_15_c0 :=
  direct_chunk_sound 32 12 15 (by decide) (by decide) ext_A_32_12_15_c0 ext_A_32_12_15_v0 ext_A_32_12_15_p0

def ext_A_32_12_15_c1 : List Nat :=
[
  0xa2da0be1, 0xa42c6b2e, 0xa5e89329, 0xa71682c7, 0xa71df880, 0xa8b998c9, 0xa92ec538, 0xab327960,
  0xadb8c292, 0xae887427, 0xb093ada4, 0xb253720b, 0xb46d0ac3, 0xb66226e4, 0xb73a9034, 0xb7802f1c,
  0xb7e58c20, 0xb90d5323, 0xb9562e90, 0xbc5ca107, 0xc02dae17, 0xc0cd339a, 0xc18dc0f9, 0xc4bd1543
]

theorem ext_A_32_12_15_v1 : checkValidList 32 15 ext_A_32_12_15_c1 = true := rfl
theorem ext_A_32_12_15_p1 : checkPairs 12 ext_A_32_12_15_c1 = true := rfl
theorem ext_A_32_12_15_ok1 : IsConstantWeightCode 32 12 15 ext_A_32_12_15_c1 :=
  direct_chunk_sound 32 12 15 (by decide) (by decide) ext_A_32_12_15_c1 ext_A_32_12_15_v1 ext_A_32_12_15_p1

def ext_A_32_12_15_c2 : List Nat :=
[
  0xc5005aef, 0xc6d6d580, 0xc79320b6, 0xc80bb6e2, 0xc8b27629, 0xc98653b4, 0xca44a72b, 0xcac3cb05,
  0xcf290c99, 0xd0129bb9, 0xd1b441ce, 0xd4f03887, 0xd6ac64d0, 0xd749e403, 0xd83a487c, 0xd8c5d446,
  0xd9d11351, 0xdda9302c, 0xe0c2e2ae, 0xe15518b3, 0xe1c129cd, 0xe1f14e18, 0xe41b44ab, 0xe523925a
]

theorem ext_A_32_12_15_v2 : checkValidList 32 15 ext_A_32_12_15_c2 = true := rfl
theorem ext_A_32_12_15_p2 : checkPairs 12 ext_A_32_12_15_c2 = true := rfl
theorem ext_A_32_12_15_ok2 : IsConstantWeightCode 32 12 15 ext_A_32_12_15_c2 :=
  direct_chunk_sound 32 12 15 (by decide) (by decide) ext_A_32_12_15_c2 ext_A_32_12_15_v2 ext_A_32_12_15_p2

def ext_A_32_12_15_c3 : List Nat :=
[
  0xe5a2ed01, 0xe608b953, 0xe644d03d, 0xeb0e4e06, 0xee21254e, 0xee588a4c, 0xf0871f48, 0xf0de3064,
  0xf603c866, 0xf7d20449, 0xfa10d558, 0xff461112
]

theorem ext_A_32_12_15_v3 : checkValidList 32 15 ext_A_32_12_15_c3 = true := rfl
theorem ext_A_32_12_15_p3 : checkPairs 12 ext_A_32_12_15_c3 = true := rfl
theorem ext_A_32_12_15_ok3 : IsConstantWeightCode 32 12 15 ext_A_32_12_15_c3 :=
  direct_chunk_sound 32 12 15 (by decide) (by decide) ext_A_32_12_15_c3 ext_A_32_12_15_v3 ext_A_32_12_15_p3

theorem ext_A_32_12_15_x_0_1 : checkCross 12 ext_A_32_12_15_c1 ext_A_32_12_15_c0 = true := rfl
theorem ext_A_32_12_15_x_0_2 : checkCross 12 ext_A_32_12_15_c2 ext_A_32_12_15_c0 = true := rfl
theorem ext_A_32_12_15_x_0_3 : checkCross 12 ext_A_32_12_15_c3 ext_A_32_12_15_c0 = true := rfl
theorem ext_A_32_12_15_x_1_2 : checkCross 12 ext_A_32_12_15_c2 ext_A_32_12_15_c1 = true := rfl
theorem ext_A_32_12_15_x_1_3 : checkCross 12 ext_A_32_12_15_c3 ext_A_32_12_15_c1 = true := rfl
theorem ext_A_32_12_15_x_2_3 : checkCross 12 ext_A_32_12_15_c3 ext_A_32_12_15_c2 = true := rfl

def ext_A_32_12_15_s3 : List Nat := ext_A_32_12_15_c3
theorem ext_A_32_12_15_sok3 : IsConstantWeightCode 32 12 15 ext_A_32_12_15_s3 := ext_A_32_12_15_ok3
def ext_A_32_12_15_s2 : List Nat := ext_A_32_12_15_c2 ++ ext_A_32_12_15_s3
theorem ext_A_32_12_15_xs_2 : ∀ x ∈ ext_A_32_12_15_c2, ∀ y ∈ ext_A_32_12_15_s3, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_15_c3 (fun u hu => (ext_A_32_12_15_ok3.1 u hu).1) ext_A_32_12_15_c2 (fun u hu => (ext_A_32_12_15_ok2.1 u hu).1) ext_A_32_12_15_x_2_3 x hx y hy
theorem ext_A_32_12_15_sok2 : IsConstantWeightCode 32 12 15 ext_A_32_12_15_s2 :=
  code_append_sound 32 12 15 ext_A_32_12_15_c2 ext_A_32_12_15_s3 ext_A_32_12_15_ok2 ext_A_32_12_15_sok3 ext_A_32_12_15_xs_2

def ext_A_32_12_15_s1 : List Nat := ext_A_32_12_15_c1 ++ ext_A_32_12_15_s2
theorem ext_A_32_12_15_xs_1 : ∀ x ∈ ext_A_32_12_15_c1, ∀ y ∈ ext_A_32_12_15_s2, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h2 | hrest2
  · exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_15_c2 (fun u hu => (ext_A_32_12_15_ok2.1 u hu).1) ext_A_32_12_15_c1 (fun u hu => (ext_A_32_12_15_ok1.1 u hu).1) ext_A_32_12_15_x_1_2 x hx y h2
  exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_15_c3 (fun u hu => (ext_A_32_12_15_ok3.1 u hu).1) ext_A_32_12_15_c1 (fun u hu => (ext_A_32_12_15_ok1.1 u hu).1) ext_A_32_12_15_x_1_3 x hx y hrest2
theorem ext_A_32_12_15_sok1 : IsConstantWeightCode 32 12 15 ext_A_32_12_15_s1 :=
  code_append_sound 32 12 15 ext_A_32_12_15_c1 ext_A_32_12_15_s2 ext_A_32_12_15_ok1 ext_A_32_12_15_sok2 ext_A_32_12_15_xs_1

def ext_A_32_12_15_s0 : List Nat := ext_A_32_12_15_c0 ++ ext_A_32_12_15_s1
theorem ext_A_32_12_15_xs_0 : ∀ x ∈ ext_A_32_12_15_c0, ∀ y ∈ ext_A_32_12_15_s1, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_15_c1 (fun u hu => (ext_A_32_12_15_ok1.1 u hu).1) ext_A_32_12_15_c0 (fun u hu => (ext_A_32_12_15_ok0.1 u hu).1) ext_A_32_12_15_x_0_1 x hx y h1
  rcases List.mem_append.mp hrest1 with h2 | hrest2
  · exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_15_c2 (fun u hu => (ext_A_32_12_15_ok2.1 u hu).1) ext_A_32_12_15_c0 (fun u hu => (ext_A_32_12_15_ok0.1 u hu).1) ext_A_32_12_15_x_0_2 x hx y h2
  exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_15_c3 (fun u hu => (ext_A_32_12_15_ok3.1 u hu).1) ext_A_32_12_15_c0 (fun u hu => (ext_A_32_12_15_ok0.1 u hu).1) ext_A_32_12_15_x_0_3 x hx y hrest2
theorem ext_A_32_12_15_sok0 : IsConstantWeightCode 32 12 15 ext_A_32_12_15_s0 :=
  code_append_sound 32 12 15 ext_A_32_12_15_c0 ext_A_32_12_15_s1 ext_A_32_12_15_ok0 ext_A_32_12_15_sok1 ext_A_32_12_15_xs_0

set_option maxHeartbeats 800000 in
theorem checkCross_A_32_12_15_c0 :
    checkCross 12 baseWords_A_32_12_15 ext_A_32_12_15_c0 = true := rfl

set_option maxHeartbeats 800000 in
theorem checkCross_A_32_12_15_c1 :
    checkCross 12 baseWords_A_32_12_15 ext_A_32_12_15_c1 = true := rfl

set_option maxHeartbeats 800000 in
theorem checkCross_A_32_12_15_c2 :
    checkCross 12 baseWords_A_32_12_15 ext_A_32_12_15_c2 = true := rfl

set_option maxHeartbeats 800000 in
theorem checkCross_A_32_12_15_c3 :
    checkCross 12 baseWords_A_32_12_15 ext_A_32_12_15_c3 = true := rfl

theorem checkCross_A_32_12_15_s3 :
    checkCross 12 baseWords_A_32_12_15 ext_A_32_12_15_s3 = true := checkCross_A_32_12_15_c3

theorem checkCross_A_32_12_15_s2 :
    checkCross 12 baseWords_A_32_12_15 ext_A_32_12_15_s2 = true :=
  checkCross_append_left 12 baseWords_A_32_12_15 ext_A_32_12_15_c2 ext_A_32_12_15_s3 checkCross_A_32_12_15_c2 checkCross_A_32_12_15_s3

theorem checkCross_A_32_12_15_s1 :
    checkCross 12 baseWords_A_32_12_15 ext_A_32_12_15_s1 = true :=
  checkCross_append_left 12 baseWords_A_32_12_15 ext_A_32_12_15_c1 ext_A_32_12_15_s2 checkCross_A_32_12_15_c1 checkCross_A_32_12_15_s2

theorem checkCross_A_32_12_15_s0 :
    checkCross 12 baseWords_A_32_12_15 ext_A_32_12_15_s0 = true :=
  checkCross_append_left 12 baseWords_A_32_12_15 ext_A_32_12_15_c0 ext_A_32_12_15_s1 checkCross_A_32_12_15_c0 checkCross_A_32_12_15_s1

def code_A_32_12_15 : List Nat := baseWords_A_32_12_15 ++ ext_A_32_12_15_s0

theorem world_record_A_32_12_15 :
    ∃ C : List Nat, IsConstantWeightCode 32 12 15 C ∧ C.length = 642 ∧ 642 > 633 := by
  refine ⟨code_A_32_12_15, ?_, ?_, by decide⟩
  · exact bch_extension_sound 15 0x7c679680 idxs_A_32_12_15 baseWords_A_32_12_15 ext_A_32_12_15_s0
      baseWords_eq_A_32_12_15 checkBase_A_32_12_15 ext_A_32_12_15_sok0 checkCross_A_32_12_15_s0
  · rfl


-- ============================================================
-- Record: A(32, 12, 13) >= 441 (beats 435, Brouwer=435)
-- ============================================================

def idxs_A_32_12_13 : List Nat :=
[
  0, 2, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 19, 24, 26, 27,
  28, 31, 34, 36, 37, 41, 44, 47, 50, 51, 55, 61, 68, 70, 71, 72,
  73, 75, 77, 78, 79, 81, 82, 83, 84, 85, 86, 87, 89, 90, 91, 94,
  97, 98, 99, 105, 108, 111, 113, 119, 120, 123, 124, 126, 130, 131, 132, 140,
  144, 160, 169, 171, 175, 187, 191, 192, 194, 196, 203, 204, 205, 207, 210, 217,
  223, 224, 225, 233, 239, 243, 247, 256, 265, 272, 275, 276, 278, 279, 281, 283,
  285, 289, 291, 293, 299, 301, 304, 306, 312, 313, 314, 316, 320, 321, 323, 326,
  329, 344, 347, 351, 352, 353, 354, 355, 356, 359, 361, 363, 364, 365, 367, 369,
  370, 371, 377, 379, 383, 384, 386, 387, 395, 396, 400, 402, 413, 414, 415, 417,
  419, 423, 424, 425, 432, 433, 434, 436, 439, 441, 442, 443, 447, 448, 449, 451,
  458, 464, 465, 466, 467, 468, 471, 479, 480, 487, 488, 489, 491, 495, 496, 498,
  499, 502, 504, 509, 511, 516, 519, 521, 524, 530, 531, 532, 533, 535, 536, 537,
  540, 541, 542, 555, 557, 560, 561, 563, 564, 565, 567, 571, 576, 580, 581, 584,
  585, 587, 589, 591, 594, 595, 596, 598, 599, 600, 603, 608, 609, 612, 615, 617,
  619, 623, 631, 633, 638, 639, 640, 644, 645, 651, 652, 655, 656, 657, 658, 659,
  661, 662, 663, 664, 667, 670, 676, 681, 683, 685, 691, 692, 695, 698, 699, 700,
  701, 703, 704, 708, 713, 717, 719, 720, 721, 724, 727, 728, 729, 730, 731, 734,
  743, 744, 745, 747, 755, 758, 759, 763, 769, 770, 772, 776, 777, 778, 779, 788,
  795, 800, 805, 807, 808, 809, 811, 812, 825, 827, 832, 840, 843, 857, 858, 859,
  865, 873, 879, 880, 881, 882, 883, 887, 888, 889, 891, 895, 897, 898, 899, 900,
  905, 906, 907, 909, 912, 915, 918, 920, 921, 923, 925, 927, 928, 929, 931, 932,
  935, 936, 937, 938, 940, 943, 945, 947, 948, 949, 951, 953, 954, 960, 961, 962,
  967, 969, 971, 972, 976, 977, 978, 982, 983, 985, 992, 995, 996, 997, 998, 999,
  1000, 1003, 1005, 1007, 1008, 1011, 1012, 1016, 1018, 1021, 1023
]

def baseWords_A_32_12_13 : List Nat :=
[
  0x41738278, 0x64d78442, 0x3bb0890a, 0x75340c58, 0x1e148f30, 0x49450f1c, 0x22658c74, 0x6ce10926,
  0x07c18a4e, 0x58a68706, 0x3386046e, 0x7d02813c, 0x0a1720af, 0x4ca52899, 0x69012ea3, 0x0221adcb,
  0x5d46a083, 0x13c225d1, 0x6721462c, 0x5366c80c, 0x38464b64, 0x21934e1a, 0x5b504568, 0x15d4c03a,
  0x62c161a9, 0x09e1e2c1, 0x18026adb, 0x3590e185, 0x51808c9f, 0x74248aa5, 0x1f0409cd, 0x485589e1,
  0x23750a89, 0x06d10cb3, 0x32968293, 0x7c1207c1, 0x173284a9, 0x2ea3a068, 0x6027253a, 0x0b07a652,
  0x5460ab1a, 0x3f402872, 0x71c4ad20, 0x1ae42e48, 0x26952d0c, 0x6811a85e, 0x03312b36, 0x79f22044,
  0x28b54583, 0x6631c0d1, 0x0d1143b9, 0x2083c8e7, 0x5a40c395, 0x14c446c7, 0x2d556206, 0x1912ec26,
  0x4e436c0a, 0x00c7e958, 0x5fa0e410, 0x7a04e22a, 0x6449906d, 0x0f691305, 0x500e1e4d, 0x58389329,
  0x440db1d2, 0x421b5439, 0x210d5a35, 0x04a95c0f, 0x154ad415, 0x01497b8a, 0x10aaf390, 0x40fd10aa,
  0x65591690, 0x511e98b0, 0x064f189c, 0x592815d4, 0x320896bc, 0x17ac9086, 0x60b93115, 0x260b3923,
  0x124cb703, 0x430bd2c4, 0x282b51ac, 0x201ddcc8, 0x145a52e8, 0x086f7013, 0x198cf809, 0x4106719d,
  0x22107f91, 0x44e65618, 0x0a62d34a, 0x5505de02, 0x70a1d838, 0x1b815b50, 0x27f05814, 0x02545e2e,
  0x3613d00e, 0x29d0309b, 0x0c7436a1, 0x3833b881, 0x0442bbc5, 0x300535e5, 0x47109476, 0x62b4924c,
  0x4f261912, 0x24069a7a, 0x6a821f28, 0x5ec59108, 0x4016f760, 0x2b367408, 0x0e927232, 0x74517940,
  0x2300f96c, 0x4dc05d81, 0x0344d8d3, 0x12a750c9, 0x43e0350e, 0x28c0b666, 0x66443334, 0x0d64b05c,
  0x5203bd14, 0x1c873846, 0x20f63b02, 0x05523d38, 0x5a353070, 0x3115b318, 0x14b1b522, 0x2d2091e3,
  0x63a414b1, 0x088497d9, 0x25161c87, 0x00b21abd, 0x115192a7, 0x419865b2, 0x643c6388, 0x0f1ce0e0,
  0x072a6d84, 0x584d60cc, 0x44784237, 0x61dc440d, 0x368dc421, 0x78094173, 0x1329c21b, 0x294e24b4,
  0x0cea228e, 0x1d09aa94, 0x4a582ab8, 0x2178a9d0, 0x478e8059, 0x2cae0331, 0x622a8663, 0x566d0843,
  0x18e98d11, 0x24988e55, 0x6a1c0b07, 0x013c886f, 0x10df0075, 0x4088e34f, 0x2ba86027, 0x0e0c661d,
  0x6d1a6811, 0x4568c4ca, 0x2e4847a2, 0x60ccc2f0, 0x0bec4198, 0x548b4cd0, 0x1a0fc982, 0x123944e6,
  0x437e2121, 0x1c192c69, 0x4b48ac45, 0x20682f2d, 0x05cc2917, 0x142fa10d, 0x469e06a4, 0x633a009e,
  0x081a83f6, 0x72d98884, 0x4ea88bc0, 0x346b80b2, 0x11cf8688, 0x50bca4c1, 0x1e382193, 0x224922d7,
  0x588a29a5, 0x611b0d64, 0x0a3b8e0c, 0x555c8344, 0x3e7c002c, 0x1bd80616, 0x4c89863a, 0x27a90552,
  0x5d6a0e20, 0x364a8d48, 0x78ce081a, 0x041be683, 0x305c68a3, 0x4749c930, 0x2c694a58, 0x09cd4c62,
  0x56aa412a, 0x3d8ac242, 0x182ec478, 0x01fbc106, 0x404faa26, 0x51ac223c, 0x3a8ca154, 0x48792742,
  0x2359a42a, 0x06fda210, 0x32ba2c30, 0x171e2a0a, 0x600b8b99, 0x0b2b08f1, 0x544c05b9, 0x71e80383,
  0x1ac880eb, 0x4d9900c7, 0x031d8595, 0x43b96848, 0x2899eb20, 0x525ae052, 0x1cde6500, 0x20af6644,
  0x050b607e, 0x14e8e864, 0x193e4285, 0x254f41c1, 0x7a284c89, 0x1108cfe1, 0x41c138f4, 0x5022b0ee,
  0x3b023386, 0x077330c2, 0x58143d8a, 0x1690b8d8, 0x44211f71, 0x2f019c19, 0x6185194b, 0x0aa59a23,
  0x3ee21403, 0x70669151, 0x1b461239, 0x4c179215, 0x02931747, 0x78501c35, 0x53d47280, 0x2121f496,
  0x0485f2ac, 0x30c27c8c, 0x0953584d, 0x56345505, 0x18b0d057, 0x6a455641, 0x0165d529, 0x5e02d861,
  0x35225b09, 0x10865d33, 0x40d1be09, 0x51323613, 0x23c7b005, 0x3224381f, 0x17803e25, 0x4531998c,
  0x2e111ae4, 0x54d21196, 0x1a5694c4, 0x4d0714e8, 0x26279780, 0x68a312d2, 0x038391ba, 0x79409ac8,
  0x1c40712f, 0x4b11f103, 0x2031726b, 0x05957451, 0x0843deb0, 0x7280d5c2, 0x19a056aa, 0x007553d4,
  0x2a0a5c56, 0x648ed904, 0x50c95724, 0x491c525a, 0x223cd132, 0x6cb85460, 0x0798d708, 0x552970a1,
  0x0278f08d, 0x42dc1d50, 0x381f1622, 0x1dbb1018, 0x4aea9034, 0x21ca135c, 0x046e1566, 0x5b09182e,
  0x242a34d9, 0x018e32e3, 0x403a59c3, 0x480cd4a7, 0x068851f5, 0x26cc704a, 0x6848f518, 0x03687670,
  0x28ec18c5, 0x20da95a1, 0x149d1b81, 0x462cbc28, 0x2d0c3f40, 0x6388ba12, 0x08a8397a, 0x194bb160,
  0x4e1a314c, 0x253ab224, 0x009eb41e, 0x117d3c04, 0x2a944879, 0x6410cd2b, 0x0f304e43, 0x5057430b,
  0x22a2c51d, 0x6c26404f, 0x0706c327, 0x33414d07, 0x4454ec94, 0x0ad069c6, 0x701362b4, 0x4c6261f0,
  0x2742e298, 0x02e6e4a2, 0x36a16a82, 0x13056cb8, 0x4242097f, 0x29628a17, 0x0cc68c2d, 0x53a18165,
  0x1d250437, 0x4a74841b, 0x21540773, 0x6fd08221, 0x5b970c01, 0x15138953, 0x2c82ad92, 0x0926aba8,
  0x5641a6e0, 0x3d612588, 0x18c523b2, 0x24b420f6, 0x6a30a5a4, 0x40a44dec, 0x2b84ce84, 0x65004bd6,
  0x1fc340a4, 0x23b243e0, 0x061645da, 0x59714892, 0x45446a69, 0x2e64e901, 0x60e06c53, 0x7103e449,
  0x1a236721, 0x26526465, 0x43528f82, 0x0dd60ad0, 0x52b10798, 0x399184f0, 0x771501a2, 0x1c3582ca,
  0x4b6402e6, 0x05e087b4, 0x31a70994, 0x14030fae, 0x46b2a807, 0x08362d55, 0x5751201d, 0x4e842563,
  0x6b202359, 0x34472e11, 0x11e3282b
]

theorem baseWords_eq_A_32_12_13 :
    idxs_A_32_12_13.map (fun m => 0x41738278 ^^^ bchWord m) = baseWords_A_32_12_13 := rfl

theorem checkBase_A_32_12_13 :
    checkBchBaseIdxs 0x41738278 13 idxs_A_32_12_13 = true := rfl

def ext_A_32_12_13_c0 : List Nat :=
[
  0x81b58f40, 0x81ea1c92, 0x8250a75c, 0x8289a83d, 0x82e7032c, 0x83a66a11, 0x84c1d313, 0x885aa90b,
  0x8910ba71, 0x89d12525, 0x8af34450, 0x8e8b0589, 0x90796138, 0x9274c261, 0x9282ab62, 0x93176144,
  0x97381960, 0x999823c8, 0x9d084d1a, 0xa0ae81ca, 0xa56208ec, 0xa584a60b, 0xa8980cae, 0xa908c0dd
]

theorem ext_A_32_12_13_v0 : checkValidList 32 13 ext_A_32_12_13_c0 = true := rfl
theorem ext_A_32_12_13_p0 : checkPairs 12 ext_A_32_12_13_c0 = true := rfl
theorem ext_A_32_12_13_ok0 : IsConstantWeightCode 32 12 13 ext_A_32_12_13_c0 :=
  direct_chunk_sound 32 12 13 (by decide) (by decide) ext_A_32_12_13_c0 ext_A_32_12_13_v0 ext_A_32_12_13_p0

def ext_A_32_12_13_c1 : List Nat :=
[
  0xa9a13a0c, 0xaa5d3180, 0xac301716, 0xb020ce4e, 0xb12b1047, 0xb3c84a28, 0xb445015e, 0xb4893270,
  0xb4e451a0, 0xb8544698, 0xb896110d, 0xb8c2e031, 0xb8d10a43, 0xc020e6b9, 0xc025f845, 0xc1624745,
  0xc187c434, 0xc2285b1c, 0xc4262ec2, 0xc8ca7a40, 0xc9b28191, 0xc9d49806, 0xcaa1c08e, 0xcb10168d
]

theorem ext_A_32_12_13_v1 : checkValidList 32 13 ext_A_32_12_13_c1 = true := rfl
theorem ext_A_32_12_13_p1 : checkPairs 12 ext_A_32_12_13_c1 = true := rfl
theorem ext_A_32_12_13_ok1 : IsConstantWeightCode 32 12 13 ext_A_32_12_13_c1 :=
  direct_chunk_sound 32 12 13 (by decide) (by decide) ext_A_32_12_13_c1 ext_A_32_12_13_v1 ext_A_32_12_13_p1

def ext_A_32_12_13_c2 : List Nat :=
[
  0xd014a137, 0xd01ac58c, 0xd28c6c06, 0xd4c01c6a, 0xd89640e2, 0xdda41241, 0xde603884, 0xe24314a6,
  0xe4c825c4, 0xe60f4212, 0xed63d000, 0xee168888, 0xf058320e, 0xfb098700
]

theorem ext_A_32_12_13_v2 : checkValidList 32 13 ext_A_32_12_13_c2 = true := rfl
theorem ext_A_32_12_13_p2 : checkPairs 12 ext_A_32_12_13_c2 = true := rfl
theorem ext_A_32_12_13_ok2 : IsConstantWeightCode 32 12 13 ext_A_32_12_13_c2 :=
  direct_chunk_sound 32 12 13 (by decide) (by decide) ext_A_32_12_13_c2 ext_A_32_12_13_v2 ext_A_32_12_13_p2

theorem ext_A_32_12_13_x_0_1 : checkCross 12 ext_A_32_12_13_c1 ext_A_32_12_13_c0 = true := rfl
theorem ext_A_32_12_13_x_0_2 : checkCross 12 ext_A_32_12_13_c2 ext_A_32_12_13_c0 = true := rfl
theorem ext_A_32_12_13_x_1_2 : checkCross 12 ext_A_32_12_13_c2 ext_A_32_12_13_c1 = true := rfl

def ext_A_32_12_13_s2 : List Nat := ext_A_32_12_13_c2
theorem ext_A_32_12_13_sok2 : IsConstantWeightCode 32 12 13 ext_A_32_12_13_s2 := ext_A_32_12_13_ok2
def ext_A_32_12_13_s1 : List Nat := ext_A_32_12_13_c1 ++ ext_A_32_12_13_s2
theorem ext_A_32_12_13_xs_1 : ∀ x ∈ ext_A_32_12_13_c1, ∀ y ∈ ext_A_32_12_13_s2, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_13_c2 (fun u hu => (ext_A_32_12_13_ok2.1 u hu).1) ext_A_32_12_13_c1 (fun u hu => (ext_A_32_12_13_ok1.1 u hu).1) ext_A_32_12_13_x_1_2 x hx y hy
theorem ext_A_32_12_13_sok1 : IsConstantWeightCode 32 12 13 ext_A_32_12_13_s1 :=
  code_append_sound 32 12 13 ext_A_32_12_13_c1 ext_A_32_12_13_s2 ext_A_32_12_13_ok1 ext_A_32_12_13_sok2 ext_A_32_12_13_xs_1

def ext_A_32_12_13_s0 : List Nat := ext_A_32_12_13_c0 ++ ext_A_32_12_13_s1
theorem ext_A_32_12_13_xs_0 : ∀ x ∈ ext_A_32_12_13_c0, ∀ y ∈ ext_A_32_12_13_s1, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_13_c1 (fun u hu => (ext_A_32_12_13_ok1.1 u hu).1) ext_A_32_12_13_c0 (fun u hu => (ext_A_32_12_13_ok0.1 u hu).1) ext_A_32_12_13_x_0_1 x hx y h1
  exact checkCross_sound 32 12 (by decide) (by decide) ext_A_32_12_13_c2 (fun u hu => (ext_A_32_12_13_ok2.1 u hu).1) ext_A_32_12_13_c0 (fun u hu => (ext_A_32_12_13_ok0.1 u hu).1) ext_A_32_12_13_x_0_2 x hx y hrest1
theorem ext_A_32_12_13_sok0 : IsConstantWeightCode 32 12 13 ext_A_32_12_13_s0 :=
  code_append_sound 32 12 13 ext_A_32_12_13_c0 ext_A_32_12_13_s1 ext_A_32_12_13_ok0 ext_A_32_12_13_sok1 ext_A_32_12_13_xs_0

set_option maxHeartbeats 800000 in
theorem checkCross_A_32_12_13_c0 :
    checkCross 12 baseWords_A_32_12_13 ext_A_32_12_13_c0 = true := rfl

set_option maxHeartbeats 800000 in
theorem checkCross_A_32_12_13_c1 :
    checkCross 12 baseWords_A_32_12_13 ext_A_32_12_13_c1 = true := rfl

set_option maxHeartbeats 800000 in
theorem checkCross_A_32_12_13_c2 :
    checkCross 12 baseWords_A_32_12_13 ext_A_32_12_13_c2 = true := rfl

theorem checkCross_A_32_12_13_s2 :
    checkCross 12 baseWords_A_32_12_13 ext_A_32_12_13_s2 = true := checkCross_A_32_12_13_c2

theorem checkCross_A_32_12_13_s1 :
    checkCross 12 baseWords_A_32_12_13 ext_A_32_12_13_s1 = true :=
  checkCross_append_left 12 baseWords_A_32_12_13 ext_A_32_12_13_c1 ext_A_32_12_13_s2 checkCross_A_32_12_13_c1 checkCross_A_32_12_13_s2

theorem checkCross_A_32_12_13_s0 :
    checkCross 12 baseWords_A_32_12_13 ext_A_32_12_13_s0 = true :=
  checkCross_append_left 12 baseWords_A_32_12_13 ext_A_32_12_13_c0 ext_A_32_12_13_s1 checkCross_A_32_12_13_c0 checkCross_A_32_12_13_s1

def code_A_32_12_13 : List Nat := baseWords_A_32_12_13 ++ ext_A_32_12_13_s0

theorem world_record_A_32_12_13 :
    ∃ C : List Nat, IsConstantWeightCode 32 12 13 C ∧ C.length = 441 ∧ 441 > 435 := by
  refine ⟨code_A_32_12_13, ?_, ?_, by decide⟩
  · exact bch_extension_sound 13 0x41738278 idxs_A_32_12_13 baseWords_A_32_12_13 ext_A_32_12_13_s0
      baseWords_eq_A_32_12_13 checkBase_A_32_12_13 ext_A_32_12_13_sok0 checkCross_A_32_12_13_s0
  · rfl


-- ============================================================
-- Record: A(30, 12, 15) >= 309 (beats 304, Brouwer=304)
-- ============================================================

def dir_A_30_12_15_c0 : List Nat :=
[
  0x18d827c7, 0x00dbdc1e, 0x10c3f0e7, 0x0cddd780, 0x14de2c59, 0x0ad6c9d8, 0x1acee521, 0x02cd1ef8,
  0x0ecb1566, 0x09d346f4, 0x19cb6a0d, 0x11d0bd2d, 0x0dce9a4a, 0x05d54d6a, 0x15cd6193, 0x03de5332,
  0x0fd858ac, 0x1fc07455, 0x07c38f8c, 0x18599ab5, 0x0c5c6af2, 0x0447bdd2, 0x145f912b, 0x0a5774aa,
  0x1a4f5853, 0x12548f73, 0x1e5284ed, 0x06517f34, 0x164953cd, 0x0952fb86, 0x0d4f2738, 0x1d570bc1
]

theorem dir_A_30_12_15_v0 : checkValidList 30 15 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_p0 : checkPairs 12 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_ok0 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c0 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c0 dir_A_30_12_15_v0 dir_A_30_12_15_p0

def dir_A_30_12_15_c1 : List Nat :=
[
  0x154cdce1, 0x1b5c1599, 0x035fee40, 0x1347c2b9, 0x1f41c927, 0x074232fe, 0x175a1e07, 0x0c8d3e17,
  0x1c9512ee, 0x0496e937, 0x148ec5ce, 0x1a9e0cb6, 0x1285db96, 0x0983af63, 0x199b839a, 0x1d865f24,
  0x0585a4fd, 0x0b956d85, 0x1b8d417c, 0x038ebaa5, 0x1396965c, 0x0f88b13b, 0x1f909dc2, 0x0793661b,
  0x178b4ae2, 0x08115fdb, 0x1c14af9c, 0x140f78bc, 0x0a079d3d, 0x1a1fb1c4, 0x1e026d7a, 0x1619ba5a
]

theorem dir_A_30_12_15_v1 : checkValidList 30 15 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_p1 : checkPairs 12 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_ok1 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c1 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c1 dir_A_30_12_15_v1 dir_A_30_12_15_p1

def dir_A_30_12_15_c2 : List Nat :=
[
  0x191a3ee8, 0x1d07e256, 0x151c3576, 0x0b14d0f7, 0x1b0cfc0e, 0x030f07d7, 0x13172b2e, 0x0712db69,
  0x170af790, 0x08ef8987, 0x00f45ea7, 0x10ec725e, 0x0cf25539, 0x1cea79c0, 0x14f1aee0, 0x0af94b61,
  0x1ae16798, 0x12fab0b8, 0x16e76c06, 0x09fcc44d, 0x19e4e8b4, 0x01e7136d, 0x0de118f3, 0x1df9340a,
  0x15e2e32a, 0x0bea06ab, 0x1bf22a52, 0x03f1d18b, 0x07ec0d35, 0x17f421cc, 0x086e34f5, 0x0075e3d5
]

theorem dir_A_30_12_15_v2 : checkValidList 30 15 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_p2 : checkPairs 12 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_ok2 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c2 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c2 dir_A_30_12_15_v2 dir_A_30_12_15_p2

def dir_A_30_12_15_c3 : List Nat :=
[
  0x106dcf2c, 0x0c73e84b, 0x1c6bc4b2, 0x04683f6b, 0x0a78f613, 0x1a60daea, 0x127b0dca, 0x0e652aad,
  0x1e7d0654, 0x1666d174, 0x196555c6, 0x0166ae1f, 0x117e82e6, 0x1d788978, 0x057b72a1, 0x15635e58,
  0x1b739720, 0x03706cf9, 0x076db047, 0x18a74ce9, 0x10bc9bc9, 0x0ca2bcae, 0x1cba9057, 0x04b96b8e,
  0x14a14777, 0x0aa9a2f6, 0x1ab18e0f, 0x02b275d6, 0x12aa592f, 0x0eb47e48, 0x1eac52b1, 0x06afa968
]

theorem dir_A_30_12_15_v3 : checkValidList 30 15 dir_A_30_12_15_c3 = true := rfl
theorem dir_A_30_12_15_p3 : checkPairs 12 dir_A_30_12_15_c3 = true := rfl
theorem dir_A_30_12_15_ok3 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c3 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c3 dir_A_30_12_15_v3 dir_A_30_12_15_p3

def dir_A_30_12_15_c4 : List Nat :=
[
  0x16b78591, 0x09ac2dda, 0x11afd603, 0x0db1f164, 0x15b20abd, 0x1ba2c3c5, 0x13b914e5, 0x0fa73382,
  0x07bce4a2, 0x17a4c85b, 0x083edd62, 0x1826f19b, 0x103d26bb, 0x1c3b2d25, 0x0438d6fc, 0x1a30337d,
  0x122be45d, 0x0e35c33a, 0x163638e3, 0x1935bc51, 0x112e6b71, 0x1d2860ef, 0x052b9b36, 0x0b3b524e,
  0x1338a997, 0x0f268ef0, 0x1f3ea209, 0x073d59d0, 0x17257529, 0x2eb8249d, 0x2aa5f823, 0x32a603fa
]

theorem dir_A_30_12_15_v4 : checkValidList 30 15 dir_A_30_12_15_c4 = true := rfl
theorem dir_A_30_12_15_p4 : checkPairs 12 dir_A_30_12_15_c4 = true := rfl
theorem dir_A_30_12_15_ok4 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c4 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c4 dir_A_30_12_15_v4 dir_A_30_12_15_p4

def dir_A_30_12_15_c5 : List Nat :=
[
  0x22be2f03, 0x3cb6ca82, 0x34ad1da2, 0x24b5315b, 0x38ab163c, 0x28b33ac5, 0x20a8ede5, 0x37a8928e,
  0x3bae9910, 0x33b54e30, 0x23ad62c9, 0x3da58748, 0x35be5068, 0x25a67c91, 0x29a0770f, 0x31a38cd6,
  0x21bba02f, 0x3e21b516, 0x363a6236, 0x26224ecf, 0x3a3c69a8, 0x3227be88, 0x223f9271, 0x2c2f5b09,
  0x382aab4e, 0x283287b7, 0x30317c6e, 0x2f2ad425, 0x3b2f2462, 0x2b37089b, 0x3334f342, 0x3d243a3a
]

theorem dir_A_30_12_15_v5 : checkValidList 30 15 dir_A_30_12_15_c5 = true := rfl
theorem dir_A_30_12_15_p5 : checkPairs 12 dir_A_30_12_15_c5 = true := rfl
theorem dir_A_30_12_15_ok5 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c5 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c5 dir_A_30_12_15_v5 dir_A_30_12_15_p5

def dir_A_30_12_15_c6 : List Nat :=
[
  0x2d3c16c3, 0x2527c1e3, 0x3939e684, 0x2921ca7d, 0x213a1d5d, 0x2ee8cd0a, 0x26f31a2a, 0x2af511b4,
  0x22eec694, 0x3ce62315, 0x24e5d8cc, 0x28e3d352, 0x2ffb80c0, 0x27e057e0, 0x2ded4226, 0x25f69506,
  0x39e8b261, 0x29f09e98, 0x31f36541, 0x21eb49b8, 0x3e715c81, 0x2e697078, 0x366a8ba1, 0x2672a758,
  0x3a6c803f, 0x2a74acc6, 0x347c4947, 0x246465be, 0x387a42d9, 0x306195f9, 0x3f62114b, 0x2761ea92
]

theorem dir_A_30_12_15_v6 : checkValidList 30 15 dir_A_30_12_15_c6 = true := rfl
theorem dir_A_30_12_15_p6 : checkPairs 12 dir_A_30_12_15_c6 = true := rfl
theorem dir_A_30_12_15_ok6 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c6 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c6 dir_A_30_12_15_v6 dir_A_30_12_15_p6

def dir_A_30_12_15_c7 : List Nat :=
[
  0x2b67e10c, 0x33641ad5, 0x237c362c, 0x356f048d, 0x25772874, 0x39690f13, 0x297123ea, 0x3172d833,
  0x216af4ca, 0x2e97a624, 0x3a925663, 0x2a8a7a9a, 0x2291adba, 0x3c99483b, 0x34829f1b, 0x249ab3e2,
  0x289cb87c, 0x309f43a5, 0x20876f5c, 0x37871037, 0x3b811ba9, 0x2b993750, 0x339acc89, 0x3d8a05f1,
  0x3591d2d1, 0x2589fe28, 0x318c0e6f, 0x2e161b56, 0x3615e08f, 0x260dcc76, 0x3a13eb11, 0x2a0bc7e8
]

theorem dir_A_30_12_15_v7 : checkValidList 30 15 dir_A_30_12_15_c7 = true := rfl
theorem dir_A_30_12_15_p7 : checkPairs 12 dir_A_30_12_15_c7 = true := rfl
theorem dir_A_30_12_15_ok7 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c7 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c7 dir_A_30_12_15_v7 dir_A_30_12_15_p7

def dir_A_30_12_15_c8 : List Nat :=
[
  0x3c18f549, 0x380529f7, 0x2f05569c, 0x3706ad45, 0x271e81bc, 0x3b00a6db, 0x3d0bb883, 0x2d13947a,
  0x35106fa3, 0x3916643d, 0x310db31d, 0x21159fe4, 0x36c4b46a, 0x26dc9893, 0x2ada930d, 0x32d968d4,
  0x3cc9a1ac, 0x2cd18d55, 0x34d2768c, 0x24ca5a75, 0x38d47d12, 0x28cc51eb, 0x30cfaa32, 0x20d786cb,
  0x3fcc2e80, 0x2fd40279, 0x33ca251e, 0x23d209e7, 0x2dc2c09f, 0x35c13b46, 0x39c730d8, 0x29df1c21
]

theorem dir_A_30_12_15_v8 : checkValidList 30 15 dir_A_30_12_15_c8 = true := rfl
theorem dir_A_30_12_15_p8 : checkPairs 12 dir_A_30_12_15_c8 = true := rfl
theorem dir_A_30_12_15_ok8 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c8 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c8 dir_A_30_12_15_v8 dir_A_30_12_15_p8

def dir_A_30_12_15_c9 : List Nat :=
[
  0x2e46f2c1, 0x265d25e1, 0x3258d5a6, 0x2240f95f, 0x3c481cde, 0x244be707, 0x284dec99, 0x20563bb9,
  0x375644d2, 0x274e682b, 0x3b504f4c, 0x2b4863b5, 0x334b986c, 0x2353b495, 0x3d5b5114, 0x2558aacd,
  0x39468daa, 0x295ea153, 0x315d5a8a, 0x21457673, 0x2d9a6c46
]

theorem dir_A_30_12_15_v9 : checkValidList 30 15 dir_A_30_12_15_c9 = true := rfl
theorem dir_A_30_12_15_p9 : checkPairs 12 dir_A_30_12_15_c9 = true := rfl
theorem dir_A_30_12_15_ok9 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_c9 :=
  direct_chunk_sound 30 12 15 (by decide) (by decide) dir_A_30_12_15_c9 dir_A_30_12_15_v9 dir_A_30_12_15_p9

theorem dir_A_30_12_15_x_0_1 : checkCross 12 dir_A_30_12_15_c1 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_0_2 : checkCross 12 dir_A_30_12_15_c2 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_0_3 : checkCross 12 dir_A_30_12_15_c3 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_0_4 : checkCross 12 dir_A_30_12_15_c4 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_0_5 : checkCross 12 dir_A_30_12_15_c5 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_0_6 : checkCross 12 dir_A_30_12_15_c6 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_0_7 : checkCross 12 dir_A_30_12_15_c7 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_0_8 : checkCross 12 dir_A_30_12_15_c8 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_0_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c0 = true := rfl
theorem dir_A_30_12_15_x_1_2 : checkCross 12 dir_A_30_12_15_c2 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_x_1_3 : checkCross 12 dir_A_30_12_15_c3 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_x_1_4 : checkCross 12 dir_A_30_12_15_c4 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_x_1_5 : checkCross 12 dir_A_30_12_15_c5 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_x_1_6 : checkCross 12 dir_A_30_12_15_c6 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_x_1_7 : checkCross 12 dir_A_30_12_15_c7 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_x_1_8 : checkCross 12 dir_A_30_12_15_c8 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_x_1_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c1 = true := rfl
theorem dir_A_30_12_15_x_2_3 : checkCross 12 dir_A_30_12_15_c3 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_x_2_4 : checkCross 12 dir_A_30_12_15_c4 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_x_2_5 : checkCross 12 dir_A_30_12_15_c5 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_x_2_6 : checkCross 12 dir_A_30_12_15_c6 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_x_2_7 : checkCross 12 dir_A_30_12_15_c7 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_x_2_8 : checkCross 12 dir_A_30_12_15_c8 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_x_2_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c2 = true := rfl
theorem dir_A_30_12_15_x_3_4 : checkCross 12 dir_A_30_12_15_c4 dir_A_30_12_15_c3 = true := rfl
theorem dir_A_30_12_15_x_3_5 : checkCross 12 dir_A_30_12_15_c5 dir_A_30_12_15_c3 = true := rfl
theorem dir_A_30_12_15_x_3_6 : checkCross 12 dir_A_30_12_15_c6 dir_A_30_12_15_c3 = true := rfl
theorem dir_A_30_12_15_x_3_7 : checkCross 12 dir_A_30_12_15_c7 dir_A_30_12_15_c3 = true := rfl
theorem dir_A_30_12_15_x_3_8 : checkCross 12 dir_A_30_12_15_c8 dir_A_30_12_15_c3 = true := rfl
theorem dir_A_30_12_15_x_3_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c3 = true := rfl
theorem dir_A_30_12_15_x_4_5 : checkCross 12 dir_A_30_12_15_c5 dir_A_30_12_15_c4 = true := rfl
theorem dir_A_30_12_15_x_4_6 : checkCross 12 dir_A_30_12_15_c6 dir_A_30_12_15_c4 = true := rfl
theorem dir_A_30_12_15_x_4_7 : checkCross 12 dir_A_30_12_15_c7 dir_A_30_12_15_c4 = true := rfl
theorem dir_A_30_12_15_x_4_8 : checkCross 12 dir_A_30_12_15_c8 dir_A_30_12_15_c4 = true := rfl
theorem dir_A_30_12_15_x_4_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c4 = true := rfl
theorem dir_A_30_12_15_x_5_6 : checkCross 12 dir_A_30_12_15_c6 dir_A_30_12_15_c5 = true := rfl
theorem dir_A_30_12_15_x_5_7 : checkCross 12 dir_A_30_12_15_c7 dir_A_30_12_15_c5 = true := rfl
theorem dir_A_30_12_15_x_5_8 : checkCross 12 dir_A_30_12_15_c8 dir_A_30_12_15_c5 = true := rfl
theorem dir_A_30_12_15_x_5_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c5 = true := rfl
theorem dir_A_30_12_15_x_6_7 : checkCross 12 dir_A_30_12_15_c7 dir_A_30_12_15_c6 = true := rfl
theorem dir_A_30_12_15_x_6_8 : checkCross 12 dir_A_30_12_15_c8 dir_A_30_12_15_c6 = true := rfl
theorem dir_A_30_12_15_x_6_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c6 = true := rfl
theorem dir_A_30_12_15_x_7_8 : checkCross 12 dir_A_30_12_15_c8 dir_A_30_12_15_c7 = true := rfl
theorem dir_A_30_12_15_x_7_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c7 = true := rfl
theorem dir_A_30_12_15_x_8_9 : checkCross 12 dir_A_30_12_15_c9 dir_A_30_12_15_c8 = true := rfl

def dir_A_30_12_15_s9 : List Nat := dir_A_30_12_15_c9
theorem dir_A_30_12_15_sok9 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s9 := dir_A_30_12_15_ok9
def dir_A_30_12_15_s8 : List Nat := dir_A_30_12_15_c8 ++ dir_A_30_12_15_s9
theorem dir_A_30_12_15_xs_8 : ∀ x ∈ dir_A_30_12_15_c8, ∀ y ∈ dir_A_30_12_15_s9, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_x_8_9 x hx y hy
theorem dir_A_30_12_15_sok8 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s8 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c8 dir_A_30_12_15_s9 dir_A_30_12_15_ok8 dir_A_30_12_15_sok9 dir_A_30_12_15_xs_8

def dir_A_30_12_15_s7 : List Nat := dir_A_30_12_15_c7 ++ dir_A_30_12_15_s8
theorem dir_A_30_12_15_xs_7 : ∀ x ∈ dir_A_30_12_15_c7, ∀ y ∈ dir_A_30_12_15_s8, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_x_7_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_x_7_9 x hx y hrest8
theorem dir_A_30_12_15_sok7 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s7 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c7 dir_A_30_12_15_s8 dir_A_30_12_15_ok7 dir_A_30_12_15_sok8 dir_A_30_12_15_xs_7

def dir_A_30_12_15_s6 : List Nat := dir_A_30_12_15_c6 ++ dir_A_30_12_15_s7
theorem dir_A_30_12_15_xs_6 : ∀ x ∈ dir_A_30_12_15_c6, ∀ y ∈ dir_A_30_12_15_s7, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_x_6_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_x_6_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_x_6_9 x hx y hrest8
theorem dir_A_30_12_15_sok6 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s6 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c6 dir_A_30_12_15_s7 dir_A_30_12_15_ok6 dir_A_30_12_15_sok7 dir_A_30_12_15_xs_6

def dir_A_30_12_15_s5 : List Nat := dir_A_30_12_15_c5 ++ dir_A_30_12_15_s6
theorem dir_A_30_12_15_xs_5 : ∀ x ∈ dir_A_30_12_15_c5, ∀ y ∈ dir_A_30_12_15_s6, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_x_5_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_x_5_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_x_5_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_x_5_9 x hx y hrest8
theorem dir_A_30_12_15_sok5 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s5 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c5 dir_A_30_12_15_s6 dir_A_30_12_15_ok5 dir_A_30_12_15_sok6 dir_A_30_12_15_xs_5

def dir_A_30_12_15_s4 : List Nat := dir_A_30_12_15_c4 ++ dir_A_30_12_15_s5
theorem dir_A_30_12_15_xs_4 : ∀ x ∈ dir_A_30_12_15_c4, ∀ y ∈ dir_A_30_12_15_s5, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_x_4_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_x_4_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_x_4_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_x_4_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_x_4_9 x hx y hrest8
theorem dir_A_30_12_15_sok4 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s4 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c4 dir_A_30_12_15_s5 dir_A_30_12_15_ok4 dir_A_30_12_15_sok5 dir_A_30_12_15_xs_4

def dir_A_30_12_15_s3 : List Nat := dir_A_30_12_15_c3 ++ dir_A_30_12_15_s4
theorem dir_A_30_12_15_xs_3 : ∀ x ∈ dir_A_30_12_15_c3, ∀ y ∈ dir_A_30_12_15_s4, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h4 | hrest4
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_x_3_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_x_3_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_x_3_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_x_3_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_x_3_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_x_3_9 x hx y hrest8
theorem dir_A_30_12_15_sok3 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s3 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c3 dir_A_30_12_15_s4 dir_A_30_12_15_ok3 dir_A_30_12_15_sok4 dir_A_30_12_15_xs_3

def dir_A_30_12_15_s2 : List Nat := dir_A_30_12_15_c2 ++ dir_A_30_12_15_s3
theorem dir_A_30_12_15_xs_2 : ∀ x ∈ dir_A_30_12_15_c2, ∀ y ∈ dir_A_30_12_15_s3, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h3 | hrest3
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_x_2_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_x_2_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_x_2_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_x_2_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_x_2_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_x_2_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_x_2_9 x hx y hrest8
theorem dir_A_30_12_15_sok2 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s2 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c2 dir_A_30_12_15_s3 dir_A_30_12_15_ok2 dir_A_30_12_15_sok3 dir_A_30_12_15_xs_2

def dir_A_30_12_15_s1 : List Nat := dir_A_30_12_15_c1 ++ dir_A_30_12_15_s2
theorem dir_A_30_12_15_xs_1 : ∀ x ∈ dir_A_30_12_15_c1, ∀ y ∈ dir_A_30_12_15_s2, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h2 | hrest2
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_x_1_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_x_1_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_x_1_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_x_1_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_x_1_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_x_1_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_x_1_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_x_1_9 x hx y hrest8
theorem dir_A_30_12_15_sok1 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s1 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c1 dir_A_30_12_15_s2 dir_A_30_12_15_ok1 dir_A_30_12_15_sok2 dir_A_30_12_15_xs_1

def dir_A_30_12_15_s0 : List Nat := dir_A_30_12_15_c0 ++ dir_A_30_12_15_s1
theorem dir_A_30_12_15_xs_0 : ∀ x ∈ dir_A_30_12_15_c0, ∀ y ∈ dir_A_30_12_15_s1, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c1 (fun u hu => (dir_A_30_12_15_ok1.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_1 x hx y h1
  rcases List.mem_append.mp hrest1 with h2 | hrest2
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c2 (fun u hu => (dir_A_30_12_15_ok2.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c3 (fun u hu => (dir_A_30_12_15_ok3.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c4 (fun u hu => (dir_A_30_12_15_ok4.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c5 (fun u hu => (dir_A_30_12_15_ok5.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c6 (fun u hu => (dir_A_30_12_15_ok6.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c7 (fun u hu => (dir_A_30_12_15_ok7.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c8 (fun u hu => (dir_A_30_12_15_ok8.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_15_c9 (fun u hu => (dir_A_30_12_15_ok9.1 u hu).1) dir_A_30_12_15_c0 (fun u hu => (dir_A_30_12_15_ok0.1 u hu).1) dir_A_30_12_15_x_0_9 x hx y hrest8
theorem dir_A_30_12_15_sok0 : IsConstantWeightCode 30 12 15 dir_A_30_12_15_s0 :=
  code_append_sound 30 12 15 dir_A_30_12_15_c0 dir_A_30_12_15_s1 dir_A_30_12_15_ok0 dir_A_30_12_15_sok1 dir_A_30_12_15_xs_0

def code_A_30_12_15 : List Nat := dir_A_30_12_15_s0

theorem world_record_A_30_12_15 :
    ∃ C : List Nat, IsConstantWeightCode 30 12 15 C ∧ C.length = 309 ∧ 309 > 304 := by
  refine ⟨code_A_30_12_15, dir_A_30_12_15_sok0, rfl, by decide⟩


-- ============================================================
-- Record: A(30, 12, 14) >= 290 (beats 289, Brouwer=289)
-- ============================================================

def dir_A_30_12_14_c0 : List Nat :=
[
  0x048fe1d2, 0x2889eacc, 0x2e82f494, 0x2a8f1f04, 0x0284ff8a, 0x058c9b36, 0x2f818e70, 0x2b8c65e0,
  0x0387856e, 0x2c05bc2e, 0x280857be, 0x2e0349e6, 0x2a0ea276, 0x2d06c6ca, 0x290b2d5a, 0x070bd38c,
  0x2b0dd892, 0x3cccc432, 0x14c724bc, 0x38c12fa2, 0x10cacf2c, 0x16c1d174, 0x12cc3ae4, 0x15c45e58,
  0x39c25546, 0x11c9b5c8, 0x17c2ab90, 0x3bc4a08e, 0x3c4d7940, 0x144699ce, 0x104b725e, 0x3e4b8c88
]

theorem dir_A_30_12_14_v0 : checkValidList 30 14 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_p0 : checkPairs 12 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_ok0 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c0 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c0 dir_A_30_12_14_v0 dir_A_30_12_14_p0

def dir_A_30_12_14_c1 : List Nat :=
[
  0x3a466718, 0x124d8796, 0x3d4e03a4, 0x1545e32a, 0x3943e834, 0x174316e2, 0x1ca398b2, 0x34a8783c,
  0x18ae7322, 0x30a593ac, 0x1aa886ea, 0x32a36664, 0x1da0e256, 0x35ab02d8, 0x19ad09c6, 0x31a6e948,
  0x3429c54e, 0x182fce50, 0x30242ede, 0x362f3086, 0x1a293b98, 0x3222db16, 0x1d215f24, 0x192cb4b4,
  0x3127543a, 0x372c4a62, 0x1b2a417c, 0x3321a1f2, 0x24e0bd52, 0x08e6b64c, 0x20ed56c2, 0x0eeda814
]

theorem dir_A_30_12_14_v1 : checkValidList 30 14 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_p1 : checkPairs 12 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_ok1 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c1 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c1 dir_A_30_12_14_v1 dir_A_30_12_14_p1

def dir_A_30_12_14_c2 : List Nat :=
[
  0x26e6489a, 0x22eba30a, 0x0de82738, 0x09e5cca8, 0x21ee2c26, 0x0be33960, 0x0c6ae0ae, 0x08670b3e,
  0x206cebb0, 0x0e6c1566, 0x226a1e78, 0x0d699a4a, 0x25627ac4, 0x096471da, 0x216f9154, 0x27648f0c,
  0x2369649c, 0x0c9436f2, 0x0899dd62, 0x20923dec, 0x0e92c33a, 0x269923b4, 0x0a9f28aa, 0x0d974c16,
  0x259cac98, 0x099aa786, 0x279a5950, 0x0b9c524e, 0x2397b2c0, 0x241e6b0e, 0x0e137e48, 0x26189ec6
]

theorem dir_A_30_12_14_v2 : checkValidList 30 14 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_p2 : checkPairs 12 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_ok2 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c2 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c2 dir_A_30_12_14_v2 dir_A_30_12_14_p2

def dir_A_30_12_14_c3 : List Nat :=
[
  0x0a1e95d8, 0x22157556, 0x0d16f164, 0x251d11ea, 0x091b1af4, 0x2110fa7a, 0x271be422, 0x23160fb2,
  0x34d71312, 0x30daf882, 0x1eda0654, 0x32dc0d4a, 0x19d262e8, 0x31d98266, 0x1bd49720, 0x3456ae60,
  0x1850a57e, 0x305b45f0, 0x36505ba8, 0x1a5650b6, 0x325db038, 0x1d5e340a, 0x3555d484, 0x31583f14,
  0x1f58c1c2, 0x3753214c, 0x1b552a52, 0x14b84f92, 0x38be448c, 0x3ab8b144, 0x12b351ca, 0x3fb62030
]

theorem dir_A_30_12_14_v3 : checkValidList 30 14 dir_A_30_12_14_c3 = true := rfl
theorem dir_A_30_12_14_p3 : checkPairs 12 dir_A_30_12_14_c3 = true := rfl
theorem dir_A_30_12_14_ok3 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c3 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c3 dir_A_30_12_14_v3 dir_A_30_12_14_p3

def dir_A_30_12_14_c4 : List Nat :=
[
  0x13b02b2e, 0x3c32126e, 0x1439f2e0, 0x163f0728, 0x3a390c36, 0x1232ecb8, 0x3d31688a, 0x393c831a,
  0x11376394, 0x1331965c, 0x04f08afc, 0x28f681e2, 0x00fd616c, 0x2af0742a, 0x02fb94a4, 0x2df81096,
  0x05f3f018, 0x01fe1b88, 0x07f505d0, 0x03f8ee40, 0x2c7ad700, 0x0471378e, 0x28773c90, 0x007cdc1e,
  0x2e7c22c8, 0x0677c246, 0x2a71c958, 0x027a29d6, 0x05724d6a, 0x29744674, 0x0774b8a2, 0x03795332
]

theorem dir_A_30_12_14_v4 : checkValidList 30 14 dir_A_30_12_14_c4 = true := rfl
theorem dir_A_30_12_14_p4 : checkPairs 12 dir_A_30_12_14_c4 = true := rfl
theorem dir_A_30_12_14_ok4 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c4 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c4 dir_A_30_12_14_v4 dir_A_30_12_14_p4

def dir_A_30_12_14_c5 : List Nat :=
[
  0x2dd40a2b, 0x00d17bd1, 0x02d78e19, 0x06da6589, 0x2ed18507, 0x0153bc47, 0x29585cc9, 0x0355498f,
  0x2b5ea901, 0x0758a21f, 0x2f534291, 0x285b262d, 0x045d2d33, 0x0256336b, 0x2e503875, 0x119ac45b,
  0x399124d5, 0x139c3193, 0x1791da03, 0x38925e31, 0x1494552f, 0x1692a0e7, 0x3e994069, 0x111b7929,
  0x391099a7, 0x151692b9, 0x131d8ce1, 0x17106771, 0x3813e343, 0x1415e85d, 0x3c1e08d3, 0x121ef605
]

theorem dir_A_30_12_14_v5 : checkValidList 30 14 dir_A_30_12_14_c5 = true := rfl
theorem dir_A_30_12_14_p5 : checkPairs 12 dir_A_30_12_14_c5 = true := rfl
theorem dir_A_30_12_14_ok5 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c5 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c5 dir_A_30_12_14_v5 dir_A_30_12_14_p5

def dir_A_30_12_14_c6 : List Nat :=
[
  0x3a15168b, 0x16131d95, 0x18fd02b1, 0x1cf0e921, 0x317425a9, 0x3372d061, 0x1c715453, 0x1f22268d,
  0x1a7a4a0b, 0x367c4115, 0x25b0b625, 0x0bb048f3, 0x20be2751, 0x24b3ccc1, 0x0cb82c4f, 0x22b8d299,
  0x0ab33217, 0x26b53909, 0x213ce0c7, 0x25310b57, 0x233a150f, 0x0b31f581, 0x0f3c1e11, 0x203f9a23,
  0x08347aad, 0x243271b3, 0x0c39913d, 0x0a328f65, 0x2634847b, 0x21c2369b, 0x09c9d615, 0x0dc43d85
]

theorem dir_A_30_12_14_v6 : checkValidList 30 14 dir_A_30_12_14_c6 = true := rfl
theorem dir_A_30_12_14_p6 : checkPairs 12 dir_A_30_12_14_c6 = true := rfl
theorem dir_A_30_12_14_ok6 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c6 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c6 dir_A_30_12_14_v6 dir_A_30_12_14_p6

def dir_A_30_12_14_c7 : List Nat :=
[
  0x23c4c353, 0x27c928c3, 0x0fc2c84d, 0x20c14c7f, 0x08caacf1, 0x0cc74761, 0x0acc5939, 0x26ca5227,
  0x0ec1b2a9, 0x21438be9, 0x09486b67, 0x254e6079, 0x0d4580f7, 0x23457e21, 0x274895b1, 0x244d1a9d,
  0x0c46fa13, 0x0a4de44b, 0x0e400fdb, 0x1981137b, 0x35871865, 0x338c063d, 0x1f8a0d23, 0x1882699f,
  0x1c8f820f, 0x1a849c57, 0x36829749, 0x310b4e87, 0x3506a517, 0x1d0d4599, 0x1b065bc1, 0x370050df
]

theorem dir_A_30_12_14_v7 : checkValidList 30 14 dir_A_30_12_14_c7 = true := rfl
theorem dir_A_30_12_14_p7 : checkPairs 12 dir_A_30_12_14_c7 = true := rfl
theorem dir_A_30_12_14_ok7 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c7 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c7 dir_A_30_12_14_v7 dir_A_30_12_14_p7

def dir_A_30_12_14_c8 : List Nat :=
[
  0x1f0bb051, 0x1803d4ed, 0x320ec1ab, 0x36032a3b, 0x1e08cab5, 0x15e844e5, 0x10e6d591, 0x14eb3e01,
  0x3d621919, 0x3b690741, 0x106768e3, 0x386c886d, 0x146a8373, 0x12619d2b, 0x01ad6a1b, 0x29a68a95,
  0x2dab6105, 0x07a67443, 0x00ae10ff, 0x28a5f071, 0x2ca81be1, 0x02a8e537, 0x2aa305b9, 0x06a50ea7,
  0x012cd769, 0x05213cf9, 0x2b21c22f, 0x0727c931, 0x002fad8d, 0x2c29a693, 0x2a22b8cb, 0x0624b3d5
]

theorem dir_A_30_12_14_v8 : checkValidList 30 14 dir_A_30_12_14_c8 = true := rfl
theorem dir_A_30_12_14_p8 : checkPairs 12 dir_A_30_12_14_c8 = true := rfl
theorem dir_A_30_12_14_ok8 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c8 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c8 dir_A_30_12_14_v8 dir_A_30_12_14_p8

def dir_A_30_12_14_c9 : List Nat :=
[
  0x3240edc5, 0x3073809f
]

theorem dir_A_30_12_14_v9 : checkValidList 30 14 dir_A_30_12_14_c9 = true := rfl
theorem dir_A_30_12_14_p9 : checkPairs 12 dir_A_30_12_14_c9 = true := rfl
theorem dir_A_30_12_14_ok9 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_c9 :=
  direct_chunk_sound 30 12 14 (by decide) (by decide) dir_A_30_12_14_c9 dir_A_30_12_14_v9 dir_A_30_12_14_p9

theorem dir_A_30_12_14_x_0_1 : checkCross 12 dir_A_30_12_14_c1 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_0_2 : checkCross 12 dir_A_30_12_14_c2 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_0_3 : checkCross 12 dir_A_30_12_14_c3 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_0_4 : checkCross 12 dir_A_30_12_14_c4 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_0_5 : checkCross 12 dir_A_30_12_14_c5 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_0_6 : checkCross 12 dir_A_30_12_14_c6 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_0_7 : checkCross 12 dir_A_30_12_14_c7 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_0_8 : checkCross 12 dir_A_30_12_14_c8 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_0_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c0 = true := rfl
theorem dir_A_30_12_14_x_1_2 : checkCross 12 dir_A_30_12_14_c2 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_x_1_3 : checkCross 12 dir_A_30_12_14_c3 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_x_1_4 : checkCross 12 dir_A_30_12_14_c4 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_x_1_5 : checkCross 12 dir_A_30_12_14_c5 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_x_1_6 : checkCross 12 dir_A_30_12_14_c6 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_x_1_7 : checkCross 12 dir_A_30_12_14_c7 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_x_1_8 : checkCross 12 dir_A_30_12_14_c8 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_x_1_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c1 = true := rfl
theorem dir_A_30_12_14_x_2_3 : checkCross 12 dir_A_30_12_14_c3 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_x_2_4 : checkCross 12 dir_A_30_12_14_c4 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_x_2_5 : checkCross 12 dir_A_30_12_14_c5 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_x_2_6 : checkCross 12 dir_A_30_12_14_c6 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_x_2_7 : checkCross 12 dir_A_30_12_14_c7 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_x_2_8 : checkCross 12 dir_A_30_12_14_c8 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_x_2_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c2 = true := rfl
theorem dir_A_30_12_14_x_3_4 : checkCross 12 dir_A_30_12_14_c4 dir_A_30_12_14_c3 = true := rfl
theorem dir_A_30_12_14_x_3_5 : checkCross 12 dir_A_30_12_14_c5 dir_A_30_12_14_c3 = true := rfl
theorem dir_A_30_12_14_x_3_6 : checkCross 12 dir_A_30_12_14_c6 dir_A_30_12_14_c3 = true := rfl
theorem dir_A_30_12_14_x_3_7 : checkCross 12 dir_A_30_12_14_c7 dir_A_30_12_14_c3 = true := rfl
theorem dir_A_30_12_14_x_3_8 : checkCross 12 dir_A_30_12_14_c8 dir_A_30_12_14_c3 = true := rfl
theorem dir_A_30_12_14_x_3_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c3 = true := rfl
theorem dir_A_30_12_14_x_4_5 : checkCross 12 dir_A_30_12_14_c5 dir_A_30_12_14_c4 = true := rfl
theorem dir_A_30_12_14_x_4_6 : checkCross 12 dir_A_30_12_14_c6 dir_A_30_12_14_c4 = true := rfl
theorem dir_A_30_12_14_x_4_7 : checkCross 12 dir_A_30_12_14_c7 dir_A_30_12_14_c4 = true := rfl
theorem dir_A_30_12_14_x_4_8 : checkCross 12 dir_A_30_12_14_c8 dir_A_30_12_14_c4 = true := rfl
theorem dir_A_30_12_14_x_4_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c4 = true := rfl
theorem dir_A_30_12_14_x_5_6 : checkCross 12 dir_A_30_12_14_c6 dir_A_30_12_14_c5 = true := rfl
theorem dir_A_30_12_14_x_5_7 : checkCross 12 dir_A_30_12_14_c7 dir_A_30_12_14_c5 = true := rfl
theorem dir_A_30_12_14_x_5_8 : checkCross 12 dir_A_30_12_14_c8 dir_A_30_12_14_c5 = true := rfl
theorem dir_A_30_12_14_x_5_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c5 = true := rfl
theorem dir_A_30_12_14_x_6_7 : checkCross 12 dir_A_30_12_14_c7 dir_A_30_12_14_c6 = true := rfl
theorem dir_A_30_12_14_x_6_8 : checkCross 12 dir_A_30_12_14_c8 dir_A_30_12_14_c6 = true := rfl
theorem dir_A_30_12_14_x_6_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c6 = true := rfl
theorem dir_A_30_12_14_x_7_8 : checkCross 12 dir_A_30_12_14_c8 dir_A_30_12_14_c7 = true := rfl
theorem dir_A_30_12_14_x_7_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c7 = true := rfl
theorem dir_A_30_12_14_x_8_9 : checkCross 12 dir_A_30_12_14_c9 dir_A_30_12_14_c8 = true := rfl

def dir_A_30_12_14_s9 : List Nat := dir_A_30_12_14_c9
theorem dir_A_30_12_14_sok9 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s9 := dir_A_30_12_14_ok9
def dir_A_30_12_14_s8 : List Nat := dir_A_30_12_14_c8 ++ dir_A_30_12_14_s9
theorem dir_A_30_12_14_xs_8 : ∀ x ∈ dir_A_30_12_14_c8, ∀ y ∈ dir_A_30_12_14_s9, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_x_8_9 x hx y hy
theorem dir_A_30_12_14_sok8 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s8 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c8 dir_A_30_12_14_s9 dir_A_30_12_14_ok8 dir_A_30_12_14_sok9 dir_A_30_12_14_xs_8

def dir_A_30_12_14_s7 : List Nat := dir_A_30_12_14_c7 ++ dir_A_30_12_14_s8
theorem dir_A_30_12_14_xs_7 : ∀ x ∈ dir_A_30_12_14_c7, ∀ y ∈ dir_A_30_12_14_s8, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_x_7_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_x_7_9 x hx y hrest8
theorem dir_A_30_12_14_sok7 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s7 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c7 dir_A_30_12_14_s8 dir_A_30_12_14_ok7 dir_A_30_12_14_sok8 dir_A_30_12_14_xs_7

def dir_A_30_12_14_s6 : List Nat := dir_A_30_12_14_c6 ++ dir_A_30_12_14_s7
theorem dir_A_30_12_14_xs_6 : ∀ x ∈ dir_A_30_12_14_c6, ∀ y ∈ dir_A_30_12_14_s7, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_x_6_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_x_6_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_x_6_9 x hx y hrest8
theorem dir_A_30_12_14_sok6 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s6 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c6 dir_A_30_12_14_s7 dir_A_30_12_14_ok6 dir_A_30_12_14_sok7 dir_A_30_12_14_xs_6

def dir_A_30_12_14_s5 : List Nat := dir_A_30_12_14_c5 ++ dir_A_30_12_14_s6
theorem dir_A_30_12_14_xs_5 : ∀ x ∈ dir_A_30_12_14_c5, ∀ y ∈ dir_A_30_12_14_s6, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_x_5_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_x_5_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_x_5_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_x_5_9 x hx y hrest8
theorem dir_A_30_12_14_sok5 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s5 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c5 dir_A_30_12_14_s6 dir_A_30_12_14_ok5 dir_A_30_12_14_sok6 dir_A_30_12_14_xs_5

def dir_A_30_12_14_s4 : List Nat := dir_A_30_12_14_c4 ++ dir_A_30_12_14_s5
theorem dir_A_30_12_14_xs_4 : ∀ x ∈ dir_A_30_12_14_c4, ∀ y ∈ dir_A_30_12_14_s5, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_x_4_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_x_4_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_x_4_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_x_4_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_x_4_9 x hx y hrest8
theorem dir_A_30_12_14_sok4 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s4 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c4 dir_A_30_12_14_s5 dir_A_30_12_14_ok4 dir_A_30_12_14_sok5 dir_A_30_12_14_xs_4

def dir_A_30_12_14_s3 : List Nat := dir_A_30_12_14_c3 ++ dir_A_30_12_14_s4
theorem dir_A_30_12_14_xs_3 : ∀ x ∈ dir_A_30_12_14_c3, ∀ y ∈ dir_A_30_12_14_s4, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h4 | hrest4
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_x_3_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_x_3_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_x_3_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_x_3_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_x_3_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_x_3_9 x hx y hrest8
theorem dir_A_30_12_14_sok3 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s3 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c3 dir_A_30_12_14_s4 dir_A_30_12_14_ok3 dir_A_30_12_14_sok4 dir_A_30_12_14_xs_3

def dir_A_30_12_14_s2 : List Nat := dir_A_30_12_14_c2 ++ dir_A_30_12_14_s3
theorem dir_A_30_12_14_xs_2 : ∀ x ∈ dir_A_30_12_14_c2, ∀ y ∈ dir_A_30_12_14_s3, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h3 | hrest3
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_x_2_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_x_2_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_x_2_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_x_2_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_x_2_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_x_2_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_x_2_9 x hx y hrest8
theorem dir_A_30_12_14_sok2 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s2 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c2 dir_A_30_12_14_s3 dir_A_30_12_14_ok2 dir_A_30_12_14_sok3 dir_A_30_12_14_xs_2

def dir_A_30_12_14_s1 : List Nat := dir_A_30_12_14_c1 ++ dir_A_30_12_14_s2
theorem dir_A_30_12_14_xs_1 : ∀ x ∈ dir_A_30_12_14_c1, ∀ y ∈ dir_A_30_12_14_s2, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h2 | hrest2
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_x_1_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_x_1_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_x_1_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_x_1_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_x_1_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_x_1_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_x_1_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_x_1_9 x hx y hrest8
theorem dir_A_30_12_14_sok1 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s1 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c1 dir_A_30_12_14_s2 dir_A_30_12_14_ok1 dir_A_30_12_14_sok2 dir_A_30_12_14_xs_1

def dir_A_30_12_14_s0 : List Nat := dir_A_30_12_14_c0 ++ dir_A_30_12_14_s1
theorem dir_A_30_12_14_xs_0 : ∀ x ∈ dir_A_30_12_14_c0, ∀ y ∈ dir_A_30_12_14_s1, x ≠ y ∧ 12 ≤ hammingDistN 30 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c1 (fun u hu => (dir_A_30_12_14_ok1.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_1 x hx y h1
  rcases List.mem_append.mp hrest1 with h2 | hrest2
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c2 (fun u hu => (dir_A_30_12_14_ok2.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c3 (fun u hu => (dir_A_30_12_14_ok3.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c4 (fun u hu => (dir_A_30_12_14_ok4.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c5 (fun u hu => (dir_A_30_12_14_ok5.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_5 x hx y h5
  rcases List.mem_append.mp hrest5 with h6 | hrest6
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c6 (fun u hu => (dir_A_30_12_14_ok6.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_6 x hx y h6
  rcases List.mem_append.mp hrest6 with h7 | hrest7
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c7 (fun u hu => (dir_A_30_12_14_ok7.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_7 x hx y h7
  rcases List.mem_append.mp hrest7 with h8 | hrest8
  · exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c8 (fun u hu => (dir_A_30_12_14_ok8.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_8 x hx y h8
  exact checkCross_sound 30 12 (by decide) (by decide) dir_A_30_12_14_c9 (fun u hu => (dir_A_30_12_14_ok9.1 u hu).1) dir_A_30_12_14_c0 (fun u hu => (dir_A_30_12_14_ok0.1 u hu).1) dir_A_30_12_14_x_0_9 x hx y hrest8
theorem dir_A_30_12_14_sok0 : IsConstantWeightCode 30 12 14 dir_A_30_12_14_s0 :=
  code_append_sound 30 12 14 dir_A_30_12_14_c0 dir_A_30_12_14_s1 dir_A_30_12_14_ok0 dir_A_30_12_14_sok1 dir_A_30_12_14_xs_0

def code_A_30_12_14 : List Nat := dir_A_30_12_14_s0

theorem world_record_A_30_12_14 :
    ∃ C : List Nat, IsConstantWeightCode 30 12 14 C ∧ C.length = 290 ∧ 290 > 289 := by
  refine ⟨code_A_30_12_14, dir_A_30_12_14_sok0, rfl, by decide⟩


-- ============================================================
-- Record: A(32, 12, 11) >= 217 (beats 215, Brouwer=215)
-- ============================================================

def dir_A_32_12_11_c0 : List Nat :=
[
  0x0301abe0, 0xe3503500, 0x0007437c, 0xa001f0b8, 0x01df8018, 0x030e18ac, 0x0051c6a3, 0x01b00717,
  0x183037a0, 0xc00cc5e0, 0x1f3c0060, 0x02b0287c, 0x146180f4, 0x180f9d00, 0x1bd0c300, 0xe18a00d4,
  0xec5600a0, 0x02e606e0, 0x0c31c518, 0x0380c0db, 0x606030e3, 0x600e060f, 0xc07c1814, 0xd68018e0,
  0xa00a3e60, 0xc281c614, 0xcc00fb00, 0x003f70c0, 0x24945491, 0x2498624a, 0x24a48a45, 0x24a89132
]

theorem dir_A_32_12_11_v0 : checkValidList 32 11 dir_A_32_12_11_c0 = true := rfl
theorem dir_A_32_12_11_p0 : checkPairs 12 dir_A_32_12_11_c0 = true := rfl
theorem dir_A_32_12_11_ok0 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_c0 :=
  direct_chunk_sound 32 12 11 (by decide) (by decide) dir_A_32_12_11_c0 dir_A_32_12_11_v0 dir_A_32_12_11_p0

def dir_A_32_12_11_c1 : List Nat :=
[
  0x24c52129, 0x24c90c86, 0x2513118a, 0x25190a31, 0x25224c52, 0x25286185, 0x2542a226, 0x25489449,
  0x2612a151, 0x26148c2a, 0x26231425, 0x26252292, 0x26424a89, 0x26445146, 0x28929229, 0x2894a186,
  0x28a30991, 0x28a5144a, 0x28c26445, 0x28c44a32, 0x29144949, 0x29185426, 0x2924a431, 0x29288a8a,
  0x29451285, 0x29492152, 0x2a130a46, 0x2a192489, 0x2a22612a, 0x2a285251, 0x2a429492, 0x2a488925
]

theorem dir_A_32_12_11_v1 : checkValidList 32 11 dir_A_32_12_11_c1 = true := rfl
theorem dir_A_32_12_11_p1 : checkPairs 12 dir_A_32_12_11_c1 = true := rfl
theorem dir_A_32_12_11_ok1 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_c1 :=
  direct_chunk_sound 32 12 11 (by decide) (by decide) dir_A_32_12_11_c1 dir_A_32_12_11_v1 dir_A_32_12_11_p1

def dir_A_32_12_11_c2 : List Nat :=
[
  0x30932432, 0x30991145, 0x30a25286, 0x30a84c29, 0x30c2894a, 0x30c8a291, 0x31128c85, 0x31149252,
  0x31232249, 0x31250926, 0x31425131, 0x3144648a, 0x32146225, 0x32184992, 0x32249189, 0x3228a446,
  0x32450c51, 0x3249122a, 0x44928a92, 0x4498a425, 0x44a32146, 0x44a91289, 0x44c2542a, 0x44c84951,
  0x45125245, 0x45146132, 0x45228929, 0x45249486, 0x45432491, 0x45450a4a, 0x46150985, 0x46191452
]

theorem dir_A_32_12_11_v2 : checkValidList 32 11 dir_A_32_12_11_c2 = true := rfl
theorem dir_A_32_12_11_p2 : checkPairs 12 dir_A_32_12_11_c2 = true := rfl
theorem dir_A_32_12_11_ok2 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_c2 :=
  direct_chunk_sound 32 12 11 (by decide) (by decide) dir_A_32_12_11_c2 dir_A_32_12_11_v2 dir_A_32_12_11_p2

def dir_A_32_12_11_c3 : List Nat :=
[
  0x46246449, 0x46284a26, 0x46449231, 0x4648a18a, 0x48952251, 0x4899092a, 0x48a45125, 0x48a86492,
  0x48c48c89, 0x48c89246, 0x4912a44a, 0x49189191, 0x49231232, 0x49290c45, 0x49424986, 0x49486229,
  0x4a124c31, 0x4a14528a, 0x4a22a285, 0x4a248952, 0x4a431149, 0x4a452426, 0x50926189, 0x50944c46,
  0x50a29451, 0x50a4a22a, 0x50c30a25, 0x50c51192, 0x51151429, 0x51192286, 0x51244a91, 0x5128514a
]

theorem dir_A_32_12_11_v3 : checkValidList 32 11 dir_A_32_12_11_c3 = true := rfl
theorem dir_A_32_12_11_p3 : checkPairs 12 dir_A_32_12_11_c3 = true := rfl
theorem dir_A_32_12_11_ok3 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_c3 :=
  direct_chunk_sound 32 12 11 (by decide) (by decide) dir_A_32_12_11_c3 dir_A_32_12_11_v3 dir_A_32_12_11_p3

def dir_A_32_12_11_c4 : List Nat :=
[
  0x5144a145, 0x51488c32, 0x52129126, 0x52188a49, 0x52230c8a, 0x52292131, 0x52426252, 0x52485485,
  0xa180380f, 0xa2fa0003, 0xb871a800, 0x1e802e03, 0x028c3718, 0x7c014660, 0x84930c49, 0x84951226,
  0x84a26231, 0x84a4498a, 0x84c29185, 0x84c4a452, 0x8514a289, 0x85188946, 0x85251151, 0x8529242a,
  0x85444c25, 0x85485292, 0x86126486, 0x86185129, 0x8622924a, 0x86288c91, 0x86430932, 0x86492245
]

theorem dir_A_32_12_11_v4 : checkValidList 32 11 dir_A_32_12_11_c4 = true := rfl
theorem dir_A_32_12_11_p4 : checkPairs 12 dir_A_32_12_11_c4 = true := rfl
theorem dir_A_32_12_11_ok4 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_c4 :=
  direct_chunk_sound 32 12 11 (by decide) (by decide) dir_A_32_12_11_c4 dir_A_32_12_11_v4 dir_A_32_12_11_p4

def dir_A_32_12_11_c5 : List Nat :=
[
  0x88925152, 0xd5860700, 0x88a28c26, 0x88a8a149, 0x88c3228a, 0x88c91431, 0x89132125, 0x89150c92,
  0x89225489, 0x89246246, 0x89428a51, 0x8944912a, 0x8a149445, 0x8a18a232, 0x8a250a29, 0x8a291186,
  0x8a446191, 0x8a484c4a, 0x90948931, 0x9098948a, 0x90a52485, 0x90a90a52, 0x90c45249, 0x90c86126,
  0x91124a2a, 0x91186451, 0x9122a192, 0x91289225, 0x91431446, 0x91490989, 0x92131291, 0x9215214a
]

theorem dir_A_32_12_11_v5 : checkValidList 32 11 dir_A_32_12_11_c5 = true := rfl
theorem dir_A_32_12_11_p5 : checkPairs 12 dir_A_32_12_11_c5 = true := rfl
theorem dir_A_32_12_11_ok5 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_c5 :=
  direct_chunk_sound 32 12 11 (by decide) (by decide) dir_A_32_12_11_c5 dir_A_32_12_11_v5 dir_A_32_12_11_p5

def dir_A_32_12_11_c6 : List Nat :=
[
  0x92224945, 0x92245432, 0x9242a429, 0x92448a86, 0x606bc300, 0x6fe00018, 0x000be817, 0x0e8bc0a0,
  0x0d8005ec, 0x00617e0c, 0xa07003d8, 0x1c0628d8, 0x63876800, 0x74001d1c, 0x15ea3800, 0x00563b03,
  0x1c5a0614, 0x1f017014, 0xbc0cc00c, 0xf7018003, 0x1c674003, 0xc1f14060, 0x140a03e3, 0x88984a85,
  0xd800007f
]

theorem dir_A_32_12_11_v6 : checkValidList 32 11 dir_A_32_12_11_c6 = true := rfl
theorem dir_A_32_12_11_p6 : checkPairs 12 dir_A_32_12_11_c6 = true := rfl
theorem dir_A_32_12_11_ok6 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_c6 :=
  direct_chunk_sound 32 12 11 (by decide) (by decide) dir_A_32_12_11_c6 dir_A_32_12_11_v6 dir_A_32_12_11_p6

theorem dir_A_32_12_11_x_0_1 : checkCross 12 dir_A_32_12_11_c1 dir_A_32_12_11_c0 = true := rfl
theorem dir_A_32_12_11_x_0_2 : checkCross 12 dir_A_32_12_11_c2 dir_A_32_12_11_c0 = true := rfl
theorem dir_A_32_12_11_x_0_3 : checkCross 12 dir_A_32_12_11_c3 dir_A_32_12_11_c0 = true := rfl
theorem dir_A_32_12_11_x_0_4 : checkCross 12 dir_A_32_12_11_c4 dir_A_32_12_11_c0 = true := rfl
theorem dir_A_32_12_11_x_0_5 : checkCross 12 dir_A_32_12_11_c5 dir_A_32_12_11_c0 = true := rfl
theorem dir_A_32_12_11_x_0_6 : checkCross 12 dir_A_32_12_11_c6 dir_A_32_12_11_c0 = true := rfl
theorem dir_A_32_12_11_x_1_2 : checkCross 12 dir_A_32_12_11_c2 dir_A_32_12_11_c1 = true := rfl
theorem dir_A_32_12_11_x_1_3 : checkCross 12 dir_A_32_12_11_c3 dir_A_32_12_11_c1 = true := rfl
theorem dir_A_32_12_11_x_1_4 : checkCross 12 dir_A_32_12_11_c4 dir_A_32_12_11_c1 = true := rfl
theorem dir_A_32_12_11_x_1_5 : checkCross 12 dir_A_32_12_11_c5 dir_A_32_12_11_c1 = true := rfl
theorem dir_A_32_12_11_x_1_6 : checkCross 12 dir_A_32_12_11_c6 dir_A_32_12_11_c1 = true := rfl
theorem dir_A_32_12_11_x_2_3 : checkCross 12 dir_A_32_12_11_c3 dir_A_32_12_11_c2 = true := rfl
theorem dir_A_32_12_11_x_2_4 : checkCross 12 dir_A_32_12_11_c4 dir_A_32_12_11_c2 = true := rfl
theorem dir_A_32_12_11_x_2_5 : checkCross 12 dir_A_32_12_11_c5 dir_A_32_12_11_c2 = true := rfl
theorem dir_A_32_12_11_x_2_6 : checkCross 12 dir_A_32_12_11_c6 dir_A_32_12_11_c2 = true := rfl
theorem dir_A_32_12_11_x_3_4 : checkCross 12 dir_A_32_12_11_c4 dir_A_32_12_11_c3 = true := rfl
theorem dir_A_32_12_11_x_3_5 : checkCross 12 dir_A_32_12_11_c5 dir_A_32_12_11_c3 = true := rfl
theorem dir_A_32_12_11_x_3_6 : checkCross 12 dir_A_32_12_11_c6 dir_A_32_12_11_c3 = true := rfl
theorem dir_A_32_12_11_x_4_5 : checkCross 12 dir_A_32_12_11_c5 dir_A_32_12_11_c4 = true := rfl
theorem dir_A_32_12_11_x_4_6 : checkCross 12 dir_A_32_12_11_c6 dir_A_32_12_11_c4 = true := rfl
theorem dir_A_32_12_11_x_5_6 : checkCross 12 dir_A_32_12_11_c6 dir_A_32_12_11_c5 = true := rfl

def dir_A_32_12_11_s6 : List Nat := dir_A_32_12_11_c6
theorem dir_A_32_12_11_sok6 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_s6 := dir_A_32_12_11_ok6
def dir_A_32_12_11_s5 : List Nat := dir_A_32_12_11_c5 ++ dir_A_32_12_11_s6
theorem dir_A_32_12_11_xs_5 : ∀ x ∈ dir_A_32_12_11_c5, ∀ y ∈ dir_A_32_12_11_s6, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c6 (fun u hu => (dir_A_32_12_11_ok6.1 u hu).1) dir_A_32_12_11_c5 (fun u hu => (dir_A_32_12_11_ok5.1 u hu).1) dir_A_32_12_11_x_5_6 x hx y hy
theorem dir_A_32_12_11_sok5 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_s5 :=
  code_append_sound 32 12 11 dir_A_32_12_11_c5 dir_A_32_12_11_s6 dir_A_32_12_11_ok5 dir_A_32_12_11_sok6 dir_A_32_12_11_xs_5

def dir_A_32_12_11_s4 : List Nat := dir_A_32_12_11_c4 ++ dir_A_32_12_11_s5
theorem dir_A_32_12_11_xs_4 : ∀ x ∈ dir_A_32_12_11_c4, ∀ y ∈ dir_A_32_12_11_s5, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h5 | hrest5
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c5 (fun u hu => (dir_A_32_12_11_ok5.1 u hu).1) dir_A_32_12_11_c4 (fun u hu => (dir_A_32_12_11_ok4.1 u hu).1) dir_A_32_12_11_x_4_5 x hx y h5
  exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c6 (fun u hu => (dir_A_32_12_11_ok6.1 u hu).1) dir_A_32_12_11_c4 (fun u hu => (dir_A_32_12_11_ok4.1 u hu).1) dir_A_32_12_11_x_4_6 x hx y hrest5
theorem dir_A_32_12_11_sok4 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_s4 :=
  code_append_sound 32 12 11 dir_A_32_12_11_c4 dir_A_32_12_11_s5 dir_A_32_12_11_ok4 dir_A_32_12_11_sok5 dir_A_32_12_11_xs_4

def dir_A_32_12_11_s3 : List Nat := dir_A_32_12_11_c3 ++ dir_A_32_12_11_s4
theorem dir_A_32_12_11_xs_3 : ∀ x ∈ dir_A_32_12_11_c3, ∀ y ∈ dir_A_32_12_11_s4, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h4 | hrest4
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c4 (fun u hu => (dir_A_32_12_11_ok4.1 u hu).1) dir_A_32_12_11_c3 (fun u hu => (dir_A_32_12_11_ok3.1 u hu).1) dir_A_32_12_11_x_3_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c5 (fun u hu => (dir_A_32_12_11_ok5.1 u hu).1) dir_A_32_12_11_c3 (fun u hu => (dir_A_32_12_11_ok3.1 u hu).1) dir_A_32_12_11_x_3_5 x hx y h5
  exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c6 (fun u hu => (dir_A_32_12_11_ok6.1 u hu).1) dir_A_32_12_11_c3 (fun u hu => (dir_A_32_12_11_ok3.1 u hu).1) dir_A_32_12_11_x_3_6 x hx y hrest5
theorem dir_A_32_12_11_sok3 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_s3 :=
  code_append_sound 32 12 11 dir_A_32_12_11_c3 dir_A_32_12_11_s4 dir_A_32_12_11_ok3 dir_A_32_12_11_sok4 dir_A_32_12_11_xs_3

def dir_A_32_12_11_s2 : List Nat := dir_A_32_12_11_c2 ++ dir_A_32_12_11_s3
theorem dir_A_32_12_11_xs_2 : ∀ x ∈ dir_A_32_12_11_c2, ∀ y ∈ dir_A_32_12_11_s3, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h3 | hrest3
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c3 (fun u hu => (dir_A_32_12_11_ok3.1 u hu).1) dir_A_32_12_11_c2 (fun u hu => (dir_A_32_12_11_ok2.1 u hu).1) dir_A_32_12_11_x_2_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c4 (fun u hu => (dir_A_32_12_11_ok4.1 u hu).1) dir_A_32_12_11_c2 (fun u hu => (dir_A_32_12_11_ok2.1 u hu).1) dir_A_32_12_11_x_2_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c5 (fun u hu => (dir_A_32_12_11_ok5.1 u hu).1) dir_A_32_12_11_c2 (fun u hu => (dir_A_32_12_11_ok2.1 u hu).1) dir_A_32_12_11_x_2_5 x hx y h5
  exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c6 (fun u hu => (dir_A_32_12_11_ok6.1 u hu).1) dir_A_32_12_11_c2 (fun u hu => (dir_A_32_12_11_ok2.1 u hu).1) dir_A_32_12_11_x_2_6 x hx y hrest5
theorem dir_A_32_12_11_sok2 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_s2 :=
  code_append_sound 32 12 11 dir_A_32_12_11_c2 dir_A_32_12_11_s3 dir_A_32_12_11_ok2 dir_A_32_12_11_sok3 dir_A_32_12_11_xs_2

def dir_A_32_12_11_s1 : List Nat := dir_A_32_12_11_c1 ++ dir_A_32_12_11_s2
theorem dir_A_32_12_11_xs_1 : ∀ x ∈ dir_A_32_12_11_c1, ∀ y ∈ dir_A_32_12_11_s2, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h2 | hrest2
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c2 (fun u hu => (dir_A_32_12_11_ok2.1 u hu).1) dir_A_32_12_11_c1 (fun u hu => (dir_A_32_12_11_ok1.1 u hu).1) dir_A_32_12_11_x_1_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c3 (fun u hu => (dir_A_32_12_11_ok3.1 u hu).1) dir_A_32_12_11_c1 (fun u hu => (dir_A_32_12_11_ok1.1 u hu).1) dir_A_32_12_11_x_1_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c4 (fun u hu => (dir_A_32_12_11_ok4.1 u hu).1) dir_A_32_12_11_c1 (fun u hu => (dir_A_32_12_11_ok1.1 u hu).1) dir_A_32_12_11_x_1_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c5 (fun u hu => (dir_A_32_12_11_ok5.1 u hu).1) dir_A_32_12_11_c1 (fun u hu => (dir_A_32_12_11_ok1.1 u hu).1) dir_A_32_12_11_x_1_5 x hx y h5
  exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c6 (fun u hu => (dir_A_32_12_11_ok6.1 u hu).1) dir_A_32_12_11_c1 (fun u hu => (dir_A_32_12_11_ok1.1 u hu).1) dir_A_32_12_11_x_1_6 x hx y hrest5
theorem dir_A_32_12_11_sok1 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_s1 :=
  code_append_sound 32 12 11 dir_A_32_12_11_c1 dir_A_32_12_11_s2 dir_A_32_12_11_ok1 dir_A_32_12_11_sok2 dir_A_32_12_11_xs_1

def dir_A_32_12_11_s0 : List Nat := dir_A_32_12_11_c0 ++ dir_A_32_12_11_s1
theorem dir_A_32_12_11_xs_0 : ∀ x ∈ dir_A_32_12_11_c0, ∀ y ∈ dir_A_32_12_11_s1, x ≠ y ∧ 12 ≤ hammingDistN 32 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c1 (fun u hu => (dir_A_32_12_11_ok1.1 u hu).1) dir_A_32_12_11_c0 (fun u hu => (dir_A_32_12_11_ok0.1 u hu).1) dir_A_32_12_11_x_0_1 x hx y h1
  rcases List.mem_append.mp hrest1 with h2 | hrest2
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c2 (fun u hu => (dir_A_32_12_11_ok2.1 u hu).1) dir_A_32_12_11_c0 (fun u hu => (dir_A_32_12_11_ok0.1 u hu).1) dir_A_32_12_11_x_0_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c3 (fun u hu => (dir_A_32_12_11_ok3.1 u hu).1) dir_A_32_12_11_c0 (fun u hu => (dir_A_32_12_11_ok0.1 u hu).1) dir_A_32_12_11_x_0_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c4 (fun u hu => (dir_A_32_12_11_ok4.1 u hu).1) dir_A_32_12_11_c0 (fun u hu => (dir_A_32_12_11_ok0.1 u hu).1) dir_A_32_12_11_x_0_4 x hx y h4
  rcases List.mem_append.mp hrest4 with h5 | hrest5
  · exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c5 (fun u hu => (dir_A_32_12_11_ok5.1 u hu).1) dir_A_32_12_11_c0 (fun u hu => (dir_A_32_12_11_ok0.1 u hu).1) dir_A_32_12_11_x_0_5 x hx y h5
  exact checkCross_sound 32 12 (by decide) (by decide) dir_A_32_12_11_c6 (fun u hu => (dir_A_32_12_11_ok6.1 u hu).1) dir_A_32_12_11_c0 (fun u hu => (dir_A_32_12_11_ok0.1 u hu).1) dir_A_32_12_11_x_0_6 x hx y hrest5
theorem dir_A_32_12_11_sok0 : IsConstantWeightCode 32 12 11 dir_A_32_12_11_s0 :=
  code_append_sound 32 12 11 dir_A_32_12_11_c0 dir_A_32_12_11_s1 dir_A_32_12_11_ok0 dir_A_32_12_11_sok1 dir_A_32_12_11_xs_0

def code_A_32_12_11 : List Nat := dir_A_32_12_11_s0

theorem world_record_A_32_12_11 :
    ∃ C : List Nat, IsConstantWeightCode 32 12 11 C ∧ C.length = 217 ∧ 217 > 215 := by
  refine ⟨code_A_32_12_11, dir_A_32_12_11_sok0, rfl, by decide⟩


-- ============================================================
-- Record: A(29, 12, 14) >= 176 (beats 174, Brouwer=174)
-- ============================================================

def dir_A_29_12_14_c0 : List Nat :=
[
  0x102b63d3, 0x004cf75a, 0x005687e7, 0x0099aeb5, 0x00ad0fce, 0x10c37f44, 0x00f954f8, 0x11131d6b,
  0x013aee46, 0x015a1f9c, 0x1169c70d, 0x116690bb, 0x0186bec9, 0x11a1b25e, 0x01cfc2d4, 0x01e64f13,
  0x11f2a9d0, 0x123cc9e2, 0x02663ad6, 0x026fec30, 0x1272f268, 0x02759c8d, 0x1287e0a7, 0x10bc9555,
  0x12b42f38, 0x02c9e9c9, 0x02d38e5a, 0x02dd2176, 0x1304eb55, 0x030d3d93, 0x0323c99e, 0x13305697
]

theorem dir_A_29_12_14_v0 : checkValidList 29 14 dir_A_29_12_14_c0 = true := rfl
theorem dir_A_29_12_14_p0 : checkPairs 12 dir_A_29_12_14_c0 = true := rfl
theorem dir_A_29_12_14_ok0 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_c0 :=
  direct_chunk_sound 29 12 14 (by decide) (by decide) dir_A_29_12_14_c0 dir_A_29_12_14_v0 dir_A_29_12_14_p0

def dir_A_29_12_14_c1 : List Nat :=
[
  0x034324fd, 0x037e6185, 0x138b5a31, 0x039f85a8, 0x13ac644b, 0x13cc8e26, 0x13e513e0, 0x03f1f502,
  0x140af8dc, 0x042dda17, 0x0430cfd9, 0x043e453e, 0x0479b3c4, 0x14cc34ad, 0x14df9860, 0x04e2d68e,
  0x04e5a4d3, 0x04eb391a, 0x0437aaaa, 0x15603e71, 0x0589cd72, 0x05939393, 0x05a079c7, 0x05a71cb4,
  0x0bc85565, 0x15ba02cd, 0x160996cb, 0x161a3b07, 0x16277588, 0x1647833c, 0x064e4e4d, 0x1660ad4e
]

theorem dir_A_29_12_14_v1 : checkValidList 29 14 dir_A_29_12_14_c1 = true := rfl
theorem dir_A_29_12_14_p1 : checkPairs 12 dir_A_29_12_14_c1 = true := rfl
theorem dir_A_29_12_14_ok1 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_c1 :=
  direct_chunk_sound 29 12 14 (by decide) (by decide) dir_A_29_12_14_c1 dir_A_29_12_14_v1 dir_A_29_12_14_p1

def dir_A_29_12_14_c2 : List Nat :=
[
  0x0681671f, 0x168609db, 0x06bb4c83, 0x06e84bb4, 0x06fc830b, 0x1716b452, 0x15aee320, 0x1742cda1,
  0x075888d7, 0x176b5046, 0x07993c4c, 0x07ca27c2, 0x07e3aa05, 0x07e4d858, 0x1815a1f9, 0x18065bad,
  0x085bb42e, 0x18618fb2, 0x08686c9f, 0x087c8a7c, 0x189d4723, 0x08b4e396, 0x08e7c16a, 0x08f32789,
  0x091e4cf1, 0x09397934, 0x0943f853, 0x1964e4e4, 0x198275b2, 0x0991c4cf, 0x09982b5b, 0x09bf30c2
]

theorem dir_A_29_12_14_v2 : checkValidList 29 14 dir_A_29_12_14_c2 = true := rfl
theorem dir_A_29_12_14_p2 : checkPairs 12 dir_A_29_12_14_c2 = true := rfl
theorem dir_A_29_12_14_ok2 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_c2 :=
  direct_chunk_sound 29 12 14 (by decide) (by decide) dir_A_29_12_14_c2 dir_A_29_12_14_v2 dir_A_29_12_14_p2

def dir_A_29_12_14_c3 : List Nat :=
[
  0x09c5ad1c, 0x19cb0987, 0x19d62235, 0x09f8da81, 0x0a055c7e, 0x0a16ed0b, 0x1a1867cc, 0x0a1f029f,
  0x0a714b47, 0x0ac4c6b9, 0x1ad038e3, 0x0ad75990, 0x0aed720c, 0x1b139ac4, 0x0b272726, 0x0b40b38f,
  0x1b4e3948, 0x0b5ac332, 0x0b5da641, 0x0b7405da, 0x0ba16ed0, 0x0bb58833, 0x1bf24c0c, 0x0c132dd6,
  0x0c34364f, 0x0c4eab91, 0x0c5a51cb, 0x1c73c095, 0x0e239571, 0x0c9bcb0c, 0x0c9c9c9a, 0x15554ec2
]

theorem dir_A_29_12_14_v3 : checkValidList 29 14 dir_A_29_12_14_c3 = true := rfl
theorem dir_A_29_12_14_p3 : checkPairs 12 dir_A_29_12_14_c3 = true := rfl
theorem dir_A_29_12_14_ok3 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_c3 :=
  direct_chunk_sound 29 12 14 (by decide) (by decide) dir_A_29_12_14_c3 dir_A_29_12_14_v3 dir_A_29_12_14_p3

def dir_A_29_12_14_c4 : List Nat :=
[
  0x0cb25a72, 0x0cc11add, 0x1cc8e247, 0x1d028e1f, 0x0d0b7685, 0x072ca69c, 0x1d38a583, 0x0d62635c,
  0x0d6b8cc8, 0x0d769906, 0x0dad4199, 0x1dd09748, 0x0df90616, 0x0e2d28e5, 0x0e39e05a, 0x0e4dc586,
  0x0e50fe14, 0x1e590d19, 0x1e646133, 0x0e7e16a0, 0x0e85bb42, 0x1eb101ae, 0x0ed6a0cc, 0x0f26c2c3,
  0x0f285f0a, 0x0f323899, 0x0f8e6816, 0x1f936141, 0x0f940f85, 0x0fc7140b, 0x0fc9b0b0, 0x00b7685d
]

theorem dir_A_29_12_14_v4 : checkValidList 29 14 dir_A_29_12_14_c4 = true := rfl
theorem dir_A_29_12_14_p4 : checkPairs 12 dir_A_29_12_14_c4 = true := rfl
theorem dir_A_29_12_14_ok4 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_c4 :=
  direct_chunk_sound 29 12 14 (by decide) (by decide) dir_A_29_12_14_c4 dir_A_29_12_14_v4 dir_A_29_12_14_p4

def dir_A_29_12_14_c5 : List Nat :=
[
  0x10d0d93e, 0x06b5c664, 0x0396534e, 0x050fa14f, 0x05557329, 0x05dae419, 0x069c72d1, 0x073f0b50,
  0x1aaa9398, 0x18a1fc29, 0x0937d618, 0x0cfc6d40, 0x1f1cd00d, 0x02aa986f, 0x1d0c13d6, 0x1c8f2658
]

theorem dir_A_29_12_14_v5 : checkValidList 29 14 dir_A_29_12_14_c5 = true := rfl
theorem dir_A_29_12_14_p5 : checkPairs 12 dir_A_29_12_14_c5 = true := rfl
theorem dir_A_29_12_14_ok5 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_c5 :=
  direct_chunk_sound 29 12 14 (by decide) (by decide) dir_A_29_12_14_c5 dir_A_29_12_14_v5 dir_A_29_12_14_p5

theorem dir_A_29_12_14_x_0_1 : checkCross 12 dir_A_29_12_14_c1 dir_A_29_12_14_c0 = true := rfl
theorem dir_A_29_12_14_x_0_2 : checkCross 12 dir_A_29_12_14_c2 dir_A_29_12_14_c0 = true := rfl
theorem dir_A_29_12_14_x_0_3 : checkCross 12 dir_A_29_12_14_c3 dir_A_29_12_14_c0 = true := rfl
theorem dir_A_29_12_14_x_0_4 : checkCross 12 dir_A_29_12_14_c4 dir_A_29_12_14_c0 = true := rfl
theorem dir_A_29_12_14_x_0_5 : checkCross 12 dir_A_29_12_14_c5 dir_A_29_12_14_c0 = true := rfl
theorem dir_A_29_12_14_x_1_2 : checkCross 12 dir_A_29_12_14_c2 dir_A_29_12_14_c1 = true := rfl
theorem dir_A_29_12_14_x_1_3 : checkCross 12 dir_A_29_12_14_c3 dir_A_29_12_14_c1 = true := rfl
theorem dir_A_29_12_14_x_1_4 : checkCross 12 dir_A_29_12_14_c4 dir_A_29_12_14_c1 = true := rfl
theorem dir_A_29_12_14_x_1_5 : checkCross 12 dir_A_29_12_14_c5 dir_A_29_12_14_c1 = true := rfl
theorem dir_A_29_12_14_x_2_3 : checkCross 12 dir_A_29_12_14_c3 dir_A_29_12_14_c2 = true := rfl
theorem dir_A_29_12_14_x_2_4 : checkCross 12 dir_A_29_12_14_c4 dir_A_29_12_14_c2 = true := rfl
theorem dir_A_29_12_14_x_2_5 : checkCross 12 dir_A_29_12_14_c5 dir_A_29_12_14_c2 = true := rfl
theorem dir_A_29_12_14_x_3_4 : checkCross 12 dir_A_29_12_14_c4 dir_A_29_12_14_c3 = true := rfl
theorem dir_A_29_12_14_x_3_5 : checkCross 12 dir_A_29_12_14_c5 dir_A_29_12_14_c3 = true := rfl
theorem dir_A_29_12_14_x_4_5 : checkCross 12 dir_A_29_12_14_c5 dir_A_29_12_14_c4 = true := rfl

def dir_A_29_12_14_s5 : List Nat := dir_A_29_12_14_c5
theorem dir_A_29_12_14_sok5 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_s5 := dir_A_29_12_14_ok5
def dir_A_29_12_14_s4 : List Nat := dir_A_29_12_14_c4 ++ dir_A_29_12_14_s5
theorem dir_A_29_12_14_xs_4 : ∀ x ∈ dir_A_29_12_14_c4, ∀ y ∈ dir_A_29_12_14_s5, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c5 (fun u hu => (dir_A_29_12_14_ok5.1 u hu).1) dir_A_29_12_14_c4 (fun u hu => (dir_A_29_12_14_ok4.1 u hu).1) dir_A_29_12_14_x_4_5 x hx y hy
theorem dir_A_29_12_14_sok4 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_s4 :=
  code_append_sound 29 12 14 dir_A_29_12_14_c4 dir_A_29_12_14_s5 dir_A_29_12_14_ok4 dir_A_29_12_14_sok5 dir_A_29_12_14_xs_4

def dir_A_29_12_14_s3 : List Nat := dir_A_29_12_14_c3 ++ dir_A_29_12_14_s4
theorem dir_A_29_12_14_xs_3 : ∀ x ∈ dir_A_29_12_14_c3, ∀ y ∈ dir_A_29_12_14_s4, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h4 | hrest4
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c4 (fun u hu => (dir_A_29_12_14_ok4.1 u hu).1) dir_A_29_12_14_c3 (fun u hu => (dir_A_29_12_14_ok3.1 u hu).1) dir_A_29_12_14_x_3_4 x hx y h4
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c5 (fun u hu => (dir_A_29_12_14_ok5.1 u hu).1) dir_A_29_12_14_c3 (fun u hu => (dir_A_29_12_14_ok3.1 u hu).1) dir_A_29_12_14_x_3_5 x hx y hrest4
theorem dir_A_29_12_14_sok3 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_s3 :=
  code_append_sound 29 12 14 dir_A_29_12_14_c3 dir_A_29_12_14_s4 dir_A_29_12_14_ok3 dir_A_29_12_14_sok4 dir_A_29_12_14_xs_3

def dir_A_29_12_14_s2 : List Nat := dir_A_29_12_14_c2 ++ dir_A_29_12_14_s3
theorem dir_A_29_12_14_xs_2 : ∀ x ∈ dir_A_29_12_14_c2, ∀ y ∈ dir_A_29_12_14_s3, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c3 (fun u hu => (dir_A_29_12_14_ok3.1 u hu).1) dir_A_29_12_14_c2 (fun u hu => (dir_A_29_12_14_ok2.1 u hu).1) dir_A_29_12_14_x_2_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c4 (fun u hu => (dir_A_29_12_14_ok4.1 u hu).1) dir_A_29_12_14_c2 (fun u hu => (dir_A_29_12_14_ok2.1 u hu).1) dir_A_29_12_14_x_2_4 x hx y h4
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c5 (fun u hu => (dir_A_29_12_14_ok5.1 u hu).1) dir_A_29_12_14_c2 (fun u hu => (dir_A_29_12_14_ok2.1 u hu).1) dir_A_29_12_14_x_2_5 x hx y hrest4
theorem dir_A_29_12_14_sok2 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_s2 :=
  code_append_sound 29 12 14 dir_A_29_12_14_c2 dir_A_29_12_14_s3 dir_A_29_12_14_ok2 dir_A_29_12_14_sok3 dir_A_29_12_14_xs_2

def dir_A_29_12_14_s1 : List Nat := dir_A_29_12_14_c1 ++ dir_A_29_12_14_s2
theorem dir_A_29_12_14_xs_1 : ∀ x ∈ dir_A_29_12_14_c1, ∀ y ∈ dir_A_29_12_14_s2, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h2 | hrest2
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c2 (fun u hu => (dir_A_29_12_14_ok2.1 u hu).1) dir_A_29_12_14_c1 (fun u hu => (dir_A_29_12_14_ok1.1 u hu).1) dir_A_29_12_14_x_1_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c3 (fun u hu => (dir_A_29_12_14_ok3.1 u hu).1) dir_A_29_12_14_c1 (fun u hu => (dir_A_29_12_14_ok1.1 u hu).1) dir_A_29_12_14_x_1_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c4 (fun u hu => (dir_A_29_12_14_ok4.1 u hu).1) dir_A_29_12_14_c1 (fun u hu => (dir_A_29_12_14_ok1.1 u hu).1) dir_A_29_12_14_x_1_4 x hx y h4
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c5 (fun u hu => (dir_A_29_12_14_ok5.1 u hu).1) dir_A_29_12_14_c1 (fun u hu => (dir_A_29_12_14_ok1.1 u hu).1) dir_A_29_12_14_x_1_5 x hx y hrest4
theorem dir_A_29_12_14_sok1 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_s1 :=
  code_append_sound 29 12 14 dir_A_29_12_14_c1 dir_A_29_12_14_s2 dir_A_29_12_14_ok1 dir_A_29_12_14_sok2 dir_A_29_12_14_xs_1

def dir_A_29_12_14_s0 : List Nat := dir_A_29_12_14_c0 ++ dir_A_29_12_14_s1
theorem dir_A_29_12_14_xs_0 : ∀ x ∈ dir_A_29_12_14_c0, ∀ y ∈ dir_A_29_12_14_s1, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c1 (fun u hu => (dir_A_29_12_14_ok1.1 u hu).1) dir_A_29_12_14_c0 (fun u hu => (dir_A_29_12_14_ok0.1 u hu).1) dir_A_29_12_14_x_0_1 x hx y h1
  rcases List.mem_append.mp hrest1 with h2 | hrest2
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c2 (fun u hu => (dir_A_29_12_14_ok2.1 u hu).1) dir_A_29_12_14_c0 (fun u hu => (dir_A_29_12_14_ok0.1 u hu).1) dir_A_29_12_14_x_0_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c3 (fun u hu => (dir_A_29_12_14_ok3.1 u hu).1) dir_A_29_12_14_c0 (fun u hu => (dir_A_29_12_14_ok0.1 u hu).1) dir_A_29_12_14_x_0_3 x hx y h3
  rcases List.mem_append.mp hrest3 with h4 | hrest4
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c4 (fun u hu => (dir_A_29_12_14_ok4.1 u hu).1) dir_A_29_12_14_c0 (fun u hu => (dir_A_29_12_14_ok0.1 u hu).1) dir_A_29_12_14_x_0_4 x hx y h4
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_14_c5 (fun u hu => (dir_A_29_12_14_ok5.1 u hu).1) dir_A_29_12_14_c0 (fun u hu => (dir_A_29_12_14_ok0.1 u hu).1) dir_A_29_12_14_x_0_5 x hx y hrest4
theorem dir_A_29_12_14_sok0 : IsConstantWeightCode 29 12 14 dir_A_29_12_14_s0 :=
  code_append_sound 29 12 14 dir_A_29_12_14_c0 dir_A_29_12_14_s1 dir_A_29_12_14_ok0 dir_A_29_12_14_sok1 dir_A_29_12_14_xs_0

def code_A_29_12_14 : List Nat := dir_A_29_12_14_s0

theorem world_record_A_29_12_14 :
    ∃ C : List Nat, IsConstantWeightCode 29 12 14 C ∧ C.length = 176 ∧ 176 > 174 := by
  refine ⟨code_A_29_12_14, dir_A_29_12_14_sok0, rfl, by decide⟩


-- ============================================================
-- Record: A(29, 12, 13) >= 155 (beats 154, Brouwer=154)
-- ============================================================

def dir_A_29_12_13_c0 : List Nat :=
[
  0x1b2680bc, 0x164cda44, 0x18c387c2, 0x13bc5414, 0x027651e4, 0x09a60bc5, 0x19941663, 0x0844e72b,
  0x13632616, 0x02c32cab, 0x04529e4b, 0x0a724a3a, 0x08341cde, 0x0e64688d, 0x026ca55c, 0x110ec2cb,
  0x1f34e202, 0x08da285d, 0x0c93032f, 0x07295643, 0x01176d54, 0x11900dbd, 0x006b4ecc, 0x1fc02239,
  0x0be05d21, 0x0690f361, 0x021c5ea9, 0x15826f03, 0x11fa02f0, 0x1b0d3285, 0x07a92d84, 0x146083ed
]

theorem dir_A_29_12_13_v0 : checkValidList 29 13 dir_A_29_12_13_c0 = true := rfl
theorem dir_A_29_12_13_p0 : checkPairs 12 dir_A_29_12_13_c0 = true := rfl
theorem dir_A_29_12_13_ok0 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_c0 :=
  direct_chunk_sound 29 12 13 (by decide) (by decide) dir_A_29_12_13_c0 dir_A_29_12_13_v0 dir_A_29_12_13_p0

def dir_A_29_12_13_c1 : List Nat :=
[
  0x155d1d01, 0x0544b29e, 0x06258e2e, 0x060e3c17, 0x149443d6, 0x1d330992, 0x1434b934, 0x00857a4f,
  0x059bc09c, 0x04a65e70, 0x0913768a, 0x18e74069, 0x10ec2e25, 0x1018ee1e, 0x06d14e15, 0x0c59f007,
  0x001bb539, 0x0c0dcc59, 0x1072e153, 0x0e3b6148, 0x1feb9000, 0x0c1738e1, 0x1a40579c, 0x017d6219,
  0x141acde0, 0x1059536a, 0x0c67c314, 0x03513bb0, 0x14213e99, 0x082ee866, 0x1c252547, 0x17858493
]

theorem dir_A_29_12_13_v1 : checkValidList 29 13 dir_A_29_12_13_c1 = true := rfl
theorem dir_A_29_12_13_p1 : checkPairs 12 dir_A_29_12_13_c1 = true := rfl
theorem dir_A_29_12_13_ok1 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_c1 :=
  direct_chunk_sound 29 12 13 (by decide) (by decide) dir_A_29_12_13_c1 dir_A_29_12_13_v1 dir_A_29_12_13_p1

def dir_A_29_12_13_c2 : List Nat :=
[
  0x1d502ec4, 0x1bd24087, 0x0394bd0a, 0x177144a8, 0x05e23067, 0x0743590e, 0x068a07d9, 0x055e4626,
  0x07c762c0, 0x1a85d126, 0x0a02b1cf, 0x01c81f56, 0x1693a846, 0x1847bc0c, 0x185d48b4, 0x15c68958,
  0x0f1c0b1c, 0x0d3052b5, 0x1626d509, 0x0ab7cc80, 0x18823ab6, 0x1c2a8633, 0x144b31d4, 0x00f581ba,
  0x1d68405e, 0x04792c72, 0x0e2195f0, 0x16d21532, 0x1a1b1e50, 0x010d99ec, 0x19216b2c, 0x016796a1
]

theorem dir_A_29_12_13_v2 : checkValidList 29 13 dir_A_29_12_13_c2 = true := rfl
theorem dir_A_29_12_13_p2 : checkPairs 12 dir_A_29_12_13_c2 = true := rfl
theorem dir_A_29_12_13_ok2 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_c2 :=
  direct_chunk_sound 29 12 13 (by decide) (by decide) dir_A_29_12_13_c2 dir_A_29_12_13_v2 dir_A_29_12_13_p2

def dir_A_29_12_13_c3 : List Nat :=
[
  0x16c8e18a, 0x042265be, 0x1281caf8, 0x0cc84ae3, 0x1a5aa324, 0x030a727c, 0x04cc513d, 0x1309295b,
  0x112570f2, 0x10335c27, 0x1348942f, 0x04bcaac8, 0x11e0f648, 0x12aa78c1, 0x0216a6f2, 0x121f058e,
  0x085e1393, 0x0a184577, 0x09dc45c8, 0x0f82c46a, 0x0534496b, 0x01b8e4a3, 0x0aa16393, 0x1537124c,
  0x04d6a585, 0x13229b62, 0x064f8163, 0x03b0825f, 0x1ac46c52, 0x0f760451, 0x1a30ac69, 0x1ebc01a1
]

theorem dir_A_29_12_13_v3 : checkValidList 29 13 dir_A_29_12_13_c3 = true := rfl
theorem dir_A_29_12_13_p3 : checkPairs 12 dir_A_29_12_13_c3 = true := rfl
theorem dir_A_29_12_13_ok3 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_c3 :=
  direct_chunk_sound 29 12 13 (by decide) (by decide) dir_A_29_12_13_c3 dir_A_29_12_13_v3 dir_A_29_12_13_p3

def dir_A_29_12_13_c4 : List Nat :=
[
  0x18b62718, 0x195190d9, 0x12750ac3, 0x08f19a64, 0x0f9830d2, 0x037a8989, 0x038e49b2, 0x0b55206e,
  0x09d6f030, 0x1164cd86, 0x0aad3838, 0x12f1310d, 0x0a68be82, 0x1c9e580a, 0x10ad9351, 0x190ad915,
  0x0723e831, 0x0040fcf5, 0x08aad3a8, 0x160d6730, 0x0ee4134a, 0x00ef7502, 0x1989a474, 0x168434ec,
  0x0d4a1cb8, 0x0d0eb740, 0x18a9888f
]

theorem dir_A_29_12_13_v4 : checkValidList 29 13 dir_A_29_12_13_c4 = true := rfl
theorem dir_A_29_12_13_p4 : checkPairs 12 dir_A_29_12_13_c4 = true := rfl
theorem dir_A_29_12_13_ok4 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_c4 :=
  direct_chunk_sound 29 12 13 (by decide) (by decide) dir_A_29_12_13_c4 dir_A_29_12_13_v4 dir_A_29_12_13_p4

theorem dir_A_29_12_13_x_0_1 : checkCross 12 dir_A_29_12_13_c1 dir_A_29_12_13_c0 = true := rfl
theorem dir_A_29_12_13_x_0_2 : checkCross 12 dir_A_29_12_13_c2 dir_A_29_12_13_c0 = true := rfl
theorem dir_A_29_12_13_x_0_3 : checkCross 12 dir_A_29_12_13_c3 dir_A_29_12_13_c0 = true := rfl
theorem dir_A_29_12_13_x_0_4 : checkCross 12 dir_A_29_12_13_c4 dir_A_29_12_13_c0 = true := rfl
theorem dir_A_29_12_13_x_1_2 : checkCross 12 dir_A_29_12_13_c2 dir_A_29_12_13_c1 = true := rfl
theorem dir_A_29_12_13_x_1_3 : checkCross 12 dir_A_29_12_13_c3 dir_A_29_12_13_c1 = true := rfl
theorem dir_A_29_12_13_x_1_4 : checkCross 12 dir_A_29_12_13_c4 dir_A_29_12_13_c1 = true := rfl
theorem dir_A_29_12_13_x_2_3 : checkCross 12 dir_A_29_12_13_c3 dir_A_29_12_13_c2 = true := rfl
theorem dir_A_29_12_13_x_2_4 : checkCross 12 dir_A_29_12_13_c4 dir_A_29_12_13_c2 = true := rfl
theorem dir_A_29_12_13_x_3_4 : checkCross 12 dir_A_29_12_13_c4 dir_A_29_12_13_c3 = true := rfl

def dir_A_29_12_13_s4 : List Nat := dir_A_29_12_13_c4
theorem dir_A_29_12_13_sok4 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_s4 := dir_A_29_12_13_ok4
def dir_A_29_12_13_s3 : List Nat := dir_A_29_12_13_c3 ++ dir_A_29_12_13_s4
theorem dir_A_29_12_13_xs_3 : ∀ x ∈ dir_A_29_12_13_c3, ∀ y ∈ dir_A_29_12_13_s4, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c4 (fun u hu => (dir_A_29_12_13_ok4.1 u hu).1) dir_A_29_12_13_c3 (fun u hu => (dir_A_29_12_13_ok3.1 u hu).1) dir_A_29_12_13_x_3_4 x hx y hy
theorem dir_A_29_12_13_sok3 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_s3 :=
  code_append_sound 29 12 13 dir_A_29_12_13_c3 dir_A_29_12_13_s4 dir_A_29_12_13_ok3 dir_A_29_12_13_sok4 dir_A_29_12_13_xs_3

def dir_A_29_12_13_s2 : List Nat := dir_A_29_12_13_c2 ++ dir_A_29_12_13_s3
theorem dir_A_29_12_13_xs_2 : ∀ x ∈ dir_A_29_12_13_c2, ∀ y ∈ dir_A_29_12_13_s3, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c3 (fun u hu => (dir_A_29_12_13_ok3.1 u hu).1) dir_A_29_12_13_c2 (fun u hu => (dir_A_29_12_13_ok2.1 u hu).1) dir_A_29_12_13_x_2_3 x hx y h3
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c4 (fun u hu => (dir_A_29_12_13_ok4.1 u hu).1) dir_A_29_12_13_c2 (fun u hu => (dir_A_29_12_13_ok2.1 u hu).1) dir_A_29_12_13_x_2_4 x hx y hrest3
theorem dir_A_29_12_13_sok2 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_s2 :=
  code_append_sound 29 12 13 dir_A_29_12_13_c2 dir_A_29_12_13_s3 dir_A_29_12_13_ok2 dir_A_29_12_13_sok3 dir_A_29_12_13_xs_2

def dir_A_29_12_13_s1 : List Nat := dir_A_29_12_13_c1 ++ dir_A_29_12_13_s2
theorem dir_A_29_12_13_xs_1 : ∀ x ∈ dir_A_29_12_13_c1, ∀ y ∈ dir_A_29_12_13_s2, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h2 | hrest2
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c2 (fun u hu => (dir_A_29_12_13_ok2.1 u hu).1) dir_A_29_12_13_c1 (fun u hu => (dir_A_29_12_13_ok1.1 u hu).1) dir_A_29_12_13_x_1_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c3 (fun u hu => (dir_A_29_12_13_ok3.1 u hu).1) dir_A_29_12_13_c1 (fun u hu => (dir_A_29_12_13_ok1.1 u hu).1) dir_A_29_12_13_x_1_3 x hx y h3
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c4 (fun u hu => (dir_A_29_12_13_ok4.1 u hu).1) dir_A_29_12_13_c1 (fun u hu => (dir_A_29_12_13_ok1.1 u hu).1) dir_A_29_12_13_x_1_4 x hx y hrest3
theorem dir_A_29_12_13_sok1 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_s1 :=
  code_append_sound 29 12 13 dir_A_29_12_13_c1 dir_A_29_12_13_s2 dir_A_29_12_13_ok1 dir_A_29_12_13_sok2 dir_A_29_12_13_xs_1

def dir_A_29_12_13_s0 : List Nat := dir_A_29_12_13_c0 ++ dir_A_29_12_13_s1
theorem dir_A_29_12_13_xs_0 : ∀ x ∈ dir_A_29_12_13_c0, ∀ y ∈ dir_A_29_12_13_s1, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c1 (fun u hu => (dir_A_29_12_13_ok1.1 u hu).1) dir_A_29_12_13_c0 (fun u hu => (dir_A_29_12_13_ok0.1 u hu).1) dir_A_29_12_13_x_0_1 x hx y h1
  rcases List.mem_append.mp hrest1 with h2 | hrest2
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c2 (fun u hu => (dir_A_29_12_13_ok2.1 u hu).1) dir_A_29_12_13_c0 (fun u hu => (dir_A_29_12_13_ok0.1 u hu).1) dir_A_29_12_13_x_0_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c3 (fun u hu => (dir_A_29_12_13_ok3.1 u hu).1) dir_A_29_12_13_c0 (fun u hu => (dir_A_29_12_13_ok0.1 u hu).1) dir_A_29_12_13_x_0_3 x hx y h3
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_13_c4 (fun u hu => (dir_A_29_12_13_ok4.1 u hu).1) dir_A_29_12_13_c0 (fun u hu => (dir_A_29_12_13_ok0.1 u hu).1) dir_A_29_12_13_x_0_4 x hx y hrest3
theorem dir_A_29_12_13_sok0 : IsConstantWeightCode 29 12 13 dir_A_29_12_13_s0 :=
  code_append_sound 29 12 13 dir_A_29_12_13_c0 dir_A_29_12_13_s1 dir_A_29_12_13_ok0 dir_A_29_12_13_sok1 dir_A_29_12_13_xs_0

def code_A_29_12_13 : List Nat := dir_A_29_12_13_s0

theorem world_record_A_29_12_13 :
    ∃ C : List Nat, IsConstantWeightCode 29 12 13 C ∧ C.length = 155 ∧ 155 > 154 := by
  refine ⟨code_A_29_12_13, dir_A_29_12_13_sok0, rfl, by decide⟩


-- ============================================================
-- Record: A(29, 12, 12) >= 129 (beats 121, Brouwer=121)
-- ============================================================

def dir_A_29_12_12_c0 : List Nat :=
[
  0x040deb90, 0x0c1e10cd, 0x0206f5c8, 0x0a150e95, 0x060b1e58, 0x0e18e505, 0x011b6133, 0x09089a6e,
  0x05168aa3, 0x0f038436, 0x0081bd72, 0x0892462f, 0x048c56e2, 0x028748ba, 0x068aa32a, 0x019adc41,
  0x0989271c, 0x0d84cc8c, 0x121c62a9, 0x07826691, 0x0f823944, 0x0040deb9, 0x085325e4, 0x044d3529,
  0x025411f3, 0x0a55d02c, 0x064bc0e1, 0x094844d7, 0x0556541a, 0x035d4a42, 0x1487b0a4, 0x00c163cb
]

theorem dir_A_29_12_12_v0 : checkValidList 29 12 dir_A_29_12_12_c0 = true := rfl
theorem dir_A_29_12_12_p0 : checkPairs 12 dir_A_29_12_12_c0 = true := rfl
theorem dir_A_29_12_12_ok0 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_c0 :=
  direct_chunk_sound 29 12 12 (by decide) (by decide) dir_A_29_12_12_c0 dir_A_29_12_12_v0 dir_A_29_12_12_p0

def dir_A_29_12_12_c1 : List Nat :=
[
  0x08d29896, 0x04cc885b, 0x02c79603, 0x01da02f8, 0x0dc41235, 0x07d11ca0, 0x002f823d, 0x00167a74,
  0x042269ad, 0x0c90d358, 0x0a3a8ca8, 0x06249c65, 0x0134e30e, 0x09dc7180, 0x0539089e, 0x033216c6,
  0x0f2c060b, 0x08bdc412, 0x0cb02f82, 0x02a8ca87, 0x06a52117, 0x09a6a521, 0x0ba050e9, 0x07be4024,
  0x006f5c84, 0x0462b714, 0x08744d49, 0x0a4b090f, 0x0a7a5211, 0x066442dc, 0x0b613322, 0x04e30a66
]

theorem dir_A_29_12_12_v1 : checkValidList 29 12 dir_A_29_12_12_c1 = true := rfl
theorem dir_A_29_12_12_p1 : checkPairs 12 dir_A_29_12_12_c1 = true := rfl
theorem dir_A_29_12_12_ok1 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_c1 :=
  direct_chunk_sound 29 12 12 (by decide) (by decide) dir_A_29_12_12_c1 dir_A_29_12_12_v1 dir_A_29_12_12_p1

def dir_A_29_12_12_c2 : List Nat :=
[
  0x02e8143e, 0x01f580c5, 0x0deb9008, 0x0be08e50, 0x127e2502, 0x1c66c007, 0x1078d0ca, 0x13654431,
  0x19704aa4, 0x14f48628, 0x11e20c8b, 0x1633102b, 0x1a2d00e6, 0x10380e73, 0x17287118, 0x13259a88,
  0x152e84d0, 0x1930941d, 0x11236f40, 0x0b0db051, 0x14b45891, 0x18aa485c, 0x08b93825, 0x11a2d232,
  0x16b98940, 0x1c49423a, 0x1844a9aa, 0x134ac60c, 0x1d522309, 0x1541d854, 0x05681bc1, 0x1c4c2e44
]

theorem dir_A_29_12_12_v2 : checkValidList 29 12 dir_A_29_12_12_c2 = true := rfl
theorem dir_A_29_12_12_p2 : checkPairs 12 dir_A_29_12_12_c2 = true := rfl
theorem dir_A_29_12_12_ok2 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_c2 :=
  direct_chunk_sound 29 12 12 (by decide) (by decide) dir_A_29_12_12_c2 dir_A_29_12_12_v2 dir_A_29_12_12_p2

def dir_A_29_12_12_c3 : List Nat :=
[
  0x1ac3e110, 0x12d01a4d, 0x14db0415, 0x18c514d8, 0x1bd88023, 0x15c06526, 0x161c9216, 0x1a0282db,
  0x12117986, 0x1c099c83, 0x18047713, 0x10178c4e, 0x1f140878, 0x130a18b5, 0x03118769, 0x191f1620,
  0x1290c4f4, 0x1c8821f1, 0x1885ca61, 0x1166116c, 0x1d9340c2, 0x118d500f, 0x015c8d34, 0x0ab72248,
  0x0903d385, 0x0740b08f, 0x0670e832, 0x11840bd6, 0x0c2e1932, 0x0c21744e, 0x1a425c62, 0x1151a692
]

theorem dir_A_29_12_12_v3 : checkValidList 29 12 dir_A_29_12_12_c3 = true := rfl
theorem dir_A_29_12_12_p3 : checkPairs 12 dir_A_29_12_12_c3 = true := rfl
theorem dir_A_29_12_12_ok3 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_c3 :=
  direct_chunk_sound 29 12 12 (by decide) (by decide) dir_A_29_12_12_c3 dir_A_29_12_12_v3 dir_A_29_12_12_p3

def dir_A_29_12_12_c4 : List Nat :=
[
  0x1e0017ac
]

theorem dir_A_29_12_12_v4 : checkValidList 29 12 dir_A_29_12_12_c4 = true := rfl
theorem dir_A_29_12_12_p4 : checkPairs 12 dir_A_29_12_12_c4 = true := rfl
theorem dir_A_29_12_12_ok4 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_c4 :=
  direct_chunk_sound 29 12 12 (by decide) (by decide) dir_A_29_12_12_c4 dir_A_29_12_12_v4 dir_A_29_12_12_p4

theorem dir_A_29_12_12_x_0_1 : checkCross 12 dir_A_29_12_12_c1 dir_A_29_12_12_c0 = true := rfl
theorem dir_A_29_12_12_x_0_2 : checkCross 12 dir_A_29_12_12_c2 dir_A_29_12_12_c0 = true := rfl
theorem dir_A_29_12_12_x_0_3 : checkCross 12 dir_A_29_12_12_c3 dir_A_29_12_12_c0 = true := rfl
theorem dir_A_29_12_12_x_0_4 : checkCross 12 dir_A_29_12_12_c4 dir_A_29_12_12_c0 = true := rfl
theorem dir_A_29_12_12_x_1_2 : checkCross 12 dir_A_29_12_12_c2 dir_A_29_12_12_c1 = true := rfl
theorem dir_A_29_12_12_x_1_3 : checkCross 12 dir_A_29_12_12_c3 dir_A_29_12_12_c1 = true := rfl
theorem dir_A_29_12_12_x_1_4 : checkCross 12 dir_A_29_12_12_c4 dir_A_29_12_12_c1 = true := rfl
theorem dir_A_29_12_12_x_2_3 : checkCross 12 dir_A_29_12_12_c3 dir_A_29_12_12_c2 = true := rfl
theorem dir_A_29_12_12_x_2_4 : checkCross 12 dir_A_29_12_12_c4 dir_A_29_12_12_c2 = true := rfl
theorem dir_A_29_12_12_x_3_4 : checkCross 12 dir_A_29_12_12_c4 dir_A_29_12_12_c3 = true := rfl

def dir_A_29_12_12_s4 : List Nat := dir_A_29_12_12_c4
theorem dir_A_29_12_12_sok4 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_s4 := dir_A_29_12_12_ok4
def dir_A_29_12_12_s3 : List Nat := dir_A_29_12_12_c3 ++ dir_A_29_12_12_s4
theorem dir_A_29_12_12_xs_3 : ∀ x ∈ dir_A_29_12_12_c3, ∀ y ∈ dir_A_29_12_12_s4, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c4 (fun u hu => (dir_A_29_12_12_ok4.1 u hu).1) dir_A_29_12_12_c3 (fun u hu => (dir_A_29_12_12_ok3.1 u hu).1) dir_A_29_12_12_x_3_4 x hx y hy
theorem dir_A_29_12_12_sok3 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_s3 :=
  code_append_sound 29 12 12 dir_A_29_12_12_c3 dir_A_29_12_12_s4 dir_A_29_12_12_ok3 dir_A_29_12_12_sok4 dir_A_29_12_12_xs_3

def dir_A_29_12_12_s2 : List Nat := dir_A_29_12_12_c2 ++ dir_A_29_12_12_s3
theorem dir_A_29_12_12_xs_2 : ∀ x ∈ dir_A_29_12_12_c2, ∀ y ∈ dir_A_29_12_12_s3, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c3 (fun u hu => (dir_A_29_12_12_ok3.1 u hu).1) dir_A_29_12_12_c2 (fun u hu => (dir_A_29_12_12_ok2.1 u hu).1) dir_A_29_12_12_x_2_3 x hx y h3
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c4 (fun u hu => (dir_A_29_12_12_ok4.1 u hu).1) dir_A_29_12_12_c2 (fun u hu => (dir_A_29_12_12_ok2.1 u hu).1) dir_A_29_12_12_x_2_4 x hx y hrest3
theorem dir_A_29_12_12_sok2 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_s2 :=
  code_append_sound 29 12 12 dir_A_29_12_12_c2 dir_A_29_12_12_s3 dir_A_29_12_12_ok2 dir_A_29_12_12_sok3 dir_A_29_12_12_xs_2

def dir_A_29_12_12_s1 : List Nat := dir_A_29_12_12_c1 ++ dir_A_29_12_12_s2
theorem dir_A_29_12_12_xs_1 : ∀ x ∈ dir_A_29_12_12_c1, ∀ y ∈ dir_A_29_12_12_s2, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h2 | hrest2
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c2 (fun u hu => (dir_A_29_12_12_ok2.1 u hu).1) dir_A_29_12_12_c1 (fun u hu => (dir_A_29_12_12_ok1.1 u hu).1) dir_A_29_12_12_x_1_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c3 (fun u hu => (dir_A_29_12_12_ok3.1 u hu).1) dir_A_29_12_12_c1 (fun u hu => (dir_A_29_12_12_ok1.1 u hu).1) dir_A_29_12_12_x_1_3 x hx y h3
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c4 (fun u hu => (dir_A_29_12_12_ok4.1 u hu).1) dir_A_29_12_12_c1 (fun u hu => (dir_A_29_12_12_ok1.1 u hu).1) dir_A_29_12_12_x_1_4 x hx y hrest3
theorem dir_A_29_12_12_sok1 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_s1 :=
  code_append_sound 29 12 12 dir_A_29_12_12_c1 dir_A_29_12_12_s2 dir_A_29_12_12_ok1 dir_A_29_12_12_sok2 dir_A_29_12_12_xs_1

def dir_A_29_12_12_s0 : List Nat := dir_A_29_12_12_c0 ++ dir_A_29_12_12_s1
theorem dir_A_29_12_12_xs_0 : ∀ x ∈ dir_A_29_12_12_c0, ∀ y ∈ dir_A_29_12_12_s1, x ≠ y ∧ 12 ≤ hammingDistN 29 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c1 (fun u hu => (dir_A_29_12_12_ok1.1 u hu).1) dir_A_29_12_12_c0 (fun u hu => (dir_A_29_12_12_ok0.1 u hu).1) dir_A_29_12_12_x_0_1 x hx y h1
  rcases List.mem_append.mp hrest1 with h2 | hrest2
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c2 (fun u hu => (dir_A_29_12_12_ok2.1 u hu).1) dir_A_29_12_12_c0 (fun u hu => (dir_A_29_12_12_ok0.1 u hu).1) dir_A_29_12_12_x_0_2 x hx y h2
  rcases List.mem_append.mp hrest2 with h3 | hrest3
  · exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c3 (fun u hu => (dir_A_29_12_12_ok3.1 u hu).1) dir_A_29_12_12_c0 (fun u hu => (dir_A_29_12_12_ok0.1 u hu).1) dir_A_29_12_12_x_0_3 x hx y h3
  exact checkCross_sound 29 12 (by decide) (by decide) dir_A_29_12_12_c4 (fun u hu => (dir_A_29_12_12_ok4.1 u hu).1) dir_A_29_12_12_c0 (fun u hu => (dir_A_29_12_12_ok0.1 u hu).1) dir_A_29_12_12_x_0_4 x hx y hrest3
theorem dir_A_29_12_12_sok0 : IsConstantWeightCode 29 12 12 dir_A_29_12_12_s0 :=
  code_append_sound 29 12 12 dir_A_29_12_12_c0 dir_A_29_12_12_s1 dir_A_29_12_12_ok0 dir_A_29_12_12_sok1 dir_A_29_12_12_xs_0

def code_A_29_12_12 : List Nat := dir_A_29_12_12_s0

theorem world_record_A_29_12_12 :
    ∃ C : List Nat, IsConstantWeightCode 29 12 12 C ∧ C.length = 129 ∧ 129 > 121 := by
  refine ⟨code_A_29_12_12, dir_A_29_12_12_sok0, rfl, by decide⟩


-- ============================================================
-- Record: A(28, 12, 11) >= 71 (beats 65, Brouwer=65)
-- ============================================================

def dir_A_28_12_11_c0 : List Nat :=
[
  0x1518743, 0x2739190, 0xc63025a, 0x98c4a1a, 0x4df0b00, 0x80293cd, 0x2a6c072, 0x184d6a1,
  0x1662913, 0x841b634, 0x3474524, 0x0b9128b, 0x4c0b0d3, 0x35c920c, 0xc54ac0a, 0x428bb18,
  0x9756280, 0xce45510, 0x7e2a600, 0x507b884, 0x6051317, 0x61a258c, 0x2443fc0, 0x0c489bc,
  0x2ca7814, 0x14a506b, 0x30460dd, 0x901e929, 0x73c4403, 0x1dc2470, 0x92d9051, 0x8761864
]

theorem dir_A_28_12_11_v0 : checkValidList 28 11 dir_A_28_12_11_c0 = true := rfl
theorem dir_A_28_12_11_p0 : checkPairs 12 dir_A_28_12_11_c0 = true := rfl
theorem dir_A_28_12_11_ok0 : IsConstantWeightCode 28 12 11 dir_A_28_12_11_c0 :=
  direct_chunk_sound 28 12 11 (by decide) (by decide) dir_A_28_12_11_c0 dir_A_28_12_11_v0 dir_A_28_12_11_p0

def dir_A_28_12_11_c1 : List Nat :=
[
  0x43486d4, 0x6506266, 0xa1451aa, 0xa3828d2, 0x112a2ba, 0x230b469, 0x00a0f76, 0x22b6341,
  0x1250cea, 0x8a34986, 0x7498832, 0x942ccd0, 0x26846b8, 0xa60da03, 0x1097592, 0x03da126,
  0xb20851e, 0xad02319, 0x8974449, 0x32819a5, 0x026760e, 0xf023170, 0xc2027a3, 0xd4c01c6,
  0x06b8c0d, 0xa0f8682, 0x1e1314c, 0xc095ae0, 0x2d20ca3, 0xf411489, 0x011d85e, 0x47049c9
]

theorem dir_A_28_12_11_v1 : checkValidList 28 11 dir_A_28_12_11_c1 = true := rfl
theorem dir_A_28_12_11_p1 : checkPairs 12 dir_A_28_12_11_c1 = true := rfl
theorem dir_A_28_12_11_ok1 : IsConstantWeightCode 28 12 11 dir_A_28_12_11_c1 :=
  direct_chunk_sound 28 12 11 (by decide) (by decide) dir_A_28_12_11_c1 dir_A_28_12_11_v1 dir_A_28_12_11_p1

def dir_A_28_12_11_c2 : List Nat :=
[
  0xb9180e4, 0x4336c30, 0xc8c302d, 0x483952a, 0x91a3e01, 0xe888d41, 0x592c115
]

theorem dir_A_28_12_11_v2 : checkValidList 28 11 dir_A_28_12_11_c2 = true := rfl
theorem dir_A_28_12_11_p2 : checkPairs 12 dir_A_28_12_11_c2 = true := rfl
theorem dir_A_28_12_11_ok2 : IsConstantWeightCode 28 12 11 dir_A_28_12_11_c2 :=
  direct_chunk_sound 28 12 11 (by decide) (by decide) dir_A_28_12_11_c2 dir_A_28_12_11_v2 dir_A_28_12_11_p2

theorem dir_A_28_12_11_x_0_1 : checkCross 12 dir_A_28_12_11_c1 dir_A_28_12_11_c0 = true := rfl
theorem dir_A_28_12_11_x_0_2 : checkCross 12 dir_A_28_12_11_c2 dir_A_28_12_11_c0 = true := rfl
theorem dir_A_28_12_11_x_1_2 : checkCross 12 dir_A_28_12_11_c2 dir_A_28_12_11_c1 = true := rfl

def dir_A_28_12_11_s2 : List Nat := dir_A_28_12_11_c2
theorem dir_A_28_12_11_sok2 : IsConstantWeightCode 28 12 11 dir_A_28_12_11_s2 := dir_A_28_12_11_ok2
def dir_A_28_12_11_s1 : List Nat := dir_A_28_12_11_c1 ++ dir_A_28_12_11_s2
theorem dir_A_28_12_11_xs_1 : ∀ x ∈ dir_A_28_12_11_c1, ∀ y ∈ dir_A_28_12_11_s2, x ≠ y ∧ 12 ≤ hammingDistN 28 x y := by
  intro x hx y hy
  exact checkCross_sound 28 12 (by decide) (by decide) dir_A_28_12_11_c2 (fun u hu => (dir_A_28_12_11_ok2.1 u hu).1) dir_A_28_12_11_c1 (fun u hu => (dir_A_28_12_11_ok1.1 u hu).1) dir_A_28_12_11_x_1_2 x hx y hy
theorem dir_A_28_12_11_sok1 : IsConstantWeightCode 28 12 11 dir_A_28_12_11_s1 :=
  code_append_sound 28 12 11 dir_A_28_12_11_c1 dir_A_28_12_11_s2 dir_A_28_12_11_ok1 dir_A_28_12_11_sok2 dir_A_28_12_11_xs_1

def dir_A_28_12_11_s0 : List Nat := dir_A_28_12_11_c0 ++ dir_A_28_12_11_s1
theorem dir_A_28_12_11_xs_0 : ∀ x ∈ dir_A_28_12_11_c0, ∀ y ∈ dir_A_28_12_11_s1, x ≠ y ∧ 12 ≤ hammingDistN 28 x y := by
  intro x hx y hy
  rcases List.mem_append.mp hy with h1 | hrest1
  · exact checkCross_sound 28 12 (by decide) (by decide) dir_A_28_12_11_c1 (fun u hu => (dir_A_28_12_11_ok1.1 u hu).1) dir_A_28_12_11_c0 (fun u hu => (dir_A_28_12_11_ok0.1 u hu).1) dir_A_28_12_11_x_0_1 x hx y h1
  exact checkCross_sound 28 12 (by decide) (by decide) dir_A_28_12_11_c2 (fun u hu => (dir_A_28_12_11_ok2.1 u hu).1) dir_A_28_12_11_c0 (fun u hu => (dir_A_28_12_11_ok0.1 u hu).1) dir_A_28_12_11_x_0_2 x hx y hrest1
theorem dir_A_28_12_11_sok0 : IsConstantWeightCode 28 12 11 dir_A_28_12_11_s0 :=
  code_append_sound 28 12 11 dir_A_28_12_11_c0 dir_A_28_12_11_s1 dir_A_28_12_11_ok0 dir_A_28_12_11_sok1 dir_A_28_12_11_xs_0

def code_A_28_12_11 : List Nat := dir_A_28_12_11_s0

theorem world_record_A_28_12_11 :
    ∃ C : List Nat, IsConstantWeightCode 28 12 11 C ∧ C.length = 71 ∧ 71 > 65 := by
  refine ⟨code_A_28_12_11, dir_A_28_12_11_sok0, rfl, by decide⟩


-- ============================================================
-- Record: A(27, 12, 11) >= 58 (beats 54, Brouwer=54)
-- ============================================================

def dir_A_27_12_11_c0 : List Nat :=
[
  0x011a7aa, 0x658c914, 0x222e847, 0x23420f9, 0x21f2b40, 0x2d2b828, 0x007d91a, 0x51b9121,
  0x18728a3, 0x2a05a9c, 0x2b60626, 0x526e428, 0x4a9aa24, 0x0b83cc2, 0x1ec2918, 0x1210c7e,
  0x0e141cb, 0x08a627a, 0x1889716, 0x5142e94, 0x41271cc, 0x580c0f5, 0x02cd2a3, 0x2c4e492,
  0x145b270, 0x30ba09c, 0x1917419, 0x4bf4090, 0x03a8e19, 0x2465649, 0x4648f42, 0x05e3017
]

theorem dir_A_27_12_11_v0 : checkValidList 27 11 dir_A_27_12_11_c0 = true := rfl
theorem dir_A_27_12_11_p0 : checkPairs 12 dir_A_27_12_11_c0 = true := rfl
theorem dir_A_27_12_11_ok0 : IsConstantWeightCode 27 12 11 dir_A_27_12_11_c0 :=
  direct_chunk_sound 27 12 11 (by decide) (by decide) dir_A_27_12_11_c0 dir_A_27_12_11_v0 dir_A_27_12_11_p0

def dir_A_27_12_11_c1 : List Nat :=
[
  0x3c91845, 0x6259415, 0x07519a4, 0x3a691c0, 0x0636714, 0x6412a1b, 0x153ccc0, 0x4c21d91,
  0x70c48ca, 0x570909a, 0x4944b29, 0x40b06c7, 0x3203f21, 0x3794228, 0x20955f0, 0x0486cad,
  0x5f22241, 0x3124393, 0x0dc82cc, 0x5425a26, 0x691d242, 0x344812f, 0x4cd142a, 0x13c4545,
  0x688a549, 0x66a21a2
]

theorem dir_A_27_12_11_v1 : checkValidList 27 11 dir_A_27_12_11_c1 = true := rfl
theorem dir_A_27_12_11_p1 : checkPairs 12 dir_A_27_12_11_c1 = true := rfl
theorem dir_A_27_12_11_ok1 : IsConstantWeightCode 27 12 11 dir_A_27_12_11_c1 :=
  direct_chunk_sound 27 12 11 (by decide) (by decide) dir_A_27_12_11_c1 dir_A_27_12_11_v1 dir_A_27_12_11_p1

theorem dir_A_27_12_11_x_0_1 : checkCross 12 dir_A_27_12_11_c1 dir_A_27_12_11_c0 = true := rfl

def dir_A_27_12_11_s1 : List Nat := dir_A_27_12_11_c1
theorem dir_A_27_12_11_sok1 : IsConstantWeightCode 27 12 11 dir_A_27_12_11_s1 := dir_A_27_12_11_ok1
def dir_A_27_12_11_s0 : List Nat := dir_A_27_12_11_c0 ++ dir_A_27_12_11_s1
theorem dir_A_27_12_11_xs_0 : ∀ x ∈ dir_A_27_12_11_c0, ∀ y ∈ dir_A_27_12_11_s1, x ≠ y ∧ 12 ≤ hammingDistN 27 x y := by
  intro x hx y hy
  exact checkCross_sound 27 12 (by decide) (by decide) dir_A_27_12_11_c1 (fun u hu => (dir_A_27_12_11_ok1.1 u hu).1) dir_A_27_12_11_c0 (fun u hu => (dir_A_27_12_11_ok0.1 u hu).1) dir_A_27_12_11_x_0_1 x hx y hy
theorem dir_A_27_12_11_sok0 : IsConstantWeightCode 27 12 11 dir_A_27_12_11_s0 :=
  code_append_sound 27 12 11 dir_A_27_12_11_c0 dir_A_27_12_11_s1 dir_A_27_12_11_ok0 dir_A_27_12_11_sok1 dir_A_27_12_11_xs_0

def code_A_27_12_11 : List Nat := dir_A_27_12_11_s0

theorem world_record_A_27_12_11 :
    ∃ C : List Nat, IsConstantWeightCode 27 12 11 C ∧ C.length = 58 ∧ 58 > 54 := by
  refine ⟨code_A_27_12_11, dir_A_27_12_11_sok0, rfl, by decide⟩


-- ============================================================
-- Broken-Model Negative Controls (5 Independent Failure Modes)
-- ============================================================

theorem neg_ctrl_duplicate_word :
    ¬ IsConstantWeightCode 32 12 15 [0xff461112, 0xff461112] := by
  intro ⟨_, hpw⟩
  have hne : (0xff461112 : Nat) ≠ 0xff461112 :=
    ((List.pairwise_cons.mp hpw).1 0xff461112 (List.mem_cons_self ..)).1
  exact hne rfl

theorem neg_ctrl_wrong_weight :
    ¬ IsConstantWeightCode 32 12 15 [0xff461113] := by
  intro ⟨hv, _⟩
  have hw := (hv 0xff461113 (List.mem_cons_self ..)).2
  have hbad : weightN 32 0xff461113 = 16 := by
    rw [weightN_eq_popcount32_of_lt 32 0xff461113 (by decide) (by decide)]
    rfl
  omega

theorem neg_ctrl_distance_violation :
    ¬ IsConstantWeightCode 32 12 15 [0xff461112, 0xff461111] := by
  intro ⟨_, hpw⟩
  have hd : 12 ≤ hammingDistN 32 0xff461112 0xff461111 :=
    ((List.pairwise_cons.mp hpw).1 0xff461111 (List.mem_cons_self ..)).2
  have h2 : hammingDistN 32 0xff461112 0xff461111 = 2 := by
    unfold hammingDistN
    rw [weightN_eq_popcount32_of_lt 32 (0xff461112 ^^^ 0xff461111) (by decide) (by decide)]
    rfl
  omega

theorem neg_ctrl_out_of_range_bit :
    ¬ IsConstantWeightCode 32 12 15 [0x1ff461112] := by
  intro ⟨hv, _⟩
  have hlt := (hv 0x1ff461112 (List.mem_cons_self ..)).1
  have hge : 2 ^ 32 ≤ 0x1ff461112 := by decide
  omega

theorem neg_ctrl_corrupted_champion_word :
    ¬ IsConstantWeightCode 32 12 15 (0xff461113 :: code_A_32_12_15) := by
  intro ⟨hv, _⟩
  have hw := (hv 0xff461113 (List.mem_cons_self ..)).2
  have hbad : weightN 32 0xff461113 = 16 := by
    rw [weightN_eq_popcount32_of_lt 32 0xff461113 (by decide) (by decide)]
    rfl
  omega

end BrouwerCwcD12Wave2

#print axioms BrouwerCwcD12Wave2.hammingDist_add_two_overlap
#print axioms BrouwerCwcD12Wave2.xor_coset_isometry
#print axioms BrouwerCwcD12Wave2.bch32_min_weight
#print axioms BrouwerCwcD12Wave2.bch_extension_sound
#print axioms BrouwerCwcD12Wave2.direct_chunk_sound

#print axioms BrouwerCwcD12Wave2.world_record_A_32_12_15

#print axioms BrouwerCwcD12Wave2.world_record_A_32_12_13

#print axioms BrouwerCwcD12Wave2.world_record_A_30_12_15

#print axioms BrouwerCwcD12Wave2.world_record_A_30_12_14

#print axioms BrouwerCwcD12Wave2.world_record_A_32_12_11

#print axioms BrouwerCwcD12Wave2.world_record_A_29_12_14

#print axioms BrouwerCwcD12Wave2.world_record_A_29_12_13

#print axioms BrouwerCwcD12Wave2.world_record_A_29_12_12

#print axioms BrouwerCwcD12Wave2.world_record_A_28_12_11

#print axioms BrouwerCwcD12Wave2.world_record_A_27_12_11

#print axioms BrouwerCwcD12Wave2.neg_ctrl_duplicate_word

#print axioms BrouwerCwcD12Wave2.neg_ctrl_wrong_weight

#print axioms BrouwerCwcD12Wave2.neg_ctrl_distance_violation

#print axioms BrouwerCwcD12Wave2.neg_ctrl_out_of_range_bit

#print axioms BrouwerCwcD12Wave2.neg_ctrl_corrupted_champion_word
