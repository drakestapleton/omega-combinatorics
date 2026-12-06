/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
proofs/BrouwerCwcMultiDBase.lean

Zero-Mathlib, 100% kernel-reduced Lean 4.36.0 core library for multi-distance
Brouwer constant-weight code world records (d = 8, 10):
  * Canonical bitwise semantics: weightN, hammingDistN, overlapN, IsConstantWeightCode
  * Verified pop32Fast soundness into weightN (0 sorry, 0 native_decide)
  * Extended binary Golay [24, 12, 8] linearity + triangle (d>=4, d>=5, d>=7)
    + Steiner S(5,8,24) octad-ball (d>=6) reduction theorems
  * Sound chunked pairwise & cross verifiers + list-append composition
-/

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option linter.unusedVariables false

namespace BrouwerCwcMultiD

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

def IsConstantWeightCode (n d w : Nat) (C : List Nat) : Prop :=
  (∀ x ∈ C, x < 2 ^ n ∧ weightN n x = w) ∧
  C.Pairwise (fun x y => x ≠ y ∧ d ≤ hammingDistN n x y)

theorem xor_eq_zero_imp (a b : Nat) (h : a ^^^ b = 0) : a = b := by
  have h1 : a ^^^ (a ^^^ b) = a ^^^ 0 := congrArg (a ^^^ ·) h
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor, Nat.xor_zero] at h1
  exact h1.symm

theorem xor_lt_4096 (a b : Nat) (ha : a < 4096) (hb : b < 4096) : a ^^^ b < 4096 :=
  Nat.xor_lt_two_pow (n := 12) ha hb

theorem weightN_zero (n : Nat) : weightN n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ k ih => simp [weightN, bitVal, ih]

theorem hammingDistN_self (n x : Nat) : hammingDistN n x x = 0 := by
  unfold hammingDistN; rw [Nat.xor_self]; exact weightN_zero n

theorem hammingDistN_comm (n x y : Nat) : hammingDistN n x y = hammingDistN n y x := by
  unfold hammingDistN; rw [Nat.xor_comm]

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

theorem weightN_xor_triangle (n x y : Nat) :
    weightN n (x ^^^ y) ≤ weightN n x + weightN n y := by
  have h := hammingDist_add_two_overlap n x y
  unfold hammingDistN at h
  omega

theorem weightN_xor_ge_sub (n x y : Nat) :
    weightN n y ≤ weightN n x + weightN n (x ^^^ y) := by
  have h := weightN_xor_triangle n x (x ^^^ y)
  have hx : x ^^^ (x ^^^ y) = y := by
    rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
  rw [hx] at h; exact h

theorem weightN_lt_pow2_of_eq (n x y : Nat)
    (h : ∀ i, i < n → x.testBit i = y.testBit i) :
    weightN n x = weightN n y := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [weightN, bitVal]
    rw [ih (fun i hi => h i (Nat.lt_succ_of_lt hi)), h k (Nat.lt_succ_self k)]

theorem weightN_shift_add (a b x : Nat) :
    weightN (a + b) x = weightN a x + weightN b (x >>> a) := by
  induction b with
  | zero => simp [weightN]
  | succ k ih =>
    rw [← Nat.add_assoc, weightN, ih, weightN]
    have hbit : bitVal x (a + k) = bitVal (x >>> a) k := by
      unfold bitVal; rw [Nat.testBit_shiftRight]
    rw [hbit]; omega

theorem weightN_and_mask_pow (m x : Nat) :
    weightN m (x &&& (2 ^ m - 1)) = weightN m x := by
  apply weightN_lt_pow2_of_eq
  intro i hi
  rw [Nat.testBit_and, Nat.testBit_two_pow_sub_one]; simp [hi]

theorem weightN_28_split (x : Nat) :
    weightN 28 x = weightN 24 (x &&& 0xFFFFFF) + weightN 4 (x >>> 24) := by
  have h1 : weightN 28 x = weightN 24 x + weightN 4 (x >>> 24) := weightN_shift_add 24 4 x
  have hm : (0xFFFFFF : Nat) = 2 ^ 24 - 1 := rfl
  rw [hm, weightN_and_mask_pow]; exact h1

theorem hammingDist28_split (x y : Nat) :
    hammingDistN 28 x y =
      hammingDistN 24 (x &&& 0xFFFFFF) (y &&& 0xFFFFFF) +
      hammingDistN 4 (x >>> 24) (y >>> 24) := by
  unfold hammingDistN
  rw [weightN_28_split (x ^^^ y)]
  have h1 : (x ^^^ y) &&& 0xFFFFFF = (x &&& 0xFFFFFF) ^^^ (y &&& 0xFFFFFF) := by
    apply Nat.eq_of_testBit_eq; intro i
    rw [Nat.testBit_and, Nat.testBit_xor, Nat.testBit_xor, Nat.testBit_and, Nat.testBit_and]
    cases x.testBit i <;> cases y.testBit i <;> cases (0xFFFFFF : Nat).testBit i <;> rfl
  have h2 : (x ^^^ y) >>> 24 = (x >>> 24) ^^^ (y >>> 24) := by
    apply Nat.eq_of_testBit_eq; intro i; simp [Nat.testBit_shiftRight, Nat.testBit_xor]
  rw [h1, h2]

-- 27-bit split: low 3 bits (x &&& 7) + high 24 bits (x >>> 3)
theorem weightN_27_split (x : Nat) :
    weightN 27 x = weightN 3 (x &&& 7) + weightN 24 (x >>> 3) := by
  have h1 : weightN 27 x = weightN 3 x + weightN 24 (x >>> 3) := weightN_shift_add 3 24 x
  have hm : (7 : Nat) = 2 ^ 3 - 1 := rfl
  rw [hm, weightN_and_mask_pow]; exact h1

theorem hammingDist27_split (x y : Nat) :
    hammingDistN 27 x y =
      hammingDistN 3 (x &&& 7) (y &&& 7) +
      hammingDistN 24 (x >>> 3) (y >>> 3) := by
  unfold hammingDistN
  rw [weightN_27_split (x ^^^ y)]
  have h1 : (x ^^^ y) &&& 7 = (x &&& 7) ^^^ (y &&& 7) := by
    apply Nat.eq_of_testBit_eq; intro i
    rw [Nat.testBit_and, Nat.testBit_xor, Nat.testBit_xor, Nat.testBit_and, Nat.testBit_and]
    cases x.testBit i <;> cases y.testBit i <;> cases (7 : Nat).testBit i <;> rfl
  have h2 : (x ^^^ y) >>> 3 = (x >>> 3) ^^^ (y >>> 3) := by
    apply Nat.eq_of_testBit_eq; intro i; simp [Nat.testBit_shiftRight, Nat.testBit_xor]
  rw [h1, h2]

