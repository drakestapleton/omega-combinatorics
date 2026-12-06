/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
Zero-Mathlib Lean 4.36.0 foundations for all 17 Phase 4 d=4 Brouwer
Constant-Weight Code World Records (7,149,269 codewords via Brouwer-Etzion
partitioning and O(log N) KVTree shadow-owner certificates).
-/
set_option maxRecDepth 65536
set_option maxHeartbeats 0

namespace BrouwerCwcD4

def bitVal (x i : Nat) : Nat := if x.testBit i then 1 else 0

def weightN : Nat → Nat → Nat
  | 0, _ => 0
  | n + 1, x => weightN n x + bitVal x n

def hammingDistN (n x y : Nat) : Nat := weightN n (x ^^^ y)

def IsValidCWC (n d w : Nat) (C : List Nat) : Prop :=
  C.Nodup ∧
  (∀ x ∈ C, x < 2 ^ n ∧ weightN n x = w) ∧
  (∀ x ∈ C, ∀ y ∈ C, x ≠ y → d ≤ hammingDistN n x y)

def IsValidPartition (n k : Nat) (P : List (List Nat)) : Prop :=
  (∀ C ∈ P, IsValidCWC n 4 k C) ∧
  (∀ i j, i < P.length → j < P.length → i ≠ j →
    ∀ x ∈ P[i]!, ∀ y ∈ P[j]!, x ≠ y)

-- Fast 16-bit popcount via 8-bit table (exact equality with weightN for n <= 16)
def pop8 (b : Nat) : Nat :=
  let b1 := (b &&& 0x55) + ((b >>> 1) &&& 0x55)
  let b2 := (b1 &&& 0x33) + ((b1 >>> 2) &&& 0x33)
  (b2 &&& 0x0f) + ((b2 >>> 4) &&& 0x0f)

def pop16Fast (x : Nat) : Nat :=
  pop8 (x &&& 0xff) + pop8 ((x >>> 8) &&& 0xff)

theorem weightN_eq_pop16_aux (x : Nat) : weightN 16 x = pop16Fast x := by
  have h8 : ∀ y, y < 256 → weightN 8 y = pop8 y := by decide
  have hlo : x &&& 0xff < 256 := by
    have : (0xff : Nat) = 2 ^ 8 - 1 := rfl
    rw [this, Nat.and_two_pow_sub_one_eq_mod]; exact Nat.mod_lt _ (by decide)
  have hhi : (x >>> 8) &&& 0xff < 256 := by
    have : (0xff : Nat) = 2 ^ 8 - 1 := rfl
    rw [this, Nat.and_two_pow_sub_one_eq_mod]; exact Nat.mod_lt _ (by decide)
  have hlo_bit : ∀ i, i < 8 → (x &&& 0xff).testBit i = x.testBit i := by
    intro i hi; rw [Nat.testBit_and]
    have : (0xff : Nat) = 2 ^ 8 - 1 := rfl
    rw [this, Nat.testBit_two_pow_sub_one]; simp [hi]
  have hhi_bit : ∀ i, i < 8 → ((x >>> 8) &&& 0xff).testBit i = x.testBit (8 + i) := by
    intro i hi; rw [Nat.testBit_and, Nat.testBit_shiftRight]
    have : (0xff : Nat) = 2 ^ 8 - 1 := rfl
    rw [this, Nat.testBit_two_pow_sub_one]; simp [hi]
  have hsplit : ∀ k, k ≤ 8 → weightN (8 + k) x = weightN 8 (x &&& 0xff) + weightN k ((x >>> 8) &&& 0xff) := by
    intro k hk
    induction k with
    | zero =>
      simp only [Nat.add_zero, weightN]
      have heq : ∀ m, m ≤ 8 → weightN m x = weightN m (x &&& 0xff) := by
        intro m hm; induction m with
        | zero => rfl
        | succ r ih =>
          simp only [weightN, bitVal]
          rw [ih (by omega), hlo_bit r (by omega)]
      exact heq 8 (Nat.le_refl 8)
    | succ r ih =>
      have : 8 + (r + 1) = (8 + r) + 1 := by omega
      rw [this]
      change weightN (8 + r) x + bitVal x (8 + r) =
        weightN 8 (x &&& 0xff) + (weightN r ((x >>> 8) &&& 0xff) + bitVal ((x >>> 8) &&& 0xff) r)
      rw [ih (by omega)]
      unfold bitVal; rw [hhi_bit r (by omega)]; omega
  have h16 := hsplit 8 (Nat.le_refl 8)
  rw [h8 _ hlo, h8 _ hhi] at h16
  exact h16

theorem weightN_lt_two_pow (n m x : Nat) (hnm : n ≤ m) (hx : x < 2 ^ n) :
    weightN m x = weightN n x := by
  induction m with
  | zero =>
    have hn0 : n = 0 := by omega
    subst hn0; rfl
  | succ k ih =>
    by_cases h : n ≤ k
    · simp only [weightN, ih h]
      have htb : x.testBit k = false :=
        Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx (Nat.pow_le_pow_right (by decide) h))
      simp [bitVal, htb]
    · have : n = k + 1 := by omega
      subst this; rfl

theorem pop16Fast_eq_weightN (n x : Nat) (hn : n ≤ 16) (hx : x < 2 ^ n) :
    pop16Fast x = weightN n x := by
  rw [← weightN_eq_pop16_aux x, weightN_lt_two_pow n 16 x hn hx]

-- Core Hamming distance properties
theorem hammingDistN_symm (n x y : Nat) : hammingDistN n x y = hammingDistN n y x := by
  unfold hammingDistN; rw [Nat.xor_comm]

theorem hammingDistN_self (n x : Nat) : hammingDistN n x x = 0 := by
  unfold hammingDistN; rw [Nat.xor_self]
  induction n with
  | zero => rfl
  | succ k ih => simp [weightN, bitVal, ih]

theorem hammingDistN_parity (n x y : Nat) :
    hammingDistN n x y % 2 = (weightN n x + weightN n y) % 2 := by
  unfold hammingDistN
  induction n with
  | zero => simp [weightN]
  | succ k ih =>
    simp only [weightN, bitVal, Nat.testBit_xor]
    cases x.testBit k <;> cases y.testBit k <;> simp <;> omega

theorem weightN_triangle (n x y : Nat) :
    weightN n x ≤ weightN n y + hammingDistN n x y := by
  unfold hammingDistN
  induction n with
  | zero => simp [weightN]
  | succ k ih =>
    simp only [weightN, bitVal, Nat.testBit_xor]
    cases x.testBit k <;> cases y.testBit k <;> simp <;> omega

