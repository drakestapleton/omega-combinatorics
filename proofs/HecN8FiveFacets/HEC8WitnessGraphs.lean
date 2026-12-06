import HECArbitraryGraph

namespace HEC8WitnessGraphs
open HECArbitraryGraph

def f255 (k : Nat) : Fin 255 := ⟨k % 255, Nat.mod_lt _ (by omega)⟩
def f9 (k : Nat) : Fin 9 := ⟨k % 9, Nat.mod_lt _ (by omega)⟩
def rayOf (pack : Nat) (s : Fin 255) : Nat := (pack >>> (4 * s.val)) % 16
def sigOf (pack : Nat) (s : Fin 255) : Fin 255 := f255 ((pack >>> (8 * s.val)) % 256)
def piOf (pack : Nat) (i : Fin 9) : Fin 9 := f9 ((pack >>> (4 * i.val)) % 16)

/-- Canonical 255-subset bitmask ordering for N=8 (lexicographic by cardinality 1..8). -/
def subset8Mask_pack : Nat := 126236363555118568463352633896788844168195061124888528862875575087640536814586260001183967885571706015757664140638422382388500176833429194770895624629473250730030610453381871427368309751777752399310092823194073049472510580486939765286979729239533290323050040252636084090453005749753595536023229172814053915960833161175216539707542454407516353907705146885944793290152473031215941618328405621237695241252784343727348626901002854459286972333967308261781665709539336518852440077754615411807145925764084713454679136290269865443781659140708777712445790273346128773593008922284601391354406634935809227827527603103778210305
def subset8Mask (s : Fin 255) : Nat := (subset8Mask_pack >>> (8 * s.val)) % 256

def subset8 (s : Fin 255) (p : Fin 8) : Bool := (subset8Mask s).testBit p.val

/-- Exact textbook definition of a realized N=8 (9-party) holographic graph entropy vector:
    there exists a finite weighted graph `(Fin K, w, bdry)` whose exact global min-cut
    weight (`IsMinCut`) equals `v s` for EVERY ONE of the 255 nonempty party subsets `s`. -/
def RealizedHEC8Vector (v : Fin 255 → Nat) : Prop :=
  ∃ (K : Nat) (w : Fin K → Fin K → Nat) (bdry : Fin 9 → Fin K),
    ∀ s : Fin 255, ∃ U : Fin K → Bool,
      IsMinCut (List.finRange K) w bdry (subset8 s) U ∧
      cutWeight (List.finRange K) w U = v s

def pushBit (b : Bool) (hi : Nat) : Nat := hi * 2 + if b then 1 else 0

theorem testBit_pushBit_zero (b : Bool) (hi : Nat) : (pushBit b hi).testBit 0 = b := by
  cases b <;> simp [pushBit, Nat.testBit, Nat.shiftRight_zero]

theorem testBit_pushBit_succ (b : Bool) (hi k : Nat) : (pushBit b hi).testBit (k + 1) = hi.testBit k := by
  cases b
  · simp only [pushBit, Bool.false_eq_true, ↓reduceIte, Nat.add_zero, Nat.testBit_succ]
    have hdiv : hi * 2 / 2 = hi := Nat.mul_div_cancel hi (by omega)
    rw [hdiv]
  · simp only [pushBit, ↓reduceIte, Nat.testBit_succ]
    have hdiv : (hi * 2 + 1) / 2 = hi := by omega
    rw [hdiv]

def bitOf8 (m i : Nat) : Bool := if i < 8 then m.testBit i else false

theorem bitOf8_eq_fullInd (m : Nat) (i : Fin 9) :
    bitOf8 m i.val = fullInd (fun q : Fin 8 => m.testBit q.val) i := by
  simp only [bitOf8, fullInd]
  by_cases h : i.val < 8 <;> simp [h]

/-- Hoisted 9-party permutation mask packer (unpacks `π_inv` once instead of 255x per row). -/
def permMask8Fast (q0 q1 q2 q3 q4 q5 q6 q7 q8 m : Nat) : Nat :=
  let fl := bitOf8 m q8
  pushBit (bitOf8 m q0 != fl)
   (pushBit (bitOf8 m q1 != fl)
    (pushBit (bitOf8 m q2 != fl)
     (pushBit (bitOf8 m q3 != fl)
      (pushBit (bitOf8 m q4 != fl)
       (pushBit (bitOf8 m q5 != fl)
        (pushBit (bitOf8 m q6 != fl)
         (pushBit (bitOf8 m q7 != fl) 0)))))))

/-- Pack all 8 permuted subset bits into ONE 8-bit `Nat` for 10x faster `S_9` permutation checks. -/
def permMask8 (π_inv : Fin 9 → Fin 9) (m : Nat) : Nat :=
  permMask8Fast (π_inv ⟨0, by omega⟩).val (π_inv ⟨1, by omega⟩).val (π_inv ⟨2, by omega⟩).val
    (π_inv ⟨3, by omega⟩).val (π_inv ⟨4, by omega⟩).val (π_inv ⟨5, by omega⟩).val
    (π_inv ⟨6, by omega⟩).val (π_inv ⟨7, by omega⟩).val (π_inv ⟨8, by omega⟩).val m