theorem pack28_low (p s : Nat) (hs : s < 2 ^ 24) : (((p <<< 24) ||| s) &&& 0xFFFFFF) = s := by
  apply Nat.eq_of_testBit_eq; intro i
  rw [Nat.testBit_and, Nat.testBit_or, Nat.testBit_shiftLeft]
  by_cases hi : i < 24
  · have hge : ¬ (24 ≤ i) := by omega
    have hm : (0xFFFFFF : Nat).testBit i = true := by
      have : (0xFFFFFF : Nat) = 2 ^ 24 - 1 := rfl
      rw [this, Nat.testBit_two_pow_sub_one]; simp [hi]
    simp [hge, hm]
  · have hm : (0xFFFFFF : Nat).testBit i = false := by
      have : (0xFFFFFF : Nat) = 2 ^ 24 - 1 := rfl
      rw [this, Nat.testBit_two_pow_sub_one]; simp [hi]
    have hs0 : s.testBit i = false :=
      Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hs (Nat.pow_le_pow_right (by decide) (by omega)))
    simp [hm, hs0]

theorem pack28_high (p s : Nat) (hs : s < 2 ^ 24) : (((p <<< 24) ||| s) >>> 24) = p := by
  apply Nat.eq_of_testBit_eq; intro i
  rw [Nat.testBit_shiftRight, Nat.testBit_or, Nat.testBit_shiftLeft]
  have hs0 : s.testBit (24 + i) = false :=
    Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hs (Nat.pow_le_pow_right (by decide) (by omega)))
  have hsub : 24 + i - 24 = i := by omega
  simp [hs0, hsub]

theorem pack28_lt (p s : Nat) (hp : p < 16) (hs : s < 2 ^ 24) : ((p <<< 24) ||| s) < 2 ^ 28 := by
  have h1 : (p <<< 24) < 2 ^ 28 := by
    rw [Nat.shiftLeft_eq]
    have h28 : 2 ^ 28 = 16 * 2 ^ 24 := by decide
    have hmul : p * 2 ^ 24 < 16 * 2 ^ 24 := Nat.mul_lt_mul_of_pos_right hp (by decide)
    omega
  exact Nat.or_lt_two_pow h1 (Nat.lt_trans hs (by decide))

theorem shift3_low (s : Nat) : ((s <<< 3) &&& 7) = 0 := by
  apply Nat.eq_of_testBit_eq; intro i
  rw [Nat.testBit_and, Nat.testBit_shiftLeft, Nat.zero_testBit]
  by_cases hi : i < 3
  · have hge : ¬ (3 ≤ i) := by omega
    simp [hge]
  · have hm : (7 : Nat).testBit i = false := by
      have : (7 : Nat) = 2 ^ 3 - 1 := rfl
      rw [this, Nat.testBit_two_pow_sub_one]; simp [hi]
    simp [hm]

theorem shift3_high (s : Nat) : ((s <<< 3) >>> 3) = s := by
  apply Nat.eq_of_testBit_eq; intro i
  rw [Nat.testBit_shiftRight, Nat.testBit_shiftLeft]
  have hsub : 3 + i - 3 = i := by omega
  simp [hsub]

theorem shift3_lt (s : Nat) (hs : s < 2 ^ 24) : (s <<< 3) < 2 ^ 27 := by
  rw [Nat.shiftLeft_eq]
  have h27 : 2 ^ 27 = 2 ^ 24 * 2 ^ 3 := by decide
  have hmul : s * 2 ^ 3 < 2 ^ 24 * 2 ^ 3 := Nat.mul_lt_mul_of_pos_right hs (by decide)
  omega

theorem bitVal_and_le (x y i : Nat) : bitVal (x &&& y) i ≤ bitVal x i := by
  unfold bitVal; rw [Nat.testBit_and]; cases x.testBit i <;> cases y.testBit i <;> decide

theorem weightN_and_le (n x y : Nat) : weightN n (x &&& y) ≤ weightN n x := by
  induction n with
  | zero => simp [weightN]
  | succ k ih => simp only [weightN]; have hb := bitVal_and_le x y k; omega

theorem weightN_and_eq_iff (n e h : Nat) (he : e < 2 ^ n) :
    weightN n (e &&& h) = weightN n e → (e &&& h) = e := by
  intro heq
  apply Nat.eq_of_testBit_eq; intro i
  by_cases hi : i < n
  · have hbit_eq : ∀ m, m ≤ n → weightN m (e &&& h) = weightN m e →
        ∀ j < m, (e &&& h).testBit j = e.testBit j := by
      intro m
      induction m with
      | zero => intro _ _ j hj; omega
      | succ k ih =>
        intro hk hwm j hj
        simp only [weightN] at hwm
        have h1 := weightN_and_le k e h
        have h2 := bitVal_and_le e h k
        have hwk : weightN k (e &&& h) = weightN k e := by omega
        have hbk : bitVal (e &&& h) k = bitVal e k := by omega
        by_cases hjk : j = k
        · subst hjk; unfold bitVal at hbk
          cases ha : (e &&& h).testBit j <;> cases hb : e.testBit j <;> simp [ha, hb] at hbk <;> rfl
        · exact ih (by omega) hwk j (by omega)
    exact hbit_eq n (Nat.le_refl n) heq i hi
  · have hge : n ≤ i := by omega
    have hlt1 : e < 2 ^ i := Nat.lt_of_lt_of_le he (Nat.pow_le_pow_right (by decide) hge)
    have hlt2 : (e &&& h) < 2 ^ i := Nat.lt_of_le_of_lt Nat.and_le_left hlt1
    rw [Nat.testBit_lt_two_pow hlt2, Nat.testBit_lt_two_pow hlt1]

-- ============================================================
-- 2. Verified Popcount32 & Soundness into weightN
-- ============================================================

def pop8 (b : Nat) : Nat :=
  let b := b &&& 0xFF
  let b := (b &&& 0x55) + ((b >>> 1) &&& 0x55)
  let b := (b &&& 0x33) + ((b >>> 2) &&& 0x33)
  (b + (b >>> 4)) &&& 0x0F

