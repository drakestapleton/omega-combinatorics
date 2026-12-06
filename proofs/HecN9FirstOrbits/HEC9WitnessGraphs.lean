import HECArbitraryGraph

namespace HEC9WitnessGraphs
open HECArbitraryGraph

def f511 (k : Nat) : Fin 511 := ⟨k % 511, Nat.mod_lt _ (by omega)⟩
def f510 (k : Nat) : Fin 510 := ⟨k % 510, Nat.mod_lt _ (by omega)⟩
def f10 (k : Nat) : Fin 10 := ⟨k % 10, Nat.mod_lt _ (by omega)⟩

def allFin510 (P : Fin 510 → Bool) : Bool :=
  allPow2 9 0 (fun i => if hi : i < 510 then P ⟨i, hi⟩ else true)

theorem allFin510_sound (P : Fin 510 → Bool) (h : allFin510 P = true) : ∀ s : Fin 510, P s = true := by
  intro s
  have h1 := allPow2_sound 9 0 (fun i => if hi : i < 510 then P ⟨i, hi⟩ else true) h s.val (by omega)
  simp only [Nat.zero_add, s.isLt, ↓reduceDIte] at h1
  exact h1

def allFin511 (P : Fin 511 → Bool) : Bool :=
  allPow2 9 0 (fun i => if hi : i < 511 then P ⟨i, hi⟩ else true)

theorem allFin511_sound (P : Fin 511 → Bool) (h : allFin511 P = true) : ∀ s : Fin 511, P s = true := by
  intro s
  have h1 := allPow2_sound 9 0 (fun i => if hi : i < 511 then P ⟨i, hi⟩ else true) h s.val (by omega)
  simp only [Nat.zero_add, s.isLt, ↓reduceDIte] at h1
  exact h1

def rayOf9 (pack : Nat) (s : Fin 511) : Nat := (pack >>> (4 * s.val)) % 16
def rayOf9_u8 (pack : Nat) (s : Fin 511) : Nat := (pack >>> (8 * s.val)) % 256
def sigOf9 (pack : Nat) (s : Fin 511) : Fin 511 := f511 ((pack >>> (9 * s.val)) % 512)
def piOf10 (pack : Nat) (i : Fin 10) : Fin 10 := f10 ((pack >>> (4 * i.val)) % 16)

/-- Canonical 511-subset bitmask ordering for N=9 (lexicographic by cardinality 1..9, 9 bits per mask). -/
def subset9Mask_pack : Nat := 27349437303910388303676282153018058650054712586256049353755319613289881293973306324645198334274110614783895822303604252699491478598221036979156884813420731943926570366874460762193744617171055853176960775264266060089220474399121350924304148898984501497460885340492522422834760041621229246842865628278624302885374886473284066517863258968744778309124032152174181600400550510202902414377917820349429025994268319028136178240198557596014544900568342225116606319572221185426432159666271274549266326107349837650339353346774160468564902422217449872109688461000964529633459681967510974372650528376479861965945920763673765685328828324674121957175779139439061915463018235528905819547381586261081859129913615646874936502269386212898756448285441231620421669113685409004723382133867085170784178825844857836935854625184685794792780099849382393485388196249593245259979441327339825044932323586203711515915266662086655761395497597411256460861506346752251325270975537183683102454154100756471337001452260890749408307992500903238192874495873232577882285861934091418073640653536317904902728921964138245099580808633687209111088345222904869665001336427120566671531674432619818335028638329092235535900850566839746046592125436832843291751873617881214671657416522724651345857656657974479188875091838332459333633373713201496610018548129700676226815752070465981534576097380526503222242991419255563023671992544920577
def subset9Mask (s : Fin 511) : Nat := (subset9Mask_pack >>> (9 * s.val)) % 512

def subset9 (s : Fin 511) (p : Fin 9) : Bool := (subset9Mask s).testBit p.val

/-- Exact textbook definition of a realized N=9 (10-party) holographic graph entropy vector:
    there exists a finite weighted graph `(Fin K, w, bdry)` whose exact global min-cut
    weight (`IsMinCut`) equals `v s` for EVERY ONE of the 511 nonempty party subsets `s`. -/
def RealizedHEC9Vector (v : Fin 511 → Nat) : Prop :=
  ∃ (K : Nat) (w : Fin K → Fin K → Nat) (bdry : Fin 10 → Fin K),
    ∀ s : Fin 511, ∃ U : Fin K → Bool,
      IsMinCut (List.finRange K) w bdry (subset9 s) U ∧
      cutWeight (List.finRange K) w U = v s

/-! ### Fast `S_10` Boundary-Relabeling Preservation -/

def pushBit9 (b : Bool) (hi : Nat) : Nat := hi * 2 + if b then 1 else 0

theorem testBit_pushBit9_zero (b : Bool) (hi : Nat) : (pushBit9 b hi).testBit 0 = b := by
  cases b <;> simp [pushBit9, Nat.testBit, Nat.shiftRight_zero]

theorem testBit_pushBit9_succ (b : Bool) (hi k : Nat) : (pushBit9 b hi).testBit (k + 1) = hi.testBit k := by
  cases b
  · simp only [pushBit9, Bool.false_eq_true, ↓reduceIte, Nat.add_zero, Nat.testBit_succ]
    have hdiv : hi * 2 / 2 = hi := Nat.mul_div_cancel hi (by omega)
    rw [hdiv]
  · simp only [pushBit9, ↓reduceIte, Nat.testBit_succ]
    have hdiv : (hi * 2 + 1) / 2 = hi := by omega
    rw [hdiv]

def bitOf9 (m i : Nat) : Bool := if i < 9 then m.testBit i else false

theorem bitOf9_eq_fullInd (m : Nat) (i : Fin 10) :
    bitOf9 m i.val = fullInd (fun q : Fin 9 => m.testBit q.val) i := by
  simp only [bitOf9, fullInd]
  by_cases h : i.val < 9 <;> simp [h]

/-- Hoisted 10-party permutation mask packer (unpacks `π_inv` once instead of 511x per row). -/
def permMask9Fast (q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 m : Nat) : Nat :=
  let fl := bitOf9 m q9
  pushBit9 (bitOf9 m q0 != fl)
   (pushBit9 (bitOf9 m q1 != fl)
    (pushBit9 (bitOf9 m q2 != fl)
     (pushBit9 (bitOf9 m q3 != fl)
      (pushBit9 (bitOf9 m q4 != fl)
       (pushBit9 (bitOf9 m q5 != fl)
        (pushBit9 (bitOf9 m q6 != fl)
         (pushBit9 (bitOf9 m q7 != fl)
          (pushBit9 (bitOf9 m q8 != fl) 0))))))))

/-- Pack all 9 permuted subset bits into ONE 9-bit `Nat` for fast `S_10` permutation checks. -/
def permMask9 (π_inv : Fin 10 → Fin 10) (m : Nat) : Nat :=
  permMask9Fast (π_inv ⟨0, by omega⟩).val (π_inv ⟨1, by omega⟩).val (π_inv ⟨2, by omega⟩).val
    (π_inv ⟨3, by omega⟩).val (π_inv ⟨4, by omega⟩).val (π_inv ⟨5, by omega⟩).val
    (π_inv ⟨6, by omega⟩).val (π_inv ⟨7, by omega⟩).val (π_inv ⟨8, by omega⟩).val
    (π_inv ⟨9, by omega⟩).val m

