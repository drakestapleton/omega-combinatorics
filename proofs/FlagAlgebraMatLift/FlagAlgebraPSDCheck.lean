import FlagAlgebraPSD
import FlagAlgebraFastEval

/-!
# Pure-Kernel `rfl` Block PSD Verifier (`FlagAlgebraPSDCheck`)

Connects `FlagAlgebraPSD` (`cholesky_sdd_psd`, `verifyChunkPack_sound`,
`kronDotChunks_eq_shifted_dot`) directly to fast `rfl`-decidable multi-chunk
Kronecker SDD checkers, producing:
  `∀ x : Nat → Int, 0 ≤ listSum (List.range N) (fun i => listSum (List.range N) (fun j => M i j * x i * x j))`
for any `N = nChunks * C` exact integer block (`N = 11, 64, 120, 272`).

Zero Mathlib, zero `sorry`, zero `native_decide`, standard core axioms only.
-/

namespace FlagAlgebra

def absDiffNat (a b : Nat) : Nat :=
  if a ≤ b then b - a else a - b

theorem absDiffNat_eq_natAbs (a b : Nat) :
    (absDiffNat a b : Int) = (Int.natAbs ((a : Int) - (b : Int)) : Int) := by
  unfold absDiffNat
  split <;> omega

/-- Decode packed entry `j` of row `M_chunks : List Nat` (chunks of `C` entries in base `MB`, offset `M_OFF`). -/
def decodeM (C MB M_OFF : Nat) (mRow : List Nat) (j : Nat) : Int :=
  (unpackDigit MB (mRow.getD (j / C) 0) (j % C) : Int) - (M_OFF : Int)

/-- Decode packed entry `k` of row `U_chunks : List Nat` (chunks of `C` entries in base `B`, offset `OFF`). -/
def decodeL (C B OFF : Nat) (uRow : List Nat) (k : Nat) : Int :=
  (unpackDigit B (uRow.getD (k / C) 0) (k % C) : Int) - (OFF : Int)

/-- Verify a single row `i` of `L` (`uRow`, `vRow`, `sRow`) has `nChunks` chunks of size `C`,
    all digits `< 2 * OFF`, `vRow` is the exact reversed packing of `uRow`, and `snToInt sRow = ∑_k L(i, k)`. -/
def checkRowPackUVS (C B OFF nChunks : Nat) (uRow vRow : List Nat) (sRow : Bool × Nat) : Bool :=
  (uRow.length == nChunks) && (vRow.length == nChunks) &&
  verifyRowChunks C B OFF uRow vRow 0 0 sRow

theorem verifyRowChunks_sound (C B OFF : Nat) (hC : 0 < C) (hB : 2 ≤ B) (hOFF : 2 * OFF ≤ B) :
    ∀ (us vs : List Nat) (totN sAcc : Nat) (s : Bool × Nat),
      verifyRowChunks C B OFF us vs totN sAcc s = true →
      us.length = vs.length ∧
      (∀ idx, idx < us.length →
        (∀ k, k < C → unpackDigit B (us.getD idx 0) k < 2 * OFF) ∧
        us.getD idx 0 = sumNat (List.range C) (fun k => unpackDigit B (us.getD idx 0) k * B ^ k) ∧
        vs.getD idx 0 = sumNat (List.range C) (fun k => unpackDigit B (us.getD idx 0) k * B ^ (C - 1 - k))) ∧
      snToInt s = (sAcc : Int) - (totN * OFF : Int) +
        listSum (List.range (us.length * C)) (fun k => decodeL C B OFF us k)
  | [], [], totN, sAcc, s, h => by
    simp only [verifyRowChunks, decide_eq_true_eq] at h
    refine ⟨rfl, fun idx hidx => by simp at hidx, ?_⟩
    simp [listSum, h]
  | u :: us, v :: vs, totN, sAcc, s, h => by
    simp only [verifyRowChunks] at h
    cases hpack : verifyChunkPack B (2 * OFF) C u v (B ^ (C - 1)) 0 0 with
    | none => rw [hpack] at h; cases h
    | some cs =>
      rw [hpack] at h
      have h1 := verifyChunkPack_sound B (2 * OFF) hB hOFF C u v (B ^ (C - 1)) 0 0 (fun _ => rfl) hpack
      rcases h1 with ⟨hdig, hu_eq, hv_eq, hcs_eq⟩
      simp only [Nat.zero_add] at hv_eq hcs_eq
      have ih := verifyRowChunks_sound C B OFF hC hB hOFF us vs (totN + C) (sAcc + cs) s h
      rcases ih with ⟨hlen, htail_c, hs_eq⟩
      refine ⟨by simp [hlen], ?_, ?_⟩
      · intro idx hidx
        cases idx with
        | zero =>
          simp only [List.getD_cons_zero]
          exact ⟨hdig, hu_eq, hv_eq⟩
        | succ idx' =>
          simp only [List.getD_cons_succ]
          exact htail_c idx' (by simp at hidx; omega)
      · -- Split range ((us.length + 1) * C) into head C + tail (us.length * C)
        have hlen_eq : (u :: us).length * C = C + us.length * C := by
          simp only [List.length_cons]; rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]
        have hls_split : ∀ (f : Nat → Int),
            listSum (List.range (C + us.length * C)) f =
            listSum (List.range C) f + listSum (List.range (us.length * C)) (fun k => f (C + k)) := by
          intro f; generalize us.length * C = m; induction m with
          | zero => simp [listSum]
          | succ m ihm =>
            have h1 : C + (m + 1) = (C + m) + 1 := by omega
            have happ : ∀ (l1 l2 : List Nat) (g : Nat → Int), listSum (l1 ++ l2) g = listSum l1 g + listSum l2 g := by
              intro l1 l2 g; induction l1 with
              | nil => simp [listSum]
              | cons x xs ih1 => simp only [List.cons_append, listSum]; rw [ih1]; omega
            rw [h1, List.range_succ, happ, ihm, List.range_succ, happ]
            simp [listSum]; omega
        rw [hlen_eq, hls_split]
        have hhead_s : listSum (List.range C) (fun k => decodeL C B OFF (u :: us) k) = (cs : Int) - (C * OFF : Int) := by
          have h1 : listSum (List.range C) (fun k => decodeL C B OFF (u :: us) k) =
              listSum (List.range C) (fun k => (unpackDigit B u k : Int) - (OFF : Int)) := by
            apply listSum_congr; intro k hk
            have hk' := List.mem_range.mp hk
            simp only [decodeL, Nat.div_eq_of_lt hk', Nat.mod_eq_of_lt hk', List.getD_cons_zero]
          rw [h1, listSum_sub, listSum_const, List.length_range]
          have hsumCast : ∀ (l : List Nat) (f : Nat → Nat),
              listSum l (fun k => (f k : Int)) = (sumNat l f : Int) := by
            intro l f; induction l with
            | nil => rfl
            | cons x xs ih1 => simp only [listSum, sumNat, Int.natCast_add]; rw [ih1]
          rw [hsumCast, ← hcs_eq]
        have htail_s : listSum (List.range (us.length * C)) (fun k => decodeL C B OFF (u :: us) (C + k)) =
            listSum (List.range (us.length * C)) (fun k => decodeL C B OFF us k) := by
          apply listSum_congr; intro k _
          simp only [decodeL, Nat.add_div_left _ hC, Nat.add_mod_left]
          rw [List.getD_cons_succ]
        rw [hhead_s, htail_s, hs_eq]
        rw [Int.natCast_add, Int.natCast_add, Int.add_mul]
        omega
  | [], _ :: _, _, _, _, h => by simp [verifyRowChunks] at h
  | _ :: _, [], _, _, _, h => by simp [verifyRowChunks] at h