def pop32Fast (x : Nat) : Nat :=
  pop8 (x &&& 0xFF) +
  pop8 ((x >>> 8) &&& 0xFF) +
  pop8 ((x >>> 16) &&& 0xFF) +
  pop8 ((x >>> 24) &&& 0xFF)

def checkPop8 : Nat → Bool
  | 0 => true
  | k + 1 => if pop8 k == weightN 8 k then checkPop8 k else false

theorem checkPop8_ok : checkPop8 256 = true := rfl

theorem checkPop8_sound (m : Nat) (h : checkPop8 m = true) :
    ∀ b < m, pop8 b = weightN 8 b := by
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

theorem pop8_eq_weightN8 (b : Nat) (hb : b < 256) : pop8 b = weightN 8 b :=
  checkPop8_sound 256 checkPop8_ok b hb

theorem and_0xFF_lt_256 (x : Nat) : (x &&& 0xFF) < 256 := by
  have : (256 : Nat) = 2 ^ 8 := rfl
  rw [this]; exact Nat.and_lt_two_pow x (by decide : 0xFF < 2 ^ 8)

theorem pop32Fast_eq_weightN32 (x : Nat) : pop32Fast x = weightN 32 x := by
  unfold pop32Fast
  rw [pop8_eq_weightN8 _ (and_0xFF_lt_256 _),
      pop8_eq_weightN8 _ (and_0xFF_lt_256 _),
      pop8_eq_weightN8 _ (and_0xFF_lt_256 _),
      pop8_eq_weightN8 _ (and_0xFF_lt_256 _)]
  have hm : (0xFF : Nat) = 2 ^ 8 - 1 := rfl
  rw [hm, weightN_and_mask_pow, weightN_and_mask_pow, weightN_and_mask_pow, weightN_and_mask_pow]
  have h1 : weightN 32 x = weightN 24 x + weightN 8 (x >>> 24) := weightN_shift_add 24 8 x
  have h2 : weightN 24 x = weightN 16 x + weightN 8 (x >>> 16) := weightN_shift_add 16 8 x
  have h3 : weightN 16 x = weightN 8 x + weightN 8 (x >>> 8) := weightN_shift_add 8 8 x
  omega

theorem weightN_eq_pop32Fast_of_lt (n x : Nat) (hn : n ≤ 32) (hx : x < 2 ^ n) :
    weightN n x = pop32Fast x := by
  rw [pop32Fast_eq_weightN32]
  have hsub : 32 = n + (32 - n) := by omega
  rw [hsub, weightN_shift_add]
  have hz : x >>> n = 0 := by rw [Nat.shiftRight_eq_div_pow]; exact Nat.div_eq_of_lt hx
  rw [hz, weightN_zero]; omega

-- ============================================================
-- 3. Linear [24, 12, 8] Golay & Steiner S(5,8,24) Bridges
-- ============================================================

def linComb : Nat → List Nat → Nat
  | _, [] => 0
  | m, v :: vs => (if m.testBit 0 then v else 0) ^^^ linComb (m >>> 1) vs

theorem xor_interleave (a b c d : Nat) :
    (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  rw [Nat.xor_assoc, ← Nat.xor_assoc b c d, Nat.xor_comm b c, Nat.xor_assoc c b d, ← Nat.xor_assoc]

theorem linComb_xor (B : List Nat) :
    ∀ a b, linComb a B ^^^ linComb b B = linComb (a ^^^ b) B := by
  induction B with
  | nil => intro a b; simp [linComb]
  | cons v vs ih =>
    intro a b; simp only [linComb]
    rw [xor_interleave, ih (a >>> 1) (b >>> 1)]
    have hshr : (a ^^^ b) >>> 1 = (a >>> 1) ^^^ (b >>> 1) := by
      apply Nat.eq_of_testBit_eq; intro i; simp [Nat.testBit_shiftRight, Nat.testBit_xor]
    rw [hshr]; congr 1; rw [Nat.testBit_xor]
    cases a.testBit 0 <;> cases b.testBit 0 <;> simp

theorem linComb_zero (B : List Nat) : linComb 0 B = 0 := by
  induction B with
  | nil => rfl
  | cons v vs ih => simp [linComb, ih]

theorem linComb_lt_pow24 (B : List Nat) (hB : ∀ v ∈ B, v < 2 ^ 24) :
    ∀ m, linComb m B < 2 ^ 24 := by
  induction B with
  | nil => intro m; simp [linComb]
  | cons v vs ih =>
    intro m; simp only [linComb]
    have hv : (if m.testBit 0 then v else 0) < 2 ^ 24 := by
      split; exact hB v (List.mem_cons_self ..); decide
    exact Nat.xor_lt_two_pow hv (ih (fun u hu => hB u (List.mem_cons_of_mem v hu)) (m >>> 1))

def maskGet (mask : List Nat) (m : Nat) : Bool :=
  (mask.getD (m >>> 6) 0).testBit (m &&& 63)

def checkGolayAll (B : List Nat) (octadMask : List Nat) : Nat → Bool
  | 0 => true
  | k + 1 =>
    let w := pop32Fast (linComb (k + 1) B)
    if (Nat.ble 8 w) && ((Nat.ble 12 w) || maskGet octadMask (k + 1)) then
      checkGolayAll B octadMask k
    else false

theorem checkGolayAll_sound (B : List Nat) (octadMask : List Nat)
    (hB : ∀ v ∈ B, v < 2 ^ 24) :
    ∀ M, checkGolayAll B octadMask M = true →
      ∀ m, 1 ≤ m → m ≤ M →
        8 ≤ weightN 24 (linComb m B) ∧
        (12 ≤ weightN 24 (linComb m B) ∨ maskGet octadMask m = true) := by
  intro M
  induction M with
  | zero => intro _ m h1 h2; omega
  | succ k ih =>
    intro h m h1 h2
    unfold checkGolayAll at h; dsimp only at h
    split at h
    · next hcond =>
      by_cases hmk : m = k + 1
      · subst hmk
        simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.ble_eq] at hcond
        have hweq := weightN_eq_pop32Fast_of_lt 24 _ (by decide) (linComb_lt_pow24 B hB (k + 1))
        rw [hweq]; exact ⟨hcond.1, hcond.2⟩
      · exact ih h m h1 (by omega)
    · cases h

