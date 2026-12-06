# Omega Inspector & Dual-Node Verification Receipt — `su3_balaban_2step_rg16` (Wave 23, Phase 3 Track 3)

- **Paper:** Two-Step Iterated 4D $\mathrm{SU}(3)$ Balaban Fat-Link 8-Path Renormalization Group on $16^4 \to 8^4 \to 4^4$ ($b = 2 \to b^2 = 4$): Direct $16\sigma a_0^2$ Confinement Recovery at Physical $\beta = 6.00$, Confinement-vs.-Coulomb Bifurcation, Two-Step Small-Field Contraction, and Why Soft-Gaussian Noise $\kappa_B < \infty$ Is Essential for Multi-Step Flow in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU `~138 MiB` RAM/job, zero GPU touch; MacBook Apple Silicon AArch64 CPU; Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3BalabanTwoStepRG16Law.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`19/22` zero-axiom `[]`, `3/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `349 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `fe037607f09578e655a40b14d6dfd1002120b20d0697a62a893142c3047d4e7e`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_balaban_2step_rg16.om`: `rc=0 VERDICT=CLEAN` (`functions=148, max_regs=13, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` zero-error self-test PASS, SHA-256 `d2c685174bacdb8ddb54044193181a633a655841e41b0cdd24a8d08ab6be46e4`, exact two-step `g(4x) V^(2) g(4x+4mu)^-1` gauge covariance `0.000000000`)
- `src/su3_balaban_2step_rg16_fit.om`: `rc=0 VERDICT=CLEAN` (`functions=12, max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `9b63c74fdfdbca69da27409a89a7ed4507595157bf656c3575bc594e010a6938`)
- `src/omsci_su3_balaban_2step_rg16.om`: `rc=0 VERDICT=CLEAN` (`functions=33, max_regs=11, reg_warn=0, spill_regs=0`)
- `src/omsci_su3_balaban_2step_rg16_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_balaban_2step_rg16.omp` (`672` bytes)
  - `omh08_x0`: `0x4e3287af52a5010e`
  - `root_digest`: `0xf100f9776d045f81`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `b2d2523507d1f37143c00d13db2882327c71a956b70a524733969d633b881661`
