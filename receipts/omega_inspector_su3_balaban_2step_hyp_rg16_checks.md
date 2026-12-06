# Omega Inspector & Dual-Node Verification Receipt — `su3_balaban_2step_hyp_rg16` (Wave 25, Phase 3 Track 3)

- **Paper:** Two-Step Iterated 4D $\mathrm{SU}(3)$ Strictly Unit-Hypercube HYP ($R_{\mathrm{cum}} = 3\,a_0 = 0.75\,a_2$) and Soft-Gaussian Balaban Block-Spin Renormalization Group on $16^4 \to 8^4 \to 4^4$: $80.70\%$ Level-2 Contraction at Physical $\beta_0 = 6.00$ and $7/7$ Positive Asymptotic-Freedom Flow at Half the Locality Radius of APE-2 in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU `338 MiB` RSS/job, zero GPU touch; MacBook Apple Silicon AArch64 CPU; Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3Balaban2StepHypRG16Law.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`19/22` zero-axiom `[]`, `3/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `405 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `43e89bfea6dfa1619d0e9fe75834e840a6d77d51915652765d3764fd323c5a69`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_balaban_2step_hyp_rg16.om`: `rc=0 VERDICT=CLEAN` (`functions=173, max_regs=13, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` zero-error self-test PASS, SHA-256 `9842d37cba37573849fc59bb8244d6bd0b8efae905efbac2ee51992f96b9f5e0`; exact 2-step `HYP` gauge covariance `0.000000000`; direct 2-step distance-4 locality proof `dist4_hyp = 0.000000000` vs. `dist4_ape2_leak = 0.000130684`)
- `src/su3_balaban_2step_hyp_rg16_fit.om`: `rc=0 VERDICT=CLEAN` (`functions=12, max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `bfea7b74df05b224bbb5859c48604bf38a3340f9908aeb3223be450b5dc8df0c`)
- `src/omsci_su3_balaban_2step_hyp_rg16.om`: `rc=0 VERDICT=CLEAN` (`functions=33, max_regs=11, reg_warn=0, spill_regs=0`; 3-node bit-exact witness stdout SHA-256 `d3405d17bf7910fff21a4171468b9fc6660c7eeb0d81e0c098edac2f7ef4b278`)
- `src/omsci_su3_balaban_2step_hyp_rg16_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_balaban_2step_hyp_rg16.omp` (`672` bytes)
  - `omh08_x0`: `0xea4471cbf2aa0830`
  - `root_digest`: `0x4a29ba8302423f44`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `62d7559e7965718af9d1c12549a73a8e068ac869a4967e3670b830d5c99d6c0b`
