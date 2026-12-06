# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_temporal_gauge_gap` (Wave 15)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_temporal_gauge_gap.om` (`a5ccaace85e8a6133204297da4c21b8c52b77ac17720167b6934e335db9277fb`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=38`, `edges=62`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_temporal_gauge_gap_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_temporal_gauge_gap.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `e7bbac06fe2fd02fdc94438d9e37b8571d5f319cd50c697dd83e2e5fa6e2b5ed`
  - `omh08_x0 = 0xa870348a2720ba2a`, `root_digest = 0x666e32866c49a6f5`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_temporal_gauge_gap.om` `.out`: `25a03e61692f1dbb065445904579754292ba33b95a67654d220b0e7a7a35abd2` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Logs (`26/26` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 7/7 PASS`, `negative_controls: 7`, proving non-vacuity): `neg_ctrl_su3RowTemporal_gt_one_at_029`, `neg_ctrl_unfixed_deg18_fails_at_0284`, `neg_ctrl_periodic_temporal_gauge_holonomy_obstruction`, `neg_ctrl_su3_temporal_fails_at_029`, `neg_ctrl_periodic_temporal_polyakov_obstruction`, and `neg_ctrl_periodic_seam_fails_at_0284`.

### 3.1 Spark Mathlib Lean `4.32.0` (`proofs/su3_temporal_gauge_gap/SU3TemporalGaugeGap.lean`, SHA-256 `067e210a0db53f625d2222e8cc11873db0824511d3958351e10724569040c4f8`, `3,558` lines, `8,675/8,675` `lake build` jobs, `15/15` = `12` pos + `3` `neg_ctrl_*`, `0` errors, `0` warnings)

```text
'YangMills.SU3TemporalGap.su3RowTemporal_at_0284_lt_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.su3RowTemporal_lt_one_of_le_0284' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.cyl_temporal_gauge_eq_unfixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.cyl_expect_eq_operator_chain' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.cyl_cov_tendsto_spectral' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.cylNeighborWeight_row_le_fourteen' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.su3_cyl_heatBath_single_flip_diff' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.su3_cyl_temporal_clustering' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.su3_temporal_slice_autocorr_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.su3_temporal_plaquette_spectral_edge_at_0284' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.su3_temporal_unconditional_spectral_mass_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.su3_temporal_unconditional_spectral_mass_gap_at_0284' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.neg_ctrl_su3RowTemporal_gt_one_at_029' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.neg_ctrl_unfixed_deg18_fails_at_0284' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3TemporalGap.neg_ctrl_periodic_temporal_gauge_holonomy_obstruction' depends on axioms: [propext, Quot.sound]
```

### 3.2 Zero-Mathlib Standalone Lean `4.36.0` & `4.32.2` (`proofs/SU3TemporalGaugeCompanion.lean`, SHA-256 `2981ad5584f03611c627d530b82fbe0845a875532d219d921eea744ad6813a2f`, `239` lines, `11/11` = `7` pos + `4` `neg_ctrl_*`, `10/11` zero-axiom `[]`, `0` errors, `0` warnings)

```text
'YangMills.SU3TemporalCompanion.su3_exp_213_250_taylor_upper' does not depend on any axioms
'YangMills.SU3TemporalCompanion.su3_exp_neg_213_250_taylor_lower' does not depend on any axioms
'YangMills.SU3TemporalCompanion.su3_temporal_row_sq_lt_one_at_0284' does not depend on any axioms
'YangMills.SU3TemporalCompanion.su3_temporal_exact_fraction_lt_one' does not depend on any axioms
'YangMills.SU3TemporalCompanion.su3_open_cylinder_deg14_everywhere' does not depend on any axioms
'YangMills.SU3TemporalCompanion.open_cylinder_half_weight_sum' depends on axioms: [propext, Quot.sound]
'YangMills.SU3TemporalCompanion.su3_temporal_widening_and_canyon_bounds' does not depend on any axioms
'YangMills.SU3TemporalCompanion.neg_ctrl_su3_temporal_fails_at_029' does not depend on any axioms
'YangMills.SU3TemporalCompanion.neg_ctrl_unfixed_deg18_fails_at_0284' does not depend on any axioms
'YangMills.SU3TemporalCompanion.neg_ctrl_periodic_temporal_polyakov_obstruction' does not depend on any axioms
'YangMills.SU3TemporalCompanion.neg_ctrl_periodic_seam_fails_at_0284' does not depend on any axioms
```
