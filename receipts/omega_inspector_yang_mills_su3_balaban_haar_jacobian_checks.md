# Audit Receipt — Paper #405 (`yang_mills_su3_balaban_haar_jacobian`, Foundational Balaban Lemma #8)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `7ad2eb9f35116dfe9be7c005f689be990a2fc321` (Module #27; cumulative suite 27 modules, 72,958 lines, 521/521 `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #27 (`proofs/yang_su3_mathlib/SU3BalabanHaarJacobian.lean`):**
  - SHA-256: `6f0c992edb946ee1edfe8f7446dd11c21c36431bcbe43bff1e39e139a196e0f6` (`2,417` lines)
  - Spark `lake build SU3BalabanHaarJacobian`: `Build completed successfully (8686 jobs). BUILD_RC=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`18/18` = `12` positive + `6` `neg_ctrl_01..06`): `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanHaarJacobianCompanion.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `34` `#print axioms` declarations (`20` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_conjugate_locus_jacobian_vanishes`, `neg_ctrl_02_u3_central_breaks_killing_and_damping`, `neg_ctrl_03_bottcher_wenzel_sqrt2_sharp`, `neg_ctrl_04_wrong_sign_jacobian_exceeds_one`, `neg_ctrl_05_monolithic_jacobian_diverges_with_volume`, `neg_ctrl_06_critical_cutoff_fails_tail_decay` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_haar_jacobian.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_haar_jacobian_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_haar_jacobian.omp` (672 bytes): SHA-256 `6b7f0ac38c95070795e98207510ba3890ab600c04e96bc5279ce72964cdd3a3f`
  - `omh08_x0`: `0xbdfcb648a23061a7`
  - `root_digest`: `0x0f224b7444d67b86`
  - Witness stdout SHA-256 (3-node identical): `62fcdeeb4cdcb474f3afa079bd9b32584aec3122dba405ca54bda33fe6d3e6c7`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #403 (Lemma #7): https://zenodo.org/records/24884967
- Paper #399 (Lemma #6): https://zenodo.org/records/24884703
- Paper #397 (Lemma #5): https://zenodo.org/records/24884568
- Paper #396 (Lemma #4): https://zenodo.org/records/24884479

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$ on finite periodic tori of every size $M \ge 1$.
- $\beta \ge 10^{21}$ is strictly where this analytic upper estimate first certifies all four small/large-field and coupled-Gaussian tail bounds simultaneously (never claiming physical failure below $10^{21}$).
- Multi-step polymer reblocking (Lemma #9), the intermediate crossover band around $\beta = 6.0$, and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
