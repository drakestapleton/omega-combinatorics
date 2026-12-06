# Audit Receipt — Paper #414 (`yang_mills_su3_balaban_twoloop_uv_bridge`, Foundational Balaban Lemma #12)

- **Date:** 2026-12-06
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `9385c4ba689a9197d25ca5ed337f6859b5a28af0` (Module #31; cumulative suite 31 modules, 81,604 lines, 594/594 `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #31 (`proofs/yang_su3_mathlib/SU3BalabanTwoLoopUVBridge.lean`):**
  - SHA-256: `3572007877e50afaee1522f119bb1e738b9f686a0279d0ad6ad311e768a41e60` (`2,344` lines)
  - Spark `lake build SU3BalabanTwoLoopUVBridge`: `Build completed successfully (8691 jobs). BUILD_RC=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`24/24` = `18` positive + `6` `neg_ctrl_01..06`): `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanTwoLoopUVBridgeCompanion.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `40` `#print axioms` declarations (`26` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_one_loop_only_flow_diverges_from_rLambda_exact`, `neg_ctrl_02_wrong_sign_two_loop_doubles_drift`, `neg_ctrl_03_unweighted_hBFS_fails_20000_threshold`, `neg_ctrl_04_81block_geometry_rejects_33block_radius`, `neg_ctrl_05_unrescaled_16block_fails_at_rho_110`, `neg_ctrl_06_canyon_open_at_beta_6_for_twoloop_uv_estimate` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_twoloop_uv_bridge.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_twoloop_uv_bridge_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_twoloop_uv_bridge.omp` (672 bytes): SHA-256 `5bfd4ceeef56bb205b9a8b5d71f5ba66a5356e8e96dabf8b39f6ed9e6843647d`
  - `omh08_x0`: `0xe8b035cc414541bd`
  - `root_digest`: `0xf69977de5f3e3e3b`
  - Witness stdout SHA-256 (3-node identical): `6b238b658f1b2da1fba3eb94924e50806049f7f51b3acb0d6033430f77ea7a85`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #411 (Lemma #11): https://zenodo.org/records/24886182
- Paper #410 (Lemma #10): https://zenodo.org/records/24885765
- Paper #408 (Lemma #9): https://zenodo.org/records/24885587
- Paper #405 (Lemma #8): https://zenodo.org/records/24885320
- Paper #393 (Challenge C `E2`): https://zenodo.org/records/24883683

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$ on finite periodic tori of every size $M \ge 1$.
- $\beta \ge 20{,}000$ (5-channel SF/LF collapse) and $\beta \ge 30{,}000$ (full 24-plaquette block sum) are strictly where this sharp analytic upper estimate certifies multi-step UV stability (never claiming physical failure below $20{,}000$).
- The remaining intermediate crossover canyon $(0.451/0.656, 20{,}000)$ and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
