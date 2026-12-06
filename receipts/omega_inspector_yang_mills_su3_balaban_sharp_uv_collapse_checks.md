# Audit Receipt — Paper #411 (`yang_mills_su3_balaban_sharp_uv_collapse`, Foundational Balaban Lemma #11)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `c27a9696f7293cb6c136bb2ac3d3fc0f546d8356` (Module #30; cumulative suite 30 modules, 79,260 lines, 570/570 `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #30 (`proofs/yang_su3_mathlib/SU3BalabanSharpUVCollapse.lean`):**
  - SHA-256: `3f74f087d0a1960dc4dd4fa8ead2ac4c693addd5c64fbf9a20cb3f2c80897398` (`2,931` lines)
  - Spark `lake build SU3BalabanSharpUVCollapse`: `Build completed successfully (8690 jobs). BUILD_RC=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`20/20` = `14` positive + `6` `neg_ctrl_01..06`): `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanSharpUVCollapseCompanion.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `36` `#print axioms` declarations (`22` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_crude_lambda_min_overshoots_hBFS_trace`, `neg_ctrl_02_naive_cosh_moment_overshoots_exact_wick`, `neg_ctrl_03_lemma10_cubic_cumulant_fails_at_6e5`, `neg_ctrl_04_undersized_log_cutoff_fails_peierls_slope`, `neg_ctrl_05_nonabelian_cubic_det_vanishes_for_collinear_links`, `neg_ctrl_06_canyon_open_at_beta_6_for_sharp_uv_estimate` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sharp_uv_collapse.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sharp_uv_collapse_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_sharp_uv_collapse.omp` (672 bytes): SHA-256 `72888f399d0801f0cec6eabb2c713237bc7da076adbefe1beba11a7350a27c04`
  - `omh08_x0`: `0x3124326416c9e517`
  - `root_digest`: `0x9e1812d98d33acb0`
  - Witness stdout SHA-256 (3-node identical): `3bc61fac504de9bdc8e339b7095968c63ef4359e627c3d934d983af616ca78c2`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #410 (Lemma #10): https://zenodo.org/records/24885765
- Paper #408 (Lemma #9): https://zenodo.org/records/24885587
- Paper #405 (Lemma #8): https://zenodo.org/records/24885320
- Paper #397 (Lemma #5): https://zenodo.org/records/24884568
- Paper #396 (Lemma #4): https://zenodo.org/records/24884479

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$ on finite periodic tori of every size $M \ge 1$.
- $\beta \ge 600{,}000$ is strictly where this sharp analytic upper estimate certifies multi-step UV stability (never claiming physical failure below $600{,}000$).
- The remaining intermediate crossover canyon $(0.451, 600{,}000)$ and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