theorem testBit_permMask9 (π_inv : Fin 10 → Fin 10) (m : Nat) (p : Fin 9) :
    (permMask9 π_inv m).testBit p.val = permSubset π_inv (fun q => m.testBit q.val) p := by
  rcases p with ⟨pv, hp⟩
  simp only [permMask9, permMask9Fast, permSubset, Fin.last]
  match pv with
  | 0 => rw [testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | 1 => rw [testBit_pushBit9_succ, testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | 2 => rw [testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | 3 => rw [testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | 4 => rw [testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | 5 => rw [testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | 6 => rw [testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | 7 => rw [testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | 8 => rw [testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_succ, testBit_pushBit9_zero, bitOf9_eq_fullInd, bitOf9_eq_fullInd]; rfl
  | _ + 9 => omega

/-- `S_10` boundary-relabeling preserves `RealizedHEC9Vector` via fast 9-bit mask equality! -/
theorem realized9_permute (v : Fin 511 → Nat) (hv : RealizedHEC9Vector v)
    (π π_inv : Fin 10 → Fin 10) (σ : Fin 511 → Fin 511)
    (h_l : allFinAux 10 (fun i => decide (π_inv (π i) = i)) 10 (Nat.le_refl 10) = true)
    (h_r : allFinAux 10 (fun j => decide (π (π_inv j) = j)) 10 (Nat.le_refl 10) = true)
    (h_σ : allFin511 (fun s => decide (subset9Mask (σ s) = permMask9 π_inv (subset9Mask s))) = true) :
    RealizedHEC9Vector (fun s => v (σ s)) := by
  rcases hv with ⟨K, w, bdry, hmin⟩
  have hL : ∀ i, π_inv (π i) = i := fun i =>
    of_decide_eq_true (allFinAux_sound 10 _ 10 (Nat.le_refl 10) h_l i i.isLt)
  have hR : ∀ j, π (π_inv j) = j := fun j =>
    of_decide_eq_true (allFinAux_sound 10 _ 10 (Nat.le_refl 10) h_r j j.isLt)
  refine ⟨K, w, fun i => bdry (π i), fun s => ?_⟩
  rcases hmin (σ s) with ⟨U, hUmin, hUwt⟩
  have hsub : subset9 (σ s) = permSubset π_inv (subset9 s) := by
    have hm : subset9Mask (σ s) = permMask9 π_inv (subset9Mask s) :=
      of_decide_eq_true (allFin511_sound _ h_σ s)
    funext p
    simp only [subset9, hm]
    exact testBit_permMask9 π_inv (subset9Mask s) p
  rw [hsub] at hUmin
  refine ⟨fun u => U u != fullInd (subset9 s) (π_inv (Fin.last 9)), ?_, ?_⟩
  · exact isMinCut_permute_bdry (List.finRange K) w bdry π π_inv hL hR (subset9 s) U hUmin
  · rw [cutWeight_xor_const]
    exact hUwt

/-! ### Exact Closed-Form Min-Cut Theorems:
    1. `bell10_certified` (`K=10`, 0 bulk)
    2. `star10_certified` (`K=11`, 1 bulk, 2-way min)
    3. `doubleStar10_certified` (`K=12`, 2 bulk vertices 10,11 with bridge `w_bb`, 4-way min) -/

theorem listSum_nat_eq {α : Type v} (f : α → Nat) :
    ∀ (l : List α), listSum f l = natListSum f l
  | [] => rfl
  | a :: l => by
    simp only [listSum, natListSum, listSum_nat_eq f l]
    rfl

def w_bell10 (u v : Fin 10) : Nat :=
  match u.val, v.val with
  | 0, 1 => 1
  | 1, 0 => 1
  | _, _ => 0

theorem cutWeight_bell10 (U : Fin 10 → Bool) :
    cutWeight (List.finRange 10) w_bell10 U = if U 0 != U 1 then 1 else 0 := by
  have hop : orderedPairs (List.finRange 10) = [(⟨0,by omega⟩,⟨1,by omega⟩),(⟨0,by omega⟩,⟨2,by omega⟩),(⟨0,by omega⟩,⟨3,by omega⟩),(⟨0,by omega⟩,⟨4,by omega⟩),(⟨0,by omega⟩,⟨5,by omega⟩),(⟨0,by omega⟩,⟨6,by omega⟩),(⟨0,by omega⟩,⟨7,by omega⟩),(⟨0,by omega⟩,⟨8,by omega⟩),(⟨0,by omega⟩,⟨9,by omega⟩),(⟨1,by omega⟩,⟨2,by omega⟩),(⟨1,by omega⟩,⟨3,by omega⟩),(⟨1,by omega⟩,⟨4,by omega⟩),(⟨1,by omega⟩,⟨5,by omega⟩),(⟨1,by omega⟩,⟨6,by omega⟩),(⟨1,by omega⟩,⟨7,by omega⟩),(⟨1,by omega⟩,⟨8,by omega⟩),(⟨1,by omega⟩,⟨9,by omega⟩),(⟨2,by omega⟩,⟨3,by omega⟩),(⟨2,by omega⟩,⟨4,by omega⟩),(⟨2,by omega⟩,⟨5,by omega⟩),(⟨2,by omega⟩,⟨6,by omega⟩),(⟨2,by omega⟩,⟨7,by omega⟩),(⟨2,by omega⟩,⟨8,by omega⟩),(⟨2,by omega⟩,⟨9,by omega⟩),(⟨3,by omega⟩,⟨4,by omega⟩),(⟨3,by omega⟩,⟨5,by omega⟩),(⟨3,by omega⟩,⟨6,by omega⟩),(⟨3,by omega⟩,⟨7,by omega⟩),(⟨3,by omega⟩,⟨8,by omega⟩),(⟨3,by omega⟩,⟨9,by omega⟩),(⟨4,by omega⟩,⟨5,by omega⟩),(⟨4,by omega⟩,⟨6,by omega⟩),(⟨4,by omega⟩,⟨7,by omega⟩),(⟨4,by omega⟩,⟨8,by omega⟩),(⟨4,by omega⟩,⟨9,by omega⟩),(⟨5,by omega⟩,⟨6,by omega⟩),(⟨5,by omega⟩,⟨7,by omega⟩),(⟨5,by omega⟩,⟨8,by omega⟩),(⟨5,by omega⟩,⟨9,by omega⟩),(⟨6,by omega⟩,⟨7,by omega⟩),(⟨6,by omega⟩,⟨8,by omega⟩),(⟨6,by omega⟩,⟨9,by omega⟩),(⟨7,by omega⟩,⟨8,by omega⟩),(⟨7,by omega⟩,⟨9,by omega⟩),(⟨8,by omega⟩,⟨9,by omega⟩)] := rfl
  unfold cutWeight
  rw [hop, listSum_nat_eq]
  simp only [natListSum, w_bell10, ozero, OrderedAddCommMonoid.zero, ite_self, Nat.add_zero]
  rfl

theorem bell10_certified (ray : Fin 511 → Nat)
    (h : allFin511 (fun s => decide ((if (subset9Mask s).testBit 0 != (subset9Mask s).testBit 1 then 1 else 0) = ray s)) = true) :
    RealizedHEC9Vector ray := by
  refine ⟨10, w_bell10, fun i => i, fun s => ?_⟩
  let U : Fin 10 → Bool := fun u => if hu : u.val < 9 then subset9 s ⟨u.val, hu⟩ else false
  refine ⟨U, ⟨⟨fun p => by simp [U, p.isLt], rfl⟩, fun C hC => ?_⟩, ?_⟩
  · rw [cutWeight_bell10, cutWeight_bell10]
    have hU0 : U 0 = subset9 s ⟨0, by omega⟩ := rfl
    have hU1 : U 1 = subset9 s ⟨1, by omega⟩ := rfl
    have hC0 : C 0 = subset9 s ⟨0, by omega⟩ := hC.1 ⟨0, by omega⟩
    have hC1 : C 1 = subset9 s ⟨1, by omega⟩ := hC.1 ⟨1, by omega⟩
    rw [hU0, hU1, hC0, hC1]
    exact Nat.le_refl _
  · rw [cutWeight_bell10]
    have hU0 : U 0 = (subset9Mask s).testBit 0 := rfl
    have hU1 : U 1 = (subset9Mask s).testBit 1 := rfl
    rw [hU0, hU1]
    exact of_decide_eq_true (allFin511_sound _ h s)

def starW10 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat) (u v : Fin 11) : Nat :=
  match u.val, v.val with
  | 0, 10 => w0 | 10, 0 => w0
  | 1, 10 => w1 | 10, 1 => w1
  | 2, 10 => w2 | 10, 2 => w2
  | 3, 10 => w3 | 10, 3 => w3
  | 4, 10 => w4 | 10, 4 => w4
  | 5, 10 => w5 | 10, 5 => w5
  | 6, 10 => w6 | 10, 6 => w6
  | 7, 10 => w7 | 10, 7 => w7
  | 8, 10 => w8 | 10, 8 => w8
  | 9, 10 => w9 | 10, 9 => w9
  | _, _ => 0

def star10CutVal (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat) (U : Fin 11 → Bool) : Nat :=
  (if U 0 != U 10 then w0 else 0) +
  ((if U 1 != U 10 then w1 else 0) +
  ((if U 2 != U 10 then w2 else 0) +
  ((if U 3 != U 10 then w3 else 0) +
  ((if U 4 != U 10 then w4 else 0) +
  ((if U 5 != U 10 then w5 else 0) +
  ((if U 6 != U 10 then w6 else 0) +
  ((if U 7 != U 10 then w7 else 0) +
  ((if U 8 != U 10 then w8 else 0) +
  (if U 9 != U 10 then w9 else 0)))))))))

theorem cutWeight_starW10 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat) (U : Fin 11 → Bool) :
    cutWeight (List.finRange 11) (starW10 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9) U =
    star10CutVal w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 U := by
  have hop : orderedPairs (List.finRange 11) = [(⟨0,by omega⟩,⟨1,by omega⟩),(⟨0,by omega⟩,⟨2,by omega⟩),(⟨0,by omega⟩,⟨3,by omega⟩),(⟨0,by omega⟩,⟨4,by omega⟩),(⟨0,by omega⟩,⟨5,by omega⟩),(⟨0,by omega⟩,⟨6,by omega⟩),(⟨0,by omega⟩,⟨7,by omega⟩),(⟨0,by omega⟩,⟨8,by omega⟩),(⟨0,by omega⟩,⟨9,by omega⟩),(⟨0,by omega⟩,⟨10,by omega⟩),(⟨1,by omega⟩,⟨2,by omega⟩),(⟨1,by omega⟩,⟨3,by omega⟩),(⟨1,by omega⟩,⟨4,by omega⟩),(⟨1,by omega⟩,⟨5,by omega⟩),(⟨1,by omega⟩,⟨6,by omega⟩),(⟨1,by omega⟩,⟨7,by omega⟩),(⟨1,by omega⟩,⟨8,by omega⟩),(⟨1,by omega⟩,⟨9,by omega⟩),(⟨1,by omega⟩,⟨10,by omega⟩),(⟨2,by omega⟩,⟨3,by omega⟩),(⟨2,by omega⟩,⟨4,by omega⟩),(⟨2,by omega⟩,⟨5,by omega⟩),(⟨2,by omega⟩,⟨6,by omega⟩),(⟨2,by omega⟩,⟨7,by omega⟩),(⟨2,by omega⟩,⟨8,by omega⟩),(⟨2,by omega⟩,⟨9,by omega⟩),(⟨2,by omega⟩,⟨10,by omega⟩),(⟨3,by omega⟩,⟨4,by omega⟩),(⟨3,by omega⟩,⟨5,by omega⟩),(⟨3,by omega⟩,⟨6,by omega⟩),(⟨3,by omega⟩,⟨7,by omega⟩),(⟨3,by omega⟩,⟨8,by omega⟩),(⟨3,by omega⟩,⟨9,by omega⟩),(⟨3,by omega⟩,⟨10,by omega⟩),(⟨4,by omega⟩,⟨5,by omega⟩),(⟨4,by omega⟩,⟨6,by omega⟩),(⟨4,by omega⟩,⟨7,by omega⟩),(⟨4,by omega⟩,⟨8,by omega⟩),(⟨4,by omega⟩,⟨9,by omega⟩),(⟨4,by omega⟩,⟨10,by omega⟩),(⟨5,by omega⟩,⟨6,by omega⟩),(⟨5,by omega⟩,⟨7,by omega⟩),(⟨5,by omega⟩,⟨8,by omega⟩),(⟨5,by omega⟩,⟨9,by omega⟩),(⟨5,by omega⟩,⟨10,by omega⟩),(⟨6,by omega⟩,⟨7,by omega⟩),(⟨6,by omega⟩,⟨8,by omega⟩),(⟨6,by omega⟩,⟨9,by omega⟩),(⟨6,by omega⟩,⟨10,by omega⟩),(⟨7,by omega⟩,⟨8,by omega⟩),(⟨7,by omega⟩,⟨9,by omega⟩),(⟨7,by omega⟩,⟨10,by omega⟩),(⟨8,by omega⟩,⟨9,by omega⟩),(⟨8,by omega⟩,⟨10,by omega⟩),(⟨9,by omega⟩,⟨10,by omega⟩)] := rfl
  unfold cutWeight star10CutVal
  rw [hop, listSum_nat_eq]
  simp only [natListSum, starW10, ozero, OrderedAddCommMonoid.zero, ite_self, Nat.add_zero, Nat.zero_add]
  rfl

def star10Cut0 (w0 w1 w2 w3 w4 w5 w6 w7 w8 : Nat) (m : Nat) : Nat :=
  (if m.testBit 0 then w0 else 0) +
  ((if m.testBit 1 then w1 else 0) +
  ((if m.testBit 2 then w2 else 0) +
  ((if m.testBit 3 then w3 else 0) +
  ((if m.testBit 4 then w4 else 0) +
  ((if m.testBit 5 then w5 else 0) +
  ((if m.testBit 6 then w6 else 0) +
  ((if m.testBit 7 then w7 else 0) +
  (if m.testBit 8 then w8 else 0))))))))

def star10Cut1 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat) (m : Nat) : Nat :=
  (if !m.testBit 0 then w0 else 0) +
  ((if !m.testBit 1 then w1 else 0) +
  ((if !m.testBit 2 then w2 else 0) +
  ((if !m.testBit 3 then w3 else 0) +
  ((if !m.testBit 4 then w4 else 0) +
  ((if !m.testBit 5 then w5 else 0) +
  ((if !m.testBit 6 then w6 else 0) +
  ((if !m.testBit 7 then w7 else 0) +
  ((if !m.testBit 8 then w8 else 0) + w9))))))))

def star10MinVal (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat) (m : Nat) : Nat :=
  let c0 := star10Cut0 w0 w1 w2 w3 w4 w5 w6 w7 w8 m
  let c1 := star10Cut1 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 m
  if c0 ≤ c1 then c0 else c1

theorem star10_certified (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat) (ray : Fin 511 → Nat)
    (h : allFin511 (fun s => decide (star10MinVal w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 (subset9Mask s) = ray s)) = true) :
    RealizedHEC9Vector ray := by
  refine ⟨11, starW10 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9, bdryPrefix 9 1, fun s => ?_⟩
  let m := subset9Mask s
  let c0 := star10Cut0 w0 w1 w2 w3 w4 w5 w6 w7 w8 m
  let c1 := star10Cut1 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 m
  let bOpt : Bool := decide (c1 < c0)
  let U : Fin 11 → Bool := fun u => if hu : u.val < 9 then subset9 s ⟨u.val, hu⟩ else if u.val = 9 then false else bOpt
  have hU_adm : Admissible (bdryPrefix 9 1) (subset9 s) U := ⟨fun p => by simp [U, bdryPrefix, p.isLt], rfl⟩
  have hC_eval : ∀ (C : Fin 11 → Bool), Admissible (bdryPrefix 9 1) (subset9 s) C →
      cutWeight (List.finRange 11) (starW10 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9) C = if C 10 then c1 else c0 := by
    intro C hC
    rw [cutWeight_starW10, star10CutVal]
    have h0 : C 0 = m.testBit 0 := hC.1 ⟨0, by omega⟩
    have h1 : C 1 = m.testBit 1 := hC.1 ⟨1, by omega⟩
    have h2 : C 2 = m.testBit 2 := hC.1 ⟨2, by omega⟩
    have h3 : C 3 = m.testBit 3 := hC.1 ⟨3, by omega⟩
    have h4 : C 4 = m.testBit 4 := hC.1 ⟨4, by omega⟩
    have h5 : C 5 = m.testBit 5 := hC.1 ⟨5, by omega⟩
    have h6 : C 6 = m.testBit 6 := hC.1 ⟨6, by omega⟩
    have h7 : C 7 = m.testBit 7 := hC.1 ⟨7, by omega⟩
    have h8 : C 8 = m.testBit 8 := hC.1 ⟨8, by omega⟩
    have h9 : C 9 = false := hC.2
    rw [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9]
    cases C 10
    · simp [c0, star10Cut0]
    · simp [c1, star10Cut1]
  have hU_wt : cutWeight (List.finRange 11) (starW10 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9) U = if c0 ≤ c1 then c0 else c1 := by
    rw [hC_eval U hU_adm]
    have hU10 : U 10 = bOpt := rfl
    rw [hU10]
    by_cases hle : c0 ≤ c1
    · have hnot : ¬ (c1 < c0) := by omega
      simp [bOpt, hle, hnot]
    · have hlt : c1 < c0 := by omega
      simp [bOpt, hle, hlt]
  refine ⟨U, ⟨hU_adm, fun C hC => ?_⟩, ?_⟩
  · rw [hU_wt, hC_eval C hC]
    change (if c0 ≤ c1 then c0 else c1) ≤ (if C 10 then c1 else c0)
    cases C 10 <;> by_cases hle : c0 ≤ c1 <;> simp [hle] <;> omega
  · rw [hU_wt]
    have hs := of_decide_eq_true (allFin511_sound _ h s)
    simpa [star10MinVal, m, c0, c1] using hs

/-- 2-bulk 10-party double-star graph (`K = 12`: boundaries `0..9`, bulk `10` with weights `a : Fin 10 → Nat`,
    bulk `11` with weights `b : Fin 10 → Nat`, and bulk-to-bulk bridge weight `w_bb`). -/
def doubleStarW10 (a b : Fin 10 → Nat) (w_bb : Nat) (u v : Fin 12) : Nat :=
  match u.val, v.val with
  | 0, 10 => a 0 | 10, 0 => a 0
  | 1, 10 => a 1 | 10, 1 => a 1
  | 2, 10 => a 2 | 10, 2 => a 2
  | 3, 10 => a 3 | 10, 3 => a 3
  | 4, 10 => a 4 | 10, 4 => a 4
  | 5, 10 => a 5 | 10, 5 => a 5
  | 6, 10 => a 6 | 10, 6 => a 6
  | 7, 10 => a 7 | 10, 7 => a 7
  | 8, 10 => a 8 | 10, 8 => a 8
  | 9, 10 => a 9 | 10, 9 => a 9
  | 0, 11 => b 0 | 11, 0 => b 0
  | 1, 11 => b 1 | 11, 1 => b 1
  | 2, 11 => b 2 | 11, 2 => b 2
  | 3, 11 => b 3 | 11, 3 => b 3
  | 4, 11 => b 4 | 11, 4 => b 4
  | 5, 11 => b 5 | 11, 5 => b 5
  | 6, 11 => b 6 | 11, 6 => b 6
  | 7, 11 => b 7 | 11, 7 => b 7
  | 8, 11 => b 8 | 11, 8 => b 8
  | 9, 11 => b 9 | 11, 9 => b 9
  | 10, 11 => w_bb | 11, 10 => w_bb
  | _, _ => 0

def doubleStar10CutVal (a b : Fin 10 → Nat) (w_bb : Nat) (U : Fin 12 → Bool) : Nat :=
  (if U 0 != U 10 then a 0 else 0) +
  ((if U 0 != U 11 then b 0 else 0) +
  ((if U 1 != U 10 then a 1 else 0) +
  ((if U 1 != U 11 then b 1 else 0) +
  ((if U 2 != U 10 then a 2 else 0) +
  ((if U 2 != U 11 then b 2 else 0) +
  ((if U 3 != U 10 then a 3 else 0) +
  ((if U 3 != U 11 then b 3 else 0) +
  ((if U 4 != U 10 then a 4 else 0) +
  ((if U 4 != U 11 then b 4 else 0) +
  ((if U 5 != U 10 then a 5 else 0) +
  ((if U 5 != U 11 then b 5 else 0) +
  ((if U 6 != U 10 then a 6 else 0) +
  ((if U 6 != U 11 then b 6 else 0) +
  ((if U 7 != U 10 then a 7 else 0) +
  ((if U 7 != U 11 then b 7 else 0) +
  ((if U 8 != U 10 then a 8 else 0) +
  ((if U 8 != U 11 then b 8 else 0) +
  ((if U 9 != U 10 then a 9 else 0) +
  ((if U 9 != U 11 then b 9 else 0) +
  (if U 10 != U 11 then w_bb else 0))))))))))))))))))))

theorem cutWeight_doubleStarW10 (a b : Fin 10 → Nat) (w_bb : Nat) (U : Fin 12 → Bool) :
    cutWeight (List.finRange 12) (doubleStarW10 a b w_bb) U =
    doubleStar10CutVal a b w_bb U := by
  have hop : orderedPairs (List.finRange 12) = [(⟨0,by omega⟩,⟨1,by omega⟩),(⟨0,by omega⟩,⟨2,by omega⟩),(⟨0,by omega⟩,⟨3,by omega⟩),(⟨0,by omega⟩,⟨4,by omega⟩),(⟨0,by omega⟩,⟨5,by omega⟩),(⟨0,by omega⟩,⟨6,by omega⟩),(⟨0,by omega⟩,⟨7,by omega⟩),(⟨0,by omega⟩,⟨8,by omega⟩),(⟨0,by omega⟩,⟨9,by omega⟩),(⟨0,by omega⟩,⟨10,by omega⟩),(⟨0,by omega⟩,⟨11,by omega⟩),(⟨1,by omega⟩,⟨2,by omega⟩),(⟨1,by omega⟩,⟨3,by omega⟩),(⟨1,by omega⟩,⟨4,by omega⟩),(⟨1,by omega⟩,⟨5,by omega⟩),(⟨1,by omega⟩,⟨6,by omega⟩),(⟨1,by omega⟩,⟨7,by omega⟩),(⟨1,by omega⟩,⟨8,by omega⟩),(⟨1,by omega⟩,⟨9,by omega⟩),(⟨1,by omega⟩,⟨10,by omega⟩),(⟨1,by omega⟩,⟨11,by omega⟩),(⟨2,by omega⟩,⟨3,by omega⟩),(⟨2,by omega⟩,⟨4,by omega⟩),(⟨2,by omega⟩,⟨5,by omega⟩),(⟨2,by omega⟩,⟨6,by omega⟩),(⟨2,by omega⟩,⟨7,by omega⟩),(⟨2,by omega⟩,⟨8,by omega⟩),(⟨2,by omega⟩,⟨9,by omega⟩),(⟨2,by omega⟩,⟨10,by omega⟩),(⟨2,by omega⟩,⟨11,by omega⟩),(⟨3,by omega⟩,⟨4,by omega⟩),(⟨3,by omega⟩,⟨5,by omega⟩),(⟨3,by omega⟩,⟨6,by omega⟩),(⟨3,by omega⟩,⟨7,by omega⟩),(⟨3,by omega⟩,⟨8,by omega⟩),(⟨3,by omega⟩,⟨9,by omega⟩),(⟨3,by omega⟩,⟨10,by omega⟩),(⟨3,by omega⟩,⟨11,by omega⟩),(⟨4,by omega⟩,⟨5,by omega⟩),(⟨4,by omega⟩,⟨6,by omega⟩),(⟨4,by omega⟩,⟨7,by omega⟩),(⟨4,by omega⟩,⟨8,by omega⟩),(⟨4,by omega⟩,⟨9,by omega⟩),(⟨4,by omega⟩,⟨10,by omega⟩),(⟨4,by omega⟩,⟨11,by omega⟩),(⟨5,by omega⟩,⟨6,by omega⟩),(⟨5,by omega⟩,⟨7,by omega⟩),(⟨5,by omega⟩,⟨8,by omega⟩),(⟨5,by omega⟩,⟨9,by omega⟩),(⟨5,by omega⟩,⟨10,by omega⟩),(⟨5,by omega⟩,⟨11,by omega⟩),(⟨6,by omega⟩,⟨7,by omega⟩),(⟨6,by omega⟩,⟨8,by omega⟩),(⟨6,by omega⟩,⟨9,by omega⟩),(⟨6,by omega⟩,⟨10,by omega⟩),(⟨6,by omega⟩,⟨11,by omega⟩),(⟨7,by omega⟩,⟨8,by omega⟩),(⟨7,by omega⟩,⟨9,by omega⟩),(⟨7,by omega⟩,⟨10,by omega⟩),(⟨7,by omega⟩,⟨11,by omega⟩),(⟨8,by omega⟩,⟨9,by omega⟩),(⟨8,by omega⟩,⟨10,by omega⟩),(⟨8,by omega⟩,⟨11,by omega⟩),(⟨9,by omega⟩,⟨10,by omega⟩),(⟨9,by omega⟩,⟨11,by omega⟩),(⟨10,by omega⟩,⟨11,by omega⟩)] := rfl
  unfold cutWeight doubleStar10CutVal
  rw [hop, listSum_nat_eq]
  simp only [natListSum, doubleStarW10, ozero, OrderedAddCommMonoid.zero, ite_self, Nat.add_zero, Nat.zero_add]
  rfl

def dsStateCut (a b : Fin 10 → Nat) (w_bb : Nat) (m : Nat) (b10 b11 : Bool) : Nat :=
  (if m.testBit 0 != b10 then a 0 else 0) +
  ((if m.testBit 0 != b11 then b 0 else 0) +
  ((if m.testBit 1 != b10 then a 1 else 0) +
  ((if m.testBit 1 != b11 then b 1 else 0) +
  ((if m.testBit 2 != b10 then a 2 else 0) +
  ((if m.testBit 2 != b11 then b 2 else 0) +
  ((if m.testBit 3 != b10 then a 3 else 0) +
  ((if m.testBit 3 != b11 then b 3 else 0) +
  ((if m.testBit 4 != b10 then a 4 else 0) +
  ((if m.testBit 4 != b11 then b 4 else 0) +
  ((if m.testBit 5 != b10 then a 5 else 0) +
  ((if m.testBit 5 != b11 then b 5 else 0) +
  ((if m.testBit 6 != b10 then a 6 else 0) +
  ((if m.testBit 6 != b11 then b 6 else 0) +
  ((if m.testBit 7 != b10 then a 7 else 0) +
  ((if m.testBit 7 != b11 then b 7 else 0) +
  ((if m.testBit 8 != b10 then a 8 else 0) +
  ((if m.testBit 8 != b11 then b 8 else 0) +
  ((if false != b10 then a 9 else 0) +
  ((if false != b11 then b 9 else 0) +
  (if b10 != b11 then w_bb else 0))))))))))))))))))))

def doubleStar10MinVal (a b : Fin 10 → Nat) (w_bb : Nat) (m : Nat) : Nat :=
  let c00 := dsStateCut a b w_bb m false false
  let c10 := dsStateCut a b w_bb m true false
  let c01 := dsStateCut a b w_bb m false true
  let c11 := dsStateCut a b w_bb m true true
  min (min c00 c10) (min c01 c11)

private theorem doubleStar10_eval_adm (a b : Fin 10 → Nat) (w_bb : Nat) (m : Nat)
    (C : Fin 12 → Bool)
    (h0 : C 0 = m.testBit 0) (h1 : C 1 = m.testBit 1) (h2 : C 2 = m.testBit 2)
    (h3 : C 3 = m.testBit 3) (h4 : C 4 = m.testBit 4) (h5 : C 5 = m.testBit 5)
    (h6 : C 6 = m.testBit 6) (h7 : C 7 = m.testBit 7) (h8 : C 8 = m.testBit 8)
    (h9 : C 9 = false) :
    cutWeight (List.finRange 12) (doubleStarW10 a b w_bb) C =
    dsStateCut a b w_bb m (C 10) (C 11) := by
  rw [cutWeight_doubleStarW10]
  unfold doubleStar10CutVal dsStateCut
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9]

theorem doubleStar10_certified (a b : Fin 10 → Nat) (w_bb : Nat) (ray : Fin 511 → Nat)
    (h : allFin511 (fun s => decide (doubleStar10MinVal a b w_bb (subset9Mask s) = ray s)) = true) :
    RealizedHEC9Vector ray := by
  refine ⟨12, doubleStarW10 a b w_bb, bdryPrefix 9 2, fun s => ?_⟩
  let m := subset9Mask s
  let c00 := dsStateCut a b w_bb m false false
  let c10 := dsStateCut a b w_bb m true false
  let c01 := dsStateCut a b w_bb m false true
  let c11 := dsStateCut a b w_bb m true true
  let optPair : Bool × Bool :=
    if min c00 c10 ≤ min c01 c11 then
      if c00 ≤ c10 then (false, false) else (true, false)
    else
      if c01 ≤ c11 then (false, true) else (true, true)
  let U : Fin 12 → Bool := fun u =>
    if hu : u.val < 9 then subset9 s ⟨u.val, hu⟩
    else if u.val = 9 then false
    else if u.val = 10 then optPair.1
    else optPair.2
  have hU_adm : Admissible (bdryPrefix 9 2) (subset9 s) U := ⟨fun p => by simp [U, bdryPrefix, p.isLt], rfl⟩
  have hC_eval : ∀ (C : Fin 12 → Bool), Admissible (bdryPrefix 9 2) (subset9 s) C →
      cutWeight (List.finRange 12) (doubleStarW10 a b w_bb) C =
      dsStateCut a b w_bb m (C 10) (C 11) := fun C hC =>
    doubleStar10_eval_adm a b w_bb m C
      (hC.1 ⟨0, by omega⟩) (hC.1 ⟨1, by omega⟩) (hC.1 ⟨2, by omega⟩)
      (hC.1 ⟨3, by omega⟩) (hC.1 ⟨4, by omega⟩) (hC.1 ⟨5, by omega⟩)
      (hC.1 ⟨6, by omega⟩) (hC.1 ⟨7, by omega⟩) (hC.1 ⟨8, by omega⟩) hC.2
  have hU_wt : cutWeight (List.finRange 12) (doubleStarW10 a b w_bb) U =
      min (min c00 c10) (min c01 c11) := by
    rw [hC_eval U hU_adm]
    have hU10 : U 10 = optPair.1 := rfl
    have hU11 : U 11 = optPair.2 := rfl
    rw [hU10, hU11]
    by_cases h1 : min c00 c10 ≤ min c01 c11
    · by_cases h2 : c00 ≤ c10
      · simp only [optPair, h1, h2, ↓reduceIte]
        change c00 = min (min c00 c10) (min c01 c11)
        omega
      · simp only [optPair, h1, h2, ↓reduceIte]
        change c10 = min (min c00 c10) (min c01 c11)
        omega
    · by_cases h3 : c01 ≤ c11
      · simp only [optPair, h1, h3, ↓reduceIte]
        change c01 = min (min c00 c10) (min c01 c11)
        omega
      · simp only [optPair, h1, h3, ↓reduceIte]
        change c11 = min (min c00 c10) (min c01 c11)
        omega
  refine ⟨U, ⟨hU_adm, fun C hC => ?_⟩, ?_⟩
  · rw [hU_wt, hC_eval C hC]
    change min (min c00 c10) (min c01 c11) ≤ dsStateCut a b w_bb m (C 10) (C 11)
    cases h10 : C 10 <;> cases h11 : C 11
    · change min (min c00 c10) (min c01 c11) ≤ c00; omega
    · change min (min c00 c10) (min c01 c11) ≤ c01; omega
    · change min (min c00 c10) (min c01 c11) ≤ c10; omega
    · change min (min c00 c10) (min c01 c11) ≤ c11; omega
  · rw [hU_wt]
    have hs := of_decide_eq_true (allFin511_sound _ h s)
    simpa [doubleStar10MinVal, m, c00, c10, c01, c11] using hs

/-! ### Certified 21-Family N=9 Realized Base Graph Bank (0..12 `star10`, 13..19 `doubleStar10`, 20 `bell10`) -/

/-- Base Graph 0: `star4_1111` (`K = 11`, 1 bulk) -/
def ray_base0_pack : Nat := 8415758581737673824695273210318918081255692716835728213447231273058142667700002240219634145008592553626979850204837941651017733396272496702184400140207623746850248701685631494472095200230134095384821170737638300501952282510885557045096074284037069863736904972816556856755259479120767669146541701879765918618297612747054178796426770526884935085480589192477307816526469683348074654159190501397644678092715106014484357616080792993584302508616226779978685495456753834135289558067025189289989042150075552918884678585101199993122562061960512635272466768526028419849832976755166782897373086334531558983333429434537480465
def ray_base0 (s : Fin 511) : Nat := rayOf9 ray_base0_pack s
theorem realized_base0 : RealizedHEC9Vector ray_base0 := star10_certified 1 1 1 1 0 0 0 0 0 0 ray_base0 rfl

/-- Base Graph 1: `star5_11112` (`K = 11`, 1 bulk) -/
def ray_base1_pack : Nat := 8415999362196115465106987635758767785763043133183002764770046843748972675164126952155045174074566661151557390715370328990166024950369387821937936379567399075979614423925384555146776220311905412347453381621057891150781970797874714126237608319791922309387430739976924295024146736679709637309335488881238231777917191739851743347467436598234105320273966776418547270019463487627990425716117493118425796291684600983839936584623178036578499629712275762291522831540590526897497514555258089800425483564619184587143886716671986416974766358575828264578807168643366494689860981718537174228572201697747599393587225638673191185
def ray_base1 (s : Fin 511) : Nat := rayOf9 ray_base1_pack s
theorem realized_base1 : RealizedHEC9Vector ray_base1 := star10_certified 1 1 1 1 2 0 0 0 0 0 ray_base1 rfl

/-- Base Graph 2: `star6_111111` (`K = 11`, 1 bulk) -/
def ray_base2_pack : Nat := 8415886496356220946163996498833838236775227908958035436235187568005573273876871307474219926954435085032308418173961668556203627769511035302173372536648105314586301848410534028611578982202303833252573403021668550506669249199813316610894954421659910465960120830603429413703579281575146590862957377379209722477297964524502277317358036271133193921483050880926731545107585505427514193483804748955208435720904202836376402803622697523805224728788979316680714724117711571980935862753583433969232960245296126405640323165276569279012666893097185828329741466452035071638261531100836189008929763922762568543810885317748134161
def ray_base2 (s : Fin 511) : Nat := rayOf9 ray_base2_pack s
theorem realized_base2 : RealizedHEC9Vector ray_base2 := star10_certified 1 1 1 1 1 1 0 0 0 0 ray_base2 rfl

/-- Base Graph 3: `star6_111113` (`K = 11`, 1 bulk) -/
def ray_base3_pack : Nat := 8415901545134873548689728650423828843306947876855375319505207131621476870473666713966889235526227184371973384197062128403552831194856201955786393976392795070274474215497278970024133135587192528138366655555407530286980395009624086435208089451475296163846248366731520529077708606366590125199659738373532564695022013895652234393763440757370694570313393759627492298913897953622969746906126399729577699568291582122490714706595441556002503738677728220446212356715640187143586415357132441155879228210517269368871197523448188258526595175029778746837450878959592636260229665298808746212145030295844883160040829663610736913
def ray_base3 (s : Fin 511) : Nat := rayOf9 ray_base3_pack s
theorem realized_base3 : RealizedHEC9Vector ray_base3 := star10_certified 1 1 1 1 1 3 0 0 0 0 ray_base3 rfl

/-- Base Graph 4: `star7_1111112` (`K = 11`, 1 bulk) -/
def ray_base4_pack : Nat := 8415887436904886733821854758308212649683460407112901541901438170507004137343455287387476215817526339676763799358319453745910773495325823955225294914064238329654137665415849267536888255436134347343037347836989067022681493850132661959017373613425647979754669840740148602920889312323700518616598589761901933302202655486280897682306009947529613020203895077431859886478618481526687586021842898378275167326482380614050543150692349111554973269128960838849979074888493572164435252284174310293350127060089632701478670599799303318995255052349976765120800992158978102277557339019776755065599878152952379983228731548649984273
def ray_base4 (s : Fin 511) : Nat := rayOf9 ray_base4_pack s
theorem realized_base4 : RealizedHEC9Vector ray_base4 := star10_certified 1 1 1 1 1 1 2 0 0 0 ray_base4 rfl

/-- Base Graph 5: `star8_11111111` (`K = 11`, 1 bulk) -/
def ray_base5_pack : Nat := 8415886996022699645857233699179599643632726423602827824711393462568178202023677301934335231312979848817006333278411759490016612165397551845559468375004357272978581326527376736015568226001214413658687578424737603709915600920310421127853177273007185669585171545307411865775609375803056587918922390626509986125368625535095322387962327968366183273123644231901816203796612273249712218200452074303539451370465895233661053148037869521218374067707263980122020624015277863619711396711972607823937674833720894785876328213790980896019959564295272632704046414105947250924962103267592508654221326565143429771479209500289863953
def ray_base5 (s : Fin 511) : Nat := rayOf9 ray_base5_pack s
theorem realized_base5 : RealizedHEC9Vector ray_base5 := star10_certified 1 1 1 1 1 1 1 1 0 0 ray_base5 rfl

/-- Base Graph 6: `star8_11111113` (`K = 11`, 1 bulk) -/
def ray_base6_pack : Nat := 8415887054806991257585849840396748044439490954737546495997554649191957194850705310941309551166978121741946782302954156167935435231355796279279737674300728096234683634644505500346699568099301064337508937374579916576088212774398232025541894851765307719056595854829617367406181431813491867211228632499864781207244770927333635405663912443280549682535956302960069818099561632142031321868796877398535444389835024044881597111149569494686780729253829844877034680978289422399870955803396215203058271660157679048736184006346845155206588765857400721791662049826688215352825874921069957834085369028518656203582789036922704145
def ray_base6 (s : Fin 511) : Nat := rayOf9 ray_base6_pack s
theorem realized_base6 : RealizedHEC9Vector ray_base6 := star10_certified 1 1 1 1 1 1 1 3 0 0 ray_base6 rfl

/-- Base Graph 7: `star8_11111122` (`K = 11`, 1 bulk) -/
def ray_base7_pack : Nat := 8415887495689178345550470899525361050490224938247620213187599357130783130170483296394450535671524612601704248382861850423829596561284068388945564213360609152929320607918025476017487677786959555136450351782507069723188029996160954991870992507553403945008624529128096833978196648737697781454325922056034658702091031055201690977718070157900548376430870424150928482793191339894485984000032900440616757261205851611077500069249742563370262591162423306873385564644013598784548474401906395742032713035213434879721039355695322193841852027152620980028946511705747160822790222902459609234186864966014121264663340343094219025
def ray_base7 (s : Fin 511) : Nat := rayOf9 ray_base7_pack s
theorem realized_base7 : RealizedHEC9Vector ray_base7 := star10_certified 1 1 1 1 1 1 2 2 0 0 ray_base7 rfl

/-- Base Graph 8: `star9_111111112` (`K = 11`, 1 bulk) -/
def ray_base8_pack : Nat := 8415886999696717871590272208005671418683149206798747896118661429403912199871696109177983609904636205990087228481900815669509828163496875013850206003674084136423763423797075342299606548338755737871543028692158331422916753939550482961579326985012261410100216977274695246033940611743502327708675929182749498078806848577882681288193064558118489744626980640546419428181290719891891458579619349200785424290063996934453667601688904736378217405417732081007646070130147304514716619680025588612789711495263531930375449212089593841873697911890432846174479152921538105330818613700011133154774105194775952049855577210754240785
def ray_base8 (s : Fin 511) : Nat := rayOf9 ray_base8_pack s
theorem realized_base8 : RealizedHEC9Vector ray_base8 := star10_certified 1 1 1 1 1 1 1 1 2 0 ray_base8 rfl

/-- Base Graph 9: `star10_1111111111` (`K = 11`, 1 bulk) -/
def ray_base9_pack : Nat := 143070078961655572511702405823050768699675032272348637994291466727338774946230565427211165301954280792773204951388064702138594716624826051325905472132873733707329828072249709754783411347126868854082022130158729502053050421774179436052374978539327100500599551978108991234603007875194386993678600822921006348442648420707247796962711214044432615765101888842191165319340516405626191492152366340991954585920971532354155234702323653795213134834425953371860042441213600529272871471887477116755259035354847335650731970498655671394812856179803418392529313016216284754712272128269815597593544518656928157113669465361502769425
def ray_base9 (s : Fin 511) : Nat := rayOf9 ray_base9_pack s
theorem realized_base9 : RealizedHEC9Vector ray_base9 := star10_certified 1 1 1 1 1 1 1 1 1 1 ray_base9 rfl

/-- Base Graph 10: `star10_1111111113` (`K = 11`, 1 bulk) -/
def ray_base10_pack : Nat := 412378462889247300017659711561967035036709221186644338262044345290044234436796322870521177064645226323512521292403881531256257709545583727118306742019942759634126448485922314276526055164556453047691967035127230352286897065890496688188681992913183725927775713263022005886009734449806882703593154508015836778222447180230091425806139885091908262672708704864261325133145796066804474286057533364464580812279089269464374024078155615190780277196789004795466247558461359670717372320337282801501619923354065067670853033315944765030212980660654214937715206171239747503366435529248620287802871276372567009207331954535542362385
def ray_base10 (s : Fin 511) : Nat := rayOf9 ray_base10_pack s
theorem realized_base10 : RealizedHEC9Vector ray_base10 := star10_certified 1 1 1 1 1 1 1 1 1 3 ray_base10 rfl

/-- Base Graph 11: `star10_1111111122` (`K = 11`, 1 bulk) -/
def ray_base11_pack : Nat := 277724270927288445377547577946921937755717338121094448163871539992109371690437453552487995372595581736729403569497717644787172821084254550806251475890743110141681004668580921275593788238034243927524430980701634458681071244992454787885991650291039577681260506371936750110736845288052828824689212186516133449247966072337396244523566818133622833578827231790601403916666171683578400291163407582243417908073755709449698456501453111641413144284625299991877408616114975041328222854664075877149033129265806610937620321028100509779603117132400647386732285872619242545065652385535233031464542709003700278869310765420558487825
def ray_base11 (s : Fin 511) : Nat := rayOf9 ray_base11_pack s
theorem realized_base11 : RealizedHEC9Vector ray_base11 := star10_certified 1 1 1 1 1 1 1 1 2 2 ray_base11 rfl

/-- Base Graph 12: `star10_1111111115` (`K = 11`, 1 bulk) -/
def ray_base12_pack : Nat := 681686846816839027523617017300883301373743410100940038518813978847048591860816563545356118054909493918863472680555476142823898857919996382833307535366979357123086240751961271980268093271610513683625277611827043274256386428823213037316980349233621109706255863092538807706747748307635645206651972427906644182403245594782728655647912337140644890507782006235902750917109146721365574637654070184293970008535909872064272910274850231896675850255183424915943281932118558275323406746686072760321331129502631249931225025148484427059020952489964530852124403964290183464138492980398861624978113381277083288096733683262996680977
def ray_base12 (s : Fin 511) : Nat := rayOf9 ray_base12_pack s
theorem realized_base12 : RealizedHEC9Vector ray_base12 := star10_certified 1 1 1 1 1 1 1 1 1 5 ray_base12 rfl

/-- Base Graph 13: `dstar_3_3_w1` (`K = 12`, 2 bulk, `w_bb = 1`) -/
def ray_base13_pack : Nat := 8415886496356220946163996498833838236775227908958035425938395375160790086490449337028841077804424520605716274863753339603058148507223654146656237691127669952407192171639089454890839440981178800443880289992016350674711367929884243806935070487246011025300545746968609892343201702721794363771201546714589314091329044574481896216648815525128286083065915189389479496025959717250520641044985918949462477147059322672244833677104705790366991568263785731730847915189241710597733088422871316986039871212109447622459923967740172443464936764255506373640980241562214367636996821556866345575693950173665491437108371945254097169
def ray_base13 (s : Fin 511) : Nat := rayOf9 ray_base13_pack s
theorem realized_base13 : RealizedHEC9Vector ray_base13 := doubleStar10_certified (fun i : Fin 10 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 0 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) (fun i : Fin 10 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 1 | 4 => 1 | 5 => 1 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) 1 ray_base13 rfl

/-- Base Graph 14: `dstar_3_4_w1` (`K = 12`, 2 bulk, `w_bb = 1`) -/
def ray_base14_pack : Nat := 8415886966630553839992925628571025443229344158035468478771520676411505518223741326985469222235970147927943965455932232197911721370172731310186799875332398413737531276741751570742546611079323860162313557914542943277260254124585800297012718390331936082355617676868018706382864984910244860081033771175653322712973389410503077806140524330081998965682453238890227365752130634588460876454300557282369803317908406179221108939239721692482530976755318263881867743609123160050739303543027538929853134415963359278339329334939958917793354599366793085397957212756263636112870992280186056317147348507768013167986326122842362129
def ray_base14 (s : Fin 511) : Nat := rayOf9 ray_base14_pack s
theorem realized_base14 : RealizedHEC9Vector ray_base14 := doubleStar10_certified (fun i : Fin 10 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 0 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) (fun i : Fin 10 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 1 | 4 => 1 | 5 => 1 | 6 => 1 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) 1 ray_base14 rfl

/-- Base Graph 15: `dstar_4_4_w1` (`K = 12`, 2 bulk, `w_bb = 1`) -/
def ray_base15_pack : Nat := 8415886996022699645857233699179599643632726423602827819241222590940117103083116159935541237431229222151189701152865324135721674406267006013884044025597294728518647233262434542929335842985938431134825170354751239932383002594206079222232871975324643304042721285300167831774426965867027686350231401197664764119453233576683061235073371700016556552143857416824097984347541261200454390177096859822684506454578336675720052503412176760996804437034674974991051627969387399019238157259790735503803414776562532081751702154916586181289013675505894518969949783962371277716094392508235601757776891190495291562641720835964997905
def ray_base15 (s : Fin 511) : Nat := rayOf9 ray_base15_pack s
theorem realized_base15 : RealizedHEC9Vector ray_base15 := doubleStar10_certified (fun i : Fin 10 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) (fun i : Fin 10 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 1 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 0 | 9 => 0 | _ => 0) 1 ray_base15 rfl

/-- Base Graph 16: `dstar_4_5_w1` (`K = 12`, 2 bulk, `w_bb = 1`) -/
def ray_base16_pack : Nat := 8415886997859708758723752953592635531157937815200787854944856574357984102007125563557365426727057400737730148754609852225468282405316667598029455815535185482864058048043976387642845360244077614353284164893484209585985801272664276479867415292867808022964470877642581577807302450973145781658923633005809656797431961401276924542675901301337590152856273207007951500822002457150146153298659044461306488275630811890975131053639684971797002541853496531286546201908333552450677432366590695749029097940961226170803681797075971247709815495413036331643246681191714537068611877629993599271331354702192755520758907243798270225
def ray_base16 (s : Fin 511) : Nat := rayOf9 ray_base16_pack s
theorem realized_base16 : RealizedHEC9Vector ray_base16 := doubleStar10_certified (fun i : Fin 10 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) (fun i : Fin 10 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 1 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 0 | _ => 0) 1 ray_base16 rfl

/-- Base Graph 17: `dstar_5_5_w1` (`K = 12`, 2 bulk, `w_bb = 1`) -/
def ray_base17_pack : Nat := 143070078961655572511702405823050768699675032272348637994291466727338774946230565427211165301954280792773204951388064702138594716624826051325905472132868591707792212559203895723550973234710337595215035906633092402180263200318860196696027096732525578597411811531039677834859841283259323696317904677602466873743812349399428065721151312540326974952560838379474774100192663349205415867032520538038192215610748332384032059267213605106577792599689568027240961114913208774984506654734428272166900981182795334842134951384947234525463135870346129527594912839122084776893666004263871291533872243738625502359618857066594111761
def ray_base17 (s : Fin 511) : Nat := rayOf9 ray_base17_pack s
theorem realized_base17 : RealizedHEC9Vector ray_base17 := doubleStar10_certified (fun i : Fin 10 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 1 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) (fun i : Fin 10 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 0 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 1 | _ => 0) 1 ray_base17 rfl

/-- Base Graph 18: `dstar_4_4_w2` (`K = 12`, 2 bulk, `w_bb = 2`) -/
def ray_base18_pack : Nat := 8415886996022699645857233699179599643632726423602827824711393462568178202023677301934335231312979848817006333278411759490016612165397551845559468375004357199421683532306411508350876879922292510823810626957179273641707621633890999991280891229152690206143714530879729953910228886837694686217313352247205904483758132341613543694916628217776142023663798210965081900609212220992744136040694307941556255327156219462990305789552780854602820211188840809166279776867514443175709000032263063750974312863020529843790017829909271372121909537315169935762702119166889162658410315803011044883531076876751389121020853940885983505
def ray_base18 (s : Fin 511) : Nat := rayOf9 ray_base18_pack s
theorem realized_base18 : RealizedHEC9Vector ray_base18 := doubleStar10_certified (fun i : Fin 10 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) (fun i : Fin 10 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 1 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 0 | 9 => 0 | _ => 0) 2 ray_base18 rfl

/-- Base Graph 19: `dstar_5_5_w2` (`K = 12`, 2 bulk, `w_bb = 2`) -/
def ray_base19_pack : Nat := 143070078961655572511702405823050768699675032272348637994291466727338774946230565427211165301954280792773204951388064702138594716624826051325905472132871162707561020315726802739167192290918603224648529018395910952116656811046519816374201037635926339549005681754574334534731424579226855344998252750261736611081994802960448456918623105849948390773719007492443553630177209805057511441748633243720793568115388931049086529492806544597221103166156721793747537363096271878518195724256859864692191283190940452780615776436488592407753578378670843867942543518867482443093562148480199804567005510042794560684434390612534432017
def ray_base19 (s : Fin 511) : Nat := rayOf9 ray_base19_pack s
theorem realized_base19 : RealizedHEC9Vector ray_base19 := doubleStar10_certified (fun i : Fin 10 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 1 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | _ => 0) (fun i : Fin 10 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 0 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 1 | _ => 0) 2 ray_base19 rfl

/-- Base Graph 20: `bell10` (`K = 10`, 0 bulk) -/
def ray_base20_pack : Nat := 8383012439159984589647260447139921231232710724646996540551016485807536215763723724207534930856072299639665248079747262763271319428929768211975630522202792649718633405238962324169178043325112772739686495362400960511053184206118997295438291429990653611946197135108768877536206996117068938289661152473874181334468506512354280311039364611752936953866747390332333075903361380197322893218966088564163627226589368297685369287134786549716382753698077582551265541732218888571881015259784175675651518297800645041633966668655667723488883006851562573289283877515677731251892773650429361810079528196607756448922589045345746961
def ray_base20 (s : Fin 511) : Nat := rayOf9 ray_base20_pack s
theorem realized_base20 : RealizedHEC9Vector ray_base20 := bell10_certified ray_base20 rfl


def baseRay9 (g : Fin 21) : Fin 511 → Nat :=
  match g.val with
  | 0 => ray_base0
  | 1 => ray_base1
  | 2 => ray_base2
  | 3 => ray_base3
  | 4 => ray_base4
  | 5 => ray_base5
  | 6 => ray_base6
  | 7 => ray_base7
  | 8 => ray_base8
  | 9 => ray_base9
  | 10 => ray_base10
  | 11 => ray_base11
  | 12 => ray_base12
  | 13 => ray_base13
  | 14 => ray_base14
  | 15 => ray_base15
  | 16 => ray_base16
  | 17 => ray_base17
  | 18 => ray_base18
  | 19 => ray_base19
  | 20 => ray_base20
  | _ => ray_base20

theorem baseRay9_realized (g : Fin 21) : RealizedHEC9Vector (baseRay9 g) := by
  rcases g with ⟨gv, hlt⟩
  match gv with
  | 0 => exact realized_base0
  | 1 => exact realized_base1
  | 2 => exact realized_base2
  | 3 => exact realized_base3
  | 4 => exact realized_base4
  | 5 => exact realized_base5
  | 6 => exact realized_base6
  | 7 => exact realized_base7
  | 8 => exact realized_base8
  | 9 => exact realized_base9
  | 10 => exact realized_base10
  | 11 => exact realized_base11
  | 12 => exact realized_base12
  | 13 => exact realized_base13
  | 14 => exact realized_base14
  | 15 => exact realized_base15
  | 16 => exact realized_base16
  | 17 => exact realized_base17
  | 18 => exact realized_base18
  | 19 => exact realized_base19
  | 20 => exact realized_base20
  | _ + 21 => omega

/-- One-liner packed-integer certificate for any `S_10`-permuted base graph ray (hoisted `piInv`). -/
theorem realized9_permute_pack (bid : Fin 21) (r_pack pi_pack piInv_pack sig_pack : Nat)
    (h_eq : allFin511 (fun s => decide (rayOf9 r_pack s = baseRay9 bid (sigOf9 sig_pack s))) = true)
    (h_l : allFinAux 10 (fun i => decide (piOf10 piInv_pack (piOf10 pi_pack i) = i)) 10 (Nat.le_refl 10) = true)
    (h_r : allFinAux 10 (fun j => decide (piOf10 pi_pack (piOf10 piInv_pack j) = j)) 10 (Nat.le_refl 10) = true)
    (h_σ : let q0 := (piInv_pack % 16) % 10
           let q1 := ((piInv_pack >>> 4) % 16) % 10
           let q2 := ((piInv_pack >>> 8) % 16) % 10
           let q3 := ((piInv_pack >>> 12) % 16) % 10
           let q4 := ((piInv_pack >>> 16) % 16) % 10
           let q5 := ((piInv_pack >>> 20) % 16) % 10
           let q6 := ((piInv_pack >>> 24) % 16) % 10
           let q7 := ((piInv_pack >>> 28) % 16) % 10
           let q8 := ((piInv_pack >>> 32) % 16) % 10
           let q9 := ((piInv_pack >>> 36) % 16) % 10
           allFin511 (fun s => decide (subset9Mask (sigOf9 sig_pack s) = permMask9Fast q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 (subset9Mask s))) = true) :
    RealizedHEC9Vector (rayOf9 r_pack) := by
  have hfn : rayOf9 r_pack = fun s => baseRay9 bid (sigOf9 sig_pack s) := by
    funext s; exact of_decide_eq_true (allFin511_sound _ h_eq s)
  rw [hfn]
  exact realized9_permute _ (baseRay9_realized bid) (piOf10 pi_pack) (piOf10 piInv_pack) (sigOf9 sig_pack) h_l h_r h_σ

/-! ### Exact Bridge Between 511-Vector `facetVec` and Split Contraction Form `(I_idx, α, J_idx)` -/

def checkFacetSplit511 {m n : Nat}
    (facetVec : Fin 511 → Int) (I_idx : Fin m → Fin 511) (α : Fin m → Nat) (J_idx : Fin n → Fin 511) : Bool :=
  allFin511 (fun s =>
    decide (facetVec s =
      (natSumFin (fun i : Fin m => if I_idx i = s then α i else 0) : Int) -
      (natSumFin (fun j : Fin n => if J_idx j = s then 1 else 0) : Int)))

theorem intListSum_sub {α : Type v} (f g : α → Int) :
    ∀ (l : List α), intListSum (fun x => f x - g x) l = intListSum f l - intListSum g l
  | [] => rfl
  | a :: l => by
    simp only [intListSum, intListSum_sub f g l]
    omega

theorem facetVec511_split_eq {m n : Nat}
    (facetVec : Fin 511 → Int) (I_idx : Fin m → Fin 511) (α : Fin m → Nat) (J_idx : Fin n → Fin 511)
    (h_eq : checkFacetSplit511 facetVec I_idx α J_idx = true)
    (S : Fin 511 → Int) :
    intListSum (fun s : Fin 511 => facetVec s * S s) (List.finRange 511) =
    intListSum (fun i : Fin m => (α i : Int) * S (I_idx i)) (List.finRange m) -
    intListSum (fun j : Fin n => S (J_idx j)) (List.finRange n) := by
  have hcoord : ∀ s : Fin 511,
      facetVec s =
      intListSum (fun i : Fin m => if I_idx i = s then (α i : Int) else 0) (List.finRange m) -
      intListSum (fun j : Fin n => if J_idx j = s then (1 : Int) else 0) (List.finRange n) := by
    intro s
    have hs := of_decide_eq_true (allFin511_sound _ h_eq s)
    rw [hs, natSumFin_eq_natListSum, natSumFin_eq_natListSum, ← intListSum_ofNat, ← intListSum_ofNat]
    have hL : intListSum (fun i : Fin m => ((if I_idx i = s then α i else 0 : Nat) : Int)) (List.finRange m) =
              intListSum (fun i : Fin m => if I_idx i = s then (α i : Int) else 0) (List.finRange m) := by
      apply intListSum_congr; intro i _; by_cases h : I_idx i = s <;> simp [h]
    have hR : intListSum (fun j : Fin n => ((if J_idx j = s then 1 else 0 : Nat) : Int)) (List.finRange n) =
              intListSum (fun j : Fin n => if J_idx j = s then (1 : Int) else 0) (List.finRange n) := by
      apply intListSum_congr; intro j _; by_cases h : J_idx j = s <;> simp [h]
    rw [hL, hR]
  have h1 :
      intListSum (fun s : Fin 511 => facetVec s * S s) (List.finRange 511) =
      intListSum (fun s : Fin 511 =>
        intListSum (fun i : Fin m => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange m)) (List.finRange 511) -
      intListSum (fun s : Fin 511 =>
        intListSum (fun j : Fin n => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange n)) (List.finRange 511) := by
    rw [← intListSum_sub]
    apply intListSum_congr
    intro s _
    rw [hcoord s, Int.sub_mul, ← intListSum_mul_right, ← intListSum_mul_right]
  rw [h1]
  have hterm1 :
      intListSum (fun s : Fin 511 =>
        intListSum (fun i : Fin m => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange m)) (List.finRange 511) =
      intListSum (fun i : Fin m => (α i : Int) * S (I_idx i)) (List.finRange m) := by
    rw [intListSum_swap]
    apply intListSum_congr; intro i _
    have hcon :
        intListSum (fun s : Fin 511 => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange 511) =
        intListSum (fun s : Fin 511 => if s = I_idx i then (α i : Int) * S (I_idx i) else 0) (List.finRange 511) := by
      apply intListSum_congr; intro s _
      by_cases h : s = I_idx i
      · subst h; simp
      · have h' : I_idx i ≠ s := Ne.symm h
        simp [h, h']
    rw [hcon]
    exact intListSum_single_fin (I_idx i) ((α i : Int) * S (I_idx i))
  have hterm2 :
      intListSum (fun s : Fin 511 =>
        intListSum (fun j : Fin n => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange n)) (List.finRange 511) =
      intListSum (fun j : Fin n => S (J_idx j)) (List.finRange n) := by
    rw [intListSum_swap]
    apply intListSum_congr; intro j _
    have hcon :
        intListSum (fun s : Fin 511 => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange 511) =
        intListSum (fun s : Fin 511 => if s = J_idx j then S (J_idx j) else 0) (List.finRange 511) := by
      apply intListSum_congr; intro s _
      by_cases h : s = J_idx j
      · subst h; simp
      · have h' : J_idx j ≠ s := Ne.symm h
        simp [h, h']
    rw [hcon]
    exact intListSum_single_fin (J_idx j) (S (J_idx j))
  rw [hterm1, hterm2]

theorem nsmul_nat_eq (k x : Nat) : nsmul k x = k * x := by
  induction k with
  | zero => simp [nsmul]; rfl
  | succ k ih =>
    simp only [nsmul, ih]
    change x + k * x = (k + 1) * x
    rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]

/-- **ZERO-GAP UNIVERSAL GRAPH VALIDITY DIRECTLY ON THE 511-VECTOR `facetVec` (N = 9 / 10-PARTY, `Nat` WEIGHTS):**
    For EVERY finite vertex type `V`, finite vertex list `verts`, nonnegative integer edge weights `w`,
    10-party boundary assignment `bdry`, and global min-cuts `M s` (`s : Fin 511`),
    `0 ≤ ∑_{s < 511} facetVec s * cutWeight(M s)`! -/
theorem facetVec511_valid_all_finite_graphs_nat {m n nibs : Nat} (hn : n ≤ 4 * nibs)
    (facetVec : Fin 511 → Int) (I_idx : Fin m → Fin 511) (α : Fin m → Nat) (J_idx : Fin n → Fin 511)
    (h_split : checkFacetSplit511 facetVec I_idx α J_idx = true)
    (t : BTree m)
    (h_bnd : t.checkBound (2 ^ n) = true)
    (h_edges : t.checkAllEdges nibs (fun i => if hi : i < m then α ⟨i, hi⟩ else 0) = true)
    (h_zero : t.get 0 = 0)
    (h_bdry : allFinAux 9 (fun p =>
      decide (t.get (occBitVec (fun i => subset9 (I_idx i)) p) =
              (occBitVec (fun j => subset9 (J_idx j)) p).toNat)) 9 (Nat.le_refl 9) = true) :
    ∀ {V : Type u} (verts : List V) (w : V → V → Nat) (bdry : Fin 10 → V)
      (M : Fin 511 → (V → Bool)),
      (∀ s : Fin 511, IsMinCut verts w bdry (subset9 s) (M s)) →
      0 ≤ intListSum (fun s : Fin 511 => facetVec s * Int.ofNat (cutWeight verts w (M s))) (List.finRange 511) := by
  intro V verts w bdry M hM
  have hb : ∀ p : Fin 9,
      t.get (occBitVec (fun i => subset9 (I_idx i)) p) =
      (occBitVec (fun j => subset9 (J_idx j)) p).toNat := fun p =>
    of_decide_eq_true (allFinAux_sound 9 _ 9 (Nat.le_refl 9) h_bdry p p.isLt)
  have hcontr := btree_contraction_soundness hn verts w (fun _ _ => Nat.zero_le _) bdry
    (fun i => subset9 (I_idx i)) α (fun j => subset9 (J_idx j)) t h_bnd h_edges h_zero hb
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
  rw [facetVec511_split_eq facetVec I_idx α J_idx h_split (fun s => Int.ofNat (cutWeight verts w (M s)))]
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

/-- **UNIVERSAL `QNonneg` (`ℚ≥0`) GRAPH VALIDITY FOR N = 9 (10-PARTY) CONTRACTIONS.** -/
theorem facetVec511_valid_all_finite_graphs_QNonneg {m n nibs : Nat} (hn : n ≤ 4 * nibs)
    (I_idx : Fin m → Fin 511) (α : Fin m → Nat) (J_idx : Fin n → Fin 511)
    (t : BTree m)
    (h_bnd : t.checkBound (2 ^ n) = true)
    (h_edges : t.checkAllEdges nibs (fun i => if hi : i < m then α ⟨i, hi⟩ else 0) = true)
    (h_zero : t.get 0 = 0)
    (h_bdry : allFinAux 9 (fun p =>
      decide (t.get (occBitVec (fun i => subset9 (I_idx i)) p) =
              (occBitVec (fun j => subset9 (J_idx j)) p).toNat)) 9 (Nat.le_refl 9) = true) :
    ∀ {V : Type u} (verts : List V) (w : V → V → QNonneg) (bdry : Fin 10 → V)
      (U : Fin m → (V → Bool)) (_hU : ∀ i, Admissible bdry (subset9 (I_idx i)) (U i))
      (M : Fin n → (V → Bool)) (_hM : ∀ j, IsMinCut verts w bdry (subset9 (J_idx j)) (M j)),
      ole (listSum (fun j : Fin n => nsmul 1 (cutWeight verts w (M j))) (List.finRange n))
          (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) := by
  intro V verts w bdry U hU M hM
  have hb : ∀ p : Fin 9,
      t.get (occBitVec (fun i => subset9 (I_idx i)) p) =
      (occBitVec (fun j => subset9 (J_idx j)) p).toNat := fun p =>
    of_decide_eq_true (allFinAux_sound 9 _ 9 (Nat.le_refl 9) h_bdry p p.isLt)
  exact btree_contraction_soundness hn verts w (fun u v => qnonneg_zero_le (w u v)) bdry
    (fun i => subset9 (I_idx i)) α (fun j => subset9 (J_idx j)) t h_bnd h_edges h_zero hb
    U hU M hM

/-! ### Ultra-Fast Base-2^20 Kronecker GMP Linear Independence (`k = 510`, `D = 511`, `N = 9` HEC, any prime `2 ≤ p ≤ 43`) -/

def B510 : Nat := 1048576

/-- Repeated squaring `B510 ^ (2 ^ d)` for O(9)-depth base-2^20 packing verification. -/
def powB510Pow2 : Nat → Nat
  | 0 => B510
  | d + 1 => let p := powB510Pow2 d; p * p

theorem powB510Pow2_eq : ∀ d : Nat, powB510Pow2 d = B510 ^ (2 ^ d)
  | 0 => rfl
  | d + 1 => by
    simp only [powB510Pow2, powB510Pow2_eq d]
    rw [← Nat.pow_add, Nat.pow_succ, Nat.mul_two]

/-- Depth-`d` binary check that `x = ∑_{k < 2^d} f (off + k) * B510^k` with every `f (off + k) < B510`. -/
def checkPackPow2_B510 : (d : Nat) → Nat → Nat → (Nat → Nat) → Bool
  | 0, x, off, f => decide (x = f off) && decide (x < B510)
  | d + 1, x, off, f =>
    let B := powB510Pow2 d
    checkPackPow2_B510 d (x % B) off f && checkPackPow2_B510 d (x / B) (off + 2 ^ d) f

theorem checkPackPow2_B510_sound : ∀ (d x off : Nat) (f : Nat → Nat),
    checkPackPow2_B510 d x off f = true →
    x = natListSum (fun k : Fin (2 ^ d) => f (off + k.val) * B510 ^ k.val) (List.finRange (2 ^ d))
  | 0, x, off, f, h => by
    simp only [checkPackPow2_B510, Bool.and_eq_true] at h
    have hx := of_decide_eq_true h.1
    change x = natListSum (fun k : Fin 1 => f (off + k.val) * B510 ^ k.val) (List.finRange 1)
    rw [finRange_one]
    simp only [natListSum, Nat.add_zero, Nat.pow_zero, Nat.mul_one]
    exact hx
  | d + 1, x, off, f, h => by
    simp only [checkPackPow2_B510, Bool.and_eq_true] at h
    have hL := checkPackPow2_B510_sound d (x % powB510Pow2 d) off f h.1
    have hR := checkPackPow2_B510_sound d (x / powB510Pow2 d) (off + 2 ^ d) f h.2
    have hdiv : x = x % powB510Pow2 d + (x / powB510Pow2 d) * powB510Pow2 d := by
      have := Nat.div_add_mod x (powB510Pow2 d)
      rw [Nat.mul_comm] at this
      omega
    rw [hdiv, hL, hR, powB510Pow2_eq d]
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

/-- Depth-`d` binary check that `x` is a base-`B510` polynomial of length `< 2^d` with every digit `< p`
    (and digits `≥ 510` equal to `0`). -/
def checkPackLtp_510 (p : Nat) : (d : Nat) → Nat → Nat → Bool
  | 0, x, pos => if pos < 510 then decide (x < p) else decide (x = 0)
  | d + 1, x, pos =>
    let B := powB510Pow2 d
    checkPackLtp_510 p d (x % B) pos && checkPackLtp_510 p d (x / B) (pos + 2 ^ d)

theorem checkPackLtp_510_sound (p : Nat) (hp : p ≤ 43) : ∀ (d x pos : Nat),
    checkPackLtp_510 p d x pos = true →
    (∀ k, k < 2 ^ d →
      let dig := (x / B510 ^ k) % B510
      if pos + k < 510 then dig < p else dig = 0) ∧
    x = natListSum (fun k : Fin (2 ^ d) => ((x / B510 ^ k.val) % B510) * B510 ^ k.val) (List.finRange (2 ^ d))
  | 0, x, pos, h => by
    simp only [checkPackLtp_510] at h
    have hxlt : x < B510 := by
      unfold B510
      by_cases hp0 : pos < 510
      · simp only [hp0, ↓reduceIte] at h; have := of_decide_eq_true h; omega
      · simp only [hp0, ↓reduceIte] at h; have := of_decide_eq_true h; omega
    constructor
    · intro k hk
      have hk0 : k = 0 := by omega
      subst hk0
      simp only [Nat.pow_zero, Nat.div_one, Nat.mod_eq_of_lt hxlt, Nat.add_zero]
      by_cases hp0 : pos < 510
      · simp only [hp0, ↓reduceIte] at h ⊢; exact of_decide_eq_true h
      · simp only [hp0, ↓reduceIte] at h ⊢; exact of_decide_eq_true h
    · change x = natListSum (fun k : Fin 1 => ((x / B510 ^ k.val) % B510) * B510 ^ k.val) (List.finRange 1)
      rw [finRange_one]
      simp only [natListSum, Nat.pow_zero, Nat.div_one, Nat.mod_eq_of_lt hxlt, Nat.mul_one, Nat.add_zero]
  | d + 1, x, pos, h => by
    simp only [checkPackLtp_510, Bool.and_eq_true] at h
    have hL := checkPackLtp_510_sound p hp d (x % powB510Pow2 d) pos h.1
    have hR := checkPackLtp_510_sound p hp d (x / powB510Pow2 d) (pos + 2 ^ d) h.2
    have hB : powB510Pow2 d = B510 ^ (2 ^ d) := powB510Pow2_eq d
    have hdigL : ∀ k < 2 ^ d, ((x % powB510Pow2 d) / B510 ^ k) % B510 = (x / B510 ^ k) % B510 := by
      intro k hk
      rw [hB]
      have hsplit : 2 ^ d = k + 1 + (2 ^ d - k - 1) := by omega
      have hpow : B510 ^ (2 ^ d) = B510 ^ k * (B510 * B510 ^ (2 ^ d - k - 1)) := by
        conv => lhs; rw [hsplit, Nat.pow_add, Nat.pow_add, Nat.pow_one]
        rw [Nat.mul_assoc]
      have hdiv_mod : (x % (B510 ^ k * (B510 * B510 ^ (2 ^ d - k - 1)))) / B510 ^ k =
                      (x / B510 ^ k) % (B510 * B510 ^ (2 ^ d - k - 1)) := by
        rw [Nat.mod_mul_right_div_self]
      rw [hpow, hdiv_mod, Nat.mod_mul_right_mod]
    have hdigR : ∀ k < 2 ^ d, ((x / powB510Pow2 d) / B510 ^ k) % B510 = (x / B510 ^ (2 ^ d + k)) % B510 := by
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
    · have hdiv : x = x % powB510Pow2 d + (x / powB510Pow2 d) * powB510Pow2 d := by
        have := Nat.div_add_mod x (powB510Pow2 d)
        rw [Nat.mul_comm] at this; omega
      have hpow : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hcast : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
          natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
        intro n m hnm g; subst hnm; rfl
      rw [hcast (2 ^ (d + 1)) (2 ^ d + 2 ^ d) hpow, finRange_add, natListSum_append, natListSum_map, natListSum_map]
      conv => lhs; rw [hdiv, hL.2, hR.2]
      have hpL : natListSum (fun k : Fin (2 ^ d) => (((x % powB510Pow2 d) / B510 ^ k.val) % B510) * B510 ^ k.val) (List.finRange (2 ^ d)) =
                 natListSum (fun k : Fin (2 ^ d) => ((x / B510 ^ k.val) % B510) * B510 ^ k.val) (List.finRange (2 ^ d)) := by
        apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
        funext k; rw [hdigL k.val k.isLt]
      have hpR : natListSum (fun k : Fin (2 ^ d) => (((x / powB510Pow2 d) / B510 ^ k.val) % B510) * B510 ^ k.val) (List.finRange (2 ^ d)) * powB510Pow2 d =
                 natListSum (fun k : Fin (2 ^ d) => ((x / B510 ^ (2 ^ d + k.val)) % B510) * B510 ^ (2 ^ d + k.val)) (List.finRange (2 ^ d)) := by
        rw [← natListSum_mul_const_right]
        apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
        funext k
        rw [hdigR k.val k.isLt, hB, Nat.mul_assoc, ← Nat.pow_add, Nat.add_comm k.val (2 ^ d)]
      rw [hpL, hpR]

theorem btree_checkAllEdges_node {d : Nat} (nibs : Nat) (α : Nat → Nat) (l r : BTree d)
    (hl : l.checkAllEdges nibs α = true) (hr : r.checkAllEdges nibs α = true)
    (hz : BTree.checkZip nibs (α d) l r = true) :
    (BTree.node l r).checkAllEdges nibs α = true := by
  simp [BTree.checkAllEdges, hl, hr, hz]

theorem btree_checkZip_node {d : Nat} (nibs w : Nat) (l1 r1 l2 r2 : BTree d)
    (hl : BTree.checkZip nibs w l1 l2 = true) (hr : BTree.checkZip nibs w r1 r2 = true) :
    BTree.checkZip nibs w (.node l1 r1) (.node l2 r2) = true := by
  simp [BTree.checkZip, hl, hr]

private theorem mul_1764_add_one (x : Nat) : 1764 * x + x = 1765 * x := by omega
private theorem mul_le_mul_right_pow (u v b e : Nat) (h : u ≤ v) : u * b ^ e ≤ v * b ^ e :=
  Nat.mul_le_mul_right (b ^ e) h
private theorem mul_le_mul_pow (a b c d e : Nat) (h1 : a ≤ b) (h2 : 0 < c) (h3 : d ≤ e) :
    a * c ^ d ≤ b * c ^ e :=
  Nat.mul_le_mul h1 (Nat.pow_le_pow_right h2 h3)
private theorem pow_succ_comm (b e : Nat) : b ^ (e + 1) = b * b ^ e := by
  rw [Nat.pow_succ, Nat.mul_comm]
private theorem mul_assoc_le_pow (k c B e : Nat) (h1 : k * c ≤ B) :
    k * (c * B ^ e) ≤ B * B ^ e := by
  rw [← Nat.mul_assoc]
  exact Nat.mul_le_mul_right (B ^ e) h1

set_option exponentiation.threshold 512 in
/-- Exact Kronecker middle-coefficient extraction for length-510 mod-`p` (`p ≤ 43`) polynomials in base `B510 = 2^20`. -/
private theorem kron510_dot_extract_gen (p B : Nat) (hp : p ≤ 43) (hB_big : 510 * 1765 < B)
    (a b : Fin 510 → Nat) (ha : ∀ c, a c < p) (hb : ∀ c, b c < p) :
    let A := natListSum (fun c : Fin 510 => a c * B ^ c.val) (List.finRange 510)
    let C := natListSum (fun d : Fin 510 => b d * B ^ (509 - d.val)) (List.finRange 510)
    (((A * C) / B ^ 509) % B) = natListSum (fun c : Fin 510 => a c * b c) (List.finRange 510) := by
  intro A C
  have hBpos : 0 < B := by omega
  have hprod : A * C =
      natListSum (fun c : Fin 510 =>
        natListSum (fun d : Fin 510 => (a c * b d) * B ^ (c.val + (509 - d.val))) (List.finRange 510))
        (List.finRange 510) := by
    show natListSum (fun c : Fin 510 => a c * B ^ c.val) (List.finRange 510) * C = _
    rw [← natListSum_mul_const_right]
    apply congrArg (fun fn => natListSum fn (List.finRange 510))
    funext c
    show (a c * B ^ c.val) * natListSum (fun d : Fin 510 => b d * B ^ (509 - d.val)) (List.finRange 510) = _
    rw [← natListSum_mul_const_left]
    apply congrArg (fun fn => natListSum fn (List.finRange 510))
    funext d
    rw [Nat.pow_add]
    simp only [Nat.mul_assoc, Nat.mul_left_comm]
  let L := natListSum (fun c : Fin 510 =>
    natListSum (fun d : Fin 510 => if c.val < d.val then (a c * b d) * B ^ (c.val + (509 - d.val)) else 0) (List.finRange 510)) (List.finRange 510)
  let M := natListSum (fun c : Fin 510 => a c * b c) (List.finRange 510)
  let H := natListSum (fun c : Fin 510 =>
    natListSum (fun d : Fin 510 => if d.val < c.val then (a c * b d) * B ^ (c.val - d.val - 1) else 0) (List.finRange 510)) (List.finRange 510)
  have hdecomp : A * C = L + M * B ^ 509 + H * B ^ 510 := by
    rw [hprod]
    have hM_exp : M * B ^ 509 =
        natListSum (fun c : Fin 510 =>
          natListSum (fun d : Fin 510 => if c.val = d.val then (a c * b d) * B ^ (c.val + (509 - d.val)) else 0) (List.finRange 510)) (List.finRange 510) := by
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 510))
      funext c
      have hcon :
          natListSum (fun d : Fin 510 => if c.val = d.val then (a c * b d) * B ^ (c.val + (509 - d.val)) else 0) (List.finRange 510) =
          natListSum (fun d : Fin 510 => if d = c then (a c * b c) * B ^ 509 else 0) (List.finRange 510) := by
        apply congrArg (fun fn => natListSum fn (List.finRange 510))
        funext d
        by_cases he : d = c
        · subst he
          have he2 : d.val + (509 - d.val) = 509 := by omega
          simp only [he2, ↓reduceIte]
        · have hne : c.val ≠ d.val := fun h => he (Fin.ext h.symm)
          simp only [he, hne, ↓reduceIte]
      rw [hcon, natListSum_single_fin]
    have hH_exp : H * B ^ 510 =
        natListSum (fun c : Fin 510 =>
          natListSum (fun d : Fin 510 => if d.val < c.val then (a c * b d) * B ^ (c.val + (509 - d.val)) else 0) (List.finRange 510)) (List.finRange 510) := by
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 510))
      funext c
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 510))
      funext d
      by_cases hlt : d.val < c.val
      · simp only [hlt, ↓reduceIte, Nat.mul_assoc, ← Nat.pow_add]
        have heq : c.val - d.val - 1 + 510 = c.val + (509 - d.val) := by omega
        rw [heq]
      · simp only [hlt, ↓reduceIte, Nat.zero_mul]
    rw [hM_exp, hH_exp, ← natListSum_add, ← natListSum_add]
    apply congrArg (fun fn => natListSum fn (List.finRange 510))
    funext c
    rw [← natListSum_add, ← natListSum_add]
    apply congrArg (fun fn => natListSum fn (List.finRange 510))
    funext d
    by_cases h1 : c.val < d.val
    · have h2 : ¬ c.val = d.val := by omega
      have h3 : ¬ d.val < c.val := by omega
      simp only [h1, h2, h3, ↓reduceIte, Nat.add_zero]
    · by_cases h2 : c.val = d.val
      · simp only [h2, Nat.lt_irrefl, ↓reduceIte, Nat.zero_add, Nat.add_zero]
      · have h3 : d.val < c.val := by omega
        simp only [h1, h2, h3, ↓reduceIte, Nat.zero_add]
  have hL_lt : L < B ^ 509 := by
    have hrow : ∀ c : Fin 510,
        natListSum (fun d : Fin 510 => if c.val < d.val then (a c * b d) * B ^ (c.val + (509 - d.val)) else 0) (List.finRange 510)
        ≤ 1765 * B ^ 508 := by
      intro c
      have hsplit :
          natListSum (fun d : Fin 510 => if c.val < d.val then (a c * b d) * B ^ (c.val + (509 - d.val)) else 0) (List.finRange 510) ≤
          natListSum (fun d : Fin 510 => if d.val = c.val + 1 then 1764 * B ^ 508 else 0) (List.finRange 510) +
          natListSum (fun d : Fin 510 => if c.val + 1 < d.val then 1764 * B ^ 507 else 0) (List.finRange 510) := by
        rw [← natListSum_add]
        apply natListSum_le_natListSum
        intro d _
        have hab : a c * b d ≤ 1764 := by
          have ha2 : a c ≤ 42 := by have := ha c; omega
          have hb2 : b d ≤ 42 := by have := hb d; omega
          exact Nat.mul_le_mul ha2 hb2
        by_cases h1 : c.val < d.val
        · by_cases h2 : d.val = c.val + 1
          · have hexp : c.val + (509 - d.val) = 508 := by omega
            have hl : (if c.val < d.val then a c * b d * B ^ (c.val + (509 - d.val)) else 0) = a c * b d * B ^ 508 := by
              simp only [h1, hexp, ↓reduceIte]
            have hr : (if d.val = c.val + 1 then 1764 * B ^ 508 else 0) + (if c.val + 1 < d.val then 1764 * B ^ 507 else 0) = 1764 * B ^ 508 := by
              simp only [h2, Nat.lt_irrefl, ↓reduceIte, Nat.add_zero]
            rw [hl, hr]
            exact mul_le_mul_right_pow (a c * b d) 1764 B 508 hab
          · have h3 : c.val + 1 < d.val := by omega
            have hexp : c.val + (509 - d.val) ≤ 507 := by omega
            simp only [h1, h2, h3, ↓reduceIte, Nat.zero_add]
            exact mul_le_mul_pow (a c * b d) 1764 B (c.val + (509 - d.val)) 507 hab hBpos hexp
        · simp only [h1, ↓reduceIte]; exact Nat.zero_le _
      have hp1 : natListSum (fun d : Fin 510 => if d.val = c.val + 1 then 1764 * B ^ 508 else 0) (List.finRange 510) ≤ 1764 * B ^ 508 := by
        by_cases hlt : c.val + 1 < 510
        · let d0 : Fin 510 := ⟨c.val + 1, hlt⟩
          have hcon : natListSum (fun d : Fin 510 => if d.val = c.val + 1 then 1764 * B ^ 508 else 0) (List.finRange 510) =
                      natListSum (fun d : Fin 510 => if d = d0 then 1764 * B ^ 508 else 0) (List.finRange 510) := by
            apply congrArg (fun fn => natListSum fn (List.finRange 510))
            funext d
            by_cases he : d = d0
            · subst he; simp only [d0, ↓reduceIte]
            · have hne : d.val ≠ c.val + 1 := fun h => he (Fin.ext h)
              simp only [he, hne, ↓reduceIte]
          rw [hcon, natListSum_single_fin]
          exact Nat.le_refl _
        · have hz : natListSum (fun d : Fin 510 => if d.val = c.val + 1 then 1764 * B ^ 508 else 0) (List.finRange 510) = 0 := by
            apply natListSum_zero_fn; intro d _
            have hne : d.val ≠ c.val + 1 := by omega
            simp only [hne, ↓reduceIte]
          rw [hz]; exact Nat.zero_le _
      have hp2 : natListSum (fun d : Fin 510 => if c.val + 1 < d.val then 1764 * B ^ 507 else 0) (List.finRange 510) ≤ B ^ 508 := by
        have hle := natListSum_le_const (fun d : Fin 510 => if c.val + 1 < d.val then 1764 * B ^ 507 else 0)
          (1764 * B ^ 507) (List.finRange 510) (fun d _ => by split; exact Nat.le_refl _; exact Nat.zero_le _)
        rw [List.length_finRange] at hle
        have h508 := pow_succ_comm B 507
        rw [show (508 : Nat) = 507 + 1 from rfl, h508]
        have h510_le : 510 * 1764 ≤ B := by omega
        exact Nat.le_trans hle (mul_assoc_le_pow 510 1764 B 507 h510_le)
      exact Nat.le_trans hsplit (Nat.le_trans (Nat.add_le_add hp1 hp2) (Nat.le_of_eq (mul_1764_add_one (B ^ 508))))
    have hLle := natListSum_le_const _ (1765 * B ^ 508) (List.finRange 510) (fun c _ => hrow c)
    rw [List.length_finRange] at hLle
    have h509 := pow_succ_comm B 508
    rw [show (509 : Nat) = 508 + 1 from rfl, h509]
    have hpos : 0 < B ^ 508 := Nat.pow_pos hBpos
    calc L ≤ 510 * (1765 * B ^ 508) := hLle
      _ = (510 * 1765) * B ^ 508 := by rw [← Nat.mul_assoc]
      _ < B * B ^ 508 := Nat.mul_lt_mul_of_pos_right hB_big hpos
  have hM_lt : M < B := by
    have hle := natListSum_le_const (fun c : Fin 510 => a c * b c) 1764 (List.finRange 510) (fun c _ => by
      have ha2 : a c ≤ 42 := by have := ha c; omega
      have hb2 : b c ≤ 42 := by have := hb c; omega
      exact Nat.mul_le_mul ha2 hb2)
    rw [List.length_finRange] at hle
    omega
  rw [hdecomp]
  have h510 := pow_succ_comm B 509
  have hpos : 0 < B ^ 509 := Nat.pow_pos hBpos
  have hgrp : L + M * B ^ 509 + H * B ^ 510 = L + (M + H * B) * B ^ 509 := by
    rw [show (510 : Nat) = 509 + 1 from rfl, h510, Nat.add_assoc, ← Nat.mul_assoc, ← Nat.add_mul]
  rw [hgrp, Nat.add_mul_div_right _ _ hpos, Nat.div_eq_of_lt hL_lt, Nat.zero_add,
      Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hM_lt]

