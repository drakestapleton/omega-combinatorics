---
title: "Zero-Wolfram omega-inspector, Lean 4.36.0, 3-Node & Live GB10 Verification Receipt — signed_difference_sets_29_world_records"
paper_stem: "signed_difference_sets_29_world_records"
oracle_policy: "zero_wolfram_open_oracles_only"
lean_version: "4.36.0 (Spark aarch64), standalone zero-Mathlib"
lean_file: "proofs/CombWorldRecords.lean + proofs/CombWorldRecordsW2.lean"
theorem_count: 55
sorry_count: 0
native_decide_count: 0
axioms: [propext, Classical.choice, Quot.sound]
broken_model_controls: ["neg_ctrl_sds_wrong_sign", "neg_ctrl_sds_drop_elem", "neg_ctrl_sds_swap_elem", "neg_ctrl_sds_bad_lam", "neg_ctrl_sds_overlap", "neg_ctrl_w2_wrong_sign", "neg_ctrl_w2_drop_elem", "neg_ctrl_w2_swap_elem", "neg_ctrl_w2_bad_lam", "neg_ctrl_w2_overlap"]
gpu_scope: "FULL_WORKLOAD_GPU_PASS"
workload_kind: "gemm"
payload_bytes: 524288
gemm_shape: "8192x64B NVFP4 E2M1 OMMA.SF.SP.168128"
gpu_hardware: "NVIDIA Blackwell GB10 (SM121, 48 SMs, 384 warps, 12,288 threads, driverless ARM SMMUv3/VFIO PID 105072)"
nvidia_mods: 0
xid_delta: 0
dmesg_base: 2972
peak_tflops: 979.197
total_tflops_executed: 277.076
claims_crypto_security: false
---

# Zero-Wolfram Verification Receipt: `signed_difference_sets_29_world_records`

- **World Records Established (vs. Live Dec 2, 2026 Gordon LJCR `sds.json`):** `29` explicit abelian signed difference sets across `5` parameter families (`21` Wave 1 + `8` Wave 2 high-exponent $\exp(G) \in \{8,16\}$): `(48,24,8)` (1), `(48,32,16)` (3, zero prior LJCR), `(64,22,6)` (8, completes `9/9` Kraemer-bound groups), `(64,46,30)` (8, zero prior LJCR), `(64,18,2)` (9, zero prior LJCR, completes `9/9` Kraemer-bound groups; transparent attribution note on `#16` $C_2^6$ leaves `28` strictly zero-prior-hit records).
- **Static Purity (`omega-inspector scan --strict --json`):** `12/12` `.om` files (`10` discovery/GPU engines + `src/omsci_signed_difference_sets_29_world_records.om` + `src/omsci_signed_difference_sets_29_world_records_publish.om`) passed static scanning (`rc=0`, `reg_over=0`, `call_cycles=0`).
- **Three-Node Bit-Exact `OMSC01` Capsule Parity (`paper/signed_difference_sets_29_world_records.omp`, 672-byte capsule):**
  - `SHA-256`: `5827301131c0834be4e91e34539de89ffb31700470e38f331cc33977a7ab4822`
  - `x0 = 0x3fde9ca4ca1d131f`, `root = 0x15830a0f1db40395`, `records_verified=29`, `autocorr_terms=109824`, `witness_hash=0x53c766cf56a3ab94`, `neg_ctrl_violations=1058` (`29/29` live negative controls).
  - Apple Silicon MacBook (`a64macos`), NVIDIA DGX Spark (`a64linux`), Raspberry Pi 5 (`a64linux`): bit-exact parity, `omega-inspector verify-capsule` `rc=0` (`PASS`), 1-bit tamper `rc=61` (`FAIL`), S9 publisher tamper/swap `rc=61` (`0` bytes emitted).
- **Lean 4.36.0 (`proofs/CombWorldRecords.lean` + `proofs/CombWorldRecordsW2.lean`, zero Mathlib):** `EXIT_CODE=0`, `55` total verified theorems (`34 + 21`), `0 sorry`, `0 native_decide`; `#print axioms` strictly subsets of `[propext, Classical.choice, Quot.sound]`, and all `10/10` broken-model negative controls refuted (`5` Wave 1 + `5` Wave 2).
- **Live 48-SM Blackwell GB10 Silicon (`experiments/overnight_1pflop_comb/receipts/gb10_wave{1,2}_receipt.log`):**
  - Exact `HMMA.16816.F32.BF16` live discovery/verification replays (`diffs=0`, `SELF_VERIFY=PASS`, `fault=0x00000000`, `workload_kind=gemm`, `payload_bytes=106496`, `gemm_shape=256x64x64_BF16_HMMA16816`, `scope=FULL_WORKLOAD_GPU_PASS`).
  - Real 5-family `OMMA.SF.SP.168128` sparse tensor collider (`workload_kind=gemm`, `payload_bytes=524288`, `8192` tiles, `gemm_shape=8192x64B_NVFP4_E2M1_OMMA_SF_SP_168128`, `scope=FULL_WORKLOAD_GPU_PASS`): Wave 1 peak `979.197 TFLOP/s` (`0.979 PFLOP/s`, `138.538 TFLOP`), Wave 2 wall-clock-guarded peak `873.969 TFLOP/s` (`0.873 PFLOP/s`, `138.538 TFLOP`), `XID_DELTA=0`, `PID 105072` untouched.
