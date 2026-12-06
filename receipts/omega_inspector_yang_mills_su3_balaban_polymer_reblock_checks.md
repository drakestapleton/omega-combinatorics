# Audit Receipt — Paper #408 (`yang_mills_su3_balaban_polymer_reblock`, Foundational Balaban Lemma #9)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `fee73b8829fab0a2d2390508331b98c4ea3cd1ae` (Module #28; cumulative suite 28 modules, 74,116 lines, 536/536 `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #28 (`proofs/yang_su3_mathlib/SU3BalabanPolymerReblock.lean`):**
  - SHA-256: `51a655c08ae9e927916e03e8d9f0e73f0cf45ca1628c9f552d04019f20a8b17d` (`1,158` lines)
  - Spark `lake build SU3BalabanPolymerReblock`: `Build completed successfully (8688 jobs). BUILD_RC=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`15/15` = `9` positive + `6` `neg_ctrl_01..06`): `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanPolymerReblockCompanion.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `31` `#print axioms` declarations (`17` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_unextracted_marginal_fails_contraction`, `neg_ctrl_02_relevant_dim2_mass_blows_up`, `neg_ctrl_03_naive_unrescaled_16block_blows_up`, `neg_ctrl_04_oversized_ball_breaks_riccati_contraction`, `neg_ctrl_05_lemma5_cutoff_fails_vanishing_source`, `neg_ctrl_06_uv_estimate_open_at_beta_6` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_polymer_reblock.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_polymer_reblock_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_polymer_reblock.omp` (672 bytes): SHA-256 `f84a18579b900c9a0b4425267112657428758c2d2edf68b98c4067e7898de427`
  - `omh08_x0`: `0x6ef86cca5149940d`
  - `root_digest`: `0x62967951736c39e2`
  - Witness stdout SHA-256 (3-node identical): `14ec6e2f13dfdacf3cf12f2d92cab7935469e994434b244bb4ba1190058ee1d8`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #405 (Lemma #8): https://zenodo.org/records/24885320
- Paper #403 (Lemma #7): https://zenodo.org/records/24884967
- Paper #397 (Lemma #5): https://zenodo.org/records/24884568
- Paper #396 (Lemma #4): https://zenodo.org/records/24884479
- Paper #393 (Lemma #3): https://zenodo.org/records/24883683

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$ on finite periodic tori of every size $M \ge 1$.
- $\beta \ge 10^{36}$ is strictly where this analytic upper estimate simultaneously certifies all four 1-step sources below $1/10000$ (not a physical failure bound below $10^{36}$).
- The intermediate crossover canyon $(0.451, 10^{36})$ and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