theorem list_elem_true_mem (a : Nat) : ∀ L : List Nat, L.elem a = true → a ∈ L := by
  intro L
  induction L with
  | nil => simp [List.elem]
  | cons x xs ih =>
    simp only [List.elem]
    cases h : (a == x)
    · intro h2; exact List.mem_cons_of_mem x (ih h2)
    · intro _; have heq : a = x := beq_iff_eq.mp h; subst heq; exact List.mem_cons_self ..

def checkMaskCovWalk (mask : List Nat) : Nat → Nat → List Nat → Bool
  | 0, _, _ => true
  | rem + 1, k, L =>
    if maskGet mask k then
      match L with
      | h :: t => if h == k then checkMaskCovWalk mask rem (k + 1) t else false
      | [] => false
    else checkMaskCovWalk mask rem (k + 1) L

theorem checkMaskCovWalk_sound (mask : List Nat) :
    ∀ rem k L, checkMaskCovWalk mask rem k L = true →
      ∀ m, k ≤ m → m < k + rem → maskGet mask m = true → m ∈ L := by
  intro rem
  induction rem with
  | zero => intro k L _ m h1 h2; omega
  | succ r ih =>
    intro k L h m h1 h2 hget
    unfold checkMaskCovWalk at h
    by_cases hmk : m = k
    · subst hmk; rw [hget] at h; simp only [↓reduceIte] at h
      cases L with
      | nil => cases h
      | cons hd tl =>
        simp only at h
        split at h
        · next heq => have := beq_iff_eq.mp heq; subst this; exact List.mem_cons_self ..
        · cases h
    · split at h
      · cases L with
        | nil => cases h
        | cons hd tl =>
          simp only at h
          split at h
          · exact List.mem_cons_of_mem hd (ih (k + 1) tl h m (by omega) (by omega) hget)
          · cases h
      · exact ih (k + 1) L h m (by omega) (by omega) hget

def checkMaskCoveredByList (mask L : List Nat) (M : Nat) : Bool :=
  checkMaskCovWalk mask M 0 L

theorem checkMaskCoveredByList_sound (mask L : List Nat) (M : Nat)
    (h : checkMaskCoveredByList mask L M = true) :
    ∀ m < M, maskGet mask m = true → m ∈ L :=
  fun m hm hget => checkMaskCovWalk_sound mask M 0 L h m (Nat.zero_le m) (by omega) hget

-- Golay 28-bit tagged intra-code checker (for A(28,8,14))
def checkGolayTagged (B : List Nat) : List (Nat × Nat) → Bool
  | [] => true
  | [(p, m)] => (p < 16) && (m < 4096) && (pop32Fast ((p <<< 24) ||| linComb m B) == 14)
  | (p1, m1) :: (p2, m2) :: rest =>
    if (p1 < 16) && (m1 < 4096) && (pop32Fast ((p1 <<< 24) ||| linComb m1 B) == 14) && (m1 < m2) then
      checkGolayTagged B ((p2, m2) :: rest)
    else false

theorem checkGolayTagged_head_lt (B : List Nat) (p1 m1 : Nat) :
    ∀ rest, checkGolayTagged B ((p1, m1) :: rest) = true → ∀ pm ∈ rest, m1 < pm.2 := by
  intro rest
  induction rest generalizing p1 m1 with
  | nil => intro _ _ hm; cases hm
  | cons pm2 tl ih =>
    intro h; rcases pm2 with ⟨p2, m2⟩
    unfold checkGolayTagged at h
    split at h
    · next hcond =>
      simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hcond
      intro pm hpm
      rcases List.mem_cons.mp hpm with rfl | htl
      · exact hcond.2
      · exact Nat.lt_trans hcond.2 (ih p2 m2 h pm htl)
    · cases h

theorem checkGolayTagged_sound (B : List Nat) (hB : ∀ v ∈ B, v < 2 ^ 24)
    (hmin : ∀ m, 1 ≤ m → m < 4096 → 8 ≤ weightN 24 (linComb m B)) :
    ∀ L, checkGolayTagged B L = true →
      IsConstantWeightCode 28 8 14 (L.map (fun pm => (pm.1 <<< 24) ||| linComb pm.2 B)) := by
  intro L hchk
  constructor
  · intro x hx
    rcases List.mem_map.mp hx with ⟨⟨p, m⟩, hmem, rfl⟩
    induction L with
    | nil => cases hmem
    | cons hd tl ih =>
      rcases hd with ⟨p1, m1⟩
      rcases List.mem_cons.mp hmem with hEq | htl
      · cases hEq
        cases tl with
        | nil =>
          unfold checkGolayTagged at hchk
          simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hchk
          have hlt := pack28_lt p (linComb m B) hchk.1.1 (linComb_lt_pow24 B hB m)
          exact ⟨hlt, by rw [weightN_eq_pop32Fast_of_lt 28 _ (by decide) hlt]; exact hchk.2⟩
        | cons hd2 tl2 =>
          unfold checkGolayTagged at hchk
          split at hchk
          · next hc =>
            simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hc
            have hlt := pack28_lt p (linComb m B) hc.1.1.1 (linComb_lt_pow24 B hB m)
            exact ⟨hlt, by rw [weightN_eq_pop32Fast_of_lt 28 _ (by decide) hlt]; exact hc.1.2⟩
          · cases hchk
      · cases tl with
        | nil => cases htl
        | cons hd2 tl2 =>
          unfold checkGolayTagged at hchk
          split at hchk
          · exact ih hchk htl (List.mem_map_of_mem htl)
          · cases hchk
  · rw [List.pairwise_map]
    induction L with
    | nil => exact List.Pairwise.nil
    | cons hd tl ih =>
      rcases hd with ⟨p1, m1⟩
      cases tl with
      | nil => exact List.pairwise_singleton _ _
      | cons hd2 tl2 =>
        have hlt_all := checkGolayTagged_head_lt B p1 m1 (hd2 :: tl2) hchk
        unfold checkGolayTagged at hchk
        split at hchk
        · next hc =>
          simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hc
          refine List.pairwise_cons.mpr ⟨?_, ih hchk⟩
          intro pm2 hmem2
          have hm12 : m1 < pm2.2 := hlt_all pm2 hmem2
          have hm2_lt : pm2.2 < 4096 := by
            have hall : ∀ xs, checkGolayTagged B xs = true → ∀ q ∈ xs, q.2 < 4096 := by
              intro xs
              induction xs with
              | nil => intro _ _ hm; cases hm
              | cons q1 qtl qih =>
                intro hq q hqm
                rcases List.mem_cons.mp hqm with rfl | hqtl
                · cases qtl with
                  | nil =>
                    unfold checkGolayTagged at hq
                    simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hq; exact hq.1.2
                  | cons q2 qtl2 =>
                    unfold checkGolayTagged at hq; split at hq
                    · next hqc => simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hqc; exact hqc.1.1.2
                    · cases hq
                · cases qtl with
                  | nil => cases hqtl
                  | cons q2 qtl2 => unfold checkGolayTagged at hq; split at hq; exact qih hq q hqtl; cases hq
            exact hall (hd2 :: tl2) hchk pm2 hmem2
          have hne_m : m1 ≠ pm2.2 := Nat.ne_of_lt hm12
          have hxor_pos : 1 ≤ m1 ^^^ pm2.2 := Nat.pos_of_ne_zero (fun h0 => hne_m (xor_eq_zero_imp _ _ h0))
          have hxor_lt : m1 ^^^ pm2.2 < 4096 := xor_lt_4096 _ _ hc.1.1.2 hm2_lt
          have hdist24 : 8 ≤ hammingDistN 24 (linComb m1 B) (linComb pm2.2 B) := by
            unfold hammingDistN; rw [linComb_xor]; exact hmin (m1 ^^^ pm2.2) hxor_pos hxor_lt
          have hs1 := linComb_lt_pow24 B hB m1
          have hs2 := linComb_lt_pow24 B hB pm2.2
          have hdist28 : 8 ≤ hammingDistN 28 ((p1 <<< 24) ||| linComb m1 B) ((pm2.1 <<< 24) ||| linComb pm2.2 B) := by
            rw [hammingDist28_split, pack28_low p1 _ hs1, pack28_low pm2.1 _ hs2]; omega
          exact ⟨fun heq => by rw [heq, hammingDistN_self] at hdist28; omega, hdist28⟩
        · cases hchk