theorem hammingDistN_eq_zero_imp (n x y : Nat) (hx : x < 2 ^ n) (hy : y < 2 ^ n)
    (h0 : hammingDistN n x y = 0) : x = y := by
  have hbits : ∀ m, weightN m (x ^^^ y) = 0 → ∀ i < m, x.testBit i = y.testBit i := by
    intro m; induction m with
    | zero => intro _ i hi; omega
    | succ k ih =>
      intro hw i hi
      simp only [weightN, bitVal, Nat.testBit_xor] at hw
      by_cases hik : i < k
      · exact ih (by cases x.testBit k <;> cases y.testBit k <;> omega) i hik
      · have : i = k := by omega
        subst this
        cases hxk : x.testBit i <;> cases hyk : y.testBit i <;> simp_all
  apply Nat.eq_of_testBit_eq; intro i
  by_cases hi : i < n
  · exact hbits n h0 i hi
  · have hge : n ≤ i := by omega
    have hxf := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx (Nat.pow_le_pow_right (by decide) hge))
    have hyf := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hy (Nat.pow_le_pow_right (by decide) hge))
    rw [hxf, hyf]

-- Count of (1,0) and (0,1) bit positions for d=2 common shadow theorem
def count10 : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n + 1, x, y => count10 n x y + (if x.testBit n && !y.testBit n then 1 else 0)

def count01 : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n + 1, x, y => count01 n x y + (if !x.testBit n && y.testBit n then 1 else 0)

def count11 : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n + 1, x, y => count11 n x y + (if x.testBit n && y.testBit n then 1 else 0)

theorem weight_decomp (n x y : Nat) :
    weightN n x = count11 n x y + count10 n x y ∧
    weightN n y = count11 n x y + count01 n x y ∧
    hammingDistN n x y = count10 n x y + count01 n x y := by
  unfold hammingDistN
  induction n with
  | zero => simp [weightN, count11, count10, count01]
  | succ k ih =>
    simp only [weightN, bitVal, Nat.testBit_xor, count11, count10, count01]
    cases x.testBit k <;> cases y.testBit k <;> simp <;> omega

theorem count10_zero_imp (n x y : Nat) (h0 : count10 n x y = 0) :
    ∀ r < n, x.testBit r = true → y.testBit r = true := by
  induction n with
  | zero => intro r hr; omega
  | succ k ih =>
    simp only [count10] at h0
    intro r hr hxr
    by_cases hrk : r < k
    · exact ih (by cases x.testBit k <;> cases y.testBit k <;> simp at h0 <;> omega) r hrk hxr
    · have : r = k := by omega
      subst this; cases hyr : y.testBit r <;> simp_all

theorem count01_zero_imp (n x y : Nat) (h0 : count01 n x y = 0) :
    ∀ r < n, y.testBit r = true → x.testBit r = true := by
  induction n with
  | zero => intro r hr; omega
  | succ k ih =>
    simp only [count01] at h0
    intro r hr hyr
    by_cases hrk : r < k
    · exact ih (by cases x.testBit k <;> cases y.testBit k <;> simp at h0 <;> omega) r hrk hyr
    · have : r = k := by omega
      subst this; cases hxr : x.testBit r <;> simp_all

theorem count10_one_ex (n x y : Nat) (h1 : count10 n x y = 1) :
    ∃ i < n, x.testBit i = true ∧ y.testBit i = false ∧
      ∀ r < n, r ≠ i → x.testBit r = true → y.testBit r = true := by
  induction n with
  | zero => simp [count10] at h1
  | succ k ih =>
    simp only [count10] at h1
    cases hxk : x.testBit k <;> cases hyk : y.testBit k
    · rw [hxk, hyk] at h1; simp at h1
      rcases ih h1 with ⟨i, hi, hxi, hyi, hall⟩
      refine ⟨i, by omega, hxi, hyi, fun r hr hne hxr => ?_⟩
      by_cases hrk : r < k
      · exact hall r hrk hne hxr
      · have : r = k := by omega
        subst this; rw [hxk] at hxr; cases hxr
    · rw [hxk, hyk] at h1; simp at h1
      rcases ih h1 with ⟨i, hi, hxi, hyi, hall⟩
      refine ⟨i, by omega, hxi, hyi, fun r hr hne hxr => ?_⟩
      by_cases hrk : r < k
      · exact hall r hrk hne hxr
      · have : r = k := by omega
        subst this; exact hyk
    · rw [hxk, hyk] at h1; simp at h1
      refine ⟨k, by omega, hxk, hyk, fun r hr hne hxr => ?_⟩
      exact count10_zero_imp k x y h1 r (by omega) hxr
    · rw [hxk, hyk] at h1; simp at h1
      rcases ih h1 with ⟨i, hi, hxi, hyi, hall⟩
      refine ⟨i, by omega, hxi, hyi, fun r hr hne hxr => ?_⟩
      by_cases hrk : r < k
      · exact hall r hrk hne hxr
      · have : r = k := by omega
        subst this; exact hyk

theorem count01_one_ex (n x y : Nat) (h1 : count01 n x y = 1) :
    ∃ j < n, x.testBit j = false ∧ y.testBit j = true ∧
      ∀ r < n, r ≠ j → y.testBit r = true → x.testBit r = true := by
  induction n with
  | zero => simp [count01] at h1
  | succ k ih =>
    simp only [count01] at h1
    cases hxk : x.testBit k <;> cases hyk : y.testBit k
    · rw [hxk, hyk] at h1; simp at h1
      rcases ih h1 with ⟨j, hj, hxj, hyj, hall⟩
      refine ⟨j, by omega, hxj, hyj, fun r hr hne hyr => ?_⟩
      by_cases hrk : r < k
      · exact hall r hrk hne hyr
      · have : r = k := by omega
        subst this; rw [hyk] at hyr; cases hyr
    · rw [hxk, hyk] at h1; simp at h1
      refine ⟨k, by omega, hxk, hyk, fun r hr hne hyr => ?_⟩
      exact count01_zero_imp k x y h1 r (by omega) hyr
    · rw [hxk, hyk] at h1; simp at h1
      rcases ih h1 with ⟨j, hj, hxj, hyj, hall⟩
      refine ⟨j, by omega, hxj, hyj, fun r hr hne hyr => ?_⟩
      by_cases hrk : r < k
      · exact hall r hrk hne hyr
      · have : r = k := by omega
        subst this; exact hxk
    · rw [hxk, hyk] at h1; simp at h1
      rcases ih h1 with ⟨j, hj, hxj, hyj, hall⟩
      refine ⟨j, by omega, hxj, hyj, fun r hr hne hyr => ?_⟩
      by_cases hrk : r < k
      · exact hall r hrk hne hyr
      · have : r = k := by omega
        subst this; exact hxk

