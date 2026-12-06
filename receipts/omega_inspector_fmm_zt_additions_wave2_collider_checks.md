---
title: "Zero-Wolfram omega-inspector, Lean 4.36.0, 3-Node & Live GB10 Verification Receipt — fmm_zt_additions_wave2_collider"
paper_stem: "fmm_zt_additions_wave2_collider"
oracle_policy: "zero_wolfram_open_oracles_only"
lean_version: "4.36.0 (Spark aarch64), standalone zero-Mathlib"
lean_file: "proofs/FmmWorldRecordsWave2.lean"
lean_sha256: "2718edf148f2a7eb55d30d8e0b86f1b96414a4a10ee9e78c1fced3f181da88c2"
theorem_count: 27
sorry_count: 0
native_decide_count: 0
axioms: [propext, Classical.choice, Quot.sound]
broken_model_controls: ["neg_ctrl_1_wr_w2_4x5x5_cr258_corrupt_u_fresh_gate", "neg_ctrl_2_wr_w2_4x5x5_cr258_corrupt_v_fresh_gate", "neg_ctrl_3_wr_w2_4x5x5_cr258_corrupt_w_fresh_gate", "neg_ctrl_4_wr_w2_4x5x5_cr258_corrupt_u_output_sign", "neg_ctrl_5_wr_w2_4x4x8_cr323_corrupt_w_output_sign"]
gpu_scope: "FULL_WORKLOAD_GPU_PASS"
workload_kind: "gemm"
payload_bytes: 524288
gemm_shape: "8192x64B NVFP4 E2M1 OMMA.SF.SP.168128"
gpu_hardware: "NVIDIA Blackwell GB10 (SM121, 48 SMs, 384 warps, 12,288 threads, driverless ARM SMMUv3/VFIO PID 105072)"
nvidia_mods: 0
xid_delta: 0
dmesg_base: 2973
peak_tflops: 977.167
total_tflops_executed: 230.897
claims_crypto_security: false
---

# Zero-Wolfram Verification Receipt: `fmm_zt_additions_wave2_collider`

- **Wave 2 World Records (beating BOTH Live Dec 2, 2026 `dronperminov/FastMatrixMultiplication` AND Wave 1 Paper #111 `10.5281/zenodo.24738562`):**
  1. `<4,5,5;76>` ($\mathbb{Z}_T$): `258` reduced additions (`66/70/122`, `naive=618`, `nnz=790`) vs live `268` (`-10` reduced / `-109` naive; `-6` vs Wave 1 `264`).
  2. `<4,4,8;96>` ($\mathbb{Z}_T$): `323` reduced additions (`74/93/156`, `naive=815`, `nnz=1,039`) vs live `330` (`-7` reduced / `-91` naive; `-3` vs Wave 1 `326`).
- **Static Purity (`omega-inspector scan --strict --json`):** `15/15` `.om` files (`13` hunter engines + `src/omsci_fmm_zt_additions_wave2_collider.om` + `src/omsci_fmm_zt_additions_wave2_collider_publish.om`) passed static scanning (`rc=0`, `reg_over=0`, `call_cycles=0`).
- **Three-Node Bit-Exact `OMSC01` Capsule Parity (`paper/fmm_zt_additions_wave2_collider.omp`, 672-byte capsule):**
  - `SHA-256`: `68dcadc58580a04233e23580a6fe4e503573c7423ed1663bbfc1e990de99845c`
  - `x0 = 0x06c67b03e6f359ff`, `root = 0x0c3f27023379d351`, `s1_diffs_sum=119`, `s2_diffs_sum=65` (`5/5` live DAG negative controls).
  - Apple Silicon MacBook (`a64macos`), NVIDIA DGX Spark (`a64linux`), Raspberry Pi 5 (`a64linux`): bit-exact parity, `omega-inspector verify-capsule` `rc=0` (`PASS`), 1-bit tamper `rc=61` (`FAIL`), S9 publisher tamper/swap `rc=61` (`0` bytes emitted).
- **Lean 4.36.0 (`proofs/FmmWorldRecordsWave2.lean`, zero Mathlib):** `EXIT_CODE=0`, `27` theorems, `0 sorry`, `0 native_decide`; `#print axioms` strictly subsets of `[propext, Classical.choice, Quot.sound]` (`wr_w2_*_beats_live_2026_record` use `[]` zero axioms), and all `5/5` broken-model negative controls refuted.
- **Live 48-SM Blackwell GB10 Silicon (`experiments/overnight_1pflop_fmm/receipts/gb10_wave2_receipt.log`):**
  - Exact `HMMA.16816.F32.BF16` verifier (`diffs=0`, `152576 B` + `169984 B`, `neg_ctrl=1` & `8`, `workload_kind=gemm`, `payload_bytes=169984`, `gemm_shape=512x32x96_BF16_HMMA16816`, `scope=FULL_WORKLOAD_GPU_PASS`).
  - Real `4x5x5 WR258` `OMMA.SF.SP.168128` 48-SM sweep (`workload_kind=gemm`, `payload_bytes=524288`, `8192` tiles, `gemm_shape=8192x64B_NVFP4_E2M1_OMMA_SF_SP_168128`, `scope=FULL_WORKLOAD_GPU_PASS`): Stage B 3-arm PASS (`0xc4c00000`/`0x44c00000`/`0x00000000`, sentinel `0x04f4f403`), Stage C peak `977.167 TFLOP/s` (`0.977 PFLOP/s`), median `974.170 TFLOP/s`, `230.897 TFLOP` executed, `XID_DELTA=0`, `PID 105072` untouched.
