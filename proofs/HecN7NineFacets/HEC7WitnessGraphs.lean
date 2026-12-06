import HECArbitraryGraph

namespace HEC7WitnessGraphs
open HECArbitraryGraph

def f127 (k : Nat) : Fin 127 := ⟨k % 127, Nat.mod_lt _ (by omega)⟩
def f8 (k : Nat) : Fin 8 := ⟨k % 8, Nat.mod_lt _ (by omega)⟩
def rayOf (pack : Nat) (s : Fin 127) : Nat := (pack >>> (4 * s.val)) % 16
def sigOf (pack : Nat) (s : Fin 127) : Fin 127 := f127 ((pack >>> (8 * s.val)) % 256)
def piOf (pack : Nat) (i : Fin 8) : Fin 8 := f8 ((pack >>> (4 * i.val)) % 16)

/-- Canonical 127-subset bitmask ordering for N=7 (lexicographic by cardinality 1..7). -/
def subset7Mask_pack : Nat := 349724231375760698280044583243796841940895856239696596462119093469696663271822045133068849488751410711150059403380086499313966861034888390178567458220262552619800944340293250481060324741076794959161357065079129784768328658310593186559474204464676156968425648007537156749949767838650100778731515361158758913
def subset7Mask (s : Fin 127) : Nat := (subset7Mask_pack >>> (8 * s.val)) % 256

def subset7 (s : Fin 127) (p : Fin 7) : Bool := (subset7Mask s).testBit p.val

/-- Exact textbook definition of a realized N=7 (8-party) holographic graph entropy vector:
    there exists a finite weighted graph `(Fin K, w, bdry)` whose exact global min-cut
    weight (`IsMinCut`) equals `v s` for EVERY ONE of the 127 nonempty party subsets `s`. -/
def RealizedHEC7Vector (v : Fin 127 → Nat) : Prop :=
  ∃ (K : Nat) (w : Fin K → Fin K → Nat) (bdry : Fin 8 → Fin K),
    ∀ s : Fin 127, ∃ U : Fin K → Bool,
      IsMinCut (List.finRange K) w bdry (subset7 s) U ∧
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

def bitOf7 (m i : Nat) : Bool := if i < 7 then m.testBit i else false

theorem bitOf7_eq_fullInd (m : Nat) (i : Fin 8) :
    bitOf7 m i.val = fullInd (fun q : Fin 7 => m.testBit q.val) i := by
  simp only [bitOf7, fullInd]
  by_cases h : i.val < 7 <;> simp [h]

/-- Pack all 7 permuted subset bits into ONE 7-bit `Nat` for 10x faster `S_8` permutation checks. -/
def permMask7 (π_inv : Fin 8 → Fin 8) (m : Nat) : Nat :=
  let fl := bitOf7 m (π_inv ⟨7, by omega⟩).val
  pushBit (bitOf7 m (π_inv ⟨0, by omega⟩).val != fl)
   (pushBit (bitOf7 m (π_inv ⟨1, by omega⟩).val != fl)
    (pushBit (bitOf7 m (π_inv ⟨2, by omega⟩).val != fl)
     (pushBit (bitOf7 m (π_inv ⟨3, by omega⟩).val != fl)
      (pushBit (bitOf7 m (π_inv ⟨4, by omega⟩).val != fl)
       (pushBit (bitOf7 m (π_inv ⟨5, by omega⟩).val != fl)
        (pushBit (bitOf7 m (π_inv ⟨6, by omega⟩).val != fl) 0))))))

theorem testBit_permMask7 (π_inv : Fin 8 → Fin 8) (m : Nat) (p : Fin 7) :
    (permMask7 π_inv m).testBit p.val = permSubset π_inv (fun q => m.testBit q.val) p := by
  rcases p with ⟨pv, hp⟩
  simp only [permMask7, permSubset, Fin.last]
  match pv with
  | 0 => rw [testBit_pushBit_zero, bitOf7_eq_fullInd, bitOf7_eq_fullInd]; rfl
  | 1 => rw [testBit_pushBit_succ, testBit_pushBit_zero, bitOf7_eq_fullInd, bitOf7_eq_fullInd]; rfl
  | 2 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf7_eq_fullInd, bitOf7_eq_fullInd]; rfl
  | 3 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf7_eq_fullInd, bitOf7_eq_fullInd]; rfl
  | 4 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf7_eq_fullInd, bitOf7_eq_fullInd]; rfl
  | 5 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf7_eq_fullInd, bitOf7_eq_fullInd]; rfl
  | 6 => rw [testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_succ, testBit_pushBit_zero, bitOf7_eq_fullInd, bitOf7_eq_fullInd]; rfl
  | _ + 7 => omega

