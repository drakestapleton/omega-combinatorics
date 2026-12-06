# Omega Inspector & Dual-Node Verification Receipt — `su3_balaban_8path_k1_beta6` (Wave 21, Phase 3 Track 3)

- **Paper:** 4D $\mathrm{SU}(3)$ Foundational Balaban Lemma #6 8-Path Averaged Block-Spin Kernel $K_1$ Across $\beta \in [5.55, 40.0]$: Breaking the `straightPath` $1/8$-Pinning Obstruction Above $\beta_{\mathrm{cross}} \approx 11.4$, $34.5\times$ Coherent $K_1$-Wall Stiffness Jump, and Honest Residual Gap at Physical $\beta = 6.0$ in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU `< 50 MiB` RAM, zero GPU touch; MacBook Apple Silicon AArch64 CPU; Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3Balaban8PathK1Beta6Law.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`19/22` zero-axiom `[]`, `3/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `395 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `bfff8e8a39fdf88ca98734696df0bce6c0a732dfdf71cb344145ea4f233f1c5c`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_balaban_8path_k1_beta6.om`: `rc=0 VERDICT=CLEAN` (`functions=120, max_regs=14, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` zero-error self-test PASS, SHA-256 `435038c395dbac89e20e02126d51f99cb2dc0a909ecd08ada5dcee7206725a1d`)
- `src/su3_balaban_8path_k1_fit.om`: `rc=0 VERDICT=CLEAN` (`max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `c0648fb6a51695f49e6918dc151f4449ea6ab80562a75f5f6e9e51c6d81a257c`)
- `src/omsci_su3_balaban_8path_k1_beta6.om`: `rc=0 VERDICT=CLEAN` (`max_regs=11, reg_warn=0, spill_regs=0`)
- `src/omsci_su3_balaban_8path_k1_beta6_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_balaban_8path_k1_beta6.omp` (`672` bytes)
  - `omh08_x0`: `0x91bc7483713016c6`
  - `root_digest`: `0x5fc9d48cf6762411`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `2488209c5ef563ba0066fe1251e38975532483c8b0463aae90fdcbd8ab39471c`
- **`omega-inspector verify-capsule --json`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author, URL & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_balaban_8path_k1_beta6.tex`: `21587fd21426548efc72e83a59d3ff0b9365277fc035177440197c0225decd42`
  - `paper/su3_balaban_8path_k1_beta6.zenodo.json`: `828a8403adba5eab9350906a7a17a9fa9e48f8e27eb546b7fcdeb1e49446772d` (`jq empty` PASS)
  - `paper/su3_balaban_8path_k1_beta6.cff`: `de4e924310e2cdde5bf7610604e9c5f9b028555961ffc997b40a9c40caa8a8f4`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **URL Check (`receipt-lint-cli.js urls`):** `URL_CHECK PASS total=2 passed=2 failed=0` (`HTTP 200` on `10.5281/zenodo.24887073`, `10.5281/zenodo.24884802`)
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `132,709` bytes

## 5. Headline Live DGX Spark Grace Physics Summary (`12` Ensembles: `9` Unconstrained `8^4 -> 4^4` + `3` Direct `k1wall` Sweeps)
- **Exact `9/9` Schwinger–Dyson Thermometer Self-Calibration:** Fine `8^4` Wilson ensembles recover bare $\beta$ to `< 0.1%` on all `9/9` runs (`6.0009(32)` at `6.00`, `11.996(4)` at `12.00`, `20.002(8)` at `20.00`, `39.988(15)` at `40.00`).
- **Exact 1-Loop Crossover Scale $\beta_{\mathrm{cross}} \in (8, 12)$ ($\approx 11.4$):** Strict monotonicity $\beta_{\mathrm{SD}}^{(1)} < \beta_{\mathrm{SD}}^{(2)} < \beta_{\mathrm{SD}}^{(4)} < \beta_{\mathrm{SD}}^{(8)}$ across all `9/9` couplings; `k=8/k=1` stiffness ratio climbs `1.883x (6.0) -> 2.094x (8.0) -> 2.423x (12.0) -> 2.742x (20.0) -> 2.991x (40.0)`. While `straightPath` (`k=1`) never approaches $\beta_1$ even at $\beta = 40$ (`14.256 << 39.421`), Lemma #6 `k=8` polar projection overtakes 1-loop $\beta_1$ at $\beta = 12.0$ (`11.558(23) > 11.421`), and exceeds bare $\beta$ at `20.0` (`20.522(43)`) and `40.0` (`42.633(100)`), where normalized `SOFT_GAUSS` $\kappa_B \in (32, \infty)$ continuously brackets $\beta_1$.
- **100% Empirical Invertibility & UV Small-Field Turn-On:** All `921,600 / 921,600` averaged $3\times 3$ matrices have $\sigma_{\min} > 0$ (`0.0010` at `6.0` $\to$ `0.3865` at `12.0` $\to$ `0.6052` at `20.0` $\to$ `0.8037` at `40.0`); `sf165` jumps `8.84x` at `6.0` (`0.27% -> 2.40%`) and `10.14x` at `12.0` (`5.19% -> 52.60%`) to `99.91%` at `40.0`, while deterministic Lemma #6 `frac(r_8 < 1)` turns on `0.00% (6.0) -> 0.24% (12.0) -> 21.47% (20.0) -> 95.17% (40.0)`.
- **Direct Challenge F `k1wall` (`34.5x` Coherent Jump) & Brutally Honest Physical $\beta = 6.0$ Boundary:** At $\beta = 6.0$ (`6 beta_1 = 32.524`), `straightPath` yields `S_ind = 4.175(883)` (`K_1 = +106.5` FAIL) vs. coherent `k=8` `S_ind = 144.095(456)` (`34.52x` stiffer; `18.59x` at `12.0`, `9.35x` at `20.0`). Unnormalized soft-Gaussian climbs `8.333 (kB=4) -> 31.926 (kB=32)` (explicitly flagging that unnormalized `k1wall` omits the softening $Z_{\mathrm{norm}}^{-1}$ denominator retained in normalized unconstrained runs). Crucially, on unconstrained physical $\beta = 6.0$, even polar `k=8` leaves an honest residual gap `beta_SD^(8) = 4.174(9) < 5.421 = beta_1` (`-1.247` gap vs. `-3.204` for `straightPath`) and `0.00%` `r_8 < 1`, motivating staple/fat-link improved blocking to push $\beta_{\mathrm{cross}} \to 6.0$.
- **Honest Scope:** Single-step $8^4 \to 4^4$ finite-volume MC; multi-step Balaban RG induction and the Clay Millennium continuum mass gap ($a \to 0$) remain OPEN.

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3Balaban8PathK1Beta6Law.lean` | `372f856a3dbf238c07bc3bda35e5f7d5c5927bcd69b9b733ac69c4cad56fa58b` |
| `src/su3_balaban_8path_k1_beta6.om` | `bb5b782e55e2e589d9f4b035bebbb3a436c95e328d934f2f1dfe436e0ee53f8d` |
| `src/su3_balaban_8path_k1_fit.om` | `f0f54c3b4e66d5da03f5c0fb0b01aa8dac8ea0c9aa203502ca401185759661af` |
| `src/omsci_su3_balaban_8path_k1_beta6.om` | `bef4ba735eb586bdb508c3b0416cc6f68dc509b27b68e9652012fadb345bf1f8` |
| `src/omsci_su3_balaban_8path_k1_beta6_publish.om` | `b182e1ad9b65923b7a88a9e349d17bc7d95da1e29a8efc1df8c0af22efa36ce6` |
| `paper/su3_balaban_8path_k1_beta6.omp` | `2488209c5ef563ba0066fe1251e38975532483c8b0463aae90fdcbd8ab39471c` |
| `paper/su3_balaban_8path_k1_beta6.tex` | `21587fd21426548efc72e83a59d3ff0b9365277fc035177440197c0225decd42` |
| `paper/su3_balaban_8path_k1_beta6.zenodo.json` | `828a8403adba5eab9350906a7a17a9fa9e48f8e27eb546b7fcdeb1e49446772d` |
| `paper/su3_balaban_8path_k1_beta6.cff` | `de4e924310e2cdde5bf7610604e9c5f9b028555961ffc997b40a9c40caa8a8f4` |
| `paper/su3_balaban_8path_k1_beta6.pdf` | `630cde371ce8349ab44e5a455b1fcf2977e7fb5a962dd627fbcfa3d5452c062a` |