theorem testBit_permMask8 (π_inv : Fin 9 → Fin 9) (m : Nat) (p : Fin 8) :
    (permMask8 π_inv m).testBit p.val = permSubset π_inv (fun q => m.testBit q.val) p := by
  rcases p with ⟨pv, hp⟩
  simp only [permMask8, permMask8Fast, permSubset, Fin.last]
  match pv with
  | 0 => rw [testBit_pushBit_zero, bitOf8_eq_fullInd, bitOf8_eq_fullInd]; rfl
  | 1 => rw [testBit_pushBit_succ, testBit_pushBit_zero, bitOf8_eq_fullInd, bitOf8_eq_fullInd]; rfl
  | 2 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf8_eq_fullInd, bitOf8_eq_fullInd]; rfl
  | 3 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf8_eq_fullInd, bitOf8_eq_fullInd]; rfl
  | 4 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf8_eq_fullInd, bitOf8_eq_fullInd]; rfl
  | 5 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf8_eq_fullInd, bitOf8_eq_fullInd]; rfl
  | 6 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf8_eq_fullInd, bitOf8_eq_fullInd]; rfl
  | 7 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf8_eq_fullInd, bitOf8_eq_fullInd]; rfl
  | _ + 8 => omega

/-- `S_9` boundary-relabeling preserves `RealizedHEC8Vector` via fast 8-bit mask equality! -/
theorem realized8_permute (v : Fin 255 → Nat) (hv : RealizedHEC8Vector v)
    (π π_inv : Fin 9 → Fin 9) (σ : Fin 255 → Fin 255)
    (h_l : allFinAux 9 (fun i => decide (π_inv (π i) = i)) 9 (Nat.le_refl 9) = true)
    (h_r : allFinAux 9 (fun j => decide (π (π_inv j) = j)) 9 (Nat.le_refl 9) = true)
    (h_σ : allFin255 (fun s => decide (subset8Mask (σ s) = permMask8 π_inv (subset8Mask s))) = true) :
    RealizedHEC8Vector (fun s => v (σ s)) := by
  rcases hv with ⟨K, w, bdry, hmin⟩
  have hL : ∀ i, π_inv (π i) = i := fun i =>
    of_decide_eq_true (allFinAux_sound 9 _ 9 (Nat.le_refl 9) h_l i i.isLt)
  have hR : ∀ j, π (π_inv j) = j := fun j =>
    of_decide_eq_true (allFinAux_sound 9 _ 9 (Nat.le_refl 9) h_r j j.isLt)
  refine ⟨K, w, fun i => bdry (π i), fun s => ?_⟩
  rcases hmin (σ s) with ⟨U, hUmin, hUwt⟩
  have hsub : subset8 (σ s) = permSubset π_inv (subset8 s) := by
    have hm : subset8Mask (σ s) = permMask8 π_inv (subset8Mask s) :=
      of_decide_eq_true (allFin255_sound _ h_σ s)
    funext p
    simp only [subset8, hm]
    exact testBit_permMask8 π_inv (subset8Mask s) p
  rw [hsub] at hUmin
  refine ⟨fun u => U u != fullInd (subset8 s) (π_inv (Fin.last 8)), ?_, ?_⟩
  · exact isMinCut_permute_bdry (List.finRange K) w bdry π π_inv hL hR (subset8 s) U hUmin
  · rw [cutWeight_xor_const]
    exact hUwt

/-! ### Exact Closed-Form Min-Cut Theorems for 9-Party Bell Pair (`K=9`) and 9-Party Stars (`K=10`) -/

theorem listSum_nat_eq {α : Type v} (f : α → Nat) :
    ∀ (l : List α), listSum f l = natListSum f l
  | [] => rfl
  | a :: l => by
    simp only [listSum, natListSum, listSum_nat_eq f l]
    rfl

def w_bell9 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 1 => 1
  | 1, 0 => 1
  | _, _ => 0

