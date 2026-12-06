# Omega Inspector & Independent Audit Receipt — `yang_mills_su2_audit_su3_pareto` (Wave 12)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su2_audit_su3_pareto.om` (`2bc33f64820b17963571799ba694574437b9bdbe6d4cd21721765343f11ec15b`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=103`, `edges=251`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su2_audit_su3_pareto_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su2_audit_su3_pareto.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `6fb07f8fe8303f327624a7867d15048f87fde2dc0b35f7b86f3817319b185c4a`
  - `omh08_x0 = 0xd3b37879bc24f2ec`, `root_digest = 0x3220a7c90bed786e`, `MAGIC = b'OMSC01\x01\n'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su2_audit_su3_pareto.om` `.out`: `c7188d77059ccf8ccd019a111aa273f3e9526a28ffbd02c3a1ade0d71d36141b` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Log (`21/21` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 10/10 PASS`, `negative_controls: 10`, proving non-vacuity): `neg_ctrl_01_paper103_counts_420_and_66_false`, `neg_ctrl_02_paper103_tierC_079_fails_link_incompat`, `neg_ctrl_03_paper103_tierB_072_fails_link_incompat`, `neg_ctrl_04_paper103_tierA_067_fails_d2_weight`, `neg_ctrl_05_su2_beta0241_fails_kp`, `neg_ctrl_06_su2_beta0243_fails_fp`, `neg_ctrl_07_su2_overclaimed_decay_0180_fails`, `neg_ctrl_08_odd_area_19_violates_even_parity`, `neg_ctrl_09_sim_bypass_half_ray_fails`, and `neg_ctrl_10_sim_phys570_third_ray_fails`.

Verified identically on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/YangMillsSu2AuditAndSu3ParetoFrontierLaw.lean`, SHA-256 `c4b4caa1fb65dd841e2b9e4fedbd09d705dc523ab333ed0d6fcb3a056b7ed9d6`, `806` lines, `21/21` = `11` pos + `10` `neg_ctrl_*`, `20/21` zero-axiom `[]`, `1` `[propext, Quot.sound]`, `0` errors, `0` warnings):

```text
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su2_exact_4d_cube_link_incompat_and_paper103_geometry' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.paper103_bessel_exact_and_tiers_ABC_refuted' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su2_f2_coboundary_even_area_and_z2_parity_core' depends on axioms: [propext, Quot.sound]
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su2_all_irrep_kp_and_fp_beta_0240' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su2_all_irrep_fp_strictly_beats_kp_beta_0241' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su2_ten_point_mass_gap_decay_005_to_0240' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su2_vs_su3_head_to_head_canyon_theorem' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su3_sim_pareto_bypass_and_phys570' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su3_sim_pareto_cross550_and_deep600' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su3_sim_pareto_balanced_mid008_and_high012' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.su3_k3_to_k4_contraction_vs_observed_604x' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_01_paper103_counts_420_and_66_false' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_02_paper103_tierC_079_fails_link_incompat' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_03_paper103_tierB_072_fails_link_incompat' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_04_paper103_tierA_067_fails_d2_weight' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_05_su2_beta0241_fails_kp' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_06_su2_beta0243_fails_fp' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_07_su2_overclaimed_decay_0180_fails' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_08_odd_area_19_violates_even_parity' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_09_sim_bypass_half_ray_fails' does not depend on any axioms
'YangMillsSu2AuditAndSu3ParetoFrontierLaw.neg_ctrl_10_sim_phys570_third_ray_fails' does not depend on any axioms
```
