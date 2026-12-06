---
title: "Zero-Wolfram omega-inspector, Lean 4.36.0, 3-Node & Live GB10 Verification Receipt — brouwer_cwc_d12_world_records"
paper_stem: "brouwer_cwc_d12_world_records"
oracle_policy: "zero_wolfram_open_oracles_only"
lean_version: "4.36.0 (Spark aarch64), standalone zero-Mathlib"
lean_file: "proofs/BrouwerCwcWorldRecords.lean"
lean_sha256: "6940695c7929bf029c88cc03a6bd992575ac9309f712427ea6430df64c740f43"
theorem_count: 69
sorry_count: 0
native_decide_count: 0
axioms: [propext, Classical.choice, Quot.sound]
broken_model_controls: ["neg_ctrl_duplicate_word", "neg_ctrl_wrong_weight", "neg_ctrl_distance_violation", "neg_ctrl_out_of_range_bit", "neg_ctrl_corrupted_record_ext"]
gpu_scope: "FULL_WORKLOAD_GPU_PASS"
workload_kind: "gemm"
payload_bytes: 524288
gemm_shape: "8192x64B NVFP4 E2M1 OMMA.SF.SP.168128"
gpu_hardware: "NVIDIA Blackwell GB10 (SM121, 48 SMs, 384 warps, 12,288 threads, driverless ARM SMMUv3/VFIO PID 105072)"
nvidia_mods: 0
xid_delta: 0
dmesg_base: 2973
peak_tflops: 947.486
total_tflops_executed: 230.897
claims_crypto_security: false
---

# Zero-Wolfram Verification Receipt: `brouwer_cwc_d12_world_records`

- **World Records Established (vs. Live Dec 2, 2026 Brouwer `Andw.html` `#d12`):**
  1. $A(30, 12, 15) \ge 304$ (`+2` vs. live `302^{sb}`, upper bound `894^{Po}`, `302` shortened BCH base + `2` ext, `46,056` pairs, `min_d=12, max_ov=9`).
  2. $A(32, 12, 13) \ge 435$ (`+1` vs. live `434`, upper bound `1,497^{Po}`, `400` BCH odd coset `bit19=0` + `35` ext, `94,395` pairs, `min_d=12, max_ov=7`).
  3. $A(32, 12, 15) \ge 630$ (`+1` vs. live `629`, upper bound `2,511^{L}`, `572` BCH odd coset `bit6=0` + `58` ext, `198,135` pairs, `min_d=12, max_ov=9`).
- **Static Purity (`omega-inspector scan --strict --json`):** `11/11` `.om` files (`9` discovery/GPU engines + `src/omsci_brouwer_cwc_d12_world_records.om` + `src/omsci_brouwer_cwc_d12_world_records_publish.om`) passed (`rc=0`, `reg_over=0`, `call_cycles=0`).
- **Three-Node Bit-Exact `OMSC01` Capsule Parity (`paper/brouwer_cwc_d12_world_records.omp`, 672-byte capsule):**
  - `SHA-256`: `4fefcac996552b39ec70d2fae1c31a21f73357b5cb9b595ca82e87130dfba9e3`
  - `x0 = 0x3d12be3d4b4ad673`, `root = 0x280e80b8ac5ca504`
  - Apple Silicon MacBook (`a64macos`), NVIDIA DGX Spark (`a64linux`), Raspberry Pi 5 (`a64linux`): bit-exact parity, `omega-inspector verify-capsule` `rc=0` (`PASS`), 1-bit tamper `rc=61` (`REJECT`), S9 publisher tamper/swap `rc=62`/`rc=61` (`0` bytes emitted).
- **Lean 4.36.0 (`proofs/BrouwerCwcWorldRecords.lean`, zero Mathlib):** `EXIT_CODE=0`, `69` verified declarations, `0 sorry`, `0 native_decide`; `#print axioms` strictly subsets of `[propext, Classical.choice, Quot.sound]`, and all `5/5` broken-model negative controls refuted (`neg_ctrl_duplicate_word`, `neg_ctrl_wrong_weight`, `neg_ctrl_distance_violation`, `neg_ctrl_out_of_range_bit`, `neg_ctrl_corrupted_record_ext`).
- **Live 48-SM Blackwell GB10 Silicon (`experiments/brouwer_cwc_records/records/gb10_wave1_receipt.log`):**
  - Exact Gram verification (`HMMA.16816.F32.BF16`): `GB10_HMMA_HAMMING_PARITY_PASS diffs=0`, `fault=0x00000000`, `workload_kind=gemm`, `payload_bytes=147456`, `gemm_shape=192x192x32`, `scope=FULL_WORKLOAD_GPU_PASS`.
  - Real 1,369-codeword sparse tensor collider (`OMMA.SF.SP.168128`, 48 SMs, 384 warps, 12,288 threads, `workload_kind=gemm`, `payload_bytes=524288`, `8192` tiles, `gemm_shape=8192x64B_NVFP4_E2M1_OMMA_SF_SP_168128`): Stage B 3-arm PASS (`0x46940000`/`0xc6940000`/`0x00000000`, sentinel `0x04f4f403`), Stage C peak `947.486 TFLOP/s` (`0.947 PFLOP/s`), `230.897 TFLOP` executed, `XID_DELTA=0`, `scope=FULL_WORKLOAD_GPU_PASS`.
