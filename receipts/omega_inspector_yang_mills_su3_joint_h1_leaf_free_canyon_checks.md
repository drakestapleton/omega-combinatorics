# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_joint_h1_leaf_free_canyon`

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_joint_h1_leaf_free_canyon.om` (`e468f393430e2b4636d4a9843b40aea258827e47362247b7a489a28d6c3ce005`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=50`, `edges=81`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_joint_h1_leaf_free_canyon_publish.om` (`afb61fcf95f72bcbfbe022a697529be38eccc58669ba3ae8fd251f6177de9e64`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_joint_h1_leaf_free_canyon.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `4373ae3327b41ca5f44f3ac451758956e0a9def2cba8a4bcdbe14588ee629360`
  - `omh08_x0 = 0x3bcee0c9c538a45b`, `root_digest = 0x68dec9c1b6f9ff0a`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_joint_h1_leaf_free_canyon.om` `.out`: `a57582f0070e54039c1674c40b49c600990b3de4d056d0a22c655d2c05dfe298` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Log (`22/22` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 10/10 PASS`, `negative_controls: 10`, proving non-vacuity and sharpness of the Joint-$H_1$ peeling + Hermite + Leaf-Free Core proof): `neg_ctrl_01_overbudget_joint_h1_fails`, `neg_ctrl_02_convex_hermite_exponent_fails`, `neg_ctrl_03_too_small_k3_cycle_factor_fails`, `neg_ctrl_04_missing_j51_breaks_fp66_cancellation`, `neg_ctrl_05_kp_fails_at_beta_06510`, `neg_ctrl_06_beta_0665_fails`, `neg_ctrl_07_overclaimed_decay_at_0611_fails`, `neg_ctrl_08_overclaimed_decay_at_0650_fails`, `neg_ctrl_09_underestimated_rp_violates_kraft_lp`, and `neg_ctrl_10_underestimated_c3_12_fails`.

Verified on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/YangMillsSu3JointH1LeafFreeCanyonLaw.lean`, SHA-256 `cc44966e69c2218e40fd97ee8d79028641c464ef06c1acf285898900b05db0e8`, `1,009` lines, `22/22` = `12` pos + `10` `neg_ctrl_*`, `8/22` zero-axiom `[]` Spark / `10/22` MacBook, standard core axioms only, `0` errors, `0` warnings):

```text
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_joint_h1_2493_exhaustive_zero_fail' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_hermite_global_pos_factorization_and_z3_cycle_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_a2_walk_m66_c812_cj51_and_fp66_cancellation' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_two_species_kraft_4pow_and_conservation' depends on axioms: [propext, Quot.sound]
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_joint_h1_rp_safe_kp_and_fp_beta_06500' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_joint_h1_rp_safe_fp_record_beta_06510' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_joint_h1_decay_low6_005_to_04705' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_joint_h1_decay_high6_050_to_0648' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_leaf_free_core_fixed_point_bound' does not depend on any axioms
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_joint_h1_canyon_collapse_sub8p9_l1_and_sub6p7_z2s' does not depend on any axioms
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_sigma_plus_le_082_certificate' does not depend on any axioms
'YangMillsSu3JointH1LeafFreeCanyonLaw.su3_signed_k4_and_k4me_strictly_below_w1' does not depend on any axioms
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_01_overbudget_joint_h1_fails' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_02_convex_hermite_exponent_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_03_too_small_k3_cycle_factor_fails' does not depend on any axioms
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_04_missing_j51_breaks_fp66_cancellation' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_05_kp_fails_at_beta_06510' does not depend on any axioms
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_06_beta_0665_fails' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_07_overclaimed_decay_at_0611_fails' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_08_overclaimed_decay_at_0650_fails' depends on axioms: [propext]
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_09_underestimated_rp_violates_kraft_lp' does not depend on any axioms
'YangMillsSu3JointH1LeafFreeCanyonLaw.neg_ctrl_10_underestimated_c3_12_fails' does not depend on any axioms
```