theorem kron510_dot_extract (p : Nat) (hp : p ≤ 43) (a b : Fin 510 → Nat)
    (ha : ∀ c, a c < p) (hb : ∀ c, b c < p) :
    let A := natListSum (fun c : Fin 510 => a c * B510 ^ c.val) (List.finRange 510)
    let C := natListSum (fun d : Fin 510 => b d * B510 ^ (509 - d.val)) (List.finRange 510)
    (((A * C) >>> 10180) % B510) = natListSum (fun c : Fin 510 => a c * b c) (List.finRange 510) := by
  intro A C
  have hshift_gen : ∀ (x e : Nat), x >>> (20 * e) = x / B510 ^ e := fun x e => by
    rw [Nat.shiftRight_eq_div_pow, Nat.pow_mul]; rfl
  rw [hshift_gen (A * C) 509]
  exact kron510_dot_extract_gen p B510 hp (by unfold B510; omega) a b ha hb

/-- Fast direct-traversal check of one row `Rp` against all 510 columns in `WTree : BTree 9` mod `p`. -/
def checkKronWTree510 (p rp rowIdx : Nat) : (d : Nat) → BTree d → Nat → Bool
  | 0, .leaf wp, j =>
    if j < 510 then decide ((((rp * wp) >>> 10180) % B510) % p = if rowIdx = j then 1 else 0) else true
  | d + 1, .node l r, j =>
    checkKronWTree510 p rp rowIdx d l j && checkKronWTree510 p rp rowIdx d r (j + 2 ^ d)

