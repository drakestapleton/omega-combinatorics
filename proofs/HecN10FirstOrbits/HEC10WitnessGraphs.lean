import HECArbitraryGraph

namespace HEC10WitnessGraphs
open HECArbitraryGraph

def f1023 (k : Nat) : Fin 1023 := ⟨k % 1023, Nat.mod_lt _ (by omega)⟩
def f1022 (k : Nat) : Fin 1022 := ⟨k % 1022, Nat.mod_lt _ (by omega)⟩
def f11 (k : Nat) : Fin 11 := ⟨k % 11, Nat.mod_lt _ (by omega)⟩

def allFin1022 (P : Fin 1022 → Bool) : Bool :=
  allPow2 10 0 (fun i => if hi : i < 1022 then P ⟨i, hi⟩ else true)

theorem allFin1022_sound (P : Fin 1022 → Bool) (h : allFin1022 P = true) : ∀ s : Fin 1022, P s = true := by
  intro s
  have h1 := allPow2_sound 10 0 (fun i => if hi : i < 1022 then P ⟨i, hi⟩ else true) h s.val (by omega)
  simp only [Nat.zero_add, s.isLt, ↓reduceDIte] at h1
  exact h1

def allFin1023 (P : Fin 1023 → Bool) : Bool :=
  allPow2 10 0 (fun i => if hi : i < 1023 then P ⟨i, hi⟩ else true)

theorem allFin1023_sound (P : Fin 1023 → Bool) (h : allFin1023 P = true) : ∀ s : Fin 1023, P s = true := by
  intro s
  have h1 := allPow2_sound 10 0 (fun i => if hi : i < 1023 then P ⟨i, hi⟩ else true) h s.val (by omega)
  simp only [Nat.zero_add, s.isLt, ↓reduceDIte] at h1
  exact h1

def rayOf10 (pack : Nat) (s : Fin 1023) : Nat := (pack >>> (4 * s.val)) % 16
def rayOf10_u8 (pack : Nat) (s : Fin 1023) : Nat := (pack >>> (8 * s.val)) % 256
def sigOf10 (pack : Nat) (s : Fin 1023) : Fin 1023 := f1023 ((pack >>> (10 * s.val)) % 1024)
def piOf11 (pack : Nat) (i : Fin 11) : Fin 11 := f11 ((pack >>> (4 * i.val)) % 16)

/-- Canonical 1023-subset bitmask ordering for N=10 (lexicographic by cardinality 1..10, 10 bits per mask). -/
def subset10Mask_pack : Nat := 34423516053272081000215399473862844764464319082521028615763265674027192941984251641835620066663491736994194206102245415457527348700215532693024870599822199293266378239230272246684506347350480042468503724126328422303829383184489094351296314396220733738487934967785679792005503059024276490370984931909864402040940704531799824295112255036440481752905018247730435007915623216977079948776463284487572215845184891383010823755072842561058376547415100750283172864325146493062936620026359786163913635754310087073259667975081499269483284379268557217065384409670187477733287360874147440349638250694393899389211996647298078407466419602712937645706956690637162335544006664302810389040798668985498428772008244628922467495035940198149359875891380775882279568574868474658417876835208996549721850002619656644107082629632379063918121490613383984128366149957687023131904278510619923220069906858153163951821350215526693728069480861385080326171981353630504714497571846316885321816313154683185293627042952130302579217031928595979967598973179552138462189880527263341636221128472724930573099570323946826179804077484826302389101060973208017648185158523139448476351420076890451914813581701517468177615935445784314390020013105397225066065055289075737137470973063719408843551145163525883737764294738903670691884456239869303947308876738048007175258029237647994616979141911394922350924015161334586636038899903341301084651370648658294100368956607481563299180669593417430038735175788112409852108640308038924102876608474762328202495417046232755829514284935205562339931268178417112512660134290392965036938892354542868144860413586953773475241323120889120166487114459437813228119557178423726969982709313974856382532447694047685854234587180352473282659627776822664663452799900124285964970235393719130238686152266967249615271786352910139449174912382552595743541472584082710619554618926635380226018308190264678499606563292729612962178741340780863795601050112831765544966982643633820459723247646598601712123336505649892240332397043625600311218900453316758310032029945463583399164145006390240580866389414127964035670330699473956408398171934698409353118709735486712121494796870735084047464442311408779518486610242754375920742052365795888577003496734375443576701871092992294888395220118651157203554582981744826111887844910727068687590222713918461123496391043075283928039729730756441962675006522875224891298487141328448395844275086790092214059684387719663763388241218596726483930427508172812960497032150157247575622313151166704840844316878038221815773934472415458782573895160296437024382616317016919068548542649856934682619623168014499850644221638160269845440270193517055935921604697474639140965197627939678393327558112728988588386388718376899792334568412589209282506584172334800797248880782166071879655828050256224733294354574520249376306176625701689491092707283643799587019843387701086354464062126537234515577694953389002938911912790775255823160405413531916470905921913857051632513148120964822208182091495376156339236538204995204808892104977037861108628540815171436703662337299884130915794526335316053636832764803543992321
def subset10Mask (s : Fin 1023) : Nat := (subset10Mask_pack >>> (10 * s.val)) % 1024

def subset10 (s : Fin 1023) (p : Fin 10) : Bool := (subset10Mask s).testBit p.val

/-- Exact textbook definition of a realized N=10 (11-party) holographic graph entropy vector:
    there exists a finite weighted graph `(Fin K, w, bdry)` whose exact global min-cut
    weight (`IsMinCut`) equals `v s` for EVERY ONE of the 1023 nonempty party subsets `s`. -/
def RealizedHEC10Vector (v : Fin 1023 → Nat) : Prop :=
  ∃ (K : Nat) (w : Fin K → Fin K → Nat) (bdry : Fin 11 → Fin K),
    ∀ s : Fin 1023, ∃ U : Fin K → Bool,
      IsMinCut (List.finRange K) w bdry (subset10 s) U ∧
      cutWeight (List.finRange K) w U = v s

/-! ### Fast `S_11` Boundary-Relabeling Preservation -/

def pushBit10 (b : Bool) (hi : Nat) : Nat := hi * 2 + if b then 1 else 0

theorem testBit_pushBit10_zero (b : Bool) (hi : Nat) : (pushBit10 b hi).testBit 0 = b := by
  cases b <;> simp [pushBit10, Nat.testBit, Nat.shiftRight_zero]

theorem testBit_pushBit10_succ (b : Bool) (hi k : Nat) : (pushBit10 b hi).testBit (k + 1) = hi.testBit k := by
  cases b
  · simp only [pushBit10, Bool.false_eq_true, ↓reduceIte, Nat.add_zero, Nat.testBit_succ]
    have hdiv : hi * 2 / 2 = hi := Nat.mul_div_cancel hi (by omega)
    rw [hdiv]
  · simp only [pushBit10, ↓reduceIte, Nat.testBit_succ]
    have hdiv : (hi * 2 + 1) / 2 = hi := by omega
    rw [hdiv]

def bitOf10 (m i : Nat) : Bool := if i < 10 then m.testBit i else false

theorem bitOf10_eq_fullInd (m : Nat) (i : Fin 11) :
    bitOf10 m i.val = fullInd (fun q : Fin 10 => m.testBit q.val) i := by
  simp only [bitOf10, fullInd]
  by_cases h : i.val < 10 <;> simp [h]

/-- Hoisted 11-party permutation mask packer (unpacks `π_inv` once instead of 1023x per row). -/
def permMask10Fast (q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 m : Nat) : Nat :=
  let fl := bitOf10 m q10
  pushBit10 (bitOf10 m q0 != fl)
   (pushBit10 (bitOf10 m q1 != fl)
    (pushBit10 (bitOf10 m q2 != fl)
     (pushBit10 (bitOf10 m q3 != fl)
      (pushBit10 (bitOf10 m q4 != fl)
       (pushBit10 (bitOf10 m q5 != fl)
        (pushBit10 (bitOf10 m q6 != fl)
         (pushBit10 (bitOf10 m q7 != fl)
          (pushBit10 (bitOf10 m q8 != fl)
           (pushBit10 (bitOf10 m q9 != fl) 0)))))))))

/-- Pack all 10 permuted subset bits into ONE 10-bit `Nat` for fast `S_11` permutation checks. -/
def permMask10 (π_inv : Fin 11 → Fin 11) (m : Nat) : Nat :=
  permMask10Fast (π_inv ⟨0, by omega⟩).val (π_inv ⟨1, by omega⟩).val (π_inv ⟨2, by omega⟩).val
    (π_inv ⟨3, by omega⟩).val (π_inv ⟨4, by omega⟩).val (π_inv ⟨5, by omega⟩).val
    (π_inv ⟨6, by omega⟩).val (π_inv ⟨7, by omega⟩).val (π_inv ⟨8, by omega⟩).val
    (π_inv ⟨9, by omega⟩).val (π_inv ⟨10, by omega⟩).val m

