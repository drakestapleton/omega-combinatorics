# `omega-inspector` Static, Capsule, 3-Node & Hardware Verification Receipt — `labs_17_world_records_n228_268`

- **Manuscript:** Seventeen New General Low-Autocorrelation Binary Sequence (LABS) World Records Across $N = 228\text{--}268$ (Including $N=234$, $E=3021$, $F=9.0626 > 9.0$) Certified with Axiom-Free Lean 4 Proofs and Live 48-SM Blackwell GB10 Verification
- **Audit Date (UTC):** `2026-12-02`
- **Oracle Policy:** Zero Wolfram (`omega-inspector` + axiom-free Lean 4.36.0 + standalone Python 3 brute-force verifier + 3-node ARM64 + live 48-SM Blackwell GB10 silicon)

## 1. `omega-inspector scan --strict --json` (5/5 Pure-`OM-2` Files CLEAN, `reg_over=0`)

| Source File | SHA-256 | `rc` | Verdict | `reg_over` | `call_cycles` |
|---|---|---:|---|---:|---:|
| `experiments/frontier_8h_labs/labs_grace_mts.om` | `33f3b9ec87f9dec88a7e6602b12a6e744cd457e65dcd6a1380c05cf8426d6251` | `0` | `CLEAN` | `0` | `0` |
| `experiments/frontier_8h_labs/labs_gb10_hmma_collider.om` | `01fcfcf519b0144e8e42285c8e302b9165601e3153dc0db4e84643b84b246536` | `0` | `CLEAN` | `0` | `0` |
| `experiments/frontier_8h_labs/labs_gb10_1pflop_omma.om` | `0d9a8973fc676f397a53022095704fd077e9282fbdd32eed05ff825f985776cf` | `0` | `CLEAN` | `0` | `0` |
| `src/omsci_labs_17_world_records_n228_268.om` | (pinned in `SHA256SUMS.txt`) | `0` | `CLEAN` | `0` | `0` |
| `src/omsci_labs_17_world_records_n228_268_publish.om` | (pinned in `SHA256SUMS.txt`) | `0` | `CLEAN` | `0` | `0` |

## 2. 672-Byte `OMSC01` Capsule & 3-Node Bit-Exact Parity

- **Capsule:** `paper/labs_17_world_records_n228_268.omp` (`672` bytes)
- **`omh08_x0`:** `0x95d8f4f994d2b7af`
- **`root_digest`:** `0x0206dca324e7526b`
- **SHA-256 (3/3 physical nodes bit-identical):** `6beb0a984ec6dd636e252c0ecbf571c8683d0c5178437a4d616b7ca1199ecc91`
  - Apple Silicon MacBook (`a64macos`): `6beb0a984ec6dd636e252c0ecbf571c8683d0c5178437a4d616b7ca1199ecc91`
  - NVIDIA DGX Spark (`aarch64`): `6beb0a984ec6dd636e252c0ecbf571c8683d0c5178437a4d616b7ca1199ecc91`
  - Raspberry Pi 5 `hub` (`aarch64`): `6beb0a984ec6dd636e252c0ecbf571c8683d0c5178437a4d616b7ca1199ecc91`
- **`omega-inspector verify-capsule`:** `rc=0`, `verdict=PASS`
- **1-Bit Tamper Control (byte 192 XOR 1):** `omega-inspector verify-capsule` `rc=61`, `omsci_labs_17_world_records_n228_268_publish` `rc=61`

## 3. Axiom-Free Lean 4.36.0 Formal Proof (`proofs/LabsWorldRecordsW2.lean`)

- **SHA-256:** `bbf40ff796cbfeb18a9dc18a88e6151df5e37b8ca67187d9e412a42d8c3d7ff4`
- **Spark Compile:** `EXIT_CODE=0`, `0 sorry`, `0 admit`, `0 native_decide`, `0 Mathlib`, `23` theorems (`17` records + `6/6` broken-model negative controls refuted), **0 axioms** (`does not depend on any axioms` on all 23).

## 4. Live 48-SM GB10 Silicon Telemetry (`experiments/frontier_8h_labs/RECEIPT_W2.md`)

- **Scope:** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `GB10_HMMA_LABS_PARITY_PASS diffs=0`, `payload_bytes` up to `590848` (`N=258, 262`), `524288` (`N=256`), `507904` (`N=234`), `fault=0x00000000`, `XID_DELTA=0`, PID `105072` untouched, slice `0x08000000`.
