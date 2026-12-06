# Omega Principia Verification Receipt: `su3_dmcg_center_dominance`

- **Title:** 4D $\mathrm{SU}(3)$ Direct Maximal Center Gauge $\mathbb{Z}_3$ Projection, Precocious Center Dominance, Independent-Piercing $\rho/\sigma_3 \to 2/3$ Scaling, Causal Vortex Removal, and Deconfined Temporal--Spatial $P$-Vortex Asymmetry in Pure Seeded Omega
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
- **File:** `proofs/SU3DirectMaximalCenterProjectionLaw.lean`
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `23/23` (`thm_01..thm_11` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`18/23` `[]`, `5/23` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `33a06014c2911ee4ccbb124b73989c45a343028cd8da7d2db72871344aacd374`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_dmcg_center_dominance.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`dmcg_trace_formula_err=0.000000000`, `dmcg_phi_gain=+0.420601`, `dmcg_full_loop_inv_err=0.000000000`, `vortex_rem_adjoint_inv_err=0.000000000`, `z3_bianchi_violations=0`)
- `src/su3_dmcg_dominance_fit.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `bce2eabe784c2b29c95064a1b2e7cee8165aa117fd881b76e8787a45d9155857`
- `src/omsci_su3_dmcg_center_dominance.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_dmcg_center_dominance_publish.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_dmcg_center_dominance.omp` (`672` bytes)
- **`omh08_x0`:** `0xb3807140310bc4e8`
- **`root_digest`:** `0x1f1f45ac12d60c80`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS` (`cmp` exit `0` across all 3 nodes), SHA-256 `1901d912cb5278bc71d768babf7a75c8cfa803d071492609089cf1adaca0b144` (`.out` SHA-256 `0396dd3570cb5cbcce16bf9536d1869258030e3b400b79af0455a969cade3af7`)
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_dmcg_center_dominance_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `ea447041...`, `.zenodo.json` `c0299585...`, `.cff` `8b155bc5...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_dmcg_center_dominance.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_dmcg_center_dominance.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `62f760970c1dc961cc8954014b83f8a6b6a729add1e28db44f5f5b34eb9b79af`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **7 live ensembles (`420` gauge-fixed configurations = `60` each across `8^4` at `5.50, 5.70, 5.85, 6.00` + `4x10^3` at `5.50, 5.85, 6.00`):**
  - **Exact topological & adjoint invariance audit:** `6,812,160` elementary 3-cubes checked across all `420` configurations -> `bianchi_viol = 0`, `adj_inv_max_err = 0.000000000`.
  - **Zero-`T` (`8^4`) precocious linearity & exact `Z_3` independent-piercing law (`-ln(1 - 3*rho/2)`):**
    - `5.50`: `chi_cent(3,3) = 0.4044(262)` (`84.3%` of `chi_full = 0.4798(666)`), `chi_rem(3,3) = 0.0347(662)` (`0.52 sigma` from `0`, `< 7.3%` remaining).
    - `5.70`: `chi_cent(3,3) = 0.1753(41)` (`98.36%` of Paper #401 `a^2 sigma_3 = 0.1782`, `-0.71 sigma`), `chi_cent(3,4) = 0.1866(79)` (`98.05%` of `sigma_Z3ind = 0.1903`), `chi_rem(3,4) = -0.0205(889)` (`-0.23 sigma` from `0`).
    - `5.85`: `chi_cent(3,4) = 0.1165(38)` (`99.87%` of `sigma_Z3ind = 0.1167`), `chi_cent(3,3) = 0.1117(27)` vs `a^2 sigma_3 = 0.0966`.
    - `6.00`: `chi_cent(3,3) = 0.0461(41)` (`80.0%` of `a^2 sigma_3 = 0.0576`).
  - **Physical continuum `P`-vortex area-density scaling (`rho / sigma_3 -> 2/3`) & isotropy:**
    - `8^4` isotropy `|rho_spat/rho_temp - 1| <= 1.47%` across all 4 betas (`0.9985, 0.9928, 1.0147, 0.9853`).
    - Mean `P`-vortex density contracts `5.30x` (`0.21323 -> 0.11551 -> 0.07341 -> 0.04024`) tracking the `5.78x` contraction of Paper #401 `a^2 sigma_3`, keeping `rho/sigma_3` inside `[0.6405, 0.7599]` with 4-point mean `0.6868` within `3.02%` of the exact `SU(3)` independent-piercing ratio `2/3 = 0.6667`.
  - **Finite-`T` (`4x10^3`) deconfinement asymmetry across Paper #400 `beta_c(4) = 5.695`:**
    - Confined `5.50` (`T < T_c`): isotropic (`rho_s/rho_t = 0.983`), `L_abs = 0.0142`, `chi_cent(3,3) = 0.4040(193)` (`90.3%` of full), `chi_rem(3,3) = -0.0980(487)` (`<= 0`).
    - Deconfined `5.85` (`T ~ 1.32 T_c`): `L_abs = 0.2149`, `C_3 = +0.9957`, temporal `chi_cent(3,3) = -0.0063(4)` (`<= 0`), `rho_temp` suppressed `3.73x` below `T = 0`, `rho_spat/rho_temp = 2.495x`.
    - Deep deconfined `6.00` (`T ~ 1.65 T_c`): `L_abs = 0.2566`, `C_3 = +0.9984`, temporal `chi_cent(3,3) = -0.0041(2)` (`<= 0`), `rho_temp` suppressed `3.40x` below `T = 0`, `rho_spat/rho_temp = 3.155x`.
- **Honest Boundary:** DMCG projection is a gauge-fixed finite-volume (`L <= 10`, `a > 0`) statistical diagnostic; single-start DMCG at `5.85` and `6.00` exhibits the known short-distance `O(a^2)` self-energy excess in `chi_rem` on `R <= 4`; centerless gauge groups (`G_2, F_4, E_8`) have `|Z(G)| = 1` and trivial center projection; the Clay Millennium continuum mass gap (`a -> 0`) remains OPEN.