theorem testBit_one_shl (i r : Nat) : (1 <<< i).testBit r = decide (i = r) := by
  rw [Nat.testBit_shiftLeft]
  by_cases h : i ≤ r
  · simp only [decide_eq_true h, Bool.true_and]
    by_cases heq : i = r
    · subst heq; simp
    · have hpos : r - i ≥ 1 := by omega
      have hlt : (1 : Nat) < 2 ^ (r - i) := by
        calc (1 : Nat) < 2 ^ 1 := by decide
          _ ≤ 2 ^ (r - i) := Nat.pow_le_pow_right (by decide) hpos
      rw [Nat.testBit_lt_two_pow hlt]; simp [heq]
  · have hne : i ≠ r := by omega
    simp [h, hne]

theorem common_shadow_of_dist_two (n x y : Nat) (hx : x < 2 ^ n) (hy : y < 2 ^ n)
    (hw : weightN n x = weightN n y) (hd : hammingDistN n x y = 2) :
    ∃ i < n, ∃ j < n, x.testBit i = true ∧ y.testBit j = true ∧
      (x ^^^ (1 <<< i)) = (y ^^^ (1 <<< j)) := by
  have ⟨hwx, hwy, hdm⟩ := weight_decomp n x y
  have h10 : count10 n x y = 1 := by omega
  have h01 : count01 n x y = 1 := by omega
  rcases count10_one_ex n x y h10 with ⟨i, hi, hxi, hyi, hall10⟩
  rcases count01_one_ex n x y h01 with ⟨j, hj, hxj, hyj, hall01⟩
  have hij : i ≠ j := fun h => by subst h; rw [hxi] at hxj; cases hxj
  refine ⟨i, hi, j, hj, hxi, hyj, ?_⟩
  apply Nat.eq_of_testBit_eq; intro r
  rw [Nat.testBit_xor, Nat.testBit_xor, testBit_one_shl, testBit_one_shl]
  by_cases hri : i = r
  · subst hri; simp [hxi, hyi, Ne.symm hij]
  · by_cases hrj : j = r
    · subst hrj; simp [hxj, hyj, hij]
    · simp only [decide_eq_false hri, decide_eq_false hrj, Bool.xor_false]
      by_cases hr : r < n
      · cases hxr : x.testBit r
        · cases hyr : y.testBit r
          · rfl
          · have := hall01 r hr (Ne.symm hrj) hyr; rw [hxr] at this; cases this
        · exact (hall10 r hr (Ne.symm hri) hxr).symm
      · have hge : n ≤ r := by omega
        rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx (Nat.pow_le_pow_right (by decide) hge)),
            Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hy (Nat.pow_le_pow_right (by decide) hge))]

-- O(log N) KVTree shadow-owner & color-owner certificates
inductive KVTree where
  | leaf : KVTree
  | node : Nat → Nat → KVTree → KVTree → KVTree

def KVTree.lookup : KVTree → Nat → Option Nat
  | .leaf, _ => none
  | .node k v l r, x =>
    if x == k then some v
    else if x < k then l.lookup x
    else r.lookup x

def checkShadows (x : Nat) (st : KVTree) : Nat → Bool
  | 0 => true
  | m + 1 =>
    (if x.testBit m then st.lookup (x ^^^ (1 <<< m)) == some x else true) &&
    checkShadows x st m

theorem checkShadows_sound (x : Nat) (st : KVTree) :
    ∀ m, checkShadows x st m = true →
      ∀ i < m, x.testBit i = true → st.lookup (x ^^^ (1 <<< i)) = some x := by
  intro m; induction m with
  | zero => intro _ i hi; omega
  | succ k ih =>
    intro h i hi hbit
    simp only [checkShadows, Bool.and_eq_true] at h
    by_cases hik : i < k
    · exact ih h.2 i hik hbit
    · have : i = k := by omega
      subst this
      have h1 := h.1
      simp only [hbit, ↓reduceIte, beq_iff_eq] at h1
      exact h1

def checkClassAux (n k c bound : Nat) (ct st : KVTree) : List Nat → Bool
  | [] => true
  | x :: xs =>
    decide (x < bound) && (pop16Fast x == k) && (ct.lookup x == some c) &&
    checkShadows x st n &&
    (match xs with | [] => true | y :: _ => decide (x < y)) &&
    checkClassAux n k c bound ct st xs

