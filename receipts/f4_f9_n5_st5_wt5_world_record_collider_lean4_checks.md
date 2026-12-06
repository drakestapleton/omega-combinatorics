# omega-inspector Audit Receipt: Paper #280 (`f4_f9_n5_st5_wt5_world_record_collider_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_f4_f9_n5_st5_wt5_world_record_collider_lean4.om`):** `rc=0` `CLEAN` (`functions=70`, `edges=128`, `max_regs=12`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_f4_f9_n5_st5_wt5_world_record_collider_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave2/src/om_f4_flip_collider_v2.om`):** `rc=0` `CLEAN` (`functions=93`, `edges=199`, `max_regs=15`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave2/src/om_f9_flip_collider.om`):** `rc=0` `CLEAN` (`functions=82`, `edges=149`, `max_regs=15`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Capsule Verification (`paper/f4_f9_n5_st5_wt5_world_record_collider_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xb4bddf256e24f0eb`, `root_digest=0x5fe1260d5ac3d767`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `435a3f14b2a09ee028896fab08017901bf50dac5672b4005dc8961597ffd2dd3` (`TOTAL_BRENT_TRIPLES=4050`, `MATH_NEG_CTRLS=7`, `WITNESS_HASH=0x7ff7f368025bd602`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24800938` (https://zenodo.org/records/24800938, HTTP 200 OK; concept `10.5281/zenodo.24800937`).
- **GPU Scope:** `NOT_RUN` (20-core DGX Spark Grace CPU 64-bit bit-sliced $\mathbb{F}_4$ v2 and 4-bitplane $\mathbb{F}_9 = \mathbb{F}_3[i]$ flip-graph colliders; see companion Paper #277 at https://zenodo.org/records/24793763 for the live tensor-core verification of ring-valid structured FMM schemes).

## Lean 4.36.0 Verification (`proofs/F4F9N5StructuredFmmWorldRecords.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 8` (`neg_ctrl_st5_drop0`, `neg_ctrl_st5_bitflip`, `neg_ctrl_st5_proj_f2`, `neg_ctrl_kk3_f9_drop0`, `neg_ctrl_st3_f9_drop0`, `neg_ctrl_sk3_f9_drop0`, `neg_ctrl_wt3_f9_drop0`, `neg_ctrl_st3_f9_real_only_fails`)
- `negative_controls: 8` (all 8 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 83 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 (26.03 s, 0 warnings): universal char-2 collapse wt_n = st_n for all n (wt_char2_eq_st_all_n), kernel-checked 5x5 F_4 world record st_5 = wt_5 <= 35 (3,375 Brent triples; -4 below ISSAC 2026 F_2/Z=39, -5 below Q=40 and -9 below Z=44 for wt_5), F_9 = F_3[i] field axioms and flip-move invariance (F9.flip_move_invariance), kernel-checked F_9 witnesses kk_3<=9, st_3<=10, sk_3<=11, wt_3<=11 (675 Brent triples), and 8 broken-model controls.`

```text
'F4F9N5StructuredFmmWorldRecords.wt_char2_eq_st_all_n' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.st5_f4_brent_ok' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.wt5_f4_brent_ok' depends on axioms: [propext, Quot.sound]
'F4F9N5StructuredFmmWorldRecords.F9.flip_move_invariance' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.kk3_f9_brent_ok' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.st3_f9_brent_ok' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.sk3_f9_brent_ok' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.wt3_f9_brent_ok' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.neg_ctrl_st5_drop0' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.neg_ctrl_st5_bitflip' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.neg_ctrl_st5_proj_f2' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.neg_ctrl_kk3_f9_drop0' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.neg_ctrl_st3_f9_drop0' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.neg_ctrl_sk3_f9_drop0' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.neg_ctrl_wt3_f9_drop0' depends on axioms: [propext]
'F4F9N5StructuredFmmWorldRecords.neg_ctrl_st3_f9_real_only_fails' depends on axioms: [propext]
```