-- Golay 27-bit lo3=000 intra-code checker (for A(27,8,12))
def checkGolay27 (B : List Nat) : List Nat → Bool
  | [] => true
  | [m] => (m < 4096) && (pop32Fast (linComb m B <<< 3) == 12)
  | m1 :: m2 :: rest =>
    if (m1 < 4096) && (pop32Fast (linComb m1 B <<< 3) == 12) && (m1 < m2) then
      checkGolay27 B (m2 :: rest)
    else false

theorem checkGolay27_head_lt (B : List Nat) (m1 : Nat) :
    ∀ rest, checkGolay27 B (m1 :: rest) = true → ∀ m ∈ rest, m1 < m := by
  intro rest
  induction rest generalizing m1 with
  | nil => intro _ _ hm; cases hm
  | cons m2 tl ih =>
    intro h; unfold checkGolay27 at h
    split at h
    · next hc =>
      simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hc
      intro m hm
      rcases List.mem_cons.mp hm with rfl | htl
      · exact hc.2
      · exact Nat.lt_trans hc.2 (ih m2 h m htl)
    · cases h

theorem checkGolay27_sound (B : List Nat) (hB : ∀ v ∈ B, v < 2 ^ 24)
    (hmin : ∀ m, 1 ≤ m → m < 4096 → 8 ≤ weightN 24 (linComb m B)) :
    ∀ L, checkGolay27 B L = true →
      IsConstantWeightCode 27 8 12 (L.map (fun m => linComb m B <<< 3)) := by
  intro L hchk
  constructor
  · intro x hx
    rcases List.mem_map.mp hx with ⟨m, hmem, rfl⟩
    induction L with
    | nil => cases hmem
    | cons m1 tl ih =>
      rcases List.mem_cons.mp hmem with hEq | htl
      · cases hEq
        cases tl with
        | nil =>
          unfold checkGolay27 at hchk
          simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hchk
          have hlt := shift3_lt (linComb m B) (linComb_lt_pow24 B hB m)
          exact ⟨hlt, by rw [weightN_eq_pop32Fast_of_lt 27 _ (by decide) hlt]; exact hchk.2⟩
        | cons m2 tl2 =>
          unfold checkGolay27 at hchk
          split at hchk
          · next hc =>
            simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hc
            have hlt := shift3_lt (linComb m B) (linComb_lt_pow24 B hB m)
            exact ⟨hlt, by rw [weightN_eq_pop32Fast_of_lt 27 _ (by decide) hlt]; exact hc.1.2⟩
          · cases hchk
      · cases tl with
        | nil => cases htl
        | cons m2 tl2 =>
          unfold checkGolay27 at hchk; split at hchk
          · exact ih hchk htl (List.mem_map_of_mem htl)
          · cases hchk
  · rw [List.pairwise_map]
    induction L with
    | nil => exact List.Pairwise.nil
    | cons m1 tl ih =>
      cases tl with
      | nil => exact List.pairwise_singleton _ _
      | cons m2 tl2 =>
        have hlt_all := checkGolay27_head_lt B m1 (m2 :: tl2) hchk
        unfold checkGolay27 at hchk
        split at hchk
        · next hc =>
          simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hc
          refine List.pairwise_cons.mpr ⟨?_, ih hchk⟩
          intro m hmem
          have hm12 : m1 < m := hlt_all m hmem
          have hm_lt : m < 4096 := by
            have hall : ∀ xs, checkGolay27 B xs = true → ∀ q ∈ xs, q < 4096 := by
              intro xs
              induction xs with
              | nil => intro _ _ h; cases h
              | cons q1 qtl qih =>
                intro hq q hqm
                rcases List.mem_cons.mp hqm with rfl | hqtl
                · cases qtl with
                  | nil => unfold checkGolay27 at hq; simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hq; exact hq.1
                  | cons q2 qtl2 =>
                    unfold checkGolay27 at hq
                    split at hq
                    · next hqc =>
                      simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hqc
                      exact hqc.1.1
                    · cases hq
                · cases qtl with
                  | nil => cases hqtl
                  | cons q2 qtl2 =>
                    unfold checkGolay27 at hq
                    split at hq
                    · exact qih hq q hqtl
                    · cases hq
            exact hall (m2 :: tl2) hchk m hmem
          have hpos : 1 ≤ m1 ^^^ m := Nat.pos_of_ne_zero (fun h0 => Nat.ne_of_lt hm12 (xor_eq_zero_imp _ _ h0))
          have hdist24 : 8 ≤ hammingDistN 24 (linComb m1 B) (linComb m B) := by
            unfold hammingDistN; rw [linComb_xor]; exact hmin _ hpos (xor_lt_4096 _ _ hc.1.1 hm_lt)
          have hdist27 : 8 ≤ hammingDistN 27 (linComb m1 B <<< 3) (linComb m B <<< 3) := by
            rw [hammingDist27_split, shift3_high, shift3_high]; omega
          exact ⟨fun heq => by rw [heq, hammingDistN_self] at hdist27; omega, hdist27⟩
        · cases hchk