theorem checkClassAux_strict_sorted (n k c bound : Nat) (ct st : KVTree) :
    ∀ xs, checkClassAux n k c bound ct st xs = true → List.Pairwise (· < ·) xs := by
  intro xs; induction xs with
  | nil => intro _; exact List.Pairwise.nil
  | cons x tl ih =>
    intro h
    simp only [checkClassAux, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    have hpw := ih h.2
    apply List.Pairwise.cons _ hpw
    cases tl with
    | nil => intro y hy; cases hy
    | cons y rest =>
      have hxy : x < y := by simpa using h.1.2
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hzr
      · exact hxy
      · exact Nat.lt_trans hxy (List.rel_of_pairwise_cons hpw hzr)

theorem checkClassAux_mem (n k c bound : Nat) (ct st : KVTree) :
    ∀ xs, checkClassAux n k c bound ct st xs = true →
      ∀ x ∈ xs, x < bound ∧ pop16Fast x = k ∧ ct.lookup x = some c ∧ checkShadows x st n = true := by
  intro xs; induction xs with
  | nil => intro _ x hx; cases hx
  | cons a tl ih =>
    intro h x hx
    simp only [checkClassAux, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    rcases List.mem_cons.mp hx with rfl | htl
    · exact ⟨h.1.1.1.1.1, h.1.1.1.1.2, h.1.1.1.2, h.1.1.2⟩
    · exact ih h.2 x htl

theorem checkClass_sound (n k c : Nat) (hn : n ≤ 16) (ct st : KVTree) (C : List Nat)
    (h : checkClassAux n k c (2 ^ n) ct st C = true) :
    IsValidCWC n 4 k C ∧ ∀ x ∈ C, ct.lookup x = some c := by
  have hpw := checkClassAux_strict_sorted n k c (2 ^ n) ct st C h
  have hmem := checkClassAux_mem n k c (2 ^ n) ct st C h
  have hnodup : C.Nodup := List.Pairwise.imp (fun {a b} hab => Nat.ne_of_lt hab) hpw
  refine ⟨⟨hnodup, ?_, ?_⟩, fun x hx => (hmem x hx).2.2.1⟩
  · intro x hx
    have ⟨hlt, hpop, _, _⟩ := hmem x hx
    exact ⟨hlt, by rw [← pop16Fast_eq_weightN n x hn hlt, hpop]⟩
  · intro x hx y hy hne
    have ⟨hxlt, hxpop, _, hxsh⟩ := hmem x hx
    have ⟨hylt, hypop, _, hysh⟩ := hmem y hy
    have hwx : weightN n x = k := by rw [← pop16Fast_eq_weightN n x hn hxlt, hxpop]
    have hwy : weightN n y = k := by rw [← pop16Fast_eq_weightN n y hn hylt, hypop]
    have hpar : hammingDistN n x y % 2 = 0 := by
      rw [hammingDistN_parity, hwx, hwy]; omega
    have hne0 : hammingDistN n x y ≠ 0 := fun h0 => hne (hammingDistN_eq_zero_imp n x y hxlt hylt h0)
    have hne2 : hammingDistN n x y ≠ 2 := by
      intro h2
      rcases common_shadow_of_dist_two n x y hxlt hylt (by omega) h2 with ⟨i, hi, j, hj, hxi, hyj, hsh⟩
      have hsx := checkShadows_sound x st n hxsh i hi hxi
      have hsy := checkShadows_sound y st n hysh j hj hyj
      rw [hsh] at hsx
      rw [hsx] at hsy
      exact hne (Option.some.inj hsy)
    omega

def checkPartAux (n k bound : Nat) (ct : KVTree) : Nat → List (List Nat) → List KVTree → Bool
  | _, [], [] => true
  | c, C :: Cs, st :: sts =>
    checkClassAux n k c bound ct st C && checkPartAux n k bound ct (c + 1) Cs sts
  | _, _, _ => false

theorem checkPartAux_sound (n k : Nat) (hn : n ≤ 16) (ct : KVTree) :
    ∀ c P sts, checkPartAux n k (2 ^ n) ct c P sts = true →
      (∀ C ∈ P, IsValidCWC n 4 k C) ∧
      (∀ i, i < P.length → ∀ x ∈ P[i]!, ct.lookup x = some (c + i)) := by
  intro c P; induction P generalizing c with
  | nil =>
    intro sts h
    cases sts with
    | nil =>
      refine ⟨?_, ?_⟩
      · intro _ hm; cases hm
      · intro i hi; simp at hi
    | cons _ _ => simp [checkPartAux] at h
  | cons C Cs ih =>
    intro sts h
    cases sts with
    | nil => simp [checkPartAux] at h
    | cons st sttl =>
      simp only [checkPartAux, Bool.and_eq_true] at h
      have ⟨hC, hClook⟩ := checkClass_sound n k c hn ct st C h.1
      have ⟨hCs, hCslook⟩ := ih (c + 1) sttl h.2
      refine ⟨?_, ?_⟩
      · intro X hX; rcases List.mem_cons.mp hX with rfl | hXtl
        · exact hC
        · exact hCs X hXtl
      · intro i hi x hx
        cases i with
        | zero => simp only [Nat.add_zero]; exact hClook x hx
        | succ r =>
          have hsub : (C :: Cs)[r + 1]! = Cs[r]! := rfl
          rw [hsub] at hx
          have hres := hCslook r (by simp at hi; omega) x hx
          have heq : c + 1 + r = c + (r + 1) := by omega
          rw [heq] at hres
          exact hres

theorem checkPart_sound (n k : Nat) (hn : n ≤ 16) (ct : KVTree) (P : List (List Nat)) (sts : List KVTree)
    (h : checkPartAux n k (2 ^ n) ct 0 P sts = true) : IsValidPartition n k P := by
  have ⟨hcwc, hlook⟩ := checkPartAux_sound n k hn ct 0 P sts h
  refine ⟨hcwc, fun i j hi hj hij x hx y hy hxy => ?_⟩
  subst hxy
  have h1 := hlook i hi x hx
  have h2 := hlook j hj x hy
  rw [h1] at h2
  have := Option.some.inj h2
  omega

-- Zero-Mathlib List helpers
theorem nodup_map_inj {α β : Type} (f : α → β) (hf : ∀ a b, f a = f b → a = b) :
    ∀ xs : List α, xs.Nodup → (xs.map f).Nodup
  | [], _ => List.nodup_nil
  | a :: tl, h => by
    rw [List.nodup_cons] at h
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, nodup_map_inj f hf tl h.2⟩
    intro hm
    rcases List.mem_map.mp hm with ⟨b, hb, hfab⟩
    exact h.1 (hf b a hfab ▸ hb)

theorem getElem_bang_mem {α : Type} [Inhabited α] :
    ∀ (xs : List α) (i : Nat), i < xs.length → xs[i]! ∈ xs
  | [], i, hi => by simp at hi
  | a :: _, 0, _ => List.mem_cons_self ..
  | a :: tl, i + 1, hi => List.mem_cons_of_mem a (getElem_bang_mem tl i (by simp at hi; omega))

theorem getElem_bang_map {α β : Type} [Inhabited α] [Inhabited β] (f : α → β) :
    ∀ (xs : List α) (i : Nat), i < xs.length → (xs.map f)[i]! = f (xs[i]!)
  | [], i, hi => by simp at hi
  | a :: _, 0, _ => rfl
  | _ :: tl, i + 1, hi => getElem_bang_map f tl i (by simp at hi; omega)

theorem isValidCWC_w_eq (n d w1 w2 : Nat) (C : List Nat) (hw : w1 = w2)
    (h : IsValidCWC n d w1 C) : IsValidCWC n d w2 C := hw ▸ h

-- Complement partition soundness: (n, 4, k) partition -> (n, 4, n - k) partition with same sizes
def compWord (n x : Nat) : Nat := (2 ^ n - 1) ^^^ x

def compPartition (n : Nat) (P : List (List Nat)) : List (List Nat) :=
  P.map (fun C => C.map (compWord n))

theorem compWord_lt (n x : Nat) (hx : x < 2 ^ n) : compWord n x < 2 ^ n := by
  unfold compWord
  have hm : 2 ^ n - 1 < 2 ^ n := Nat.sub_lt (Nat.two_pow_pos n) (by decide)
  exact Nat.xor_lt_two_pow hm hx

theorem compWord_inj (n x y : Nat) (h : compWord n x = compWord n y) : x = y := by
  apply Nat.eq_of_testBit_eq; intro i
  have hb := congrArg (fun z => z.testBit i) h
  simp only [compWord, Nat.testBit_xor] at hb
  cases (2 ^ n - 1).testBit i <;> cases hx : x.testBit i <;> cases hy : y.testBit i <;> simp_all

theorem compWord_weight (n x : Nat) :
    weightN n (compWord n x) + weightN n x = n := by
  unfold compWord
  have haux : ∀ m, m ≤ n → weightN m ((2 ^ n - 1) ^^^ x) + weightN m x = m := by
    intro m hm; induction m with
    | zero => simp [weightN]
    | succ r ih =>
      simp only [weightN, bitVal, Nat.testBit_xor, Nat.testBit_two_pow_sub_one]
      have hr : r < n := by omega
      simp only [decide_eq_true hr]
      have hprev := ih (by omega)
      cases x.testBit r <;> simp <;> omega
  exact haux n (Nat.le_refl n)

theorem compWord_dist (n x y : Nat) :
    hammingDistN n (compWord n x) (compWord n y) = hammingDistN n x y := by
  unfold hammingDistN compWord
  have hxor : ((2 ^ n - 1) ^^^ x) ^^^ ((2 ^ n - 1) ^^^ y) = x ^^^ y := by
    apply Nat.eq_of_testBit_eq; intro i
    simp only [Nat.testBit_xor]
    cases (2 ^ n - 1).testBit i <;> cases x.testBit i <;> cases y.testBit i <;> rfl
  rw [hxor]

theorem complement_cwc_sound (n k : Nat) (hk : k ≤ n) (C : List Nat) (hC : IsValidCWC n 4 k C) :
    IsValidCWC n 4 (n - k) (C.map (compWord n)) := by
  rcases hC with ⟨hnodup, hwt, hdist⟩
  refine ⟨nodup_map_inj (compWord n) (compWord_inj n) C hnodup, ?_, ?_⟩
  · intro z hz
    rcases List.mem_map.mp hz with ⟨x, hx, rfl⟩
    have ⟨hlt, hwx⟩ := hwt x hx
    have hsum := compWord_weight n x
    exact ⟨compWord_lt n x hlt, by omega⟩
  · intro u hu v hv huv
    rcases List.mem_map.mp hu with ⟨x, hx, rfl⟩
    rcases List.mem_map.mp hv with ⟨y, hy, rfl⟩
    have hxy : x ≠ y := fun h => huv (by rw [h])
    rw [compWord_dist]
    exact hdist x hx y hy hxy

theorem complement_partition_sound (n k : Nat) (hk : k ≤ n) (P : List (List Nat))
    (hP : IsValidPartition n k P) :
    IsValidPartition n (n - k) (compPartition n P) := by
  rcases hP with ⟨hcwc, hdisj⟩
  refine ⟨?_, ?_⟩
  · intro C hC
    rcases List.mem_map.mp hC with ⟨X, hX, rfl⟩
    exact complement_cwc_sound n k hk X (hcwc X hX)
  · intro i j hi hj hij x hx y hy hxy
    simp only [compPartition, List.length_map] at hi hj
    unfold compPartition at hx hy
    rw [getElem_bang_map (fun C => C.map (compWord n)) P i hi] at hx
    rw [getElem_bang_map (fun C => C.map (compWord n)) P j hj] at hy
    rcases List.mem_map.mp hx with ⟨a, ha, rfl⟩
    rcases List.mem_map.mp hy with ⟨b, hb, rfl⟩
    exact hdisj i j hi hj hij a ha b hb (compWord_inj n a b hxy)

theorem compPartition_sizes (n : Nat) (P : List (List Nat)) :
    (compPartition n P).map List.length = P.map List.length := by
  unfold compPartition
  induction P with
  | nil => rfl
  | cons C Cs ih => simp [ih]

-- Concatenation of bitvectors: x1 ||| (x2 <<< n1)
def catWord (n1 x1 x2 : Nat) : Nat := x1 ||| (x2 <<< n1)

theorem catWord_testBit_lo (n1 x1 x2 i : Nat) (hi : i < n1) :
    (catWord n1 x1 x2).testBit i = x1.testBit i := by
  unfold catWord
  rw [Nat.testBit_or, Nat.testBit_shiftLeft]
  have hge : ¬ (n1 ≤ i) := by omega
  simp [hge]

theorem catWord_testBit_hi (n1 x1 x2 i : Nat) (hx1 : x1 < 2 ^ n1) :
    (catWord n1 x1 x2).testBit (n1 + i) = x2.testBit i := by
  unfold catWord
  rw [Nat.testBit_or, Nat.testBit_shiftLeft]
  have hx0 : x1.testBit (n1 + i) = false :=
    Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx1 (Nat.pow_le_pow_right (by decide) (by omega)))
  have hsub : n1 + i - n1 = i := by omega
  simp [hx0, hsub]

theorem catWord_lt (n1 n2 x1 x2 : Nat) (hx1 : x1 < 2 ^ n1) (hx2 : x2 < 2 ^ n2) :
    catWord n1 x1 x2 < 2 ^ (n1 + n2) := by
  unfold catWord
  have h1 : x1 < 2 ^ (n1 + n2) :=
    Nat.lt_of_lt_of_le hx1 (Nat.pow_le_pow_right (by decide) (by omega))
  have h2 : x2 <<< n1 < 2 ^ (n1 + n2) := by
    rw [Nat.shiftLeft_eq, Nat.pow_add, Nat.mul_comm (2 ^ n1) (2 ^ n2)]
    exact Nat.mul_lt_mul_of_pos_right hx2 (Nat.two_pow_pos n1)
  exact Nat.or_lt_two_pow h1 h2

theorem catWord_inj (n1 x1 x2 y1 y2 : Nat)
    (hx1 : x1 < 2 ^ n1) (hy1 : y1 < 2 ^ n1)
    (h : catWord n1 x1 x2 = catWord n1 y1 y2) : x1 = y1 ∧ x2 = y2 := by
  constructor
  · apply Nat.eq_of_testBit_eq; intro i
    by_cases hi : i < n1
    · rw [← catWord_testBit_lo n1 x1 x2 i hi, ← catWord_testBit_lo n1 y1 y2 i hi, h]
    · have hge : n1 ≤ i := by omega
      rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx1 (Nat.pow_le_pow_right (by decide) hge)),
          Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hy1 (Nat.pow_le_pow_right (by decide) hge))]
  · apply Nat.eq_of_testBit_eq; intro i
    rw [← catWord_testBit_hi n1 x1 x2 i hx1, ← catWord_testBit_hi n1 y1 y2 i hy1, h]

