# omega-inspector Audit Receipt: Paper #279 (`f2eps_border_rank_collider_structured_fmm_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_f2eps_border_rank_collider_structured_fmm_lean4.om`):** `rc=0` `CLEAN` (`functions=63`, `edges=122`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_f2eps_border_rank_collider_structured_fmm_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave2/src/om_f2eps_border_collider.om`):** `rc=0` `CLEAN` (`functions=63`, `max_regs=15`, `reg_over=0`, `param_over6=0`)
- **Capsule Verification (`paper/f2eps_border_rank_collider_structured_fmm_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x426b97a2ad3d961d`, `root_digest=0xc561834b86fcd82b`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `96dba4e1d52fa833a1b39ea43ed2fb95acb59fe13ecd5920aa41221ded8a9931` (`TOTAL_BORDER_TRIPLES=2548`, `MATH_NEG_CTRLS=8`, `WITNESS_HASH=0x0dc1654d0f4e31ee`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24800319` (https://zenodo.org/records/24800319, HTTP 200 OK; concept `10.5281/zenodo.24800318`).
- **GPU Scope:** `NOT_RUN` (20-core DGX Spark Grace CPU 64-bit bit-sliced $\mathbb{F}_2[\varepsilon]/(\varepsilon^2)$ border-rank flip-graph search up to `31.9M` flips/s; see companion Paper #277 at https://zenodo.org/records/24793763 for the live tensor-core verification of ring-valid structured FMM schemes).

## Lean 4.36.0 Verification (`proofs/F2EpsBorderRankStructuredFmm.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 9` (`neg_ctrl_gt3_drop0`, `neg_ctrl_uk3_drop0`, `neg_ctrl_ss2_drop0`, `neg_ctrl_st3_drop0`, `neg_ctrl_ss3_drop0`, `neg_ctrl_kg3_drop0`, `neg_ctrl_st4_drop0`, `neg_ctrl_gt3_bitflip`, `neg_ctrl_uk3_c0_only_fails`)
- `negative_controls: 9` (all 9 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 108 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 (11.32 s, 0 warnings): exact F_2[eps]/(eps^2) ring & move invariance (same-level flips, cross-level nilpotent flips, eps-axis shifts, zero-sum pair injection, eps^2=0 annihilation), universal lifting to F[eps]/(eps^2) for every char-2 field F, kernel-checked err0=0 & err1=0 verification of gt_3<=15 (<17 Q/Z), uk_3<=9 (<10 Q, <11 F_2), ss_2<=5, st_3<=10, ss_3<=14, kg_3<=14, st_4<=20, kk_3<=8, and 9 broken-model controls.`

```text
'F2EpsBorderRankStructuredFmm.DualF2.same_level_flip_invariance' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.DualF2.cross_level_nilpotent_flip_invariance' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.DualF2.eps_axis_shift_invariance' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.DualF2.eps_sq_term_annihilation' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.lift_dualF2_border_to_field' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.gt3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.uk3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.ss2_border_ok' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.st3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.ss3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.kg3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.st4_border_ok' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.kk3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_gt3_drop0' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_uk3_drop0' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_ss2_drop0' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_st3_drop0' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_ss3_drop0' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_kg3_drop0' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_st4_drop0' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_gt3_bitflip' depends on axioms: [propext]
'F2EpsBorderRankStructuredFmm.neg_ctrl_uk3_c0_only_fails' depends on axioms: [propext]
```
