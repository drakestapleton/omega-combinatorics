/-!
# Drop-In Sub-Megabyte Zero-CUDA OpenAI Inference & Fair H2H Benchmark Soundness

Formal verification of:
1. Pure decode throughput exact cross-multiplication algebra `(completion_tokens - 1) / decode_ms`
   (irreflexivity, asymmetry, transitivity, and monotonicity).
2. Sub-megabyte static ELF binary bound (`bin_bytes < 1048576`) and stack-size reduction factor.
3. Fail-closed H2H benchmark validity gate (`runs_ok >= 3`, `runs_failed = 0`, `xid_delta = 0`,
   `unique_4gram_ratio >= 80%`, `preview_nonempty = true`, `completion_tokens >= 2`, `decode_ms > 0`).
4. Six formal broken-model refutations (`neg_ctrl_*`) proving the gate rejects over-1-MiB binaries,
   degenerate/repetitive outputs, GPU XID faults, empty output previews, invalid decode timings,
   and failed benchmark runs.

Zero `sorry`, zero `native_decide`, zero warnings, standard core axioms only.
-/

namespace DropinServe

/-- One mebibyte in bytes (`2^20 = 1,048,576`). -/
def oneMiB : Nat := 1048576

/-- Strict sub-megabyte binary predicate. -/
def isSubMegabyte (binBytes : Nat) : Prop :=
  binBytes < oneMiB

/-- Decidable check for sub-megabyte binary size. -/
instance (binBytes : Nat) : Decidable (isSubMegabyte binBytes) :=
  inferInstanceAs (Decidable (binBytes < oneMiB))

/-- Measured H2H inference arm record in exact integer / rational units. -/
structure BenchmarkArm where
  binBytes         : Nat
  vramMiB          : Nat
  runsOk           : Nat
  runsFailed       : Nat
  xidDelta         : Nat
  unique4gramNum   : Nat
  unique4gramDen   : Nat
  completionTokens : Nat
  decodeMs         : Nat
  previewNonempty  : Bool
  deriving Repr, DecidableEq

/-- Coherence gate: `unique_4gram_ratio >= 80 / 100` with positive denominator. -/
def coherencePass (a : BenchmarkArm) : Prop :=
  a.unique4gramDen > 0 ∧ 100 * a.unique4gramNum ≥ 80 * a.unique4gramDen

/-- Fail-closed validity gate for any H2H benchmark arm. -/
def armValid (a : BenchmarkArm) : Prop :=
  a.runsOk ≥ 3 ∧
  a.runsFailed = 0 ∧
  a.xidDelta = 0 ∧
  coherencePass a ∧
  a.previewNonempty = true ∧
  a.completionTokens ≥ 2 ∧
  a.decodeMs > 0

/-- Exact integer cross-multiplied strict decode-speed dominance:
    `a` is strictly faster than `b` in pure decode tokens/ms iff
    `(a.completionTokens - 1) * b.decodeMs > (b.completionTokens - 1) * a.decodeMs`. -/
def fasterDecode (a b : BenchmarkArm) : Prop :=
  (a.completionTokens - 1) * b.decodeMs > (b.completionTokens - 1) * a.decodeMs

/-- Exact integer cross-multiplied weak decode-speed dominance (`>=`). -/
def atLeastAsFastDecode (a b : BenchmarkArm) : Prop :=
  (a.completionTokens - 1) * b.decodeMs ≥ (b.completionTokens - 1) * a.decodeMs

/-- Fair H2H protocol configuration shared across all compared arms. -/
structure FairProtocol where
  modelDigest   : Nat
  promptDigest  : Nat
  tempMilli     : Nat
  topK          : Nat
  maxTokens     : Nat
  warmupRuns    : Nat
  measuredRuns  : Nat
  cacheDisabled : Bool
  deriving Repr, DecidableEq

/-- Deterministic fair-H2H protocol predicate (`temperature=0`, `top_k=1`, `max_tokens=256`,
    `warmup=1`, `runs=3`, response cache off). -/
def fairProtocolValid (p : FairProtocol) : Prop :=
  p.tempMilli = 0 ∧
  p.topK = 1 ∧
  p.maxTokens = 256 ∧
  p.warmupRuns = 1 ∧
  p.measuredRuns = 3 ∧
  p.cacheDisabled = true

/-! ## Core Universal Theorems -/

/-- Theorem 1: Footprint reduction bound. If `binBytes < oneMiB` and a competitor stack
    occupies at least `k * oneMiB` bytes (`k >= 1`), the competitor is strictly more than
    `k` times larger than the sub-megabyte binary. -/
