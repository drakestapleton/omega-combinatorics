# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_z3_seam_kraft_sub10_canyon`

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/floats/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`2/2` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_z3_seam_kraft_sub10_canyon.om` (`78423e9aba374d6c5be5de5f2ca06a0938a01b0f10f255ebe6c3ce27d19e053b`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=94`, `edges=189`, `max_regs=12`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_z3_seam_kraft_sub10_canyon_publish.om` (`dc1c85e839328e01e1825061e34ad681a4e7d8b0aebb48d164e27323b2075e9f`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_z3_seam_kraft_sub10_canyon.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `ce82a6f9d5c6495b58d0ee78949238dc394674c183f9de1a4218f644d4692894`
  - `omh08_x0 = 0x4cca9cd2c55afab4`, `root_digest = 0x3c033c4bca0cc323`, `MAGIC = b'OMSC01\x01\n'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_z3_seam_kraft_sub10_canyon.om` `.out`: `7297885ffe1e3315bdc453176a59d33894c3302789b9250b8d7a8fec0d82cfd5` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Log (`20/20` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 10/10 PASS`, `negative_controls: 10`, proving non-vacuity and strict necessity of the per-link seam-Kraft tree + FP): `neg_ctrl_01_z3_nonneutral_link_forbidden`, `neg_ctrl_02_broken_holder_p24_fails`, `neg_ctrl_03_beta0611_p24_fails_kp`, `neg_ctrl_04_beta06095_p20_fails_kp`, `neg_ctrl_05_beta0615_fails_fp`, `neg_ctrl_06_beta0650_fails_fp`, `neg_ctrl_07_overclaimed_decay_04705_fails`, `neg_ctrl_08_overclaimed_decay_0600_fails`, `neg_ctrl_09_dropping_higher_irreps_at_0611_false`, and `neg_ctrl_10_paper364_uniform_M_fails_at_0610`.

Verified on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/YangMillsSu3Z3SeamKraftSub10CanyonLaw.lean`, SHA-256 `6781aa99a3a97693d00958c32b6b3c3defa6d65b68518406f6b6a7769bce0381`, `717` lines, `20/20` = `10` pos + `10` `neg_ctrl_*`, `8/20` strictly zero-axiom `[]`, standard core axioms only, `0` errors, `0` warnings):

```text
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_seam_kraft_4pow_exhaustive_and_holder_identities' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_a2_walk_eisenstein_diag_and_chi8_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_seam_kraft_rp_safe_kp_and_fp_beta_0610' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_seam_kraft_rp_safe_fp_strictly_beats_kp_beta_0611' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_seam_kraft_p20_0608_kp_fp_and_06095_fp_gt_kp' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_seam_kraft_decay_low5_005_to_040' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_seam_kraft_decay_high5_04705_to_0600' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_sub10_rp_safe_canyon_collapse' does not depend on any axioms
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_kslot_conservation_and_q_monotone' depends on axioms: [propext, Quot.sound]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.su3_vs_su2_sub10_head_to_head' does not depend on any axioms
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_01_z3_nonneutral_link_forbidden' does not depend on any axioms
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_02_broken_holder_p24_fails' does not depend on any axioms
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_03_beta0611_p24_fails_kp' does not depend on any axioms
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_04_beta06095_p20_fails_kp' does not depend on any axioms
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_05_beta0615_fails_fp' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_06_beta0650_fails_fp' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_07_overclaimed_decay_04705_fails' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_08_overclaimed_decay_0600_fails' depends on axioms: [propext]
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_09_dropping_higher_irreps_at_0611_false' does not depend on any axioms
'YangMillsSu3Z3SeamKraftSub10CanyonLaw.neg_ctrl_10_paper364_uniform_M_fails_at_0610' does not depend on any axioms
```
