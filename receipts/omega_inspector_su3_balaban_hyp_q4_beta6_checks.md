# Omega Inspector & Dual-Node Verification Receipt — `su3_balaban_hyp_q4_beta6` (Wave 24, Phase 3 Track 3)

- **Paper:** 4D $\mathrm{SU}(3)$ Strictly Unit-Hypercube 3-Stage Nested HYP ($0.5\,a_c$ Radius) and 4-Axis Cyclic-Symmetrized $Q_4$ Tree Balaban Block-Spin Blocking Across $\beta \in [5.55, 12.0]$: $78.71\%$ Deterministic $r_8 < 1$ at Physical $\beta = 6.00$ ($429\times$ APE-1 at Equal Radius, $4.07\times$ APE-2 at Half Radius) in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU `21 MiB` RSS/job, zero GPU touch; MacBook Apple Silicon AArch64 CPU; Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3BalabanHypQ4Beta6Law.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`20/22` zero-axiom `[]`, `2/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `471 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `5d14eae8a97ceff32f75e4b7ae9654c0a81f4b668a4734ebfa87c222fe18b7b1`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_balaban_hyp_q4_beta6.om`: `rc=0 VERDICT=CLEAN` (`functions=145, max_regs=14, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` zero-error self-test PASS, SHA-256 `ac92b683e4ea53673ab1b94f1e322e8d920783b05e913afc18f7dfd42ea4768e`; exact `HYP` & `sym4` gauge covariance `0.000000000`; direct distance-2 locality separation `dist2_hyp = 0.000000000`, `dist2_ape1 = 0.000000000` vs. `dist2_ape2_leak = 0.006512041`)
- `src/su3_balaban_hyp_q4_fit.om`: `rc=0 VERDICT=CLEAN` (`functions=13, max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `b479877d2fa4b5f09e501eefceac156795c3d6d2c9471bd04d9294fb70a837eb`)
- `src/omsci_su3_balaban_hyp_q4_beta6.om`: `rc=0 VERDICT=CLEAN` (`functions=33, max_regs=11, reg_warn=0, spill_regs=0`; 3-node bit-exact witness stdout SHA-256 `c507f469a600a73faf512a3c56f4ec6d758b75931a084b95c1ef26f1fd3bb53b`)
- `src/omsci_su3_balaban_hyp_q4_beta6_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_balaban_hyp_q4_beta6.omp` (`672` bytes)
  - `omh08_x0`: `0x0cb624d4de58b4e9`
  - `root_digest`: `0x7b56e7c465129a6f`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `ccdebdb2e00fe090cac33a1ef577a71c5e3b3860e99db8d880e3d6bd376d8e76`
- **`omega-inspector verify-capsule`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author, URL & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_balaban_hyp_q4_beta6.tex`: `7376b0145807f7ba3434216ca9816f8720db25c3b7a931fb9adb6ce4b673a782`
  - `paper/su3_balaban_hyp_q4_beta6.zenodo.json`: `fc904d43593eb1750c73bce8a9fe80577feb7d4260d43ade63a298e651cc09c3` (`jq empty` PASS)
  - `paper/su3_balaban_hyp_q4_beta6.cff`: `35f02b593ae3638432fb4f56826a03dd9d972e406930700893ecd35195f34b1c`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **URL Check (`receipt-lint-cli.js urls`):** `HTTP 200` on `10.5281/zenodo.24891290`, `10.5281/zenodo.24892038`, `10.5281/zenodo.24892616`
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `128,753` bytes

## 5. Headline Live DGX Spark Grace Physics Summary (`7` Ensembles, `700` Configs × `10` Schemes = `7,168,000` Coarse Edges, `100%` $\sigma_{\min} > 0$)
- **Direct Silicon Distance-2 Locality Proof:** Perturbing a single fine link at transverse distance $2\,a_f = 1.0\,a_c$ shifts `ape2` by `0.006512041 > 0` while shifting both `3`-stage nested `HYP` and `ape1` by identically `0.000000000`, proving `HYP` stays strictly inside $\Delta R = 1\,a_f = 0.5\,a_c$ (HALF of `APE-2`, ONE-THIRD of `APE-3`).
- **Strict Fixed-Radius Pareto Dominance at Physical $\beta = 6.00$ ($\Delta R = 0.5\,a_c$):**
  - `hyp1_mild_k8` (`0.45, 0.35, 0.20`): beats `ape1_a50_k8` on EVERY smoothness metric (`beta_SD = 10.334(29)` vs. `7.868(21)`, `sf165 = 23.40%` vs. `13.33%`, `r_8 < 1 = 2.64%` vs. `0.18% = 14.4x`) while preserving **`94.3%`** IR Creutz fidelity (`0.3466(66)` vs. `0.3676(87)` — strictly beating `ape2`'s `93.3%` across all `7/7` ensembles at HALF the radius!).
  - `hyp1_hk_k8` (`0.75, 0.60, 0.30`, still strictly $\Delta R = 0.5\,a_c$!): hits `beta_SD = 21.731(80)`, `sf165 = 61.16%`, `r_mean = 0.890 < 1`, `smin_min = 0.4087`, and **`78.71%`** deterministic `r_8 < 1` right at physical $\beta = 6.00$ (**`429x`** `ape1` at equal radius, **`4.07x`** `ape2` at half radius, even beating `#436`'s `ape3` `72.22%` at one-third radius; `99.97%` at `8.00`, `100.00%` at `12.00`), with an honest `-13.3%` finite-loop Creutz overlap (`0.3187(61)`).