theorem cutWeight_bell9 (U : Fin 9 → Bool) :
    cutWeight (List.finRange 9) w_bell9 U = if U 0 != U 1 then 1 else 0 := by
  have hop : orderedPairs (List.finRange 9) = [(⟨0,by omega⟩,⟨1,by omega⟩),(⟨0,by omega⟩,⟨2,by omega⟩),(⟨0,by omega⟩,⟨3,by omega⟩),(⟨0,by omega⟩,⟨4,by omega⟩),(⟨0,by omega⟩,⟨5,by omega⟩),(⟨0,by omega⟩,⟨6,by omega⟩),(⟨0,by omega⟩,⟨7,by omega⟩),(⟨0,by omega⟩,⟨8,by omega⟩),(⟨1,by omega⟩,⟨2,by omega⟩),(⟨1,by omega⟩,⟨3,by omega⟩),(⟨1,by omega⟩,⟨4,by omega⟩),(⟨1,by omega⟩,⟨5,by omega⟩),(⟨1,by omega⟩,⟨6,by omega⟩),(⟨1,by omega⟩,⟨7,by omega⟩),(⟨1,by omega⟩,⟨8,by omega⟩),(⟨2,by omega⟩,⟨3,by omega⟩),(⟨2,by omega⟩,⟨4,by omega⟩),(⟨2,by omega⟩,⟨5,by omega⟩),(⟨2,by omega⟩,⟨6,by omega⟩),(⟨2,by omega⟩,⟨7,by omega⟩),(⟨2,by omega⟩,⟨8,by omega⟩),(⟨3,by omega⟩,⟨4,by omega⟩),(⟨3,by omega⟩,⟨5,by omega⟩),(⟨3,by omega⟩,⟨6,by omega⟩),(⟨3,by omega⟩,⟨7,by omega⟩),(⟨3,by omega⟩,⟨8,by omega⟩),(⟨4,by omega⟩,⟨5,by omega⟩),(⟨4,by omega⟩,⟨6,by omega⟩),(⟨4,by omega⟩,⟨7,by omega⟩),(⟨4,by omega⟩,⟨8,by omega⟩),(⟨5,by omega⟩,⟨6,by omega⟩),(⟨5,by omega⟩,⟨7,by omega⟩),(⟨5,by omega⟩,⟨8,by omega⟩),(⟨6,by omega⟩,⟨7,by omega⟩),(⟨6,by omega⟩,⟨8,by omega⟩),(⟨7,by omega⟩,⟨8,by omega⟩)] := rfl
  unfold cutWeight
  rw [hop, listSum_nat_eq]
  simp only [natListSum, w_bell9, ozero, OrderedAddCommMonoid.zero, ite_self, Nat.add_zero]
  rfl

theorem bell9_certified (ray : Fin 255 → Nat)
    (h : allFin255 (fun s => decide ((if (subset8Mask s).testBit 0 != (subset8Mask s).testBit 1 then 1 else 0) = ray s)) = true) :
    RealizedHEC8Vector ray := by
  refine ⟨9, w_bell9, fun i => i, fun s => ?_⟩
  let U : Fin 9 → Bool := fun u => if hu : u.val < 8 then subset8 s ⟨u.val, hu⟩ else false
  refine ⟨U, ⟨⟨fun p => by simp [U, p.isLt], rfl⟩, fun C hC => ?_⟩, ?_⟩
  · rw [cutWeight_bell9, cutWeight_bell9]
    have hU0 : U 0 = subset8 s ⟨0, by omega⟩ := rfl
    have hU1 : U 1 = subset8 s ⟨1, by omega⟩ := rfl
    have hC0 : C 0 = subset8 s ⟨0, by omega⟩ := hC.1 ⟨0, by omega⟩
    have hC1 : C 1 = subset8 s ⟨1, by omega⟩ := hC.1 ⟨1, by omega⟩
    rw [hU0, hU1, hC0, hC1]
    exact Nat.le_refl _
  · rw [cutWeight_bell9]
    have hU0 : U 0 = (subset8Mask s).testBit 0 := rfl
    have hU1 : U 1 = (subset8Mask s).testBit 1 := rfl
    rw [hU0, hU1]
    exact of_decide_eq_true (allFin255_sound _ h s)

def starW9 (w0 w1 w2 w3 w4 w5 w6 w7 w8 : Nat) (u v : Fin 10) : Nat :=
  match u.val, v.val with
  | 0, 9 => w0 | 9, 0 => w0
  | 1, 9 => w1 | 9, 1 => w1
  | 2, 9 => w2 | 9, 2 => w2
  | 3, 9 => w3 | 9, 3 => w3
  | 4, 9 => w4 | 9, 4 => w4
  | 5, 9 => w5 | 9, 5 => w5
  | 6, 9 => w6 | 9, 6 => w6
  | 7, 9 => w7 | 9, 7 => w7
  | 8, 9 => w8 | 9, 8 => w8
  | _, _ => 0

def star9CutVal (w0 w1 w2 w3 w4 w5 w6 w7 w8 : Nat) (U : Fin 10 → Bool) : Nat :=
  (if U 0 != U 9 then w0 else 0) +
  ((if U 1 != U 9 then w1 else 0) +
  ((if U 2 != U 9 then w2 else 0) +
  ((if U 3 != U 9 then w3 else 0) +
  ((if U 4 != U 9 then w4 else 0) +
  ((if U 5 != U 9 then w5 else 0) +
  ((if U 6 != U 9 then w6 else 0) +
  ((if U 7 != U 9 then w7 else 0) +
  (if U 8 != U 9 then w8 else 0))))))))

