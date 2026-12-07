# Wave-12 LABS World Records Receipt (`experiments/frontier_8h_labs/`)

**Date:** 2026-12-07
**Lane:** `qecc-record` (`omega-combinatorics` Wave-12 General LABS World Records)
**Live Zenodo DOI:** [10.5281/zenodo.24956613](https://zenodo.org/records/24956613) (Concept ID `24956612`, verified HTTP `200`)
**Toolchain:** 100% Pure Seeded OM-2 (`seed/out/omc`, zero C/h/cu/cpp, zero CUDA, zero Wolfram) + Standalone Zero-Mathlib Lean `4.36.0` on DGX Spark Grace `aarch64`
**Hardware Scope:** CPU-verified on Apple Silicon MacBook (`a64macos`) + DGX Spark 20-core Grace ARM64 (`aarch64`, `nice -n 10`). Live 48-SM Blackwell GB10 `HMMA.16816.F32.BF16` diagnostic (`labs_gb10_hmma_collider_v6.om`, coherent slice `0x780000000`, `PID_PRE=194864`, `PID_POST=194864`, `NVIDIA_MODS=0`, `XID_DELTA=0`, `DMESG_BASE=1540`, `DMESG_AFTER=1540`) ran cleanly on `N=334` and `N=352` (`diffs=0`, `fault=0x0`, `workload_kind=gemm`, `payload_bytes=788480`, `gemm_shape=256x352x352_BF16_HMMA16816`); subsequent live GB10 replay for `N=368, 381, 382` is honestly recorded as **`BLOCKED_HARDWARE`** after an external concurrent VFIO IPC wedge on resident holder PID `194864` (left untouched, `NVIDIA_MODS=0`, `XID_DELTA=0`, `BOARD.md` `RELEASE` posted).

## 1. Strictly Beaten Live-2026 General LABS World Records (`N = 368, 381, 382`; `-432` Cumulative Energy)

Baseline pinned against all live 2026 published LABS tables (`arxiv_2206_12070`, `arxiv_2011_00068`, `arxiv_2504_00987`, `mdayan8_all_best.tsv`, and prior `omega-combinatorics` Waves 1–11):

| `N` | Parity | `E_new` | `E_live_record` | `ΔE` | `F_new` | `F_live_record` | `ΔF` | Live Baseline Source |
|---:|---|---:|---:|---:|---:|---:|---:|---|
| 368 | even | **9512** | 9568 | -56 | **7.1186** | 7.0769 | +0.0417 | `https://arxiv.org/abs/2206.12070` |
| 381 | **odd** | **9878** | 10078 | -200 | **7.3477** | 7.2019 | +0.1458 | `https://arxiv.org/abs/2206.12070` |
| 382 | even | **10123** | 10299 | -176 | **7.2075** | 7.0844 | +0.1231 | `https://arxiv.org/abs/2206.12070` |

## 2. Pure-OM-2 Exact Verifier & `OMSC01` Capsule Parity (`omega-inspector --strict`)

- `src/verify_labs_w12_n368_n381_n382.om`: `omega-inspector scan --strict` **`rc=0 CLEAN`** (`max_regs=10`, `reg_over=0`).
  - Bit-exact MacBook (`a64macos`) == DGX Spark (`aarch64`) stdout SHA-256: `e0ed2756956b01c0bc0dfcf0ed8d87c41604e88e290455bcff1b624596d7778a` (`3/3` records PASS, `6/6` tamper negative controls CAUGHT).
- `src/omsci_labs_3_world_records_n368_n381_n382.om`: `omega-inspector scan --strict` **`rc=0 CLEAN`** (`max_regs=11`, `reg_over=0`).
  - Seals 672-byte `paper/labs_3_world_records_n368_n381_n382.omp` (`omh08_x0=0xaeb978940fda0ad9`, `root_digest=0x6bf1a9a40bf3da8d`, `omega-inspector verify-capsule rc=0 PASS`).
  - Bit-exact MacBook == DGX Spark capsule SHA-256: `a753bdf44441c24e3331006f98b3efd7e3355f9be1218d9d087cbd3d269ebdd5`.
- `src/omsci_labs_3_world_records_n368_n381_n382_publish.om`: `omega-inspector scan --strict` **`rc=0 CLEAN`**, fail-closed 1-bit tamper rejection (`rc=62`), `tectonic` PDF **`OVERFULL_HBOX: 0`**, live Zenodo DOI `10.5281/zenodo.24956613` (`HTTP/2 200`).

## 3. Formal Lean 4 Verification (`proofs/LabsWorldRecordsW12.lean`)

- Verified on DGX Spark Grace `aarch64` Lean `4.36.0` (`LEAN_RC=0`, `0` errors, `0` warnings; `experiments/frontier_8h_labs/records/w12/lean436_spark_axioms.txt`):
- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: []` (all `9/9` declarations completely axiom-free: `wr_N368`, `wr_N381`, `wr_N382`, and `6/6` negative controls)
- `broken_model_controls` (`6/6` refuted `REFUTED_AS_EXPECTED`, all axiom-free `[]`):
  1. `neg_ctrl_1_flip_bit0_381`: flipping bit 0 of `w381` refutes `labsEnergy = 9878` (`refuted: true`).
  2. `neg_ctrl_2_flip_mid_382`: flipping bit 190 of `w382` refutes `labsEnergy = 10123` (`refuted: true`).
  3. `neg_ctrl_3_flip_bit0_368`: flipping bit 0 of `w368` refutes `labsEnergy = 9512` (`refuted: true`).
  4. `neg_ctrl_4_all_ones_381`: all-ones sequence of length 381 refutes `labsEnergy < 10078` (`refuted: true`).
  5. `neg_ctrl_5_false_strict_bound_381`: refutes `labsEnergy w381 < 9878` (`refuted: true`).
  6. `neg_ctrl_6_wrong_length_382`: refutes `w382.length = 381` (`refuted: true`).
