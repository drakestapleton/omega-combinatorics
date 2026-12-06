# Omega Principia Verification Receipt: `su3_mcrg_step_scaling_flow`

- **Title:** 4D $\mathrm{SU}(3)$ $2^4 \to 1^4$ Swendsen Real-Space MCRG Step-Scaling $\Delta\beta(b=2)$, Non-Existence of an Infrared Fixed Point Across the Crossover Dip, Five-Operator Asymptotic-Freedom Lock-On, and Parisi Energy-Scheme Dip Elimination in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-06
- **Scope Label:** `CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED` (DGX Spark Grace AArch64 CPU + Apple Silicon MacBook ARM64 + Raspberry Pi 5 `hub` AArch64)
- **Related Live Zenodo Records:**
  - Paper #389: https://zenodo.org/records/24882576
  - Paper #391: https://zenodo.org/records/24882753
  - Paper #394: https://zenodo.org/records/24883039
  - Paper #395: https://zenodo.org/records/24883683
  - Paper #400: https://zenodo.org/records/24884758
  - Paper #401: https://zenodo.org/records/24884802
  - Paper #406: https://zenodo.org/records/24885380
  - Paper #407: https://zenodo.org/records/24885421
  - Paper #409: https://zenodo.org/records/24885639
  - Paper #411: https://zenodo.org/records/24886182
  - Paper #412: https://zenodo.org/records/24886254
  - Paper #413: https://zenodo.org/records/24886610
  - Paper #414: https://zenodo.org/records/24886895

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3MCRGStepScalingFlowLaw.lean` (SHA-256 `08b3fb648872cc611cd6a8b666baf4813916c0a356d23bfea687429c248ef8cc`)
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `22/22` (`thm_01..thm_10` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`17/22` `[]`, `5/22` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `bc0798682a3b01e1db4523cb17bcf3b4abdc5f8cab2816e89b3d670c8b74587c`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_mcrg_step_scaling.om`: `rc=0`, `verdict=CLEAN`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`4/4` zero-error guards: `cold_ident_err=0`, `block_unitarity_err=0`, `block_covar_err=1e-9`, `block_gauge_inv_err=0`, SHA-256 `3659043c205f53305e65bf96a88cfbffc292c48dffbd46b02a2ce4f6109453c6`)
- `src/su3_mcrg_step_scaling_fit.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `2192a116a784029c3cbd0303aaabd2f476b39e92573f82fe83b7d6057b4e42c3`
- `src/omsci_su3_mcrg_step_scaling_flow.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_mcrg_step_scaling_flow_publish.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_mcrg_step_scaling_flow.omp` (`672` bytes)
- **`omh08_x0`:** `0xc03912d4e6933ca4`
- **`root_digest`:** `0xa3afb73891b9cc91`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS` (`cmp` exit `0` across all 3 nodes), SHA-256 `c31e9fcb7b8d179cac29b062f9705c82917417e323dd404e422894219b429f54` (`.out` SHA-256 `f91f055e709eb8ab77337e010215cfb7015c9ed92a850a585c2084b144049b18`)
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_mcrg_step_scaling_flow_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `df1692b0...`, `.zenodo.json` `5df042f0...`, `.cff` `af94691b...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_mcrg_step_scaling_flow.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_mcrg_step_scaling_flow.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `d9934d8e155cfd7cbceebc85082f1443fd8f04d623d02184cb3cdf80c8bedcaf`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **17 live ensembles (`1,480` configurations = `7` twice-blocked `12^4 -> 6^4 -> 3^4` at `beta in {5.50, 5.60, 5.75, 5.90, 6.05, 6.20, 6.35}` [40 cfgs each] + `10` once-blocked `6^4 -> 3^4` reference lattices at `beta' in {5.00, 5.15, 5.30, 5.40, 5.50, 5.58, 5.65, 5.72, 5.80, 5.90}` [120 cfgs each], `c_st = 0.25`, `20`-block jackknife):**
  - **Strict Positive Floor (Zero IR Fixed Point):** Every blocking step strictly contracts `P_3^(0) > P_3^(1) > P_3^(2) > 0`; across `beta in [5.75, 6.35]`, 4-op mean `Delta_beta(b=2) >= +0.4495 > 0` (every single operator `> +0.404`), while crossover-peak `5.50, 5.60` give `P_3^(2) = 0.0485, 0.0661 < 0.1239` at `beta'=5.00` (`Delta_beta > 0.50, 0.60`).
  - **Bowler--Hasenfratz--Kenway Crossover Dip & `+31.1%` Asymptotic Recovery:**
    - `5.75`: `dB_mean = 0.6278` (`1.084x` 1-loop, `1.021x` 2-loop)
    - `5.90`: `dB_mean = 0.4495` (`0.776x` 1-loop, crossover dip!)
    - `6.05`: `dB_mean = 0.4525` (`0.781x` 1-loop, crossover dip minimum!)
    - `6.20`: `dB_mean = 0.5233` (`0.903x` 1-loop, strong recovery!)
    - `6.35`: `dB_mean = 0.5891` (`101.7%` of exact 1-loop `0.579413`, `96.3%` of exact 2-loop `0.6116` — **`+31.1%` recovery!**), with ALL FIVE independent operators converging inside `[0.558, 0.609]` (`P_3=0.5978, P_8=0.6086, W_2x1=0.5841, W_chair=0.5660, W_2x2=0.5577`).
  - **Parisi Energy-Scheme & Tadpole Dip Elimination:** On `[6.05, 6.35]`, bare `Delta_beta` swings `+30.2%` (`0.4525 -> 0.5891`), whereas Parisi `Delta_beta_E` (`beta_E = 2/(1-P)`) collapses to a smooth monotonic `2.24%` plateau (`0.7920 -> 0.7795 -> 0.7743`, zero dip!) and Lepage--Mackenzie `Delta_beta_MF` (`beta_MF = beta*P`) holds within `5.5%` (`0.6946 -> 0.7098 -> 0.7327`).
- **Honest Boundary:** Fixed-`a` finite-volume (`12^4 -> 3^4`) statistical MCRG estimates; valid equally for centerless groups (`G_2, F_4, E_8`, `h^vee > 0`); the analytic middle canyon and Clay Millennium continuum mass gap (`a -> 0`) remain OPEN.
