# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_casimir_w1_gap_0385` (Phase 2 / M2B, Paper `#384`)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only formal verification).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_casimir_w1_gap_0385.om` (`279824e2255b426bd7e2bb09bbe9cfed9ba4a6081a3967303b70e920801bd5d1`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=24`, `edges=39`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_casimir_w1_gap_0385_publish.om` (`b5bec90f028db4f241d957b74f25a7f13702772b5b1879fa56fd202dc7ba9781`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_casimir_w1_gap_0385.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `070baec4df5089fdb5d3eb40f65ad13de7ba96d14b2c597e02094a258befd597`
  - `omh08_x0 = 0x962c0efc1ad68527`, `root_digest = 0x11bb38319e6a302e`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`, PDF SHA-256 `b384b3184151a2c2f46b56c2651e2f238e9c8b3032dee265f4798794fcc43256`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_casimir_w1_gap_0385.om` `.out`: `68561bed186feef9ab57fa3070197c40223feda0a8c59ebc7795b8eb4ee5df96` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Logs (`43/43` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 11/11 PASS`, `negative_controls: 11`, proving non-vacuity and sharpness): `neg_ctrl_su3RowW1_gt_one_at_039`, `neg_ctrl_wave16_tv_fails_where_w1_succeeds`, `neg_ctrl_u3_breaks_casimir_and_frob_diam`, `neg_ctrl_G0c_sq_constant_11_over_324_sharp`, `neg_ctrl_01_beta_039_exceeds_w1_boundary`, `neg_ctrl_02_wave16_tv_fails_at_031_while_w1_passes`, `neg_ctrl_03_u3_casimir_9_over_3_breaks_su3_8_over_3`, `neg_ctrl_04_weingarten_constant_below_11_324_fails`, `neg_ctrl_05_old_0300_fails_sub15_full_l1_fp_canyon`, `neg_ctrl_06_zero_beta_gives_trivial_flat_haar_limit`, and `neg_ctrl_07_single_site_l1_torus_degenerate`.

### 3.1 Spark Mathlib Lean `4.32.0` (`proofs/yang_su3_mathlib/SU3PolymerOrW1Gap.lean`, SHA-256 `c0adfcd3d6a2abb22c6bd855c66432ac71cd27d86fe216d7bdc8ec070762a760`, `4,031` lines, `yang` commit `bc67aa6fea0e80b40a733a9a0f933db88821e7ec`, `8,700/8,700` `lake build` jobs, `29/29` = `25` pos + `4` `neg_ctrl_*`, `0` errors, `0` warnings)

```text
'YangMills.SU3W1Gap.gellMannE_mem_su3' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.gellMannE_orthonormal' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.gellMannE_casimir' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.gellMannE_proj_inner' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_haar_G0c_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_haar_qFunc_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_haar_G0c_sq_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_haar_G0c_sq_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3Exp_frob_dist_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.hasDerivAt_max_zero_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3Mollify_approx_and_lip' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.hasDerivAt_su3Mollify' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3MollifyDeriv_grad_sq_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_haar_ibp' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_w1_cov_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3RowW1_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3RowW1_at_0385_lt_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3RowW1_lt_one_of_le_0385' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_single_slot_w1_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_w1_heatBath_single_flip_diff' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_w1_cyl_temporal_clustering' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.loopProducts_frobLip' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.observable_frobLip' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_w1_plaquette_spectral_edge_at_0385' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.su3_w1_unconditional_spectral_mass_gap_at_0385' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.neg_ctrl_su3RowW1_gt_one_at_039' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.neg_ctrl_wave16_tv_fails_where_w1_succeeds' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.neg_ctrl_u3_breaks_casimir_and_frob_diam' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3W1Gap.neg_ctrl_G0c_sq_constant_11_over_324_sharp' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### 3.2 Zero-Mathlib Standalone Lean `4.36.0` & `4.32.2` (`proofs/SU3CasimirW1GapCompanion.lean`, SHA-256 `da251a2ff357fe9bd6fd6caa006c3ed79db8d615bfca4f28cbda89a8f62cd0ce`, `14/14` = `7` pos + `7` `neg_ctrl_*`, `14/14` strictly zero-axiom `[]`, `0` errors, `0` warnings)

```text
'YangMills.SU3CasimirW1GapCompanion.su3_casimir_w1_basis_and_slope_reduction' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.su3_casimir_w1_weingarten_11_324_exact_sharpness' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.su3_casimir_w1_exact_0385_certificate_lt_one' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.su3_casimir_w1_widening_ratios_exact' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.su3_casimir_w1_mathlib_canyon_collapse_sub12_sub15' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.su3_casimir_w1_degree14_and_180x_gap_boost_at_0300' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.su3_casimir_w1_exact_suite_totals' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.neg_ctrl_01_beta_039_exceeds_w1_boundary' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.neg_ctrl_02_wave16_tv_fails_at_031_while_w1_passes' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.neg_ctrl_03_u3_casimir_9_over_3_breaks_su3_8_over_3' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.neg_ctrl_04_weingarten_constant_below_11_324_fails' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.neg_ctrl_05_old_0300_fails_sub15_full_l1_fp_canyon' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.neg_ctrl_06_zero_beta_gives_trivial_flat_haar_limit' does not depend on any axioms
'YangMills.SU3CasimirW1GapCompanion.neg_ctrl_07_single_site_l1_torus_degenerate' does not depend on any axioms
```