theorem checkKronWTree510_sound : ∀ (d : Nat) (t : BTree d) (p rp rowIdx off : Nat),
    checkKronWTree510 p rp rowIdx d t off = true →
    ∀ k, k < 2 ^ d → off + k < 510 →
      (((rp * t.get (BitVec.ofNat d k)) >>> 10180) % B510) % p = if rowIdx = off + k then 1 else 0
  | 0, .leaf wp, p, rp, rowIdx, off, h, k, hk, hlt => by
    have hk0 : k = 0 := by omega
    subst hk0
    simp only [Nat.add_zero] at hlt ⊢
    simp only [checkKronWTree510, hlt, ↓reduceIte] at h
    exact of_decide_eq_true h
  | d + 1, .node l r, p, rp, rowIdx, off, h, k, hk, hlt => by
    simp only [checkKronWTree510, Bool.and_eq_true] at h
    by_cases hlow : k < 2 ^ d
    · have hl := bitvec_ofNat_succ_low hlow
      simp only [BTree.get, hl.1, hl.2, Bool.false_eq_true, ↓reduceIte]
      exact checkKronWTree510_sound d l p rp rowIdx off h.1 k hlow hlt
    · have h2 : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hk' : k - 2 ^ d < 2 ^ d := by omega
      have heq_k : 2 ^ d + (k - 2 ^ d) = k := by omega
      have hh := bitvec_ofNat_succ_high hk'
      rw [heq_k] at hh
      simp only [BTree.get, hh.1, hh.2, ↓reduceIte]
      have hres := checkKronWTree510_sound d r p rp rowIdx (off + 2 ^ d) h.2 (k - 2 ^ d) hk' (by omega)
      have heq_off : off + 2 ^ d + (k - 2 ^ d) = off + k := by omega
      rwa [heq_off] at hres