/-- Evaluate one single SDD step on entry `(i, j)` given `m_val_off = M[i,j] + M_OFF`, `prod = kronDotChunks(u_i, v_j)`:
    returns `(isDiagNonneg, r_pos, r_neg)` where `r_pos - r_neg = KK * M[i,j] - dot(L_i, L_j)`! -/
def sddStepNat (KK OFF NOFF2 M_OFF : Nat) (si sj : Bool × Nat) (mvOff prod : Nat) : Nat × Nat :=
  let sm := mvOff < M_OFF
  let vm := if sm then M_OFF - mvOff else mvOff - M_OFF
  let o1 := OFF * si.2
  let o2 := OFF * sj.2
  let dp := prod + (if si.1 then o1 else 0) + (if sj.1 then o2 else 0)
  let dn := NOFF2 + (if si.1 then 0 else o1) + (if sj.1 then 0 else o2)
  let kkm := KK * vm
  let pos := if sm then dn else kkm + dn
  let neg := if sm then kkm + dp else dp
  (pos, neg)

theorem sddStepNat_eq (KK OFF NOFF2 M_OFF : Nat) (si sj : Bool × Nat) (mvOff prod : Nat)
    (dotVal : Int) (hdot : (prod : Int) = dotVal + (OFF : Int) * (snToInt si + snToInt sj) + (NOFF2 : Int)) :
    let (pos, neg) := sddStepNat KK OFF NOFF2 M_OFF si sj mvOff prod
    (pos : Int) - (neg : Int) = (KK : Int) * ((mvOff : Int) - (M_OFF : Int)) - dotVal := by
  simp only [sddStepNat, snToInt] at hdot ⊢
  have hd_eq : ((prod : Int) + ((if si.1 then OFF * si.2 else 0 : Nat) : Int) + ((if sj.1 then OFF * sj.2 else 0 : Nat) : Int)) -
      ((NOFF2 : Int) + ((if si.1 then 0 else OFF * si.2 : Nat) : Int) + ((if sj.1 then 0 else OFF * sj.2 : Nat) : Int)) = dotVal := by
    cases h1 : si.1 <;> cases h2 : sj.1 <;>
      simp only [h1, h2, Bool.false_eq_true, ↓reduceIte, Int.natCast_mul, Int.ofNat_zero,
                 Int.add_zero, Int.mul_add, Int.mul_neg] at hdot ⊢ <;> omega
  by_cases hsm : mvOff < M_OFF
  · simp only [hsm, ↓reduceIte, Int.natCast_add, Int.natCast_mul]
    have hsub : ((M_OFF - mvOff : Nat) : Int) = (M_OFF : Int) - (mvOff : Int) := by omega
    rw [hsub, Int.mul_sub, Int.mul_sub]
    omega
  · simp only [hsm, ↓reduceIte, Int.natCast_add, Int.natCast_mul]
    have hsub : ((mvOff - M_OFF : Nat) : Int) = (mvOff : Int) - (M_OFF : Int) := by omega
    rw [hsub, Int.mul_sub]
    omega