theorem submegabyte_footprint_ratio
    (binBytes competitorBytes k : Nat)
    (hSub : isSubMegabyte binBytes)
    (hk : k ≥ 1)
    (hComp : competitorBytes ≥ k * oneMiB) :
    competitorBytes > k * binBytes := by
  have h1 : k * binBytes < k * oneMiB := Nat.mul_lt_mul_of_pos_left hSub (Nat.lt_of_lt_of_le Nat.zero_lt_one hk)
  exact Nat.lt_of_lt_of_le h1 hComp

/-- Theorem 2: Exact decode-speed comparison is irreflexive. -/
theorem fasterDecode_irrefl (a : BenchmarkArm) : ¬ fasterDecode a a := by
  unfold fasterDecode
  exact Nat.lt_irrefl _

/-- Theorem 3: Exact decode-speed comparison is asymmetric. -/
theorem fasterDecode_asymm (a b : BenchmarkArm) (h : fasterDecode a b) :
    ¬ fasterDecode b a := by
  unfold fasterDecode at *
  exact Nat.not_lt_of_gt h

/-- Theorem 4: Exact decode-speed comparison is transitive on valid arms (positive `decodeMs`). -/
theorem fasterDecode_trans
    (a b c : BenchmarkArm)
    (_hb : b.decodeMs > 0)
    (hab : fasterDecode a b)
    (hbc : fasterDecode b c) :
    fasterDecode a c := by
  unfold fasterDecode at *
  have hcPos : c.decodeMs > 0 := by
    cases hc : c.decodeMs with
    | zero =>
      rw [hc, Nat.mul_zero] at hbc
      exact False.elim (Nat.not_lt_zero _ hbc)
    | succ n => exact Nat.succ_pos n
  have h1 : (a.completionTokens - 1) * b.decodeMs * c.decodeMs >
            (b.completionTokens - 1) * a.decodeMs * c.decodeMs :=
    Nat.mul_lt_mul_of_pos_right hab hcPos
  cases ha : a.decodeMs with
  | zero =>
    rw [Nat.mul_zero]
    have haPos : a.completionTokens - 1 > 0 := by
      rw [ha, Nat.mul_zero] at hab
      cases hTok : a.completionTokens - 1 with
      | zero =>
        rw [hTok, Nat.zero_mul] at hab
        exact False.elim (Nat.lt_irrefl 0 hab)
      | succ m => exact Nat.succ_pos m
    exact Nat.mul_pos haPos hcPos
  | succ na =>
    have haPos : na + 1 > 0 := Nat.succ_pos na
    rw [ha] at h1
    have h2 : (b.completionTokens - 1) * c.decodeMs * (na + 1) >
              (c.completionTokens - 1) * b.decodeMs * (na + 1) :=
      Nat.mul_lt_mul_of_pos_right hbc haPos
    have hEq1 : (b.completionTokens - 1) * (na + 1) * c.decodeMs =
                (b.completionTokens - 1) * c.decodeMs * (na + 1) := by
      rw [Nat.mul_assoc, Nat.mul_comm (na + 1) c.decodeMs, ← Nat.mul_assoc]
    have hEq2 : (a.completionTokens - 1) * b.decodeMs * c.decodeMs =
                ((a.completionTokens - 1) * c.decodeMs) * b.decodeMs := by
      rw [Nat.mul_assoc, Nat.mul_comm b.decodeMs c.decodeMs, ← Nat.mul_assoc]
    have hEq3 : (c.completionTokens - 1) * b.decodeMs * (na + 1) =
                ((c.completionTokens - 1) * (na + 1)) * b.decodeMs := by
      rw [Nat.mul_assoc, Nat.mul_comm b.decodeMs (na + 1), ← Nat.mul_assoc]
    have hChain : ((c.completionTokens - 1) * (na + 1)) * b.decodeMs <
                  ((a.completionTokens - 1) * c.decodeMs) * b.decodeMs := by
      rw [← hEq3, ← hEq2]
      rw [hEq1] at h1
      exact Nat.lt_trans h2 h1
    exact Nat.lt_of_mul_lt_mul_right hChain

/-- Theorem 5: Equal token counts reduce decode-speed comparison to strict latency ordering. -/
theorem fasterDecode_same_tokens
    (a b : BenchmarkArm)
    (hEq : a.completionTokens = b.completionTokens)
    (hTok : a.completionTokens ≥ 2)
    (hLat : a.decodeMs < b.decodeMs) :
    fasterDecode a b := by
  unfold fasterDecode
  rw [← hEq]
  have hPos : a.completionTokens - 1 > 0 := Nat.sub_pos_of_lt hTok
  exact Nat.mul_lt_mul_of_pos_left hLat hPos

