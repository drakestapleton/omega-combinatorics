# omega-inspector Audit Receipt: Paper #284 (`char0_ternary_dyadic_structured_fmm_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_char0_ternary_dyadic_structured_fmm_lean4.om`):** `rc=0` `CLEAN` (`functions=110`, `edges=280`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_char0_ternary_dyadic_structured_fmm_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave4/src/om_f3_dyadic_collider.om`):** `rc=0` `CLEAN` (`functions=67`, `edges=113`, `max_regs=15`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave4/src/om_hensel3_dyadic_lifter.om`):** `rc=0` `CLEAN` (`functions=70`, `edges=100`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Capsule Verification (`paper/char0_ternary_dyadic_structured_fmm_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x71005f544ea174ab`, `root_digest=0x26b5e6a137089fba`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `0152f41f202b8250b3f9a04ed7d3d60c8cebb786b9098702ea828631200a481f` (`TOTAL_BRENT_TRIPLES=4791`, `MATH_NEG_CTRLS=12`, `WITNESS_HASH=0xa7db0766e75e5829`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24802784` (https://zenodo.org/records/24802784, HTTP 200 OK; concept `10.5281/zenodo.24802783`).
- **GPU Scope:** `NOT_RUN` (DGX Spark Grace CPU cores 0--5 characteristic-3 dyadic flip-graph collider and 3-adic Hensel strict-dyadic lifter; see companion Paper #277 at https://zenodo.org/records/24793763 and Paper #283 at https://zenodo.org/records/24802118 for live tensor-core verification of companion ring-valid FMM schemes).

## Lean 4.36.0 Verification (`proofs/Char0TernaryDyadicStructuredFmm.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 12` (`neg_ctrl_one_third_not_dyadic`, `neg_ctrl_st2_z_drop0`, `neg_ctrl_ss2_dy_drop0`, `neg_ctrl_st3_dy_drop0`, `neg_ctrl_uk3_dy_drop0`, `neg_ctrl_sk3_dy_drop0`, `neg_ctrl_wt3_dy_drop0`, `neg_ctrl_gt3_dy_drop0`, `neg_ctrl_ug3_dy_drop0`, `neg_ctrl_st4_dy_drop0`, `neg_ctrl_ut4_dy_drop0`, `neg_ctrl_uu4_dy_drop0`)
- `negative_controls: 12` (all 12 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 121 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 (41 s, 0 warnings): exact dyadic impossibility of 1/3 in binary IEEE-754 (neg_ctrl_one_third_not_dyadic: 3*m != 2^k), ZERO-axiom ([]) kernel-checked exact characteristic-0 verification of 11 Ternary-Z and Strict-Dyadic Z[1/2^k] schemes (st_2<=4, ss_2<=5 -1 vs Z, st_3<=10 -1 vs Z, uk_3<=10 -1 vs Z, sk_3<=11, wt_3<=11, gt_3<=17, ug_3<=17, st_4<=20 -2 vs Z matching Q=20 with zero 1/3, ut_4<=19, uu_4<=19; 4,791 Brent triples), and 11 ZERO-axiom drop-term-0 controls.`

```text
'Char0TernaryDyadicStructuredFmm.neg_ctrl_one_third_not_dyadic' depends on axioms: [propext, Quot.sound]
'Char0TernaryDyadicStructuredFmm.st2_z_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.ss2_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.st3_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.uk3_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.sk3_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.wt3_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.gt3_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.ug3_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.st4_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.ut4_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.uu4_dy_char0_ok' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_st2_z_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_ss2_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_st3_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_uk3_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_sk3_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_wt3_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_gt3_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_ug3_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_st4_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_ut4_dy_drop0' does not depend on any axioms
'Char0TernaryDyadicStructuredFmm.neg_ctrl_uu4_dy_drop0' does not depend on any axioms
```
