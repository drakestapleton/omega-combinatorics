# Omega Principia Verification Receipt: `su3_thermal_fisher_first_order`

- **Title:** 4D $\mathrm{SU}(3)$ Finite-Temperature First-Order Thermal Fisher-Zero Pinching ($3.88\times$), $5.11\times$ Polyakov Susceptibility Divergence, $4.17\times$ Lee–Kosterlitz $N_s^2$ Double-Peak Surface-Tension Barrier, and $30.3\times$ Negative $K_4$ Deepening: Direct Positive Control for Zero-$T$ Bulk Crossover Analyticity in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-06
- **Scope Label:** `CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED` (DGX Spark Grace AArch64 CPU + Apple Silicon MacBook ARM64 + Raspberry Pi 5 `hub` AArch64)
- **Related Live Zenodo Records (URL HTTP 200 verification deferred during upstream `zenodo.org` HTTP 000 global outage observed `2026-12-06 08:27Z–09:57Z`; `@pub-v2` will re-verify upon recovery):**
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
- **File:** `proofs/SU3ThermalFisherFirstOrderLaw.lean` (SHA-256 `f83778ac281ba3a3ddda754afb46b9534bf5e5c6128bc5ad3945b9ac9ae49057`)
- **Toolchains:** MacBook `Lean 4.32.2` (`nice -n 15 lean -j 1`) == DGX Spark `Lean 4.36.0` (measured peak RSS `480 MiB <= 1.5 GiB`, `rc=0`, `0` warnings, `0` errors)
- **Declarations:** `22/22` (`thm_01..thm_10` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`18/22` `[]`, `4/22` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `0f635b26f3533fa34806245f7bd2feebc2665b443066111c7228f8b8bba0d70a`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_thermal_fisher_first_order.om` (SHA-256 `c6cf24d92fdec847bc994fdbe930839eee904cd02f20bd64de51bcc6dc859e4e`): `rc=0`, `verdict=CLEAN`, `reg_over=0, param_over6=0`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`5/5` zero-error guards)
- `src/su3_thermal_fisher_fit.om` (SHA-256 `f8a68a4433d626f0dbff33bea8f5285eb304159ddae5afe0ce32cadbfb83909f`): `rc=0`, `verdict=CLEAN`, `max_regs=7, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `6d583a98f8c93d1edb92153c752c284977f446d3be386eec15049b8ec320508a`
- `src/omsci_su3_thermal_fisher_first_order.om` (SHA-256 `6ebd3f1c27198d7f733fb0ba2a10f196aa16981706f0dc6b571bd33f34cc2ef9`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_thermal_fisher_first_order_publish.om` (SHA-256 `7fedbca8e5b37b22d6b105ccba1b774e7041cb55174c7745f70664abf32a85cb`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_thermal_fisher_first_order.omp` (`672` bytes)
- **`omh08_x0`:** `0x6a9223c768b8bc62`
- **`root_digest`:** `0xb0025c8f2ac4a80d`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS`, SHA-256 `966f657e94db1333cd5d9312761831c3cb3f4cac9ac9a99c453dc4da58b0e563`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_thermal_fisher_first_order_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `967c3c3b...`, `.zenodo.json` `47aaa7b6...`, `.cff` `8bc42817...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_thermal_fisher_first_order.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|ourselves|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_thermal_fisher_first_order.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `5c5f25d4386ddb776f189eaa8a5391415aa929fa6bea6b96c8e11cb6ffcca49e`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Positive Control)
- **11 live ensembles + 4 exact multi-histogram Ferrenberg–Swendsen merges (`36,300` configs across `4x6^3`, `4x8^3`, `4x10^3`, `4x12^3`; `N_p = 5,184 -> 41,472`, `|Z_rat| = 0.000000000` on all 4 volumes):**
  - **`3.88x` Fisher-Zero Pinching & `3.17x` `R_cos` Contraction:** `Im beta_0 = 0.105511 -> 0.074264 -> 0.032395 -> 0.027201` (`3.879x` pinch toward real axis); `R_cos = 0.03656 -> 0.02344 -> 0.01549 -> 0.01152` (`3.173x`).
  - **`+27.7%` Monotonic `C_V^max` Growth & Convergence From Below:** `C_V^max = 0.2886 -> 0.3019 -> 0.3287 -> 0.3684`, while `beta_peak` converges from below (`5.6600 -> 5.6780 -> 5.6860 -> 5.6912`) toward `beta_c(inf) = 5.6925(2)`.
  - **`5.11x` Polyakov Susceptibility Divergence:** `chi_L = 0.693(21) -> 1.348(57) -> 2.190(214) -> 3.544(374)`.
  - **`4.17x` Lee–Kosterlitz `N_s^2` Double-Peak Barrier & `30.3x` Negative `K_4`:** At `N_s = 12, beta = 5.6905`, `HIST_L` displays a deep bimodal valley (`H_1 = 274`, `H_min = 120`, `H_2 = 357`, `Delta F_LK = 0.957940`, growing `4.171x` over `N_s = 6`'s `0.2297` in `4.3%` agreement with exact `12^2/6^2 = 4.000x` interfacial-area scaling, `sigma_cd/T_c^3 approx 0.0532`), while `K_4` deepens monotonically `30.3x` (`-65.7 -> -216.8 -> -487.7 -> -1993.9`, kurtosis `-0.377`).
- **Honest Boundary:** Fixed-`N_t = 4` finite-volume (`N_s <= 12`) statistical MC positive control validating Paper #391's complex-`beta` Fisher-zero detector; centerless `G_2` also has a first-order thermal deconfinement transition despite `|Z(G_2)| = 1` (`neg_ctrl_11`); the analytic middle canyon and Clay Millennium continuum mass gap (`a -> 0`) remain OPEN (`neg_ctrl_12`).