-- Generic triangle-inequality Golay coset checker for ANY reqD <= 7 when wt(e) <= 8 - reqD!
-- (Covers d>=4 with wt<=4, d>=5 with wt<=3, d>=6 with wt<=2, d>=7 with wt<=1!)
def checkTriOne (B : List Nat) (mask : List Nat) (reqD y m_y e_y : Nat) : Bool :=
  (m_y < 4096) && (e_y < 2 ^ 24) &&
  (y == (linComb m_y B ^^^ e_y)) &&
  (let w := pop32Fast e_y
   Nat.ble (w + reqD) 8 && (Nat.ble reqD w || !(maskGet mask m_y)))

theorem checkTriOne_sound (B : List Nat) (mask : List Nat) (reqD : Nat)
    (hmin : ∀ k, 1 ≤ k → k < 4096 → 8 ≤ weightN 24 (linComb k B))
    (y m_y e_y : Nat) (hchk : checkTriOne B mask reqD y m_y e_y = true) :
    ∀ m, m < 4096 → maskGet mask m = true → reqD ≤ hammingDistN 24 y (linComb m B) := by
  unfold checkTriOne at hchk; dsimp only at hchk
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq,
             beq_iff_eq, Nat.ble_eq] at hchk
  rcases hchk with ⟨⟨⟨hmy, hey⟩, hy⟩, ⟨hwsum, hcase⟩⟩
  have hwe := weightN_eq_pop32Fast_of_lt 24 e_y (by decide) hey
  intro m hm hget
  unfold hammingDistN; rw [hy]
  have hrew : (linComb m_y B ^^^ e_y) ^^^ linComb m B = e_y ^^^ linComb (m_y ^^^ m) B := by
    rw [Nat.xor_comm (linComb m_y B) e_y, Nat.xor_assoc, linComb_xor]
  rw [hrew]
  by_cases heq : m_y = m
  · subst heq; rw [Nat.xor_self, linComb_zero, Nat.xor_zero]
    rcases hcase with hge | hnot
    · rw [hwe]; omega
    · rw [hget] at hnot; cases hnot
  · have hpos : 1 ≤ m_y ^^^ m := Nat.pos_of_ne_zero (fun h0 => heq (xor_eq_zero_imp _ _ h0))
    have h8 := hmin _ hpos (xor_lt_4096 _ _ hmy hm)
    have htri := weightN_xor_ge_sub 24 e_y (linComb (m_y ^^^ m) B)
    omega

-- Steiner S(5,8,24) octad-ball d>=6 Golay coset sound checker
def checkOctadHits (B : List Nat) (e : Nat) (hits : List Nat) : List Nat → Bool
  | [] => true
  | k :: ks =>
    if (e &&& linComb k B) == e then
      if hits.elem k then checkOctadHits B e hits ks else false
    else checkOctadHits B e hits ks

theorem checkOctadHits_sound (B : List Nat) (e : Nat) (hits : List Nat) :
    ∀ L, checkOctadHits B e hits L = true →
      ∀ k ∈ L, (e &&& linComb k B) = e → k ∈ hits := by
  intro L h
  induction L with
  | nil => intro _ hm; cases hm
  | cons x xs ih =>
    unfold checkOctadHits at h
    split at h
    · next hsub =>
      split at h
      · next hel =>
        intro k hk hek
        rcases List.mem_cons.mp hk with rfl | hxs
        · exact list_elem_true_mem k hits hel
        · exact ih h k hxs hek
      · cases h
    · next hnsub =>
      intro k hk hek
      rcases List.mem_cons.mp hk with rfl | hxs
      · exact absurd (beq_iff_eq.mpr hek) hnsub
      · exact ih h k hxs hek

def checkHitsAvoidMask (mask : List Nat) (m_y : Nat) : List Nat → Bool
  | [] => true
  | k :: ks => if maskGet mask (m_y ^^^ k) then false else checkHitsAvoidMask mask m_y ks

theorem checkHitsAvoidMask_sound (mask : List Nat) (m_y : Nat) :
    ∀ hits, checkHitsAvoidMask mask m_y hits = true →
      ∀ k ∈ hits, maskGet mask (m_y ^^^ k) = false := by
  intro hits h
  induction hits with
  | nil => intro _ hm; cases hm
  | cons x xs ih =>
    unfold checkHitsAvoidMask at h
    split at h
    · cases h
    · next hfalse =>
      intro k hk
      rcases List.mem_cons.mp hk with rfl | hxs
      · cases hg : maskGet mask (m_y ^^^ k); rfl; exact absurd hg hfalse
      · exact ih h k hxs

def checkD6One (B : List Nat) (mask : List Nat) (y m_y e_y : Nat) (hits : List Nat) : Bool :=
  (m_y < 4096) && (e_y < 2 ^ 24) &&
  (y == (linComb m_y B ^^^ e_y)) &&
  (!(maskGet mask m_y)) &&
  (let w := pop32Fast e_y
   Nat.ble w 4 && (Nat.ble w 2 || checkHitsAvoidMask mask m_y hits))