theorem cutWeight_starW9 (w0 w1 w2 w3 w4 w5 w6 w7 w8 : Nat) (U : Fin 10 → Bool) :
    cutWeight (List.finRange 10) (starW9 w0 w1 w2 w3 w4 w5 w6 w7 w8) U =
    star9CutVal w0 w1 w2 w3 w4 w5 w6 w7 w8 U := by
  have hop : orderedPairs (List.finRange 10) = [(⟨0,by omega⟩,⟨1,by omega⟩),(⟨0,by omega⟩,⟨2,by omega⟩),(⟨0,by omega⟩,⟨3,by omega⟩),(⟨0,by omega⟩,⟨4,by omega⟩),(⟨0,by omega⟩,⟨5,by omega⟩),(⟨0,by omega⟩,⟨6,by omega⟩),(⟨0,by omega⟩,⟨7,by omega⟩),(⟨0,by omega⟩,⟨8,by omega⟩),(⟨0,by omega⟩,⟨9,by omega⟩),(⟨1,by omega⟩,⟨2,by omega⟩),(⟨1,by omega⟩,⟨3,by omega⟩),(⟨1,by omega⟩,⟨4,by omega⟩),(⟨1,by omega⟩,⟨5,by omega⟩),(⟨1,by omega⟩,⟨6,by omega⟩),(⟨1,by omega⟩,⟨7,by omega⟩),(⟨1,by omega⟩,⟨8,by omega⟩),(⟨1,by omega⟩,⟨9,by omega⟩),(⟨2,by omega⟩,⟨3,by omega⟩),(⟨2,by omega⟩,⟨4,by omega⟩),(⟨2,by omega⟩,⟨5,by omega⟩),(⟨2,by omega⟩,⟨6,by omega⟩),(⟨2,by omega⟩,⟨7,by omega⟩),(⟨2,by omega⟩,⟨8,by omega⟩),(⟨2,by omega⟩,⟨9,by omega⟩),(⟨3,by omega⟩,⟨4,by omega⟩),(⟨3,by omega⟩,⟨5,by omega⟩),(⟨3,by omega⟩,⟨6,by omega⟩),(⟨3,by omega⟩,⟨7,by omega⟩),(⟨3,by omega⟩,⟨8,by omega⟩),(⟨3,by omega⟩,⟨9,by omega⟩),(⟨4,by omega⟩,⟨5,by omega⟩),(⟨4,by omega⟩,⟨6,by omega⟩),(⟨4,by omega⟩,⟨7,by omega⟩),(⟨4,by omega⟩,⟨8,by omega⟩),(⟨4,by omega⟩,⟨9,by omega⟩),(⟨5,by omega⟩,⟨6,by omega⟩),(⟨5,by omega⟩,⟨7,by omega⟩),(⟨5,by omega⟩,⟨8,by omega⟩),(⟨5,by omega⟩,⟨9,by omega⟩),(⟨6,by omega⟩,⟨7,by omega⟩),(⟨6,by omega⟩,⟨8,by omega⟩),(⟨6,by omega⟩,⟨9,by omega⟩),(⟨7,by omega⟩,⟨8,by omega⟩),(⟨7,by omega⟩,⟨9,by omega⟩),(⟨8,by omega⟩,⟨9,by omega⟩)] := rfl
  unfold cutWeight star9CutVal
  rw [hop, listSum_nat_eq]
  simp only [natListSum, starW9, ozero, OrderedAddCommMonoid.zero, ite_self, Nat.add_zero, Nat.zero_add]
  rfl

def star9Cut0 (w0 w1 w2 w3 w4 w5 w6 w7 : Nat) (m : Nat) : Nat :=
  (if m.testBit 0 then w0 else 0) +
  ((if m.testBit 1 then w1 else 0) +
  ((if m.testBit 2 then w2 else 0) +
  ((if m.testBit 3 then w3 else 0) +
  ((if m.testBit 4 then w4 else 0) +
  ((if m.testBit 5 then w5 else 0) +
  ((if m.testBit 6 then w6 else 0) +
  (if m.testBit 7 then w7 else 0)))))))

def star9Cut1 (w0 w1 w2 w3 w4 w5 w6 w7 w8 : Nat) (m : Nat) : Nat :=
  (if !m.testBit 0 then w0 else 0) +
  ((if !m.testBit 1 then w1 else 0) +
  ((if !m.testBit 2 then w2 else 0) +
  ((if !m.testBit 3 then w3 else 0) +
  ((if !m.testBit 4 then w4 else 0) +
  ((if !m.testBit 5 then w5 else 0) +
  ((if !m.testBit 6 then w6 else 0) +
  ((if !m.testBit 7 then w7 else 0) + w8)))))))

def star9MinVal (w0 w1 w2 w3 w4 w5 w6 w7 w8 : Nat) (m : Nat) : Nat :=
  let c0 := star9Cut0 w0 w1 w2 w3 w4 w5 w6 w7 m
  let c1 := star9Cut1 w0 w1 w2 w3 w4 w5 w6 w7 w8 m
  if c0 ≤ c1 then c0 else c1

