# Omega Principia Verification Receipt: `su3_flux_tube_string_widening`

- **Title:** 4D $\mathrm{SU}(3)$ Gauge-Invariant 3D Chromoelectric Flux-Tube Imaging, Dual-Meissner Magnetic Vacuum Expulsion, Lüscher--Münster--Weisz Quantum-String Widening, and Deconfined Magnetic Flux-Tube Survival in Pure Seeded Omega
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
  - Paper #406: https://zenodo.org/records/24885380
  - Paper #407: https://zenodo.org/records/24885421
  - Paper #409: https://zenodo.org/records/24885639
  - Paper #412: https://zenodo.org/records/24886254

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3FluxTubeStringWideningLaw.lean` (SHA-256 `f8784e7a93bef13d58aaacd959e07a46f48bfb5d18a1ff58173e40e0f4f91b96`)
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `23/23` (`thm_01a, thm_01b, thm_02..thm_10` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`18/23` `[]`, `1/23` `[propext]`, `4/23` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `e5e65c6dd209a9dceb2dddf392df36dfddd404334bcafd3fd090e83fce6188fe`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_flux_tube_widening.om`: `rc=0`, `verdict=CLEAN`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`6/6` zero-error guards: `plaq_gauge_inv=0`, `wilson_gauge_inv=1e-9`, `flux_profile_gauge_inv=0`, `core_1x1_var_id=0`, `shift_inv=0`, `c4_sym=0`, SHA-256 `9a1ef4154a97ca928b0ec8165bb57426c4577c4dbbb312c593c4aa4d8b16c530`)
- `src/su3_flux_tube_fit.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `2416cc1442e0546a44dd753a787eae9ff8ae4ff9608d387530f68c8c7699c885`
- `src/omsci_su3_flux_tube_string_widening.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_flux_tube_string_widening_publish.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_flux_tube_string_widening.omp` (`672` bytes)
- **`omh08_x0`:** `0x0ca86ab4d2cfaca3`
- **`root_digest`:** `0x172265630da40fa6`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS` (`cmp` exit `0` across all 3 nodes), SHA-256 `680f2882f774de387bf450ae026e5c632c53a9f065d76322e20b88ea405c8bd5` (`.out` SHA-256 `27d4cf13213e9c0f5338bc82272048213aa196ac3f78afe424b152453e0f1c5a`)
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_flux_tube_string_widening_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `d7543238...`, `.zenodo.json` `38451635...`, `.cff` `89c2f63e...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_flux_tube_string_widening.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_flux_tube_string_widening.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `f3992d3eca6eeb63152bdb3b8544e57269d7b0f0765d5e2374b271b4c4519977`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **7 live ensembles (`780` configurations = `120` on `8^4, 5.50`, `100` each on `10^4` at `5.70, 5.85, 6.00`, and `120` each on `4x10^3` at `5.50, 5.85, 6.00`, `20`-block jackknife):**
  - **Zero-`T` 3D Chromoelectric Flux-Tube Imaging (`T = 3`, `r_perp^2 <= 9`):**
    - `8^4, 5.50`: `R=2` core `E_par = 0.03600(44)` (`81.0 sigma`), `w^2(R=2..4) = 1.805(147) -> 1.956(254) -> 2.199(466)` (`pi * sigma_3 * dw^2(2->4) / ln 2 = 0.5948`), `R=4` Dual-Meissner `B_tot/E_par = 1.577`, Michael `act/eng = 9.53`.
    - `10^4, 5.70`: `R=2` core `81.5 sigma`, `R=4` core `46.2 sigma` with strict radial decay `0.01321 -> 0.00678 -> 0.00411 -> 0.00253`; strict monotonic widening `w^2(R=2..5) = 1.776(137) -> 2.175(114) -> 2.515(175) -> 2.916(204)` (`dw^2(2->5) = +1.140`, **`+4.64 sigma`**!), `pi * sigma_3 * dw^2(2->4) / ln 2 = 0.5966` (matching `5.50` to `0.3%`!), `B_tot/E_par = 1.389`, `act/eng = 4.88`.
    - `10^4, 5.85`: `R=2` core `64.8 sigma`, `R=4` core `38.1 sigma` (`0.00577 -> 0.00262 -> 0.00166 -> 0.00078`); strict monotonic widening `w^2(R=2..5) = 1.317(258) -> 1.688(291) -> 2.176(237) -> 2.540(254)` (`dw^2(2->5) = +1.224`, **`+3.38 sigma`**!), `B_tot/E_par = 1.107`, `act/eng = 4.54`.
    - `10^4, 6.00`: `R=2` core `67.6 sigma`, `R=4` core `19.2 sigma` (`0.00352 -> 0.00165 -> 0.00097 -> 0.00055`); strict monotonic widening `w^2(R=2..5) = 1.695(321) -> 2.036(283) -> 2.398(283) -> 2.732(297)` (`dw^2(2->5) = +1.037`, **`+2.37 sigma`**!), `B_tot/E_par = 0.809`, `act/eng = 2.76`.
  - **Finite-`T` (`4x10^3`) Electric Melting vs Surviving Spatial Magnetic Flux Tube Across Paper #400 `beta_c(4) = 5.695`:**
    - `5.50` (`0.72 T_c`): `|L| = 0.0142, C_3 = -0.051`, `E_core(4) = 0.03378(239)` (`14.1 sigma`, `E2/E4 = 1.79`), `M_core(4) = 0.01470(52)` (`28.4 sigma`, `M4/M2 = 2.28`).
    - `5.85` (`1.32 T_c`): `|L| = 0.2154, C_3 = +0.996`, `E_core(4) = 0.00495(28)` (`6.83x` melt, Debye `E2/E4 = 4.00`), while `M_core(4) = 0.00213(24)` survives at **`8.83 sigma`** and grows `4.22x` across `R = 2 -> 4`.
    - `6.00` (`1.65 T_c`): `|L| = 0.2528, C_3 = +0.998`, `E_core(4) = 0.00430(24)` (`7.86x` melt, Debye `E2/E4 = 3.85`), while `M_core(4) = 0.00128(21)` survives at **`6.23 sigma`** and grows `9.57x` across `R = 2 -> 4`.
- **Honest Boundary:** Fixed-`a` finite-volume (`L <= 10`, `T = 3`, `r_max = 3a`) statistical estimates; strictly gauge-invariant and center-independent (applies equally to centerless groups `G_2, F_4, E_8`); the Clay Millennium continuum mass gap (`a -> 0`) remains OPEN.