/-- Fast `16 × 32` nested dispatch for `Fin 510` proofs. -/
theorem fin510_by_32 (P : Fin 510 → Prop)
    (h : ∀ (q r : Nat), q < 16 → r < 32 → 32 * q + r < 510 → P (Fin.ofNat 510 (32 * q + r))) :
    ∀ i : Fin 510, P i := fun ⟨iv, hlt⟩ => by
  have hq : iv / 32 < 16 := by omega
  have hr : iv % 32 < 32 := Nat.mod_lt iv (by omega)
  have heq : 32 * (iv / 32) + iv % 32 = iv := Nat.div_add_mod iv 32
  have hlt' : 32 * (iv / 32) + iv % 32 < 510 := by omega
  have hres := h (iv / 32) (iv % 32) hq hr hlt'
  have hfin : Fin.ofNat 510 (32 * (iv / 32) + iv % 32) = ⟨iv, hlt⟩ := by
    apply Fin.ext; simp [Fin.ofNat, heq, Nat.mod_eq_of_lt hlt]
  exact hfin ▸ hres

/-- **ULTRA-FAST BASE-2^20 KRONECKER GMP LINEAR INDEPENDENCE THEOREM (`k = 510`, `D = 511`, `N = 9` HEC, any `2 ≤ p ≤ 43`):**
    Proves exact linear independence over `ℤ` (hence `ℚ` and `ℝ`) of 510 realized 10-party graphs! -/