theorem star9_certified (w0 w1 w2 w3 w4 w5 w6 w7 w8 : Nat) (ray : Fin 255 → Nat)
    (h : allFin255 (fun s => decide (star9MinVal w0 w1 w2 w3 w4 w5 w6 w7 w8 (subset8Mask s) = ray s)) = true) :
    RealizedHEC8Vector ray := by
  refine ⟨10, starW9 w0 w1 w2 w3 w4 w5 w6 w7 w8, bdryPrefix 8 1, fun s => ?_⟩
  let m := subset8Mask s
  let c0 := star9Cut0 w0 w1 w2 w3 w4 w5 w6 w7 m
  let c1 := star9Cut1 w0 w1 w2 w3 w4 w5 w6 w7 w8 m
  let bOpt : Bool := decide (c1 < c0)
  let U : Fin 10 → Bool := fun u => if hu : u.val < 8 then subset8 s ⟨u.val, hu⟩ else if u.val = 8 then false else bOpt
  have hU_adm : Admissible (bdryPrefix 8 1) (subset8 s) U := ⟨fun p => by simp [U, bdryPrefix, p.isLt], rfl⟩
  have hC_eval : ∀ (C : Fin 10 → Bool), Admissible (bdryPrefix 8 1) (subset8 s) C →
      cutWeight (List.finRange 10) (starW9 w0 w1 w2 w3 w4 w5 w6 w7 w8) C = if C 9 then c1 else c0 := by
    intro C hC
    rw [cutWeight_starW9, star9CutVal]
    have h0 : C 0 = m.testBit 0 := hC.1 ⟨0, by omega⟩
    have h1 : C 1 = m.testBit 1 := hC.1 ⟨1, by omega⟩
    have h2 : C 2 = m.testBit 2 := hC.1 ⟨2, by omega⟩
    have h3 : C 3 = m.testBit 3 := hC.1 ⟨3, by omega⟩
    have h4 : C 4 = m.testBit 4 := hC.1 ⟨4, by omega⟩
    have h5 : C 5 = m.testBit 5 := hC.1 ⟨5, by omega⟩
    have h6 : C 6 = m.testBit 6 := hC.1 ⟨6, by omega⟩
    have h7 : C 7 = m.testBit 7 := hC.1 ⟨7, by omega⟩
    have h8 : C 8 = false := hC.2
    rw [h0, h1, h2, h3, h4, h5, h6, h7, h8]
    cases C 9
    · simp [c0, star9Cut0]
    · simp [c1, star9Cut1]
  have hU_wt : cutWeight (List.finRange 10) (starW9 w0 w1 w2 w3 w4 w5 w6 w7 w8) U = if c0 ≤ c1 then c0 else c1 := by
    rw [hC_eval U hU_adm]
    have hU9 : U 9 = bOpt := rfl
    rw [hU9]
    by_cases hle : c0 ≤ c1
    · have hnot : ¬ (c1 < c0) := by omega
      simp [bOpt, hle, hnot]
    · have hlt : c1 < c0 := by omega
      simp [bOpt, hle, hlt]
  refine ⟨U, ⟨hU_adm, fun C hC => ?_⟩, ?_⟩
  · rw [hU_wt, hC_eval C hC]
    change (if c0 ≤ c1 then c0 else c1) ≤ (if C 9 then c1 else c0)
    cases C 9 <;> by_cases hle : c0 ≤ c1 <;> simp [hle] <;> omega
  · rw [hU_wt]
    have hs := of_decide_eq_true (allFin255_sound _ h s)
    simpa [star9MinVal, m, c0, c1] using hs

/-! ### Base Graph 0: `bell_ab` (K = 9 = 9 + 0 bulk vertices) -/
def ray_base0_pack : Nat := 46632054585427600633329973410528404539457207863087790502274023565741395584666711161522516970669454935397792745699794186031084005258353522958310457493133936278865525473339290563910366985298794159190973819651889117690352064247256329310498259061212639518385331403022256338552390469422556614380828578614870033
def ray_base0 (s : Fin 255) : Nat := rayOf ray_base0_pack s
theorem realized_base0 : RealizedHEC8Vector ray_base0 := bell9_certified ray_base0 rfl

/-! ### Base Graph 1: `star4_1111` (K = 10 = 9 + 1 bulk vertices) -/
def ray_base1_pack : Nat := 46814211069765256593215405876071377449631074751462319867830360062747261152527116829753585195244288149514092770161986972728311024870627814786291317015811102844100212403399415969787113649094140375027815760049608906717974678701207120875569634804688796660364747252989110302248327269580990814012342604373430545
def ray_base1 (s : Fin 255) : Nat := rayOf ray_base1_pack s
theorem realized_base1 : RealizedHEC8Vector ray_base1 := star9_certified 1 1 1 1 0 0 0 0 0 ray_base1 rfl

