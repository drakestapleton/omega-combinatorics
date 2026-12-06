# Audit Receipt — Paper #410 (`yang_mills_su3_balaban_parity_uv_collapse`, Foundational Balaban Lemma #10)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `641db20908819647da69a8df8490e41c5cb8d05c` (Module #29; cumulative suite 29 modules, 76,329 lines, 550/550 `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #29 (`proofs/yang_su3_mathlib/SU3BalabanParityUVCollapse.lean`):**
  - SHA-256: `f1d5674337be59545b2798dc4bf577b2930b98e62646688bb91e9914d22665c2` (`2,213` lines)
  - Spark `lake build SU3BalabanParityUVCollapse`: `Build completed successfully (8689 jobs). BUILD_RC=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`14/14` = `8` positive + `6` `neg_ctrl_01..06`): `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanParityUVCollapseCompanion.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `13/16` strictly `[]`, `3/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `30` `#print axioms` declarations (`16` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_nonzero_source_breaks_parity_symmetry`, `neg_ctrl_02_even_quartic_does_not_cancel_by_parity`, `neg_ctrl_03_naive_pointwise_cubic_diverges_at_1e12`, `neg_ctrl_04_lemma9_cutoff_fails_peierls_margin_at_1e12`, `neg_ctrl_05_beta_zero_haar_damped_det_pos_vs_undamped_zero`, `neg_ctrl_06_canyon_open_at_beta_6_for_parity_cumulant` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_parity_uv_collapse.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_parity_uv_collapse_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_parity_uv_collapse.omp` (672 bytes): SHA-256 `1d6e9298e81610c65d6058d3ddd2575e0ae621b1822787af8407a2a96323a316`
  - `omh08_x0`: `0x961d91d7c6a5d8e9`
  - `root_digest`: `0x5010c7d44ca5bc40`
  - Witness stdout SHA-256 (3-node identical): `eb6f3e61a2575cdf68fa9ca298780a34c7088264ec405bddc7a037e6a00ad243`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #408 (Lemma #9): https://zenodo.org/records/24885587
- Paper #405 (Lemma #8): https://zenodo.org/records/24885320
- Paper #403 (Lemma #7): https://zenodo.org/records/24884967
- Paper #397 (Lemma #5): https://zenodo.org/records/24884568

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$ on finite periodic tori of every size $M \ge 1$.
- $\beta \ge 10^{12}$ is strictly where this analytic upper estimate first certifies all five channels simultaneously below $1/10000$ (never claiming physical failure below $10^{12}$).
- The narrowed intermediate crossover canyon $(0.451, 10^{12})$ and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