theorem modp_kron510_implies_linear_indep (p : Nat) (hp2 : 2 ≤ p) (hp43 : p ≤ 43)
    (R : Fin 510 → Fin 511 → Nat) (cols : Fin 510 → Fin 511)
    (Rp : Fin 510 → Nat) (WTree : BTree 9)
    (h_W : ∀ j : Fin 510, checkPackLtp_510 p 9 (WTree.get (BitVec.ofNat 9 j.val)) 0 = true)
    (h_match : ∀ i : Fin 510,
      checkPackPow2_B510 9 (Rp i) 0 (fun c => if hc : c < 510 then R i (cols ⟨c, hc⟩) % p else 0) = true)
    (h_inv : ∀ i : Fin 510, checkKronWTree510 p (Rp i) i.val 9 WTree 0 = true) :
    ∀ c : Fin 510 → Int,
      (∀ d : Fin 511, intListSum (fun i : Fin 510 => c i * (R i d : Int)) (List.finRange 510) = 0) →
      ∀ j : Fin 510, c j = 0 := by
  let wdig : Fin 510 → Fin 510 → Nat := fun c j =>
    ((WTree.get (BitVec.ofNat 9 j.val) / B510 ^ (509 - c.val)) % B510)
  apply mod_inv_implies_linear_indep (p : Int) (by omega) (fun i d => (R i d : Int)) cols (fun c j => (wdig c j : Int))
  intro i j
  have hcast_fin : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
      natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
    intro n m hnm g; subst hnm; rfl
  have h512eq : (2 : Nat) ^ 9 = 510 + 2 := rfl
  have hRp_eq : Rp i = natListSum (fun c : Fin 510 => (R i (cols c) % p) * B510 ^ c.val) (List.finRange 510) := by
    have h512 := checkPackPow2_B510_sound 9 (Rp i) 0 (fun c => if hc : c < 510 then R i (cols ⟨c, hc⟩) % p else 0) (h_match i)
    rw [h512, hcast_fin (2 ^ 9) (510 + 2) h512eq, finRange_add 510 2, natListSum_append, natListSum_map, natListSum_map]
    have htail : natListSum (fun k : Fin 2 => (if hc : 0 + (510 + k.val) < 510 then R i (cols ⟨0 + (510 + k.val), hc⟩) % p else 0) * B510 ^ (510 + k.val)) (List.finRange 2) = 0 := by
      apply natListSum_zero_fn; intro k _
      have hne : ¬ 510 + k.val < 510 := by omega
      simp only [Nat.zero_add, hne, ↓reduceDIte, Nat.zero_mul]
    rw [htail, Nat.add_zero]
    apply congrArg (fun fn => natListSum fn (List.finRange 510))
    funext c; simp [c.isLt]
  have hWj_s := checkPackLtp_510_sound p hp43 9 (WTree.get (BitVec.ofNat 9 j.val)) 0 (h_W j)
  have hWj_ltp : ∀ c : Fin 510, wdig c j < p := by
    intro c
    have h := hWj_s.1 (509 - c.val) (by omega)
    have hlt : 0 + (509 - c.val) < 510 := by omega
    simp only [hlt, ↓reduceIte] at h
    exact h
  have hWj_eq : WTree.get (BitVec.ofNat 9 j.val) =
      natListSum (fun d : Fin 510 => wdig d j * B510 ^ (509 - d.val)) (List.finRange 510) := by
    let wp := WTree.get (BitVec.ofNat 9 j.val)
    show wp = natListSum (fun d : Fin 510 => wdig d j * B510 ^ (509 - d.val)) (List.finRange 510)
    have h512 : wp = natListSum (fun k : Fin (2 ^ 9) => ((wp / B510 ^ k.val) % B510) * B510 ^ k.val) (List.finRange (2 ^ 9)) := hWj_s.2
    rw [h512, hcast_fin (2 ^ 9) (510 + 2) h512eq, finRange_add 510 2, natListSum_append, natListSum_map, natListSum_map]
    have htail : natListSum (fun k : Fin 2 => ((wp / B510 ^ (510 + k.val)) % B510) * B510 ^ (510 + k.val)) (List.finRange 2) = 0 := by
      apply natListSum_zero_fn; intro k _
      have h := hWj_s.1 (510 + k.val) (by omega)
      have hge : ¬ 0 + (510 + k.val) < 510 := by omega
      simp only [hge, ↓reduceIte] at h
      simp only [wp, h, Nat.zero_mul]
    rw [htail, Nat.add_zero]
    have hrev : ∀ (f : Fin 510 → Nat),
        natListSum f (List.finRange 510) =
        natListSum (fun d : Fin 510 => f ⟨509 - d.val, by omega⟩) (List.finRange 510) := by
      intro f
      have hsub : ∀ (m : Nat) (hm : m ≤ 510),
          natListSum (fun k : Fin m => f ⟨k.val, by omega⟩) (List.finRange m) =
          natListSum (fun k : Fin m => f ⟨m - 1 - k.val, by omega⟩) (List.finRange m) := by
        intro m hm
        induction m with
        | zero => rfl
        | succ m ih =>
          have h1 : natListSum (fun k : Fin (m + 1) => f ⟨k.val, by omega⟩) (List.finRange (m + 1)) =
                    natListSum (fun k : Fin m => f ⟨k.val, by omega⟩) (List.finRange m) + f ⟨m, by omega⟩ := by
            rw [finRange_add m 1, natListSum_append, natListSum_map, natListSum_map, finRange_one]
            simp only [natListSum, Nat.add_zero]
          have h2 : natListSum (fun k : Fin (m + 1) => f ⟨m + 1 - 1 - k.val, by omega⟩) (List.finRange (m + 1)) =
                    f ⟨m, by omega⟩ + natListSum (fun k : Fin m => f ⟨m - 1 - k.val, by omega⟩) (List.finRange m) := by
            rw [List.finRange_succ, natListSum, natListSum_map]
            have hhead : f ⟨m + 1 - 1 - (0 : Fin (m + 1)).val, by omega⟩ = f ⟨m, by omega⟩ := by
              apply congrArg f; apply Fin.ext; simp
            have htail : natListSum (fun k : Fin m => f ⟨m + 1 - 1 - k.succ.val, by omega⟩) (List.finRange m) =
                         natListSum (fun k : Fin m => f ⟨m - 1 - k.val, by omega⟩) (List.finRange m) := by
              apply congrArg (fun fn => natListSum fn (List.finRange m))
              funext k
              apply congrArg f; apply Fin.ext; simp only [Fin.val_succ]; omega
            rw [hhead, htail]
          rw [h1, h2, ih (by omega), Nat.add_comm]
      exact hsub 510 (Nat.le_refl 510)
    exact hrev (fun k : Fin 510 => ((wp / B510 ^ k.val) % B510) * B510 ^ k.val)
  have hkron := kron510_dot_extract p hp43 (fun c => R i (cols c) % p) (fun d => wdig d j)
    (fun c => Nat.mod_lt _ (by omega)) hWj_ltp
  rw [← hRp_eq, ← hWj_eq] at hkron
  have hchk := checkKronWTree510_sound 9 WTree p (Rp i) i.val 0 (h_inv i) j.val (by omega) (by omega)
  simp only [Nat.zero_add] at hchk
  rw [hkron] at hchk
  have hmod_sum :
      natListSum (fun c : Fin 510 => R i (cols c) * wdig c j) (List.finRange 510) % p =
      natListSum (fun c : Fin 510 => (R i (cols c) % p) * wdig c j) (List.finRange 510) % p := by
    have hgen : ∀ (l : List (Fin 510)),
        natListSum (fun c => R i (cols c) * wdig c j) l % p =
        natListSum (fun c => (R i (cols c) % p) * wdig c j) l % p := by
      intro l
      induction l with
      | nil => rfl
      | cons a tl ih =>
        simp only [natListSum]
        rw [Nat.add_mod, ih, ← Nat.add_mod]
        have hm : (R i (cols a) * wdig a j) % p = ((R i (cols a) % p) * wdig a j) % p := by
          conv => lhs; rw [Nat.mul_mod]
          conv => rhs; rw [Nat.mul_mod, Nat.mod_mod]
        rw [Nat.add_mod, hm, ← Nat.add_mod]
    exact hgen (List.finRange 510)
  have hsum_int :
      intListSum (fun c : Fin 510 => (R i (cols c) : Int) * (wdig c j : Int)) (List.finRange 510) =
      ((natListSum (fun c : Fin 510 => R i (cols c) * wdig c j) (List.finRange 510) : Nat) : Int) := by
    rw [← intListSum_ofNat]
    apply intListSum_congr; intro c _; exact (Int.natCast_mul _ _).symm
  rw [hsum_int]
  change ((natListSum (fun c : Fin 510 => R i (cols c) * wdig c j) (List.finRange 510) : Nat) : Int) % ((p : Nat) : Int) = _
  rw [← Int.natCast_emod, hmod_sum, hchk]
  by_cases h : i = j
  · subst h; simp
  · have hne : i.val ≠ j.val := fun hv => h (Fin.ext hv)
    simp [h, hne]

end HEC9WitnessGraphs

#print axioms HEC9WitnessGraphs.bell10_certified
#print axioms HEC9WitnessGraphs.star10_certified
#print axioms HEC9WitnessGraphs.doubleStar10_certified
#print axioms HEC9WitnessGraphs.baseRay9_realized
#print axioms HEC9WitnessGraphs.realized9_permute
#print axioms HEC9WitnessGraphs.realized9_permute_pack
#print axioms HEC9WitnessGraphs.facetVec511_valid_all_finite_graphs_nat
#print axioms HEC9WitnessGraphs.facetVec511_valid_all_finite_graphs_QNonneg
#print axioms HEC9WitnessGraphs.modp_kron510_implies_linear_indep
