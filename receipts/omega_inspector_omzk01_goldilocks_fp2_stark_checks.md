# `omega-inspector` Static, Capsule, 3-Node & Hardware Verification Receipt — `omzk01_goldilocks_fp2_stark`

- **Manuscript:** OMZK01: A 128-Bit Post-Quantum Goldilocks $\mathbb{F}_{p^2}$ FRI ZK-STARK Implemented in Pure Seeded Omega (`OM-2`) with Zero-Mathlib Lean 4 Soundness Proofs and 3-Node Bit-Exact Parity
- **Audit Date (UTC):** `2026-12-02`
- **Oracle Policy:** Zero Wolfram (`omega-inspector` + Lean 4.36.0 + standalone Python 3 binary proof verifier + 3-node ARM64 + live 48-SM Blackwell GB10 silicon)

## 1. `omega-inspector scan --strict --json` (4/4 Pure-`OM-2` Files CLEAN, `reg_over=0`)

| Source File | SHA-256 | `rc` | Verdict | `max_regs` | `reg_over` | `call_cycles` |
|---|---|---:|---|---:|---:|---:|
| `experiments/frontier_8h_zk/omzk01_stark.om` | `e7e5f7f3e102548cf758daff911d9044c032d65fa7853b81aee56ec7ac5692b9` | `0` | `CLEAN` | `11` | `0` | `0` |
| `experiments/frontier_8h_zk/omzk01_gb10_1pflop.om` | `8fcf04668be19c3eb0fbebc8ccf398e07c3eb4b2c616211f497b8df98e6db720` | `0` | `CLEAN` | `10` | `0` | `0` |
| `src/omsci_omzk01_goldilocks_fp2_stark.om` | (pinned in `SHA256SUMS.txt`) | `0` | `CLEAN` | `15` | `0` | `0` |
| `src/omsci_omzk01_goldilocks_fp2_stark_publish.om` | (pinned in `SHA256SUMS.txt`) | `0` | `CLEAN` | `11` | `0` | `0` |

## 2. 672-Byte `OMSC01` Capsule & 3-Node Bit-Exact Parity

- **Capsule:** `paper/omzk01_goldilocks_fp2_stark.omp` (`672` bytes)
- **`omh08_x0`:** `0x6fcfb7dedf6a8af1`
- **`root_digest`:** `0x14892aa57e5132da`
- **SHA-256 (3/3 physical nodes bit-identical):** `354a1b23c9e9c3c5396aab41fd7129a44b833028bce89c237ccac5194093ea94`
  - Apple Silicon MacBook (`a64macos`): `354a1b23c9e9c3c5396aab41fd7129a44b833028bce89c237ccac5194093ea94`
  - NVIDIA DGX Spark (`aarch64`): `354a1b23c9e9c3c5396aab41fd7129a44b833028bce89c237ccac5194093ea94`
  - Raspberry Pi 5 `hub` (`aarch64`): `354a1b23c9e9c3c5396aab41fd7129a44b833028bce89c237ccac5194093ea94`
- **`omega-inspector verify-capsule`:** `rc=0`, `verdict=PASS`
- **1-Bit Tamper Control (byte 192 XOR 1):** `omega-inspector verify-capsule` `rc=61`, `omsci_omzk01_goldilocks_fp2_stark_publish` `rc=61`

## 3. Lean 4.36.0 Formal Proof (`proofs/OmzkStarkLaw.lean`)

- **SHA-256:** `2782b106aa6e745f3dd6f7779c7f834dd5eea40bd102bd5839765c5ae1fe373b`
- **Spark Compile:** `EXIT_CODE=0`, `0 sorry`, `0 admit`, `0 native_decide`, `0 Mathlib`, `23` theorems, `7/7` broken-model negative controls refuted (`neg_ctrl_1`..`neg_ctrl_7`), axioms strictly $\subseteq \{\text{propext}, \text{Classical.choice}, \text{Quot.sound}\}$.

## 4. Live 48-SM GB10 Silicon Telemetry (`experiments/frontier_8h_zk/omzk01_gb10_receipt.log`)

- **Scope:** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=524288` (`279,168`-byte `omzk01_proof.bin` tiled to `8192 x 64B`), `gemm_shape=8192x64B_NVFP4_E2M1_OMMA_SF_SP_168128`, wall-clock-guarded `peak_sm121_tflops=865.301`, `total_tflops_executed=138.538`, `fault=0x00000000`, `XID_DELTA=0`, PID `105072` untouched.
