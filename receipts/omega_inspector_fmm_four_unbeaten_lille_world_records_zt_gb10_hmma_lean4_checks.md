# omega-inspector Audit Receipt: Paper #274 (`fmm_four_unbeaten_lille_world_records_zt_gb10_hmma_lean4`)

- **Date:** 2026-12-03
- **Static Scan (`src/omsci_fmm_four_unbeaten_lille_world_records_zt_gb10_hmma_lean4.om`):** `rc=0` `CLEAN` (`functions=33`, `edges=61`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/gpu_frontier_fmm_qecc/om/fmm_wave2_zt_verifier.om`):** `rc=0` `CLEAN` (`functions=19`, `edges=23`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Capsule Verification (`paper/fmm_four_unbeaten_lille_world_records_zt_gb10_hmma_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x8f4bf284c0563df6`, `root_digest=0x31f082865f38226b`, 1-bit tamper rejected (`rc=62`).
- **Cross-Node `.omp` Parity:** MacBook `a64macos` ≡ DGX Spark `aarch64` SHA-256 `bd543847d5f0d7398d2c8242616c571cc4e2e2bb35155f8c1307b00c08381341`.
- **Live Zenodo DOI:** `10.5281/zenodo.24785485` (https://zenodo.org/records/24785485)
- **GPU Scope:** `scope=FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`, `payload_bytes=200704`, `gemm_shape=608x32x96`, `fault=0x0`, `XID_DELTA=0`, `NVIDIA_MODS=0`, PID `90857` untouched).

## Lean 4.36.0 Verification (`proofs/FmmWave2FourZTWorldRecords.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 4` (`neg_ctrl_w2_empty_scheme_fails_1x1x1`, `neg_ctrl_w2_sign_flip_fails_1x1x1`, `neg_ctrl_w2_naive_7x24x32_fails_lille`, `neg_ctrl_w2_naive_2x6x6_fails_lille_3092`)
- `negative_controls: 4` (all 4 broken-model negative controls refuted in Lean 4.36.0, proving non-vacuity)
- `non_vacuity: Proves concatN_sound for arbitrary middle-axis direct-sum bilinear composition over Int, all four strict rank inequalities vs live Dec 2026 Lille, and 4 broken-model refutations.`

```text
'FmmWave2FourZTWorldRecords.concatN_sound' depends on axioms: [propext, Quot.sound]
'FmmWave2FourZTWorldRecords.wr1_7x24x32_beats_lille_3320' does not depend on any axioms
'FmmWave2FourZTWorldRecords.wr2_11x18x25_beats_lille_2980' does not depend on any axioms
'FmmWave2FourZTWorldRecords.wr3_11x18x26_beats_lille_3092' does not depend on any axioms
'FmmWave2FourZTWorldRecords.wr4_15x19x26_beats_lille_4388' does not depend on any axioms
'FmmWave2FourZTWorldRecords.wave2_total_savings_39' does not depend on any axioms
'FmmWave2FourZTWorldRecords.neg_ctrl_w2_empty_scheme_fails_1x1x1' depends on axioms: [propext, Quot.sound]
'FmmWave2FourZTWorldRecords.neg_ctrl_w2_sign_flip_fails_1x1x1' depends on axioms: [propext, Quot.sound]
'FmmWave2FourZTWorldRecords.neg_ctrl_w2_naive_7x24x32_fails_lille' does not depend on any axioms
'FmmWave2FourZTWorldRecords.neg_ctrl_w2_naive_2x6x6_fails_lille_3092' does not depend on any axioms
```