- **Zero-Radius 4-Axis Cyclic $Q_4$ Tree Isotropy (`bal8_sym4`, $\Delta R = 0$):** Restores exact `(15, 15, 15, 15)` isotropy (eliminating lexicographic `1:2:4:8` skew), boosts `beta_SD` `+12.8%..+20.0%` across all `7/7` couplings (`4.186 -> 4.723` at `6.00`, beating `#436`'s `corr32_raw` `4.546`; crossing 1-loop `7.421` by `8.00` with `8.042 > 7.421` at zero extra radius!), while honestly exposing a max-over-32 extreme-value `r_K` tail (`51.97% < 78.71%` for `hyp1_hk_sym4` vs. `k8`).
- **Soft-Gaussian Lock & Flat Creutz:** Normalized soft-Gaussian `HYP` brackets exact 1-loop $\beta_1 = 5.421$ between $\kappa_B = 8$ (`5.242`) and $\kappa_B = 16$ (`8.017`) with `chi_c(2,2)` flat to `< 0.5%` (`0.3173–0.3196`).
- **Honest Scope:** Single-step $8^4 \to 4^4$ finite-volume MC; center-independent across $G_2, F_4, E_8$ (`neg_ctrl_11`); multi-step iterated RG polymer convergence and the Clay Millennium continuum mass gap ($a \to 0$) remain OPEN (`neg_ctrl_12`).

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3BalabanHypQ4Beta6Law.lean` | `8dba9809b55f83e74667f5dda99872650916521c9042242c077960c3891e012b` |
| `src/su3_balaban_hyp_q4_beta6.om` | `c2d1b38d9271f72166d19dba017e343e8704981b1ee64b0cc1d9b1c5d5b21c13` |
| `src/su3_balaban_hyp_q4_fit.om` | `f522fb22aba38aef0275d00b9b3b8844d1d4d078f3b0af43b79d665375790efe` |
| `src/omsci_su3_balaban_hyp_q4_beta6.om` | `9424404eea689f9e05fe2f0d56bc5bb37dfd0593cda57c8fc2144bbc5dc9dcae` |
| `src/omsci_su3_balaban_hyp_q4_beta6_publish.om` | `13e2335ca5e7e6579449afd9d513a868566ed272c555e12e41417183ad6a2089` |
| `paper/su3_balaban_hyp_q4_beta6.omp` | `ccdebdb2e00fe090cac33a1ef577a71c5e3b3860e99db8d880e3d6bd376d8e76` |
| `paper/su3_balaban_hyp_q4_beta6.tex` | `7376b0145807f7ba3434216ca9816f8720db25c3b7a931fb9adb6ce4b673a782` |
| `paper/su3_balaban_hyp_q4_beta6.zenodo.json` | `fc904d43593eb1750c73bce8a9fe80577feb7d4260d43ade63a298e651cc09c3` |
| `paper/su3_balaban_hyp_q4_beta6.cff` | `35f02b593ae3638432fb4f56826a03dd9d972e406930700893ecd35195f34b1c` |
| `paper/su3_balaban_hyp_q4_beta6.pdf` | `3cb8c237b1e8c7bf9b88d70cec62892b47cd6db68223b8c9cefc1971f89912dc` |
