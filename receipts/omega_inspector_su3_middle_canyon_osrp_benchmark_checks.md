# Audit Receipt — Paper #412 (`su3_middle_canyon_osrp_benchmark`, Phase B 1.365B-Plaquette Middle-Canyon Benchmark)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (20-core DGX Spark Grace ARM64 Pure Seeded OM-2 Monte Carlo + Zero-Mathlib Dual-Node Lean 4; Grace CPU execution only, Zero C, Zero Python, Zero Wolfram)
- **Dataset:** `17` independent ensembles (`9` on $12^4$ = `358,318,080` plaquettes + `8` on $16^4$ = `1,006,632,960` plaquettes = `1,364,951,040` total plaquettes; `16` Cold/Hot chains & `320` thermalized configs each, $|\Delta P_3^{\mathrm{hc}}| \le 0.00026$), archived in `receipts/mc_L12/` and `receipts/mc_L16/` plus `receipts/su3_middle_canyon_osrp_benchmark_receipt.md`.

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, ZERO `Classical.choice`)
- **Zero-Mathlib Dual-Node Law (`proofs/SU3MiddleCanyonBenchmarkLaw.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`26/26` = `11` positive + `15` `neg_ctrl_01..15`, `15/26` strictly `[]`, `11/26` `[propext]` / `[propext, Quot.sound]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`): `axioms: [propext, Quot.sound]`
- broken_model_controls: 15 (`neg_ctrl_01..15` in `SU3MiddleCanyonBenchmarkLaw.lean`, all refuted identically on MacBook `4.32.2` and Spark `4.36.0`).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/su3_middle_canyon_probe.om`: `rc=0 CLEAN`
- `omega-inspector scan --strict src/su3_middle_canyon_agg.om`: `rc=0 CLEAN`
- `omega-inspector scan --strict src/omsci_su3_middle_canyon_osrp_benchmark.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_su3_middle_canyon_osrp_benchmark_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/su3_middle_canyon_osrp_benchmark.omp` (672 bytes): SHA-256 `efa0d6f89f3a73cb187aca6a236248681629f11a19566d0250f87500e9da9692`
  - `omh08_x0`: `0xfea1ddb3ad9d93c3`
  - `root_digest`: `0x6b63f2c8e2665b63`
  - Witness stdout SHA-256 (3-node identical): `6a3a7c1d6496d6a3bd60c6de1e247ea129fb29c681da4f3206a0dafe4c4b8b41`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #402 (Track 3 $48^4\to 6^4$ + $24^4$ GEVP): https://zenodo.org/records/24884884
- Paper #401 (Wave 7 Static Potential & Casimir): https://zenodo.org/records/24884802
- Paper #400 (Wave 5 Polyakov Deconfinement): https://zenodo.org/records/24884758
- Paper #398 (Milestone 3 Zero-Diagonal-RP): https://zenodo.org/records/24884642
- Paper #390 (OS-RP Contraction Canyon): https://zenodo.org/records/24883039

## 4. Honest Mathematical Scope Boundary
- All Monte Carlo values are finite-volume ($L \le 16$), fixed-coupling ($a > 0$), `CPU_ONLY` statistical jackknife estimates; bare (unsmeared) OS-RP GEVP correlators upper-bound the true ground-state mass.
- Absence of $L^4$ scaling between $12^4$ and $16^4$ and Gaussian $B_4 \approx 0$ at $\beta = 5.54$ are strong finite-volume empirical evidence against a bulk phase transition, not a rigorous infinite-volume proof.
- Infinite-volume analyticity across the middle canyon $(0.451, 600{,}000)$ and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
