# omega-inspector Audit Receipt: Paper #285 (`qeps_apa_bf16_fp32_border_rank_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_qeps_apa_bf16_fp32_border_rank_lean4.om`):** `rc=0` `CLEAN` (`functions=93`, `edges=270`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_qeps_apa_bf16_fp32_border_rank_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave4/src/om_zeps_border_collider.om`):** `rc=0` `CLEAN` (`functions=90`, `edges=154`, `max_regs=12`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave4/src/om_zeps_border_collider_v2.om`):** `rc=0` `CLEAN` (`functions=93`, `edges=160`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Capsule Verification (`paper/qeps_apa_bf16_fp32_border_rank_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xee08707bae107869`, `root_digest=0xb8209a2f0da0d7a5`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `3ce616baa5585fea1728f05643351ae9c67c5f319cef46a5ecc98fbb278f7434` (`TOTAL_APA_TRIPLES=1620`, `MATH_NEG_CTRLS=9`, `WITNESS_HASH=0x08e457f6968ce115`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24803176` (https://zenodo.org/records/24803176, HTTP 200 OK; concept `10.5281/zenodo.24803175`).
- **GPU Scope:** `NOT_RUN` (DGX Spark Grace CPU cores 6--11 characteristic-0 $\mathbb{Z}[\varepsilon]/(\varepsilon^2)$ Dyadic-$\varepsilon$ APA flip-graph colliders; see companion Paper #277 at https://zenodo.org/records/24793763 and Paper #283 at https://zenodo.org/records/24802118 for live tensor-core verification of companion ring-valid FMM schemes).

## Lean 4 Verification (`proofs/QEpsAPABorderRankStructuredFmm.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 9` (`neg_ctrl_uu3_drop0`, `neg_ctrl_ut3_drop0`, `neg_ctrl_uk3_drop0`, `neg_ctrl_us3_drop0`, `neg_ctrl_st3_drop0`, `neg_ctrl_sk3_drop0`, `neg_ctrl_ul3_drop0`, `neg_ctrl_uu3_c0_only_fails`, `neg_ctrl_uk3_c0_only_fails`)
- `negative_controls: 9` (all 9 broken-model negative controls refuted/verified in Lean 4 kernel, proving non-vacuity)
- `non_vacuity: Proves 95 public theorems in zero-Mathlib, zero-Classical.choice Lean 4 (0 warnings): exact Z[eps]/(eps^2) ring & signed move invariance, exact dyadic-eps expansion at eps=2^-k, ZERO-axiom ([]) kernel-checked verification of 7 char-0 APA witnesses (1,620 triples; 4 strict beats below ISSAC 2026 Q ranks: uu_3<=9, ut_3<=9, uk_3<=9, us_3<=13, plus st_3<=10, sk_3<=11, ul_3<=13) with exact maxc and e2/e3 residual bounds, and 9 ZERO-axiom broken-model controls.`

```text
'QEpsAPABorderRankStructuredFmm.DualInt.eps_sq_zero' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.DualInt.zero_sum_pair_injection' depends on axioms: [propext, Quot.sound]
'QEpsAPABorderRankStructuredFmm.DualInt.eps_axis_shift_invariance' depends on axioms: [propext]
'QEpsAPABorderRankStructuredFmm.DualInt.eps_sq_term_annihilation' depends on axioms: [propext]
'QEpsAPABorderRankStructuredFmm.DualInt.same_level_flip_invariance_pos' depends on axioms: [propext, Quot.sound]
'QEpsAPABorderRankStructuredFmm.DualInt.cross_level_nilpotent_flip_invariance' depends on axioms: [propext, Quot.sound]
'QEpsAPABorderRankStructuredFmm.DualInt.cross_level_nilpotent_flip_dual_invariance' depends on axioms: [propext, Quot.sound]
'QEpsAPABorderRankStructuredFmm.DualInt.dyadic_apa_exact_expansion' depends on axioms: [propext, Quot.sound]
'QEpsAPABorderRankStructuredFmm.uu3_zeps_ok' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.uu3_zeps_maxc' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.ut3_zeps_ok' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.ut3_zeps_maxc' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.uk3_zeps_ok' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.uk3_zeps_maxc' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.us3_zeps_ok' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.us3_zeps_maxc' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.st3_zeps_ok' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.st3_zeps_maxc' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.sk3_zeps_ok' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.sk3_zeps_maxc' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.ul3_zeps_ok' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.ul3_zeps_maxc' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_uu3_drop0' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_ut3_drop0' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_uk3_drop0' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_us3_drop0' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_st3_drop0' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_sk3_drop0' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_ul3_drop0' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_uu3_c0_only_fails' does not depend on any axioms
'QEpsAPABorderRankStructuredFmm.neg_ctrl_uk3_c0_only_fails' does not depend on any axioms
```
