# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_balaban_12op_remainder`

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`5/5` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_balaban_12op_remainder.om` (`272dbb3bba561199040267c7387d601e1e6dc4ab005f5d56bf035ba04b4231da`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=58`, `edges=117`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_balaban_12op_remainder_publish.om` (`a032e2d9e335fbf44a2b645dc4a9ea734ee57476b9c1768b1c86525014b74158`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_balaban_12op_tomog.om` (`beff73f4f97f44fb3e4c338d6a328e353aeeca1338f14c43ae31c355f9abb24b`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=191`, `edges=421`, `max_regs=15`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_balaban_12op_agg.om` (`ccd64c6cd1799c9198e29ee2aae56f4c36336c77ce284546e7b1bc43f9202726`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=39`, `edges=54`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_12op_ball_cert.om` (`f27e8a0e53d8ed3abd0430d97c6172302d5ec8c892c6f64cba905728273c8f08`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=17`, `edges=21`, `max_regs=10`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_balaban_12op_remainder.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `a792486f3ed8f359bb87f1d20a35eb441e6c89651661cbf28f7882c5eefa0547`
  - `omh08_x0 = 0x4aec80d1a82980c2`, `root_digest = 0x9f4d131577b0ff24`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_balaban_12op_remainder.om` `.out`: `85735ff1d3b5f6698e01a5f4bf388894f3184bd3d8ef01ae06476ced107578a3` (`3/3` identical)
- **Live Spark 20-Core Grace MC Tomography Receipts:**
  - `receipts/su3_balaban_12op_L16_spark.txt` (`9086972a8af71274c4716018a96ee2793b852c91286a0bfd614a386e1f5fc5ba`)
  - `receipts/su3_balaban_12op_L32_spark.txt` (`1deddb5e0e07238e772b90d7e628d0cb7cd11df34481812e08005104cb974b22`)

## 3. Verbatim Lean 4 `#print axioms` Log (`18/18` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 12/12 PASS`, `negative_controls: 12`, proving non-vacuity and explicit non-closure boundaries): `neg_ctrl_01_phys570_nl_lambda_1_fails`, `neg_ctrl_02_L16_k2_a0_lambda_1_fails`, `neg_ctrl_03_large_chair_remainder_fails`, `neg_ctrl_04_large_bent8_remainder_fails`, `neg_ctrl_05_large_copl_2plaq_fails`, `neg_ctrl_06_noncontractive_r_eq_1_fails`, `neg_ctrl_07_zero_margin_al_eq_1_fails`, `neg_ctrl_08_understated_mq_fails`, `neg_ctrl_09_negative_am_fails`, `neg_ctrl_10_wrong_multiplicities_false`, `neg_ctrl_11_L32_b570_k3_a50_12op_outside_604x`, and `neg_ctrl_12_L32_b570_k3_a50_12op_lambda_1_fails`.

Verified on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/SU3Balaban12OpRemainderLaw.lean`, SHA-256 `488c92c78123dc63c63a3b3e8a416607e03ce5f71731f46f482dbb077bd435e9`, `607` lines, `18/18` = `6` pos + `12` `neg_ctrl_*`, `3/18` zero-axiom `[]`, `14/18` `[propext]`, `1/18` `[propext, Quot.sound]`, `0` errors, `0` warnings):

```text
'SU3Balaban12OpRemainderLaw.su3_12op_hypercubic_link_combinatorics' does not depend on any axioms
'SU3Balaban12OpRemainderLaw.su3_o12_binomial_dominance_conservative' depends on axioms: [propext, Quot.sound]
'SU3Balaban12OpRemainderLaw.su3_12op_phys570_plus_nl_budget_sub604x' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.su3_12op_live_L16_b570_k2_a0_and_a50' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.su3_12op_live_L32_b570_k2_a0_and_k3_a50' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.su3_12op_live_L32_b600_k3_a50' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_01_phys570_nl_lambda_1_fails' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_02_L16_k2_a0_lambda_1_fails' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_03_large_chair_remainder_fails' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_04_large_bent8_remainder_fails' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_05_large_copl_2plaq_fails' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_06_noncontractive_r_eq_1_fails' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_07_zero_margin_al_eq_1_fails' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_08_understated_mq_fails' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_09_negative_am_fails' does not depend on any axioms
'SU3Balaban12OpRemainderLaw.neg_ctrl_10_wrong_multiplicities_false' does not depend on any axioms
'SU3Balaban12OpRemainderLaw.neg_ctrl_11_L32_b570_k3_a50_12op_outside_604x' depends on axioms: [propext]
'SU3Balaban12OpRemainderLaw.neg_ctrl_12_L32_b570_k3_a50_12op_lambda_1_fails' depends on axioms: [propext]
```
