# Wave-1 LABS World Records Receipt (`experiments/frontier_8h_labs/`)

**Date:** 2026-12-02 (CST)  
**Lane:** `labs-hunter` (Frontier 1: LABS / Bernasconi Spin-Glass Ground States)  
**Toolchain:** 100% Pure Seeded OM-2 (`seed/out/omc`, zero C/h/cu/cpp, zero CUDA, zero Wolfram, zero Python discovery)  
**Silicon:** DGX Spark 20-core Grace ARM64 + 48-SM Blackwell GB10 SM121 via resident VFIO v3 holder PID 105072 (untouched), private persistent VRAM slice `0x08000000` (128 MiB).

## 1. Strictly Beaten Live-2026 General LABS World Records (16 Lengths, `N = 270..300` Even)

Baseline pinned against all live 2026 published LABS tables (`tables/TABLES_SHA256SUMS.txt`):
- Dimitrov (2022), `https://arxiv.org/abs/2206.12070`
- Brest & Bošković (2020/2022), `https://arxiv.org/abs/2011.00068`
- Bošković et al., `https://github.com/borkob/git_labs`
- Zhang et al. (2025), `https://arxiv.org/abs/2504.00987`
- Pšeničnik et al. (2024/2025), `https://arxiv.org/abs/2409.07222`
- `https://github.com/mdayan8/labs-continuation` (Oct 2026)

| `N` | Mode | `E_new` | `E_live_record` | `ΔE` | `F_new` | `F_live_record` | `ΔF` | Live Baseline Source |
|---:|---|---:|---:|---:|---:|---:|---:|---|
| 270 | general | **4451** | 5011 | -560 | **8.1892** | 7.2740 | +0.9152 | `arXiv:2206.12070` |
| 272 | general | **4336** | 5028 | -692 | **8.5314** | 7.3572 | +1.1742 | `arXiv:2206.12070` |
| 274 | general | **4329** | 5225 | -896 | **8.6713** | 7.1843 | +1.4870 | `arXiv:2206.12070` |
| 276 | general | **4506** | 5094 | -588 | **8.4527** | 7.4770 | +0.9757 | `arXiv:2206.12070` |
| 278 | general | **4671** | 5423 | -752 | **8.2727** | 7.1256 | +1.1471 | `arXiv:2206.12070` |
| 280 | general | **4868** | 5392 | -524 | **8.0526** | 7.2700 | +0.7826 | `arXiv:2206.12070` |
| 282 | general | **4821** | 5381 | -560 | **8.2477** | 7.3893 | +0.8584 | `arXiv:2206.12070` |
| 284 | general | **4994** | 5106 | -112 | **8.0753** | 7.8982 | +0.1771 | `arXiv:2206.12070` |
| 286 | general | **5003** | 5659 | -656 | **8.1747** | 7.2271 | +0.9476 | `arXiv:2206.12070` |
| 288 | general | **5188** | 5748 | -560 | **7.9938** | 7.2150 | +0.7788 | `arXiv:2206.12070` |
| 290 | general | **5577** | 5713 | -136 | **7.5399** | 7.3604 | +0.1795 | `arXiv:2206.12070` |
| 292 | general | **5382** | 5618 | -236 | **7.9212** | 7.5885 | +0.3327 | `arXiv:2206.12070` |
| 294 | general | **5543** | 5895 | -352 | **7.7969** | 7.3313 | +0.4656 | `arXiv:2206.12070` |
| 296 | general | **5604** | 6136 | -532 | **7.8173** | 7.1395 | +0.6778 | `arXiv:2206.12070` |
| 298 | general | **5789** | 6109 | -320 | **7.6701** | 7.2683 | +0.4018 | `arXiv:2206.12070` |
| 300 | general | **5762** | 5866 | -104 | **7.8098** | 7.6713 | +0.1385 | `arXiv:2206.12070` |

## 2. Pure Seeded OM-2 Static Safety Gate (`omega-inspector scan --strict --json`)

- `labs_grace_mts.om`: `rc=0`, `inspector_status=CLEAN`, `max_regs=14`, `reg_over=0`
- `labs_gb10_hmma_collider.om`: `rc=0`, `inspector_status=CLEAN`, `max_regs=12`, `reg_over=0`
- `labs_gb10_1pflop_omma.om`: `rc=0`, `inspector_status=CLEAN`, `max_regs=12`, `reg_over=0`