theorem testBit_permMask10 (π_inv : Fin 11 → Fin 11) (m : Nat) (p : Fin 10) :
    (permMask10 π_inv m).testBit p.val = permSubset π_inv (fun q => m.testBit q.val) p := by
  rcases p with ⟨pv, hp⟩
  simp only [permMask10, permMask10Fast, permSubset, Fin.last]
  match pv with
  | 0 => rw [testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 1 => rw [testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 2 => rw [testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 3 => rw [testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 4 => rw [testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 5 => rw [testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 6 => rw [testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 7 => rw [testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 8 => rw [testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | 9 => rw [testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_succ, testBit_pushBit10_zero, bitOf10_eq_fullInd, bitOf10_eq_fullInd]; rfl
  | _ + 10 => omega

/-- `S_11` boundary-relabeling preserves `RealizedHEC10Vector` via fast 10-bit mask equality! -/
theorem realized10_permute (v : Fin 1023 → Nat) (hv : RealizedHEC10Vector v)
    (π π_inv : Fin 11 → Fin 11) (σ : Fin 1023 → Fin 1023)
    (h_l : allFinAux 11 (fun i => decide (π_inv (π i) = i)) 11 (Nat.le_refl 11) = true)
    (h_r : allFinAux 11 (fun j => decide (π (π_inv j) = j)) 11 (Nat.le_refl 11) = true)
    (h_σ : allFin1023 (fun s => decide (subset10Mask (σ s) = permMask10 π_inv (subset10Mask s))) = true) :
    RealizedHEC10Vector (fun s => v (σ s)) := by
  rcases hv with ⟨K, w, bdry, hmin⟩
  have hL : ∀ i, π_inv (π i) = i := fun i =>
    of_decide_eq_true (allFinAux_sound 11 _ 11 (Nat.le_refl 11) h_l i i.isLt)
  have hR : ∀ j, π (π_inv j) = j := fun j =>
    of_decide_eq_true (allFinAux_sound 11 _ 11 (Nat.le_refl 11) h_r j j.isLt)
  refine ⟨K, w, fun i => bdry (π i), fun s => ?_⟩
  rcases hmin (σ s) with ⟨U, hUmin, hUwt⟩
  have hsub : subset10 (σ s) = permSubset π_inv (subset10 s) := by
    have hm : subset10Mask (σ s) = permMask10 π_inv (subset10Mask s) :=
      of_decide_eq_true (allFin1023_sound _ h_σ s)
    funext p
    simp only [subset10, hm]
    exact testBit_permMask10 π_inv (subset10Mask s) p
  rw [hsub] at hUmin
  refine ⟨fun u => U u != fullInd (subset10 s) (π_inv (Fin.last 10)), ?_, ?_⟩
  · exact isMinCut_permute_bdry (List.finRange K) w bdry π π_inv hL hR (subset10 s) U hUmin
  · rw [cutWeight_xor_const]
    exact hUwt

/-- Generic one-liner packed-integer certificate for any `S_11`-permuted realized base ray (4-bit). -/
theorem realized10_permute_pack_fn (baseRay : Fin 1023 → Nat) (hbase : RealizedHEC10Vector baseRay)
    (r_pack pi_pack piInv_pack sig_pack : Nat)
    (h_eq : allFin1023 (fun s => decide (rayOf10 r_pack s = baseRay (sigOf10 sig_pack s))) = true)
    (h_l : allFinAux 11 (fun i => decide (piOf11 piInv_pack (piOf11 pi_pack i) = i)) 11 (Nat.le_refl 11) = true)
    (h_r : allFinAux 11 (fun j => decide (piOf11 pi_pack (piOf11 piInv_pack j) = j)) 11 (Nat.le_refl 11) = true)
    (h_σ : let q0 := (piInv_pack % 16) % 11
           let q1 := ((piInv_pack >>> 4) % 16) % 11
           let q2 := ((piInv_pack >>> 8) % 16) % 11
           let q3 := ((piInv_pack >>> 12) % 16) % 11
           let q4 := ((piInv_pack >>> 16) % 16) % 11
           let q5 := ((piInv_pack >>> 20) % 16) % 11
           let q6 := ((piInv_pack >>> 24) % 16) % 11
           let q7 := ((piInv_pack >>> 28) % 16) % 11
           let q8 := ((piInv_pack >>> 32) % 16) % 11
           let q9 := ((piInv_pack >>> 36) % 16) % 11
           let q10 := ((piInv_pack >>> 40) % 16) % 11
           allFin1023 (fun s => decide (subset10Mask (sigOf10 sig_pack s) = permMask10Fast q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 (subset10Mask s))) = true) :
    RealizedHEC10Vector (rayOf10 r_pack) := by
  have hfn : rayOf10 r_pack = fun s => baseRay (sigOf10 sig_pack s) := by
    funext s; exact of_decide_eq_true (allFin1023_sound _ h_eq s)
  rw [hfn]
  exact realized10_permute _ hbase (piOf11 pi_pack) (piOf11 piInv_pack) (sigOf10 sig_pack) h_l h_r h_σ

/-- Generic one-liner packed-integer certificate for any `S_11`-permuted realized base ray (8-bit). -/
theorem realized10_permute_pack_u8_fn (baseRay : Fin 1023 → Nat) (hbase : RealizedHEC10Vector baseRay)
    (r_pack pi_pack piInv_pack sig_pack : Nat)
    (h_eq : allFin1023 (fun s => decide (rayOf10_u8 r_pack s = baseRay (sigOf10 sig_pack s))) = true)
    (h_l : allFinAux 11 (fun i => decide (piOf11 piInv_pack (piOf11 pi_pack i) = i)) 11 (Nat.le_refl 11) = true)
    (h_r : allFinAux 11 (fun j => decide (piOf11 pi_pack (piOf11 piInv_pack j) = j)) 11 (Nat.le_refl 11) = true)
    (h_σ : let q0 := (piInv_pack % 16) % 11
           let q1 := ((piInv_pack >>> 4) % 16) % 11
           let q2 := ((piInv_pack >>> 8) % 16) % 11
           let q3 := ((piInv_pack >>> 12) % 16) % 11
           let q4 := ((piInv_pack >>> 16) % 16) % 11
           let q5 := ((piInv_pack >>> 20) % 16) % 11
           let q6 := ((piInv_pack >>> 24) % 16) % 11
           let q7 := ((piInv_pack >>> 28) % 16) % 11
           let q8 := ((piInv_pack >>> 32) % 16) % 11
           let q9 := ((piInv_pack >>> 36) % 16) % 11
           let q10 := ((piInv_pack >>> 40) % 16) % 11
           allFin1023 (fun s => decide (subset10Mask (sigOf10 sig_pack s) = permMask10Fast q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 (subset10Mask s))) = true) :
    RealizedHEC10Vector (rayOf10_u8 r_pack) := by
  have hfn : rayOf10_u8 r_pack = fun s => baseRay (sigOf10 sig_pack s) := by
    funext s; exact of_decide_eq_true (allFin1023_sound _ h_eq s)
  rw [hfn]
  exact realized10_permute _ hbase (piOf11 pi_pack) (piOf11 piInv_pack) (sigOf10 sig_pack) h_l h_r h_σ

/-! ### Exact Closed-Form Min-Cut Theorems:
    1. `bell11_certified` (`K=11`, 0 bulk)
    2. `star11_certified` (`K=12`, 1 bulk, 2-way min)
    3. `doubleStar11_certified` (`K=13`, 2 bulk vertices 11,12 with bridge `w_bb`, 4-way min) -/

theorem listSum_nat_eq {α : Type v} (f : α → Nat) :
    ∀ (l : List α), listSum f l = natListSum f l
  | [] => rfl
  | a :: l => by
    simp only [listSum, natListSum, listSum_nat_eq f l]
    rfl

def w_bell11 (u v : Fin 11) : Nat :=
  match u.val, v.val with
  | 0, 1 => 1
  | 1, 0 => 1
  | _, _ => 0

theorem cutWeight_bell11 (U : Fin 11 → Bool) :
    cutWeight (List.finRange 11) w_bell11 U = if U 0 != U 1 then 1 else 0 := by
  have hop : orderedPairs (List.finRange 11) = [(⟨0,by omega⟩,⟨1,by omega⟩),(⟨0,by omega⟩,⟨2,by omega⟩),(⟨0,by omega⟩,⟨3,by omega⟩),(⟨0,by omega⟩,⟨4,by omega⟩),(⟨0,by omega⟩,⟨5,by omega⟩),(⟨0,by omega⟩,⟨6,by omega⟩),(⟨0,by omega⟩,⟨7,by omega⟩),(⟨0,by omega⟩,⟨8,by omega⟩),(⟨0,by omega⟩,⟨9,by omega⟩),(⟨0,by omega⟩,⟨10,by omega⟩),(⟨1,by omega⟩,⟨2,by omega⟩),(⟨1,by omega⟩,⟨3,by omega⟩),(⟨1,by omega⟩,⟨4,by omega⟩),(⟨1,by omega⟩,⟨5,by omega⟩),(⟨1,by omega⟩,⟨6,by omega⟩),(⟨1,by omega⟩,⟨7,by omega⟩),(⟨1,by omega⟩,⟨8,by omega⟩),(⟨1,by omega⟩,⟨9,by omega⟩),(⟨1,by omega⟩,⟨10,by omega⟩),(⟨2,by omega⟩,⟨3,by omega⟩),(⟨2,by omega⟩,⟨4,by omega⟩),(⟨2,by omega⟩,⟨5,by omega⟩),(⟨2,by omega⟩,⟨6,by omega⟩),(⟨2,by omega⟩,⟨7,by omega⟩),(⟨2,by omega⟩,⟨8,by omega⟩),(⟨2,by omega⟩,⟨9,by omega⟩),(⟨2,by omega⟩,⟨10,by omega⟩),(⟨3,by omega⟩,⟨4,by omega⟩),(⟨3,by omega⟩,⟨5,by omega⟩),(⟨3,by omega⟩,⟨6,by omega⟩),(⟨3,by omega⟩,⟨7,by omega⟩),(⟨3,by omega⟩,⟨8,by omega⟩),(⟨3,by omega⟩,⟨9,by omega⟩),(⟨3,by omega⟩,⟨10,by omega⟩),(⟨4,by omega⟩,⟨5,by omega⟩),(⟨4,by omega⟩,⟨6,by omega⟩),(⟨4,by omega⟩,⟨7,by omega⟩),(⟨4,by omega⟩,⟨8,by omega⟩),(⟨4,by omega⟩,⟨9,by omega⟩),(⟨4,by omega⟩,⟨10,by omega⟩),(⟨5,by omega⟩,⟨6,by omega⟩),(⟨5,by omega⟩,⟨7,by omega⟩),(⟨5,by omega⟩,⟨8,by omega⟩),(⟨5,by omega⟩,⟨9,by omega⟩),(⟨5,by omega⟩,⟨10,by omega⟩),(⟨6,by omega⟩,⟨7,by omega⟩),(⟨6,by omega⟩,⟨8,by omega⟩),(⟨6,by omega⟩,⟨9,by omega⟩),(⟨6,by omega⟩,⟨10,by omega⟩),(⟨7,by omega⟩,⟨8,by omega⟩),(⟨7,by omega⟩,⟨9,by omega⟩),(⟨7,by omega⟩,⟨10,by omega⟩),(⟨8,by omega⟩,⟨9,by omega⟩),(⟨8,by omega⟩,⟨10,by omega⟩),(⟨9,by omega⟩,⟨10,by omega⟩)] := rfl
  unfold cutWeight
  rw [hop, listSum_nat_eq]
  simp only [natListSum, w_bell11, ozero, OrderedAddCommMonoid.zero, ite_self, Nat.add_zero]
  rfl

theorem bell11_certified (ray : Fin 1023 → Nat)
    (h : allFin1023 (fun s => decide ((if (subset10Mask s).testBit 0 != (subset10Mask s).testBit 1 then 1 else 0) = ray s)) = true) :
    RealizedHEC10Vector ray := by
  refine ⟨11, w_bell11, fun i => i, fun s => ?_⟩
  let U : Fin 11 → Bool := fun u => if hu : u.val < 10 then subset10 s ⟨u.val, hu⟩ else false
  refine ⟨U, ⟨⟨fun p => by simp [U, p.isLt], rfl⟩, fun C hC => ?_⟩, ?_⟩
  · rw [cutWeight_bell11, cutWeight_bell11]
    have hU0 : U 0 = subset10 s ⟨0, by omega⟩ := rfl
    have hU1 : U 1 = subset10 s ⟨1, by omega⟩ := rfl
    have hC0 : C 0 = subset10 s ⟨0, by omega⟩ := hC.1 ⟨0, by omega⟩
    have hC1 : C 1 = subset10 s ⟨1, by omega⟩ := hC.1 ⟨1, by omega⟩
    rw [hU0, hU1, hC0, hC1]
    exact Nat.le_refl _
  · rw [cutWeight_bell11]
    have hU0 : U 0 = (subset10Mask s).testBit 0 := rfl
    have hU1 : U 1 = (subset10Mask s).testBit 1 := rfl
    rw [hU0, hU1]
    exact of_decide_eq_true (allFin1023_sound _ h s)

def starW11 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 : Nat) (u v : Fin 12) : Nat :=
  match u.val, v.val with
  | 0, 11 => w0 | 11, 0 => w0
  | 1, 11 => w1 | 11, 1 => w1
  | 2, 11 => w2 | 11, 2 => w2
  | 3, 11 => w3 | 11, 3 => w3
  | 4, 11 => w4 | 11, 4 => w4
  | 5, 11 => w5 | 11, 5 => w5
  | 6, 11 => w6 | 11, 6 => w6
  | 7, 11 => w7 | 11, 7 => w7
  | 8, 11 => w8 | 11, 8 => w8
  | 9, 11 => w9 | 11, 9 => w9
  | 10, 11 => w10 | 11, 10 => w10
  | _, _ => 0

def star11CutVal (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 : Nat) (U : Fin 12 → Bool) : Nat :=
  (if U 0 != U 11 then w0 else 0) +
  ((if U 1 != U 11 then w1 else 0) +
  ((if U 2 != U 11 then w2 else 0) +
  ((if U 3 != U 11 then w3 else 0) +
  ((if U 4 != U 11 then w4 else 0) +
  ((if U 5 != U 11 then w5 else 0) +
  ((if U 6 != U 11 then w6 else 0) +
  ((if U 7 != U 11 then w7 else 0) +
  ((if U 8 != U 11 then w8 else 0) +
  ((if U 9 != U 11 then w9 else 0) +
  (if U 10 != U 11 then w10 else 0))))))))))

theorem cutWeight_starW11 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 : Nat) (U : Fin 12 → Bool) :
    cutWeight (List.finRange 12) (starW11 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10) U =
    star11CutVal w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 U := by
  have hop : orderedPairs (List.finRange 12) = [(⟨0,by omega⟩,⟨1,by omega⟩),(⟨0,by omega⟩,⟨2,by omega⟩),(⟨0,by omega⟩,⟨3,by omega⟩),(⟨0,by omega⟩,⟨4,by omega⟩),(⟨0,by omega⟩,⟨5,by omega⟩),(⟨0,by omega⟩,⟨6,by omega⟩),(⟨0,by omega⟩,⟨7,by omega⟩),(⟨0,by omega⟩,⟨8,by omega⟩),(⟨0,by omega⟩,⟨9,by omega⟩),(⟨0,by omega⟩,⟨10,by omega⟩),(⟨0,by omega⟩,⟨11,by omega⟩),(⟨1,by omega⟩,⟨2,by omega⟩),(⟨1,by omega⟩,⟨3,by omega⟩),(⟨1,by omega⟩,⟨4,by omega⟩),(⟨1,by omega⟩,⟨5,by omega⟩),(⟨1,by omega⟩,⟨6,by omega⟩),(⟨1,by omega⟩,⟨7,by omega⟩),(⟨1,by omega⟩,⟨8,by omega⟩),(⟨1,by omega⟩,⟨9,by omega⟩),(⟨1,by omega⟩,⟨10,by omega⟩),(⟨1,by omega⟩,⟨11,by omega⟩),(⟨2,by omega⟩,⟨3,by omega⟩),(⟨2,by omega⟩,⟨4,by omega⟩),(⟨2,by omega⟩,⟨5,by omega⟩),(⟨2,by omega⟩,⟨6,by omega⟩),(⟨2,by omega⟩,⟨7,by omega⟩),(⟨2,by omega⟩,⟨8,by omega⟩),(⟨2,by omega⟩,⟨9,by omega⟩),(⟨2,by omega⟩,⟨10,by omega⟩),(⟨2,by omega⟩,⟨11,by omega⟩),(⟨3,by omega⟩,⟨4,by omega⟩),(⟨3,by omega⟩,⟨5,by omega⟩),(⟨3,by omega⟩,⟨6,by omega⟩),(⟨3,by omega⟩,⟨7,by omega⟩),(⟨3,by omega⟩,⟨8,by omega⟩),(⟨3,by omega⟩,⟨9,by omega⟩),(⟨3,by omega⟩,⟨10,by omega⟩),(⟨3,by omega⟩,⟨11,by omega⟩),(⟨4,by omega⟩,⟨5,by omega⟩),(⟨4,by omega⟩,⟨6,by omega⟩),(⟨4,by omega⟩,⟨7,by omega⟩),(⟨4,by omega⟩,⟨8,by omega⟩),(⟨4,by omega⟩,⟨9,by omega⟩),(⟨4,by omega⟩,⟨10,by omega⟩),(⟨4,by omega⟩,⟨11,by omega⟩),(⟨5,by omega⟩,⟨6,by omega⟩),(⟨5,by omega⟩,⟨7,by omega⟩),(⟨5,by omega⟩,⟨8,by omega⟩),(⟨5,by omega⟩,⟨9,by omega⟩),(⟨5,by omega⟩,⟨10,by omega⟩),(⟨5,by omega⟩,⟨11,by omega⟩),(⟨6,by omega⟩,⟨7,by omega⟩),(⟨6,by omega⟩,⟨8,by omega⟩),(⟨6,by omega⟩,⟨9,by omega⟩),(⟨6,by omega⟩,⟨10,by omega⟩),(⟨6,by omega⟩,⟨11,by omega⟩),(⟨7,by omega⟩,⟨8,by omega⟩),(⟨7,by omega⟩,⟨9,by omega⟩),(⟨7,by omega⟩,⟨10,by omega⟩),(⟨7,by omega⟩,⟨11,by omega⟩),(⟨8,by omega⟩,⟨9,by omega⟩),(⟨8,by omega⟩,⟨10,by omega⟩),(⟨8,by omega⟩,⟨11,by omega⟩),(⟨9,by omega⟩,⟨10,by omega⟩),(⟨9,by omega⟩,⟨11,by omega⟩),(⟨10,by omega⟩,⟨11,by omega⟩)] := rfl
  unfold cutWeight star11CutVal
  rw [hop, listSum_nat_eq]
  simp only [natListSum, starW11, ozero, OrderedAddCommMonoid.zero, ite_self, Nat.add_zero, Nat.zero_add]
  rfl

def star11Cut0 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat) (m : Nat) : Nat :=
  (if m.testBit 0 then w0 else 0) +
  ((if m.testBit 1 then w1 else 0) +
  ((if m.testBit 2 then w2 else 0) +
  ((if m.testBit 3 then w3 else 0) +
  ((if m.testBit 4 then w4 else 0) +
  ((if m.testBit 5 then w5 else 0) +
  ((if m.testBit 6 then w6 else 0) +
  ((if m.testBit 7 then w7 else 0) +
  ((if m.testBit 8 then w8 else 0) +
  (if m.testBit 9 then w9 else 0)))))))))

def star11Cut1 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 : Nat) (m : Nat) : Nat :=
  (if !m.testBit 0 then w0 else 0) +
  ((if !m.testBit 1 then w1 else 0) +
  ((if !m.testBit 2 then w2 else 0) +
  ((if !m.testBit 3 then w3 else 0) +
  ((if !m.testBit 4 then w4 else 0) +
  ((if !m.testBit 5 then w5 else 0) +
  ((if !m.testBit 6 then w6 else 0) +
  ((if !m.testBit 7 then w7 else 0) +
  ((if !m.testBit 8 then w8 else 0) +
  ((if !m.testBit 9 then w9 else 0) + w10)))))))))

def star11MinVal (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 : Nat) (m : Nat) : Nat :=
  let c0 := star11Cut0 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 m
  let c1 := star11Cut1 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 m
  if c0 ≤ c1 then c0 else c1

theorem star11_certified (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 : Nat) (ray : Fin 1023 → Nat)
    (h : allFin1023 (fun s => decide (star11MinVal w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 (subset10Mask s) = ray s)) = true) :
    RealizedHEC10Vector ray := by
  refine ⟨12, starW11 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10, bdryPrefix 10 1, fun s => ?_⟩
  let m := subset10Mask s
  let c0 := star11Cut0 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 m
  let c1 := star11Cut1 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 m
  let bOpt : Bool := decide (c1 < c0)
  let U : Fin 12 → Bool := fun u => if hu : u.val < 10 then subset10 s ⟨u.val, hu⟩ else if u.val = 10 then false else bOpt
  have hU_adm : Admissible (bdryPrefix 10 1) (subset10 s) U := ⟨fun p => by simp [U, bdryPrefix, p.isLt], rfl⟩
  have hC_eval : ∀ (C : Fin 12 → Bool), Admissible (bdryPrefix 10 1) (subset10 s) C →
      cutWeight (List.finRange 12) (starW11 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10) C = if C 11 then c1 else c0 := by
    intro C hC
    rw [cutWeight_starW11, star11CutVal]
    have h0 : C 0 = m.testBit 0 := hC.1 ⟨0, by omega⟩
    have h1 : C 1 = m.testBit 1 := hC.1 ⟨1, by omega⟩
    have h2 : C 2 = m.testBit 2 := hC.1 ⟨2, by omega⟩
    have h3 : C 3 = m.testBit 3 := hC.1 ⟨3, by omega⟩
    have h4 : C 4 = m.testBit 4 := hC.1 ⟨4, by omega⟩
    have h5 : C 5 = m.testBit 5 := hC.1 ⟨5, by omega⟩
    have h6 : C 6 = m.testBit 6 := hC.1 ⟨6, by omega⟩
    have h7 : C 7 = m.testBit 7 := hC.1 ⟨7, by omega⟩
    have h8 : C 8 = m.testBit 8 := hC.1 ⟨8, by omega⟩
    have h9 : C 9 = m.testBit 9 := hC.1 ⟨9, by omega⟩
    have h10 : C 10 = false := hC.2
    rw [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10]
    cases C 11
    · simp [c0, star11Cut0]
    · simp [c1, star11Cut1]
  have hU_wt : cutWeight (List.finRange 12) (starW11 w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10) U = if c0 ≤ c1 then c0 else c1 := by
    rw [hC_eval U hU_adm]
    have hU11 : U 11 = bOpt := rfl
    rw [hU11]
    by_cases hle : c0 ≤ c1
    · have hnot : ¬ (c1 < c0) := by omega
      simp [bOpt, hle, hnot]
    · have hlt : c1 < c0 := by omega
      simp [bOpt, hle, hlt]
  refine ⟨U, ⟨hU_adm, fun C hC => ?_⟩, ?_⟩
  · rw [hU_wt, hC_eval C hC]
    change (if c0 ≤ c1 then c0 else c1) ≤ (if C 11 then c1 else c0)
    cases C 11 <;> by_cases hle : c0 ≤ c1 <;> simp [hle] <;> omega
  · rw [hU_wt]
    have hs := of_decide_eq_true (allFin1023_sound _ h s)
    simpa [star11MinVal, m, c0, c1] using hs

/-- 2-bulk 11-party double-star graph (`K = 13`: boundaries `0..10`, bulk `11` with weights `a : Fin 11 → Nat`,
    bulk `12` with weights `b : Fin 11 → Nat`, and bulk-to-bulk bridge weight `w_bb`). -/
def doubleStarW11 (a b : Fin 11 → Nat) (w_bb : Nat) (u v : Fin 13) : Nat :=
  match u.val, v.val with
  | 0, 11 => a 0 | 11, 0 => a 0
  | 1, 11 => a 1 | 11, 1 => a 1
  | 2, 11 => a 2 | 11, 2 => a 2
  | 3, 11 => a 3 | 11, 3 => a 3
  | 4, 11 => a 4 | 11, 4 => a 4
  | 5, 11 => a 5 | 11, 5 => a 5
  | 6, 11 => a 6 | 11, 6 => a 6
  | 7, 11 => a 7 | 11, 7 => a 7
  | 8, 11 => a 8 | 11, 8 => a 8
  | 9, 11 => a 9 | 11, 9 => a 9
  | 10, 11 => a 10 | 11, 10 => a 10
  | 0, 12 => b 0 | 12, 0 => b 0
  | 1, 12 => b 1 | 12, 1 => b 1
  | 2, 12 => b 2 | 12, 2 => b 2
  | 3, 12 => b 3 | 12, 3 => b 3
  | 4, 12 => b 4 | 12, 4 => b 4
  | 5, 12 => b 5 | 12, 5 => b 5
  | 6, 12 => b 6 | 12, 6 => b 6
  | 7, 12 => b 7 | 12, 7 => b 7
  | 8, 12 => b 8 | 12, 8 => b 8
  | 9, 12 => b 9 | 12, 9 => b 9
  | 10, 12 => b 10 | 12, 10 => b 10
  | 11, 12 => w_bb | 12, 11 => w_bb
  | _, _ => 0

def doubleStar11CutVal (a b : Fin 11 → Nat) (w_bb : Nat) (U : Fin 13 → Bool) : Nat :=
  (if U 0 != U 11 then a 0 else 0) +
  ((if U 0 != U 12 then b 0 else 0) +
  ((if U 1 != U 11 then a 1 else 0) +
  ((if U 1 != U 12 then b 1 else 0) +
  ((if U 2 != U 11 then a 2 else 0) +
  ((if U 2 != U 12 then b 2 else 0) +
  ((if U 3 != U 11 then a 3 else 0) +
  ((if U 3 != U 12 then b 3 else 0) +
  ((if U 4 != U 11 then a 4 else 0) +
  ((if U 4 != U 12 then b 4 else 0) +
  ((if U 5 != U 11 then a 5 else 0) +
  ((if U 5 != U 12 then b 5 else 0) +
  ((if U 6 != U 11 then a 6 else 0) +
  ((if U 6 != U 12 then b 6 else 0) +
  ((if U 7 != U 11 then a 7 else 0) +
  ((if U 7 != U 12 then b 7 else 0) +
  ((if U 8 != U 11 then a 8 else 0) +
  ((if U 8 != U 12 then b 8 else 0) +
  ((if U 9 != U 11 then a 9 else 0) +
  ((if U 9 != U 12 then b 9 else 0) +
  ((if U 10 != U 11 then a 10 else 0) +
  ((if U 10 != U 12 then b 10 else 0) +
  (if U 11 != U 12 then w_bb else 0))))))))))))))))))))))

set_option maxHeartbeats 400000 in
theorem cutWeight_doubleStarW11 (a b : Fin 11 → Nat) (w_bb : Nat) (U : Fin 13 → Bool) :
    cutWeight (List.finRange 13) (doubleStarW11 a b w_bb) U =
    doubleStar11CutVal a b w_bb U := by
  have hop : orderedPairs (List.finRange 13) = [(⟨0,by omega⟩,⟨1,by omega⟩),(⟨0,by omega⟩,⟨2,by omega⟩),(⟨0,by omega⟩,⟨3,by omega⟩),(⟨0,by omega⟩,⟨4,by omega⟩),(⟨0,by omega⟩,⟨5,by omega⟩),(⟨0,by omega⟩,⟨6,by omega⟩),(⟨0,by omega⟩,⟨7,by omega⟩),(⟨0,by omega⟩,⟨8,by omega⟩),(⟨0,by omega⟩,⟨9,by omega⟩),(⟨0,by omega⟩,⟨10,by omega⟩),(⟨0,by omega⟩,⟨11,by omega⟩),(⟨0,by omega⟩,⟨12,by omega⟩),(⟨1,by omega⟩,⟨2,by omega⟩),(⟨1,by omega⟩,⟨3,by omega⟩),(⟨1,by omega⟩,⟨4,by omega⟩),(⟨1,by omega⟩,⟨5,by omega⟩),(⟨1,by omega⟩,⟨6,by omega⟩),(⟨1,by omega⟩,⟨7,by omega⟩),(⟨1,by omega⟩,⟨8,by omega⟩),(⟨1,by omega⟩,⟨9,by omega⟩),(⟨1,by omega⟩,⟨10,by omega⟩),(⟨1,by omega⟩,⟨11,by omega⟩),(⟨1,by omega⟩,⟨12,by omega⟩),(⟨2,by omega⟩,⟨3,by omega⟩),(⟨2,by omega⟩,⟨4,by omega⟩),(⟨2,by omega⟩,⟨5,by omega⟩),(⟨2,by omega⟩,⟨6,by omega⟩),(⟨2,by omega⟩,⟨7,by omega⟩),(⟨2,by omega⟩,⟨8,by omega⟩),(⟨2,by omega⟩,⟨9,by omega⟩),(⟨2,by omega⟩,⟨10,by omega⟩),(⟨2,by omega⟩,⟨11,by omega⟩),(⟨2,by omega⟩,⟨12,by omega⟩),(⟨3,by omega⟩,⟨4,by omega⟩),(⟨3,by omega⟩,⟨5,by omega⟩),(⟨3,by omega⟩,⟨6,by omega⟩),(⟨3,by omega⟩,⟨7,by omega⟩),(⟨3,by omega⟩,⟨8,by omega⟩),(⟨3,by omega⟩,⟨9,by omega⟩),(⟨3,by omega⟩,⟨10,by omega⟩),(⟨3,by omega⟩,⟨11,by omega⟩),(⟨3,by omega⟩,⟨12,by omega⟩),(⟨4,by omega⟩,⟨5,by omega⟩),(⟨4,by omega⟩,⟨6,by omega⟩),(⟨4,by omega⟩,⟨7,by omega⟩),(⟨4,by omega⟩,⟨8,by omega⟩),(⟨4,by omega⟩,⟨9,by omega⟩),(⟨4,by omega⟩,⟨10,by omega⟩),(⟨4,by omega⟩,⟨11,by omega⟩),(⟨4,by omega⟩,⟨12,by omega⟩),(⟨5,by omega⟩,⟨6,by omega⟩),(⟨5,by omega⟩,⟨7,by omega⟩),(⟨5,by omega⟩,⟨8,by omega⟩),(⟨5,by omega⟩,⟨9,by omega⟩),(⟨5,by omega⟩,⟨10,by omega⟩),(⟨5,by omega⟩,⟨11,by omega⟩),(⟨5,by omega⟩,⟨12,by omega⟩),(⟨6,by omega⟩,⟨7,by omega⟩),(⟨6,by omega⟩,⟨8,by omega⟩),(⟨6,by omega⟩,⟨9,by omega⟩),(⟨6,by omega⟩,⟨10,by omega⟩),(⟨6,by omega⟩,⟨11,by omega⟩),(⟨6,by omega⟩,⟨12,by omega⟩),(⟨7,by omega⟩,⟨8,by omega⟩),(⟨7,by omega⟩,⟨9,by omega⟩),(⟨7,by omega⟩,⟨10,by omega⟩),(⟨7,by omega⟩,⟨11,by omega⟩),(⟨7,by omega⟩,⟨12,by omega⟩),(⟨8,by omega⟩,⟨9,by omega⟩),(⟨8,by omega⟩,⟨10,by omega⟩),(⟨8,by omega⟩,⟨11,by omega⟩),(⟨8,by omega⟩,⟨12,by omega⟩),(⟨9,by omega⟩,⟨10,by omega⟩),(⟨9,by omega⟩,⟨11,by omega⟩),(⟨9,by omega⟩,⟨12,by omega⟩),(⟨10,by omega⟩,⟨11,by omega⟩),(⟨10,by omega⟩,⟨12,by omega⟩),(⟨11,by omega⟩,⟨12,by omega⟩)] := rfl
  unfold cutWeight doubleStar11CutVal
  rw [hop, listSum_nat_eq]
  simp only [natListSum, doubleStarW11, ozero, OrderedAddCommMonoid.zero, ite_self, Nat.add_zero, Nat.zero_add]
  rfl

def ds11StateCut (a b : Fin 11 → Nat) (w_bb : Nat) (m : Nat) (b11 b12 : Bool) : Nat :=
  (if m.testBit 0 != b11 then a 0 else 0) +
  ((if m.testBit 0 != b12 then b 0 else 0) +
  ((if m.testBit 1 != b11 then a 1 else 0) +
  ((if m.testBit 1 != b12 then b 1 else 0) +
  ((if m.testBit 2 != b11 then a 2 else 0) +
  ((if m.testBit 2 != b12 then b 2 else 0) +
  ((if m.testBit 3 != b11 then a 3 else 0) +
  ((if m.testBit 3 != b12 then b 3 else 0) +
  ((if m.testBit 4 != b11 then a 4 else 0) +
  ((if m.testBit 4 != b12 then b 4 else 0) +
  ((if m.testBit 5 != b11 then a 5 else 0) +
  ((if m.testBit 5 != b12 then b 5 else 0) +
  ((if m.testBit 6 != b11 then a 6 else 0) +
  ((if m.testBit 6 != b12 then b 6 else 0) +
  ((if m.testBit 7 != b11 then a 7 else 0) +
  ((if m.testBit 7 != b12 then b 7 else 0) +
  ((if m.testBit 8 != b11 then a 8 else 0) +
  ((if m.testBit 8 != b12 then b 8 else 0) +
  ((if m.testBit 9 != b11 then a 9 else 0) +
  ((if m.testBit 9 != b12 then b 9 else 0) +
  ((if false != b11 then a 10 else 0) +
  ((if false != b12 then b 10 else 0) +
  (if b11 != b12 then w_bb else 0))))))))))))))))))))))

def doubleStar11MinVal (a b : Fin 11 → Nat) (w_bb : Nat) (m : Nat) : Nat :=
  let c00 := ds11StateCut a b w_bb m false false
  let c10 := ds11StateCut a b w_bb m true false
  let c01 := ds11StateCut a b w_bb m false true
  let c11 := ds11StateCut a b w_bb m true true
  min (min c00 c10) (min c01 c11)

private theorem doubleStar11_eval_adm (a b : Fin 11 → Nat) (w_bb : Nat) (m : Nat)
    (C : Fin 13 → Bool)
    (h0 : C 0 = m.testBit 0) (h1 : C 1 = m.testBit 1) (h2 : C 2 = m.testBit 2)
    (h3 : C 3 = m.testBit 3) (h4 : C 4 = m.testBit 4) (h5 : C 5 = m.testBit 5)
    (h6 : C 6 = m.testBit 6) (h7 : C 7 = m.testBit 7) (h8 : C 8 = m.testBit 8)
    (h9 : C 9 = m.testBit 9) (h10 : C 10 = false) :
    cutWeight (List.finRange 13) (doubleStarW11 a b w_bb) C =
    ds11StateCut a b w_bb m (C 11) (C 12) := by
  rw [cutWeight_doubleStarW11]
  unfold doubleStar11CutVal ds11StateCut
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10]

theorem doubleStar11_certified (a b : Fin 11 → Nat) (w_bb : Nat) (ray : Fin 1023 → Nat)
    (h : allFin1023 (fun s => decide (doubleStar11MinVal a b w_bb (subset10Mask s) = ray s)) = true) :
    RealizedHEC10Vector ray := by
  refine ⟨13, doubleStarW11 a b w_bb, bdryPrefix 10 2, fun s => ?_⟩
  let m := subset10Mask s
  let c00 := ds11StateCut a b w_bb m false false
  let c10 := ds11StateCut a b w_bb m true false
  let c01 := ds11StateCut a b w_bb m false true
  let c11 := ds11StateCut a b w_bb m true true
  let optPair : Bool × Bool :=
    if min c00 c10 ≤ min c01 c11 then
      if c00 ≤ c10 then (false, false) else (true, false)
    else
      if c01 ≤ c11 then (false, true) else (true, true)
  let U : Fin 13 → Bool := fun u =>
    if hu : u.val < 10 then subset10 s ⟨u.val, hu⟩
    else if u.val = 10 then false
    else if u.val = 11 then optPair.1
    else optPair.2
  have hU_adm : Admissible (bdryPrefix 10 2) (subset10 s) U := ⟨fun p => by simp [U, bdryPrefix, p.isLt], rfl⟩
  have hC_eval : ∀ (C : Fin 13 → Bool), Admissible (bdryPrefix 10 2) (subset10 s) C →
      cutWeight (List.finRange 13) (doubleStarW11 a b w_bb) C =
      ds11StateCut a b w_bb m (C 11) (C 12) := fun C hC =>
    doubleStar11_eval_adm a b w_bb m C
      (hC.1 ⟨0, by omega⟩) (hC.1 ⟨1, by omega⟩) (hC.1 ⟨2, by omega⟩)
      (hC.1 ⟨3, by omega⟩) (hC.1 ⟨4, by omega⟩) (hC.1 ⟨5, by omega⟩)
      (hC.1 ⟨6, by omega⟩) (hC.1 ⟨7, by omega⟩) (hC.1 ⟨8, by omega⟩)
      (hC.1 ⟨9, by omega⟩) hC.2
  have hU_wt : cutWeight (List.finRange 13) (doubleStarW11 a b w_bb) U =
      min (min c00 c10) (min c01 c11) := by
    rw [hC_eval U hU_adm]
    have hU11 : U 11 = optPair.1 := rfl
    have hU12 : U 12 = optPair.2 := rfl
    rw [hU11, hU12]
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
    change min (min c00 c10) (min c01 c11) ≤ ds11StateCut a b w_bb m (C 11) (C 12)
    cases h11 : C 11 <;> cases h12 : C 12
    · change min (min c00 c10) (min c01 c11) ≤ c00; omega
    · change min (min c00 c10) (min c01 c11) ≤ c01; omega
    · change min (min c00 c10) (min c01 c11) ≤ c10; omega
    · change min (min c00 c10) (min c01 c11) ≤ c11; omega
  · rw [hU_wt]
    have hs := of_decide_eq_true (allFin1023_sound _ h s)
    simpa [doubleStar11MinVal, m, c00, c10, c01, c11] using hs

/-! ### Certified Base Graph Bank (auto-generated from ray_meta.json) -/

/-- Base Graph 0: `star4_1111` (`K = 12`, 1 bulk) -/
def ray_base0_pack : Nat := 271972121173284193614142916549556992843237543295894833621749009172485318576691847785378549220758819876578459698841009183104070824392637588393863823812385577150272394245462390763274911415413186356065157859799689353678080801859247595383293476251495847971822403641702095733049766845914996884045219546106503034891188336932715102451054788073501712897654371883605696518254671713326361130048042103824086360487515566428368264535653682245665974245995026515752125450686944817905828090013202754881760788746482424932361205935026290778717925002070035001659037653984051482255162601892008034561777167419475543249193695321334033875143684798769030381062419633646330444894002500672117261005390253719029451031931857452743064796487033395680594550996083869316080145428602175060780488811996252674112812387615148253125035730026651740912520511688447102228525168888068945857184087761537596533773959620943151225258604718598001590821762696073077705423505905827121276613314912203560210183441948949044688091165701187543242510730699796064633347651764660032822492427485942641403799999513659624981103481821856180392656991042032372241818587884570862863561570301493253898529634508277848396672235364425130724321959147154674307290079711668139779443820775256868524305
def ray_base0 (s : Fin 1023) : Nat := rayOf10 ray_base0_pack s
theorem realized_base0 : RealizedHEC10Vector ray_base0 := star11_certified 1 1 1 1 0 0 0 0 0 0 0 ray_base0 rfl

/-- Base Graph 1: `star5_11112` (`K = 12`, 1 bulk) -/
def ray_base1_pack : Nat := 271979902476819806661959990791150239111920360852848912353915396083705675276085039472682494379823606012691273577743111146963739264652049500981257459122367550442826624928739420663269090355407097812366357861388264406773111676066274278786627682621379242060311220708487507693664038361227218793691955885175013837132264427931242714419243543158720420888353706889540430482013942799629955169113127114651625034367659958839340035437333773158660931130779650209909610576638674709746061186690186079108169950975027843085119136402353816354949009230147597525178890098720321228538934346013189361643401461520652196277505192401067776858239029346586177208131119732182574839376022341153917583224225660216031871190572809721840784845834390186559276642949421444975660250856587415110347998720982502672722013756346791414179122270265702497677033552381368364474483402799999281744544452104185243767460492249771133628878380336986527699296852899498311900122259819920896071132590074398876314699071962445081187646992049164435523913557946470177819601211592859129921866562499568637650428206710802699224899877228355074937749647251105177381678186025131669599540974205220156607182346615940811207515502032232106367831022419599794009812107053235182224134673184845625168145
def ray_base1 (s : Fin 1023) : Nat := rayOf10 ray_base1_pack s
theorem realized_base1 : RealizedHEC10Vector ray_base1 := star11_certified 1 1 1 1 2 0 0 0 0 0 0 ray_base1 rfl

/-- Base Graph 2: `star6_111111` (`K = 12`, 1 bulk) -/
def ray_base2_pack : Nat := 271976254990787488045795737240403404923475290123189520138616009820599073572709973334040807347609722694203233403814221314774137818201012838708619242083806898739159630987809426374996440633197293211402729699430048400929631594741452721178282646908804337932323310244129528419253138564941241194923621833801793944431097477162750418969211871329755984983878474939958069177825338207179197696353994803463485959415514590672440526764601441173074782447060032851343501576382583499769813486421812315971199789451717455329553837633445198449514627057782097160921988950926358060920981695875537487025524858297721447601556941874082244329431865177834277242287907988788610731348570627636287830516545139210262698361375951526654421423128114176913111496514309774613287697565979139189775349176823435390643451202419357359895624511985198077570307947050206648707142423218900421174700601547709436531569590134396713724186717880705703229218636828022586021961870284444640554585513616268636710694429740820220187058584543868988899323722596319381794204637864814348964892617451044705449186257248462754479060095743647354232867819943834501690837782750633225245965280473398209804666322496004204975299652131351019715721345157678130073767884173814563354034385683381272776977
def ray_base2 (s : Fin 1023) : Nat := rayOf10 ray_base2_pack s
theorem realized_base2 : RealizedHEC10Vector ray_base2 := star11_certified 1 1 1 1 1 1 0 0 0 0 0 ray_base2 rfl

/-- Base Graph 3: `star6_111113` (`K = 12`, 1 bulk) -/
def ray_base3_pack : Nat := 271976741322258463861284304380502982815267966220824814440183624205283410652583611449412673408226406108908565550758801513516582205616404440036623604815318386212593426572634381572038953685146040537735637590453934929054253747064163938298852542572328218821180160056834105641887910253418429411876377797679275269959000379224012581791068596853741727878875734167223664267169439491970340414454323065292238429031925114101449942734138545837475138314637404194228810286746947670113162708115414870379446021975990947690096287655548670230394094505821312676060769895466661321205610270966495386273885221713077874362145452080017100203240652812365235469763577782008694997557634395626493957723637563290388949305405945043541249924392965976221961765307071707099906401158161571568720170996130928295793401585583807942585210545287236667074256469680054934952898567819833568582671228807877733632647388136261360903338555919493096178836712244062590845215763703603252347848242012205450234268510283249179858954406515863268359387371037604569404692229161972187151945830893851991909954629601128106569841594673914082496851438349526332460380195535853988187842793999032905313911108816980125034568624358025677944686724154735497283243094959608540022399300418688527700241
def ray_base3 (s : Fin 1023) : Nat := rayOf10 ray_base3_pack s
theorem realized_base3 : RealizedHEC10Vector ray_base3 := star11_certified 1 1 1 1 1 3 0 0 0 0 0 ray_base3 rfl

/-- Base Graph 4: `star7_1111112` (`K = 12`, 1 bulk) -/
def ray_base4_pack : Nat := 271976285386504424034263772686659628541712332379291726343047135030281994037655803352630404768729795651515143974900804681174548662039946940841615634320446065083156230566203043871853014679855788075967720876474473005541321135357304067748735123497634082857662546844172921598453621144739748573237374682298537290924739131221967978270855282001851594567195009643214099209992290381932231406506022203639905160352979792124523369172935773750987783557384486957619380435998578781584443941552326714446343136223141315349137050207255018955889337024258443864057577178388613823394079768798334885726844742961554541354828004767217532574268931982297049800611597290868335548751202063711698438109145548119121639064188636065832781519161411215331287601161152311512789092258567157781851066275185108063787714977926347013499197522467010763896683673848775891576900851006852514404463601379732535831147487034042341757718781080737127411020326525252075736174669531107351248080153523185748687354610833428582318207803576524515213281546878127542653931502505933846319741026573385427536248994173368492216313216358244127360440120881759645191396422127225759236233566064857048881007643980015747410731857333969254713568353233903229158068166895250111166788033273958950310161
def ray_base4 (s : Fin 1023) : Nat := rayOf10 ray_base4_pack s
theorem realized_base4 : RealizedHEC10Vector ray_base4 := star11_certified 1 1 1 1 1 1 2 0 0 0 0 ray_base4 rfl

/-- Base Graph 5: `star8_11111111` (`K = 12`, 1 bulk) -/
def ray_base5_pack : Nat := 271976271138512110289669381071227023720663718821743817184722415305606615772016399850153323657767735185039174991188875557289033558979790850951865956836803359176137942536744056800896817887671386797233786402943806874192628358030756254311002266921964528947041909615951839873142337185189785418800446794650959777017005419877078731010443553014825237015055059141691250887804926140214002767204141066624497277402540273914064615636908611444776521727681128654652692859455699786838745595491415921575238663535235220144525837848546178605954960594842060696952712378854684390461098265153533805197484444146111644740935218359638419257596453059626818317604057479789354407104734111526741830405602238724848474181516682742408425802190142731622371662008786702785721714527914419246336664635515950859817787746784618701349024099089754509502954866159180737156404117357674625917611438076300425745093553379256648143398495893651774565016400838118661393017024641565885149683406831874859090550581412510136631594703535706737474225354758993292247383330394164480732242664408584141794449450966997171518368992974366311471565854227264388234803061397781828010532237482852181984266002035688037619380448492991946207865438025518940125800427960432959479870151357284735848721
def ray_base5 (s : Fin 1023) : Nat := rayOf10 ray_base5_pack s
theorem realized_base5 : RealizedHEC10Vector ray_base5 := star11_certified 1 1 1 1 1 1 1 1 0 0 0 ray_base5 rfl

/-- Base Graph 6: `star8_11111113` (`K = 12`, 1 bulk) -/
def ray_base6_pack : Nat := 271976273038244418788948633286618037696803533962750205072504101065938779705683422863788758856963687209399147594851600675918414196698412773305362994106157113706097966056219700155840998349961079104330908632926899112696671495914057352538644773440386934716726831466095081208675948662015149288720059771913787665810980543512693558417109382699933657931372226149099684848920843563421103478185441053903363235455180991909106748128317570719079464171785517561035156787003090163569941717566537510933415059784880241794483693647879506678949034436727110429406129242378151037164598520015047519283080093381890246252929727787170035056709533209437602365614977191824007186293673995565040802109180760304675275591624188149127546651204010783140718575524842538149137348819544102121452848991336080940680222746744006633314629277370893613689910823480824700512118381570339680126119480935451573665644984547185001273864658017682884917287033704441138992814302741757622581633749293603376371900500507862520139109947227491550659672553577401561945779775212313328312113616147744138178762480698366162103274694056425541771122951311641606911776145203524309715702005124413644135870739452677623781163195082960073147678084691948537322420020790930987678385249766632466747665
def ray_base6 (s : Fin 1023) : Nat := rayOf10 ray_base6_pack s
theorem realized_base6 : RealizedHEC10Vector ray_base6 := star11_certified 1 1 1 1 1 1 1 3 0 0 0 ray_base6 rfl

/-- Base Graph 7: `star8_11111122` (`K = 12`, 1 bulk) -/
def ray_base7_pack : Nat := 271976287286236732533543024902050642517852147520298114230828820790614157971322826366265839967925747675875116578563529799803929299758568863195112671589799819613116254085678687226797195142145480383064843106457565244070512324633953569797810846697930758412294611120096539811416823766174446516075412977106708935149921015851543726036094353254455795300710804217798273617256409416050035998977273108406924174222166777947929459900553518015917146377146132151792834489090406979320845224137204267909601352536866836568259045928901092912499372277532420455965927160123657351896061918010506855253374798871484741923355568998828181560319099612077128624317603831191190708260506610756805607135996517244699047930327918831598337367808155948009179072246193157589940001133584012008657873879401746727243240624601935766781066798279462638669653755901649850607119273651273691531833664564165443114985067780041978616607772293584918179923480873111813017646454051088033149003956205887384964175155981775441141449202137195035578241034420804640851770598991540489995546512974225612593674516550885593555576187963854404432863902718113429614870460391442216296820537755101999865856839831857677299082573900415274773507185567965401647250852327113807768415565180378121572625
def ray_base7 (s : Fin 1023) : Nat := rayOf10 ray_base7_pack s
theorem realized_base7 : RealizedHEC10Vector ray_base7 := star11_certified 1 1 1 1 1 1 2 2 0 0 0 ray_base7 rfl

/-- Base Graph 8: `star9_111111112` (`K = 12`, 1 bulk) -/
def ray_base8_pack : Nat := 271976271257245379570874334334688962094172457268056716427708771827783474812036955032348998417869572391872908380215410442944539094966152671219324852571446761137921503147688442157617208339053919763382017442123024403364719757084384814707905737953322636911680438836201360654402635423158264258422133067662579760240320854301697922290484526122815012451502304973211149464720318603835516650173935546154111338381797659036386452779285955920350109203675188678921217770883363841889636929852882847544245390614424331431338206418183952234384361218358454517559162045816682527896285497962105100866933049886827765849821753667523886547542936915854395574294062285833898936107599783701867152185314749811077764016438979416589310585446753180620667347167285995711157588478952699867288756870395513810513270624793966151355905495248224939307155923201452112717910243352977096396380592133936594178302842906397706898141588184143471347605867543845914669065752423276866010292165497243793925762362135274153392253505925242246879832533743173046205728286591799286750277476401639434901524911826026919406983271252645930463558530581524916899063518307966512556922127433632767653696163245287713841665023118795134809486448337469189959614324210922141487835626431008174313745
def ray_base8 (s : Fin 1023) : Nat := rayOf10 ray_base8_pack s
theorem realized_base8 : RealizedHEC10Vector ray_base8 := star11_certified 1 1 1 1 1 1 1 1 2 0 0 ray_base8 rfl

/-- Base Graph 9: `star10_1111111111` (`K = 12`, 1 bulk) -/
def ray_base9_pack : Nat := 271976271201589159595309512492441178481590236121347544907558917210282908267484675974764782632001820752351844360166444118742234096156391169434032333732757097703303547117442982532683893243039625847994086214577699087126532420039288093659558927028862964153185491075328927302842021743760897978975122533250844311763381351805311647046020525152192247116539756337055979214670188014775717785956295178210566310385795941027895502727111625870290172072261671636580209160305085584625067282376432661262684577977287209297980355685927848193308259900615487816868048927740694588530921083033600976563658201223884296481296959718559920446898982104718696746299881580926700159672857318320710455048719542084417114633887320660306456792548075275463160867624237552948716250842223318010997974692661445244499606221683930742627971808436882936300914046184132452280703654714971164169957854013738393191574103566985084404546703645663921014682076360357723287573640592891036397476544292427012718615785283666003179044769856513725165332936925318377586672547940941492761400703109706899037576773045738175316374756815973994539419208041394012753698965504851467851109481577931918786558980288241313378723579544426881530662080064011169057753125442374088623893785142882106151185
def ray_base9 (s : Fin 1023) : Nat := rayOf10 ray_base9_pack s
theorem realized_base9 : RealizedHEC10Vector ray_base9 := star11_certified 1 1 1 1 1 1 1 1 1 1 0 ray_base9 rfl

/-- Base Graph 10: `star10_1111111113` (`K = 12`, 1 bulk) -/
def ray_base10_pack : Nat := 271976271209009988925384822071407549629934532274242101110245564497458634218400673041792025820368154680143449709095046355993129634523229986130906191790021172795851195667896448639537653502393570983366454798666265983822249145002723211959768776211301726600834124773833581380981092622934644259702787737438993398032817781237158287837133496318936491883061904896265537291485319300277633940490808921853090315373049890133235439765140310245743885285428697576166716850576193111041994768564726450956469321867796831303365944918215969832314411433644126840640486108811154072047899819563968690224565922326209877914217306539249512031051450738199087702433953308466991686735536272824815321845272669512916131031653769103050314367944571431805149462044218181724315431022122464022372787001860450177232764794130510169045780570901392939907322604989895732538905532167169522807970688367577958515394872372528294745670180914908087230371721411874785554604245400449594222151354104642810832365931988205223476198679059091668835583700346644476859388878625632649450335890663449332678985910969973882459265832333300980073597796320783287167156301158078479262356029007576402372985113968871730198706618675927461934650551134981509121165061334846719589925955850867232018705
def ray_base10 (s : Fin 1023) : Nat := rayOf10 ray_base10_pack s
theorem realized_base10 : RealizedHEC10Vector ray_base10 := star11_certified 1 1 1 1 1 1 1 1 1 3 0 ray_base10 rfl

/-- Base Graph 11: `star10_1111111122` (`K = 12`, 1 bulk) -/
def ray_base11_pack : Nat := 271976271264666208900949643913655333242516753420951272630395419114959200762952952099376241606235906319664513729144012680195434633332991487916198710628710836230469151698141908264470968598407864898754386026211591300060436482047819933008115587135761399359329072534706014732541706302332010539149798271850728846509757283733544563081597497289559257218024453532420707541535449889337432804708449289796635343369051608141726389817314640295803822416842214618507725461154471368306778798075194247473327407653992640569887842190233031071255656434735173248210841679377046383585784943326120315596251255179401893779657346615783537871639814149629846312966339251350421955606976459284016542397467612653833396157647539734053158167004482216571240484199710671789273279434546976650890161490575293602683902323158538593442142934705692195742079949021809751678588597793478258965501491962401760630150650847461113407396879286766601064683240181982691074464504917925754734375489340507052622589016150674583415597200745083146122597380561175310553631032956989094292303620251079894083389741998605071410111861697388225585564522791611539440620438042586606644969480345229382589488886550617892781620706671290276728937149259685622956045177706136334580394706107691292496145
def ray_base11 (s : Fin 1023) : Nat := rayOf10 ray_base11_pack s
theorem realized_base11 : RealizedHEC10Vector ray_base11 := star11_certified 1 1 1 1 1 1 1 1 2 2 0 ray_base11 rfl

/-- Base Graph 12: `star10_1111111115` (`K = 12`, 1 bulk) -/
def ray_base12_pack : Nat := 271976271216430818255460131650373920778278828427136657312932211784634360169316670108819269008734488607935055058023648593244025172890068802827780049847285247888398844218349914746391413761747516118738823382754832880517960091461702138071600537488388769785494317707647638842358053796879130366776568641369077822553719526441052053469088271607581387295743630891389266385537938786933017613078777240307118433998189894460360193233171428805580020486013814972873575207093659717568655483282039755762637741512891650827637134382411377013188013189380625868569516685191009147096067515736690411338666952978114996002730088363056692283669263269995766501800449215707520010653189946577354800474163525221573247192604924144210181349362060206756550529023694971165687967767185330704289889186058400938066079931154636161029425170485651968392946739733502063049133634611957437317179476339310737942836801031058603918023458631375493433125598723238395952330929164630173133008802856279320561913975129193902256453525659837075296752605808659124334306189916159144355738728983763473885692877289041825261511384715110434906562085931449219135792697724122367103361301443137597255465237168959371355538444924095563755858199664853324748520266970872044384733663357717854621969
def ray_base12 (s : Fin 1023) : Nat := rayOf10 ray_base12_pack s
theorem realized_base12 : RealizedHEC10Vector ray_base12 := star11_certified 1 1 1 1 1 1 1 1 1 5 0 ray_base12 rfl

/-- Base Graph 13: `star11_11111111112` (`K = 12`, 1 bulk) -/
def ray_base13_pack : Nat := 8975216949644526715359915435130977699981292311516212381442837944576565474697130149714988215423648140259769400313826967768638679414371337896627666399160801080586278351648359635369030477696237278468228002980043917640262522748353560974262347963233751443293251396957026461230209094578082640599541604063234419367487872825820209863270234110071033418779701868277251556739892658373600926252392960742495695824501092273405324555379094246157762956137360610299050834995213763478923718243115273800332672145337649366529525694343226816052145673560587215064650361291807391990997548469680118561711652850680920569397344313230913785474113759114622998316164271412966916561459107783059488413615159054530063766590877122621738631922863442832988657628964611274180349844007972545399594816048561303894327881517748553035926525507712369594047230010510246268543491059040780468144610866170709248924241661821338674664922560835290073374461951089717555778186160628059012185860759361986762053191526450392589547106192566765368239179070020695853409100538228124882622067122306658999622419282241748837507036200179184928166189843921943260309881683063827634439591213006454555391226206719561671957865388110698538532961496745022825043920021972640221431503907646077232288017
def ray_base13 (s : Fin 1023) : Nat := rayOf10 ray_base13_pack s
theorem realized_base13 : RealizedHEC10Vector ray_base13 := star11_certified 1 1 1 1 1 1 1 1 1 1 2 ray_base13 rfl

/-- Base Graph 14: `star11_11111111123` (`K = 12`, 1 bulk) -/
def ray_base14_pack : Nat := 13326837288869705907907256051239729146305315497290092077811820781903294620887410885118613553413654466977373980965121530712212349842662230668572920360903455109574039578189044694840630650052513077346031145654821310365178370496487958781525469318022063344824120225982436958616200056729601124876534793130062216776736302093315629416618739192235726777640703575962868295558148947396917956080932004971271026697690253469368493866654102332673608626763911684057199752424050015276443646666364055467264301472741186532322551275133042811632818672687781760378270694360631714894914114444007267649848449167536711051470855410029975020481948142683536712120746522244433392496620494493647422336355163324115694129781306880067350060394126376274553482807486160552432650024888199718057180719091967444611098651901945666000466901941216187840037604486650054571899315832726170828438257382700305927559025834265649920413614822048521616798102358590256248870152601731869942117598050768101739300959442737062119920202971849249221194990246975552917103888012357885561711179894027302175483911581300163882844025482076398316530497818674367474928848429697242220798848014894379556621464236230280756865812861601588375603371312769231809041841958754564375671712724544226130465041
def ray_base14 (s : Fin 1023) : Nat := rayOf10 ray_base14_pack s
theorem realized_base14 : RealizedHEC10Vector ray_base14 := star11_certified 1 1 1 1 1 1 1 1 1 2 3 ray_base14 rfl

/-- Base Graph 15: `star11_11111111222` (`K = 12`, 1 bulk) -/
def ray_base15_pack : Nat := 8975216949707603764665555566552191854742218828815816109165674446481241767192598425839599674397882225827082069682804536330091879951547938215109832776056754819113443956229058561100817553051605517518988302791677809853196426810362092813610904623340351136838719295058853962134574648068653460131974386898479010207382004075156179102219312328599017262892257498715792082434512327096449530549457247602441528373338293684094248245373436497044444543372139071742170785761124597139989160435932560635900818346001295752434763504329163725813971556709755696714067983754135523875591848263172608752316420182706871647447998653841482601556731564938881336120912064005454577128174430679454516645970005183820506149224273014211423808546355383587747879335485888584488168328028117475009723243679085915087700445430875124291220554505008803771640840184649710721865565228033027519800560723358230261355559707578743583564307830065512270817500003730961695963470862192043216090603922344340019009472903524013781038845429450786558681103423662253248331719127499756200043037524688965886419621615156108208034336082929614760039989507015892735721704242537571730392059486618139145631966951591957804230786438837789751881309608077656492257641214597591283673870981665873223291153
def ray_base15 (s : Fin 1023) : Nat := rayOf10 ray_base15_pack s
theorem realized_base15 : RealizedHEC10Vector ray_base15 := star11_certified 1 1 1 1 1 1 1 1 2 2 2 ray_base15 rfl

/-- Base Graph 16: `star11_11111111114` (`K = 12`, 1 bulk) -/
def ray_base16_pack : Nat := 17678457628087464271124521357769514221480994386911077217978116971942848041126775623455211648215294459767186956267487491418535124732586284623821300464588845063469253156179276288205377062149434931088461919745510136089988153994012623966195365248133372330198911703266319248684922096327638431512342054846576833861238990481702303797798584299799381833687722398044373384247405612311335378352177264965953441539813374200315487438030019415509862388738587059759528430936344533007030082735031571549082341880422333286774363418269887969624044397266198358877498194826648911002305177314932731469587934937966288533918021392433255629554955426666087306918915711960096123004678063676739305299734674778508668707784295069479166803632328735356581942118455519853277986324760654421876363543928638792919892676979643401198819318064999094322019119579305879303491702604953066445584854807630692127449223461418754642232838054668551977030658541012834195477701096041643906039668436511038034511360225431795773263366562473535734662061335411243335716227423004543468992703882725848853717516469519767040587944963613588136532730620416094791547024860510845377014797393504117486960601908812902148441517173052013690039062158039408518275408695042268280425253332628409049747729
def ray_base16 (s : Fin 1023) : Nat := rayOf10 ray_base16_pack s
theorem realized_base16 : RealizedHEC10Vector ray_base16 := star11_certified 1 1 1 1 1 1 1 1 1 1 4 ray_base16 rfl

/-- Base Graph 17: `dstar_3_3_w1` (`K = 13`, 2 bulk, `w_bb = 1`) -/
def ray_base17_pack : Nat := 271976254990787488045795737240403404923475290123189520138616009820296428755315659176164806446552391420712266949910988032197523731580074350776432262934789234489217939852978287558595311705230080355385879810352671211165184518927985683737907876416714788717628970377244451275728745589001566437694623547516947643553788344209220804675543809792608741039725286932460464889958524158894919513776857014774894552539160235832524063572642088515517425782033837518436474730002192911790749114444646925574362990194725359529386509847021042589737482435827198259153327601238490762690631838141099095322621245225185718011739838495234552245915529321635833104230833230830003930607022754460639294434825624188444639420054575614275303504600756902759842389326782992115489777341510198989358297829320659656680508734126410607727270074860688694614339332936385754996196804273642663114257847361955285027064512383879769192419205787727966950613530571461576734318400842503788168504618475954213100250875437217389102209390594987997893872127916011264834338854623898300068604921744249563915810183065537493831414420199468615995371608142409729817587541245234478591024591655277262487705781882608386268756818988034845101243093544847908376579490449644306344008850607549713551633
def ray_base17 (s : Fin 1023) : Nat := rayOf10 ray_base17_pack s
theorem realized_base17 : RealizedHEC10Vector ray_base17 := doubleStar11_certified (fun i : Fin 11 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 0 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) (fun i : Fin 11 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 1 | 4 => 1 | 5 => 1 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) 1 ray_base17 rfl

/-- Base Graph 18: `dstar_4_4_w1` (`K = 13`, 2 bulk, `w_bb = 1`) -/
def ray_base18_pack : Nat := 271976271138512110289669381071227023720663718821743817184722415305445835712740437959965485176899881547221664553193222191708318173292285950834878413650688511523990379352414643850495794169989138164388418865045188218610688760843477141665860704154707207877666945721000641226509462410238149008152282866886239082053704090992473294163774814627523225591994811266719719841397071209226204256483130416420613458364327003335448734820271342934440663545863062618220344382170832374978207926980321604508526981561243087296368114393860651510206039411138421773428285575703084043550061193894952044731551434509043185346350862762225724607808729654604666459795798636856957462830821675124860831147248270732982353349001125822163512211244833664599366611488250434729601883760147394706203192482779303995766575162333140747406512442313759157253049190755668931158391653847360184148464684237929826905326326962027725993367296607579653558154997765992448189051051403172240213077282137338558559693359896875169377644009191454455416251294820794501334595299984162849353779754147132444662015169481451792594966054332601669693655222732522037701967055372774145825076142062342086338525006691078462449327091391022894678945296977615976968792741761979165622499547677941516275985
def ray_base18 (s : Fin 1023) : Nat := rayOf10 ray_base18_pack s
theorem realized_base18 : RealizedHEC10Vector ray_base18 := doubleStar11_certified (fun i : Fin 11 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) (fun i : Fin 11 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 1 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) 1 ray_base18 rfl

/-- Base Graph 19: `dstar_4_5_w1` (`K = 13`, 2 bulk, `w_bb = 1`) -/
def ray_base19_pack : Nat := 271976271197878744930271857702957992907418088044900266806215593566534265232750715551063322556950800150638531247706489634536070941285466860968607861518010212504882159657886836528855989395742669097391252881453678228103765685847805361437312954218542980986243081903743222757002808749509237711310591630389702979967836861213642140587346489614298252380201744350850397440890180968545337357283937213360416108965084066464876723481473729282499297229432624891056225650362124541577508806475093285766048640124133214682709478466976055324985745734023065394253463344495144984045005962628913641406634256329833799871321356145871049269643801093938870941265253088530572357851816585101385036698411848663467257331418990571777455878929161601094032971685113270992087253911686704306498613416417011473357070962025814282315792442915609528324177481378505100479046959978046545151431242826166768881946374491451566140664990438067308743265247818217918832379176638167707388735950615660881343594958754860913755129286815271595742410206622245760035335902002064729900229650324887775450669697795120627497348915199318221518861257904376777346625856133562501409099383028834554900549309315885662247126283205220500505887623503705836119208063617471200009048635930166474903825
def ray_base19 (s : Fin 1023) : Nat := rayOf10 ray_base19_pack s
theorem realized_base19 : RealizedHEC10Vector ray_base19 := doubleStar11_certified (fun i : Fin 11 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 0 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) (fun i : Fin 11 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 1 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 0 | 10 => 0 | _ => 0) 1 ray_base19 rfl

/-- Base Graph 20: `dstar_5_5_w1` (`K = 13`, 2 bulk, `w_bb = 1`) -/
def ray_base20_pack : Nat := 271976271201589159595309512492441178481590236121347544907558917210282908267484675974764782632001820752351844360166444118742234096156391169434032333732757097703303547117442982532683893243039625847994086214577698984120119691394193133231466709875673416961894694193462831718097321297580181913184487286996284359474360888555558342106858632110384077632460975279288129300472539996184639767351289553935744460914801838735625956355942747649500631222433012301211799801778559262663303511148020541308657838933114152557230383644901892272892393649764662338366975055405310459525115117214786556694180712026664751761049720256843681729495710758443102823600776978728056390235487429350396360479415175384715725243721529500641932799886742130589608036238241368843404423582512817305815680803029733604391661369403530575631380931905855667321465126248802660607988558724540632638593811421446233778517509270011447404739190946498425349259256049968396922881605451147985838050080993307184927219092110484484694693850331030557462802296468716397553043951314264274156805232367803282954976166804368750995143335566987662997335759420220081386475258489463583497311220970617296128516629598773225064877550454041618152774263458181673032661621391014970931243966865299783880977
def ray_base20 (s : Fin 1023) : Nat := rayOf10 ray_base20_pack s
theorem realized_base20 : RealizedHEC10Vector ray_base20 := doubleStar11_certified (fun i : Fin 11 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 1 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) (fun i : Fin 11 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 0 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 1 | 10 => 0 | _ => 0) 1 ray_base20 rfl

/-- Base Graph 21: `dstar_5_6_w1` (`K = 13`, 2 bulk, `w_bb = 1`) -/
def ray_base21_pack : Nat := 4623596610423057937477612473811709439231441273818779963175198430893424191482307412844876499027824980506060622336996705943690456755263864533030849366446779089144790949382901308950857185469638452158110987746864686376945317967762695715849235593174992583817134264492277987235995074163306265678407196396748659274558970145197228235808433218332795813644592162153717310361857309478973822761751017700572920295798524544763584856820189297260444355159791181750593524657351667993785050835226569139394168368963130126697300577099255637266312292407847740685463630489288083317017715108818803694062623985896264936517637171485365589685591866157352596463369519081890156534639605041674193347398472895807057041403691313165601201670494024923445676517798894234349880266540855166513575392153281006075504805611927614560816628734052071326223770155148183630666646975950753768573446629249503259648290320186374769752832444756626425971400762070709069098856978528444742022140193534454588688545939310953128550037300145976523357872749129748948667760379547082566100327693787912451867141280100167113225903336851073770687090784160794030112422027754826800358538165978476003089093844536705811081420825620867394142799568160729678541795305856106814578960437615998973055249
def ray_base21 (s : Fin 1023) : Nat := rayOf10 ray_base21_pack s
theorem realized_base21 : RealizedHEC10Vector ray_base21 := doubleStar11_certified (fun i : Fin 11 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 1 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) (fun i : Fin 11 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 0 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 1 | 10 => 1 | _ => 0) 1 ray_base21 rfl

/-- Base Graph 22: `dstar_5_5_w2` (`K = 13`, 2 bulk, `w_bb = 2`) -/
def ray_base22_pack : Nat := 271976271201589159595309512492441178481590236121347544907558917210282908267484675974764782632001820752351844360166444118742234096156391169434032333732757097703303547117442982532683893243039625847994086214577699035623326055716740613445512818452268190557540092634395879510469671520670539946079804910123564335618871120180434994576439578631288162374500365808172054257571364005480178776653792366073155385650298889881760729541527186759895401647347341968896004481041822417032548887440223743295624165682823222326959551912522318401567023749407971298499487187007582473158887006489258454096736087572538461181056183461482452570460109431357873857809280060129008533202280911222096973056269404888749713061279801306003263723375490664428902827719166752165613141041580393800440086074267541822905947101220979361452255064593452894634249400198727092766694041406245753029818179434298586358299501434173511967110295921056457374327945618478069320824494092102790452862815702142697780937707175181675826543602321939187104777808075087413074699181440723826881547974042966900706700478155388666688786980885391746907140681795161925079735523509509117810345948064058436599967783331448173226296476209151711091776886003975981428613389007873250075831546709343531503889
def ray_base22 (s : Fin 1023) : Nat := rayOf10 ray_base22_pack s
theorem realized_base22 : RealizedHEC10Vector ray_base22 := doubleStar11_certified (fun i : Fin 11 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 1 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) (fun i : Fin 11 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 0 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 1 | 10 => 0 | _ => 0) 2 ray_base22 rfl

/-- Base Graph 23: `dstar_5_6_w2` (`K = 13`, 2 bulk, `w_bb = 2`) -/
def ray_base23_pack : Nat := 4623596610423057937477612473811709439231441273818779963175198430893424191482307412844876499027824980506060622336996705943690456755263864533030849366446779089144790949382901308950857185469638452158111044597310808312191321219873877053746907336554712430127573045575244646474153207937831411256363045675115351863481116857187884102688546371090708748206081421778269843020182599184892783009872125148215720142707947056070475255867518496903631793679896811300131317398488766388031340170662775103645249989563870493027227555136870097617409793199815718005505700274041724231128740702160503062976000069599351706690864047070044303269063881515210805626829437554023704337848428579055654581986501309079333056122756559631061476000431621570099544624640503113142438180771626500770444719321960530462211091106710129566890815869712123580628470567537475371995122633268472468244893486588687317954098699587033338346581427583173929056310833401116074421228628274723913615286973105615224240396847654590845340397576401491079969242735789917297715838585294633511607448488845141007554694375869462264090891147590481666096920225887872438875442645241859005324535689890394246229016574777821993854253307607281344939399676956494913355050796873872389693176646717149535080721
def ray_base23 (s : Fin 1023) : Nat := rayOf10 ray_base23_pack s
theorem realized_base23 : RealizedHEC10Vector ray_base23 := doubleStar11_certified (fun i : Fin 11 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 1 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) (fun i : Fin 11 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 0 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 1 | 10 => 1 | _ => 0) 2 ray_base23 rfl

/-- Base Graph 24: `dstar_5_6_w3` (`K = 13`, 2 bulk, `w_bb = 3`) -/
def ray_base24_pack : Nat := 4623596610423057937477612473811709439231441273818779963175198430893424191482307412844876499027824980506060622336996705943690456755263864533030849366446779089144790949382901308950857185469638452158111044597310808363694527584196424533960953445131307203723218444016177694266525558160921769289258363298242631839625627088812760755158127317611612832948120812307153767977281423194188322019174627960353131067443444107216610029053102936014026564104811140967815522077752029541959809779667245664991231270145195178978866952000312246922425386937384379733257769974190127133149494880273563460150854052667989107761972034131587385697929124159408832883359779044659683963250987189323551021768723875391115359993658327619565261056376030504381378904999090874254112748656853599206102633256493284062453929344525926652501815697435912498677596765063283015172786880072200545907561265405849875116165287460408388054384523631014826815811739039231971696440208318361822141342977095052830086747736711273956598343882482035035745438943524223564595066483861859589318659425500392124960549023188054733789225537302415232264296749359836717336882873630693006430064169323297582133508272350746135835045271192319403037414320286186223296844461001231794667265165445605436231953
def ray_base24 (s : Fin 1023) : Nat := rayOf10 ray_base24_pack s
theorem realized_base24 : RealizedHEC10Vector ray_base24 := doubleStar11_certified (fun i : Fin 11 => match i.val with | 0 => 1 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 1 | 5 => 0 | 6 => 0 | 7 => 0 | 8 => 0 | 9 => 0 | 10 => 0 | _ => 0) (fun i : Fin 11 => match i.val with | 0 => 0 | 1 => 0 | 2 => 0 | 3 => 0 | 4 => 0 | 5 => 1 | 6 => 1 | 7 => 1 | 8 => 1 | 9 => 1 | 10 => 1 | _ => 0) 3 ray_base24 rfl

/-- Base Graph 25: `bell11` (`K = 11`, 0 bulk) -/
def ray_base25_pack : Nat := 270913863891977017277897862049161773239097051279889680724925562040865945243165460657134014752876239367156738607701346591367969460186070974896054162378754608770928658697519634634018906312441111132143303671223477930324240799119301054537387210413699011145742546895747610923769916542318807685091782461804516842767806164155559485899394241940990041287731939181561260790598328938429631353473736406203875765628005998761963150907353699201159099016043789419347687362648405406461259004533954756825624050523028073692996328837519623010874350366922697636782111173502150800850630474206404733259682983956246836516499062190984052760750363280742840193039275889357878041450590760126647402317919627407498401456619840372476923619001368732169183321749288689651859053743742331439517822289569897261572128638785024161420113764701934228714958518590847820202628667196730813587169204728080154531025668204364728090139745815070845786004062506703519344714915545431432678965729612854910938668474230620973703607385161346950714512671322338037666434223845366940883134636756819075780825246709998063403827746118262768760047004936329953048110618886501671175046091427806815942643953131807479061313056523669562883100479837411352803630430952779931749686786936245751644177
def ray_base25 (s : Fin 1023) : Nat := rayOf10 ray_base25_pack s
theorem realized_base25 : RealizedHEC10Vector ray_base25 := bell11_certified ray_base25 rfl

def baseRay10 (g : Fin 26) : Fin 1023 → Nat :=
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
  | 21 => ray_base21
  | 22 => ray_base22
  | 23 => ray_base23
  | 24 => ray_base24
  | 25 => ray_base25
  | _ => ray_base25

theorem baseRay10_realized (g : Fin 26) : RealizedHEC10Vector (baseRay10 g) := by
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
  | 21 => exact realized_base21
  | 22 => exact realized_base22
  | 23 => exact realized_base23
  | 24 => exact realized_base24
  | 25 => exact realized_base25
  | _ + 26 => omega

/-- One-liner packed-integer certificate for any `S_11`-permuted base graph ray (hoisted `piInv`). -/
theorem realized10_permute_pack (bid : Fin 26) (r_pack pi_pack piInv_pack sig_pack : Nat)
    (h_eq : allFin1023 (fun s => decide (rayOf10 r_pack s = baseRay10 bid (sigOf10 sig_pack s))) = true)
    (h_l : allFinAux 11 (fun i => decide (piOf11 piInv_pack (piOf11 pi_pack i) = i)) 11 (Nat.le_refl 11) = true)
    (h_r : allFinAux 11 (fun j => decide (piOf11 pi_pack (piOf11 piInv_pack j) = j)) 11 (Nat.le_refl 11) = true)
    (h_σ : let q0 := (piInv_pack % 16) % 11
           let q1 := ((piInv_pack >>> 4) % 16) % 11
           let q2 := ((piInv_pack >>> 8) % 16) % 11
           let q3 := ((piInv_pack >>> 12) % 16) % 11
           let q4 := ((piInv_pack >>> 16) % 16) % 11
           let q5 := ((piInv_pack >>> 20) % 16) % 11
           let q6 := ((piInv_pack >>> 24) % 16) % 11
           let q7 := ((piInv_pack >>> 28) % 16) % 11
           let q8 := ((piInv_pack >>> 32) % 16) % 11
           let q9 := ((piInv_pack >>> 36) % 16) % 11
           let q10 := ((piInv_pack >>> 40) % 16) % 11
           allFin1023 (fun s => decide (subset10Mask (sigOf10 sig_pack s) = permMask10Fast q0 q1 q2 q3 q4 q5 q6 q7 q8 q9 q10 (subset10Mask s))) = true) :
    RealizedHEC10Vector (rayOf10 r_pack) :=
  realized10_permute_pack_fn (baseRay10 bid) (baseRay10_realized bid) r_pack pi_pack piInv_pack sig_pack h_eq h_l h_r h_σ

/-! ### Exact Bridge Between 1023-Vector `facetVec` and Split Contraction Form `(I_idx, α, J_idx)` -/

def checkFacetSplit1023 {m n : Nat}
    (facetVec : Fin 1023 → Int) (I_idx : Fin m → Fin 1023) (α : Fin m → Nat) (J_idx : Fin n → Fin 1023) : Bool :=
  allFin1023 (fun s =>
    decide (facetVec s =
      (natSumFin (fun i : Fin m => if I_idx i = s then α i else 0) : Int) -
      (natSumFin (fun j : Fin n => if J_idx j = s then 1 else 0) : Int)))

theorem intListSum_sub {α : Type v} (f g : α → Int) :
    ∀ (l : List α), intListSum (fun x => f x - g x) l = intListSum f l - intListSum g l
  | [] => rfl
  | a :: l => by
    simp only [intListSum, intListSum_sub f g l]
    omega

theorem facetVec1023_split_eq {m n : Nat}
    (facetVec : Fin 1023 → Int) (I_idx : Fin m → Fin 1023) (α : Fin m → Nat) (J_idx : Fin n → Fin 1023)
    (h_eq : checkFacetSplit1023 facetVec I_idx α J_idx = true)
    (S : Fin 1023 → Int) :
    intListSum (fun s : Fin 1023 => facetVec s * S s) (List.finRange 1023) =
    intListSum (fun i : Fin m => (α i : Int) * S (I_idx i)) (List.finRange m) -
    intListSum (fun j : Fin n => S (J_idx j)) (List.finRange n) := by
  have hcoord : ∀ s : Fin 1023,
      facetVec s =
      intListSum (fun i : Fin m => if I_idx i = s then (α i : Int) else 0) (List.finRange m) -
      intListSum (fun j : Fin n => if J_idx j = s then (1 : Int) else 0) (List.finRange n) := by
    intro s
    have hs := of_decide_eq_true (allFin1023_sound _ h_eq s)
    rw [hs, natSumFin_eq_natListSum, natSumFin_eq_natListSum, ← intListSum_ofNat, ← intListSum_ofNat]
    have hL : intListSum (fun i : Fin m => ((if I_idx i = s then α i else 0 : Nat) : Int)) (List.finRange m) =
              intListSum (fun i : Fin m => if I_idx i = s then (α i : Int) else 0) (List.finRange m) := by
      apply intListSum_congr; intro i _; by_cases h : I_idx i = s <;> simp [h]
    have hR : intListSum (fun j : Fin n => ((if J_idx j = s then 1 else 0 : Nat) : Int)) (List.finRange n) =
              intListSum (fun j : Fin n => if J_idx j = s then (1 : Int) else 0) (List.finRange n) := by
      apply intListSum_congr; intro j _; by_cases h : J_idx j = s <;> simp [h]
    rw [hL, hR]
  have h1 :
      intListSum (fun s : Fin 1023 => facetVec s * S s) (List.finRange 1023) =
      intListSum (fun s : Fin 1023 =>
        intListSum (fun i : Fin m => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange m)) (List.finRange 1023) -
      intListSum (fun s : Fin 1023 =>
        intListSum (fun j : Fin n => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange n)) (List.finRange 1023) := by
    rw [← intListSum_sub]
    apply intListSum_congr
    intro s _
    rw [hcoord s, Int.sub_mul, ← intListSum_mul_right, ← intListSum_mul_right]
  rw [h1]
  have hterm1 :
      intListSum (fun s : Fin 1023 =>
        intListSum (fun i : Fin m => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange m)) (List.finRange 1023) =
      intListSum (fun i : Fin m => (α i : Int) * S (I_idx i)) (List.finRange m) := by
    rw [intListSum_swap]
    apply intListSum_congr; intro i _
    have hcon :
        intListSum (fun s : Fin 1023 => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange 1023) =
        intListSum (fun s : Fin 1023 => if s = I_idx i then (α i : Int) * S (I_idx i) else 0) (List.finRange 1023) := by
      apply intListSum_congr; intro s _
      by_cases h : s = I_idx i
      · subst h; simp
      · have h' : I_idx i ≠ s := Ne.symm h
        simp [h, h']
    rw [hcon]
    exact intListSum_single_fin (I_idx i) ((α i : Int) * S (I_idx i))
  have hterm2 :
      intListSum (fun s : Fin 1023 =>
        intListSum (fun j : Fin n => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange n)) (List.finRange 1023) =
      intListSum (fun j : Fin n => S (J_idx j)) (List.finRange n) := by
    rw [intListSum_swap]
    apply intListSum_congr; intro j _
    have hcon :
        intListSum (fun s : Fin 1023 => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange 1023) =
        intListSum (fun s : Fin 1023 => if s = J_idx j then S (J_idx j) else 0) (List.finRange 1023) := by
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

/-- **ZERO-GAP UNIVERSAL GRAPH VALIDITY DIRECTLY ON THE 1023-VECTOR `facetVec` (N = 10 / 11-PARTY, `Nat` WEIGHTS):**
    For EVERY finite vertex type `V`, finite vertex list `verts`, nonnegative integer edge weights `w`,
    11-party boundary assignment `bdry`, and global min-cuts `M s` (`s : Fin 1023`),
    `0 ≤ ∑_{s < 1023} facetVec s * cutWeight(M s)`! -/
theorem facetVec1023_valid_all_finite_graphs_nat {m n nibs : Nat} (hn : n ≤ 4 * nibs)
    (facetVec : Fin 1023 → Int) (I_idx : Fin m → Fin 1023) (α : Fin m → Nat) (J_idx : Fin n → Fin 1023)
    (h_split : checkFacetSplit1023 facetVec I_idx α J_idx = true)
    (t : BTree m)
    (h_bnd : t.checkBound (2 ^ n) = true)
    (h_edges : t.checkAllEdges nibs (fun i => if hi : i < m then α ⟨i, hi⟩ else 0) = true)
    (h_zero : t.get 0 = 0)
    (h_bdry : allFinAux 10 (fun p =>
      decide (t.get (occBitVec (fun i => subset10 (I_idx i)) p) =
              (occBitVec (fun j => subset10 (J_idx j)) p).toNat)) 10 (Nat.le_refl 10) = true) :
    ∀ {V : Type u} (verts : List V) (w : V → V → Nat) (bdry : Fin 11 → V)
      (M : Fin 1023 → (V → Bool)),
      (∀ s : Fin 1023, IsMinCut verts w bdry (subset10 s) (M s)) →
      0 ≤ intListSum (fun s : Fin 1023 => facetVec s * Int.ofNat (cutWeight verts w (M s))) (List.finRange 1023) := by
  intro V verts w bdry M hM
  have hb : ∀ p : Fin 10,
      t.get (occBitVec (fun i => subset10 (I_idx i)) p) =
      (occBitVec (fun j => subset10 (J_idx j)) p).toNat := fun p =>
    of_decide_eq_true (allFinAux_sound 10 _ 10 (Nat.le_refl 10) h_bdry p p.isLt)
  have hcontr := btree_contraction_soundness hn verts w (fun _ _ => Nat.zero_le _) bdry
    (fun i => subset10 (I_idx i)) α (fun j => subset10 (J_idx j)) t h_bnd h_edges h_zero hb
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
  rw [facetVec1023_split_eq facetVec I_idx α J_idx h_split (fun s => Int.ofNat (cutWeight verts w (M s)))]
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

/-- **UNIVERSAL `QNonneg` (`ℚ≥0`) GRAPH VALIDITY FOR N = 10 (11-PARTY) CONTRACTIONS.** -/
theorem facetVec1023_valid_all_finite_graphs_QNonneg {m n nibs : Nat} (hn : n ≤ 4 * nibs)
    (I_idx : Fin m → Fin 1023) (α : Fin m → Nat) (J_idx : Fin n → Fin 1023)
    (t : BTree m)
    (h_bnd : t.checkBound (2 ^ n) = true)
    (h_edges : t.checkAllEdges nibs (fun i => if hi : i < m then α ⟨i, hi⟩ else 0) = true)
    (h_zero : t.get 0 = 0)
    (h_bdry : allFinAux 10 (fun p =>
      decide (t.get (occBitVec (fun i => subset10 (I_idx i)) p) =
              (occBitVec (fun j => subset10 (J_idx j)) p).toNat)) 10 (Nat.le_refl 10) = true) :
    ∀ {V : Type u} (verts : List V) (w : V → V → QNonneg) (bdry : Fin 11 → V)
      (U : Fin m → (V → Bool)) (_hU : ∀ i, Admissible bdry (subset10 (I_idx i)) (U i))
      (M : Fin n → (V → Bool)) (_hM : ∀ j, IsMinCut verts w bdry (subset10 (J_idx j)) (M j)),
      ole (listSum (fun j : Fin n => nsmul 1 (cutWeight verts w (M j))) (List.finRange n))
          (listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (U i))) (List.finRange m)) := by
  intro V verts w bdry U hU M hM
  have hb : ∀ p : Fin 10,
      t.get (occBitVec (fun i => subset10 (I_idx i)) p) =
      (occBitVec (fun j => subset10 (J_idx j)) p).toNat := fun p =>
    of_decide_eq_true (allFinAux_sound 10 _ 10 (Nat.le_refl 10) h_bdry p p.isLt)
  exact btree_contraction_soundness hn verts w (fun u v => qnonneg_zero_le (w u v)) bdry
    (fun i => subset10 (I_idx i)) α (fun j => subset10 (J_idx j)) t h_bnd h_edges h_zero hb
    U hU M hM

/-! ### Ultra-Fast Base-2^21 Kronecker GMP Linear Independence (`k = 1022`, `D = 1023`, `N = 10` HEC, any prime `2 ≤ p ≤ 43`) -/

def B1022 : Nat := 2097152

/-- Repeated squaring `B1022 ^ (2 ^ d)` for O(10)-depth base-2^21 packing verification. -/
def powB1022Pow2 : Nat → Nat
  | 0 => B1022
  | d + 1 => let p := powB1022Pow2 d; p * p

theorem powB1022Pow2_eq : ∀ d : Nat, powB1022Pow2 d = B1022 ^ (2 ^ d)
  | 0 => rfl
  | d + 1 => by
    simp only [powB1022Pow2, powB1022Pow2_eq d]
    rw [← Nat.pow_add, Nat.pow_succ, Nat.mul_two]

/-- Depth-`d` binary check that `x = ∑_{k < 2^d} f (off + k) * B1022^k` with every `f (off + k) < B1022`. -/
def checkPackPow2_B1022 : (d : Nat) → Nat → Nat → (Nat → Nat) → Bool
  | 0, x, off, f => decide (x = f off) && decide (x < B1022)
  | d + 1, x, off, f =>
    let B := powB1022Pow2 d
    checkPackPow2_B1022 d (x % B) off f && checkPackPow2_B1022 d (x / B) (off + 2 ^ d) f

theorem checkPackPow2_B1022_sound : ∀ (d x off : Nat) (f : Nat → Nat),
    checkPackPow2_B1022 d x off f = true →
    x = natListSum (fun k : Fin (2 ^ d) => f (off + k.val) * B1022 ^ k.val) (List.finRange (2 ^ d))
  | 0, x, off, f, h => by
    simp only [checkPackPow2_B1022, Bool.and_eq_true] at h
    have hx := of_decide_eq_true h.1
    change x = natListSum (fun k : Fin 1 => f (off + k.val) * B1022 ^ k.val) (List.finRange 1)
    rw [finRange_one]
    simp only [natListSum, Nat.add_zero, Nat.pow_zero, Nat.mul_one]
    exact hx
  | d + 1, x, off, f, h => by
    simp only [checkPackPow2_B1022, Bool.and_eq_true] at h
    have hL := checkPackPow2_B1022_sound d (x % powB1022Pow2 d) off f h.1
    have hR := checkPackPow2_B1022_sound d (x / powB1022Pow2 d) (off + 2 ^ d) f h.2
    have hdiv : x = x % powB1022Pow2 d + (x / powB1022Pow2 d) * powB1022Pow2 d := by
      have := Nat.div_add_mod x (powB1022Pow2 d)
      rw [Nat.mul_comm] at this
      omega
    rw [hdiv, hL, hR, powB1022Pow2_eq d]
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

/-- Depth-`d` binary check that `x` is a base-`B1022` polynomial of length `< 2^d` with every digit `< p`
    (and digits `≥ 1022` equal to `0`). -/
def checkPackLtp_1022 (p : Nat) : (d : Nat) → Nat → Nat → Bool
  | 0, x, pos => if pos < 1022 then decide (x < p) else decide (x = 0)
  | d + 1, x, pos =>
    let B := powB1022Pow2 d
    checkPackLtp_1022 p d (x % B) pos && checkPackLtp_1022 p d (x / B) (pos + 2 ^ d)

theorem checkPackLtp_1022_sound (p : Nat) (hp : p ≤ 43) : ∀ (d x pos : Nat),
    checkPackLtp_1022 p d x pos = true →
    (∀ k, k < 2 ^ d →
      let dig := (x / B1022 ^ k) % B1022
      if pos + k < 1022 then dig < p else dig = 0) ∧
    x = natListSum (fun k : Fin (2 ^ d) => ((x / B1022 ^ k.val) % B1022) * B1022 ^ k.val) (List.finRange (2 ^ d))
  | 0, x, pos, h => by
    simp only [checkPackLtp_1022] at h
    have hxlt : x < B1022 := by
      unfold B1022
      by_cases hp0 : pos < 1022
      · simp only [hp0, ↓reduceIte] at h; have := of_decide_eq_true h; omega
      · simp only [hp0, ↓reduceIte] at h; have := of_decide_eq_true h; omega
    constructor
    · intro k hk
      have hk0 : k = 0 := by omega
      subst hk0
      simp only [Nat.pow_zero, Nat.div_one, Nat.mod_eq_of_lt hxlt, Nat.add_zero]
      by_cases hp0 : pos < 1022
      · simp only [hp0, ↓reduceIte] at h ⊢; exact of_decide_eq_true h
      · simp only [hp0, ↓reduceIte] at h ⊢; exact of_decide_eq_true h
    · change x = natListSum (fun k : Fin 1 => ((x / B1022 ^ k.val) % B1022) * B1022 ^ k.val) (List.finRange 1)
      rw [finRange_one]
      simp only [natListSum, Nat.pow_zero, Nat.div_one, Nat.mod_eq_of_lt hxlt, Nat.mul_one, Nat.add_zero]
  | d + 1, x, pos, h => by
    simp only [checkPackLtp_1022, Bool.and_eq_true] at h
    have hL := checkPackLtp_1022_sound p hp d (x % powB1022Pow2 d) pos h.1
    have hR := checkPackLtp_1022_sound p hp d (x / powB1022Pow2 d) (pos + 2 ^ d) h.2
    have hB : powB1022Pow2 d = B1022 ^ (2 ^ d) := powB1022Pow2_eq d
    have hdigL : ∀ k < 2 ^ d, ((x % powB1022Pow2 d) / B1022 ^ k) % B1022 = (x / B1022 ^ k) % B1022 := by
      intro k hk
      rw [hB]
      have hsplit : 2 ^ d = k + 1 + (2 ^ d - k - 1) := by omega
      have hpow : B1022 ^ (2 ^ d) = B1022 ^ k * (B1022 * B1022 ^ (2 ^ d - k - 1)) := by
        conv => lhs; rw [hsplit, Nat.pow_add, Nat.pow_add, Nat.pow_one]
        rw [Nat.mul_assoc]
      have hdiv_mod : (x % (B1022 ^ k * (B1022 * B1022 ^ (2 ^ d - k - 1)))) / B1022 ^ k =
                      (x / B1022 ^ k) % (B1022 * B1022 ^ (2 ^ d - k - 1)) := by
        rw [Nat.mod_mul_right_div_self]
      rw [hpow, hdiv_mod, Nat.mod_mul_right_mod]
    have hdigR : ∀ k < 2 ^ d, ((x / powB1022Pow2 d) / B1022 ^ k) % B1022 = (x / B1022 ^ (2 ^ d + k)) % B1022 := by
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
    · have hdiv : x = x % powB1022Pow2 d + (x / powB1022Pow2 d) * powB1022Pow2 d := by
        have := Nat.div_add_mod x (powB1022Pow2 d)
        rw [Nat.mul_comm] at this; omega
      have hpow : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hcast : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
          natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
        intro n m hnm g; subst hnm; rfl
      rw [hcast (2 ^ (d + 1)) (2 ^ d + 2 ^ d) hpow, finRange_add, natListSum_append, natListSum_map, natListSum_map]
      conv => lhs; rw [hdiv, hL.2, hR.2]
      have hpL : natListSum (fun k : Fin (2 ^ d) => (((x % powB1022Pow2 d) / B1022 ^ k.val) % B1022) * B1022 ^ k.val) (List.finRange (2 ^ d)) =
                 natListSum (fun k : Fin (2 ^ d) => ((x / B1022 ^ k.val) % B1022) * B1022 ^ k.val) (List.finRange (2 ^ d)) := by
        apply congrArg (fun fn => natListSum fn (List.finRange (2 ^ d)))
        funext k; rw [hdigL k.val k.isLt]
      have hpR : natListSum (fun k : Fin (2 ^ d) => (((x / powB1022Pow2 d) / B1022 ^ k.val) % B1022) * B1022 ^ k.val) (List.finRange (2 ^ d)) * powB1022Pow2 d =
                 natListSum (fun k : Fin (2 ^ d) => ((x / B1022 ^ (2 ^ d + k.val)) % B1022) * B1022 ^ (2 ^ d + k.val)) (List.finRange (2 ^ d)) := by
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

set_option exponentiation.threshold 2048 in
/-- Exact Kronecker middle-coefficient extraction for length-1022 mod-`p` (`p ≤ 43`) polynomials in base `B1022 = 2^21`. -/
private theorem kron1022_dot_extract_gen (p B : Nat) (hp : p ≤ 43) (hB_big : 1022 * 1765 < B)
    (a b : Fin 1022 → Nat) (ha : ∀ c, a c < p) (hb : ∀ c, b c < p) :
    let A := natListSum (fun c : Fin 1022 => a c * B ^ c.val) (List.finRange 1022)
    let C := natListSum (fun d : Fin 1022 => b d * B ^ (1021 - d.val)) (List.finRange 1022)
    (((A * C) / B ^ 1021) % B) = natListSum (fun c : Fin 1022 => a c * b c) (List.finRange 1022) := by
  intro A C
  have hBpos : 0 < B := by omega
  have hprod : A * C =
      natListSum (fun c : Fin 1022 =>
        natListSum (fun d : Fin 1022 => (a c * b d) * B ^ (c.val + (1021 - d.val))) (List.finRange 1022))
        (List.finRange 1022) := by
    show natListSum (fun c : Fin 1022 => a c * B ^ c.val) (List.finRange 1022) * C = _
    rw [← natListSum_mul_const_right]
    apply congrArg (fun fn => natListSum fn (List.finRange 1022))
    funext c
    show (a c * B ^ c.val) * natListSum (fun d : Fin 1022 => b d * B ^ (1021 - d.val)) (List.finRange 1022) = _
    rw [← natListSum_mul_const_left]
    apply congrArg (fun fn => natListSum fn (List.finRange 1022))
    funext d
    rw [Nat.pow_add]
    simp only [Nat.mul_assoc, Nat.mul_left_comm]
  let L := natListSum (fun c : Fin 1022 =>
    natListSum (fun d : Fin 1022 => if c.val < d.val then (a c * b d) * B ^ (c.val + (1021 - d.val)) else 0) (List.finRange 1022)) (List.finRange 1022)
  let M := natListSum (fun c : Fin 1022 => a c * b c) (List.finRange 1022)
  let H := natListSum (fun c : Fin 1022 =>
    natListSum (fun d : Fin 1022 => if d.val < c.val then (a c * b d) * B ^ (c.val - d.val - 1) else 0) (List.finRange 1022)) (List.finRange 1022)
  have hdecomp : A * C = L + M * B ^ 1021 + H * B ^ 1022 := by
    rw [hprod]
    have hM_exp : M * B ^ 1021 =
        natListSum (fun c : Fin 1022 =>
          natListSum (fun d : Fin 1022 => if c.val = d.val then (a c * b d) * B ^ (c.val + (1021 - d.val)) else 0) (List.finRange 1022)) (List.finRange 1022) := by
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 1022))
      funext c
      have hcon :
          natListSum (fun d : Fin 1022 => if c.val = d.val then (a c * b d) * B ^ (c.val + (1021 - d.val)) else 0) (List.finRange 1022) =
          natListSum (fun d : Fin 1022 => if d = c then (a c * b c) * B ^ 1021 else 0) (List.finRange 1022) := by
        apply congrArg (fun fn => natListSum fn (List.finRange 1022))
        funext d
        by_cases he : d = c
        · subst he
          have he2 : d.val + (1021 - d.val) = 1021 := by omega
          simp only [he2, ↓reduceIte]
        · have hne : c.val ≠ d.val := fun h => he (Fin.ext h.symm)
          simp only [he, hne, ↓reduceIte]
      rw [hcon, natListSum_single_fin]
    have hH_exp : H * B ^ 1022 =
        natListSum (fun c : Fin 1022 =>
          natListSum (fun d : Fin 1022 => if d.val < c.val then (a c * b d) * B ^ (c.val + (1021 - d.val)) else 0) (List.finRange 1022)) (List.finRange 1022) := by
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 1022))
      funext c
      rw [← natListSum_mul_const_right]
      apply congrArg (fun fn => natListSum fn (List.finRange 1022))
      funext d
      by_cases hlt : d.val < c.val
      · simp only [hlt, ↓reduceIte, Nat.mul_assoc, ← Nat.pow_add]
        have heq : c.val - d.val - 1 + 1022 = c.val + (1021 - d.val) := by omega
        rw [heq]
      · simp only [hlt, ↓reduceIte, Nat.zero_mul]
    rw [hM_exp, hH_exp, ← natListSum_add, ← natListSum_add]
    apply congrArg (fun fn => natListSum fn (List.finRange 1022))
    funext c
    rw [← natListSum_add, ← natListSum_add]
    apply congrArg (fun fn => natListSum fn (List.finRange 1022))
    funext d
    by_cases h1 : c.val < d.val
    · have h2 : ¬ c.val = d.val := by omega
      have h3 : ¬ d.val < c.val := by omega
      simp only [h1, h2, h3, ↓reduceIte, Nat.add_zero]
    · by_cases h2 : c.val = d.val
      · simp only [h2, Nat.lt_irrefl, ↓reduceIte, Nat.zero_add, Nat.add_zero]
      · have h3 : d.val < c.val := by omega
        simp only [h1, h2, h3, ↓reduceIte, Nat.zero_add]
  have hL_lt : L < B ^ 1021 := by
    have hrow : ∀ c : Fin 1022,
        natListSum (fun d : Fin 1022 => if c.val < d.val then (a c * b d) * B ^ (c.val + (1021 - d.val)) else 0) (List.finRange 1022)
        ≤ 1765 * B ^ 1020 := by
      intro c
      have hsplit :
          natListSum (fun d : Fin 1022 => if c.val < d.val then (a c * b d) * B ^ (c.val + (1021 - d.val)) else 0) (List.finRange 1022) ≤
          natListSum (fun d : Fin 1022 => if d.val = c.val + 1 then 1764 * B ^ 1020 else 0) (List.finRange 1022) +
          natListSum (fun d : Fin 1022 => if c.val + 1 < d.val then 1764 * B ^ 1019 else 0) (List.finRange 1022) := by
        rw [← natListSum_add]
        apply natListSum_le_natListSum
        intro d _
        have hab : a c * b d ≤ 1764 := by
          have ha2 : a c ≤ 42 := by have := ha c; omega
          have hb2 : b d ≤ 42 := by have := hb d; omega
          exact Nat.mul_le_mul ha2 hb2
        by_cases h1 : c.val < d.val
        · by_cases h2 : d.val = c.val + 1
          · have hexp : c.val + (1021 - d.val) = 1020 := by omega
            have hl : (if c.val < d.val then a c * b d * B ^ (c.val + (1021 - d.val)) else 0) = a c * b d * B ^ 1020 := by
              simp only [h1, hexp, ↓reduceIte]
            have hr : (if d.val = c.val + 1 then 1764 * B ^ 1020 else 0) + (if c.val + 1 < d.val then 1764 * B ^ 1019 else 0) = 1764 * B ^ 1020 := by
              simp only [h2, Nat.lt_irrefl, ↓reduceIte, Nat.add_zero]
            rw [hl, hr]
            exact mul_le_mul_right_pow (a c * b d) 1764 B 1020 hab
          · have h3 : c.val + 1 < d.val := by omega
            have hexp : c.val + (1021 - d.val) ≤ 1019 := by omega
            simp only [h1, h2, h3, ↓reduceIte, Nat.zero_add]
            exact mul_le_mul_pow (a c * b d) 1764 B (c.val + (1021 - d.val)) 1019 hab hBpos hexp
        · simp only [h1, ↓reduceIte]; exact Nat.zero_le _
      have hp1 : natListSum (fun d : Fin 1022 => if d.val = c.val + 1 then 1764 * B ^ 1020 else 0) (List.finRange 1022) ≤ 1764 * B ^ 1020 := by
        by_cases hlt : c.val + 1 < 1022
        · let d0 : Fin 1022 := ⟨c.val + 1, hlt⟩
          have hcon : natListSum (fun d : Fin 1022 => if d.val = c.val + 1 then 1764 * B ^ 1020 else 0) (List.finRange 1022) =
                      natListSum (fun d : Fin 1022 => if d = d0 then 1764 * B ^ 1020 else 0) (List.finRange 1022) := by
            apply congrArg (fun fn => natListSum fn (List.finRange 1022))
            funext d
            by_cases he : d = d0
            · subst he; simp only [d0, ↓reduceIte]
            · have hne : d.val ≠ c.val + 1 := fun h => he (Fin.ext h)
              simp only [he, hne, ↓reduceIte]
          rw [hcon, natListSum_single_fin]
          exact Nat.le_refl _
        · have hz : natListSum (fun d : Fin 1022 => if d.val = c.val + 1 then 1764 * B ^ 1020 else 0) (List.finRange 1022) = 0 := by
            apply natListSum_zero_fn; intro d _
            have hne : d.val ≠ c.val + 1 := by omega
            simp only [hne, ↓reduceIte]
          rw [hz]; exact Nat.zero_le _
      have hp2 : natListSum (fun d : Fin 1022 => if c.val + 1 < d.val then 1764 * B ^ 1019 else 0) (List.finRange 1022) ≤ B ^ 1020 := by
        have hle := natListSum_le_const (fun d : Fin 1022 => if c.val + 1 < d.val then 1764 * B ^ 1019 else 0)
          (1764 * B ^ 1019) (List.finRange 1022) (fun d _ => by split; exact Nat.le_refl _; exact Nat.zero_le _)
        rw [List.length_finRange] at hle
        have h1020 := pow_succ_comm B 1019
        rw [show (1020 : Nat) = 1019 + 1 from rfl, h1020]
        have h1022_le : 1022 * 1764 ≤ B := by omega
        exact Nat.le_trans hle (mul_assoc_le_pow 1022 1764 B 1019 h1022_le)
      exact Nat.le_trans hsplit (Nat.le_trans (Nat.add_le_add hp1 hp2) (Nat.le_of_eq (mul_1764_add_one (B ^ 1020))))
    have hLle := natListSum_le_const _ (1765 * B ^ 1020) (List.finRange 1022) (fun c _ => hrow c)
    rw [List.length_finRange] at hLle
    have h1021 := pow_succ_comm B 1020
    rw [show (1021 : Nat) = 1020 + 1 from rfl, h1021]
    have hpos : 0 < B ^ 1020 := Nat.pow_pos hBpos
    calc L ≤ 1022 * (1765 * B ^ 1020) := hLle
      _ = (1022 * 1765) * B ^ 1020 := by rw [← Nat.mul_assoc]
      _ < B * B ^ 1020 := Nat.mul_lt_mul_of_pos_right hB_big hpos
  have hM_lt : M < B := by
    have hle := natListSum_le_const (fun c : Fin 1022 => a c * b c) 1764 (List.finRange 1022) (fun c _ => by
      have ha2 : a c ≤ 42 := by have := ha c; omega
      have hb2 : b c ≤ 42 := by have := hb c; omega
      exact Nat.mul_le_mul ha2 hb2)
    rw [List.length_finRange] at hle
    omega
  rw [hdecomp]
  have h1022 := pow_succ_comm B 1021
  have hpos : 0 < B ^ 1021 := Nat.pow_pos hBpos
  have hgrp : L + M * B ^ 1021 + H * B ^ 1022 = L + (M + H * B) * B ^ 1021 := by
    rw [show (1022 : Nat) = 1021 + 1 from rfl, h1022, Nat.add_assoc, ← Nat.mul_assoc, ← Nat.add_mul]
  rw [hgrp, Nat.add_mul_div_right _ _ hpos, Nat.div_eq_of_lt hL_lt, Nat.zero_add,
      Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hM_lt]

