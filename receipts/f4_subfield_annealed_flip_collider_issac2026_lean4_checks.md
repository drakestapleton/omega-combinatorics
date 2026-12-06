# omega-inspector Audit Receipt: Paper #278 (`f4_subfield_annealed_flip_collider_issac2026_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_f4_subfield_annealed_flip_collider_issac2026_lean4.om`):** `rc=0` `CLEAN` (`functions=57`, `edges=104`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_f4_subfield_annealed_flip_collider_issac2026_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_f4_frontier/src/om_{f4,f2,f3}_flip_collider.om`):** all `rc=0` `CLEAN` (`max_regs=15`, `reg_over=0`, `param_over6=0`)
- **Capsule Verification (`paper/f4_subfield_annealed_flip_collider_issac2026_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x76040bdb178fdebe`, `root_digest=0x280682427cf0f999`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `7984b58d700ecd7a2fef59068d2e1c275d1522cefac23dbd695ba6c07e123512` (`TOTAL_BRENT_TRIPLES=1657`, `MATH_NEG_CTRLS=7`, `WITNESS_HASH=0xcd47f74986f3ca64`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24794388` (https://zenodo.org/records/24794388, HTTP 200 OK; concept `10.5281/zenodo.24794387`).
- **GPU Scope:** `NOT_RUN` (20-core DGX Spark Grace CPU 64-bit bit-sliced $\mathbb{F}_4/\mathbb{F}_2/\mathbb{F}_3$ flip-graph search at `9.86M` flips/s; see companion Paper #277 at https://zenodo.org/records/24793763 for the live tensor-core verification of ring-valid structured FMM schemes).

## Lean 4.36.0 Verification (`proofs/F4SubfieldFlipColliderISSAC2026.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 8` (`neg_ctrl_ss2_drop0`, `neg_ctrl_st3_drop0`, `neg_ctrl_ss3_drop0`, `neg_ctrl_st4_drop0`, `neg_ctrl_kk3_drop0`, `neg_ctrl_ss3_bitflip`, `neg_ctrl_ss3_proj_f2`, `neg_ctrl_st4_proj_f2`)
- `negative_controls: 8` (all 8 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 96 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 (8.60 s): exact F_4 field & bit-sliced flip/plus/dep3 invariance, universal lifting to every char-2 field containing w^2+w+1=0 (F_{4^k} and F_2-bar), kernel-checked Brent verification of all five Wave-1 F_4 breakthroughs (ss_2=5, st_3=10, ss_3=ww_3=sw_3=14, st_4=20, kk_3=8), ISSAC 2026 Eq. (5) improvements, and 8 broken-model controls.`

```text
'F4SubfieldFlipColliderISSAC2026.F4.flip_move_invariance' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.F4.plus_move_invariance' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.F4.dep3_compression_invariance' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.lift_f4_brent_to_field' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.ss2_f4_brent_ok' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.st3_f4_brent_ok' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.ss3_f4_brent_ok' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.ww3_f4_brent_ok' depends on axioms: [propext, Quot.sound]
'F4SubfieldFlipColliderISSAC2026.sw3_f4_brent_ok' depends on axioms: [propext, Quot.sound]
'F4SubfieldFlipColliderISSAC2026.st4_f4_brent_ok' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.kk3_f4_brent_ok' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.neg_ctrl_ss2_drop0' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.neg_ctrl_st3_drop0' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.neg_ctrl_ss3_drop0' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.neg_ctrl_st4_drop0' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.neg_ctrl_kk3_drop0' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.neg_ctrl_ss3_bitflip' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.neg_ctrl_ss3_proj_f2' depends on axioms: [propext]
'F4SubfieldFlipColliderISSAC2026.neg_ctrl_st4_proj_f2' depends on axioms: [propext]
```