theorem listSum_range_shift (m : Nat) (f : Nat → Int) :
    listSum (List.range (m + 1)) f = f 0 + listSum (List.range m) (fun t => f (t + 1)) := by
  induction m with
  | zero => simp [List.range_succ, listSum]
  | succ m ihm =>
    have happ : ∀ (l1 l2 : List Nat) (g : Nat → Int), listSum (l1 ++ l2) g = listSum l1 g + listSum l2 g := by
      intro l1 l2 g; induction l1 with
      | nil => simp [listSum]
      | cons x xs ih1 => simp only [List.cons_append, listSum]; rw [ih1]; omega
    rw [List.range_succ, happ, ihm, List.range_succ, happ]
    simp [listSum]; omega

/-- Check ONE chunk of `C` columns (starting at column `j0`, packed in `mn`) of row `i`!
    Returns `some (diagVal, offSum, restV, restS)` on pass, `none` if diagonal `R[i,i] < 0`. -/
def checkRowSDDChunk (KK OFF NOFF2 B_CM1 B M_OFF MB : Nat)
    (ui : List Nat) (si : Bool × Nat) (i : Nat) :
    Nat → Nat → Nat → List (List Nat) → List (Bool × Nat) → Nat → Nat →
    Option (Nat × Nat × List (List Nat) × List (Bool × Nat))
  | 0, _, _, vs, ss, diagVal, offSum => some (diagVal, offSum, vs, ss)
  | rem + 1, j, mn, vj :: vjs, sj :: sjs, diagVal, offSum =>
    let mvOff := mn % MB
    let mnNext := mn / MB
    let prod := kronDotChunks B_CM1 B ui vj 0
    let (pos, neg) := sddStepNat KK OFF NOFF2 M_OFF si sj mvOff prod
    if j == i then
      if neg ≤ pos then
        checkRowSDDChunk KK OFF NOFF2 B_CM1 B M_OFF MB ui si i rem (j + 1) mnNext vjs sjs (pos - neg) offSum
      else none
    else
      checkRowSDDChunk KK OFF NOFF2 B_CM1 B M_OFF MB ui si i rem (j + 1) mnNext vjs sjs diagVal (offSum + absDiffNat pos neg)
  | _, _, _, _, _, _, _ => none

/-- Check ALL `nChunks` chunks of row `i` (`mRow : List Nat` of length `nChunks`, each packing `C` entries of `M[i,*]`)! -/
def checkRowSDDAll (C KK OFF NOFF2 B_CM1 B M_OFF MB : Nat)
    (ui : List Nat) (si : Bool × Nat) (i : Nat) :
    Nat → List Nat → List (List Nat) → List (Bool × Nat) → Nat → Nat → Bool
  | _, [], [], [], diagVal, offSum => offSum ≤ diagVal
  | j0, mn :: mns, vs, ss, diagVal, offSum =>
    match checkRowSDDChunk KK OFF NOFF2 B_CM1 B M_OFF MB ui si i C j0 mn vs ss diagVal offSum with
    | none => false
    | some (d1, o1, vs1, ss1) =>
      checkRowSDDAll C KK OFF NOFF2 B_CM1 B M_OFF MB ui si i (j0 + C) mns vs1 ss1 d1 o1
  | _, _, _, _, _, _ => false