theorem kron1022_dot_extract (p : Nat) (hp : p ≤ 43) (a b : Fin 1022 → Nat)
    (ha : ∀ c, a c < p) (hb : ∀ c, b c < p) :
    let A := natListSum (fun c : Fin 1022 => a c * B1022 ^ c.val) (List.finRange 1022)
    let C := natListSum (fun d : Fin 1022 => b d * B1022 ^ (1021 - d.val)) (List.finRange 1022)
    (((A * C) >>> 21441) % B1022) = natListSum (fun c : Fin 1022 => a c * b c) (List.finRange 1022) := by
  intro A C
  have hshift_gen : ∀ (x e : Nat), x >>> (21 * e) = x / B1022 ^ e := fun x e => by
    rw [Nat.shiftRight_eq_div_pow, Nat.pow_mul]; rfl
  rw [hshift_gen (A * C) 1021]
  exact kron1022_dot_extract_gen p B1022 hp (by unfold B1022; omega) a b ha hb

/-- Fast direct-traversal check of one row `Rp` against all 1022 columns in `WTree : BTree 10` mod `p`. -/
def checkKronWTree1022 (p rp rowIdx : Nat) : (d : Nat) → BTree d → Nat → Bool
  | 0, .leaf wp, j =>
    if j < 1022 then decide ((((rp * wp) >>> 21441) % B1022) % p = if rowIdx = j then 1 else 0) else true
  | d + 1, .node l r, j =>
    checkKronWTree1022 p rp rowIdx d l j && checkKronWTree1022 p rp rowIdx d r (j + 2 ^ d)

