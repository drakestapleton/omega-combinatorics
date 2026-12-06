# Omega Principia Verification Receipt: `su3_wilson_flow_topology`

- **Title:** 4D $\mathrm{SU}(3)$ Lüscher Wilson Gradient Flow ($t_0/a^2, w_0/a$), Witten--Veneziano Topological Susceptibility $t_0^2 \chi_{\mathrm{top}}$, Universal Continuum Scale Ratios, and the Femto-Universe Volume Threshold Across $6^4$--$12^4$ in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-05
- **Scope Label:** `CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED` (DGX Spark Grace AArch64 CPU + Apple Silicon MacBook ARM64 + Raspberry Pi 5 `hub` AArch64)
- **Related Live Zenodo Records:**
  - Paper #389: https://zenodo.org/records/24882576
  - Paper #391: https://zenodo.org/records/24882753
  - Paper #394: https://zenodo.org/records/24883039
  - Paper #395: https://zenodo.org/records/24883683
  - Paper #400: https://zenodo.org/records/24884758
  - Paper #401: https://zenodo.org/records/24884802

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3WilsonFlowTopologyLaw.lean`
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `23/23` (`thm_01..thm_11` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`19/23` `[]`, `2/23` `[propext]`, `2/23` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `8a382e2b4224f43566bfdab2e217fdec570cd285cef68f806dcfa65ce519cc5a`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_wilson_flow_topology.om`: `rc=0`, `verdict=CLEAN`, `MAX_SITES=20736` (`12^4`), zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`MacBook == Spark`: exact RK3 $O(\varepsilon^3)$ halving ratio, monotonic Wilson action decay, clover gauge invariance, and exact $Q=\pm 1$ toron quantization)
- `src/su3_wilson_flow_fit.om`: `rc=0`, `verdict=CLEAN`, `max_regs=7, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `d545291b21ed671ba3961b9d6912691bce54e1a4b4de62ab6ea9ae575ad326fa`
- `src/omsci_su3_wilson_flow_topology.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_wilson_flow_topology_publish.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_wilson_flow_topology.omp` (`672` bytes)
- **`omh08_x0`:** `0xc5394c38a4747f5c`
- **`root_digest`:** `0xac659e4fa3f7b4f0`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS` (`cmp` exit `0` across all 3 nodes), SHA-256 `f5bf14189c54781d0c24f1f5e3720c193e410ad4cde5a46da264fb60624ca6d7` (`.out` SHA-256 `6ab89641c857e606892ee87ed6e9cd1607993aed7627c6be85973f7eead705b5`)
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_wilson_flow_topology_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `67647ede...`, `.zenodo.json` `da781ad4...`, `.cff` `aa1a80d2...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_wilson_flow_topology.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_wilson_flow_topology.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `ac151d7c604221cae18a814f095cc3ab97f5804a21ccd2b2ffbacba8df8fa115`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **12 live ensembles (`388` flowed configurations across `6^4, 8^4, 10^4, 12^4` for `beta in {5.50, 5.70, 5.85, 6.00, 6.20}`):**
  - **Confined Lüscher `t_0/a^2` & BMW `w_0/a` scale curve (`6.06x` growth in `t_0`, `2.70x` in `w_0`):**
    - `5.50` (`8^4`, `32` cfgs): `t_0 = 0.523237`, `w_0 = 0.660088` (`0.074%` agreement with `6^4` `0.522849`)
    - `5.70` (`8^4`, `32` cfgs): `t_0 = 0.967599`, `w_0 = 0.977514` (`1.64%` agreement with `6^4` `0.983423`)
    - `5.85` (`10^4`, `24` cfgs): `t_0 = 1.787832`, `w_0 = 1.345386`, `sqrt(8 t_0) = 3.7819`
    - `6.00` (`12^4`, `16` cfgs): `t_0 = 3.169617` (`0.62%` from Lüscher 2010 `3.15(2)`), `w_0 = 1.784580` (`0.82%` from BMW 2012 `1.77(1)`), `sqrt(8 t_0) = 5.0356`
  - **Universal continuum scale ratios (paired with Paper #401 `a^2 sigma_3` and `r_0/a`):**
    - `sqrt(8 t_0 sigma_3) = 1.1805, 1.1745, 1.1754, 1.2085` (4-point mean `1.1847`, within `0.44%` of continuum `1.19`)
    - `r_0 / sqrt(8 t_0) = 0.9722, 1.0096, 1.0037, 0.9776` (mean `0.9908`)
    - `w_0 / sqrt(t_0) = 0.9125 -> 0.9937 -> 1.0062 -> 1.0024` (`0.24%` from `1.00`)
  - **Witten--Veneziano topological susceptibility plateau (`t_0^2 chi_top`):**
    - `1.22e-4` (`5.50`) -> `4.04e-4` (`5.70`) -> `6.87e-4` (`10^4, 5.85`) and `6.38e-4` (`12^4, 6.00`, `81.25%` near-integer quantization); 2-point mean `6.625e-4` matches Cè--Giusti--Lüscher `6.67(13)e-4` within `0.67%`.
  - **Femto-universe saturation threshold (`L / sqrt(8 t_0) ~ 2.0`) & diffusive `t_peak ~ L^2` scaling:**
    - All 4 boxes with `L / sqrt(8 t_0) <= 1.59` collapse (`t^2 E_max <= 0.154 < 0.30`, `<Q^2> -> 0`); at `beta = 6.00`, `t_peak(L=8)/t_peak(L=6) = 2.75/1.50 = 1.833` matches `(8/6)^2 = 1.778` within `3.13%`.
    - Expanding `L = 6 -> 8 -> 10 -> 12` at `beta = 6.00` (`L/sqrt(8 t_0) = 1.19 -> 1.59 -> 1.99 -> 2.38`) switches topology back on at `L = 10` (`<Q^2> = 0.1280`) and boosts `<Q^2>` `10.29x` to `1.3167` at `L = 12`.
- **Honest Boundary:** All Monte Carlo values are finite-volume (`L <= 12`), fixed-coupling (`a > 0`) statistical estimates; setting renormalized scales `t_0, w_0` and `chi_top` at fixed `a > 0` does not prove the Clay Millennium continuum mass gap (`a -> 0`), which remains OPEN.
