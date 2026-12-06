# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_balaban_block_step` (Phase 2 / M2A, Paper `#382`)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only formal verification).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_balaban_block_step.om` (`3e7a6dd5c407dac34eaf6a6c3bdd160deb855567aad72e519fbe845eaf221576`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=24`, `edges=39`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_balaban_block_step_publish.om` (`d0c118b98d4d15b8532150a770125538ffdf2f5c25fcfef7fc38bca544e2d3ac`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_balaban_block_step.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `c1d9d567f99bf511b8d4ad7d9f0d9fb8931d5774fe550fee92782dfd657e71d9`
  - `omh08_x0 = 0xb55f0ea98f60f214`, `root_digest = 0x559be00f8dea274c`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`, PDF SHA-256 `50c96960ed4710acbef3ac5e6e17bd1c7829e07751063d77cfdaadf9d0a60168`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_balaban_block_step.om` `.out`: `ca7ffb17d80b12f4533f85561e535ac1934a84cef7898da83177d418110ce2e8` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Logs (`44/44` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 11/11 PASS`, `negative_controls: 11`, proving non-vacuity and sharpness): `neg_ctrl_sixteen_edges_create_cycle_obstruction`, `neg_ctrl_unfixed_tree_breaks_quadratic_gap`, `neg_ctrl_large_field_rho_gt_one_at_beta_zero`, `neg_ctrl_monolithic_extensivity_wall_diverges`, `neg_ctrl_01_sixteen_tree_edges_exceeds_spanning_tree`, `neg_ctrl_02_unfixed_tree_breaks_quadratic_gap`, `neg_ctrl_03_beta_zero_large_field_rho_gt_one`, `neg_ctrl_04_beta_1560_fails_exp_minus_one_margin`, `neg_ctrl_05_kappa_1_40_violates_kp_cap`, `neg_ctrl_06_monolithic_extensivity_wall_diverges`, and `neg_ctrl_07_wrong_plaquette_split_fails_96`.

### 3.1 Spark Mathlib Lean `4.32.0` (`proofs/yang_su3_mathlib/SU3BalabanBlockStep.lean`, SHA-256 `03697546252c982a25583dc2ec4c9428519baac3bfc7b915d52eb9818af42f1f`, `2,286` lines, `yang` commit `dde1a7d0c189344cc4128e850a979f1e83f3c7a1`, `8,678/8,678` `lake build` jobs, `30/30` = `26` pos + `4` `neg_ctrl_*`, `0` errors, `0` warnings)

```text
'YangMills.SU3BalabanBlock.blockFineSite_zero_eq_su3BlockSite' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.card_blockTreeEdge' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.card_blockDynEdge' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockAxialFix_eq_one_on_tree' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockAxialFix_preserves_wilsonEnergy' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockAxialFix_preserves_su3BlockLinks' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockAxialFix_coarse_link_eq_exit' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockAxialFix_coarse_gauge_covariant' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockAxialFix_haar_zero_jacobian' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockAxial_wilsonLaw_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.block_small_large_indicator_decomposition' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.block_indicator_product_eq_ite' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.su3_4d_block_large_field_peierls_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockLargeFieldActivity_tendsto_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockLargeFieldActivity_explicit_decay_at_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.block_large_field_kotecky_preiss_exists' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockInteriorEnergy_eq_local' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.blockCornerPlaq_indep_int' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.block_action_exact_three_way_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.su3_block_interior_quadratic_fluctuation_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.su3_small_field_interior_link_radius' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.su3_face_bridge_O1_per_face_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.su3_face_bridge_small_field_O1_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.su3_block_interior_factorized_integral' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.su3_face_bridge_polymer_decoupling_kp' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.face_bridge_kp_explicit_kappa' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.neg_ctrl_sixteen_edges_create_cycle_obstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.neg_ctrl_unfixed_tree_breaks_quadratic_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.neg_ctrl_large_field_rho_gt_one_at_beta_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3BalabanBlock.neg_ctrl_monolithic_extensivity_wall_diverges' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### 3.2 Zero-Mathlib Standalone Lean `4.36.0` & `4.32.2` (`proofs/SU3BalabanBlockStepCompanion.lean`, SHA-256 `1abff2c96961822f4389175bbd8ba145d6206924c88c16a2bb0a12d2700f0a2d`, `14/14` = `7` pos + `7` `neg_ctrl_*`, `13/14` strictly zero-axiom `[]`, `1/14` `[propext, Quot.sound]`, `0` errors, `0` warnings)

```text
'YangMills.SU3BalabanBlockCompanion.su3_balaban_block_hypercube_edge_split' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.su3_balaban_block_96_plaquette_three_way_split' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.su3_balaban_block_quadratic_gap_1_over_48' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.su3_balaban_block_large_field_1584_decay' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.su3_balaban_block_kp_degree_and_kappa_1_46' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.su3_balaban_block_factorized_vs_monolithic_scaling' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.su3_balaban_block_exact_suite_totals' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.neg_ctrl_01_sixteen_tree_edges_exceeds_spanning_tree' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.neg_ctrl_02_unfixed_tree_breaks_quadratic_gap' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.neg_ctrl_03_beta_zero_large_field_rho_gt_one' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.neg_ctrl_04_beta_1560_fails_exp_minus_one_margin' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.neg_ctrl_05_kappa_1_40_violates_kp_cap' does not depend on any axioms
'YangMills.SU3BalabanBlockCompanion.neg_ctrl_06_monolithic_extensivity_wall_diverges' depends on axioms: [propext, Quot.sound]
'YangMills.SU3BalabanBlockCompanion.neg_ctrl_07_wrong_plaquette_split_fails_96' does not depend on any axioms
```