theorem catWord_weight (n1 n2 x1 x2 : Nat) (hx1 : x1 < 2 ^ n1) :
    weightN (n1 + n2) (catWord n1 x1 x2) = weightN n1 x1 + weightN n2 x2 := by
  induction n2 with
  | zero =>
    simp only [Nat.add_zero, weightN]
    have hlo : ∀ m, m ≤ n1 → weightN m (catWord n1 x1 x2) = weightN m x1 := by
      intro m hm; induction m with
      | zero => rfl
      | succ r ih =>
        simp only [weightN, bitVal]
        rw [ih (by omega), catWord_testBit_lo n1 x1 x2 r (by omega)]
    exact hlo n1 (Nat.le_refl n1)
  | succ k ih =>
    have : n1 + (k + 1) = (n1 + k) + 1 := by omega
    rw [this, weightN, weightN, ih]
    unfold bitVal; rw [catWord_testBit_hi n1 x1 x2 k hx1]; omega

theorem catWord_dist (n1 n2 x1 x2 y1 y2 : Nat) (hx1 : x1 < 2 ^ n1) (hy1 : y1 < 2 ^ n1) :
    hammingDistN (n1 + n2) (catWord n1 x1 x2) (catWord n1 y1 y2) =
      hammingDistN n1 x1 y1 + hammingDistN n2 x2 y2 := by
  have hxor : catWord n1 x1 x2 ^^^ catWord n1 y1 y2 = catWord n1 (x1 ^^^ y1) (x2 ^^^ y2) := by
    apply Nat.eq_of_testBit_eq; intro i
    by_cases hi : i < n1
    · rw [Nat.testBit_xor, catWord_testBit_lo n1 x1 x2 i hi,
          catWord_testBit_lo n1 y1 y2 i hi, catWord_testBit_lo n1 (x1 ^^^ y1) (x2 ^^^ y2) i hi,
          Nat.testBit_xor]
    · have : i = n1 + (i - n1) := by omega
      rw [this, Nat.testBit_xor, catWord_testBit_hi n1 x1 x2 _ hx1,
          catWord_testBit_hi n1 y1 y2 _ hy1,
          catWord_testBit_hi n1 (x1 ^^^ y1) (x2 ^^^ y2) _ (Nat.xor_lt_two_pow hx1 hy1),
          Nat.testBit_xor]
  unfold hammingDistN
  rw [hxor, catWord_weight n1 n2 (x1 ^^^ y1) (x2 ^^^ y2) (Nat.xor_lt_two_pow hx1 hy1)]

