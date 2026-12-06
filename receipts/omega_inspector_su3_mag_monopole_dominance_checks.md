# Omega Principia Verification Receipt: `su3_mag_monopole_dominance`

- **Title:** 4D $\mathrm{SU}(3)$ Maximal Abelian Gauge $\mathrm{U}(1)^2$ Monopole Dominance, Exact CG Hodge--Maxwell Photon Collapse, Monopole--$\mathbb{Z}_3$-Vortex Nexus Constancy, $\dim=3$ Scaling, and 4D Hodge-Dual Deconfinement Flip in Pure Seeded Omega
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

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3MaximalAbelianMonopoleLaw.lean`
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `29/29` (`thm_01..thm_15` positive + `neg_ctrl_01..neg_ctrl_14` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`11/29` `[]`, `7/29` `[propext]`, `11/29` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `14/14 PASS` (`neg_ctrl_01..neg_ctrl_14` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `0092d9731421cd97e8c7d3e71cde9b2410c687ded842f96d37e7d9239933ff6d`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_mag_monopole_dominance.om`: `rc=0`, `verdict=CLEAN`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`11/11` zero-error guards: `atan2=0`, `cartan_id=0`, `u1_inv=0`, `rmag_gain=+0.4185`, `full_loop_inv=0`, `ab_u1_inv=0`, `cons_viol=0`, `nexus_viol=0`, `cg_max_res=0.000000000`, `zero_mon_triv=0`, `add_err=0`)
- `src/su3_mag_monopole_fit.om`: `rc=0`, `verdict=CLEAN`, `max_regs=7, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `36871c9daa8e9dc9c62c9089226ee7a092b3c179ec5ebf660ee645c0a942caff`
- `src/omsci_su3_mag_monopole_dominance.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_mag_monopole_dominance_publish.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_mag_monopole_dominance.omp` (`672` bytes)
- **`omh08_x0`:** `0xe5cf4fa82afc5a13`
- **`root_digest`:** `0x9ba00ad6cb27cf97`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS` (`cmp` exit `0` across all 3 nodes), SHA-256 `c271932fb079ff3e791f9f9fcc27509f754c669f06658a2ac933fc3f31724885` (`.out` SHA-256 `9bb3f9a73c3098f82fd1a61742f586a010158221c7138c2cf759b9d699b4ec55`)
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_mag_monopole_dominance_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `d9c9627e...`, `.zenodo.json` `2dca9f63...`, `.cff` `061790a1...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_mag_monopole_dominance.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_mag_monopole_dominance.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `a7a707d9be891016fbc09f3a4472b0344aedba13712b55d32e5674335e924d40`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **7 live ensembles (`420` gauge-fixed configurations = `60` each across `8^4` at `5.50, 5.70, 5.85, 6.00` + `4x10^3` at `5.50, 5.85, 6.00`):**
  - **Exact topological & CG solver audit:** `5,109,120` forward 4-divergence conservation checks (`cons_viol = 0`), `6,812,160` elementary 3-cube monopole-`Z_3`-vortex nexus checks (`nexus_viol = 0`), and `5,040` exact 4D lattice Laplacian CG Hodge--Maxwell solves (`cg_max_res = 0.000000000`).
  - **Zero-`T` (`8^4`) Abelian & monopole dominance, `< 0.79%` Shiba--Suzuki--Stack additivity, & pure-Coulomb photon collapse:**
    - `5.50` (`L/sqrt(8 t_0) = 3.91`): `chi_mon(4,3) = 0.3294(84)` (`98.94%` of Paper #401 `a^2 sigma_3 = 0.3329`, `-0.42 sigma`), `chi_mon(3,3) = 0.3398(42)` (`102.1%`), `add22_err = 0.32%`, `chi_ph: 0.1142 -> 0.0089` (`12.86x` collapse).
    - `5.70` (`L/sqrt(8 t_0) = 2.88`): `chi_ab(3,3) = 0.1784(54)` (`100.13%` of Paper #401 `0.1782`, `+0.04 sigma`), `chi_ab(4,3) = 0.1777(76)` (`99.69%`), `chi_mon(3,4) = 0.1382(44)` / `(4,3) = 0.1383(45)` (`77.6%`), `add22_err = 0.79%`, `chi_ph: 0.1023 -> 0.0110` (`9.31x` collapse).
    - `5.85` (`L/sqrt(8 t_0) = 2.12`): `chi_ab(3,3) = 0.0807(44)`, `chi_mon(3,4) = 0.0365(42)`, `add22_err = 0.33%`, `chi_ph: 0.0913 -> 0.0108` (`8.42x` collapse).
    - `6.00` (`L/sqrt(8 t_0) = 1.59 < 2.0`, Paper #407 femto-universe box): `chi_mon(3,4) = 0.0034(12)` (`101.5x` drop from `5.50`), `add22_err = 0.18%`, while perturbative `chi_ph: 0.0794 -> 0.0086` (`9.25x` collapse) stays universal.
  - **Physical `dim=3` monopole scaling (`rho_mon / sigma_3^{3/2}`), femto freezeout, & nexus constancy:**
    - Bulk `5.50..5.85`: isotropy `<= 2.54%`; `rho_mon` contracts `7.041x` (`0.10866 -> 0.04298 -> 0.01543`) tracking `(a^2 sigma_3)^{3/2}` (`6.397x`), holding `rho_mon / sigma_3^{3/2}` inside `[0.5140, 0.5714]` (mean `0.5504`, max dev `6.61%`), then plunging `2.425x` to `0.2270` in the `8^4, 6.00` femto-box.
    - Monopole-`Z_3`-vortex nexus ratio holds constant inside `[1.2055, 1.2285]` (mean `1.2141`, spread `< 1.2%`) across the `7.04x` bulk density drop.
  - **Finite-`T` (`4x10^3`) 4D Hodge-dual deconfinement orientation flip across Paper #400 `beta_c(4) = 5.695`:**
    - `5.50` (`T < T_c`): isotropic (`rho_mt/rho_ms = 1.0036`), `chi_mon(3,4) = +0.3584(127)`, `chi_ph(3,4) = -0.0050(16) <= 0` (complete photon confinement destruction).
    - `5.85` (`T ~ 1.32 T_c`): `L_abs = 0.2170`, `C_3 = +0.9944`, `rho_mt/rho_ms = 1.3624x` (exact 4D Hodge-dual opposite of Paper #406 `rho_vort_s/rho_vort_t = 2.495x`).
    - `6.00` (`T ~ 1.65 T_c`): `L_abs = 0.2578`, `C_3 = +0.9984`, `rho_mt/rho_ms = 1.6384x` (exact 4D Hodge-dual opposite of Paper #406 `3.155x`), and `rho_mt = 0.006375` is `1.965x` denser than the `8^4, 6.00` femto-box (`0.003244`).
- **Honest Boundary:** MAG projection is a gauge-fixed finite-volume (`L <= 10`, `a > 0`) statistical diagnostic; centerless gauge groups (`G_2, F_4, E_8`) have `|Z(G)| = 1` and trivial `Z_N` nexus `q_{mu,nu}`; the Clay Millennium continuum mass gap (`a -> 0`) remains OPEN.