theorem checkKronWTree1022_sound : ∀ (d : Nat) (t : BTree d) (p rp rowIdx off : Nat),
    checkKronWTree1022 p rp rowIdx d t off = true →
    ∀ k, k < 2 ^ d → off + k < 1022 →
      (((rp * t.get (BitVec.ofNat d k)) >>> 21441) % B1022) % p = if rowIdx = off + k then 1 else 0
  | 0, .leaf wp, p, rp, rowIdx, off, h, k, hk, hlt => by
    have hk0 : k = 0 := by omega
    subst hk0
    simp only [Nat.add_zero] at hlt ⊢
    simp only [checkKronWTree1022, hlt, ↓reduceIte] at h
    exact of_decide_eq_true h
  | d + 1, .node l r, p, rp, rowIdx, off, h, k, hk, hlt => by
    simp only [checkKronWTree1022, Bool.and_eq_true] at h
    by_cases hlow : k < 2 ^ d
    · have hl := bitvec_ofNat_succ_low hlow
      simp only [BTree.get, hl.1, hl.2, Bool.false_eq_true, ↓reduceIte]
      exact checkKronWTree1022_sound d l p rp rowIdx off h.1 k hlow hlt
    · have h2 : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ, Nat.mul_two]
      have hk' : k - 2 ^ d < 2 ^ d := by omega
      have heq_k : 2 ^ d + (k - 2 ^ d) = k := by omega
      have hh := bitvec_ofNat_succ_high hk'
      rw [heq_k] at hh
      simp only [BTree.get, hh.1, hh.2, ↓reduceIte]
      have hres := checkKronWTree1022_sound d r p rp rowIdx (off + 2 ^ d) h.2 (k - 2 ^ d) hk' (by omega)
      have heq_off : off + 2 ^ d + (k - 2 ^ d) = off + k := by omega
      rwa [heq_off] at hres

