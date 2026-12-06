# omega-inspector Audit Receipt: Paper #272 (`fmm_zt_silicon_lowering_grace20_neon_gb10_hmma_lean4`)

- **Date:** 2026-12-03
- **Static Scan (`src/omsci_fmm_zt_silicon_lowering_grace20_neon_gb10_hmma_lean4.om`):** `rc=0` `CLEAN` (`functions=33`, `edges=61`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/fmm_silicon_lowering/src/*.om`):** `4/4` `rc=0` `CLEAN` (`emit_fmm_neon_ir.om`, `fmm_grace20_coord.om`, `fmm_int64_block_verify.om`, `fmm_gb10_block_hmma.om`)
- **Capsule Verification (`paper/fmm_zt_silicon_lowering_grace20_neon_gb10_hmma_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x042e92aecb5626ce`, `root_digest=0xf3a3aec0f065c962`, 1-bit tamper rejected (`rc=62`).
- **Cross-Node `.omp` Parity:** MacBook `a64macos` ≡ DGX Spark `aarch64` SHA-256 `756f5eaba09aa06c64fdd371be828418c15f29ae747a0d5ee17fbca2423e6c7f`.
- **Live Zenodo DOI:** `10.5281/zenodo.24784940` (https://zenodo.org/records/24784940)
- **GPU Scope:** `scope=FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`, `payload_bytes=8388608`, `gemm_shape=1024x1024x1024_BF16_HMMA16816`, `fault=0x0`, `XID_DELTA=0`, `NVIDIA_MODS=0`, PID `90857` untouched).

## Lean 4.36.0 Verification (`proofs/FmmBlockLifting.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 5` (`neg_ctrl_strassen_1bit_tamper_fails`, `neg_ctrl_wave28_346_1bit_tamper_fails`, `neg_ctrl_block_noncomm_2x2`, `neg_ctrl_comm_identity_fails_blocks`, `neg_ctrl_zt_no_half_denom`)
- `negative_controls: 5` (all 5 broken-model negative controls refuted in Lean 4.36.0, proving non-vacuity)
- `non_vacuity: Non-commutative block-lifting theorem over arbitrary Mat B R (B >= 1), Strassen block soundness, Wave 28 -25% savings, and 5 explicit broken-model refutations.`

```text
'FmmBlockLifting.nc_bilinear_lift_sound' depends on axioms: [propext, Quot.sound]
'FmmBlockLifting.block_bilinear_lift_sound' depends on axioms: [propext, Quot.sound]
'FmmBlockLifting.strassen_tensor_valid' depends on axioms: [propext]
'FmmBlockLifting.strassen_block_sound' depends on axioms: [propext, Quot.sound]
'FmmBlockLifting.wave28_346_54_savings' does not depend on any axioms
'FmmBlockLifting.neg_ctrl_strassen_1bit_tamper_fails' depends on axioms: [propext, Quot.sound]
'FmmBlockLifting.neg_ctrl_wave28_346_1bit_tamper_fails' depends on axioms: [propext, Quot.sound]
'FmmBlockLifting.neg_ctrl_block_noncomm_2x2' depends on axioms: [propext, Quot.sound]
'FmmBlockLifting.neg_ctrl_comm_identity_fails_blocks' depends on axioms: [propext, Quot.sound]
'FmmBlockLifting.neg_ctrl_zt_no_half_denom' does not depend on any axioms
```
