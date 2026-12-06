# Omega Principia Verification Receipt: `su3_landau_gluon_positivity`

- **Title:** 4D $\mathrm{SU}(3)$ Minimal Landau-Gauge Gluon Propagator Across the Middle Canyon: Universal $9/9$ Osterwalder–Schrader Log-Convexity Violation, Direct $C_g(t) < 0$ Crossings, $2.71\times$ Dressing Turnover & Volume Decoupling, and $8.82\times$ Finite-$T$ Magnetic-over-Electric IR Inversion in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-06
- **Scope Label:** `CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED` (DGX Spark Grace AArch64 CPU + Apple Silicon MacBook ARM64 + Raspberry Pi 5 `hub` AArch64)
- **Related Live Zenodo Records (URL HTTP 200 verification deferred during upstream `zenodo.org` HTTP 000 global outage observed `2026-12-06 08:27Z–09:52Z`; `@pub-v2` will re-verify upon recovery):**
  - Paper #389: https://zenodo.org/records/24882576
  - Paper #391: https://zenodo.org/records/24882753
  - Paper #394: https://zenodo.org/records/24883039
  - Paper #395: https://zenodo.org/records/24883683
  - Paper #400: https://zenodo.org/records/24884758
  - Paper #401: https://zenodo.org/records/24884802
  - Paper #406: https://zenodo.org/records/24885380
  - Paper #407: https://zenodo.org/records/24885421
  - Paper #409: https://zenodo.org/records/24885639
  - Paper #413: https://zenodo.org/records/24886610
  - Paper #415: https://zenodo.org/records/24887073
  - Paper #416: https://zenodo.org/records/24887578

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3LandauGluonPositivityLaw.lean` (SHA-256 `ea28e952699d10af30e1845b301c0a0070853cb4db8a10f8f666505538906c92`)
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `23/23` (`thm_01..thm_04, thm_04b, thm_05..thm_10` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`14/23` `[]`, `2/23` `[propext]`, `7/23` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `042d25ab09c3b8ac02e1f5ca096ad7a9f7f45440518098d6f8ce6f55379a4749`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_landau_gluon_positivity.om` (SHA-256 `d9154825cb74d5b59f3395082d2ef6a48ca5c26fdfc15736909cce9918def538`): `rc=0`, `verdict=CLEAN`, `reg_over=0, param_over6=0`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`5/5` zero-error guards verifying $\mathfrak{su}(3)$ tracelessness, Landau transversality, zero-momentum Ward constancy, and gauge invariance)
- `src/su3_landau_gluon_fit.om` (SHA-256 `7bb7d834c65055aa8434828e254ab0722a929cfcde25c6342862d7c0495e0755`): `rc=0`, `verdict=CLEAN`, `max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `abcf8eea14e9ea01b3c9c972e78c7ad4e423fdb0b28bac215fe30ddb78ed57e0`
- `src/omsci_su3_landau_gluon_positivity.om` (SHA-256 `0a7dbebe162f7f9fd8c9fe6ef66c955cca263d7fd0b101f78916cfd5fd353067`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_landau_gluon_positivity_publish.om` (SHA-256 `693f6ed768bfe3a5239b380fca2087646caffe89df0fead70ee1c4bd4e42ad38`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_landau_gluon_positivity.omp` (`672` bytes)
- **`omh08_x0`:** `0x6eef25fc14dd48e9`
- **`root_digest`:** `0xccbf481e6ac3a7d6`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS`, SHA-256 `ebb658b9fd905fc4fb6aceffd039ac47bf72bd54ff7e4077419bf20b8e3ba325`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_landau_gluon_positivity_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `776dd07a...`, `.zenodo.json` `b8e8186e...`, `.cff` `868810c4...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_landau_gluon_positivity.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|ourselves|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_landau_gluon_positivity.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `c830b501c594bd959b2d6a8a941ee29a7736b1b9dc6dc2f4cdba1730c9d93f5f`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **12 live gauge-fixed ensembles (`710` configs: `9` zero-$T$ lattices on `8^4` & `10^4` across `beta in [5.00, 6.00]` + `3` finite-$T$ `4x10^3` lattices across `T/T_c in [0.72, 1.65]`; `theta < 1e-11`, `gauge_inv_err = 0.000000000`, discrete Fourier sum-rule error `<= 1e-9` on all 12 runs):**
  - **Universal `9/9` OS Log-Convexity Violation:** Every zero-$T$ ensemble strictly violates Cauchy–Schwarz OS reflection positivity `Delta_OS = C_g(0)*C_g(2) - C_g(1)^2 < 0` (`-0.0805` to `-3.2911`), driving `m_eff(0,1) < m_eff(1,2)` upward by `+45%` to `+66%` (the exact mirror opposite of gauge-invariant glueballs).
  - **Direct `C_g(t) < 0` Negative Correlator Crossings:** Four coarser lattices (`10^4 5.00`: `dt=3,4,5` all `< 0`, `C_min = -0.00668`; `8^4 5.20`: `-0.00585`; `10^4 5.20`: `-0.00143`; `10^4 5.50`: `-0.00081` at `dt=5 ~ 1.22 fm`) directly cross below zero.
  - **Massive-Gluon `2.71x` Dressing Turnover & Finite-Volume Decoupling:** `Z_max/Z_uv` rises `1.024 -> 2.714` at `beta=5.85`, while `D(0)` stays finite and decreases from `8^4 -> 10^4` at both `beta=5.20` (`2.953 -> 2.885`) and `beta=5.50` (`7.166 -> 6.854`), confirming the decoupling branch.
  - **`8.82x` Finite-$T$ Magnetic-over-Electric IR Inversion:** On `4x10^3` (`0.72 -> 1.65 T_c`), Polyakov deconfinement (`|L_3|: 0.0138 -> 0.2485`, `C_3 -> 0.997`) screens `D_E(0)` (`15.39 -> 8.60`) while boosting `D_M(0)` `4.93x` (`5.63 -> 27.76`), inverting `D_M(0)/D_E(0)` by `8.82x` (`0.3657 -> 2.6370 -> 3.2272`) while UV isotropy holds (`0.9765..1.0006`).
- **Honest Boundary:** Fixed-`a` finite-volume (`L <= 10`) minimal Landau-gauge statistical MC estimates (subject to Gribov-copy selection); Landau positivity violation also applies to centerless groups (`G_2, F_4, E_8`, `neg_ctrl_11`); the gauge-invariant Clay Millennium continuum mass gap (`a -> 0`) remains OPEN (`neg_ctrl_10`, `neg_ctrl_12`).
