# Audit Receipt — Paper #417 (`su3_gb10_v6_closure_crossover_ape`)

- **Date:** 2026-12-06
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **GPU Scope:** `FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`, `payload_bytes=67108864`, `gemm_shape=4x1536x1536x112`, `NVIDIA_MODS=0`, `XID_DELTA=0`, `DMESG_BASE=1520 == DMESG_AFTER=1520`, `fault=0x00000000`, `pre_tv=0`, `post_tv=0`, self-healing 8-channel `omega-gpu-vfio` v6 `567ec841`, `SLICE_UNCACHED=0x7c0000000`, wrapped in `gb10-vfio-guard`).
- **CPU MC Scope:** `566,231,040`-plaquette $16^4$ spatially APE4/8/12-smeared $3\times 3$ variational $0^{++}$ & $2^{++}$ GEVP + $6\times 6$ APE8 Creutz scan on DGX Spark Grace CPU (`20` Cold/Hot chains per $\beta \in \{5.30, 5.40, 5.50, 5.54, 5.60, 5.70\}$).

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Zero `Classical.choice`)
- **File:** `proofs/SU3Gb10GroupClosureAndCrossoverApeLaw.lean` (SHA-256 `e835f1f9807857807f7916855c39df0659d8bc206ec3beac1a6ea5fe3405b502`)
- **Dual-Node Parity:** Verified byte-identically on MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (axiom stdout SHA-256 `0b893788d1f3df961c65519e43fb0a6ae97ab9fdf9890c407ce390c8f42b33ea`, `diff -u` empty)
- **Axioms:** `axioms: [propext, Quot.sound]` (`26/26` declarations = `11` positive + `15` broken-model negative controls; `21/26` strictly `[]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- broken_model_controls: 15 (`neg_ctrl_01` through `neg_ctrl_15`, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/su3_gb10_1pflop_engine.om`: `rc=0 CLEAN` (`max_regs=12`, `spill_regs=0`)
- `omega-inspector scan --strict src/su3_crossover_ape_gevp16.om`: `rc=0 CLEAN` (`max_regs=13`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_su3_gb10_v6_closure_crossover_ape.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_su3_gb10_v6_closure_crossover_ape_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/su3_gb10_v6_closure_crossover_ape.omp` (672 bytes): SHA-256 `f94c9a63de5bc6323e2c4a88722903fc10705dc4ab2eae59ea9d4afe2023f7cd`
  - `omh08_x0`: `0x4ad4f78c6668be38`
  - `root_digest`: `0x590ea893500294ce`
  - Witness stdout SHA-256 (3-node identical): `d264a855dfef413b31ef2fa2a8a51ca190a013db3f2cdb800b76e29201ee8e56`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints & Repositories (HTTP 200 Verified)
- Paper #402 (`48^4 -> 6^4` 12-Op & `24^4` GEVP): https://zenodo.org/records/24884884
- Paper #412 (`1.365B`-plaq `12^4`/`16^4` benchmark): https://zenodo.org/records/24886254
- Paper #413 (Wave 13 flux-tube imaging): https://zenodo.org/records/24886610
- Paper #415 (Wave 15 Swendsen MCRG): https://zenodo.org/records/24887073
- `omega-gpu-vfio` v6 commit: https://github.com/drakestapleton/omega-gpu-vfio/commit/567ec84167a6277768c83d90acf96a597a9cd6de

## 4. Honest Scope Boundary
- Live GB10 results carry `FULL_WORKLOAD_GPU_PASS` (`XID_DELTA=0`, `NVIDIA_MODS=0`, `fault=0x0`, `pre_tv=0`, `post_tv=0`); `2:4` Sparse NVFP4 is strictly a screening negative control (`31.7%..43.0%` error).
- Part 2 (`16^4` APE4/8/12 crossover dip) reports finite-volume (`L=16`), fixed-$a$ statistical Monte Carlo estimates (`20`-chain jackknife).
- Infinite-volume middle-canyon analyticity and the Clay Millennium 4D $\mathrm{SU}(3)$ continuum limit ($a \to 0$) remain explicitly OPEN.
