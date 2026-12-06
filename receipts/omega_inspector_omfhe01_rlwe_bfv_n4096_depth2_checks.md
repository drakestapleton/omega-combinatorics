# `omega-inspector` Static, Capsule, 3-Node & Hardware Verification Receipt — `omfhe01_rlwe_bfv_n4096_depth2`

- **Manuscript:** OMFHE01: A 128-Bit HES v1.1 Compliant RLWE/BFV Fully Homomorphic Encryption Engine ($N = 4096$, $\log_2 Q = 107.99 \le 109$, Multiplicative Depth 2) in Pure Seeded Omega (`OM-2`) with Zero-Mathlib Lean 4 Proofs
- **Audit Date (UTC):** `2026-12-02`
- **Oracle Policy:** Zero Wolfram (`omega-inspector` + Lean 4.36.0 + standalone Python 3 binary verifier + 3-node ARM64 + live 48-SM Blackwell GB10 silicon)

## 1. `omega-inspector scan --strict --json` (4/4 Pure-`OM-2` Files CLEAN, `reg_over=0`)

- `experiments/frontier_8h_zk/omfhe01_bfv.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `experiments/frontier_8h_zk/omfhe01_gb10_1pflop.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `src/omsci_omfhe01_rlwe_bfv_n4096_depth2.om`: `rc=0`, `CLEAN`, `max_regs=11`, `reg_over=0`
- `src/omsci_omfhe01_rlwe_bfv_n4096_depth2_publish.om`: `rc=0`, `CLEAN`, `reg_over=0`

## 2. 672-Byte `OMSC01` Capsule & 3-Node Bit-Exact Parity

- **Capsule:** `paper/omfhe01_rlwe_bfv_n4096_depth2.omp` (`672` bytes)
- **`omh08_x0`:** `0x0aa8f8dc83dec9e8`
- **`root_digest`:** `0x167b9ca8fdb9a98d`
- **SHA-256 (3/3 physical nodes bit-identical):** `23739d5a7de5eff91867146791ec29c7dcd7176367de9e1e4914501a5af3dd99`
- **`omega-inspector verify-capsule`:** `rc=0`, `verdict=PASS`; 1-bit tamper: `rc=61`

## 3. Lean 4.36.0 (`proofs/OmfheRlweLaw.lean`)

- **SHA-256:** `d42bc2452f76e508f772fdd3e76009afed9465b3923b76dea45cdc6713a2d073`
- **Spark Compile:** `EXIT_CODE=0`, `0 sorry`, `0 native_decide`, `0 Mathlib`, `20` theorems, `7/7` `neg_ctrl_*`, axioms $\subseteq \{\text{propext}, \text{Classical.choice}, \text{Quot.sound}\}$.

## 4. Live 48-SM GB10 Silicon Telemetry (`experiments/frontier_8h_zk/omfhe01_gb10_receipt.log`)

- **Scope:** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=524288`, `peak_sm121_tflops=840.541`, `total_tflops_executed=138.538`, `fault=0x00000000`, `XID_DELTA=0`, PID `105072` untouched, slice `0x0E000000`.