/-- `S_8` boundary-relabeling preserves `RealizedHEC7Vector` via fast 7-bit mask equality! -/
theorem realized7_permute (v : Fin 127 → Nat) (hv : RealizedHEC7Vector v)
    (π π_inv : Fin 8 → Fin 8) (σ : Fin 127 → Fin 127)
    (h_l : allFinAux 8 (fun i => decide (π_inv (π i) = i)) 8 (Nat.le_refl 8) = true)
    (h_r : allFinAux 8 (fun j => decide (π (π_inv j) = j)) 8 (Nat.le_refl 8) = true)
    (h_σ : allFin127 (fun s => decide (subset7Mask (σ s) = permMask7 π_inv (subset7Mask s))) = true) :
    RealizedHEC7Vector (fun s => v (σ s)) := by
  rcases hv with ⟨K, w, bdry, hmin⟩
  have hL : ∀ i, π_inv (π i) = i := fun i =>
    of_decide_eq_true (allFinAux_sound 8 _ 8 (Nat.le_refl 8) h_l i i.isLt)
  have hR : ∀ j, π (π_inv j) = j := fun j =>
    of_decide_eq_true (allFinAux_sound 8 _ 8 (Nat.le_refl 8) h_r j j.isLt)
  refine ⟨K, w, fun i => bdry (π i), fun s => ?_⟩
  rcases hmin (σ s) with ⟨U, hUmin, hUwt⟩
  have hsub : subset7 (σ s) = permSubset π_inv (subset7 s) := by
    have hm : subset7Mask (σ s) = permMask7 π_inv (subset7Mask s) :=
      of_decide_eq_true (allFin127_sound _ h_σ s)
    funext p
    simp only [subset7, hm]
    exact testBit_permMask7 π_inv (subset7Mask s) p
  rw [hsub] at hUmin
  refine ⟨fun u => U u != fullInd (subset7 s) (π_inv (Fin.last 7)), ?_, ?_⟩
  · exact isMinCut_permute_bdry (List.finRange K) w bdry π π_inv hL hR (subset7 s) U hUmin
  · rw [cutWeight_xor_const]
    exact hUwt

/-- Universal single-`rfl` certifier for an `(8 + B)`-vertex base graph across all 127 subsets. -/
def checkBaseGraph7 (B : Nat) (w : Fin (8 + B) → Fin (8 + B) → Nat)
    (bestB : Fin 127 → Nat) (ray : Fin 127 → Nat) : Bool :=
  allFin127 (fun s =>
    let U := mkBulkCut 7 B (subset7 s) (bestB s)
    let cw := cutWeight (List.finRange (8 + B)) w U
    decide (cw = ray s) &&
    (List.range (2 ^ B)).all (fun b =>
      decide (cw ≤ cutWeight (List.finRange (8 + B)) w (mkBulkCut 7 B (subset7 s) b))))

theorem baseGraph7_certified (B : Nat) (w : Fin (8 + B) → Fin (8 + B) → Nat)
    (bestB : Fin 127 → Nat) (ray : Fin 127 → Nat)
    (h : checkBaseGraph7 B w bestB ray = true) :
    RealizedHEC7Vector ray := by
  refine ⟨8 + B, w, bdryPrefix 7 B, fun s => ?_⟩
  have hs := allFin127_sound _ h s
  simp only [Bool.and_eq_true] at hs
  refine ⟨mkBulkCut 7 B (subset7 s) (bestB s), ?_, of_decide_eq_true hs.1⟩
  exact small_bulk_isMinCut 7 B w (subset7 s) (bestB s) hs.2

/-! ### Base Graph 0: `bell_ab` (K = 8 = 8 + 0 bulk vertices) -/
def w_base0 (u v : Fin 8) : Nat :=
  match u.val, v.val with
  | 0, 1 => 1
  | 1, 0 => 1
  | _, _ => 0

def bestB_base0_pack : Nat := 0
def bestB_base0 (s : Fin 127) : Nat := (bestB_base0_pack >>> s.val) % 2

def ray_base0_pack : Nat := 3477977521702606088533064317883182827193572964288285057550845952889432555289531445075239143644488908281875218552149179450552911892076630665854841782289
def ray_base0 (s : Fin 127) : Nat := rayOf ray_base0_pack s

theorem realized_base0 : RealizedHEC7Vector ray_base0 :=
  baseGraph7_certified 0 w_base0 bestB_base0 ray_base0 rfl

