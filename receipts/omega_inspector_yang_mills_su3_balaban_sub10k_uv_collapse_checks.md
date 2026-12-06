# Audit Receipt — Foundational Balaban Lemma #13 (`yang_mills_su3_balaban_sub10k_uv_collapse`)

- **Date:** 2026-12-06
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `4da092ecdd023991cfa0f685a0ac98164984f8c8` (4-way `HEAD == spark/main == origin/main == github/main`; Module #32; cumulative suite `32` modules, `85,987` lines, `619/619` `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #32 (`proofs/yang_su3_mathlib/SU3BalabanSub10kUVCollapse.lean`):**
  - SHA-256: `5c100e704374d6050234069289f8ea7aa52d80759c1c829cecfa27d78f72e3e0` (`4,383` lines)
  - Spark `lake build SU3BalabanSub10kUVCollapse`: `Build completed successfully (8692 jobs). BUILD_RC=0` (`469s`), `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`25/25` = `19` positive + `6` `neg_ctrl_01..06`): `axioms: [propext, Classical.choice, Quot.sound]` (`1/25` `[propext, Quot.sound]`)
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanSub10kUVCollapseCompanion.lean`):**
  - SHA-256: `a851c7ae6652acc43a77e46c1b57d116762c862ddb54da22eb367aea7994961b`
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (axiom output SHA-256 `dfb837a63f032e9be2ac394294670ce9318f57af46e3652c72ce3f5174fa6337`)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `41` `#print axioms` declarations (`27` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_lemma12_hWt_fails_at_4500`, `neg_ctrl_02_kp33_rejects_fp8_radius`, `neg_ctrl_03_unit_ball_cutoff_fails_peierls_at_4500`, `neg_ctrl_04_conjugate_locus_det_vanishes`, `neg_ctrl_05_unrescaled_16block_fails_at_fp8_radius`, `neg_ctrl_06_canyon_open_at_beta_6_for_sub10k_uv_estimate` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sub10k_uv_collapse.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`), SHA-256 `b08d1e35044bcae893d382bdc74ecee5e11ff315e885706c02d95b9ab43fc1cc`
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sub10k_uv_collapse_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`), SHA-256 `2ad9a876b0091a4b4327fd574c8ce50a40bd87a3c66e86f94213802c9b1ae7cf`
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_sub10k_uv_collapse.omp` (`672` bytes): SHA-256 `e9668d62ff0a8097b31d74a94d9c2335e6fc422bf8ef49c6113513b34207cf82`
  - `omh08_x0`: `0x445b9cd23f542f4b`
  - `root_digest`: `0x5cbce7a093d9467b`
  - Witness stdout SHA-256 (3-node identical): `4bed124e396c7d1068011295b51b7c60cb6e30bb20f5b925884abccccf104959`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper (`seek=130`) `rc=61`, `0` bytes emitted.
- **2-Node Bit-Exact Fail-Closed Publisher (`MacBook == Spark`) & PDF Gate:**
  - `paper/yang_mills_su3_balaban_sub10k_uv_collapse.tex`: SHA-256 `9b37bd0b471a0ea29069883695cdfd8f95bc4a3b69a8169c47f74760cd8a7142`
  - `paper/yang_mills_su3_balaban_sub10k_uv_collapse.zenodo.json`: SHA-256 `a31651a89eff2b5870f6f304b3cd8b6cb4603754af0d1fbed921be37413b08c8` (`JSON_VALID=PASS`)
  - `paper/yang_mills_su3_balaban_sub10k_uv_collapse.cff`: SHA-256 `9ede76d4eb2bf8fca80aeb508d7ce84b0a85a6c8900658edddc2bdbac5d2cbe9`
  - `paper/yang_mills_su3_balaban_sub10k_uv_collapse.pdf` (`96,328` bytes): SHA-256 `46092e22c0fde2ab0b4852887a2aa78dcc49bdac212e593e4b42366071218124`, `tectonic rc=0`, `OVERFULL_HBOX=0`, `PLURAL_HITS=0`.

## 3. Cross-Cited Preprints (Canonical Live Zenodo URLs)
- Paper #414 (Lemma #12): https://zenodo.org/records/24886895
- Paper #411 (Lemma #11): https://zenodo.org/records/24886182
- Paper #410 (Lemma #10): https://zenodo.org/records/24885765
- Paper #408 (Lemma #9): https://zenodo.org/records/24885587
- Paper #405 (Lemma #8): https://zenodo.org/records/24885320
- Paper #396 (Lemma #4): https://zenodo.org/records/24884479
- *(Honest network note: `zenodo.org` was in an upstream timeout `HTTP 000` from both MacBook and Spark at packaging time `02:41 CST`; all 6 DOIs were previously HTTP `200` verified upon publication and will be re-verified HTTP `200` by `@pub-v2` prior to Zenodo minting.)*

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$ on finite periodic tori of every size $M \ge 1$.
- $\beta \ge 4{,}500$ (5-channel SF/LF collapse) and $\beta \ge 8{,}000$ (full un-halved 24-plaquette block sum) are strictly where this sharp analytic upper estimate certifies multi-step UV stability (never claiming physical failure below $4{,}500$).
- The remaining intermediate crossover canyon $(0.451/0.699, 4{,}500)$ and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