/-- Theorem 6: Valid arms strictly exclude both XID faults and coherence collapse. -/
theorem armValid_excludes_xid_and_collapse (a : BenchmarkArm) (h : armValid a) :
    a.xidDelta = 0 ∧ 100 * a.unique4gramNum ≥ 80 * a.unique4gramDen ∧ a.completionTokens - 1 ≥ 1 := by
  rcases h with ⟨_, _, hXid, ⟨_, hCoh⟩, _, hTok, _⟩
  exact ⟨hXid, hCoh, Nat.le_sub_of_add_le hTok⟩

/-- Theorem 7: Concrete sub-megabyte certification for `q36-serve` (`966,256 B < 1,048,576 B`). -/
theorem q36_serve_is_submegabyte : isSubMegabyte 966256 := by
  unfold isSubMegabyte oneMiB
  decide

/-- Theorem 8: Concrete sub-megabyte certification for patched OpenAI-SDK `q36-serve`
    (any binary `<= 980,000 B` is strictly `< 1 MiB` and `> 1000x` smaller than a `1 GiB` stack). -/
theorem q36_serve_patched_submegabyte (binBytes : Nat) (h : binBytes ≤ 980000) :
    isSubMegabyte binBytes ∧ 1024 * oneMiB > 1024 * binBytes := by
  have hSub : isSubMegabyte binBytes := by
    unfold isSubMegabyte oneMiB
    exact Nat.lt_of_le_of_lt h (by decide)
  refine ⟨hSub, ?_⟩
  exact submegabyte_footprint_ratio binBytes (1024 * oneMiB) 1024 hSub (by decide) (Nat.le_refl _)

/-! ## Broken-Model Negative Controls (`neg_ctrl_*`) -/

/-- Baseline valid reference arm used to construct minimal single-defect counterexamples. -/
def validBaselineArm : BenchmarkArm := {
  binBytes         := 966256
  vramMiB          := 19968
  runsOk           := 3
  runsFailed       := 0
  xidDelta         := 0
  unique4gramNum   := 99
  unique4gramDen   := 100
  completionTokens := 256
  decodeMs         := 4021
  previewNonempty  := true
}

theorem validBaselineArm_passes : armValid validBaselineArm := by
  unfold armValid coherencePass validBaselineArm
  exact ⟨by decide, rfl, rfl, ⟨by decide, by decide⟩, rfl, by decide, by decide⟩

/-- Negative Control 1: Exact `1 MiB` (`1,048,576 B`) binary fails the strict sub-megabyte gate. -/
theorem neg_ctrl_submegabyte_exceeded : ¬ isSubMegabyte oneMiB := by
  unfold isSubMegabyte oneMiB
  exact Nat.lt_irrefl 1048576

/-- Negative Control 2: Degenerate/repetitive output (`unique_4gram_ratio = 20%`) fails `armValid`. -/
theorem neg_ctrl_coherence_collapse :
    ¬ armValid { validBaselineArm with unique4gramNum := 20, unique4gramDen := 100 } := by
  intro h
  rcases h with ⟨_, _, _, ⟨_, hCoh⟩, _, _, _⟩
  exact absurd hCoh (by decide)

/-- Negative Control 3: Non-zero GPU XID fault delta (`xidDelta = 1`) fails `armValid`. -/
theorem neg_ctrl_xid_fault :
    ¬ armValid { validBaselineArm with xidDelta := 1 } := by
  intro h
  rcases h with ⟨_, _, hXid, _, _, _, _⟩
  exact Nat.noConfusion hXid

/-- Negative Control 4: Empty/whitespace `output_preview` (`previewNonempty = false`) fails `armValid`. -/
theorem neg_ctrl_empty_preview :
    ¬ armValid { validBaselineArm with previewNonempty := false } := by
  intro h
  rcases h with ⟨_, _, _, _, hPrev, _, _⟩
  exact Bool.noConfusion hPrev

/-- Negative Control 5: Zero decode latency (`decodeMs = 0`) fails `armValid`. -/
theorem neg_ctrl_zero_decode_ms :
    ¬ armValid { validBaselineArm with decodeMs := 0 } := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, hMs⟩
  exact Nat.not_lt_zero 0 hMs

/-- Negative Control 6: Any failed benchmark run (`runsFailed = 1`) fails `armValid`. -/
theorem neg_ctrl_failed_run :
    ¬ armValid { validBaselineArm with runsFailed := 1 } := by
  intro h
  rcases h with ⟨_, hFail, _, _, _, _, _⟩
  exact Nat.noConfusion hFail

#print axioms submegabyte_footprint_ratio
#print axioms fasterDecode_trans
#print axioms armValid_excludes_xid_and_collapse
#print axioms q36_serve_is_submegabyte
#print axioms neg_ctrl_submegabyte_exceeded
#print axioms neg_ctrl_coherence_collapse
#print axioms neg_ctrl_xid_fault
#print axioms neg_ctrl_empty_preview
#print axioms neg_ctrl_zero_decode_ms
#print axioms neg_ctrl_failed_run

end DropinServe
