# Omega Inspector Static, Causal & Capsule Receipts — `yang_mills_su3_measure_gap`

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN`)
- `src/omsci_yang_mills_su3_measure_gap.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":40,"edges":63,"max_regs":12,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_yang_mills_su3_measure_gap_publish.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":16,"edges":23,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`

## 2. 672-Byte `OMSC01` Capsule Audit (`omega-inspector verify-capsule --json`)
- Capsule: `paper/yang_mills_su3_measure_gap.omp`
- 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos`, DGX Spark Grace `aarch64`, Raspberry Pi 5 `hub` `aarch64`):
  `e5c0047c54a8ea878a4839df5cc8505c35b4629cc4f674f7f0f730618a39634c`
- Verbatim `verify-capsule` JSON:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x9aa979f3286bd5b4","root_digest":"0x6e099ac9fc49d719"}`
- 1-bit tamper control (`omsci_yang_mills_su3_measure_gap_publish`): `rc=61`, `0` bytes emitted.
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `OVERFULL_HBOX=0`.

## 3. Lean 4.32.0 + Mathlib (8 Modules) & Standalone Lean 4.36.0 Companion Proof Metadata
```yaml
audit_metadata:
  lean_mathlib_modules:
    - proofs/su3_measure/FundamentalSU3.lean
    - proofs/su3_measure/SU3PlaquetteTransfer.lean
    - proofs/su3_measure/SU3PlaquettePositivity.lean
    - proofs/su3_measure/SU3PlaquetteHilbert.lean
    - proofs/su3_measure/SU3PlaquetteVacuum.lean
    - proofs/su3_measure/SU3HaarWeingarten.lean
    - proofs/su3_measure/SU3StrongCouplingClustering.lean
    - proofs/su3_measure/SU3LoopDensityAndGap.lean
  lean_standalone_companion: proofs/SU3MeasureGapCompanion.lean
  mathlib_commit: 81a5d257c8e410db227a6665ed08f64fea08e997
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (9/9 Mathlib Lean 4.32.0 broken-model controls + 2/2 standalone Lean 4.36.0 controls + 6/6 OMSC01 capsule guards rc=61..66 + 1-bit publisher tamper rc=61)
  broken_model_controls:
    - { name: "neg_ctrl_det_minus_one_not_su3", refuted: true }
    - { name: "neg_ctrl_central_u3_not_su3", refuted: true }
    - { name: "neg_ctrl_u3_not_simple", refuted: true }
    - { name: "neg_ctrl_nonunitary_trace_gt_one", refuted: true }
    - { name: "neg_ctrl_beta_zero_not_strictly_positive", refuted: true }
    - { name: "neg_ctrl_u3_violates_su3_trace_and_diam", refuted: true }
    - { name: "neg_ctrl_su3Row_ge_one_at_02", refuted: true }
    - { name: "neg_ctrl_degenerate_period_one_repeated_corners", refuted: true }
    - { name: "neg_ctrl_real_trace_alone_fails_su3_conjugacy", refuted: true }
    - { name: "neg_ctrl_su3Row_at_02_sq_gt_one", refuted: true }
    - { name: "neg_ctrl_real_trace_alone_fails_su3_center", refuted: true }
```