/-! ### Base Graph 1: `star4_1111` (K = 9 = 8 + 1 bulk vertices) -/
def w_base1 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 8 => 1
  | 8, 0 => 1
  | 1, 8 => 1
  | 8, 1 => 1
  | 2, 8 => 1
  | 8, 2 => 1
  | 3, 8 => 1
  | 8, 3 => 1
  | _, _ => 0

def bestB_base1_pack : Nat := 169551695190903816655825787325192863744
def bestB_base1 (s : Fin 127) : Nat := (bestB_base1_pack >>> s.val) % 2

def ray_base1_pack : Nat := 3491563396592022353137730630827855862519522123308777385158431333647213682948350879425928350361543373225523318878471550984533702097450263638269614887185
def ray_base1 (s : Fin 127) : Nat := rayOf ray_base1_pack s

theorem realized_base1 : RealizedHEC7Vector ray_base1 :=
  baseGraph7_certified 1 w_base1 bestB_base1 ray_base1 rfl

/-! ### Base Graph 2: `star5_11112` (K = 9 = 8 + 1 bulk vertices) -/
def w_base2 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 8 => 1
  | 8, 0 => 1
  | 1, 8 => 1
  | 8, 1 => 1
  | 2, 8 => 1
  | 8, 2 => 1
  | 3, 8 => 1
  | 8, 3 => 1
  | 4, 8 => 2
  | 8, 4 => 2
  | _, _ => 0

def bestB_base2_pack : Nat := 170098255455441762303959453792349454336
def bestB_base2 (s : Fin 127) : Nat := (bestB_base2_pack >>> s.val) % 2

def ray_base2_pack : Nat := 3491663292551586733397078654233239034304781664596800246857281903093456031307492320332892968418387647302892081461922899034351572724444239944368965947665
def ray_base2 (s : Fin 127) : Nat := rayOf ray_base2_pack s

theorem realized_base2 : RealizedHEC7Vector ray_base2 :=
  baseGraph7_certified 1 w_base2 bestB_base2 ray_base2 rfl

/-! ### Base Graph 3: `star6_111111` (K = 9 = 8 + 1 bulk vertices) -/
def w_base3 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 8 => 1
  | 8, 0 => 1
  | 1, 8 => 1
  | 8, 1 => 1
  | 2, 8 => 1
  | 8, 2 => 1
  | 3, 8 => 1
  | 8, 3 => 1
  | 4, 8 => 1
  | 8, 4 => 1
  | 5, 8 => 1
  | 8, 5 => 1
  | _, _ => 0

def bestB_base3_pack : Nat := 170141183154186167523531286236931031040
def bestB_base3 (s : Fin 127) : Nat := (bestB_base3_pack >>> s.val) % 2

def ray_base3_pack : Nat := 3491616466320540930150509268264387162377764545630417588298003659786128636471646410247817319013661851712090696928097047807850406015885957828606698787089
def ray_base3 (s : Fin 127) : Nat := rayOf ray_base3_pack s

theorem realized_base3 : RealizedHEC7Vector ray_base3 :=
  baseGraph7_certified 1 w_base3 bestB_base3 ray_base3 rfl

/-! ### Base Graph 4: `star6_111113` (K = 9 = 8 + 1 bulk vertices) -/
def w_base4 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 8 => 1
  | 8, 0 => 1
  | 1, 8 => 1
  | 8, 1 => 1
  | 2, 8 => 1
  | 8, 2 => 1
  | 3, 8 => 1
  | 8, 3 => 1
  | 4, 8 => 1
  | 8, 4 => 1
  | 5, 8 => 3
  | 8, 5 => 3
  | _, _ => 0

def bestB_base4_pack : Nat := 170119718311606076443407650401139294208
def bestB_base4 (s : Fin 127) : Nat := (bestB_base4_pack >>> s.val) % 2

def ray_base4_pack : Nat := 3491622709818013703916718519732065245406417899865326740401077161831655847498205557433284482113099840941980525950904910516618884737109142158267496075537
def ray_base4 (s : Fin 127) : Nat := rayOf ray_base4_pack s

theorem realized_base4 : RealizedHEC7Vector ray_base4 :=
  baseGraph7_certified 1 w_base4 bestB_base4 ray_base4 rfl

/-! ### Base Graph 5: `star8_11111113` (K = 9 = 8 + 1 bulk vertices) -/
def w_base5 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 8 => 1
  | 8, 0 => 1
  | 1, 8 => 1
  | 8, 1 => 1
  | 2, 8 => 1
  | 8, 2 => 1
  | 3, 8 => 1
  | 8, 3 => 1
  | 4, 8 => 1
  | 8, 4 => 1
  | 5, 8 => 1
  | 8, 5 => 1
  | 6, 8 => 1
  | 8, 6 => 1
  | 7, 8 => 3
  | 8, 7 => 3
  | _, _ => 0

