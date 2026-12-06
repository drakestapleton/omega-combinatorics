# Omega Inspector & Independent Audit Receipt — `su3_two_eigenspace_dressed56d_canyon`

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`3/3` Pure-`OM-2` Files CLEAN)
- `src/su3_two_eigenspace_dressed56d.om` (`bbd501fb593bbf34011f785424fd65723c9ce01300f8522b1cfb73a70e3761c4`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=57`, `edges=109`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_su3_two_eigenspace_dressed56d_canyon.om` (`14ca50751c3eeebfea274da71a71e73f64a151be70e4c938117f7c1f1ac2be3a`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=52`, `edges=81`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_su3_two_eigenspace_dressed56d_canyon_publish.om` (`ccf453793ecf92e240e176a3edd1813fd8b0e392055b8943cb9c8dde0a791c32`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/su3_two_eigenspace_dressed56d_canyon.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `9ae8a61d8213808e5903e976c6890f4e81a3cd20a34dea80431d3cbc20739018`
  - `omh08_x0 = 0x46cfb3734ff86f40`, `root_digest = 0x5218198f82548c95`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **Bit-Exact Deterministic Stdout Parity:**
  - `omsci_su3_two_eigenspace_dressed56d_canyon.om` `.out`: `aa96cdfdc670860fa676b479ea91c20befbcf7c49a9af34982eeef0ee0747cfe` (`3/3` identical across MacBook, Spark Grace, Pi 5 `hub`)
  - `su3_two_eigenspace_dressed56d.om` `.out`: `09b10a4c4e0c2ffe4e6ee3291194d8476ef647f6957bc4f0cbf2c4294c07dea3` (`2/2` identical across MacBook and Spark Grace)

## 3. Verbatim Lean 4 `#print axioms` Log (`22/22` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 10/10 PASS`, `negative_controls: 10`, proving non-vacuity and sharpness of the honest $12 c_{\mathrm{FP}} s_d$ trace absorption, two-eigenspace $(\chi^2_{32},\chi^2_{24})$ dressed precision, and strict majority-mass $u \ge 56.0$ cliffs): `neg_ctrl_01_dropped_8_sd_fp_factor_false`, `neg_ctrl_02_missing_fp_quadratic_mass_false`, `neg_ctrl_03_wrong_se_sign_breaks_gauge_zerosum`, `neg_ctrl_04_vacuous_u42_violates_majority_mass`, `neg_ctrl_05_overtight_eps6_1_over_60_false`, `neg_ctrl_06_overtight_su3_spectral_half_fails`, `neg_ctrl_07_beta_425_z2s_open_fails`, `neg_ctrl_08_beta_570_l1fp_open_fails`, `neg_ctrl_09_dropping_yc_breaks_bare_ey`, and `neg_ctrl_10_overclaimed_canyon_bounds_fail`.

Verified on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/SU3TwoEigenspaceHaarFPDressed56DLaw.lean`, SHA-256 `750b65e0cf851b87a9e35d3e57c5fd1d8ddc1e30b312dbe74ed3086009667865`, `969` lines, `22/22` = `12` pos + `10` `neg_ctrl_*`, `18/22` zero-axiom `[]`, standard core axioms only, `0` errors, `0` warnings):

```text
'SU3TwoEigenspaceHaarFPDressed56DLaw.joint_haar_fp_anisotropic_precision_inverse_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3TwoEigenspaceHaarFPDressed56DLaw.honest_fp_trace_12_sd_and_quartic_constants' depends on axioms: [propext, Quot.sound]
'SU3TwoEigenspaceHaarFPDressed56DLaw.two_shell_bistochastic_eps6_and_single_link_exact' depends on axioms: [propext, Quot.sound]
'SU3TwoEigenspaceHaarFPDressed56DLaw.bivariate_576pair_moments_poly_and_condx4_exact' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.conditional_variance_poly_zero_cancellation_exact' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.majority_mass_chi2_56_strict_gt_half' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.continuous_haar_fp_gribov_horizon_certificates' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.anisotropic_tadpole_centering_collapse_exact' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.hybrid_signed_secant_and_phi3_exact' depends on axioms: [propext, Quot.sound]
'SU3TwoEigenspaceHaarFPDressed56DLaw.wave2_weak_coupling_cliff_430_and_575_records' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.wave2_sub8p9_full_l1fp_and_sub6p7_z2s_canyon_collapse' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.two_eigenspace_chi2_dimensions_and_w6_divisor_exact' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_01_dropped_8_sd_fp_factor_false' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_02_missing_fp_quadratic_mass_false' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_03_wrong_se_sign_breaks_gauge_zerosum' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_04_vacuous_u42_violates_majority_mass' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_05_overtight_eps6_1_over_60_false' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_06_overtight_su3_spectral_half_fails' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_07_beta_425_z2s_open_fails' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_08_beta_570_l1fp_open_fails' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_09_dropping_yc_breaks_bare_ey' does not depend on any axioms
'SU3TwoEigenspaceHaarFPDressed56DLaw.neg_ctrl_10_overclaimed_canyon_bounds_fail' does not depend on any axioms
```

## 4. Honest Scope & Cross-Cited Inputs
- **Cross-cited strong-coupling endpoint:** Paper #377 (`10.5281/zenodo.24868668`, $\beta_{\mathrm{FP}}^{\mathrm{SU}(3)} = 0.6510$); prior weak-coupling baselines Paper #375 (`10.5281/zenodo.24865549`) and Paper #362 (`10.5281/zenodo.24855285`).
- **Explicitly OPEN:** Fixed lattice spacing $a > 0$; the remaining finite pure-Wilson canyons $(0.6510, 4.30)$ (Z2S) and $(0.6510, 5.75)$ (Full $L^1$+FP) as well as the Clay Millennium continuum limit ($a \to 0$) remain explicitly open.
