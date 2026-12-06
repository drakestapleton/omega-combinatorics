# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_z3_adjoint_5op_pareto` (Wave 16)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_z3_adjoint_5op_pareto.om` (`0b8a0a4b7fe3ef85715fe8cf3b8420403a787b081cd1345346c285fad7e55c97`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=99`, `edges=185`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_z3_adjoint_5op_pareto_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_z3_adjoint_5op_pareto.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `4e3d9ece2ce985b121b1815c46a8db8841ee2f456f9b4a45434db5713b583c89`
  - `omh08_x0 = 0x1620fb97ad8f5b5f`, `root_digest = 0x449334e8a64271bf`, `MAGIC = b'OMSC01\x01\n'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_z3_adjoint_5op_pareto.om` `.out`: `890bfdc7734d973f0d667da695a5dfc5290948c134477586f92f8c1bbf6ea9aa` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Log (`20/20` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 10/10 PASS`, `negative_controls: 10`, proving non-vacuity): `neg_ctrl_01_peak_05055_fails_kp`, `neg_ctrl_02_overclaimed_0510_neg0060_fails_fp`, `neg_ctrl_03_unsplit_paper358_fails_at_05055`, `neg_ctrl_04_overclaimed_rp_pure_adj_0560_fails`, `neg_ctrl_05_broken_30tuple_z3_050_fails`, `neg_ctrl_06_broken_finner_sum_gt_1_fails`, `neg_ctrl_07_finner_bypass_lambda_1_fails`, `neg_ctrl_08_cc30_bypass_lambda_1_fails`, `neg_ctrl_09_cc30_phys570_lambda_1_fails`, and `neg_ctrl_10_cc30_bypass_strictly_dominates_paper361_all_5ops`.

Verified on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/YangMillsSu3Z3AdjointAnd5OpParetoLaw.lean`, SHA-256 `46fb17b7d75f28ce84fd47ef88221506ada2de914912e712d026c9a92aca40d0`, `939` lines, `20/20` = `10` pos + `10` `neg_ctrl_*`, `18/20` zero-axiom `[]`, `2/20` `[propext]`, `0` errors, `0` warnings):

```text
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_2d_eisenstein_walk14_and_30tuple_z3_exact' depends on axioms: [propext]
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_2d_z3_global_peak_0505_kp_and_05055_fp_gt_kp' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_2d_z3_positive_u8_ridge_0504_neg0058' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_2d_z3_rp_positive_adjoint_arc_010_to_035' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_2d_rp_safe_beta_eff_peak_1250_and_12425' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_sub175_canyon_collapse_and_adjoint_gains' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_5op_z3_finner_unconditional_bypass_and_phys570' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_5op_z3_finner_unconditional_cross550_and_deep600' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_5op_z3_cc30_bypass_140x_and_phys570_175x' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.su3_5op_z3_cc30_cross550_225x_and_deep600_375x_and_ray_containment' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_01_peak_05055_fails_kp' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_02_overclaimed_0510_neg0060_fails_fp' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_03_unsplit_paper358_fails_at_05055' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_04_overclaimed_rp_pure_adj_0560_fails' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_05_broken_30tuple_z3_050_fails' depends on axioms: [propext]
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_06_broken_finner_sum_gt_1_fails' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_07_finner_bypass_lambda_1_fails' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_08_cc30_bypass_lambda_1_fails' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_09_cc30_phys570_lambda_1_fails' does not depend on any axioms
'YangMillsSu3Z3AdjointAnd5OpParetoLaw.neg_ctrl_10_cc30_bypass_strictly_dominates_paper361_all_5ops' does not depend on any axioms
```
