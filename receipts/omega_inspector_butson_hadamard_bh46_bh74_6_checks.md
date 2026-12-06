# `omega-inspector` Static, Capsule, 3-Node & Hardware Verification Receipt — `butson_hadamard_bh46_bh74_6`

- **Manuscript:** First-Ever Constructions of the Open Butson Hadamard Matrices $\mathrm{BH}(46, 6)$ and $\mathrm{BH}(74, 6)$ Over $\mathbb{Z}[\zeta_6]$ Certified in Zero-Mathlib Lean 4 and Live 48-SM Blackwell GB10 Silicon
- **Audit Date (UTC):** `2026-12-02`
- **Oracle Policy:** Zero Wolfram (`omega-inspector` + Lean 4.36.0 + standalone zero-float Python 3 cyclotomic verifier + 3-node ARM64 + live 48-SM Blackwell GB10 silicon)

## 1. `omega-inspector scan --strict --json` (6/6 Pure-`OM-2` Files CLEAN, `reg_over=0`)

- `experiments/frontier_8h_quantum/om/bh2c_collider.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `experiments/frontier_8h_quantum/om/bh2c_coset_collider.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `experiments/frontier_8h_quantum/om/quantum_gb10_hmma_gram.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `experiments/frontier_8h_quantum/om/quantum_gb10_1pflop_collider.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `src/omsci_butson_hadamard_bh46_bh74_6.om`: `rc=0`, `CLEAN`, `max_regs=11`, `reg_over=0`
- `src/omsci_butson_hadamard_bh46_bh74_6_publish.om`: `rc=0`, `CLEAN`, `reg_over=0`

## 2. 672-Byte `OMSC01` Capsule & 3-Node Bit-Exact Parity

- **Capsule:** `paper/butson_hadamard_bh46_bh74_6.omp` (`672` bytes)
- **`omh08_x0`:** `0x110c56ffe2374a24`
- **`root_digest`:** `0x568c9b46e4c0218a`
- **SHA-256 (3/3 physical nodes bit-identical):** `4f8fda5944ed7a6270976c1ecb33d1f090bd3f94c4e01620209731f6e7ae113e`
- **`omega-inspector verify-capsule`:** `rc=0`, `verdict=PASS`; 1-bit tamper: `rc=61`

## 3. Lean 4.36.0 (`proofs/QuantumWorldRecordsW1.lean`)

- **SHA-256:** `151b0af0300fe0afd3c719a7d060af8d0bf3d4ded764fcf18d65e6f526a6e3bf`
- **Spark Compile:** `EXIT_CODE=0`, `0 sorry`, `0 native_decide`, `0 Mathlib`, `39` theorems, `8/8` `neg_ctrl_*`, axioms $\subseteq \{\text{propext}, \text{Classical.choice}, \text{Quot.sound}\}$.

## 4. Live 48-SM GB10 Silicon Telemetry (`experiments/frontier_8h_quantum/receipts/W1_QUANTUM_RECEIPT.md`)

- **HMMA:** `GB10_HMMA_UNITARY_GRAM_PASS` `BH(46, 6)` (`re_diffs=0, im_diffs=0, neg_ctrl_diffs=1012`) & `BH(74, 6)` (`re_diffs=0, im_diffs=0, neg_ctrl_diffs=2664`), `fault=0x00000000`, `XID_DELTA=0`
- **OMMA:** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=524288`, `peak_sm121_tflops=838.617` dual / `901.603` single, `total_tflops_executed=494.780`, `fault=0x00000000`, `XID_DELTA=0`, PID `105072` untouched, slice `0x0C000000`.
