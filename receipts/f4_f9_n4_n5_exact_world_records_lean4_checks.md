# omega-inspector Audit Receipt: Paper #282 (`f4_f9_n4_n5_exact_world_records_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_f4_f9_n4_n5_exact_world_records_lean4.om`):** `rc=0` `CLEAN` (`functions=92`, `edges=166`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_f4_f9_n4_n5_exact_world_records_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave3/src/om_f4_flip_collider_v3.om`):** `rc=0` `CLEAN` (`functions=98`, `edges=206`, `max_regs=15`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Capsule Verification (`paper/f4_f9_n4_n5_exact_world_records_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x689f9b9e5529baac`, `root_digest=0x5b20e2b2c32f1cb2`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `f993400cd21b09240c4f85de47a532161bad4b4c75fd64a047370fb4fd1dabd5` (`TOTAL_BRENT_TRIPLES=13857`, `MATH_NEG_CTRLS=10`, `WITNESS_HASH=0xbfde2cd0d8080e24`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24801550` (https://zenodo.org/records/24801550, HTTP 200 OK; concept `10.5281/zenodo.24801549`).
- **GPU Scope:** `NOT_RUN` (DGX Spark Grace CPU cores 10, 12--19 warm-start 64-bit bit-sliced $\mathbb{F}_4$ v3 and 4-bitplane $\mathbb{F}_9 = \mathbb{F}_3[i]$ flip-graph colliders; see companion Paper #277 at https://zenodo.org/records/24793763 for the live tensor-core verification of ring-valid structured FMM schemes).

## Lean 4.36.0 Verification (`proofs/F4F9N4N5ExactWorldRecords.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 10` (`neg_ctrl_ss5_drop0`, `neg_ctrl_ss4_drop0`, `neg_ctrl_ss4_proj_f2`, `neg_ctrl_sk4_drop0`, `neg_ctrl_sk4_proj_f2`, `neg_ctrl_sg4_drop0`, `neg_ctrl_kg4_drop0`, `neg_ctrl_kk4_drop0`, `neg_ctrl_wt4_f9_drop0`, `neg_ctrl_wt4_f9_zi_lift_fails`)
- `negative_controls: 10` (all 10 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 159 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 (72 s, 0 warnings): non-tautological universal char-2 equivalences ww_n = sw_n = ss_n and wg_n = sg_n for all n, kernel-checked exact witnesses ss_5<=63 (proving ww_5<=63 -5 vs ISSAC Q/Z=68 and sw_5<=63 -1 vs ISSAC Q/Z=64), genuine-F_4 ss_4<=33 (ww_4<=33, sw_4<=33 -2 vs Z=35), genuine-F_4 sk_4<=26 (-1 vs Wave-2, ties Z=26), sg_4=wg_4<=40, kg_4<=36, kk_4<=22, F_9 wt_4<=27 with explicit Z[i] lift obstruction, and 10 broken-model controls (13,857 Brent triples).`

```text
'F4F9N4N5ExactWorldRecords.evalF4_embedF2' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.sw_char2_eq_ss_all_n' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.ww_char2_eq_ss_all_n' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.wg_char2_eq_sg_all_n' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.ss5_f2_brent_ok' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.ss5_ww5_beats_issac_q68' does not depend on any axioms
'F4F9N4N5ExactWorldRecords.ss5_sw5_beats_issac_q64' does not depend on any axioms
'F4F9N4N5ExactWorldRecords.ss4_f4_brent_ok' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.ww4_f4_brent_ok' depends on axioms: [propext, Quot.sound]
'F4F9N4N5ExactWorldRecords.sw4_f4_brent_ok' depends on axioms: [propext, Quot.sound]
'F4F9N4N5ExactWorldRecords.sk4_f4_brent_ok' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.sg4_f2_brent_ok' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.kg4_f2_brent_ok' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.kk4_f2_brent_ok' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.wt4_f9_brent_ok' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_ss5_drop0' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_ss4_drop0' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_ss4_proj_f2' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_sk4_drop0' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_sk4_proj_f2' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_sg4_drop0' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_kg4_drop0' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_kk4_drop0' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_wt4_f9_drop0' depends on axioms: [propext]
'F4F9N4N5ExactWorldRecords.neg_ctrl_wt4_f9_zi_lift_fails' depends on axioms: [propext]
```