theorem checkRowSDDChunk_sound (KK OFF NOFF2 B_CM1 B M_OFF MB : Nat) (hMB : 0 < MB)
    (ui : List Nat) (si : Bool × Nat) (i : Nat)
    (R : Nat → Int) :
    ∀ (rem j0 mn : Nat) (vs : List (List Nat)) (ss : List (Bool × Nat))
      (diagIn offIn diagOut offOut : Nat) (vsOut : List (List Nat)) (ssOut : List (Bool × Nat)),
      (∀ t, t < rem →
        let vj := vs.getD t []
        let sj := ss.getD t (false, 0)
        let (pos, neg) := sddStepNat KK OFF NOFF2 M_OFF si sj (unpackDigit MB mn t) (kronDotChunks B_CM1 B ui vj 0)
        (pos : Int) - (neg : Int) = R (j0 + t)) →
      checkRowSDDChunk KK OFF NOFF2 B_CM1 B M_OFF MB ui si i rem j0 mn vs ss diagIn offIn =
        some (diagOut, offOut, vsOut, ssOut) →
      vsOut = vs.drop rem ∧ ssOut = ss.drop rem ∧
      (offOut : Int) = (offIn : Int) +
        listSum (List.range rem) (fun t => if (j0 + t == i) then 0 else (Int.natAbs (R (j0 + t)) : Int)) ∧
      (if j0 ≤ i ∧ i < j0 + rem then (diagOut : Int) = R i else diagOut = diagIn)
  | 0, j0, _, vs, ss, diagIn, offIn, diagOut, offOut, vsOut, ssOut, _, h => by
    simp only [checkRowSDDChunk, Option.some.injEq, Prod.mk.injEq] at h
    rcases h with ⟨hd, ho, hv, hs⟩
    subst hd ho hv hs
    refine ⟨by simp, by simp, by simp [listSum], ?_⟩
    split
    · omega
    · rfl
  | rem + 1, j0, mn, [], _, _, _, _, _, _, _, _, h => by simp [checkRowSDDChunk] at h
  | rem + 1, j0, mn, _ :: _, [], _, _, _, _, _, _, _, h => by simp [checkRowSDDChunk] at h
  | rem + 1, j0, mn, vj :: vjs, sj :: sjs, diagIn, offIn, diagOut, offOut, vsOut, ssOut, hR, h => by
    simp only [checkRowSDDChunk] at h
    have hR0 := hR 0 (by omega)
    simp only [List.getD_cons_zero, Nat.add_zero, unpackDigit, Nat.pow_zero, Nat.div_one] at hR0
    have hR_tail : ∀ t, t < rem →
        let vjt := vjs.getD t []
        let sjt := sjs.getD t (false, 0)
        let (pos, neg) := sddStepNat KK OFF NOFF2 M_OFF si sjt (unpackDigit MB (mn / MB) t) (kronDotChunks B_CM1 B ui vjt 0)
        (pos : Int) - (neg : Int) = R (j0 + 1 + t) := by
      intro t ht
      have hr := hR (t + 1) (by omega)
      simp only [List.getD_cons_succ] at hr
      have hdig : unpackDigit MB (mn / MB) t = unpackDigit MB mn (t + 1) := by
        simp only [unpackDigit, Nat.div_div_eq_div_mul, Nat.pow_succ, Nat.mul_comm MB (MB ^ t)]
      have hidx : j0 + 1 + t = j0 + (t + 1) := by omega
      rw [hdig, hidx]; exact hr
    split at h
    · -- j0 == i
      rename_i hji
      have hji_eq : j0 = i := by simpa using hji
      split at h
      · rename_i hle
        have ih := checkRowSDDChunk_sound KK OFF NOFF2 B_CM1 B M_OFF MB hMB ui si i R rem (j0 + 1) (mn / MB)
          vjs sjs ((sddStepNat KK OFF NOFF2 M_OFF si sj (mn % MB) (kronDotChunks B_CM1 B ui vj 0)).1 -
                   (sddStepNat KK OFF NOFF2 M_OFF si sj (mn % MB) (kronDotChunks B_CM1 B ui vj 0)).2)
          offIn diagOut offOut vsOut ssOut hR_tail h
        rcases ih with ⟨hv, hs, hoff, hdiag⟩
        have hnot_in : ¬(j0 + 1 ≤ i ∧ i < j0 + 1 + rem) := by omega
        split at hdiag
        · exact absurd ‹_› hnot_in
        · refine ⟨by simpa using hv, by simpa using hs, ?_, ?_⟩
          · rw [listSum_range_shift, Nat.add_zero]
            simp only [hji, ↓reduceIte, Int.zero_add]
            rw [hoff]
            congr 1
            apply listSum_congr; intro t _
            have heq : j0 + 1 + t = j0 + (t + 1) := by omega
            rw [heq]
          · split
            · rw [hdiag, ← hji_eq, ← hR0]
              omega
            · omega
      · cases h
    · -- j0 != i
      rename_i hne
      have hne_eq : j0 ≠ i := by intro heq; subst heq; simp at hne
      have ih := checkRowSDDChunk_sound KK OFF NOFF2 B_CM1 B M_OFF MB hMB ui si i R rem (j0 + 1) (mn / MB)
        vjs sjs diagIn
        (offIn + absDiffNat (sddStepNat KK OFF NOFF2 M_OFF si sj (mn % MB) (kronDotChunks B_CM1 B ui vj 0)).1
                            (sddStepNat KK OFF NOFF2 M_OFF si sj (mn % MB) (kronDotChunks B_CM1 B ui vj 0)).2)
        diagOut offOut vsOut ssOut hR_tail h
      rcases ih with ⟨hv, hs, hoff, hdiag⟩
      refine ⟨by simpa using hv, by simpa using hs, ?_, ?_⟩
      · rw [listSum_range_shift, Nat.add_zero]
        have hbf : (j0 == i) = false := beq_false_of_ne hne_eq
        simp only [hbf, Bool.false_eq_true, ↓reduceIte]
        rw [hoff, Int.natCast_add, absDiffNat_eq_natAbs, hR0]
        have hcong : listSum (List.range rem) (fun t => if (j0 + 1 + t == i) = true then 0 else (Int.natAbs (R (j0 + 1 + t)) : Int)) =
            listSum (List.range rem) (fun t => if (j0 + (t + 1) == i) = true then 0 else (Int.natAbs (R (j0 + (t + 1))) : Int)) := by
          apply listSum_congr; intro t _
          have heq : j0 + 1 + t = j0 + (t + 1) := by omega
          rw [heq]
        rw [hcong]; omega
      · split <;> split at hdiag
        · exact hdiag
        · omega
        · omega
        · exact hdiag