-- Brouwer-Etzion Product Construction and Cardinality Theorem
def pairCode (n1 : Nat) (C1 C2 : List Nat) : List Nat :=
  C1.flatMap (fun x1 => C2.map (fun x2 => catWord n1 x1 x2))

def layerCode (n1 : Nat) : List (List Nat) → List (List Nat) → List Nat
  | [], _ => []
  | _, [] => []
  | C1 :: P1, C2 :: P2 => pairCode n1 C1 C2 ++ layerCode n1 P1 P2

def dotLen : List Nat → List Nat → Nat
  | [], _ => 0
  | _, [] => 0
  | a :: as, b :: bs => a * b + dotLen as bs

theorem pairCode_len (n1 : Nat) (C1 C2 : List Nat) :
    (pairCode n1 C1 C2).length = C1.length * C2.length := by
  unfold pairCode
  induction C1 with
  | nil => simp
  | cons a tl ih => simp [List.flatMap_cons, List.length_append, List.length_map, ih, Nat.succ_mul, Nat.add_comm]

theorem layerCode_len (n1 : Nat) : ∀ P1 P2,
    (layerCode n1 P1 P2).length = dotLen (P1.map List.length) (P2.map List.length) := by
  intro P1; induction P1 with
  | nil => intro P2; cases P2 <;> rfl
  | cons C1 P1 ih =>
    intro P2; cases P2 with
    | nil => rfl
    | cons C2 P2 => simp [layerCode, dotLen, List.length_append, pairCode_len, ih]

theorem pairCode_mem (n1 : Nat) (C1 C2 : List Nat) (z : Nat) :
    z ∈ pairCode n1 C1 C2 ↔ ∃ x1 ∈ C1, ∃ x2 ∈ C2, z = catWord n1 x1 x2 := by
  unfold pairCode
  simp only [List.mem_flatMap, List.mem_map]
  constructor
  · rintro ⟨x1, hx1, x2, hx2, rfl⟩; exact ⟨x1, hx1, x2, hx2, rfl⟩
  · rintro ⟨x1, hx1, x2, hx2, rfl⟩; exact ⟨x1, hx1, x2, hx2, rfl⟩

theorem pairCode_nodup (n1 : Nat) (C1 C2 : List Nat)
    (h1 : C1.Nodup) (h2 : C2.Nodup) (h1lt : ∀ x ∈ C1, x < 2 ^ n1) :
    (pairCode n1 C1 C2).Nodup := by
  unfold pairCode
  induction C1 with
  | nil => exact List.nodup_nil
  | cons a tl ih =>
    rw [List.nodup_cons] at h1
    rw [List.flatMap_cons, List.nodup_append]
    have ha_lt := h1lt a (List.mem_cons_self ..)
    have htl_lt : ∀ x ∈ tl, x < 2 ^ n1 := fun x hx => h1lt x (List.mem_cons_of_mem a hx)
    refine ⟨?_, ih h1.2 htl_lt, ?_⟩
    · exact nodup_map_inj (fun x2 => catWord n1 a x2) (fun u v huv => (catWord_inj n1 a u a v ha_lt ha_lt huv).2) C2 h2
    · intro z1 hz1 z2 hz2 heq
      subst heq
      rcases List.mem_map.mp hz1 with ⟨u, _, rfl⟩
      rcases List.mem_flatMap.mp hz2 with ⟨b, hb, hm⟩
      rcases List.mem_map.mp hm with ⟨v, _, heqv⟩
      have haeq := (catWord_inj n1 b v a u (htl_lt b hb) ha_lt heqv).1
      subst haeq; exact h1.1 hb

theorem layerCode_mem_idx (n1 : Nat) : ∀ P1 P2 z,
    z ∈ layerCode n1 P1 P2 →
      ∃ j, j < P1.length ∧ j < P2.length ∧
        ∃ x1 ∈ P1[j]!, ∃ x2 ∈ P2[j]!, z = catWord n1 x1 x2 := by
  intro P1; induction P1 with
  | nil => intro P2 z hz; cases P2 <;> cases hz
  | cons C1 P1 ih =>
    intro P2 z hz
    cases P2 with
    | nil => cases hz
    | cons C2 P2 =>
      simp only [layerCode, List.mem_append] at hz
      rcases hz with h0 | htl
      · rcases (pairCode_mem n1 C1 C2 z).mp h0 with ⟨x1, hx1, x2, hx2, rfl⟩
        exact ⟨0, by simp, by simp, x1, hx1, x2, hx2, rfl⟩
      · rcases ih P2 z htl with ⟨j, hj1, hj2, x1, hx1, x2, hx2, rfl⟩
        exact ⟨j + 1, by simp; omega, by simp; omega, x1, hx1, x2, hx2, rfl⟩

