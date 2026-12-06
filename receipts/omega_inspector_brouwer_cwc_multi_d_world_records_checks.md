---
title: "Zero-Wolfram omega-inspector, Lean 4.36.0 & 3-Node Verification Receipt — brouwer_cwc_multi_d_world_records (v1.0.1)"
paper_stem: "brouwer_cwc_multi_d_world_records"
version: "1.0.1"
oracle_policy: "zero_wolfram_open_oracles_only"
lean_version: "4.36.0 (Spark aarch64), standalone zero-Mathlib"
lean_file: "proofs/BrouwerCwcMultiDWorldRecords.lean"
lean_sha256: "8efce1eaf67601f6311b445fb0b895683f2753daf0297381cc2ece7a16a866d6"
theorem_count: 421
sorry_count: 0
native_decide_count: 0
axioms: [propext, Classical.choice, Quot.sound]
broken_model_controls: ["neg_ctrl_duplicate_word", "neg_ctrl_wrong_weight", "neg_ctrl_distance_violation_d8", "neg_ctrl_distance_violation_d10", "neg_ctrl_out_of_range_bit", "neg_ctrl_corrupted_champion_word"]
gpu_scope: "FULL_WORKLOAD_GPU_PASS"
workload_kind: "gemm"
payload_bytes: 4194304
gemm_shape: "1024x1024x32"
gpu_hardware: "NVIDIA Blackwell GB10 (SM121, 48 SMs, 384 warps, driverless ARM SMMUv3/VFIO PID 163673/56372)"
nvidia_mods: 0
xid_delta: 0
dmesg_base: 1
claims_crypto_security: false
---

# Zero-Wolfram Verification Receipt: `brouwer_cwc_multi_d_world_records` (Version 1.0.1)

- **World Records Established (vs. Live Dec 6, 2026 Brouwer `https://aeb.win.tue.nl/codes/Andw.html`):**
  1. $A(28, 8, 14) \ge 6398$ (`+6` vs. live Brouwer `6392`, `20,464,003` pairs, `min_d=8`, `max_ov=10`, GB10 `33123` us, `28` tiles, hex `a28.8.14.6398H`).
  2. $A(27, 8, 12) \ge 3396$ (`+3` vs. live Brouwer `3393`, `5,764,710` pairs, `min_d=8`, `max_ov=8`, GB10 `11812` us, `10` tiles, hex `a27.8.12.3396H`).
  3. $A(30, 10, 15) \ge 1523$ (`+65` vs. live Brouwer `1458`, `1,159,003` pairs, `min_d=10`, `max_ov=10`, GB10 `3447` us, `3` tiles, hex `a30.10.15.1523H`).
  4. $A(31, 10, 14) \ge 1781$ (`+4` vs. live Brouwer `1777`, `1,585,090` pairs, `min_d=10`, `max_ov=9`, GB10 `4465` us, `3` tiles, hex `a31.10.14.1781H`).
- **Static Purity (`omega-inspector scan --strict --json`):** `2/2` `.om` files (`src/omsci_brouwer_cwc_multi_d_world_records.om`, `src/omsci_brouwer_cwc_multi_d_world_records_publish.om`) passed (`rc=0`, `reg_over=0`, `call_cycles=0`).
- **Three-Node Bit-Exact `OMSC01` Capsule Parity (`paper/brouwer_cwc_multi_d_world_records.omp`, 672-byte capsule):**
  - `SHA-256`: `df0c40b5d2bad8b86cbf2f7b6455e327afedb8dcbb9fdafc3c437323ee074e28`
  - `x0 = 0x1e3a251a1638f6af`, `root = 0xa01dbbf0d222343a`
  - Apple Silicon MacBook (`a64macos`), NVIDIA DGX Spark (`a64linux`), Raspberry Pi 5 `hub` (`a64linux`): bit-exact parity, `omega-inspector verify-capsule` `rc=0` (`PASS`), 1-bit tamper `rc=61` (`REJECT`), S9 publisher tamper/swap `rc=61` (`0` bytes emitted).
- **Lean 4.36.0 (`proofs/BrouwerCwcMultiDWorldRecords.lean` + 58 sibling modules, zero Mathlib):** `EXIT_CODE=0`, `421` verified theorems, `0 sorry`, `0 native_decide`; `#print axioms` strictly subsets of `[propext, Classical.choice, Quot.sound]`; `6/6` broken-model negative controls refuted.
- **Live 48-SM Blackwell GB10 Silicon (`FULL_WORKLOAD_GPU_PASS`):** Exact `HMMA.16816.F32.BF16` binary Gram-matrix verification across all 4 world-record codes (`GB10_GRAM_VERIFY_PASS diffs=0`, `fault=0x00000000`, `workload_kind=gemm`, `payload_bytes=4194304`, `gemm_shape=1024x1024x32`, `nvidia_mods=0`, `XID_DELTA=0`).