theorem checkRowSDDAll_sound (C KK OFF NOFF2 B_CM1 B M_OFF MB : Nat) (hC : 0 < C) (hMB : 0 < MB)
    (ui : List Nat) (si : Bool × Nat) (i : Nat) (R : Nat → Int) :
    ∀ (j0 : Nat) (mns : List Nat) (vs : List (List Nat)) (ss : List (Bool × Nat)) (diagIn offIn : Nat),
      vs.length = mns.length * C →
      ss.length = mns.length * C →
      (∀ t, t < mns.length * C →
        let vj := vs.getD t []
        let sj := ss.getD t (false, 0)
        let (pos, neg) := sddStepNat KK OFF NOFF2 M_OFF si sj
          (unpackDigit MB (mns.getD (t / C) 0) (t % C)) (kronDotChunks B_CM1 B ui vj 0)
        (pos : Int) - (neg : Int) = R (j0 + t)) →
      checkRowSDDAll C KK OFF NOFF2 B_CM1 B M_OFF MB ui si i j0 mns vs ss diagIn offIn = true →
      (offIn : Int) + listSum (List.range (mns.length * C))
        (fun t => if (j0 + t == i) then 0 else (Int.natAbs (R (j0 + t)) : Int)) ≤
      (if j0 ≤ i ∧ i < j0 + mns.length * C then R i else (diagIn : Int))
  | j0, [], vs, ss, diagIn, offIn, hvl, hsl, _, h => by
    have hv0 : vs = [] := List.eq_nil_of_length_eq_zero (by simpa using hvl)
    have hs0 : ss = [] := List.eq_nil_of_length_eq_zero (by simpa using hsl)
    subst hv0 hs0
    simp only [checkRowSDDAll, decide_eq_true_eq] at h
    have hnot : ¬(j0 ≤ i ∧ i < j0 + 0) := by omega
    simp only [List.length_nil, Nat.zero_mul, listSum, List.range_zero, Int.add_zero, hnot, ↓reduceIte]
    exact Int.ofNat_le.mpr h
  | j0, mn :: mns, vs, ss, diagIn, offIn, hvl, hsl, hR, h => by
    simp only [checkRowSDDAll] at h
    cases hch : checkRowSDDChunk KK OFF NOFF2 B_CM1 B M_OFF MB ui si i C j0 mn vs ss diagIn offIn with
    | none => rw [hch] at h; cases h
    | some res =>
      rcases res with ⟨d1, o1, vs1, ss1⟩
      rw [hch] at h
      have hR_head : ∀ t, t < C →
          let vj := vs.getD t []
          let sj := ss.getD t (false, 0)
          let (pos, neg) := sddStepNat KK OFF NOFF2 M_OFF si sj
            (unpackDigit MB mn t) (kronDotChunks B_CM1 B ui vj 0)
          (pos : Int) - (neg : Int) = R (j0 + t) := by
        intro t ht
        have hr := hR t (by simp only [List.length_cons, Nat.add_mul, Nat.one_mul]; omega)
        rw [Nat.div_eq_of_lt ht, Nat.mod_eq_of_lt ht, List.getD_cons_zero] at hr
        exact hr
      have hc := checkRowSDDChunk_sound KK OFF NOFF2 B_CM1 B M_OFF MB hMB ui si i R C j0 mn vs ss
        diagIn offIn d1 o1 vs1 ss1 hR_head hch
      rcases hc with ⟨hvs1, hss1, ho1, hd1⟩
      have hvl1 : vs1.length = mns.length * C := by
        rw [hvs1, List.length_drop, hvl]; simp only [List.length_cons, Nat.add_mul, Nat.one_mul]; omega
      have hsl1 : ss1.length = mns.length * C := by
        rw [hss1, List.length_drop, hsl]; simp only [List.length_cons, Nat.add_mul, Nat.one_mul]; omega
      have hR_tail : ∀ t, t < mns.length * C →
          let vj := vs1.getD t []
          let sj := ss1.getD t (false, 0)
          let (pos, neg) := sddStepNat KK OFF NOFF2 M_OFF si sj
            (unpackDigit MB (mns.getD (t / C) 0) (t % C)) (kronDotChunks B_CM1 B ui vj 0)
          (pos : Int) - (neg : Int) = R (j0 + C + t) := by
        intro t ht
        have hr := hR (C + t) (by simp only [List.length_cons, Nat.add_mul, Nat.one_mul]; omega)
        have hdiv : (C + t) / C = t / C + 1 := by rw [Nat.add_div_left _ hC, Nat.add_comm]
        have hmod : (C + t) % C = t % C := Nat.add_mod_left ..
        rw [hdiv, hmod, List.getD_cons_succ] at hr
        have hvget : vs1.getD t [] = vs.getD (C + t) [] := by
          rw [hvs1]; simp [List.getD, List.getElem?_drop]
        have hsget : ss1.getD t (false, 0) = ss.getD (C + t) (false, 0) := by
          rw [hss1]; simp [List.getD, List.getElem?_drop]
        have hj : j0 + (C + t) = j0 + C + t := by omega
        rw [hvget, hsget, ← hj]; exact hr
      have ih := checkRowSDDAll_sound C KK OFF NOFF2 B_CM1 B M_OFF MB hC hMB ui si i R
        (j0 + C) mns vs1 ss1 d1 o1 hvl1 hsl1 hR_tail h
      -- Split listSum over ((mns.length + 1) * C) = C + mns.length * C
      have hlen_eq : (mn :: mns).length * C = C + mns.length * C := by
        simp only [List.length_cons]; rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]
      have hls_split : ∀ (f : Nat → Int),
          listSum (List.range (C + mns.length * C)) f =
          listSum (List.range C) f + listSum (List.range (mns.length * C)) (fun t => f (C + t)) := by
        intro f; generalize mns.length * C = m; induction m with
        | zero => simp [listSum]
        | succ m ihm =>
          have h1 : C + (m + 1) = (C + m) + 1 := by omega
          have happ : ∀ (l1 l2 : List Nat) (g : Nat → Int), listSum (l1 ++ l2) g = listSum l1 g + listSum l2 g := by
            intro l1 l2 g; induction l1 with
            | nil => simp [listSum]
            | cons x xs ih1 => simp only [List.cons_append, listSum]; rw [ih1]; omega
          rw [h1, List.range_succ, happ, ihm, List.range_succ, happ]
          simp [listSum]; omega
      rw [hlen_eq, hls_split]
      have hcong_t : listSum (List.range (mns.length * C))
            (fun t => if (j0 + (C + t) == i) = true then 0 else (Int.natAbs (R (j0 + (C + t))) : Int)) =
          listSum (List.range (mns.length * C))
            (fun t => if (j0 + C + t == i) = true then 0 else (Int.natAbs (R (j0 + C + t)) : Int)) := by
        apply listSum_congr; intro t _
        have : j0 + (C + t) = j0 + C + t := by omega
        rw [this]
      rw [hcong_t]
      rw [ho1] at ih
      split at hd1 <;> split at ih <;> split
      · omega
      · omega
      · rw [hd1] at ih; omega
      · omega
      · omega
      · omega
      · omega
      · rw [hd1] at ih; omega