theorem layerCode_nodup (n1 : Nat) : ∀ P1 P2,
    (∀ C ∈ P1, C.Nodup ∧ ∀ x ∈ C, x < 2 ^ n1) →
    (∀ C ∈ P2, C.Nodup) →
    (∀ i j, i < P1.length → j < P1.length → i ≠ j → ∀ x ∈ P1[i]!, ∀ y ∈ P1[j]!, x ≠ y) →
    (layerCode n1 P1 P2).Nodup := by
  intro P1; induction P1 with
  | nil => intro P2 _ _ _; cases P2 <;> exact List.nodup_nil
  | cons C1 P1 ih =>
    intro P2 h1 h2 hdisj
    cases P2 with
    | nil => exact List.nodup_nil
    | cons C2 P2 =>
      simp only [layerCode, List.nodup_append]
      have ⟨hC1nd, hC1lt⟩ := h1 C1 (List.mem_cons_self ..)
      have hC2nd := h2 C2 (List.mem_cons_self ..)
      have hP1 : ∀ C ∈ P1, C.Nodup ∧ ∀ x ∈ C, x < 2 ^ n1 := fun C hC => h1 C (List.mem_cons_of_mem C1 hC)
      have hP2 : ∀ C ∈ P2, C.Nodup := fun C hC => h2 C (List.mem_cons_of_mem C2 hC)
      have hP1disj : ∀ i j, i < P1.length → j < P1.length → i ≠ j →
          ∀ x ∈ P1[i]!, ∀ y ∈ P1[j]!, x ≠ y := fun i j hi hj hij =>
        hdisj (i + 1) (j + 1) (by simp; omega) (by simp; omega) (by omega)
      refine ⟨pairCode_nodup n1 C1 C2 hC1nd hC2nd hC1lt, ih P2 hP1 hP2 hP1disj, ?_⟩
      intro z1 hz1 z2 hz2 heq
      subst heq
      rcases (pairCode_mem n1 C1 C2 z1).mp hz1 with ⟨x1, hx1, x2, _, rfl⟩
      rcases layerCode_mem_idx n1 P1 P2 _ hz2 with ⟨j, hj1, _, y1, hy1, y2, _, heqv⟩
      have hylt : y1 < 2 ^ n1 := (hP1 P1[j]! (getElem_bang_mem P1 j hj1)).2 y1 hy1
      have hxy := (catWord_inj n1 x1 x2 y1 y2 (hC1lt x1 hx1) hylt heqv).1
      exact hdisj 0 (j + 1) (by simp) (by simp; omega) (by omega) x1 hx1 y1 hy1 hxy

theorem layerCode_cwc (n1 n2 k1 k2 : Nat) (P1 P2 : List (List Nat))
    (h1 : IsValidPartition n1 k1 P1) (h2 : IsValidPartition n2 k2 P2) :
    IsValidCWC (n1 + n2) 4 (k1 + k2) (layerCode n1 P1 P2) ∧
    ∀ z ∈ layerCode n1 P1 P2, ∃ x1 x2, x1 < 2 ^ n1 ∧ weightN n1 x1 = k1 ∧
      x2 < 2 ^ n2 ∧ weightN n2 x2 = k2 ∧ z = catWord n1 x1 x2 := by
  rcases h1 with ⟨hcwc1, hdisj1⟩
  rcases h2 with ⟨hcwc2, hdisj2⟩
  have hmem_get1 : ∀ i (hi : i < P1.length), P1[i]! ∈ P1 := fun i hi => getElem_bang_mem P1 i hi
  have hmem_get2 : ∀ i (hi : i < P2.length), P2[i]! ∈ P2 := fun i hi => getElem_bang_mem P2 i hi
  have hnd : (layerCode n1 P1 P2).Nodup :=
    layerCode_nodup n1 P1 P2
      (fun C hC => ⟨(hcwc1 C hC).1, fun x hx => ((hcwc1 C hC).2.1 x hx).1⟩)
      (fun C hC => (hcwc2 C hC).1)
      hdisj1
  have hdecomp : ∀ z ∈ layerCode n1 P1 P2, ∃ x1 x2, x1 < 2 ^ n1 ∧ weightN n1 x1 = k1 ∧
      x2 < 2 ^ n2 ∧ weightN n2 x2 = k2 ∧ z = catWord n1 x1 x2 := by
    intro z hz
    rcases layerCode_mem_idx n1 P1 P2 z hz with ⟨j, hj1, hj2, x1, hx1, x2, hx2, rfl⟩
    have ⟨hx1lt, hx1w⟩ := (hcwc1 _ (hmem_get1 j hj1)).2.1 x1 hx1
    have ⟨hx2lt, hx2w⟩ := (hcwc2 _ (hmem_get2 j hj2)).2.1 x2 hx2
    exact ⟨x1, x2, hx1lt, hx1w, hx2lt, hx2w, rfl⟩
  refine ⟨⟨hnd, ?_, ?_⟩, hdecomp⟩
  · intro z hz
    rcases hdecomp z hz with ⟨x1, x2, hx1lt, hx1w, hx2lt, hx2w, rfl⟩
    exact ⟨catWord_lt n1 n2 x1 x2 hx1lt hx2lt, by rw [catWord_weight n1 n2 x1 x2 hx1lt, hx1w, hx2w]⟩
  · intro u hu v hv huv
    rcases layerCode_mem_idx n1 P1 P2 u hu with ⟨i, hi1, hi2, x1, hx1, x2, hx2, rfl⟩
    rcases layerCode_mem_idx n1 P1 P2 v hv with ⟨j, hj1, hj2, y1, hy1, y2, hy2, rfl⟩
    have ⟨hx1lt, hx1w⟩ := (hcwc1 _ (hmem_get1 i hi1)).2.1 x1 hx1
    have ⟨hx2lt, hx2w⟩ := (hcwc2 _ (hmem_get2 i hi2)).2.1 x2 hx2
    have ⟨hy1lt, hy1w⟩ := (hcwc1 _ (hmem_get1 j hj1)).2.1 y1 hy1
    have ⟨hy2lt, hy2w⟩ := (hcwc2 _ (hmem_get2 j hj2)).2.1 y2 hy2
    rw [catWord_dist n1 n2 x1 x2 y1 y2 hx1lt hy1lt]
    by_cases hij : i = j
    · subst hij
      by_cases h1eq : x1 = y1
      · subst h1eq
        have h2ne : x2 ≠ y2 := fun h => huv (by rw [h])
        have hd2 := (hcwc2 _ (hmem_get2 i hi2)).2.2 x2 hx2 y2 hy2 h2ne
        omega
      · have hd1 := (hcwc1 _ (hmem_get1 i hi1)).2.2 x1 hx1 y1 hy1 h1eq
        omega
    · have h1ne : x1 ≠ y1 := hdisj1 i j hi1 hj1 hij x1 hx1 y1 hy1
      have h2ne : x2 ≠ y2 := hdisj2 i j hi2 hj2 hij x2 hx2 y2 hy2
      have hd1ne0 : hammingDistN n1 x1 y1 ≠ 0 := fun h0 => h1ne (hammingDistN_eq_zero_imp n1 x1 y1 hx1lt hy1lt h0)
      have hd2ne0 : hammingDistN n2 x2 y2 ≠ 0 := fun h0 => h2ne (hammingDistN_eq_zero_imp n2 x2 y2 hx2lt hy2lt h0)
      have hd1par : hammingDistN n1 x1 y1 % 2 = 0 := by rw [hammingDistN_parity, hx1w, hy1w]; omega
      have hd2par : hammingDistN n2 x2 y2 % 2 = 0 := by rw [hammingDistN_parity, hx2w, hy2w]; omega
      omega

