# omega-inspector Audit Receipt: Paper #286 (`om_ozaki_fp32_bf16_hmma_fmm_stability_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_om_ozaki_fp32_bf16_hmma_fmm_stability_lean4.om`):** `rc=0` `CLEAN` (`functions=41`, `edges=74`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_om_ozaki_fp32_bf16_hmma_fmm_stability_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave4/src/om_fp32_bf16_fmm_audit.om`):** `rc=0` `CLEAN` (`functions=216`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `eager_bounds=0`, `call_cycles=0`)
- **Capsule Verification (`paper/om_ozaki_fp32_bf16_hmma_fmm_stability_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xd552193b745c59e8`, `root_digest=0x6595955da0f9547c`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `a525e318c391b29c8a4bc15803c65c4b03be445362cc30f0583afa9b167ce350` (`TOTAL_STABILITY_CHECKS=65622`, `MATH_NEG_CTRLS=7`, `WITNESS_HASH=0xf5e7e8684ec95426`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24803317` (https://zenodo.org/records/24803317, HTTP 200 OK; concept `10.5281/zenodo.24803316`).
- **GPU Scope:** `NOT_RUN` (Apple Silicon macOS and DGX Spark Grace CPU cores 16--19 bit-exact IEEE-754 `FP32`/`BF16`/`HMMA.16816` simulator and 227-scheme audit; see companion Paper #277 at https://zenodo.org/records/24793763 and Paper #283 at https://zenodo.org/records/24802118 for live tensor-core verification of companion ring-valid FMM schemes).

## Lean 4.36.0 Verification (`proofs/FP32BF16StructuredFmmStability.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 7` (`neg_ctrl_two_slice_not_exact`, `neg_ctrl_bf16_256_plus_1_drops_lsb`, `neg_ctrl_one_third_exact_false`, `neg_ctrl_unaligned_dot_exceeds_fp32`, `neg_ctrl_naive_apa_eps_zero`, `neg_ctrl_same_sign_no_cancel`, `neg_ctrl_buggy_ut_bound_rejects_k1`)
- `negative_controls: 7` (all 7 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 25 public theorems in zero-Mathlib Lean 4.36.0 (0 warnings, verified on both DGX Spark Lean 4.36.0 and MacBook Lean 4.32.2): exact BF16 RNE LSB absorption & tie-to-even, 16-element HMMA.16816 FP32 accumulator exactness, universal 3-slice signed BF16 Ozaki exactness for all 24-bit FP32 significands, non-dyadic 1/3 impossibility & optimal 1/512 BF16 bias, OM-Ozaki-FMM tile savings (2.00x-3.37x vs dense Ozaki-6), Bini-Lotti depth-d growth, antithetic & algebraic eps^1-split APA cancellation, and 7 broken-model controls.`

```text
'FP32BF16StructuredFmmStability.bf16_lsb_absorption_256_plus_1' does not depend on any axioms
'FP32BF16StructuredFmmStability.bf16_tie_even_258_plus_1' does not depend on any axioms
'FP32BF16StructuredFmmStability.bf16_absorption_witness_zero_diff' does not depend on any axioms
'FP32BF16StructuredFmmStability.bf16_product_exact_in_fp32_mantissa' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.bf16_16_dot_exact_in_fp32' does not depend on any axioms
'FP32BF16StructuredFmmStability.witness_0x3f800101_three_slices' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.three_slice_bf16_exact_fp32' depends on axioms: [propext, Classical.choice, Quot.sound]
'FP32BF16StructuredFmmStability.three_slice_tail_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'FP32BF16StructuredFmmStability.one_third_not_dyadic' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.bf16_one_third_bias_exact' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.dyadic_rational_exact_bf16' depends on axioms: [propext]
'FP32BF16StructuredFmmStability.om_ozaki_fmm_tile_savings' does not depend on any axioms
'FP32BF16StructuredFmmStability.bini_lotti_depth_d_growth' does not depend on any axioms
'FP32BF16StructuredFmmStability.apa_eps_antithetic_cancellation' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.omega_algebraic_split_zero_eps_error' does not depend on any axioms
'FP32BF16StructuredFmmStability.neg_ctrl_two_slice_not_exact' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.neg_ctrl_bf16_256_plus_1_drops_lsb' does not depend on any axioms
'FP32BF16StructuredFmmStability.neg_ctrl_one_third_exact_false' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.neg_ctrl_unaligned_dot_exceeds_fp32' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.neg_ctrl_naive_apa_eps_zero' does not depend on any axioms
'FP32BF16StructuredFmmStability.neg_ctrl_same_sign_no_cancel' depends on axioms: [propext, Quot.sound]
'FP32BF16StructuredFmmStability.neg_ctrl_buggy_ut_bound_rejects_k1' does not depend on any axioms
```
