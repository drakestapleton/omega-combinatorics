# Omega Principia Verification Receipt: `su3_polyakov_deconfinement_canyon`

- **Title:** 4D $\mathrm{SU}(3)$ Finite-Temperature $\mathbb{Z}_3$ Polyakov-Loop Deconfinement Curve $\beta_c(N_\tau)$ Across the Middle Canyon ($N_\tau \in \{2, 3, 4, 6\}$): First-Order $N_s^3$ Susceptibility Explosion, Spontaneous $\mathbb{Z}_3$ Vacuum Locking, Universal $T_c/\sqrt{\sigma_3} = 0.619$, and Lean 4 Certification in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-05
- **Scope Label:** `CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED` (DGX Spark Grace AArch64 CPU + Apple Silicon MacBook ARM64 + Raspberry Pi 5 `hub` AArch64)
- **Related Live Zenodo Records:**
  - Paper #388: https://zenodo.org/records/24879616
  - Paper #389: https://zenodo.org/records/24882576
  - Paper #391: https://zenodo.org/records/24882753
  - Paper #394: https://zenodo.org/records/24883039
  - Paper #395: https://zenodo.org/records/24883683

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3PolyakovDeconfinementLaw.lean`
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `22/22` (`thm_01..thm_10` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`18/22` `[]`, `4/22` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `5de012eae765d222c2226b5123f5936b779aa62fd37c62f02c60724c36ddc77d`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_polyakov_deconfinement.om`: `rc=0`, `verdict=CLEAN`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`unitarity_err=0.000000000`, `staple_dS_err=0.000000000`, `z3_center_dS_err=0.000000000`, `z3_polyakov_rot_err=0.000000000`, `z3_cos3theta_inv_err=0.000000000`, `haar_b0_Ns3_L2=0.110027` vs `1/9`)
- `src/su3_polyakov_scaling_fit.om`: `rc=0`, `verdict=CLEAN`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `18535fbbb9230d0673ac26bd9a5b76d8f9c1cf174fa805a1986b17b63fed1fc9`
- `src/omsci_su3_polyakov_deconfinement.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_polyakov_deconfinement_publish.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_polyakov_deconfinement_canyon.omp` (`672` bytes)
- **`omh08_x0`:** `0xfa90dd614e47be49`
- **`root_digest`:** `0xe2f76bc92a4aecf3`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS` (`cmp` exit `0` across all 3 nodes), SHA-256 `7084767585e34d3f1262aea6e0e0577fe0475efa81fdd6c255e1d23c5b244b9e`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_polyakov_deconfinement_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex`, `.zenodo.json`, `.cff`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_polyakov_deconfinement_canyon.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_polyakov_deconfinement_canyon.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`)

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **53 raw ensembles / 9 multi-histogram Ferrenberg--Swendsen merges (`66,600` total reweighted configurations):**
  - `N_t = 2`: `beta_c(10^3) = 5.098400`, `chi_L_max: 3.535 (6^3) -> 9.439 (8^3) -> 21.630 (10^3)` (`6.12x`, `144.62 sigma` above flat)
  - `N_t = 3`: `beta_c(10^3) = 5.537375`, `chi_L_max: 3.553 (8^3) -> 6.694 (10^3)` (`1.884x`, `gamma/nu = 2.839`, `65.95 sigma` above flat)
  - `N_t = 4`: `beta_c(10^3) = 5.694950 +/- 0.000262` (`0.043%` from Boyd `5.6925(2)`), `chi_L_max: 0.723 (6^3) -> 1.245 (8^3) -> 2.459 (10^3)` (`10^3/8^3 = 1.9741x` vs exact 1st-order `1.9531x`, `gamma/nu = 3.048`, `1.63 sigma` from `3.0`, `65.70 sigma` above flat)
  - `N_t = 6`: `beta_c(12^3) = 5.898560 +/- 0.001575` (`0.076%` from Boyd `5.8941(5)`), `chi_L_max = 0.847 +/- 0.013`
- **Spontaneous $\mathbb{Z}_3$ Center Locking:** `B_L` jumps `[0.224, 0.323] -> [0.647, 0.662]` (`8.8..29.1 sigma`), `C_3` jumps `[0.046, 0.142] -> [0.983, 0.999]` (`26.2..61.3 sigma`), locking into all 3 distinct $\mathbb{Z}_3$ vacua across independent deconfined runs.
- **Scaling & Universality:** Parisi tadpole boosting cuts `N_t = 4 -> 6` bare 2-loop deviation by `47.3%` (`0.7955 -> 0.7346` vs `4/6 = 0.6667`); universal `T_c / sqrt(sigma_3) = 0.6099` (`N_t = 4`, `3.03%`) and `0.6190` (`N_t = 6`, `1.59%` from Boyd `0.629(3)`).
- **Honest Boundary:** All Monte Carlo measurements are finite-volume, fixed-coupling ($a > 0$) statistical estimates; global Polyakov $\mathbb{Z}_3$ symmetry applies specifically to $|Z(G)| \ge 2$ (excluding centerless $G_2, F_4, E_8$); the Clay Millennium continuum mass gap ($a \to 0$) remains OPEN.