/-! ### Base Graph 2: `star5_11112` (K = 10 = 9 + 1 bulk vertices) -/
def ray_base2_pack : Nat := 46815550455529229028437831872237694590874618921699708828321757133137792216222661889879840123572387676060339134856343188658384486445268926197555077696201850713007871833248779280284782205962745454730110566085354035485036558183882901013283656250663540454970107627264288076388327678660883235265916505753260305
def ray_base2 (s : Fin 255) : Nat := rayOf ray_base2_pack s
theorem realized_base2 : RealizedHEC8Vector ray_base2 := star9_certified 1 1 1 1 2 0 0 0 0 ray_base2 rfl

/-! ### Base Graph 3: `star6_111113` (K = 10 = 9 + 1 bulk vertices) -/
def ray_base3_pack : Nat := 46815006330062615226628721311295128344723280852612192062850884192996083160004454826806733741607744598329645979566893993508577422833853499206738463623873483329782146532808621108897934201176150436062243119521949037564224794338348174055300499802481174521710862525819678874936472492251403877687951297357091089
def ray_base3 (s : Fin 255) : Nat := rayOf ray_base3_pack s
theorem realized_base3 : RealizedHEC8Vector ray_base3 := star9_certified 1 1 1 1 1 3 0 0 0 ray_base3 rfl

/-! ### Base Graph 4: `star8_11111111` (K = 10 = 9 + 1 bulk vertices) -/
def ray_base4_pack : Nat := 46814925397939425974256272474856855948100006948026131823471888646081902791396841723093769071521005067861152516728210797802413886096270835263959671093958808827242750090680342907005803234816545520208603090860585609116188820521709204614084529453325610436191533899575064645726435377663655557737913202433397009
def ray_base4 (s : Fin 255) : Nat := rayOf ray_base4_pack s
theorem realized_base4 : RealizedHEC8Vector ray_base4 := star9_certified 1 1 1 1 1 1 1 1 0 ray_base4 rfl

/-! ### Base Graph 5: `star8_11111113` (K = 10 = 9 + 1 bulk vertices) -/
def ray_base5_pack : Nat := 46814925724937903506589090449953576240612652403563943738951217534585940527593016848245928188865127570358273907939388590251762674871269829777643242879942361119933550639266601943732609460784175303473025639294840016843603645566002994788576917565569345006854004420279166324114364578449598544831137427703795985
def ray_base5 (s : Fin 255) : Nat := rayOf ray_base5_pack s
theorem realized_base5 : RealizedHEC8Vector ray_base5 := star9_certified 1 1 1 1 1 1 1 3 0 ray_base5 rfl

def baseRay8 (g : Fin 6) : Fin 255 → Nat :=
  match g.val with
  | 0 => ray_base0
  | 1 => ray_base1
  | 2 => ray_base2
  | 3 => ray_base3
  | 4 => ray_base4
  | 5 => ray_base5
  | _ => ray_base0

theorem baseRay8_realized (g : Fin 6) : RealizedHEC8Vector (baseRay8 g) := by
  rcases g with ⟨gv, hlt⟩
  match gv with
  | 0 => exact realized_base0
  | 1 => exact realized_base1
  | 2 => exact realized_base2
  | 3 => exact realized_base3
  | 4 => exact realized_base4
  | 5 => exact realized_base5
  | _ + 6 => omega

/-- One-liner packed-integer certificate for any `S_9`-permuted base graph ray (hoisted `piInv`!). -/
theorem realized8_permute_pack (bid : Fin 6) (r_pack pi_pack piInv_pack sig_pack : Nat)
    (h_eq : allFin255 (fun s => decide (rayOf r_pack s = baseRay8 bid (sigOf sig_pack s))) = true)
    (h_l : allFinAux 9 (fun i => decide (piOf piInv_pack (piOf pi_pack i) = i)) 9 (Nat.le_refl 9) = true)
    (h_r : allFinAux 9 (fun j => decide (piOf pi_pack (piOf piInv_pack j) = j)) 9 (Nat.le_refl 9) = true)
    (h_σ : let q0 := (piInv_pack % 16) % 9
           let q1 := ((piInv_pack >>> 4) % 16) % 9
           let q2 := ((piInv_pack >>> 8) % 16) % 9
           let q3 := ((piInv_pack >>> 12) % 16) % 9
           let q4 := ((piInv_pack >>> 16) % 16) % 9
           let q5 := ((piInv_pack >>> 20) % 16) % 9
           let q6 := ((piInv_pack >>> 24) % 16) % 9
           let q7 := ((piInv_pack >>> 28) % 16) % 9
           let q8 := ((piInv_pack >>> 32) % 16) % 9
           allFin255 (fun s => decide (subset8Mask (sigOf sig_pack s) = permMask8Fast q0 q1 q2 q3 q4 q5 q6 q7 q8 (subset8Mask s))) = true) :
    RealizedHEC8Vector (rayOf r_pack) := by
  have hfn : rayOf r_pack = fun s => baseRay8 bid (sigOf sig_pack s) := by
    funext s; exact of_decide_eq_true (allFin255_sound _ h_eq s)
  rw [hfn]
  exact realized8_permute _ (baseRay8_realized bid) (piOf pi_pack) (piOf piInv_pack) (sigOf sig_pack) h_l h_r h_σ

