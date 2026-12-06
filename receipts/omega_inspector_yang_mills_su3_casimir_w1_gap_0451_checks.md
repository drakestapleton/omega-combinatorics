# Verification Receipt: Paper #392 (`yang_mills_su3_casimir_w1_gap_0451`)

- **Title:** Unconditional Full-Hilbert-Space 4D SU(3) Spectral Mass Gap Widened to `0 < beta <= 451/1000 = 0.451` (All `L >= 2`) via Second-Order `su(3)` Casimir-Stein `Lambda_G` Frobenius-`W_1` Bootstrap in Mathlib Lean 4 and Pure Seeded Omega
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Date:** 2026-12-05
- **Compute Scope:** `CPU_ONLY` (zero GPU claims, zero Wolfram, zero C/gcc, zero Python runtime dependencies)

## 1. Dual-Node Lean 4 Formal Proof Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms)

- **Mathlib Module #19:** `proofs/yang_su3_mathlib/SU3CasimirW1TightGap.lean`
  - Lines: `12,211`
  - SHA-256: `ea60f0170e66ff789677676eb8db756484e851fe533d2c4327c84dffa0d4835b`
  - Source `yang` commit: `96f01a5785ae1bc0f10850a864b35be066b8daa9` (Spark Mathlib Lean `4.32.0`, `lake build` `8,702` jobs, `0` errors, `0` warnings; cumulative `yang` suite `19` modules / `49,615` lines / `305/305` `#print axioms`)
  - Audited `#print axioms`: `36/36` (`32` positive + `4` `neg_ctrl_*`), `axioms: [propext, Classical.choice, Quot.sound]`, `0 sorry`, `0 native_decide`
  - Main theorems: `su3_w1_tight_unconditional_spectral_mass_gap_at_0451`, `su3_w1_tight_plaquette_spectral_edge_at_0451`, `su3RowW1TightAt_le_09995` (`6` bands × `42` boxes = `252` exact rational boxes `<= 0.9995 < 1`), `su3_haar_grad_Psi_sq_bounds` (`13/1215` sharp constant attained at `A = M = I_3`)
  - `broken_model_controls` (`12` total = `4` Mathlib + `8` zero-axiom companion, all refuted by Lean 4): `neg_ctrl_su3RowW1Tight_gt_one_at_046`, `neg_ctrl_m2b_fails_where_m2c_succeeds`, `neg_ctrl_u3_breaks_conv_phi_and_trace_sq`, `neg_ctrl_grad_Psi_sq_constant_13_over_1215_sharp`, `neg_ctrl_01_beta_046_exceeds_w1_tight_boundary` .. `neg_ctrl_08_single_site_l1_torus_degenerate`
- **Zero-Mathlib Companion:** `proofs/SU3CasimirW1TightGapCompanion.lean`
  - Dual-node verified identically on DGX Spark Lean `4.36.0` and Apple Silicon MacBook Lean `4.32.2`
  - Audited `#print axioms`: `16/16` (`8` positive + `8` `neg_ctrl_*`), `axioms: []` (strictly zero-axiom), `0 sorry`, `0 native_decide`
  - Combined Lean 4 coverage: `52` audited declarations (`40` positive + `12` broken-model `neg_ctrl_*`)

## 2. Pure Seeded `OM-2` Static Scan, 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher

- `omega-inspector scan --strict`:
  - `src/omsci_yang_mills_su3_casimir_w1_gap_0451.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`)
  - `src/omsci_yang_mills_su3_casimir_w1_gap_0451_publish.om`: `rc=0 CLEAN`
- **3-Node Bit-Exact 672-Byte Capsule (`paper/yang_mills_su3_casimir_w1_gap_0451.omp`):**
  - Apple Silicon MacBook (`a64macos`) == DGX Spark Grace (`aarch64`) == Raspberry Pi 5 `hub` (`aarch64`)
  - Capsule SHA-256: `4828e7ddc5e3053f2a208db97e1e3610f4553ba633513f26989019441d46d9a0`
  - `omh08_x0`: `0xa2b88f967d7db4dc`
  - `root_digest`: `0x2b9edd3522fc4bf7`
  - Witness `.out` SHA-256: `cac70fdc5449d7b5b910ce13b770fcd3e66510b314892eef2441fbfd52267f2f`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - Internal capsule tamper guards: `6/6 PASS` (`rc=61..66`)
  - External 1-bit tamper on publisher (`TEX1`): `rc=61`, `0` emitted bytes
- **Typesetting & Copy Hygiene:**
  - Sole-author voice (`I`/`my`/`me`): `PLURAL_HITS=0`
  - `tectonic` PDF compilation: `OVERFULL_HBOX=0`

## 3. Honest Scope & Cross-Cited References

- Fixed lattice spacing `a > 0`, all `L >= 2`, all `0 < beta <= 451/1000 = 0.451`; shatters `3x` (`2.838x` vs Paper `#387` `1.28`) and `10x` (`9.534x` vs Paper `#378` `4.30`) directly inside full-Hilbert-space Mathlib.
- The remaining finite crossover canyon and the Clay Millennium continuum limit (`a -> 0`) remain explicitly OPEN.
- Cross-cited live Zenodo records (verified HTTP `200`):
  - Paper `#387`: https://zenodo.org/records/24876950
  - Paper `#384`: https://zenodo.org/records/24873288
  - Paper `#379`: https://zenodo.org/records/24869469
  - Paper `#378`: https://zenodo.org/records/24868802
  - Paper `#345`: https://zenodo.org/records/24851884
