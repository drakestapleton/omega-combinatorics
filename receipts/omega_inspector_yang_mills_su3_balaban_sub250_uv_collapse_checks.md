# Audit Receipt — Foundational Balaban Lemma #15 (`yang_mills_su3_balaban_sub250_uv_collapse`)

- **Date:** 2026-12-06
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `c1b63b742e0c3c7aa744c56d55453d50d763fcb7` (4-way `HEAD == spark/main == origin/main == github/main`; `INTERPLANE_HTTP=200`, `GITHUB_HTTP=200`; Module #38; cumulative suite `38` modules, `113,010` lines, `716/716` `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #38 (`proofs/yang_su3_mathlib/SU3BalabanSub250UVCollapse.lean`):**
  - SHA-256: `9f2a7080b8f2b50f8ca9633200c637838822d4b05c4c600c816e6448dcfe6801` (`6,484` lines)
  - Spark `lake build SU3BalabanSub250UVCollapse`: `Build completed successfully (8694 jobs). BUILD_RC=0` (`386s`, `18.45 GiB` peak RSS, `0` swaps), `0` errors, `0` warnings, `0 sorry`, `0 native_decide` (local 8 GB MacBook Mathlib rebuild `NOT_RUN` per `1.5 GiB` MacBook RAM safety guard)
  - `#print axioms` (`23/23` = `17` positive + `6` `neg_ctrl_01..06`): strictly `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanSub250UVCollapseCompanion.lean`):**
  - SHA-256: `f5d3dbdb2ed975000b1fcfcf1f8af645b3a0ff44483d1b4dfcd499a1587bfc41` (`185` lines)
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` (`nice -n 15 lean -j 1`) AND Spark Lean `4.36.0` (`1.59s`, `406 MiB` peak RSS `<= 1.5 GiB`; axiom output SHA-256 `e8e39b3091cd033555c4a27d767160eb9a345831f5f3ed7b847727935f064a78`)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `39` `#print axioms` declarations (`25` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_lemma14_fp8_budget_fails_at_245`, `neg_ctrl_02_lemma14_hadamard_M2_fails_at_245`, `neg_ctrl_03_lemma14_peierls_fails_at_245`, `neg_ctrl_04_two_species_lf_oversize_breaks_fp`, `neg_ctrl_05_nonpositive_beta_breaks_jensen_peierls`, `neg_ctrl_06_canyon_open_at_beta_6_for_sub250_uv_estimate` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sub250_uv_collapse.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`), SHA-256 `214fe22c49f3c98fcf34cfee50ca543f9a5df91a737b988f747b2c5235ce3bf0` (`542` lines)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sub250_uv_collapse_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`), SHA-256 `7c11257907342ebcfbd6fcd68f836cfb72b43bf45fe019ba8238db91763e09d9` (`328` lines)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_sub250_uv_collapse.omp` (`672` bytes): SHA-256 `d667198dcb58847a2888550cf5aad2e98c5ab9450e15261d2bfaa4d2673e17c9`
  - `omh08_x0`: `0x747bcf847792e8cb`
  - `root_digest`: `0xd4814e2e5d66ff0d`
  - Witness stdout SHA-256 (3-node identical): `61c15ca7c84ca088b1ba3a9b5563d9896bed25f35e030bf0d7fdabdcd118867b`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper (`byte 192 ^= 1`) `rc=61`, `0` bytes emitted.
- **2-Node Bit-Exact Fail-Closed Publisher (`MacBook == Spark`) & PDF Gate:**
  - `paper/yang_mills_su3_balaban_sub250_uv_collapse.tex`: SHA-256 `c50eeaa4a8f19f08f3794c6555e8978b695c4c21fdb892dc3283fc3a6d7fc188`
  - `paper/yang_mills_su3_balaban_sub250_uv_collapse.zenodo.json`: SHA-256 `86bf2d110afa425c2bdcfc99172a1356f0dc60c9a481424032f6a3d72ee345ea` (`JSON_VALID=PASS`)
  - `paper/yang_mills_su3_balaban_sub250_uv_collapse.cff`: SHA-256 `6444c34602737f8e9b4a511b9a66c883007d44fea07ae8481cc697d563ad1c79`
  - `paper/yang_mills_su3_balaban_sub250_uv_collapse.pdf` (`97,809` bytes): SHA-256 `9adf97f7ca7792aedf33d560c785cc5953535c98b7b2742fff0f39b3bba38dd9`, `tectonic rc=0`, `OVERFULL_HBOX=0`, `PLURAL_HITS=0`.

## 3. Cross-Cited Preprints (Canonical Live Zenodo URLs, Verified `HTTP 200`)
- Paper #427 (Lemma #14): https://zenodo.org/records/24890312
- Paper #425 (Pure-Wilson `0.6990` Cluster): https://zenodo.org/records/24890190
- Paper #421 (Lemma #13): https://zenodo.org/records/24889724
- Paper #414 (Lemma #12): https://zenodo.org/records/24886895
- Paper #411 (Lemma #11): https://zenodo.org/records/24886182
- Paper #410 (Lemma #10): https://zenodo.org/records/24885765
- Paper #408 (Lemma #9): https://zenodo.org/records/24885587

## 4. Honest Mathematical Scope & Open Boundaries
- **Verified Scope:** Fixed lattice spacing `a > 0`, 4D `SU(3)` Wilson lattice gauge theory (`PublicWilson.wilsonLaw su3GaugeGroup`, `su3Haar`, `dampedHessianOp`, `su3DampedGaussWeight`), ALL lattice sizes `M >= 1`. Proves `266x` sharper midpoint-centered 8D covering `(29, 8, 5, 5, 5, 4, 14, 14)` + exact Schur symmetry `E_{B_0}[U] = mu I_3` and 6-line Jensen inequality on the `49 M^4`-link axial measure (`sum dyn = 294 = 6 * 49`), slashing Peierls energy `3.46x` to `(49/16) eps^2` (`LF < 10^-6` and Gaussian tail `< 10^-6` across all `beta >= 230`); first-principles two-species `(N_9 SF, N_33 LF)` Fernández–Procacci partition non-vanishing (`3.175x` expanded SF budget `2,771/100,000`); linear `Star_9` `17 x 17` Thomson Gram matrices slashing all-`M` full-24 quartic variance `530 -> 348/beta^2` and `3 x 3` Loewner cubic cumulants `1.44x` to `5.04/beta` (`M >= 2`) / `4.59/beta` (`M >= 3`); and unconditional sub-`250` 5-channel UV collapse for EVERY `beta >= 245` across ALL multi-block `M >= 2` (`R_Lambda^{exact}` within `exp(+/- 1/122)`), EVERY `beta >= 230` across ALL `M >= 3`, and EVERY `beta >= 335` across ALL `M >= 1` (`R_Lambda^{exact}` within `exp(+/- 1/167)`).
- **Open Boundaries (NOT Proved):** `beta >= 245` (`M >= 2`), `beta >= 230` (`M >= 3`), and `beta >= 335` (all `M >= 1`) are strictly where this sharp analytic upper estimate certifies multi-step UV stability (not physical failure bounds below `245`). The remaining intermediate crossover canyon between verified unconditional strong-coupling frontiers (`0.451` Mathlib / `0.699` closed-2-complex cluster) and `beta = 245`, plus the Clay Millennium continuum limit (`a -> 0`), remain explicitly OPEN.
- **Voice & Provenance:** Solo human author M. Drake Stapleton (`I`/`my`/`me`, `PLURAL_HITS=0`); AI tooling disclosed transparently in provenance section.