-- Combine layers with distinct same-parity left weights k1 into one (n1+n2, 4, w) CWC
structure LayerSpec (n1 n2 w par : Nat) where
  k1 : Nat
  k2 : Nat
  P1 : List (List Nat)
  P2 : List (List Nat)
  hsum : k1 + k2 = w
  hpar : k1 % 2 = par
  hP1 : IsValidPartition n1 k1 P1
  hP2 : IsValidPartition n2 k2 P2

def productCode (n1 n2 w par : Nat) : List (LayerSpec n1 n2 w par) → List Nat
  | [] => []
  | L :: Ls => layerCode n1 L.P1 L.P2 ++ productCode n1 n2 w par Ls

def productSize (n1 n2 w par : Nat) : List (LayerSpec n1 n2 w par) → Nat
  | [] => 0
  | L :: Ls => dotLen (L.P1.map List.length) (L.P2.map List.length) + productSize n1 n2 w par Ls

theorem productCode_len (n1 n2 w par : Nat) : ∀ Ls,
    (productCode n1 n2 w par Ls).length = productSize n1 n2 w par Ls := by
  intro Ls; induction Ls with
  | nil => rfl
  | cons L rest ih => simp [productCode, productSize, List.length_append, layerCode_len, ih]

theorem productCode_mem_layer (n1 n2 w par : Nat) : ∀ Ls z,
    z ∈ productCode n1 n2 w par Ls →
      ∃ L ∈ Ls, ∃ x1 x2, x1 < 2 ^ n1 ∧ weightN n1 x1 = L.k1 ∧
        x2 < 2 ^ n2 ∧ weightN n2 x2 = L.k2 ∧ z = catWord n1 x1 x2 := by
  intro Ls; induction Ls with
  | nil => intro z hz; cases hz
  | cons L rest ih =>
    intro z hz
    simp only [productCode, List.mem_append] at hz
    rcases hz with hL | hrest
    · rcases (layerCode_cwc n1 n2 L.k1 L.k2 L.P1 L.P2 L.hP1 L.hP2).2 z hL with ⟨x1, x2, h⟩
      exact ⟨L, List.mem_cons_self .., x1, x2, h⟩
    · rcases ih z hrest with ⟨L', hL', x1, x2, h⟩
      exact ⟨L', List.mem_cons_of_mem L hL', x1, x2, h⟩

theorem brouwer_etzion_sound (n1 n2 w par : Nat) :
    ∀ Ls : List (LayerSpec n1 n2 w par),
      (Ls.map (fun L => L.k1)).Nodup →
      IsValidCWC (n1 + n2) 4 w (productCode n1 n2 w par Ls) := by
  intro Ls; induction Ls with
  | nil =>
    intro _
    refine ⟨List.nodup_nil, ?_, ?_⟩
    · intro _ h; cases h
    · intro _ h; cases h
  | cons L rest ih =>
    intro hnd
    rw [List.map_cons, List.nodup_cons] at hnd
    have hrest_cwc := ih hnd.2
    have hL_pair := layerCode_cwc n1 n2 L.k1 L.k2 L.P1 L.P2 L.hP1 L.hP2
    have hL_cwc : IsValidCWC (n1 + n2) 4 w (layerCode n1 L.P1 L.P2) :=
      isValidCWC_w_eq (n1 + n2) 4 (L.k1 + L.k2) w _ L.hsum hL_pair.1
    have hcross : ∀ u ∈ layerCode n1 L.P1 L.P2, ∀ v ∈ productCode n1 n2 w par rest,
        u ≠ v ∧ 4 ≤ hammingDistN (n1 + n2) u v := by
      intro u hu v hv
      rcases hL_pair.2 u hu with ⟨x1, x2, hx1lt, hx1w, _, hx2w, rfl⟩
      rcases productCode_mem_layer n1 n2 w par rest v hv with ⟨L', hL', y1, y2, hy1lt, hy1w, _, hy2w, rfl⟩
      have hkne : L.k1 ≠ L'.k1 := fun h => hnd.1 (List.mem_map.mpr ⟨L', hL', h.symm⟩)
      have hpar1 : L.k1 % 2 = L'.k1 % 2 := by rw [L.hpar, L'.hpar]
      have hsum1 : L.k1 + L.k2 = L'.k1 + L'.k2 := by rw [L.hsum, L'.hsum]
      have hd1_a := weightN_triangle n1 x1 y1
      have hd1_b := weightN_triangle n1 y1 x1
      rw [hammingDistN_symm] at hd1_b
      have hd2_a := weightN_triangle n2 x2 y2
      have hd2_b := weightN_triangle n2 y2 x2
      rw [hammingDistN_symm] at hd2_b
      have hdist : 4 ≤ hammingDistN (n1 + n2) (catWord n1 x1 x2) (catWord n1 y1 y2) := by
        rw [catWord_dist n1 n2 x1 x2 y1 y2 hx1lt hy1lt]; omega
      exact ⟨fun heq => by rw [heq, hammingDistN_self] at hdist; omega, hdist⟩
    refine ⟨?_, ?_, ?_⟩
    · simp only [productCode, List.nodup_append]
      exact ⟨hL_cwc.1, hrest_cwc.1, fun z1 hz1 z2 hz2 => (hcross z1 hz1 z2 hz2).1⟩
    · intro z hz
      simp only [productCode, List.mem_append] at hz
      rcases hz with h1 | h2
      · exact hL_cwc.2.1 z h1
      · exact hrest_cwc.2.1 z h2
    · intro u hu v hv huv
      simp only [productCode, List.mem_append] at hu hv
      rcases hu with hu1 | hu2 <;> rcases hv with hv1 | hv2
      · exact hL_cwc.2.2 u hu1 v hv1 huv
      · exact (hcross u hu1 v hv2).2
      · rw [hammingDistN_symm]; exact (hcross v hv1 u hu2).2
      · exact hrest_cwc.2.2 u hu2 v hv2 huv

end BrouwerCwcD4