/-! ### Exact Bridge Between 255-Vector `facetVec` and Split Contraction Form `(I_idx, α, J_idx)` -/

def checkFacetSplit255 {m n : Nat}
    (facetVec : Fin 255 → Int) (I_idx : Fin m → Fin 255) (α : Fin m → Nat) (J_idx : Fin n → Fin 255) : Bool :=
  allFin255 (fun s =>
    decide (facetVec s =
      (natSumFin (fun i : Fin m => if I_idx i = s then α i else 0) : Int) -
      (natSumFin (fun j : Fin n => if J_idx j = s then 1 else 0) : Int)))

theorem intListSum_sub {α : Type v} (f g : α → Int) :
    ∀ (l : List α), intListSum (fun x => f x - g x) l = intListSum f l - intListSum g l
  | [] => rfl
  | a :: l => by
    simp only [intListSum, intListSum_sub f g l]
    omega

theorem facetVec255_split_eq {m n : Nat}
    (facetVec : Fin 255 → Int) (I_idx : Fin m → Fin 255) (α : Fin m → Nat) (J_idx : Fin n → Fin 255)
    (h_eq : checkFacetSplit255 facetVec I_idx α J_idx = true)
    (S : Fin 255 → Int) :
    intListSum (fun s : Fin 255 => facetVec s * S s) (List.finRange 255) =
    intListSum (fun i : Fin m => (α i : Int) * S (I_idx i)) (List.finRange m) -
    intListSum (fun j : Fin n => S (J_idx j)) (List.finRange n) := by
  have hcoord : ∀ s : Fin 255,
      facetVec s =
      intListSum (fun i : Fin m => if I_idx i = s then (α i : Int) else 0) (List.finRange m) -
      intListSum (fun j : Fin n => if J_idx j = s then (1 : Int) else 0) (List.finRange n) := by
    intro s
    have hs := of_decide_eq_true (allFin255_sound _ h_eq s)
    rw [hs, natSumFin_eq_natListSum, natSumFin_eq_natListSum, ← intListSum_ofNat, ← intListSum_ofNat]
    congr 1
    · apply intListSum_congr; intro i _; by_cases h : I_idx i = s <;> simp [h]
    · apply intListSum_congr; intro j _; by_cases h : J_idx j = s <;> simp [h]
  have h1 :
      intListSum (fun s : Fin 255 => facetVec s * S s) (List.finRange 255) =
      intListSum (fun s : Fin 255 =>
        intListSum (fun i : Fin m => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange m)) (List.finRange 255) -
      intListSum (fun s : Fin 255 =>
        intListSum (fun j : Fin n => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange n)) (List.finRange 255) := by
    rw [← intListSum_sub]
    apply intListSum_congr
    intro s _
    rw [hcoord s, Int.sub_mul, ← intListSum_mul_right, ← intListSum_mul_right]
  rw [h1]
  congr 1
  · rw [intListSum_swap]
    apply intListSum_congr; intro i _
    have hcon :
        intListSum (fun s : Fin 255 => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange 255) =
        intListSum (fun s : Fin 255 => if s = I_idx i then (α i : Int) * S (I_idx i) else 0) (List.finRange 255) := by
      apply intListSum_congr; intro s _
      by_cases h : s = I_idx i
      · subst h; simp
      · have h' : I_idx i ≠ s := Ne.symm h
        simp [h, h']
    rw [hcon]
    exact intListSum_single_fin (I_idx i) ((α i : Int) * S (I_idx i))
  · rw [intListSum_swap]
    apply intListSum_congr; intro j _
    have hcon :
        intListSum (fun s : Fin 255 => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange 255) =
        intListSum (fun s : Fin 255 => if s = J_idx j then S (J_idx j) else 0) (List.finRange 255) := by
      apply intListSum_congr; intro s _
      by_cases h : s = J_idx j
      · subst h; simp
      · have h' : J_idx j ≠ s := Ne.symm h
        simp [h, h']
    rw [hcon]
    exact intListSum_single_fin (J_idx j) (S (J_idx j))

theorem nsmul_nat_eq (k x : Nat) : nsmul k x = k * x := by
  induction k with
  | zero => simp [nsmul]; rfl
  | succ k ih =>
    simp only [nsmul, ih]
    change x + k * x = (k + 1) * x
    rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]

/-- **ZERO-GAP UNIVERSAL GRAPH VALIDITY DIRECTLY ON THE 255-VECTOR `facetVec` (N = 8 / 9-PARTY):**
    For EVERY finite vertex type `V`, finite vertex list `verts`, nonnegative integer edge weights `w`,
    9-party boundary assignment `bdry`, and global min-cuts `M s` (`s : Fin 255`),
    `0 ≤ ∑_{s < 255} facetVec s * cutWeight(M s)`! -/
theorem facetVec255_valid_all_finite_graphs_nat {m n nibs : Nat} (hn : n ≤ 4 * nibs)
    (facetVec : Fin 255 → Int) (I_idx : Fin m → Fin 255) (α : Fin m → Nat) (J_idx : Fin n → Fin 255)
    (h_split : checkFacetSplit255 facetVec I_idx α J_idx = true)
    (t : BTree m)
    (h_bnd : t.checkBound (2 ^ n) = true)
    (h_edges : t.checkAllEdges nibs (fun i => if hi : i < m then α ⟨i, hi⟩ else 0) = true)
    (h_zero : t.get 0 = 0)
    (h_bdry : allFinAux 8 (fun p =>
      decide (t.get (occBitVec (fun i => subset8 (I_idx i)) p) =
              (occBitVec (fun j => subset8 (J_idx j)) p).toNat)) 8 (Nat.le_refl 8) = true) :
    ∀ {V : Type u} (verts : List V) (w : V → V → Nat) (bdry : Fin 9 → V)
      (M : Fin 255 → (V → Bool)),
      (∀ s : Fin 255, IsMinCut verts w bdry (subset8 s) (M s)) →
      0 ≤ intListSum (fun s : Fin 255 => facetVec s * Int.ofNat (cutWeight verts w (M s))) (List.finRange 255) := by
  intro V verts w bdry M hM
  have hb : ∀ p : Fin 8,
      t.get (occBitVec (fun i => subset8 (I_idx i)) p) =
      (occBitVec (fun j => subset8 (J_idx j)) p).toNat := fun p =>
    of_decide_eq_true (allFinAux_sound 8 _ 8 (Nat.le_refl 8) h_bdry p p.isLt)
  have hcontr := btree_contraction_soundness hn verts w (fun _ _ => Nat.zero_le _) bdry
    (fun i => subset8 (I_idx i)) α (fun j => subset8 (J_idx j)) t h_bnd h_edges h_zero hb
    (fun i => M (I_idx i)) (fun i => (hM (I_idx i)).1)
    (fun j => M (J_idx j)) (fun j => hM (J_idx j))
  have hle : natListSum (fun j : Fin n => cutWeight verts w (M (J_idx j))) (List.finRange n) ≤
             natListSum (fun i : Fin m => α i * cutWeight verts w (M (I_idx i))) (List.finRange m) := by
    change listSum (fun j : Fin n => nsmul 1 (cutWeight verts w (M (J_idx j)))) (List.finRange n) ≤
           listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (M (I_idx i)))) (List.finRange m) at hcontr
    rw [listSum_nat_eq, listSum_nat_eq] at hcontr
    have hl : natListSum (fun j : Fin n => nsmul 1 (cutWeight verts w (M (J_idx j)))) (List.finRange n) =
              natListSum (fun j : Fin n => cutWeight verts w (M (J_idx j))) (List.finRange n) := by
      apply congrArg (fun fn => natListSum fn (List.finRange n))
      funext j; rw [nsmul_nat_eq, Nat.one_mul]
    have hr : natListSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (M (I_idx i)))) (List.finRange m) =
              natListSum (fun i : Fin m => α i * cutWeight verts w (M (I_idx i))) (List.finRange m) := by
      apply congrArg (fun fn => natListSum fn (List.finRange m))
      funext i; rw [nsmul_nat_eq]
    rw [hl, hr] at hcontr
    exact hcontr
  rw [facetVec255_split_eq facetVec I_idx α J_idx h_split (fun s => Int.ofNat (cutWeight verts w (M s)))]
  have hiL : intListSum (fun i : Fin m => (α i : Int) * Int.ofNat (cutWeight verts w (M (I_idx i)))) (List.finRange m) =
             Int.ofNat (natListSum (fun i : Fin m => α i * cutWeight verts w (M (I_idx i))) (List.finRange m)) := by
    change intListSum (fun i : Fin m => (α i : Int) * ((cutWeight verts w (M (I_idx i)) : Nat) : Int)) (List.finRange m) =
           ((natListSum (fun i : Fin m => α i * cutWeight verts w (M (I_idx i))) (List.finRange m) : Nat) : Int)
    rw [← intListSum_ofNat]
    apply intListSum_congr; intro i _; exact (Int.natCast_mul _ _).symm
  have hiR : intListSum (fun j : Fin n => Int.ofNat (cutWeight verts w (M (J_idx j)))) (List.finRange n) =
             Int.ofNat (natListSum (fun j : Fin n => cutWeight verts w (M (J_idx j))) (List.finRange n)) :=
    intListSum_ofNat _ _
  rw [hiL, hiR]
  exact Int.sub_nonneg_of_le (Int.ofNat_le.mpr hle)

end HEC8WitnessGraphs

#print axioms HEC8WitnessGraphs.baseRay8_realized
#print axioms HEC8WitnessGraphs.realized8_permute
#print axioms HEC8WitnessGraphs.realized8_permute_pack
#print axioms HEC8WitnessGraphs.facetVec255_valid_all_finite_graphs_nat
