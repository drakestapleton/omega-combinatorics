# Audit Receipt — Paper #397 (`yang_mills_su3_balaban_background_gaussian`, Foundational Balaban Lemma #5)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `f70d0c8b58ffe9f5e59058c8be29b6814f5e9f42` (Module #22; cumulative suite 22 modules, 57,864 lines, 397/397 `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module (`proofs/yang_su3_mathlib/SU3BalabanBackgroundGaussian.lean`):**
  - SHA-256: `eeb47f5e8bd8ba2d7c93bbae3d3d02aebbde4a5c61861f761e547e8f8328b549` (`2,339` lines, `18` theorems + `57` lemmas = `75` proved results)
  - Spark `lake build SU3BalabanBackgroundGaussian`: `Build completed successfully (8684 jobs). BUILD_RC=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`21/21` = `15` positive + `6` `neg_ctrl_01..06`): `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanBackgroundGaussianCompanion.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`): `axioms: []` (16/16 strictly zero-axiom, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `37` `#print axioms` declarations (`23` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_linear_face_bridge_incompatibility`, `neg_ctrl_02_naive_quadratic_remainder_also_fails`, `neg_ctrl_03_nonabelian_cubic_vertex_nonzero`, `neg_ctrl_04_wrong_sign_interblock_breaks_gap`, `neg_ctrl_05_combes_thomas_fails_at_large_mu`, `neg_ctrl_06_alpha_half_cutoff_diverges` in Mathlib + `neg_ctrl_01..08` in zero-axiom companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_background_gaussian.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_background_gaussian_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_background_gaussian.omp` (672 bytes): SHA-256 `ef1c8b9d98f22a7d82ff4f05dca212f8301a3a6982e47e097d6a78f7450b5ae4`
  - `omh08_x0`: `0xe4d92d20d9397531`
  - `root_digest`: `0x89503deadcfc5626`
  - Witness stdout SHA-256 (3-node identical): `9736c13d1e2dcf7301dbec3142b5c4ad5634f99ac1d3c3a92f4550f48e7a7e49`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #396 (Lemma #4): https://zenodo.org/records/24884479
- Paper #393 (Lemma #3): https://zenodo.org/records/24882974
- Paper #383 (Factorized RG): https://zenodo.org/records/24872346
- Paper #382 (Lemma #2): https://zenodo.org/records/24870766
- Paper #380 (Lemma #1): https://zenodo.org/records/24869558

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$ on finite periodic tori of every size $M \ge 1$.
- $\beta \ge 10^{21}$ is strictly the coupling where this analytic upper estimate first certifies both small-field cubic/quartic face-bridge KP and large-field 8D axial Peierls polymer gases simultaneously (never claiming physical failure below $10^{21}$).
- Haar-Jacobian determinant integration, path-averaged block-spin kernels (Lemma #6), the intermediate crossover band around $\beta = 6.0$, and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
