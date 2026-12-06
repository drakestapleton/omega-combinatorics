# Omega Principia Verification Receipt: `su3_static_potential_casimir`

- **Title:** 4D $\mathrm{SU}(3)$ Static Quark--Antiquark Potential $V_3(R)$, Adjoint $9/4$ Casimir Scaling, Universal Lüscher Bosonic-String Term $\pi/12$, Sommer Scale $r_0/a$, and Lean 4 Certification Across $\beta \in [5.50, 6.20]$ in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-05
- **Scope Label:** `CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED` (DGX Spark Grace AArch64 CPU + Apple Silicon MacBook ARM64 + Raspberry Pi 5 `hub` AArch64)
- **Related Live Zenodo Records:**
  - Paper #389: https://zenodo.org/records/24882576
  - Paper #391: https://zenodo.org/records/24882753
  - Paper #394: https://zenodo.org/records/24883039
  - Paper #395: https://zenodo.org/records/24883683

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3StaticPotentialCasimirLaw.lean`
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `23/23` (`thm_01..thm_11` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`21/23` `[]`, `2/23` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `7d63f36c0d1e66284d326a0188cb466848a6b6c314ac7b936982249fbb60b196`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_static_potential_casimir.om`: `rc=0`, `verdict=CLEAN`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`unitarity_max_err=0.000000000`, `adjoint_z3_blind_err=0.000000000`, `ape_wilson_gauge_inv_err=0.000000000`, `creutz_perim_cancel_err=0.000000000`)
- `src/su3_potential_casimir_fit.om`: `rc=0`, `verdict=CLEAN`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `68b36fd8c46f79061890b5fd4212194f50c0fdfebdbc900776c4b4c8fdd3c72c`
- `src/omsci_su3_static_potential_casimir.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_static_potential_casimir_publish.om`: `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_static_potential_casimir.omp` (`672` bytes)
- **`omh08_x0`:** `0xf3b9df17e90e01d5`
- **`root_digest`:** `0xef517b7f30613cf1`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS` (`cmp` exit `0` across all 3 nodes), SHA-256 `68b1ba9d41b97c5de04452d862af17b7b395a7ec27fbc0ab22633dae0aecc91b`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_static_potential_casimir_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex`, `.zenodo.json`, `.cff`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_static_potential_casimir.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_static_potential_casimir.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`)

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **8 live ensembles (`8^4` at `5.50, 5.70, 5.85, 6.00, 6.20` and `10^4` at `5.85, 6.00, 6.20`), weighted 3-parameter Cornell fits on strict non-wrapping `R <= L/2`:**
  - `a^2 sigma_3`: `0.3329(351) [5.50] > 0.1782(71) [5.70] > 0.0966(25) [5.85] > 0.0576(33) [6.00, T=3] > 0.0293(16) [6.20, T=3]` (`>11x` contraction)
  - Universal Lüscher Coulomb term `alpha` vs `pi/12 = 0.2618`: `0.2439(191) [5.70]`, `0.2572(75) [5.85]`, `0.2544(97) [6.00, T=3]`, `0.2536(57) [6.20, T=3]` (all within `<= 1.44 sigma` of `pi/12`)
  - Monotone Sommer scale `r_0/a`: `1.989 [5.50] < 2.809 [5.70] < 3.796 [5.85] < 4.923 [6.00, T=3] < 6.903 [6.20, T=3]` (`3.47x` growth; matches direct force interpolation to `1.2..2.1%` at `5.70, 5.85`)
- **Exact `9/4 = 2.25` Adjoint Casimir Scaling:**
  - `V_8(4)/V_3(4)` at `6.20 (10^4)`: `2.2489 +/- 0.0172` (`-0.06 sigma` from `9/4`, `-24.25 sigma` vs `SU(2)` `8/3`, `+14.45 sigma` vs large-`N_c` `2.0`); `R=1,2` potentials refute `8/3` by `57.7..76.8 sigma` and `2.0` by `31.0..37.8 sigma`
  - Perimeter-free Creutz ratios: `chi_8/chi_3(2,3; 6.00) = 2.2509 +/- 0.0268` (`+0.034 sigma` from `9/4`), `(2,2; 6.20) = 2.2437 +/- 0.0134` (`-0.47 sigma`, `-31.6 sigma` vs `8/3`, `+18.2 sigma` vs `2.0`), `(5,2; 6.20) = 2.2472 +/- 0.0642` (`-0.043 sigma`)
- **Strict OS-RP Bachas Concavity & Periodic Wraparound Diagnostic:** Non-wrapping force `F_3(R+1/2)` is strictly decreasing at all 5 couplings; paired `8^4` vs `10^4` checks at `5.85, 6.00, 6.20` isolate `R = 5 > L/2 = 4` wraparound suppression cleanly.
- **Honest Boundary:** All Monte Carlo values are finite-volume (`L <= 10`), fixed-coupling (`a > 0`) statistical estimates; asymptotic adjoint tension is screened to zero by gluelumps; intermediate Casimir scaling also holds in centerless groups (`G_2, F_4, E_8`); the Clay Millennium continuum mass gap (`a -> 0`) remains OPEN.
