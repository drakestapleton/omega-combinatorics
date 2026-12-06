# Verification Receipt: Paper #396 (`yang_mills_su3_balaban_sharp_lie_peierls`)

- **Title:** First-Principles Mathlib Lean 4 Proof of Foundational Balaban Lemma #4: 8D Two-Factor SU(3) Lie-Ball Haar Lower Bound, Exact `17x17` `Q_4` BFS Chord Hessian Nonlinear Lift, and 33-Block 9-Clique Fernandez-Procacci Convergence
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Date:** 2026-12-05
- **Compute Scope:** `CPU_ONLY` (zero GPU claims, zero Wolfram, zero C/gcc, zero Python runtime dependencies)

## 1. Dual-Node Lean 4 Formal Proof Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms)

- **Mathlib Module #21:** `proofs/yang_su3_mathlib/SU3BalabanSharpLiePeierls.lean`
  - Lines: `3,274`
  - SHA-256: `f7ba6a7aa74b5a1b312ccf7cd3b933ca00c084f1858c1c0d2d80e7185fc245bc`
  - Source `yang` commit: `bd4bbba82ac03f04aecc8576754f50657be30430` (Spark Mathlib Lean `4.32.0`, `lake build SU3BalabanSharpLiePeierls` `8,683` jobs, `0` errors, `0` warnings; cumulative `yang` suite `21` modules / `55,525` lines / `376/376` `#print axioms`)
  - Audited `#print axioms`: `30/30` (`24` positive + `6` `neg_ctrl_01..06`), `axioms: [propext, Classical.choice, Quot.sound]`, `0 sorry`, `0 native_decide`
  - Main theorems: `su3_two_factor_surjective`, `su3Haar_frobBall_ge_8d`, `su3_block_peierls_8d_explicit_at_half`, `su3_block_peierls_8d_explicit_at_one`, `su3_block_peierls_exact_lie_volume_bridge`, `q4HBFS_exact_inv48_and_proj`, `q4HBFS_tree_gauge_invariance_det_82944`, `q4HBFS_spectral_gap_gt_quarter`, `su3_block_interior_sharp_nonlinear_gap`, `su3_33_block_9_clique_cover`, `su3_fp9_strictly_dominates_kp_all_sizes`, `su3_block_large_field_kp_explicit_431_and_207`, `su3_sharp_peierls_wires_multistep_stability`
  - `broken_model_controls` (`14` total = `6` Mathlib + `8` zero-axiom companion, all refuted by Lean 4): `neg_ctrl_01_18d_box_fails_at_8d_threshold`, `neg_ctrl_02_h_bfs_fails_above_26_100`, `neg_ctrl_03_unfixed_tree_has_zero_mode`, `neg_ctrl_04_u3_central_phase_outside_su3`, `neg_ctrl_05_antipodal_and_6clique_fail_n33`, `neg_ctrl_06_oversized_eps_breaks_axial_margin`, `neg_ctrl_01_old_18d_exponent_worse_than_8d` .. `neg_ctrl_08_beta6_below_207_upper_cert_threshold`
- **Zero-Mathlib Companion:** `proofs/SU3BalabanSharpLiePeierlsCompanion.lean`
  - Dual-node verified identically on DGX Spark Lean `4.36.0` and Apple Silicon MacBook Lean `4.32.2`
  - Audited `#print axioms`: `16/16` (`8` positive + `8` `neg_ctrl_*`), `axioms: []` (strictly zero-axiom), `0 sorry`, `0 native_decide`
  - Combined Lean 4 coverage: `46` audited declarations (`32` positive + `14` broken-model `neg_ctrl_*`)

## 2. Pure Seeded `OM-2` Static Scan, 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher

- `omega-inspector scan --strict`:
  - `src/omsci_yang_mills_su3_balaban_sharp_lie_peierls.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`)
  - `src/omsci_yang_mills_su3_balaban_sharp_lie_peierls_publish.om`: `rc=0 CLEAN`
- **3-Node Bit-Exact 672-Byte Capsule (`paper/yang_mills_su3_balaban_sharp_lie_peierls.omp`):**
  - Apple Silicon MacBook (`a64macos`) == DGX Spark Grace (`aarch64`) == Raspberry Pi 5 `hub` (`aarch64`)
  - Capsule SHA-256: `1a3b00cdc7bb7924a93fa2a35c669ab5aa7b15cbfeea2ac949dbdd10520aa539`
  - `omh08_x0`: `0xa6308460293a01c7`
  - `root_digest`: `0xb7bd79fd47f96965`
  - Witness `.out` SHA-256: `3922c75796b45622b2b092ff2bb0d101f62887d565ef94fee02244d2a3a38e71`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - Internal capsule tamper guards: `6/6 PASS` (`rc=61..66`)
  - External 1-bit tamper on publisher (`TEX1`): `rc=61`, `0` emitted bytes
- **Typesetting & Copy Hygiene:**
  - Sole-author voice (`I`/`my`/`me`): `PLURAL_HITS=0`
  - `tectonic` PDF compilation: `OVERFULL_HBOX=0`

## 3. Honest Scope & Cross-Cited References

- Fixed lattice spacing `a > 0`; `beta >= 207 / 431` is strictly the coupling where this analytic upper estimate first certifies the step (never claiming physical failure below it); the intermediate crossover canyon `(0.451/0.656, 207)`, background-field face-bridge decoupling (Lemma `#5`), and the Clay Millennium continuum limit (`a -> 0`) remain explicitly OPEN.
- Cross-cited live Zenodo records (verified HTTP `200`):
  - Paper `#393`: https://zenodo.org/records/24882974
  - Paper `#392`: https://zenodo.org/records/24882894
  - Paper `#383`: https://zenodo.org/records/24872346
  - Paper `#382`: https://zenodo.org/records/24870766
  - Paper `#380`: https://zenodo.org/records/24869558
