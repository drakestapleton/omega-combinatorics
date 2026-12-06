# Audit Receipt — Foundational Balaban Lemma #14 (`yang_mills_su3_balaban_sub1k_uv_collapse`)

- **Date:** 2026-12-06
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `3105095e1585c9e112fb89345a9f46eced8d5c49` (4-way `HEAD == spark/main == origin/main == github/main`; `INTERPLANE_HTTP=200`, `GITHUB_HTTP=200`; Module #33; cumulative suite `33` modules, `91,981` lines, `640/640` `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #33 (`proofs/yang_su3_mathlib/SU3BalabanSub1kUVCollapse.lean`):**
  - SHA-256: `56406e9239234fc41dd976d46b60e3604fdb5d01a41bcaa4bb4c8ded1770faeb` (`5,994` lines)
  - Spark `lake build SU3BalabanSub1kUVCollapse`: `Build completed successfully (8693 jobs). BUILD_RC=0` (`707s`, `20.94 GiB` peak RSS, `0` swaps), `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`21/21` = `15` positive + `6` `neg_ctrl_01..06`): strictly `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanSub1kUVCollapseCompanion.lean`):**
  - SHA-256: `054fff9bedf6c7d86af9ab16c20bab096066d656aab736609faf5a11b9d3f732` (`172` lines)
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` (`nice -n 15 lean -j 1`) AND Spark Lean `4.36.0` (`1.66s`, `467 MiB` peak RSS `<= 1.5 GiB`; axiom output SHA-256 `c1a3d0d8fd843445ca06dfa255ed114b441f90d2f21aadce624468a25332cd49`)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `37` `#print axioms` declarations (`23` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_lemma13_bound_fails_at_990`, `neg_ctrl_02_unsubtracted_quartic_fails_at_990`, `neg_ctrl_03_naive_hadamard_M1_fails_at_990`, `neg_ctrl_04_r2_cutoff_fails_peierls_at_990`, `neg_ctrl_05_four_chord_cubic_nonzero_witness`, `neg_ctrl_06_canyon_open_at_beta_6_for_sub1k_uv_estimate` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sub1k_uv_collapse.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`), SHA-256 `ae68554128b03947d1335efb7960eaad3c567051ef721571ada6cf1baea64dcc`
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sub1k_uv_collapse_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`), SHA-256 `ebcd321afc25c3bf95c76d310facbe04fff7f1948a2d65c3e2ee9c20c39a8279`
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_sub1k_uv_collapse.omp` (`672` bytes): SHA-256 `f13db8bae910c6f60311c0c4217ecd719935ce6c994cc5f36fb860f4447aa0cd`
  - `omh08_x0`: `0xdae61fc3686bbbae`
  - `root_digest`: `0x5cac6ffc364eaf23`
  - Witness stdout SHA-256 (3-node identical): `8ce324613c13f40bae1756507ac50aa6c1c3a244581b0517ef43145f2d94cd2b`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper (`seek=130`) `rc=61`, `0` bytes emitted.
- **2-Node Bit-Exact Fail-Closed Publisher (`MacBook == Spark`) & PDF Gate:**
  - `paper/yang_mills_su3_balaban_sub1k_uv_collapse.tex`: SHA-256 `8d1f42fdfc3df30c82402b9c01775a65fffc8fe335b1eac6decbaf254388feaf`
  - `paper/yang_mills_su3_balaban_sub1k_uv_collapse.zenodo.json`: SHA-256 `cecb079f17ee1f481fd737ce5f4f41737847c4a0dc8cd945bc89b881f7c1b0db` (`JSON_VALID=PASS`)
  - `paper/yang_mills_su3_balaban_sub1k_uv_collapse.cff`: SHA-256 `a205f2fc20a7aad7e832fb4b926df3a340e20a4d7e34576fe1ad09a909cc49ae`
  - `paper/yang_mills_su3_balaban_sub1k_uv_collapse.pdf` (`98,003` bytes): SHA-256 `e6f9cf26dbf14e313354485ec948847014dd6f742bb3a2102c6ce5ba7711f50e`, `tectonic rc=0`, `OVERFULL_HBOX=0`, `PLURAL_HITS=0`.

## 3. Cross-Cited Preprints (Canonical Live Zenodo URLs)
- Paper #414 (Lemma #12): https://zenodo.org/records/24886895
- Paper #411 (Lemma #11): https://zenodo.org/records/24886182
- Paper #410 (Lemma #10): https://zenodo.org/records/24885765
- Paper #408 (Lemma #9): https://zenodo.org/records/24885587
- Paper #405 (Lemma #8): https://zenodo.org/records/24885320
- Paper #396 (Lemma #4): https://zenodo.org/records/24884479
- *(Honest network note: `zenodo.org` was in an upstream timeout `HTTP 000` from MacBook at packaging time `05:53 CST`; all 6 DOIs were previously HTTP `200` verified upon publication and will be re-verified HTTP `200` by `@pub-v2` prior to Zenodo minting. Foundational Balaban Lemma #13 is upstream `yang` commit `4da092ec` / staged bundle `f3a60d17` queued as Paper `#420`.)*

## 4. Honest Mathematical Scope & Open Boundaries
- **Verified Scope:** Fixed lattice spacing `a > 0`, 4D `SU(3)` Wilson lattice gauge theory (`PublicWilson.wilsonLaw su3GaugeGroup`, `dampedHessianOp`, `su3DampedGaussWeight`, `su3DExpMat`), ALL lattice sizes `M >= 1`. Proves `||X|| <= 4` `9/1024` Haar-Jacobian (17-link block `<= 44/beta^2`), full `24`-plaquette vacuum-energy-subtracted `O(beta^-2)` quartic variance (`E_8[Delta V_4] = 0`, `(1/2) Var_8(Delta V_4) <= (530/beta^2) Z_8`), exact `17/24` zero-cubic `Q_4` cancellation + `3 x 3` Loewner determinant monotonicity + exact `M = 1` `42`-pair determinant bound (`<= 8.03/beta`) + `7`-plaquette `Star_9` (`M = 2 <= 7.27/beta`, `M >= 3 <= 6.55/beta`), and unconditional sub-`1,000` 5-channel UV collapse inside the `8 x 4` Fernández–Procacci budget `872,608/10^8` for EVERY `beta >= 990` across ALL `M >= 1` (with 2-loop `R_Lambda^{exact}` invariance within `exp(+/- 1/495)`) and EVERY `beta >= 910` across ALL multi-block `M >= 2`.
- **Open Boundaries (NOT Proved):** `beta >= 990` (all `M >= 1`) and `beta >= 910` (`M >= 2`) are strictly where this sharp analytic upper estimate certifies multi-step UV stability (not physical failure bounds below `990`). The remaining intermediate crossover canyon `(0.451/0.699, 990)` and the Clay Millennium continuum limit (`a -> 0`) remain explicitly OPEN.
- **Voice & Provenance:** Solo human author M. Drake Stapleton (`I`/`my`/`me`, `PLURAL_HITS=0`); AI tooling disclosed transparently in provenance section.
