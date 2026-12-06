# `omega-inspector` Static, Capsule, 3-Node & Hardware Verification Receipt — `labs_14_world_records_n318_391`

- **Manuscript:** Fourteen New Odd and Even General LABS World Records Across $N = 318\text{--}391$ ($-3{,}402$ Cumulative Energy, Including Skew-Symmetric Odd $N = 361$, $E = 8356$, $F = 7.7980$) Certified with Axiom-Free Lean 4 Proofs
- **Audit Date (UTC):** `2026-12-02`
- **Oracle Policy:** Zero Wolfram (`omega-inspector` + axiom-free Lean 4.36.0 + standalone Python 3 brute-force verifier + 3-node ARM64 + live 48-SM Blackwell GB10 silicon)

## 1. `omega-inspector scan --strict --json` (5/5 Pure-`OM-2` Files CLEAN, `reg_over=0`)

- `experiments/frontier_8h_labs/labs_grace_mts.om`, `labs_gb10_hmma_collider.om`, `labs_gb10_1pflop_omma.om`: `rc=0`, `CLEAN`, `reg_over=0`
- `src/omsci_labs_14_world_records_n318_391.om`: `rc=0`, `CLEAN`, `max_regs=11`, `reg_over=0`
- `src/omsci_labs_14_world_records_n318_391_publish.om`: `rc=0`, `CLEAN`, `reg_over=0`

## 2. 672-Byte `OMSC01` Capsule & 3-Node Bit-Exact Parity

- **Capsule:** `paper/labs_14_world_records_n318_391.omp` (`672` bytes)
- **`omh08_x0`:** `0x754d12b947361484`
- **`root_digest`:** `0xa53e1968b88d8c01`
- **SHA-256 (3/3 physical nodes bit-identical):** `c4b049a918ebfc0f6160b8b389801e2c25bcd82e5948da85fdbc94a0cf1a6cdd`
- **`omega-inspector verify-capsule`:** `rc=0`, `verdict=PASS`; 1-bit tamper: `rc=61`

## 3. Axiom-Free Lean 4.36.0 (`proofs/LabsWorldRecordsW3.lean`)

- **SHA-256:** `37619c5d89004c2488ed5709bd3fd4c3cd040cecb6717f4ad14d190577038b0f`
- **Spark Compile:** `EXIT_CODE=0`, `0 sorry`, `0 native_decide`, `0 Mathlib`, `20` theorems (`14` records + `6/6` `neg_ctrl_*`), **0 axioms** on all 20.

## 4. Live 48-SM GB10 Silicon Telemetry (`experiments/frontier_8h_labs/RECEIPT_W3.md`)

- **HMMA:** `GB10_HMMA_LABS_PARITY_PASS diffs=0`, `payload_bytes` up to `788480` (`N=337, 338`), `fault=0x00000000`, `XID_DELTA=0`, PID `105072` untouched, slice `0x08000000`.
