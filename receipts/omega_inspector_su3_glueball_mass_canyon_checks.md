# Omega Principia Verification Receipt: `su3_glueball_mass_canyon`

- **Title:** 4D $\mathrm{SU}(3)$ Variational $0^{++}$ and $2^{++}$ Glueball Mass Gaps, Scalar Crossover Dip & Continuum Rebound, Lüscher–van Baal Femto-Universe Squeeze, and 103-Sigma Deconfined Spatial String Tension with 98.5% 9/4 Casimir Scaling in Pure Seeded Omega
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
  - Paper #412: https://zenodo.org/records/24886254
  - Paper #413: https://zenodo.org/records/24886610
  - Paper #415: https://zenodo.org/records/24887073
  - Paper #416: https://zenodo.org/records/24887578

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3GlueballMassCanyonLaw.lean` (SHA-256 `ef9a055d438b54333b94fb25206670afc680720bb01a7cb146dfd821daf74718`)
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `22/22` (`thm_01..thm_10` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`18/22` `[]`, `4/22` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `d83382dfef3495fba7424e44ec82eb589b45cc25219641b1d4b67e7d4dbfb618`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_glueball_mass_canyon.om` (SHA-256 `6593cf88684193cd4dd3acba1699cf083ccac0bbc249519e3daa2846099d929a`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`5/5` zero-error guards)
- `src/su3_glueball_mass_fit.om` (SHA-256 `99d0ca99988bfa0bb5b0ed07bf2e3ccddf1016e55d819caedb93d1e1900fdaa5`): `rc=0`, `verdict=CLEAN`, `max_regs=7, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `371b5ace54ecfa55b3b32cc1c606d225e73f0d1ce250ff4ebac991d56332d404`
- `src/omsci_su3_glueball_mass_canyon.om` (SHA-256 `20b48d152cfdc5eebad6a52a8fbfc851b1ac0c0b32dfc33ebdb3465bdd27004f`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_glueball_mass_canyon_publish.om` (SHA-256 `6eba016a4f8dcd7b0769d9c2315423e6928353376261cc854dcf322ab386efed`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_glueball_mass_canyon.omp` (`672` bytes)
- **`omh08_x0`:** `0x03ddad9013ba3b43`
- **`root_digest`:** `0x3887a6f51e00ef7a`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS`, SHA-256 `f9c8d14b3c21f7c128927c78413b434f5f154ef123a9a4a160861922c4a6ed55`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_glueball_mass_canyon_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `95e9254e...`, `.zenodo.json` `b67dc3e1...`, `.cff` `c5282d22...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_glueball_mass_canyon.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|We|our|Our|us|Us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_glueball_mass_canyon.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `deefe03673a0e4af142f7f4ba9aecf3457084f80464833f8f319d14ab9c75f42`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **10 live ensembles (`6` zero-$T$ `4x4` APE GEVP ensembles = `6,600` configs [`8^4` at `5.50, 5.70, 5.85`, `10^4` at `5.85, 6.00, 6.20`] + `4` finite-$T$ `4x10^3` spatial string tension lattices at `beta in {5.50, 5.85, 6.00, 6.20}`, `T/T_c in [0.72, 2.27]`):**
  - **OS Variational Monotonicity & Tensor Hierarchy:** All 6 zero-$T$ runs satisfy `m_eff(0,1) > m_eff(1,2) > 0` and `m_2++ > m_0++ > 0`.
  - **Scalar Crossover Dip (`5.50, 5.70`) & `+32.7%` Continuum Rebound (`6.00`):** `m_0++(1,2)/sqrt(sigma_3)` sits in the crossover dip at `2.369` (`5.50`) and `2.221` (`5.70`, matching Paper #412's `16^4` `beta=5.54` `2.218(87)`), then rebounds `+32.7%` to `2.949(298)` at `10^4, beta=6.00` (`L/sqrt(8t_0) = 1.99`), where `m_2++(1,2)/sqrt(sigma_3) = 4.953(553)` (`5.099` at `5.85`) and `m_2++/m_0++ = 1.680` (`1.574` on `(0,1)`).
  - **Direct Glueball Confirmation of Paper #407's Femto-Universe Boundary (`10^4, beta=6.20`):** Box shrinks to `L/sqrt(8t_0) = 1.42 < 2.0` (`L/r_0 = 1.355 < 1.50`), cleanly inverting `a m_0++(1,2)` upward (`0.7078 -> 0.8088`, `+14.3%`) while compressing `m_2++/m_0++` down (`1.848 -> 1.574 -> 1.262` on `(0,1)` and `2.233 -> 1.680 -> 1.364` on `(1,2)`).
  - **103-Sigma Deconfined Spatial String Tension & `98.5%` Unbroken `9/4` Spatial Casimir Scaling:** Above `T_c` (`|L_3|: 0.0152 -> 0.2884`, `C_3 -> 0.998`), `a^2 sigma_s(T)` survives at `68, 84, 77, 103 sigma`, grows to `2.952x` zero-$T$ `sigma_3` at `2.27 T_c`, `sqrt(sigma_s)/T` runs downward logarithmically `1.397 -> 1.285 -> 1.176`, and `sigma_{s,8}/sigma_{s,3}` climbs monotonically `2.044 -> 2.180 -> 2.212 -> 2.216` (`98.5%` of `9/4`).
- **Honest Boundary:** Fixed-`a` finite-volume (`L <= 10`) statistical MC estimates; massive glueballs also exist for centerless groups (`G_2, F_4, E_8`, `neg_ctrl_11`); the analytic middle canyon and Clay Millennium continuum mass gap (`a -> 0`) remain OPEN (`neg_ctrl_12`).