- **`omega-inspector verify-capsule --json`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author, URL & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_balaban_2step_rg16.tex`: `5d780f0a847989774d5b48ae0063dcc73c01a85150eaa2d3c0211ddf5adf13a5`
  - `paper/su3_balaban_2step_rg16.zenodo.json`: `9aba567070922dd8a5c30bb2f732c5a7775c30bb1e3b6da6f74bd449c633dcdb` (`jq empty` PASS)
  - `paper/su3_balaban_2step_rg16.cff`: `0aa499bb3c0bfb37e624d1b30345264f41543df4e7ee263b1df2e11e2c85ddaf`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **URL Check (`receipt-lint-cli.js urls`):** `URL_CHECK PASS total=3 passed=3 failed=0` (`HTTP 200` on `10.5281/zenodo.24892038`, `10.5281/zenodo.24891290`, `10.5281/zenodo.24884802`)
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `118,870` bytes

## 5. Headline Live DGX Spark Grace Physics Summary (`6` `16^4` Ensembles, `144` Configs × `4` Iterated Schemes = `10,027,008` Blocked Edges)
- **Direct Recovery of Physical $16\sigma a_0^2 = 0.821$ at $\beta_0 = 6.00$:** Level-1 $\to$ Level-2 coarse Creutz ratio doubles across all `4/4` iterated schemes: `bal8_iter` `0.4130 -> 0.8307(949)` (`2.01x`), `ape1_iter` `0.4027 -> 0.7779(401)` (`1.93x`), `ape2_iter` `0.3850 -> 0.7425(328)` (`1.93x`), `ape2_sg16_iter` `0.3854 -> 0.7659(391)` (`1.99x`), matching exact $16 \sigma a_0^2 = 16 \times 0.0513 = 0.821$ within `1σ`.
- **Sharp Confinement-vs.-Coulomb Bifurcation:** `chi^(2)/chi^(1)` separates confining volumes (`2.01x` at `6.00`, `1.37x` at `6.20`, `1.34x` at `6.50`) from the scale-invariant perturbative Coulomb regime (`< 1`: `0.93x` at `8.00`, `0.92x` at `12.00`, `0.79x` at `20.00`).
- **Monotonic Two-Step Small-Field Contraction & `100.00%` Invertibility:** All `10,027,008 / 10,027,008` blocked edges have $\sigma_{\min} > 0$; under `ape2_iter`, deterministic Lemma #6 `r_8 < 1` climbs strictly from Level 1 to Level 2 across all `6/6` couplings (`18.4% -> 25.3%` at `6.00`, `31.5% -> 61.3%` at `6.20`, `50.6% -> 86.9%` at `6.50`, `95.7% -> 99.996%` at `8.00`, `100%` at `12, 20`).
- **Why Finite-$\kappa_B$ Soft-Gaussian Noise Is Essential for Multi-Step RG Iteration:** While iterated polar `ape2_iter` artificially drives $\beta_{\mathrm{SD}}$ upward (`dB2 < 0`: `12.78 -> 13.20` at `6.00`, `108.1 -> 177.4` at `20.00`), normalized soft-Gaussian `ape2_sg16_iter` ($\kappa_B = 16$) restores the physical positive asymptotic-freedom flow sign (`dB2 = +0.207` at `6.00`, `+0.214` at `20.00`) while preserving `13.3%–100%` `r_8 < 1` and `92.2%` of the bare Level-2 Creutz ratio (`0.766` vs. `0.831`).
- **Honest Scope:** Two-step $16^4 \to 8^4 \to 4^4$ finite-volume MC with explicit cumulative radius accounting ($3n\,a_0 = \frac{3n}{4}a_2$); infinite-step RG convergence and the Clay Millennium continuum mass gap ($a \to 0$) remain OPEN.

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3BalabanTwoStepRG16Law.lean` | `99fd1fe4e6b9cd8d8560b9ee52da9fe50c857b55786c1fb4f299ea09d80bee05` |
| `src/su3_balaban_2step_rg16.om` | `fc6a4678fb5b9450c321f20ac27eb3701de934f69a510513e1b5535acdd30b41` |
| `src/su3_balaban_2step_rg16_fit.om` | `5dabb18fa9393dc49dd3ab73102cfa4e2639a7297f5d18e9b91b5d4a299198b8` |
| `src/omsci_su3_balaban_2step_rg16.om` | `cb8c7c47b94493eccd34af29642d5dc542d9284ea28db5049ebc11972aa4a0ec` |
| `src/omsci_su3_balaban_2step_rg16_publish.om` | `3a57c23b4d7c6f9b7a94f522f8239eb453e257a1a38c0f8d36f5dc99b5b11e90` |
| `paper/su3_balaban_2step_rg16.omp` | `b2d2523507d1f37143c00d13db2882327c71a956b70a524733969d633b881661` |
| `paper/su3_balaban_2step_rg16.tex` | `5d780f0a847989774d5b48ae0063dcc73c01a85150eaa2d3c0211ddf5adf13a5` |
| `paper/su3_balaban_2step_rg16.zenodo.json` | `9aba567070922dd8a5c30bb2f732c5a7775c30bb1e3b6da6f74bd449c633dcdb` |
| `paper/su3_balaban_2step_rg16.cff` | `0aa499bb3c0bfb37e624d1b30345264f41543df4e7ee263b1df2e11e2c85ddaf` |
| `paper/su3_balaban_2step_rg16.pdf` | `f828563ba9e163a1ef0f7e3e1f8ae7e17e6d489f9c60d699d8710ab3a6afdbdc` |
