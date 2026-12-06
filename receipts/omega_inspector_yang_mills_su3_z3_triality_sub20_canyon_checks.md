# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_z3_triality_sub20_canyon` (Wave 14)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_z3_triality_sub20_canyon.om` (`29d6a7abf6f9bfe3dc953c6b6dda6332f249bfe02e6f20c5f54af184cb7db2c1`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=88`, `edges=183`, `max_regs=12`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_z3_triality_sub20_canyon_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_z3_triality_sub20_canyon.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `2574b62c30386562c18de09e79c2ade9194cc8fa119911cbbf8b7291bfdee8a1`
  - `omh08_x0 = 0x79f75eba539b7867`, `root_digest = 0x58f64a752399c4a6`, `MAGIC = b'OMSC01\x01\n'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_z3_triality_sub20_canyon.om` `.out`: `bb8ae7077f464ecfffcab4498e74f026560fce26301645a2cb62ae603570b95e` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Log (`20/20` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 10/10 PASS`, `negative_controls: 10`, proving non-vacuity): `neg_ctrl_01_z3_nonneutral_link_forbidden`, `neg_ctrl_02_broken_holder_2_over_p1_gt_1`, `neg_ctrl_03_beta0470_p13_fails_kp`, `neg_ctrl_04_beta04705_p21_fails_kp`, `neg_ctrl_05_beta0472_fails_fp`, `neg_ctrl_06_beta0480_fails_fp`, `neg_ctrl_07_overclaimed_decay_0305_fails`, `neg_ctrl_08_overclaimed_decay_0465_fails`, `neg_ctrl_09_broken_k2_parseval_bound_fails`, and `neg_ctrl_10_unsplit_paper353_fails_at_0470`.

Verified on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/YangMillsSu3Z3TrialitySub20CanyonLaw.lean`, SHA-256 `9823922a82474c3b57f9f7c39f4b55ca6687e2af85910529d54a0cd186740626`, `747` lines, `20/20` = `10` pos + `10` `neg_ctrl_*`, `0` errors, `0` warnings, empty or standard core axioms only):

```text
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_z3_triality_selection_and_positive_kraft_polynomials' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_a2_walk16_and_eisenstein_moments_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_3forest_holder_and_parseval_irrep_dominance' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_z3_triality_kp_and_fp_beta_0470' depends on axioms: [propext]
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_z3_triality_fp_strictly_beats_kp_0470_p13_and_04705_p21' depends on axioms: [propext]
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_z3_upgraded_decay_curve_low5_005_to_025' depends on axioms: [propext]
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_z3_upgraded_decay_curve_high5_0305_to_0465' depends on axioms: [propext]
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_sub20_canyon_collapse_and_campaign_trajectory' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_vs_su2_final_head_to_head_canyon_theorem' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.su3_z3_zero_cancellation_and_c_exact_monotone' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_01_z3_nonneutral_link_forbidden' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_02_broken_holder_2_over_p1_gt_1' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_03_beta0470_p13_fails_kp' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_04_beta04705_p21_fails_kp' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_05_beta0472_fails_fp' depends on axioms: [propext]
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_06_beta0480_fails_fp' depends on axioms: [propext]
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_07_overclaimed_decay_0305_fails' depends on axioms: [propext]
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_08_overclaimed_decay_0465_fails' depends on axioms: [propext]
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_09_broken_k2_parseval_bound_fails' does not depend on any axioms
'YangMillsSu3Z3TrialitySub20CanyonLaw.neg_ctrl_10_unsplit_paper353_fails_at_0470' does not depend on any axioms
```
