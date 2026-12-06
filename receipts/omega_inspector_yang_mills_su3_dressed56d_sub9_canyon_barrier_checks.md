# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_dressed56d_sub9_canyon_barrier`

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`3/3` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_dressed56d_sub9_canyon_barrier.om` (`fba9e96d7d30e87aa4d03b90ce243e48678d0e856ef2a719184952d15733871d`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=35`, `edges=58`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_dressed56d_sub9_canyon_barrier_publish.om` (`282eb6ac5004822156198aedffdcce895d0da2d09c927c6d4bf5485b6f2f2e4f`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_dressed56d_and_multisite_barrier.om` (`f5c8697cfe67835415cd7617af1f07aac0fdd38b0d5de3f73ce45adec5a4dbde`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=60`, `edges=112`, `max_regs=10`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_dressed56d_sub9_canyon_barrier.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `5f5442e6b76eef784a155f33326d6025299213c920f6d2d6bc6614ef9acc53d9`
  - `omh08_x0 = 0xbfc3cc0fe8599dc5`, `root_digest = 0x639955e05d46ceec`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_dressed56d_sub9_canyon_barrier.om` `.out`: `9fd0891f580268591c3cdf36120b38046ccee48c8115d39503dcb6cf2617b718` (`3/3` identical)
  - `su3_dressed56d_and_multisite_barrier.om` engine `.out` (MacBook == Spark Grace): `17f9362a6279b8a23331c09e595a503758fef94da60c4bef148880f9223ee0ea`

## 3. Verbatim Lean 4 `#print axioms` Log (`20/20` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 10/10 PASS`, `negative_controls: 10`, proving non-vacuity and sharpness of the sub-8.4x canyon and multi-site barrier): `neg_ctrl_haar_bound_too_tight_1_over_100`, `neg_ctrl_r1_not_ge_r2`, `neg_ctrl_naive_bare_56d_no_variance_collapse`, `neg_ctrl_2site_does_not_improve_gap`, `neg_ctrl_2site_does_not_reduce_haar`, `neg_ctrl_2x2_does_not_improve_gap`, `neg_ctrl_2x2_does_not_reduce_haar`, `neg_ctrl_sub83_z2s_canyon_overclaim`, `neg_ctrl_sub106_l1fp_canyon_overclaim`, and `neg_ctrl_monolithic_haar_not_bounded_per_site_decay`.

Verified on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/SU3Dressed56DAndMultiSiteBarrierLaw.lean`, SHA-256 `29bedb8ab5e77af9734e74f9757722e8124a3f2148ba39d053e01e7aeb503b1f`, `1,010` lines, `20/20` = `10` pos + `10` `neg_ctrl_*`, `10/20` zero-axiom `[]` on Spark 4.36.0 / `15/20` `[]` on MacBook 4.32.2, standard core axioms only, `0` errors, `0` warnings):

```text
'SU3Dressed56DAndMultiSiteBarrierLaw.dressed_56d_precision_and_inverse_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.dressed_gaussian_domination_and_q_max' depends on axioms: [propext, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.su3_fourth_power_root_sum_and_haar_quartic_certificate' depends on axioms: [propext, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.exact_576pair_bare_and_dressed_second_moments' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.exact_1site_star_56d_spectrum' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.exact_2site_dipole_104d_spectrum' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.exact_2x2_ring_192d_spectrum' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.monolithic_multisite_extensivity_barrier' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.dressed_56d_shatters_362_floor_and_sub10_canyon' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.signed_secant_and_haar_product_triangle_lemmas' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_haar_bound_too_tight_1_over_100' depends on axioms: [propext, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_r1_not_ge_r2' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_naive_bare_56d_no_variance_collapse' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_2site_does_not_improve_gap' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_2site_does_not_reduce_haar' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_2x2_does_not_improve_gap' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_2x2_does_not_reduce_haar' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_sub83_z2s_canyon_overclaim' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_sub106_l1fp_canyon_overclaim' does not depend on any axioms
'SU3Dressed56DAndMultiSiteBarrierLaw.neg_ctrl_monolithic_haar_not_bounded_per_site_decay' does not depend on any axioms
```
