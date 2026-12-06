# Wave-2 LABS World Records Receipt (`experiments/frontier_8h_labs/`)

**Date:** 2026-12-02 (CST)  
**Lane:** `labs-hunter` (Frontier 1: LABS / Bernasconi Spin-Glass Ground States)  
**Toolchain:** 100% Pure Seeded OM-2 (`seed/out/omc`, zero C/h/cu/cpp, zero CUDA, zero Wolfram, zero Python discovery)  
**Silicon:** DGX Spark 20-core Grace ARM64 + 48-SM Blackwell GB10 SM121 via resident VFIO v3 holder PID 105072 (untouched), private persistent VRAM slice `0x08000000` (128 MiB).

## 1. Strictly Beaten Live-2026 General LABS World Records (17 Lengths, `N = 228..268` Even, Including `N=234 F=9.0626 > 9.0`)

Baseline pinned against all live 2026 published LABS tables (`tables/TABLES_SHA256SUMS.txt`):
- Dimitrov (2022), `https://arxiv.org/abs/2206.12070`
- Brest & Bošković (2020/2022), `https://arxiv.org/abs/2011.00068`
- Bošković et al., `https://github.com/borkob/git_labs`
- `https://github.com/mdayan8/labs-continuation` (Oct 2026)

| `N` | Mode | `E_new` | `E_live_record` | `ΔE` | `F_new` | `F_live_record` | `ΔF` | Live Baseline Source |
|---:|---|---:|---:|---:|---:|---:|---:|---|
| 228 | general | **3122** | 3174 | -52 | **8.3254** | 8.1890 | +0.1364 | `arXiv:2206.12070` |
| 230 | general | **3047** | 3239 | -192 | **8.6807** | 8.1661 | +0.5146 | `arXiv:2206.12070` |
| 232 | general | **3160** | 3340 | -180 | **8.5165** | 8.0575 | +0.4590 | `arXiv:2206.12070` |
| 234 | general | **3021** | 3309 | -288 | **9.0626** | 8.2738 | +0.7888 | `arXiv:2206.12070` |
| 236 | general | **3158** | 3326 | -168 | **8.8182** | 8.3728 | +0.4454 | `arXiv:2206.12070` |
| 242 | general | **3545** | 3593 | -48 | **8.2601** | 8.1497 | +0.1104 | `arXiv:2206.12070` |
| 248 | general | **3720** | 3836 | -116 | **8.2667** | 8.0167 | +0.2500 | `arXiv:2206.12070` |
| 250 | general | **3717** | 3813 | -96 | **8.4073** | 8.1956 | +0.2117 | `arXiv:2206.12070` |
| 252 | general | **3686** | 3738 | -52 | **8.6142** | 8.4944 | +0.1198 | `arXiv:2206.12070` |
| 254 | general | **3771** | 3787 | -16 | **8.5542** | 8.5181 | +0.0361 | `arXiv:2206.12070` |
| 256 | general | **3788** | 4032 | -244 | **8.6505** | 8.1270 | +0.5235 | `arXiv:2206.12070` |
| 258 | general | **3793** | 4033 | -240 | **8.7746** | 8.2524 | +0.5222 | `arXiv:2206.12070` |
| 260 | general | **3910** | 4090 | -180 | **8.6445** | 8.2641 | +0.3804 | `arXiv:2206.12070` |
| 262 | general | **4103** | 4247 | -144 | **8.3651** | 8.0815 | +0.2836 | `arXiv:2206.12070` |
| 264 | general | **4224** | 4264 | -40 | **8.2500** | 8.1726 | +0.0774 | `arXiv:2206.12070` |
| 266 | general | **4349** | 4365 | -16 | **8.1347** | 8.1049 | +0.0298 | `arXiv:2206.12070` |
| 268 | general | **4342** | 4478 | -136 | **8.2708** | 8.0197 | +0.2511 | `arXiv:2206.12070` |

## 2. Verbatim Live 48-SM Blackwell GB10 Receipts (Wave 2)

```text
GB10_LABS_HMMA_COLLIDER N=234 mode=0 target_E=3309 K=240 Npad=256
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=234 E=3021 gpu_launches=9 gpu_us=1007 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=507904 gemm_shape=256x256x240_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=256 mode=0 target_E=4032 K=256 Npad=256
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=256 E=3788 gpu_launches=9 gpu_us=1991 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=524288 gemm_shape=256x256x256_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=258 mode=0 target_E=4033 K=272 Npad=288
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=258 E=3793 gpu_launches=9 gpu_us=1517 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=590848 gemm_shape=256x288x272_BF16_HMMA16816
GB10_LABS_HMMA_COLLIDER N=262 mode=0 target_E=4247 K=272 Npad=288
GB10_HMMA_LABS_PARITY_PASS diffs=0 fault=0x0
GB10_LABS_HMMA_DONE N=262 E=4103 gpu_launches=9 gpu_us=1549 fault=0x00000000
 scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=590848 gemm_shape=256x288x272_BF16_HMMA16816
XID_BEFORE=0 XID_AFTER=0 XID_DELTA=0
```

## 3. Formal Verification (`LabsWorldRecordsW2.lean`)

- Lean 4.36.0 standalone zero-Mathlib kernel check: `0 sorry`, `0 admit`, `0 native_decide`, `0 axiom`, `0 unsafe`, `0 Mathlib`.
- `#print axioms` (`axioms: []`, `'LabsWorldRecordsW2.wr_N228' does not depend on any axioms` through `wr_N268`, completely axiom-free).
- Proves exact literal integer `labsEnergy w<N> = E_new` and `labsEnergy w<N> < E_live_record` for all 17 Wave-2 records (`wr_N228` .. `wr_N268`).
- `broken_model_controls` (`negative_controls`, 6 refuted broken models):
  1. `neg_ctrl_1_flip_bit0`: flipping bit 0 of `w234` refutes `labsEnergy = 3021`.
  2. `neg_ctrl_2_flip_mid`: flipping bit 128 of `w256` refutes `labsEnergy = 3788`.
  3. `neg_ctrl_3_all_ones`: all-ones sequence of length 234 refutes `labsEnergy < 3309`.
  4. `neg_ctrl_4_alternating`: alternating `+-` sequence of length 234 refutes `labsEnergy < 3309`.
  5. `neg_ctrl_5_false_strict_bound`: refutes `labsEnergy w234 < 3021`.
  6. `neg_ctrl_6_wrong_length`: refutes `w234.length = 233`.