def bestB_base5_pack : Nat := 169476569462576773795235400185743933440
def bestB_base5 (s : Fin 127) : Nat := (bestB_base5_pack >>> s.val) % 2

def ray_base5_pack : Nat := 171089215785712300699006015784945836807533778128670900035201790925286738150495339630665828292270060398286372803731302197668545494574263257315821784994065
def ray_base5 (s : Fin 127) : Nat := rayOf ray_base5_pack s

theorem realized_base5 : RealizedHEC7Vector ray_base5 :=
  baseGraph7_certified 1 w_base5 bestB_base5 ray_base5 rfl

def baseRay7 (g : Fin 6) : Fin 127 → Nat :=
  match g.val with
  | 0 => ray_base0
  | 1 => ray_base1
  | 2 => ray_base2
  | 3 => ray_base3
  | 4 => ray_base4
  | 5 => ray_base5
  | _ => ray_base0

theorem baseRay7_realized (g : Fin 6) : RealizedHEC7Vector (baseRay7 g) := by
  rcases g with ⟨gv, hlt⟩
  match gv with
  | 0 => exact realized_base0
  | 1 => exact realized_base1
  | 2 => exact realized_base2
  | 3 => exact realized_base3
  | 4 => exact realized_base4
  | 5 => exact realized_base5
  | _ + 6 => omega

/-- One-liner packed-integer certificate for any `S_8`-permuted base graph ray! -/
theorem realized7_permute_pack (bid : Fin 6) (r_pack pi_pack piInv_pack sig_pack : Nat)
    (h_eq : allFin127 (fun s => decide (rayOf r_pack s = baseRay7 bid (sigOf sig_pack s))) = true)
    (h_l : allFinAux 8 (fun i => decide (piOf piInv_pack (piOf pi_pack i) = i)) 8 (Nat.le_refl 8) = true)
    (h_r : allFinAux 8 (fun j => decide (piOf pi_pack (piOf piInv_pack j) = j)) 8 (Nat.le_refl 8) = true)
    (h_σ : allFin127 (fun s => decide (subset7Mask (sigOf sig_pack s) = permMask7 (piOf piInv_pack) (subset7Mask s))) = true) :
    RealizedHEC7Vector (rayOf r_pack) := by
  have hfn : rayOf r_pack = fun s => baseRay7 bid (sigOf sig_pack s) := by
    funext s; exact of_decide_eq_true (allFin127_sound _ h_eq s)
  rw [hfn]
  exact realized7_permute _ (baseRay7_realized bid) (piOf pi_pack) (piOf piInv_pack) (sigOf sig_pack) h_l h_r h_σ

/-! ### Exact Bridge Between 127-Vector `facetVec` and Split Contraction Form `(I_idx, α, J_idx)` -/

def checkFacetSplit127 {m n : Nat}
    (facetVec : Fin 127 → Int) (I_idx : Fin m → Fin 127) (α : Fin m → Nat) (J_idx : Fin n → Fin 127) : Bool :=
  allFin127 (fun s =>
    decide (facetVec s =
      (natSumFin (fun i : Fin m => if I_idx i = s then α i else 0) : Int) -
      (natSumFin (fun j : Fin n => if J_idx j = s then 1 else 0) : Int)))

theorem intListSum_sub {α : Type v} (f g : α → Int) :
    ∀ (l : List α), intListSum (fun x => f x - g x) l = intListSum f l - intListSum g l
  | [] => rfl
  | a :: l => by
    simp only [intListSum, intListSum_sub f g l]
    omega