theorem checkD6One_sound (B : List Nat) (mask : List Nat) (octadList : List Nat)
    (hgolay : ∀ k, 1 ≤ k → k < 4096 →
      8 ≤ weightN 24 (linComb k B) ∧ (12 ≤ weightN 24 (linComb k B) ∨ k ∈ octadList))
    (y m_y e_y : Nat) (hits : List Nat)
    (hhits : 3 ≤ pop32Fast e_y → ∀ k ∈ octadList, (e_y &&& linComb k B) = e_y → k ∈ hits)
    (hchk : checkD6One B mask y m_y e_y hits = true) :
    ∀ m, m < 4096 → maskGet mask m = true → 6 ≤ hammingDistN 24 y (linComb m B) := by
  unfold checkD6One at hchk; dsimp only at hchk
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq,
             beq_iff_eq, Nat.ble_eq] at hchk
  rcases hchk with ⟨⟨⟨⟨hmy, hey⟩, hy⟩, hnotmy⟩, ⟨hw4, hcase⟩⟩
  have hwe := weightN_eq_pop32Fast_of_lt 24 e_y (by decide) hey
  intro m hm hget
  unfold hammingDistN; rw [hy]
  have hrew : (linComb m_y B ^^^ e_y) ^^^ linComb m B = e_y ^^^ linComb (m_y ^^^ m) B := by
    rw [Nat.xor_comm (linComb m_y B) e_y, Nat.xor_assoc, linComb_xor]
  rw [hrew]
  by_cases heq : m_y = m
  · subst heq; rw [hget] at hnotmy; cases hnotmy
  · have hpos : 1 ≤ m_y ^^^ m := Nat.pos_of_ne_zero (fun h0 => heq (xor_eq_zero_imp _ _ h0))
    have hg := hgolay (m_y ^^^ m) hpos (xor_lt_4096 _ _ hmy hm)
    rcases hg.2 with h12 | hoct
    · have htri := weightN_xor_ge_sub 24 e_y (linComb (m_y ^^^ m) B); omega
    · by_cases hw2 : pop32Fast e_y ≤ 2
      · have htri := weightN_xor_ge_sub 24 e_y (linComb (m_y ^^^ m) B); omega
      · have havoid : checkHitsAvoidMask mask m_y hits = true := by
          rcases hcase with hle2 | ha; exact absurd hle2 hw2; exact ha
        have hne_sub : (e_y &&& linComb (m_y ^^^ m) B) ≠ e_y := by
          intro hsub
          have hkin := hhits (by omega) (m_y ^^^ m) hoct hsub
          have hmf := checkHitsAvoidMask_sound mask m_y hits havoid (m_y ^^^ m) hkin
          have hxm : m_y ^^^ (m_y ^^^ m) = m := by rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
          rw [hxm, hget] at hmf; cases hmf
        have hov_lt : weightN 24 (e_y &&& linComb (m_y ^^^ m) B) < weightN 24 e_y :=
          Nat.lt_of_le_of_ne (weightN_and_le 24 e_y (linComb (m_y ^^^ m) B))
            (fun heqw => hne_sub (weightN_and_eq_iff 24 e_y (linComb (m_y ^^^ m) B) hey heqw))
        have hid := hammingDist_add_two_overlap 24 e_y (linComb (m_y ^^^ m) B)
        unfold hammingDistN overlapN at hid
        have h8 := hg.1; omega

def checkD6Entry (B : List Nat) (mask : List Nat) (octArr : Array (Nat × List Nat))
    (y m_y e_y idx : Nat) : Bool :=
  if Nat.ble (pop32Fast e_y) 2 then
    checkD6One B mask y m_y e_y []
  else if h : idx < octArr.size then
    let ent := octArr[idx]
    (ent.1 == e_y) && checkD6One B mask y m_y e_y ent.2
  else false

theorem checkD6Entry_sound (B : List Nat) (mask : List Nat) (octadList : List Nat)
    (octList : List (Nat × List Nat))
    (hgolay : ∀ k, 1 ≤ k → k < 4096 →
      8 ≤ weightN 24 (linComb k B) ∧ (12 ≤ weightN 24 (linComb k B) ∨ k ∈ octadList))
    (hoct : ∀ eh ∈ octList, ∀ k ∈ octadList, (eh.1 &&& linComb k B) = eh.1 → k ∈ eh.2)
    (y m_y e_y idx : Nat)
    (hok : checkD6Entry B mask octList.toArray y m_y e_y idx = true) :
    ∀ m, m < 4096 → maskGet mask m = true → 6 ≤ hammingDistN 24 y (linComb m B) := by
  unfold checkD6Entry at hok
  split at hok
  · next hw2 =>
    exact checkD6One_sound B mask octadList hgolay y m_y e_y []
      (fun hge3 => absurd (Nat.ble_eq.mp hw2) (by omega)) hok
  · split at hok
    · next hidx =>
      simp only [Bool.and_eq_true, beq_iff_eq] at hok
      have hmem : octList.toArray[idx] ∈ octList := List.mem_toArray.mp (Array.getElem_mem hidx)
      have hhits : 3 ≤ pop32Fast e_y → ∀ k ∈ octadList, (e_y &&& linComb k B) = e_y → k ∈ (octList.toArray[idx]).2 := by
        intro _ k hk hek; rw [← hok.1] at hek; exact hoct _ hmem k hk hek
      exact checkD6One_sound B mask octadList hgolay y m_y e_y _ hhits hok.2
    · cases hok

-- Generic zip checkers parameterized by extractor f : Nat -> Nat (e.g. `· &&& 0xFFFFFF` or `· >>> 3`)
def checkTriZip (B : List Nat) (mask : List Nat) (reqD : Nat) (ext : Nat → Nat) :
    List Nat → List (Nat × Nat) → Bool
  | [], [] => true
  | x :: xs, (m_y, e_y) :: ws =>
    if checkTriOne B mask reqD (ext x) m_y e_y then checkTriZip B mask reqD ext xs ws else false
  | _, _ => false

theorem checkTriZip_sound (B : List Nat) (mask : List Nat) (reqD : Nat) (ext : Nat → Nat)
    (hmin : ∀ k, 1 ≤ k → k < 4096 → 8 ≤ weightN 24 (linComb k B)) :
    ∀ xs ws, checkTriZip B mask reqD ext xs ws = true →
      ∀ x ∈ xs, ∀ m, m < 4096 → maskGet mask m = true →
        reqD ≤ hammingDistN 24 (ext x) (linComb m B) := by
  intro xs
  induction xs with
  | nil => intro ws _ _ hm; cases hm
  | cons x xs ih =>
    intro ws hchk
    cases ws with
    | nil => cases hchk
    | cons w ws =>
      rcases w with ⟨m_y, e_y⟩
      unfold checkTriZip at hchk
      split at hchk
      · next h1 =>
        intro z hz m hm hget
        rcases List.mem_cons.mp hz with rfl | hxs
        · exact checkTriOne_sound B mask reqD hmin (ext z) m_y e_y h1 m hm hget
        · exact ih ws hchk z hxs m hm hget
      · cases hchk