/-- Fast `32 × 32` nested dispatch for `Fin 1022` proofs. -/
theorem fin1022_by_32 (P : Fin 1022 → Prop)
    (h : ∀ (q r : Nat), q < 32 → r < 32 → 32 * q + r < 1022 → P (Fin.ofNat 1022 (32 * q + r))) :
    ∀ i : Fin 1022, P i := fun ⟨iv, hlt⟩ => by
  have hq : iv / 32 < 32 := by omega
  have hr : iv % 32 < 32 := Nat.mod_lt iv (by omega)
  have heq : 32 * (iv / 32) + iv % 32 = iv := Nat.div_add_mod iv 32
  have hlt' : 32 * (iv / 32) + iv % 32 < 1022 := by omega
  have hres := h (iv / 32) (iv % 32) hq hr hlt'
  have hfin : Fin.ofNat 1022 (32 * (iv / 32) + iv % 32) = ⟨iv, hlt⟩ := by
    apply Fin.ext; simp [Fin.ofNat, heq, Nat.mod_eq_of_lt hlt]
  exact hfin ▸ hres

/-- **ULTRA-FAST BASE-2^21 KRONECKER GMP LINEAR INDEPENDENCE THEOREM (`k = 1022`, `D = 1023`, `N = 10` HEC, any `2 ≤ p ≤ 43`):**
    Proves exact linear independence over `ℤ` (hence `ℚ` and `ℝ`) of 1,022 realized 11-party graphs! -/