- **`omega-inspector verify-capsule`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author, URL & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_balaban_2step_hyp_rg16.tex`: `3bfd96c8dbb9b52a5c74bc35c2a4d1a9bccfb270c7b4f902ccf2869ee9698d3d`
  - `paper/su3_balaban_2step_hyp_rg16.zenodo.json`: `e240bb393d1980924b4fff3a265f9be2ff44ddb073763c5ea038f32a8116a79c` (`jq empty` PASS)
  - `paper/su3_balaban_2step_hyp_rg16.cff`: `df83d247a9f0de3353384f77e09f6239caec2f0316807888dc18ef7607a4cd41`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **URL Check (`receipt-lint-cli.js urls`):** `HTTP 200` on `10.5281/zenodo.24891290`, `10.5281/zenodo.24892038`, `10.5281/zenodo.24892616`, `10.5281/zenodo.24893527`
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `122,797` bytes

## 5. Headline Live DGX Spark Grace $16^4 \to 8^4 \to 4^4$ Summary (`7` Ensembles, `168` Configs × `5` Schemes = `14,622,720` Blocked Coarse Edges, `100%` $\sigma_{\min} > 0$)
- **Direct 2-Step Silicon Locality Proof ($R_{\mathrm{cum}} = 3\,a_0 = 0.75\,a_2$ — HALF of `#438` `APE-2` `6 a_0`):** Perturbing fine links at distance `4 a_0` (`x = 7`) outside the Level-2 block `[0, 3]^3` shifts 2-step `HYP` by identically `0.000000000` while shifting 2-step `APE-2` by `0.000130684 > 0`.
- **Physical $\beta_0 = 6.00$ Two-Step Contraction Turning Point at Half Radius:** At deep-crossover `5.75`, `hypHK_iter` honestly de-contracts (`43.10% -> 10.73%`); right at physical `6.00`, it turns monotonically contractive (`77.99% -> 80.70%`, `r_mean: 0.893 -> 0.868 < 1`, beating `#438`'s `ape2_iter` `19.5% -> 65.1%` at BOTH levels and HALF the radius!), accelerating to **`97.44%`** at `6.20` (`p_LF = 2.56%`, `> 6x` below 4D bond percolation `16.0%`), **`99.84%`** at `6.50`, and **`100.00%`** across `8.00..20.00`.
- **`7/7` Positive Asymptotic-Freedom RG Flow Under Soft-Gaussian `HYP` (`hypHK_sg08_iter`):** Restores strictly positive $\Delta\beta_1 > 0$ AND $\Delta\beta_2 > 0$ at ALL `7/7` ensembles (`5.75..20.00`), yielding `5.997 -> 5.246 -> 5.119` at `6.00` with `56.79%` Level-2 `r_8 < 1` (`r_mean = 0.990 < 1`; `70.99%` for `sg16` with $\Delta\beta_2 = +0.125 > 0$) while honestly noting fixed-$\kappa_B$ UV saturation near `~6.0` at `12..20`.
- **Preserved Level-2 Confinement Fidelity:** At `6.00`, raw `bal8_iter` gives `chi^(2) = 0.707(54)`: `hypM_iter` gives **`0.719(23)` (`101.6%`, zero bias!)**, `hypHK_sg08_iter` gives **`0.670(24)` (`94.8%`, `0.6σ`)**, `hypHK_sg16_iter` gives `0.663(23)` (`93.7%`), and `hypHK_iter` gives `0.650(23)` (`91.9%`); at `5.75` where raw `bal8_iter` fails (`W22 < 0`), all four `HYP` schemes cleanly extract `1.75–1.99` (`2.5–3.1x` `chi^(1)`).
- **Honest Scope:** Two-step $16^4 \to 8^4 \to 4^4$ finite-volume MC; center-independent across $G_2, F_4, E_8$ (`neg_ctrl_11`); arbitrary-step ($k \to \infty$) RG convergence and the Clay Millennium continuum mass gap ($a \to 0$) remain OPEN (`neg_ctrl_12`).

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3Balaban2StepHypRG16Law.lean` | `11d6fffae799bc52a39ec486542ca7f89c4337d77fde6171036682813d197bbb` |
| `src/su3_balaban_2step_hyp_rg16.om` | `3b30c8a503fc952f01e9ce41708bb4faba39ee52da2eaf6534d0dbe8d70139f7` |
| `src/su3_balaban_2step_hyp_rg16_fit.om` | `5072a0490f2caa7318d5c08a481d84ac718523928f410912283acca60175ff57` |
| `src/omsci_su3_balaban_2step_hyp_rg16.om` | `db61802d4b6f120dc954d61ba493a02a5e78696103a081049f76dcac7e50bf04` |
| `src/omsci_su3_balaban_2step_hyp_rg16_publish.om` | `abd271015dd92cfd373b6bd4cff163683d0aa5fb8c6df0f2b5077a2b48780896` |
| `paper/su3_balaban_2step_hyp_rg16.omp` | `62d7559e7965718af9d1c12549a73a8e068ac869a4967e3670b830d5c99d6c0b` |
| `paper/su3_balaban_2step_hyp_rg16.tex` | `3bfd96c8dbb9b52a5c74bc35c2a4d1a9bccfb270c7b4f902ccf2869ee9698d3d` |
| `paper/su3_balaban_2step_hyp_rg16.zenodo.json` | `e240bb393d1980924b4fff3a265f9be2ff44ddb073763c5ea038f32a8116a79c` |
| `paper/su3_balaban_2step_hyp_rg16.cff` | `df83d247a9f0de3353384f77e09f6239caec2f0316807888dc18ef7607a4cd41` |
| `paper/su3_balaban_2step_hyp_rg16.pdf` | `87791e5805be8979c9de015163b5261a67c41c2b811b49c04e40df038d9bd12a` |