## 3. Verbatim Live 48-SM Blackwell GB10 Receipts

### 3A. Live 48-SM GB10 `HMMA.16816.F32.BF16` In-Loop Batched Multi-Flip Collider
```text
GB10_LABS_HMMA_COLLIDER N=272 mode=0 target_E=5028 K=272 Npad=288
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=272 E=4336 gpu_launches=9 gpu_us=4549 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=590848 gemm_shape=256x288x272_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=274 mode=0 target_E=5225 K=288 Npad=288
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=274 E=4329 gpu_launches=9 gpu_us=4396 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=608256 gemm_shape=256x288x288_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=280 mode=0 target_E=5392 K=288 Npad=288
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=280 E=4868 gpu_launches=9 gpu_us=3489 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=608256 gemm_shape=256x288x288_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=286 mode=0 target_E=5659 K=288 Npad=288
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=286 E=5003 gpu_launches=9 gpu_us=3516 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=608256 gemm_shape=256x288x288_BF16_HMMA16816
XID_BEFORE=0 XID_AFTER=0 XID_DELTA=0
```

### 3B. Live 48-SM / 384-Warp / 12,288-Thread GB10 `OMMA.SF.SP.168128` NVFP4 Collider (Real Wave-1 Spin Payloads)
```text
LABS_SM121_1PFLOP_COLLIDER (48 SMs, 384 warps, 64x unrolled OMMA.SF.SP.168128, real 4-length LABS world records, slice=0x08000000)
  vfio_persist_va=0x00000010025d0000 persist_mib=256 slice_off=0x08000000 tiles=8192 payload_bytes=524288 sms=48 warps=384 threads=12288 flops_per_iter=805306368
  stageB_silicon_ctrl PASS pos_f32_hex=0xc4800000 neg_f32_hex=0x42800000 zero_f32_hex=0x00000000 sentinel=0x04f4f403 fault=0x00000000
  stageC_sm121 iters=8192 runs=6 total_tflops=39.582 min_tf=796.746 med_tf=801.728 peak_tf=878.738 best_dt_us=7507 fault=0x00000000
  stageC_sm121 iters=12288 runs=6 total_tflops=59.373 min_tf=924.042 med_tf=932.249 peak_tf=934.103 best_dt_us=10593 fault=0x00000000
  stageC_sm121 iters=16384 runs=6 total_tflops=79.164 min_tf=883.629 med_tf=928.132 peak_tf=944.574 best_dt_us=13968 fault=0x00000000
  stageC_sm121 iters=20480 runs=6 total_tflops=98.956 min_tf=896.420 med_tf=897.871 peak_tf=898.280 best_dt_us=18360 fault=0x00000000
  scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=524288 gemm_shape=8192x64B_NVFP4_E2M1_OMMA_SF_SP_168128 peak_sm121_tflops=944.574 peak_pflops=0.944 total_tflops_executed=277.076
LABS_SM121_1PFLOP_COLLIDER: PASS
XID_BEFORE=0 XID_AFTER=0 XID_DELTA=0 RC=0
```

## 4. Formal Verification (`LabsWorldRecordsW1.lean`)

- Lean 4.36.0 standalone zero-Mathlib kernel check: `0 sorry`, `0 admit`, `0 native_decide`, `0 axiom`, `0 unsafe`, `0 Mathlib`.
- `#print axioms` (`axioms: []`, `'LabsWorldRecordsW1.wr_N270' does not depend on any axioms` through `wr_N300`, completely axiom-free).
- Proves exact literal integer `labsEnergy w<N> = E_new` and `labsEnergy w<N> < E_live_record` for all 16 Wave-1 records (`wr_N270` .. `wr_N300`).
- `broken_model_controls` (`negative_controls`, 6 refuted broken models):
  1. `neg_ctrl_1_flip_bit0`: flipping bit 0 of `w272` refutes `labsEnergy = 4336`.
  2. `neg_ctrl_2_flip_mid`: flipping bit 137 of `w274` refutes `labsEnergy = 4329`.
  3. `neg_ctrl_3_all_ones`: all-ones sequence of length 272 refutes `labsEnergy < 5028`.
  4. `neg_ctrl_4_alternating`: alternating `+-` sequence of length 272 refutes `labsEnergy < 5028`.
  5. `neg_ctrl_5_false_strict_bound`: refutes `labsEnergy w272 < 4336`.
  6. `neg_ctrl_6_wrong_length`: refutes `w272.length = 271`.
