# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_widened_temporal_gap_0300` (Wave 16 / M2A)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only formal verification).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_widened_temporal_gap_0300.om` (`231c6ff0ffa196a8c50c8ce9ae8f84c17ebee441fc88b7f1143b55f24b47ed50`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=24`, `edges=39`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_widened_temporal_gap_0300_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_widened_temporal_gap_0300.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `8520581e49c38792c69fe4234f48342e8ca7ad0f0041b242adf2e15210974ea4`
  - `omh08_x0 = 0xeba0e96e2c0047af`, `root_digest = 0x9496459faede8585`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_widened_temporal_gap_0300.om` `.out`: `4e6d43f52d12b582d982a2c1c972fa4462b70156f43c62f1e7b29c4f3326ae24` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Logs (`33/33` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 9/9 PASS`, `negative_controls: 9`, proving non-vacuity and sharpness): `neg_ctrl_su3RowWidened_gt_one_at_031`, `neg_ctrl_wave15_deg14_fails_at_030`, `neg_ctrl_u3_breaks_re_trace_floor_and_ip27`, `neg_ctrl_01_wave15_deg14_fails_at_0300`, `neg_ctrl_02_widened_row_fails_at_0310`, `neg_ctrl_03_dropping_z3_breaks_0300_cert`, `neg_ctrl_04_u3_minus_identity_breaks_su3_floor`, `neg_ctrl_05_unfixed_deg18_explodes_at_0300`, and `neg_ctrl_06_overclaimed_canyon_bounds_fail`.

### 3.1 Spark Mathlib Lean `4.32.0` (`proofs/su3_widened_temporal_gap/SU3WidenedTemporalGap.lean`, SHA-256 `cade030648b444b5ca0c13488a04b3cbeaac8e585dcf57758ab965b2cc700881`, `4,295` lines, `yang` commit `44e6276d7b8643508f6d277a5267d051c722f178`, `8,678/8,678` `lake build` jobs, `21/21` = `18` pos + `3` `neg_ctrl_*`, `0` errors, `0` warnings)

```text
'YangMills.SU3WidenedGap.exp_ge_cubic_all' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.exp_le_quad_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.abs_exp_sub_quad_le_c3High' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.exp_le_quart_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.z3_pointwise_quad_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_z3_haar_exp_quad_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.adjugate_frob_norm_sq_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_haar_re_trace_sq_mul_re_trace_abs_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_haar_re_trace_sq_mul_re_trace_sq_sharp' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.gibbs_tilt_tv_le_half_sqrt_int_var' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3RowWidened_lt_one_of_le_0300' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_single_slot_tv_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_end_slot_tv_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_widened_heatBath_single_flip_diff' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_widened_cyl_temporal_clustering' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_widened_slice_autocorr_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_widened_plaquette_spectral_edge_at_0300' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.su3_widened_unconditional_spectral_mass_gap_at_0300' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.neg_ctrl_su3RowWidened_gt_one_at_031' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.neg_ctrl_wave15_deg14_fails_at_030' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3WidenedGap.neg_ctrl_u3_breaks_re_trace_floor_and_ip27' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### 3.2 Zero-Mathlib Standalone Lean `4.36.0` & `4.32.2` (`proofs/SU3WidenedTemporalGapCompanion.lean`, SHA-256 `41b72057e7c1b9cd1d73890e753c20b0509e2d19806a8f628350b51a332818d1`, `12/12` = `6` pos + `6` `neg_ctrl_*`, `12/12` strictly zero-axiom `[]`, `0` errors, `0` warnings)

```text
'YangMills.SU3WidenedCompanion.su3_widened_exp_81_100_and_chz3_bound' does not depend on any axioms
'YangMills.SU3WidenedCompanion.su3_widened_z3_convex_envelope_bound' does not depend on any axioms
'YangMills.SU3WidenedCompanion.su3_widened_weingarten_and_rem_bound' does not depend on any axioms
'YangMills.SU3WidenedCompanion.su3_widened_three_interval_contraction_0300' does not depend on any axioms
'YangMills.SU3WidenedCompanion.su3_widened_0300_milestone_gains' does not depend on any axioms
'YangMills.SU3WidenedCompanion.su3_widened_0300_full_hilbert_canyon_bounds' does not depend on any axioms
'YangMills.SU3WidenedCompanion.neg_ctrl_01_wave15_deg14_fails_at_0300' does not depend on any axioms
'YangMills.SU3WidenedCompanion.neg_ctrl_02_widened_row_fails_at_0310' does not depend on any axioms
'YangMills.SU3WidenedCompanion.neg_ctrl_03_dropping_z3_breaks_0300_cert' does not depend on any axioms
'YangMills.SU3WidenedCompanion.neg_ctrl_04_u3_minus_identity_breaks_su3_floor' does not depend on any axioms
'YangMills.SU3WidenedCompanion.neg_ctrl_05_unfixed_deg18_explodes_at_0300' does not depend on any axioms
'YangMills.SU3WidenedCompanion.neg_ctrl_06_overclaimed_canyon_bounds_fail' does not depend on any axioms
```
