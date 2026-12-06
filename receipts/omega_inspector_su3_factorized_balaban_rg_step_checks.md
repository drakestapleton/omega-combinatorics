# Omega Inspector & Independent Audit Receipt — `su3_factorized_balaban_rg_step`

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_su3_factorized_balaban_rg_step.om` (`1594071ef2c3123e228ebb5c64c3736dba48f00f14a7a70e19342c04e6f06ed9`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=37`, `edges=54`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_su3_factorized_balaban_rg_step_publish.om` (`e436a9f1b6bbc71a4891d083029bc47c15947064e9bedfb46c3b45a4da455234`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/su3_factorized_balaban_rg_step.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `3dfe61e6dee6193be99b11819c82e0085277d46609372b64a48aa218156e9391`
  - `omh08_x0 = 0x6b383d9f292cb736`, `root_digest = 0x6fc85918387b018f`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - Internal controls (`rc=61..66`): ALL `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **Generated Publication Artifacts:**
  - `paper/su3_factorized_balaban_rg_step.tex`: `49d3f387cc0e9ea8b44c7a384a54fd99bc9782a27e14a5d1268e2b0b2aa8acb6`
  - `paper/su3_factorized_balaban_rg_step.pdf`: `27b94904d73d590d1adf694e2da8752cabc3c6a8da326326370eb1cb9e7630b8`
  - `paper/su3_factorized_balaban_rg_step.zenodo.json`: `9a366cf5ff49b5e13581f537ae278c48ab37d104075087106be7624493ce79bb`
  - `paper/su3_factorized_balaban_rg_step.cff`: `fef6799ec8a0554c928c0f38eafd1b7a94ba56668e66bb4c3bf4284dc7cade14`

## 3. Verbatim Lean 4 `#print axioms` Log (`24/24` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 12/12 PASS`, `negative_controls: 12`, proving non-vacuity and sharpness of the $Q_4$/$Q_3$ spectra, $\lambda_{\min}(H_{\mathrm{BFS}}) > 1/4$, 9-clique Fernández–Procacci dominance, 8D Lie-ball Peierls thresholds, $O(1)$-per-block contraction, and multi-step ledger): `neg_ctrl_01_monolithic_extensivity_barrier_diverges`, `neg_ctrl_02_gray_tree_violates_quarter_spectral_gap`, `neg_ctrl_03_bfs_hessian_fails_third_spectral_gap`, `neg_ctrl_04_16_tree_edges_creates_cycle_not_tree`, `neg_ctrl_05_dropping_corner_plaquettes_undercounts_neighbors`, `neg_ctrl_06_invalid_clique_cover_and_antipodal_fail`, `neg_ctrl_07_oversized_eps_breaks_peierls_margin`, `neg_ctrl_08_beta_150_fails_8d_fp_convergence`, `neg_ctrl_09_beta_5_75_below_1step_peierls_threshold`, `neg_ctrl_10_eight_1loop_steps_from_5_75_insufficient`, `neg_ctrl_11_large_remainder_destroys_1step_contraction`, and `neg_ctrl_12_finite_step_does_not_close_continuum_limit`.

Verified on Spark Grace Lean `4.36.0` (`taskset -c 18-19`) and MacBook Lean `4.32.2` (`proofs/SU3FactorizedBalabanRGStepLaw.lean`, SHA-256 `522c25bcd2865b39fbe365023a2f92233f7fec777f946aae9a2d63a168b119a6`, `24/24` = `12` pos + `12` `neg_ctrl_*`, `13/24` zero-axiom `[]`, standard core axioms only, `0` errors, `0` warnings):

```text
'SU3FactorizedBalabanRGStepLaw.su3_q4_block_combinatorics_and_zero_jacobian_dof' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.su3_q4_bfs_hessian_exact_bareiss_det_82944' depends on axioms: [propext, Quot.sound]
'SU3FactorizedBalabanRGStepLaw.su3_q4_bfs_spectral_gap_gt_quarter_12x_sharper' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.su3_q4_tree_gauge_invariance_gray_vs_bfs' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.su3_q4_exact_inverse_trace_179_12_and_q3_bridge_spectrum' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.su3_q4_exact_landau_spectrum_4_6_8' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.su3_33_block_conflict_9_clique_cover_verified' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.su3_fp_strictly_dominates_kp_all_polymer_sizes' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.su3_8d_lie_ball_peierls_sharper_than_18d_box' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.su3_1loop_scale2_coupling_shift_and_o1_remainder_contraction' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.su3_volume_uniform_overcomes_paper375_extensivity_barrier' depends on axioms: [propext, Quot.sound]
'SU3FactorizedBalabanRGStepLaw.su3_multistep_contraction_ledger_into_paper377_ball' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_01_monolithic_extensivity_barrier_diverges' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_02_gray_tree_violates_quarter_spectral_gap' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_03_bfs_hessian_fails_third_spectral_gap' depends on axioms: [propext]
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_04_16_tree_edges_creates_cycle_not_tree' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_05_dropping_corner_plaquettes_undercounts_neighbors' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_06_invalid_clique_cover_and_antipodal_fail' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_07_oversized_eps_breaks_peierls_margin' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_08_beta_150_fails_8d_fp_convergence' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_09_beta_5_75_below_1step_peierls_threshold' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_10_eight_1loop_steps_from_5_75_insufficient' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_11_large_remainder_destroys_1step_contraction' does not depend on any axioms
'SU3FactorizedBalabanRGStepLaw.neg_ctrl_12_finite_step_does_not_close_continuum_limit' does not depend on any axioms
```

## 4. Honest Scope & Cross-Cited Inputs
- **Cross-cited papers:** Paper `#375` (`10.5281/zenodo.24865549`), Paper `#377` (`10.5281/zenodo.24868668`), Paper `#378` (`10.5281/zenodo.24868802`), Paper `#380` (`10.5281/zenodo.24869558`), Paper `#382` (`10.5281/zenodo.24870766`).
- **Explicitly OPEN:** Fixed lattice spacing $a > 0$; non-perturbative all-orders small-field inter-block Mayer resummation across the intermediate crossover window $(0.6510, 200)$, multi-step irrelevant-operator stability across $k$ RG steps, and the Clay Millennium continuum limit ($a \to 0$) remain explicitly open.
