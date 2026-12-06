# omega-inspector Audit Receipt: Paper #277 (`universal_structured_fmm_bounds_dual_dichotomy_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_universal_structured_fmm_bounds_dual_dichotomy_lean4.om`):** `rc=0` `CLEAN` (`functions=57`, `edges=120`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_universal_structured_fmm_bounds_dual_dichotomy_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_f4_frontier/src/structured_fmm_gb10_hmma.om`):** `rc=0` `CLEAN` (`max_regs=13`, `reg_over=0`, `param_over6=0`)
- **Capsule Verification (`paper/universal_structured_fmm_bounds_dual_dichotomy_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x1d2fd5409a896d12`, `root_digest=0x22b01b9dbb758a96`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `3affa6f551e3b1698b93f613d773c576dbe7665c7a6447fda3092e5cbb27768e` (`TOTAL_DISTINCT_PAIRS=338826`, `TOTAL_SCHEME_PAIR_EVALS=338826`, `MATH_NEG_CTRLS=6`, `WITNESS_HASH=0x48800dfd7e013ef3`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24793763` (https://zenodo.org/records/24793763, HTTP 200 OK; concept `10.5281/zenodo.24793762`).
- **GPU Scope:** `FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`, `payload_bytes=8388608`, `gemm_shape=1024x1024x1024_BF16_HMMA16816`, `fault=0x0`, `PID_PRE=59200`, `PID_POST=59200`, `NVIDIA_MODS=0`, `XID_PRE=0`, `XID_POST=0`, `XID_DELTA=0`, `RC=0`):
  - `st2_ring_R4_B256` (`512x512x512`, `2,097,152 B`): `dense_gpu_us=1660`, `fmm_gpu_us=1558`, `diffs=0`, `tamper_diffs=64912`
  - `st2_ring_R4_B512` (`1024x1024x1024`, `8,388,608 B`): `dense_gpu_us=2797`, `fmm_gpu_us=3910`, `diffs=0`, `tamper_diffs=260436`
  - `kk3_skew_R9_B128` (`384x384x384`, `1,179,648 B`): `dense_gpu_us=634`, `fmm_gpu_us=1025`, `diffs=0`, `tamper_diffs=16089`

## Lean 4.36.0 Verification (`proofs/UniversalStructuredFmmDualDichotomy.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 8` (`neg_ctrl_st2_rank3`, `neg_ctrl_kk3_f3_rank8`, `neg_ctrl_kk3_f4_rank7`, `neg_ctrl_sg2_rank5`, `neg_ctrl_kg2_rank3`, `neg_ctrl_ut2_rank3`, `neg_ctrl_sk2_rank2`, `neg_ctrl_wt2_rank3`)
- `negative_controls: 8` (all 8 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 93 public theorems covering universal quadratic lower-bound recurrences (ss_n, sg_n, kg_n, kk_n), strict characteristic-2 separation kk_3 (char=2 => 8 via tr(AB)=0 vs char!=2 => 9), universal ring-valid st_2=4, D=diag(1,-1) n=2 isomorphisms, complete all-fields n=2 atlas, and 8 broken-model negative controls.`

```text
'UniversalStructuredFmmDualDichotomy.ss_quad_recurrence' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.sg_quad_recurrence' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.kg_quad_recurrence' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.kk_quad_recurrence' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.kk_n_trace_zero_char2' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.kk3_exact_rank_char2' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.kk3_exact_rank_char_ne2' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.st2_exact_rank_all_fields' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.sw2_rank_iff_ss2' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.ww2_rank_iff_ss2' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.wt2_rank_iff_st2' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.wg2_rank_iff_sg2' depends on axioms: [propext, Quot.sound]
'UniversalStructuredFmmDualDichotomy.neg_ctrl_st2_rank3' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.neg_ctrl_kk3_f3_rank8' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.neg_ctrl_kk3_f4_rank7' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.neg_ctrl_sg2_rank5' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.neg_ctrl_kg2_rank3' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.neg_ctrl_ut2_rank3' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.neg_ctrl_sk2_rank2' depends on axioms: [propext, Classical.choice, Quot.sound]
'UniversalStructuredFmmDualDichotomy.neg_ctrl_wt2_rank3' depends on axioms: [propext, Classical.choice, Quot.sound]
```