/-- Master Kronecker-Cholesky-SDD PSD Certification Theorem!
    Given packed matrices `M_all`, `U_all`, `V_all`, `S_all` for an `N × N` block (`N = nChunks * C`):
    if (1) every row's `(U, V, S)` passes `checkRowPackUVS`,
       (2) `M` is symmetric, and
       (3) every row `i < N` passes `checkRowSDDAll` (which can be proved in parallel chunks by `rfl`!),
    then `M` is unconditionally positive semidefinite over `Int`! -/
theorem kron_block_psd
    (C nChunks B OFF M_OFF MB K : Nat)
    (hC : 0 < C) (hK : 0 < K) (hB : 2 ≤ B) (hMB : 0 < MB)
    (hOFF : 2 * OFF ≤ B) (hCB : C * ((2 * OFF) * (2 * OFF)) < B)
    (M_all U_all V_all : List (List Nat)) (S_all : List (Bool × Nat))
    (_hLenM : M_all.length = nChunks * C)
    (_hLenU : U_all.length = nChunks * C)
    (hLenV : V_all.length = nChunks * C)
    (hLenS : S_all.length = nChunks * C)
    (hRowLenM : ∀ i, i < nChunks * C → (M_all.getD i []).length = nChunks)
    (hPack : ∀ i, i < nChunks * C →
      checkRowPackUVS C B OFF nChunks (U_all.getD i []) (V_all.getD i []) (S_all.getD i (false, 0)) = true)
    (hSymM : ∀ i, i < nChunks * C → ∀ j, j < nChunks * C →
      decodeM C MB M_OFF (M_all.getD i []) j = decodeM C MB M_OFF (M_all.getD j []) i)
    (hSDD : ∀ i, i < nChunks * C →
      checkRowSDDAll C (K * K) OFF ((nChunks * C) * OFF * OFF) (B ^ (C - 1)) B M_OFF MB
        (U_all.getD i []) (S_all.getD i (false, 0)) i 0 (M_all.getD i []) V_all S_all 0 0 = true)
    (x : Nat → Int) :
    0 ≤ listSum (List.range (nChunks * C)) (fun i =>
      listSum (List.range (nChunks * C)) (fun j =>
        decodeM C MB M_OFF (M_all.getD i []) j * x i * x j)) := by
  let N := nChunks * C
  let M : Nat → Nat → Int := fun i j => decodeM C MB M_OFF (M_all.getD i []) j
  let L : Nat → Nat → Int := fun i k => decodeL C B OFF (U_all.getD i []) k
  -- Unpack hPack for every row i < N
  have hUnpack : ∀ i, i < N →
      (U_all.getD i []).length = nChunks ∧ (V_all.getD i []).length = nChunks ∧
      (∀ idx, idx < nChunks →
        (∀ k, k < C → unpackDigit B ((U_all.getD i []).getD idx 0) k < 2 * OFF) ∧
        (U_all.getD i []).getD idx 0 =
          sumNat (List.range C) (fun k => unpackDigit B ((U_all.getD i []).getD idx 0) k * B ^ k) ∧
        (V_all.getD i []).getD idx 0 =
          sumNat (List.range C) (fun k => unpackDigit B ((U_all.getD i []).getD idx 0) k * B ^ (C - 1 - k))) ∧
      snToInt (S_all.getD i (false, 0)) = listSum (List.range N) (fun k => L i k) := by
    intro i hi
    have hp := hPack i hi
    simp only [checkRowPackUVS, Bool.and_eq_true_iff] at hp
    have hu_len : (U_all.getD i []).length = nChunks := by simpa using hp.1.1
    have hv_len : (V_all.getD i []).length = nChunks := by simpa using hp.1.2
    have hv := verifyRowChunks_sound C B OFF hC hB hOFF (U_all.getD i []) (V_all.getD i []) 0 0
      (S_all.getD i (false, 0)) hp.2
    rcases hv with ⟨_, hch, hs⟩
    rw [hu_len] at hch hs
    have hs' : snToInt (S_all.getD i (false, 0)) = listSum (List.range N) (fun k => L i k) := by
      simpa only [Int.ofNat_zero, Int.zero_mul, Int.sub_zero, Int.zero_add] using hs
    exact ⟨hu_len, hv_len, hch, hs'⟩
  -- For any i, j < N, kronDotChunks(U_i, V_j) matches L_i · L_j + OFF*(S_i + S_j) + N*OFF^2!
  have hDot : ∀ i, i < N → ∀ j, j < N →
      (kronDotChunks (B ^ (C - 1)) B (U_all.getD i []) (V_all.getD j []) 0 : Int) =
      listSum (List.range N) (fun k => L i k * L j k) +
      (OFF : Int) * (snToInt (S_all.getD i (false, 0)) + snToInt (S_all.getD j (false, 0))) +
      ((N * OFF * OFF : Nat) : Int) := by
    intro i hi j hj
    rcases hUnpack i hi with ⟨hui, _, hchi, hsi⟩
    rcases hUnpack j hj with ⟨_, hvj, hchj, hsj⟩
    have hkd := kronDotChunks_eq_shifted_dot C B OFF hC hB hOFF hCB
      (U_all.getD i []) (V_all.getD j []) (by rw [hui, hvj]) (fun idx hidx => by
        rw [hui] at hidx
        rcases hchi idx hidx with ⟨hai, hu_e, _⟩
        rcases hchj idx hidx with ⟨hbj, _, hv_e⟩
        exact ⟨fun k => unpackDigit B ((U_all.getD i []).getD idx 0) k,
               fun k => unpackDigit B ((U_all.getD j []).getD idx 0) k,
               hai, hbj, hu_e, hv_e⟩)
    rw [hui] at hkd
    -- Relate unpackDigit on V_j (C - 1 - k % C) to unpackDigit on U_j (k % C)!
    have hVj_eq : ∀ k, k < N →
        unpackDigit B ((V_all.getD j []).getD (k / C) 0) (C - 1 - k % C) =
        unpackDigit B ((U_all.getD j []).getD (k / C) 0) (k % C) := by
      intro k hk
      have hdiv : k / C < nChunks := Nat.div_lt_of_lt_mul (by rw [Nat.mul_comm]; exact hk)
      have hmod : k % C < C := Nat.mod_lt k hC
      rcases hchj (k / C) hdiv with ⟨hdj, _, hv_e⟩
      -- Same reversed-unpack fact: unpackDigit B (sumNat (range C) (f t * B^(C-1-t))) (C-1-r) = f r
      -- We already know from verifyChunkPack_sound that V_j has reversed digits of U_j; reuse kronecker trick!
      rw [hv_e]
      -- Direct reverse-digit extraction:
      let f := fun t => unpackDigit B ((U_all.getD j []).getD (k / C) 0) t
      have hfB : ∀ t, t < C → f t < B := fun t ht => Nat.lt_of_lt_of_le (hdj t ht) hOFF
      have hrev_sum : sumNat (List.range C) (fun t => f t * B ^ (C - 1 - t)) =
          sumNat (List.range C) (fun s => f (C - 1 - s) * B ^ s) := by
        have haux : ∀ (m : Nat) (g : Nat → Nat),
            sumNat (List.range m) g = sumNat (List.range m) (fun s => g (m - 1 - s)) := by
          intro m g; induction m with
          | zero => simp [sumNat]
          | succ m ih =>
            rw [sumNat_range_succ, sumNat_range_shift]
            have h0 : m + 1 - 1 - 0 = m := by omega
            rw [h0, Nat.add_comm]; congr 1; rw [ih]
            apply sumNat_congr_mem; intro s hs
            have hs' := List.mem_range.mp hs
            have : m - 1 - s = m + 1 - 1 - (s + 1) := by omega
            rw [this]
        rw [haux C (fun t => f t * B ^ (C - 1 - t))]
        apply sumNat_congr_mem; intro s hs
        have hs' := List.mem_range.mp hs
        have h1 : C - 1 - (C - 1 - s) = s := by omega
        rw [h1]
      rw [hrev_sum]
      let r := C - 1 - k % C
      have hr : r < C := by omega
      -- Extract r-th digit from sumNat (range C) (g s * B^s)
      let g := fun s => f (C - 1 - s)
      have hgB : ∀ s, s < C → g s < B := fun s hs => hfB (C - 1 - s) (by omega)
      have hsplit : sumNat (List.range C) (fun s => g s * B ^ s) =
          sumNat (List.range r) (fun s => g s * B ^ s) + g r * B ^ r +
          sumNat (List.range (C - 1 - r)) (fun s => g (r + 1 + s) * B ^ s) * B ^ (r + 1) := by
        have hrange_app : ∀ (a b : Nat) (q : Nat → Nat),
            sumNat (List.range (a + b)) q = sumNat (List.range a) q + sumNat (List.range b) (fun t => q (a + t)) := by
          intro a b q; induction b with
          | zero => simp [sumNat]
          | succ b ihb => rw [← Nat.add_assoc, sumNat_range_succ, ihb, sumNat_range_succ]; omega
        have hCeq : C = (r + 1) + (C - 1 - r) := by omega
        have hlhs : sumNat (List.range C) (fun s => g s * B ^ s) =
            sumNat (List.range r) (fun s => g s * B ^ s) + g r * B ^ r +
            sumNat (List.range (C - 1 - r)) (fun s => g (r + 1 + s) * B ^ (r + 1 + s)) := by
          calc sumNat (List.range C) (fun s => g s * B ^ s)
              = sumNat (List.range ((r + 1) + (C - 1 - r))) (fun s => g s * B ^ s) := by rw [← hCeq]
            _ = sumNat (List.range (r + 1)) (fun s => g s * B ^ s) +
                sumNat (List.range (C - 1 - r)) (fun s => g (r + 1 + s) * B ^ (r + 1 + s)) :=
                hrange_app (r + 1) (C - 1 - r) (fun s => g s * B ^ s)
            _ = sumNat (List.range r) (fun s => g s * B ^ s) + g r * B ^ r +
                sumNat (List.range (C - 1 - r)) (fun s => g (r + 1 + s) * B ^ (r + 1 + s)) := by
                rw [sumNat_range_succ]
        rw [hlhs]; congr 1; rw [sumNat_mul_right]
        apply sumNat_congr_mem; intro s _
        rw [Nat.mul_assoc, ← Nat.pow_add, Nat.add_comm s (r + 1)]
      have hlow_lt : sumNat (List.range r) (fun s => g s * B ^ s) < B ^ r := by
        have hle := sumNat_le (List.range r) (fun s => g s * B ^ s) (fun s => (B - 1) * B ^ s) (fun s hs =>
          Nat.mul_le_mul_right (B ^ s) (by have := hgB s (by have := List.mem_range.mp hs; omega); omega))
        exact Nat.lt_of_le_of_lt hle (sumNat_geom_lt B hB r)
      simp only [unpackDigit]
      rw [hsplit, Nat.pow_succ B r]
      have hBpos : 0 < B ^ r := Nat.pow_pos (by omega)
      have hrearr : sumNat (List.range r) (fun s => g s * B ^ s) + g r * B ^ r +
          sumNat (List.range (C - 1 - r)) (fun s => g (r + 1 + s) * B ^ s) * (B ^ r * B) =
          sumNat (List.range r) (fun s => g s * B ^ s) +
          (g r + sumNat (List.range (C - 1 - r)) (fun s => g (r + 1 + s) * B ^ s) * B) * B ^ r := by
        rw [Nat.add_mul, Nat.mul_comm (B ^ r) B, ← Nat.mul_assoc, Nat.add_assoc]
      rw [hrearr, Nat.add_mul_div_right _ _ hBpos, Nat.div_eq_of_lt hlow_lt, Nat.zero_add,
          Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (hgB r hr)]
      change f (C - 1 - (C - 1 - k % C)) = f (k % C)
      have : C - 1 - (C - 1 - k % C) = k % C := by omega
      rw [this]
    -- Substitute hVj_eq, hsi, hsj into hkd!
    rw [hkd, hsi, hsj]
    have hdot_eq : listSum (List.range N) (fun k =>
          ((unpackDigit B ((U_all.getD i []).getD (k / C) 0) (k % C) : Int) - (OFF : Int)) *
          ((unpackDigit B ((V_all.getD j []).getD (k / C) 0) (C - 1 - k % C) : Int) - (OFF : Int))) =
        listSum (List.range N) (fun k => L i k * L j k) := by
      apply listSum_congr; intro k hk
      rw [hVj_eq k (List.mem_range.mp hk)]; rfl
    have hsj_eq : listSum (List.range N) (fun k =>
          (unpackDigit B ((V_all.getD j []).getD (k / C) 0) (C - 1 - k % C) : Int) - (OFF : Int)) =
        listSum (List.range N) (fun k => L j k) := by
      apply listSum_congr; intro k hk
      rw [hVj_eq k (List.mem_range.mp hk)]; rfl
    have hmul_c : ((N * OFF * OFF : Nat) : Int) = (N : Int) * ((OFF : Int) * (OFF : Int)) := by
      rw [Nat.mul_assoc, Int.natCast_mul, Int.natCast_mul, Int.natCast_mul]
    rw [hdot_eq, hsj_eq, hmul_c]
    rfl
  -- Now apply cholesky_sdd_psd!
  apply cholesky_sdd_psd N (K : Int) (by omega) M L hSymM
  intro i hi
  let Ri : Nat → Int := fun j => (K : Int) * (K : Int) * M i j - listSum (List.range N) (fun k => L i k * L j k)
  have hrow := checkRowSDDAll_sound C (K * K) OFF (N * OFF * OFF) (B ^ (C - 1)) B M_OFF MB hC hMB
    (U_all.getD i []) (S_all.getD i (false, 0)) i Ri 0 (M_all.getD i []) V_all S_all 0 0
    (by rw [hLenV, hRowLenM i hi]) (by rw [hLenS, hRowLenM i hi])
    (fun j hj => by
      rw [hRowLenM i hi] at hj
      have hst := sddStepNat_eq (K * K) OFF (N * OFF * OFF) M_OFF
        (S_all.getD i (false, 0)) (S_all.getD j (false, 0))
        (unpackDigit MB ((M_all.getD i []).getD (j / C) 0) (j % C))
        (kronDotChunks (B ^ (C - 1)) B (U_all.getD i []) (V_all.getD j []) 0)
        (listSum (List.range N) (fun k => L i k * L j k))
        (hDot i hi j hj)
      simpa only [Nat.zero_add, Ri, M, decodeM, Int.natCast_mul] using hst)
    (hSDD i hi)
  rw [hRowLenM i hi] at hrow
  have hin : i < nChunks * C := hi
  simp only [Nat.zero_add, Int.ofNat_zero, Int.zero_add, Nat.zero_le, true_and, hin, ↓reduceIte] at hrow
  exact hrow

#print axioms checkRowSDDAll_sound
#print axioms kron_block_psd

end FlagAlgebra
