# `omega-inspector` Static, Capsule, 3-Node & Hardware Verification Receipt — `labs_16_world_records_n270_300`

- **Manuscript:** Sixteen New General Low-Autocorrelation Binary Sequence (LABS) World Records Across $N = 270\text{--}300$ ($-7{,}580$ Cumulative Energy) Certified with Axiom-Free Lean 4 Proofs and 0.944 PFLOP/s Blackwell GB10 Verification
- **Audit Date (UTC):** `2026-12-02`
- **Oracle Policy:** Zero Wolfram (`omega-inspector` + axiom-free Lean 4.36.0 + standalone Python 3 brute-force verifier + 3-node ARM64 + live 48-SM Blackwell GB10 silicon)

## 1. `omega-inspector scan --strict --json` (5/5 Pure-`OM-2` Files CLEAN, `reg_over=0`)

- `experiments/frontier_8h_labs/labs_grace_mts.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `experiments/frontier_8h_labs/labs_gb10_hmma_collider.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `experiments/frontier_8h_labs/labs_gb10_1pflop_omma.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `src/omsci_labs_16_world_records_n270_300.om`: `rc=0`, `CLEAN`, `max_regs=11`, `reg_over=0`
- `src/omsci_labs_16_world_records_n270_300_publish.om`: `rc=0`, `CLEAN`, `reg_over=0`

## 2. 672-Byte `OMSC01` Capsule & 3-Node Bit-Exact Parity

- **Capsule:** `paper/labs_16_world_records_n270_300.omp` (`672` bytes)
- **`omh08_x0`:** `0xe685def0db33f306`
- **`root_digest`:** `0x17a018e46cbea5db`
- **SHA-256 (3/3 physical nodes bit-identical):** `e17964c8ffb0b1fa1890c9d2e8c20a6d14c0326d76fabd055fbda44c2e55a85b`
- **`omega-inspector verify-capsule`:** `rc=0`, `verdict=PASS`; 1-bit tamper (byte 192 XOR 1): `rc=61`

## 3. Axiom-Free Lean 4.36.0 (`proofs/LabsWorldRecordsW1.lean`)

- **SHA-256:** `28ffcc35f0e36df727fb6a7f3eccfb30a1c703d5ae0bbf74213822403df0836b`
- **Spark Compile:** `EXIT_CODE=0`, `0 sorry`, `0 native_decide`, `0 Mathlib`, `22` theorems (`16` records + `6/6` `neg_ctrl_*`), **0 axioms** on all 22.

## 4. Live 48-SM GB10 Silicon Telemetry (`experiments/frontier_8h_labs/RECEIPT_W1.md`)

- **HMMA:** `GB10_HMMA_LABS_PARITY_PASS diffs=0`, `payload_bytes=608256`, `fault=0x00000000`, `XID_DELTA=0`
- **OMMA:** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=524288`, `peak_sm121_tflops=944.574` (`0.944 PFLOP/s`), `total_tflops_executed=277.076`, `fault=0x00000000`, `XID_DELTA=0`, PID `105072` untouched.
