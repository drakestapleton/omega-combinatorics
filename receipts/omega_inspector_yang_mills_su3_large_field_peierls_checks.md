# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_large_field_peierls` (Wave 16 / M2B)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only formal verification).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_large_field_peierls.om` (`1481ac39675360cfc6bc7e26cefc2b6d04b39f30a8920a6b8b4751d0416ed709`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=24`, `edges=39`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_large_field_peierls_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_large_field_peierls.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `088680a91d5f2c6d841f6ac302ff3598937549cdd5d0734fc17507f604d2d737`
  - `omh08_x0 = 0x91b7f3e93c97f272`, `root_digest = 0x5a1ece0297cb9f36`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_large_field_peierls.om` `.out`: `1315c9e38949f887c48523ef0d64f8ee1162f44e18704f96cc7890582701a11f` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Logs (`29/29` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 9/9 PASS`, `negative_controls: 9`, proving non-vacuity and sharpness): `neg_ctrl_peierls_delta_zero_prob_one`, `neg_ctrl_peierls_negative_beta_reverses_action`, `neg_ctrl_peierls_zero_radius_haar_zero`, `neg_ctrl_01_delta_zero_gives_negative_margin`, `neg_ctrl_02_negative_beta_reverses_action`, `neg_ctrl_03_oversized_ball_destroys_margin`, `neg_ctrl_04_zero_radius_gives_zero_floor`, `neg_ctrl_05_five_orientations_breaks_4d_pigeonhole`, and `neg_ctrl_06_beta_1440_fails_exp_minus_one_margin`.

### 3.1 Spark Mathlib Lean `4.32.0` (`proofs/su3_large_field_peierls/SU3LargeFieldPeierls.lean`, SHA-256 `bee3a5dee0cd27c24f97fc15c971f891284c2761133a6656961855d48d4472a3`, `3,350` lines, `yang` commit `44e6276d7b8643508f6d277a5267d051c722f178`, `8,678/8,678` `lake build` jobs, `17/17` = `14` pos + `3` `neg_ctrl_*`, `0` errors, `0` warnings)

```text
'YangMills.SU3Peierls.su3Haar_frobBall_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.one_sub_normalizedTrace_eq_frob_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.plaquette_defect_le_of_frobBall' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.su3_wilson_partition_lower_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.fils_chessboard_inequality' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.site_hyperplane_rp_cs' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.bond_midpoint_rp_cs' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.wilsonEnergy_eq_slice_action' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.su3_axis_plaquette_chessboard' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.su3_4d_plaquette_chessboard' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.su3_4d_large_field_peierls' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.su3_4d_large_field_peierls_mixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.su3_peierls_weak_coupling_decay_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.su3_peierls_explicit_decay_at_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.neg_ctrl_peierls_delta_zero_prob_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.neg_ctrl_peierls_negative_beta_reverses_action' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3Peierls.neg_ctrl_peierls_zero_radius_haar_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### 3.2 Zero-Mathlib Standalone Lean `4.36.0` & `4.32.2` (`proofs/SU3LargeFieldPeierlsCompanion.lean`, SHA-256 `dfa47a9d8ec8bcea87d6ec023ee7654953c44fb5feb8c9829b334968ecaa4c4f`, `12/12` = `6` pos + `6` `neg_ctrl_*`, `8/12` strictly zero-axiom `[]`, `4/12` `[propext, Quot.sound]`, `0` errors, `0` warnings)

```text
'YangMills.SU3PeierlsCompanion.su3_peierls_box_cover_and_margin_exact' does not depend on any axioms
'YangMills.SU3PeierlsCompanion.su3_peierls_explicit_decay_at_half_1444' does not depend on any axioms
'YangMills.SU3PeierlsCompanion.su3_peierls_4d_combinatorics_and_rp_split' does not depend on any axioms
'YangMills.SU3PeierlsCompanion.su3_peierls_six_plaquettes_energy_budget' does not depend on any axioms
'YangMills.SU3PeierlsCompanion.su3_peierls_mixed_pigeonhole_and_empirical_parity' depends on axioms: [propext, Quot.sound]
'YangMills.SU3PeierlsCompanion.su3_peierls_general_delta_positive_margin' depends on axioms: [propext, Quot.sound]
'YangMills.SU3PeierlsCompanion.neg_ctrl_01_delta_zero_gives_negative_margin' depends on axioms: [propext, Quot.sound]
'YangMills.SU3PeierlsCompanion.neg_ctrl_02_negative_beta_reverses_action' depends on axioms: [propext, Quot.sound]
'YangMills.SU3PeierlsCompanion.neg_ctrl_03_oversized_ball_destroys_margin' does not depend on any axioms
'YangMills.SU3PeierlsCompanion.neg_ctrl_04_zero_radius_gives_zero_floor' does not depend on any axioms
'YangMills.SU3PeierlsCompanion.neg_ctrl_05_five_orientations_breaks_4d_pigeonhole' does not depend on any axioms
'YangMills.SU3PeierlsCompanion.neg_ctrl_06_beta_1440_fails_exp_minus_one_margin' does not depend on any axioms
```