def checkD6Zip (B : List Nat) (mask : List Nat) (ext : Nat → Nat) (octArr : Array (Nat × List Nat)) :
    List Nat → List (Nat × Nat × Nat) → Bool
  | [], [] => true
  | x :: xs, (m_y, e_y, idx) :: ws =>
    if checkD6Entry B mask octArr (ext x) m_y e_y idx then
      checkD6Zip B mask ext octArr xs ws
    else false
  | _, _ => false

theorem checkD6Zip_sound (B : List Nat) (mask : List Nat) (ext : Nat → Nat)
    (octadList : List Nat) (octList : List (Nat × List Nat))
    (hgolay : ∀ k, 1 ≤ k → k < 4096 →
      8 ≤ weightN 24 (linComb k B) ∧ (12 ≤ weightN 24 (linComb k B) ∨ k ∈ octadList))
    (hoct : ∀ eh ∈ octList, ∀ k ∈ octadList, (eh.1 &&& linComb k B) = eh.1 → k ∈ eh.2) :
    ∀ xs ws, checkD6Zip B mask ext octList.toArray xs ws = true →
      ∀ x ∈ xs, ∀ m, m < 4096 → maskGet mask m = true →
        6 ≤ hammingDistN 24 (ext x) (linComb m B) := by
  intro xs
  induction xs with
  | nil => intro ws _ _ hm; cases hm
  | cons x xs ih =>
    intro ws hchk
    cases ws with
    | nil => cases hchk
    | cons w ws =>
      rcases w with ⟨m_y, e_y, idx⟩
      unfold checkD6Zip at hchk
      split at hchk
      · next hok =>
        intro z hz m hm hget
        rcases List.mem_cons.mp hz with rfl | hxs
        · exact checkD6Entry_sound B mask octadList octList hgolay hoct (ext z) m_y e_y idx hok m hm hget
        · exact ih ws hchk z hxs m hm hget
      · cases hchk

-- ============================================================
-- 4. Generic Chunked Pairwise & Cross Verifiers
-- ============================================================

def checkWordValid (n w x : Nat) : Bool := (x < 2 ^ n) && (pop32Fast x == w)

def checkValidList (n w : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkWordValid n w x then checkValidList n w xs else false

def checkDistAgainst (d x : Nat) : List Nat → Bool
  | [] => true
  | y :: ys => if Nat.ble d (pop32Fast (x ^^^ y)) then checkDistAgainst d x ys else false

def checkPairs (d : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkDistAgainst d x xs then checkPairs d xs else false

def checkCross (d : Nat) (rhs : List Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkDistAgainst d x rhs then checkCross d rhs xs else false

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
      · exact ⟨hxv.1, by rw [weightN_eq_pop32Fast_of_lt n z hn hxv.1]; exact hxv.2⟩
      · exact ih h z hxs
    · cases h

theorem checkDistAgainst_sound (n d x : Nat) (hn : n ≤ 32) (hx : x < 2 ^ n) (hd : 1 ≤ d) :
    ∀ L, (∀ y ∈ L, y < 2 ^ n) → checkDistAgainst d x L = true →
      ∀ y ∈ L, x ≠ y ∧ d ≤ hammingDistN n x y := by
  intro L hL hchk
  induction L with
  | nil => intro _ hm; cases hm
  | cons y ys ih =>
    unfold checkDistAgainst at hchk
    split at hchk
    · next hge =>
      have hy := hL y (List.mem_cons_self ..)
      have hdist : d ≤ hammingDistN n x y := by
        unfold hammingDistN
        rw [weightN_eq_pop32Fast_of_lt n (x ^^^ y) hn (Nat.xor_lt_two_pow hx hy)]
        exact Nat.ble_eq.mp hge
      have hne : x ≠ y := fun heq => by subst heq; rw [hammingDistN_self] at hdist; omega
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hys
      · exact ⟨hne, hdist⟩
      · exact ih (fun u hu => hL u (List.mem_cons_of_mem y hu)) hchk z hys
    · cases hchk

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
      have hx := hL x (List.mem_cons_self ..)
      have hxs := fun y hy => hL y (List.mem_cons_of_mem x hy)
      exact List.pairwise_cons.mpr ⟨checkDistAgainst_sound n d x hn hx hd xs hxs hda, ih hxs hchk⟩
    · cases hchk

theorem checkCross_sound (n d : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) (rhs : List Nat)
    (hrhs : ∀ y ∈ rhs, y < 2 ^ n) :
    ∀ lhs, (∀ x ∈ lhs, x < 2 ^ n) → checkCross d rhs lhs = true →
      ∀ x ∈ lhs, ∀ y ∈ rhs, x ≠ y ∧ d ≤ hammingDistN n x y := by
  intro lhs hlhs hchk
  induction lhs with
  | nil => intro _ hm; cases hm
  | cons x xs ih =>
    unfold checkCross at hchk
    split at hchk
    · next hda =>
      have hx := hlhs x (List.mem_cons_self ..)
      intro z hz y hy
      rcases List.mem_cons.mp hz with rfl | hxs
      · exact checkDistAgainst_sound n d z hn hx hd rhs hrhs hda y hy
      · exact ih (fun u hu => hlhs u (List.mem_cons_of_mem x hu)) hchk z hxs y hy
    · cases hchk

theorem cwc_append {n d w : Nat} {A B : List Nat}
    (hA : IsConstantWeightCode n d w A) (hB : IsConstantWeightCode n d w B)
    (hAB : ∀ x ∈ A, ∀ y ∈ B, x ≠ y ∧ d ≤ hammingDistN n x y) :
    IsConstantWeightCode n d w (A ++ B) := by
  constructor
  · intro x hx
    rcases List.mem_append.mp hx with h1 | h2
    · exact hA.1 x h1
    · exact hB.1 x h2
  · exact List.pairwise_append.mpr ⟨hA.2, hB.2, hAB⟩

theorem cross_symm {n d : Nat} {A B : List Nat}
    (h : ∀ x ∈ A, ∀ y ∈ B, x ≠ y ∧ d ≤ hammingDistN n x y) :
    ∀ y ∈ B, ∀ x ∈ A, y ≠ x ∧ d ≤ hammingDistN n y x := by
  intro y hy x hx
  have hxy := h x hx y hy
  exact ⟨Ne.symm hxy.1, by rw [hammingDistN_comm]; exact hxy.2⟩

end BrouwerCwcMultiD
