# omega-inspector Audit Receipt: Paper #281 (`f2eps_border_rank_championship_n345_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_f2eps_border_rank_championship_n345_lean4.om`):** `rc=0` `CLEAN` (`functions=131`, `edges=281`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_f2eps_border_rank_championship_n345_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave3/src/om_f2eps_border_collider_v2.om`):** `rc=0` `CLEAN` (`functions=64`, `edges=104`, `max_regs=15`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Capsule Verification (`paper/f2eps_border_rank_championship_n345_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xdb9692b29d24959a`, `root_digest=0x64d5352732333637`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `3ba443bdc67c5405669ab61e4b5950a9181dbcac3bd9ac6292bc83033ef61ac6` (`TOTAL_BORDER_TRIPLES=18393`, `MATH_NEG_CTRLS=21`, `WITNESS_HASH=0x52ac3969e2fd7d4b`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24801415` (https://zenodo.org/records/24801415, HTTP 200 OK; concept `10.5281/zenodo.24801414`).
- **GPU Scope:** `NOT_RUN` (DGX Spark Grace CPU cores 0--9 64-bit bit-sliced $\mathbb{F}_2[\varepsilon]/(\varepsilon^2)$ v2 border-rank flip-graph collider; see companion Paper #277 at https://zenodo.org/records/24793763 for the live tensor-core verification of ring-valid structured FMM schemes).

## Lean 4.36.0 Verification (`proofs/F2EpsBorderRankChampionship.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 21` (`neg_ctrl_ug3_drop0`, `neg_ctrl_ul3_drop0`, `neg_ctrl_us3_drop0`, `neg_ctrl_ut3_drop0`, `neg_ctrl_uu3_drop0`, `neg_ctrl_kt3_drop0`, `neg_ctrl_sk3_drop0`, `neg_ctrl_wt3_drop0`, `neg_ctrl_ww3_drop0`, `neg_ctrl_sw3_drop0`, `neg_ctrl_sg3_drop0`, `neg_ctrl_ss4_drop0`, `neg_ctrl_kk4_drop0`, `neg_ctrl_uk4_drop0`, `neg_ctrl_uu4_drop0`, `neg_ctrl_ut4_drop0`, `neg_ctrl_st5_drop0`, `neg_ctrl_uu5_drop0`, `neg_ctrl_ut5_drop0`, `neg_ctrl_ug3_c0_only_fails`, `neg_ctrl_ul3_c0_only_fails`)
- `negative_controls: 21` (all 21 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 296 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 (98 s, 0 warnings): exact F_2[eps]/(eps^2) v2 move invariance (same-level flips, bidirectional cross-level nilpotent flips, eps-axis shifts, zero-sum pair injection, eps^2=0 annihilation, 3-axis plus-transitions), universal lifting to F[eps]/(eps^2) for every char-2 ring F, kernel-checked err0=0 & err1=0 verification of 19 n=3,4,5 witnesses (18,393 border triples, 11 strict beats below ISSAC 2026 Z/Q exact ranks), and 21 broken-model controls.`

```text
'F2EpsBorderRankChampionship.DualF2.same_level_flip_invariance' depends on axioms: [propext]
'F2EpsBorderRankChampionship.DualF2.cross_level_nilpotent_flip_invariance' depends on axioms: [propext]
'F2EpsBorderRankChampionship.DualF2.cross_level_nilpotent_flip_dual_invariance' depends on axioms: [propext]
'F2EpsBorderRankChampionship.DualF2.eps_axis_shift_invariance' depends on axioms: [propext]
'F2EpsBorderRankChampionship.DualF2.eps_sq_term_annihilation' depends on axioms: [propext]
'F2EpsBorderRankChampionship.DualF2.plus_move_axis0_invariance' depends on axioms: [propext]
'F2EpsBorderRankChampionship.DualF2.plus_move_axis1_invariance' depends on axioms: [propext]
'F2EpsBorderRankChampionship.DualF2.plus_move_axis2_invariance' depends on axioms: [propext]
'F2EpsBorderRankChampionship.lift_dualF2_border_to_field' depends on axioms: [propext]
'F2EpsBorderRankChampionship.ug3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.ul3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.us3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.ut3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.uu3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.kt3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.sk3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.wt3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.ww3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.sw3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.sg3_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.ss4_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.kk4_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.uk4_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.uu4_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.ut4_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.st5_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.uu5_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.ut5_border_ok' depends on axioms: [propext]
'F2EpsBorderRankChampionship.neg_ctrl_ug3_drop0' depends on axioms: [propext]
'F2EpsBorderRankChampionship.neg_ctrl_ul3_drop0' depends on axioms: [propext]
'F2EpsBorderRankChampionship.neg_ctrl_ss4_drop0' depends on axioms: [propext]
'F2EpsBorderRankChampionship.neg_ctrl_kk4_drop0' depends on axioms: [propext]
'F2EpsBorderRankChampionship.neg_ctrl_st5_drop0' depends on axioms: [propext]
'F2EpsBorderRankChampionship.neg_ctrl_ug3_c0_only_fails' depends on axioms: [propext]
```
