# `omega-inspector` & 3-Node Capsule Verification Receipt — Paper #283 (`gb10_batched_48sm_fmm_hmma_speedup_lean4`)

- **Author:** Stapleton, M. Drake (`ORCID 0009-0002-6890-7111`)
- **Date:** 2026-12-03
- **GPU Scope:** `scope=FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`, `payload_bytes=536870912`, `gemm_shape=3072x4096x6144_BF16_HMMA16816`, `fault=0x00000000`, `XID_DELTA=0`, `NVIDIA_MODS=0`)

## 1. Static `omega-inspector scan --strict --json` Checks
- `experiments/gb10_batched_fmm/src/gb10_batched_fmm.om`: `rc=0 CLEAN` (`functions=74, edges=209, max_regs=13, reg_over=0, param_over6=0, unbounded_while=0, call_cycles=0, zeon_retry_trap=0`)
- `experiments/gb10_batched_fmm/src/gb10_batched_fmm_verify.om`: `rc=0 CLEAN` (`functions=40, edges=65, max_regs=13, reg_over=0, param_over6=0, unbounded_while=0, call_cycles=0, zeon_retry_trap=0`)
- `src/omsci_gb10_batched_48sm_fmm_hmma_speedup_lean4.om`: `rc=0 CLEAN` (`functions=33, edges=61, max_regs=11, reg_over=0, param_over6=0, unbounded_while=0, call_cycles=0, zeon_retry_trap=0`)
- `src/omsci_gb10_batched_48sm_fmm_hmma_speedup_lean4_publish.om`: `rc=0 CLEAN`

## 2. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- **Capsule:** `paper/gb10_batched_48sm_fmm_hmma_speedup_lean4.omp`
- **Apple Silicon macOS (`a64macos`):** `4baa9930874d4ef3a1bc73814986833adf7a852ad45d300ec1986dafbc1f9b32`
- **DGX Spark Grace (`aarch64` Linux):** `4baa9930874d4ef3a1bc73814986833adf7a852ad45d300ec1986dafbc1f9b32`
- **Raspberry Pi 5 `hub` (`aarch64` Linux):** `4baa9930874d4ef3a1bc73814986833adf7a852ad45d300ec1986dafbc1f9b32`
- **Goldilocks `X0`:** `0x9183f3738fbb8a1d` | **`ROOT`:** `0x1e66e15aeab0bd29`
- **`omega-inspector verify-capsule`:** `rc=0 PASS`; 1-bit tamper at byte 192: `rc=61 FAIL`

## 3. Standalone Lean 4.36.0 Verification
- **File:** `proofs/BatchedFmmGpuSchedule.lean` (`SHA-256: fdf03108a94937157d19b99f6303392fd1b5180c25a6c48a8ecb8dd9b2cd9629`)
- **Result:** `LEAN_EXIT=0`, `0 sorry`, `0 native_decide`, zero Mathlib, zero `Classical.choice`, `axioms: [propext, Quot.sound]`, `7` main theorems.
- **Broken-Model Negative Controls:** `broken_model_controls: 4` (`negative_controls: 4` literal `neg_ctrl_*` broken-model theorems refuted by Lean 4.36.0):
  1. `BatchedFmmGpuSchedule.neg_ctrl_dropped_product_breaks_identity`
  2. `BatchedFmmGpuSchedule.neg_ctrl_grid_stride_skip_misses_tile`
  3. `BatchedFmmGpuSchedule.neg_ctrl_sign_flip_breaks_post`
  4. `BatchedFmmGpuSchedule.neg_ctrl_bf16_257_loses_lsb`
