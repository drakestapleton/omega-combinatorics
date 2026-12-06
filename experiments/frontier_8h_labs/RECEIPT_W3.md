# Wave-3 LABS World Records Receipt (`experiments/frontier_8h_labs/`)

**Date:** 2026-12-02 (CST)  
**Lane:** `labs-hunter` (Frontier 1: LABS / Bernasconi Spin-Glass Ground States)  
**Toolchain:** 100% Pure Seeded OM-2 (`seed/out/omc`, zero C/h/cu/cpp, zero CUDA, zero Wolfram, zero Python discovery)  
**Silicon:** DGX Spark 20-core Grace ARM64 + 48-SM Blackwell GB10 SM121 via resident VFIO v3 holder PID 105072 (untouched), private persistent VRAM slice `0x08000000` (128 MiB).

## 1. Strictly Beaten Live-2026 General LABS World Records (14 Lengths, `N = 318..391`, Both Odd & Even)

Baseline pinned against all live 2026 published LABS tables (`tables/TABLES_SHA256SUMS.txt`):
- Dimitrov (2022), `https://arxiv.org/abs/2206.12070`
- Brest & Bošković (2020/2022), `https://arxiv.org/abs/2011.00068`
- Bošković et al., `https://github.com/borkob/git_labs`
- `https://github.com/mdayan8/labs-continuation` (Oct 2026)

| `N` | Parity | `E_new` | `E_live_record` | `ΔE` | `F_new` | `F_live_record` | `ΔF` | Live Baseline Source |
|---:|---|---:|---:|---:|---:|---:|---:|---|
| 318 | even | **6891** | 6987 | -96 | **7.3374** | 7.2366 | +0.1008 | `arXiv:2206.12070` |
| 328 | even | **7148** | 7444 | -296 | **7.5255** | 7.2262 | +0.2993 | `arXiv:2206.12070` |
| 334 | even | **7523** | 7891 | -368 | **7.4143** | 7.0686 | +0.3457 | `arXiv:2206.12070` |
| 336 | even | **7612** | 7758 | -146 | **7.4157** | 7.2742 | +0.1415 | `arXiv:2206.12070` |
| 337 | **odd** | **7528** | 7720 | -192 | **7.5432** | 7.3555 | +0.1877 | `arXiv:2206.12070` |
| 338 | even | **7609** | 7865 | -256 | **7.5072** | 7.2628 | +0.2444 | `arXiv:2206.12070` |
| 344 | even | **7972** | 8036 | -64 | **7.4220** | 7.3629 | +0.0591 | `arXiv:2206.12070` |
| 346 | even | **8197** | 8421 | -224 | **7.3024** | 7.1082 | +0.1942 | `arXiv:2206.12070` |
| 355 | **odd** | **8505** | 8521 | -16 | **7.4089** | 7.3950 | +0.0139 | `arXiv:2206.12070` |
| 356 | even | **8510** | 8794 | -284 | **7.4463** | 7.2058 | +0.2405 | `arXiv:2206.12070` |
| 360 | even | **8768** | 9092 | -324 | **7.3905** | 7.1271 | +0.2634 | `arXiv:2206.12070` |
| 361 | **odd** | **8356** | 9084 | -728 | **7.7980** | 7.1731 | +0.6249 | `arXiv:2206.12070` |
| 388 | even | **10454** | 10658 | -204 | **7.2003** | 7.0625 | +0.1378 | `arXiv:2206.12070` |
| 391 | **odd** | **10471** | 10675 | -204 | **7.3002** | 7.1607 | +0.1395 | `arXiv:2206.12070` |

## 2. Verbatim Live 48-SM Blackwell GB10 Receipts (Wave 3)

```text
GB10_LABS_HMMA_COLLIDER N=328 mode=0 target_E=7444 K=336 Npad=352
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=328 E=7148 gpu_launches=9 gpu_us=4536 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=769024 gemm_shape=256x352x336_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=334 mode=0 target_E=7891 K=336 Npad=352
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=334 E=7523 gpu_launches=9 gpu_us=3909 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=769024 gemm_shape=256x352x336_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=337 mode=0 target_E=7720 K=352 Npad=352
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=337 E=7528 gpu_launches=9 gpu_us=5483 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=788480 gemm_shape=256x352x352_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=338 mode=0 target_E=7865 K=352 Npad=352
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=338 E=7609 gpu_launches=9 gpu_us=3999 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=788480 gemm_shape=256x352x352_BF16_HMMA16816
XID_BEFORE=0 XID_AFTER=0 XID_DELTA=0
```

## 3. Formal Verification (`LabsWorldRecordsW3.lean`)

- Lean 4.36.0 standalone zero-Mathlib kernel check: `0 sorry`, `0 admit`, `0 native_decide`, `0 axiom`, `0 unsafe`, `0 Mathlib`.
- `#print axioms` (`axioms: []`, `'LabsWorldRecordsW3.wr_N318' does not depend on any axioms` through `wr_N391`, completely axiom-free).
- Proves exact literal integer `labsEnergy w<N> = E_new` and `labsEnergy w<N> < E_live_record` for all 14 Wave-3 records (`wr_N318` .. `wr_N391`).
- `broken_model_controls` (`negative_controls`, 6 refuted broken models):
  1. `neg_ctrl_1_flip_bit0`: flipping bit 0 of `w361` refutes `labsEnergy = 8356`.
  2. `neg_ctrl_2_flip_mid`: flipping bit 168 of `w337` refutes `labsEnergy = 7528`.
  3. `neg_ctrl_3_all_ones`: all-ones sequence of length 361 refutes `labsEnergy < 9084`.
  4. `neg_ctrl_4_alternating`: alternating `+-` sequence of length 361 refutes `labsEnergy < 9084`.
  5. `neg_ctrl_5_false_strict_bound`: refutes `labsEnergy w361 < 8356`.
  6. `neg_ctrl_6_wrong_length`: refutes `w361.length = 360`.