theorem facetVec127_split_eq {m n : Nat}
    (facetVec : Fin 127 → Int) (I_idx : Fin m → Fin 127) (α : Fin m → Nat) (J_idx : Fin n → Fin 127)
    (h_eq : checkFacetSplit127 facetVec I_idx α J_idx = true)
    (S : Fin 127 → Int) :
    intListSum (fun s : Fin 127 => facetVec s * S s) (List.finRange 127) =
    intListSum (fun i : Fin m => (α i : Int) * S (I_idx i)) (List.finRange m) -
    intListSum (fun j : Fin n => S (J_idx j)) (List.finRange n) := by
  have hcoord : ∀ s : Fin 127,
      facetVec s =
      intListSum (fun i : Fin m => if I_idx i = s then (α i : Int) else 0) (List.finRange m) -
      intListSum (fun j : Fin n => if J_idx j = s then (1 : Int) else 0) (List.finRange n) := by
    intro s
    have hs := of_decide_eq_true (allFin127_sound _ h_eq s)
    rw [hs, natSumFin_eq_natListSum, natSumFin_eq_natListSum, ← intListSum_ofNat, ← intListSum_ofNat]
    congr 1
    · apply intListSum_congr; intro i _; by_cases h : I_idx i = s <;> simp [h]
    · apply intListSum_congr; intro j _; by_cases h : J_idx j = s <;> simp [h]
  have h1 :
      intListSum (fun s : Fin 127 => facetVec s * S s) (List.finRange 127) =
      intListSum (fun s : Fin 127 =>
        intListSum (fun i : Fin m => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange m)) (List.finRange 127) -
      intListSum (fun s : Fin 127 =>
        intListSum (fun j : Fin n => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange n)) (List.finRange 127) := by
    rw [← intListSum_sub]
    apply intListSum_congr
    intro s _
    rw [hcoord s, Int.sub_mul, ← intListSum_mul_right, ← intListSum_mul_right]
  rw [h1]
  congr 1
  · rw [intListSum_swap]
    apply intListSum_congr; intro i _
    have hcon :
        intListSum (fun s : Fin 127 => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange 127) =
        intListSum (fun s : Fin 127 => if s = I_idx i then (α i : Int) * S (I_idx i) else 0) (List.finRange 127) := by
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
        intListSum (fun s : Fin 127 => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange 127) =
        intListSum (fun s : Fin 127 => if s = J_idx j then S (J_idx j) else 0) (List.finRange 127) := by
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

theorem listSum_nat_eq {α : Type v} (f : α → Nat) :
    ∀ (l : List α), listSum f l = natListSum f l
  | [] => rfl
  | a :: l => by
    simp only [listSum, natListSum, listSum_nat_eq f l]
    rfl

/-- **ZERO-GAP UNIVERSAL GRAPH VALIDITY DIRECTLY ON THE 127-VECTOR `facetVec` (N = 7 / 8-PARTY):**
    For EVERY finite vertex type `V`, finite vertex list `verts`, nonnegative integer edge weights `w`,
    8-party boundary assignment `bdry`, and global min-cuts `M s` (`s : Fin 127`),
    `0 ≤ ∑_{s < 127} facetVec s * cutWeight(M s)`! -/
theorem facetVec127_valid_all_finite_graphs_nat {m n nibs : Nat} (hn : n ≤ 4 * nibs)
    (facetVec : Fin 127 → Int) (I_idx : Fin m → Fin 127) (α : Fin m → Nat) (J_idx : Fin n → Fin 127)
    (h_split : checkFacetSplit127 facetVec I_idx α J_idx = true)
    (t : BTree m)
    (h_bnd : t.checkBound (2 ^ n) = true)
    (h_edges : t.checkAllEdges nibs (fun i => if hi : i < m then α ⟨i, hi⟩ else 0) = true)
    (h_zero : t.get 0 = 0)
    (h_bdry : allFinAux 7 (fun p =>
      decide (t.get (occBitVec (fun i => subset7 (I_idx i)) p) =
              (occBitVec (fun j => subset7 (J_idx j)) p).toNat)) 7 (Nat.le_refl 7) = true) :
    ∀ {V : Type u} (verts : List V) (w : V → V → Nat) (bdry : Fin 8 → V)
      (M : Fin 127 → (V → Bool)),
      (∀ s : Fin 127, IsMinCut verts w bdry (subset7 s) (M s)) →
      0 ≤ intListSum (fun s : Fin 127 => facetVec s * Int.ofNat (cutWeight verts w (M s))) (List.finRange 127) := by
  intro V verts w bdry M hM
  have hb : ∀ p : Fin 7,
      t.get (occBitVec (fun i => subset7 (I_idx i)) p) =
      (occBitVec (fun j => subset7 (J_idx j)) p).toNat := fun p =>
    of_decide_eq_true (allFinAux_sound 7 _ 7 (Nat.le_refl 7) h_bdry p p.isLt)
  have hcontr := btree_contraction_soundness hn verts w (fun _ _ => Nat.zero_le _) bdry
    (fun i => subset7 (I_idx i)) α (fun j => subset7 (J_idx j)) t h_bnd h_edges h_zero hb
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
  rw [facetVec127_split_eq facetVec I_idx α J_idx h_split (fun s => Int.ofNat (cutWeight verts w (M s)))]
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

end HEC7WitnessGraphs

#print axioms HEC7WitnessGraphs.baseRay7_realized
#print axioms HEC7WitnessGraphs.realized7_permute
#print axioms HEC7WitnessGraphs.facetVec127_valid_all_finite_graphs_nat