theorem modp_kron1022_implies_linear_indep (p : Nat) (hp2 : 2 ≤ p) (hp43 : p ≤ 43)
    (R : Fin 1022 → Fin 1023 → Nat) (cols : Fin 1022 → Fin 1023)
    (Rp : Fin 1022 → Nat) (WTree : BTree 10)
    (h_W : ∀ j : Fin 1022, checkPackLtp_1022 p 10 (WTree.get (BitVec.ofNat 10 j.val)) 0 = true)
    (h_match : ∀ i : Fin 1022,
      checkPackPow2_B1022 10 (Rp i) 0 (fun c => if hc : c < 1022 then R i (cols ⟨c, hc⟩) % p else 0) = true)
    (h_inv : ∀ i : Fin 1022, checkKronWTree1022 p (Rp i) i.val 10 WTree 0 = true) :
    ∀ c : Fin 1022 → Int,
      (∀ d : Fin 1023, intListSum (fun i : Fin 1022 => c i * (R i d : Int)) (List.finRange 1022) = 0) →
      ∀ j : Fin 1022, c j = 0 := by
  let wdig : Fin 1022 → Fin 1022 → Nat := fun c j =>
    ((WTree.get (BitVec.ofNat 10 j.val) / B1022 ^ (1021 - c.val)) % B1022)
  apply mod_inv_implies_linear_indep (p : Int) (by omega) (fun i d => (R i d : Int)) cols (fun c j => (wdig c j : Int))
  intro i j
  have hcast_fin : ∀ (n m : Nat) (hnm : n = m) (g : Fin n → Nat),
      natListSum g (List.finRange n) = natListSum (fun k : Fin m => g ⟨k.val, hnm ▸ k.isLt⟩) (List.finRange m) := by
    intro n m hnm g; subst hnm; rfl
  have h1024eq : (2 : Nat) ^ 10 = 1022 + 2 := rfl
  have hRp_eq : Rp i = natListSum (fun c : Fin 1022 => (R i (cols c) % p) * B1022 ^ c.val) (List.finRange 1022) := by
    have h1024 := checkPackPow2_B1022_sound 10 (Rp i) 0 (fun c => if hc : c < 1022 then R i (cols ⟨c, hc⟩) % p else 0) (h_match i)
    rw [h1024, hcast_fin (2 ^ 10) (1022 + 2) h1024eq, finRange_add 1022 2, natListSum_append, natListSum_map, natListSum_map]
    have htail : natListSum (fun k : Fin 2 => (if hc : 0 + (1022 + k.val) < 1022 then R i (cols ⟨0 + (1022 + k.val), hc⟩) % p else 0) * B1022 ^ (1022 + k.val)) (List.finRange 2) = 0 := by
      apply natListSum_zero_fn; intro k _
      have hne : ¬ 1022 + k.val < 1022 := by omega
      simp only [Nat.zero_add, hne, ↓reduceDIte, Nat.zero_mul]
    rw [htail, Nat.add_zero]
    apply congrArg (fun fn => natListSum fn (List.finRange 1022))
    funext c; simp [c.isLt]
  have hWj_s := checkPackLtp_1022_sound p hp43 10 (WTree.get (BitVec.ofNat 10 j.val)) 0 (h_W j)
  have hWj_ltp : ∀ c : Fin 1022, wdig c j < p := by
    intro c
    have h := hWj_s.1 (1021 - c.val) (by omega)
    have hlt : 0 + (1021 - c.val) < 1022 := by omega
    simp only [hlt, ↓reduceIte] at h
    exact h
  have hWj_eq : WTree.get (BitVec.ofNat 10 j.val) =
      natListSum (fun d : Fin 1022 => wdig d j * B1022 ^ (1021 - d.val)) (List.finRange 1022) := by
    let wp := WTree.get (BitVec.ofNat 10 j.val)
    show wp = natListSum (fun d : Fin 1022 => wdig d j * B1022 ^ (1021 - d.val)) (List.finRange 1022)
    have h1024 : wp = natListSum (fun k : Fin (2 ^ 10) => ((wp / B1022 ^ k.val) % B1022) * B1022 ^ k.val) (List.finRange (2 ^ 10)) := hWj_s.2
    rw [h1024, hcast_fin (2 ^ 10) (1022 + 2) h1024eq, finRange_add 1022 2, natListSum_append, natListSum_map, natListSum_map]
    have htail : natListSum (fun k : Fin 2 => ((wp / B1022 ^ (1022 + k.val)) % B1022) * B1022 ^ (1022 + k.val)) (List.finRange 2) = 0 := by
      apply natListSum_zero_fn; intro k _
      have h := hWj_s.1 (1022 + k.val) (by omega)
      have hge : ¬ 0 + (1022 + k.val) < 1022 := by omega
      simp only [hge, ↓reduceIte] at h
      simp only [wp, h, Nat.zero_mul]
    rw [htail, Nat.add_zero]
    have hrev : ∀ (f : Fin 1022 → Nat),
        natListSum f (List.finRange 1022) =
        natListSum (fun d : Fin 1022 => f ⟨1021 - d.val, by omega⟩) (List.finRange 1022) := by
      intro f
      have hsub : ∀ (m : Nat) (hm : m ≤ 1022),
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
      exact hsub 1022 (Nat.le_refl 1022)
    exact hrev (fun k : Fin 1022 => ((wp / B1022 ^ k.val) % B1022) * B1022 ^ k.val)
  have hkron := kron1022_dot_extract p hp43 (fun c => R i (cols c) % p) (fun d => wdig d j)
    (fun c => Nat.mod_lt _ (by omega)) hWj_ltp
  rw [← hRp_eq, ← hWj_eq] at hkron
  have hchk := checkKronWTree1022_sound 10 WTree p (Rp i) i.val 0 (h_inv i) j.val (by omega) (by omega)
  simp only [Nat.zero_add] at hchk
  rw [hkron] at hchk
  have hmod_sum :
      natListSum (fun c : Fin 1022 => R i (cols c) * wdig c j) (List.finRange 1022) % p =
      natListSum (fun c : Fin 1022 => (R i (cols c) % p) * wdig c j) (List.finRange 1022) % p := by
    have hgen : ∀ (l : List (Fin 1022)),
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
    exact hgen (List.finRange 1022)
  have hsum_int :
      intListSum (fun c : Fin 1022 => (R i (cols c) : Int) * (wdig c j : Int)) (List.finRange 1022) =
      ((natListSum (fun c : Fin 1022 => R i (cols c) * wdig c j) (List.finRange 1022) : Nat) : Int) := by
    rw [← intListSum_ofNat]
    apply intListSum_congr; intro c _; exact (Int.natCast_mul _ _).symm
  rw [hsum_int]
  change ((natListSum (fun c : Fin 1022 => R i (cols c) * wdig c j) (List.finRange 1022) : Nat) : Int) % ((p : Nat) : Int) = _
  rw [← Int.natCast_emod, hmod_sum, hchk]
  by_cases h : i = j
  · subst h; simp
  · have hne : i.val ≠ j.val := fun hv => h (Fin.ext hv)
    simp [h, hne]

end HEC10WitnessGraphs

#print axioms HEC10WitnessGraphs.bell11_certified
#print axioms HEC10WitnessGraphs.star11_certified
#print axioms HEC10WitnessGraphs.doubleStar11_certified
#print axioms HEC10WitnessGraphs.realized10_permute
#print axioms HEC10WitnessGraphs.realized10_permute_pack_fn
#print axioms HEC10WitnessGraphs.realized10_permute_pack_u8_fn
#print axioms HEC10WitnessGraphs.facetVec1023_valid_all_finite_graphs_nat
#print axioms HEC10WitnessGraphs.facetVec1023_valid_all_finite_graphs_QNonneg
#print axioms HEC10WitnessGraphs.modp_kron1022_implies_linear_indep
#print axioms HEC10WitnessGraphs.baseRay10_realized
#print axioms HEC10WitnessGraphs.realized10_permute_pack
