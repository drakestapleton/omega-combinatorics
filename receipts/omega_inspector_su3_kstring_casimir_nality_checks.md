# Omega Principia Verification Receipt: `su3_kstring_casimir_nality`

- **Title:** 4D $\mathrm{SU}(3)$ Five-Representation ($\mathbf{3}, \mathbf{8}, \mathbf{6}, \mathbf{15}, \mathbf{10}$) Static-Potential Casimir Scaling, Dimension-vs-Casimir Order Inversion, Adjoint Gluon-Screening Onset, and 99.1% Deconfined Polyakov Free-Energy Scaling Across $T_c$ in Pure Seeded Omega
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
  - Paper #413: https://zenodo.org/records/24886610
  - Paper #415: https://zenodo.org/records/24887073

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3KStringCasimirNalityLaw.lean` (SHA-256 `ba5d5fe0ec989486ac8131531c749f46e1a0e4f154277660d2b2c74bd577532e`)
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors)
- **Declarations:** `22/22` (`thm_01..thm_10` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`19/22` `[]`, `3/22` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `594ac40b21e0810f7b859a87bb8a6a6982eee3389aa2f91b216417b476e12ee2`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_kstring_casimir_nality.om` (SHA-256 `f4d9b199039c38465fae6b9feb19e4bac99ef7c4e3549b14d063efc442b8074b`): `rc=0`, `verdict=CLEAN`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`5/5` zero-error guards: `id_dim=0, z3_center=0, cg_product=0, casimir_weak=2.66e-7, gauge_inv=1.54e-7`, SHA-256 `c3de2e9a...`)
- `src/su3_kstring_casimir_fit.om` (SHA-256 `99d3da1747fbe6dee06cba25a163f0f74a0937d135fd6abec0b3e33cf84322a9`): `rc=0`, `verdict=CLEAN`, `max_regs=10, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `3b5128aa528188ec83fd4e77a7d82b6c3a92d5ffb721f82e04ac88b12651bb32`
- `src/omsci_su3_kstring_casimir_nality.om` (SHA-256 `1f7a107372740790576142e55a63ee974f7b3b4e92f3ca7740525ad613d9f92d`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_kstring_casimir_nality_publish.om` (SHA-256 `64c0f314d69c13066142dfea724d9f30fbae870e89633d8f3c5b5f14a7ccecf0`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_kstring_casimir_nality.omp` (`672` bytes)
- **`omh08_x0`:** `0xf3378a6e9f8f61c6`
- **`root_digest`:** `0x817437bf3c672d3b`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS`, SHA-256 `85cb814896d6bf9b55bb288f5328e28ef0469f2a74de6597d5840deaa77734d5`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_kstring_casimir_nality_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `f84bb600...`, `.zenodo.json` `bb4e3e5f...`, `.cff` `289d59c1...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_kstring_casimir_nality.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|We|our|Our|us|Us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_kstring_casimir_nality.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `2d31d50347e7eca95b7d97f6531c510861a2f5aea9e29c1bd1afb7d8f22ed12b`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **10 live ensembles (`1,540` configurations = `4` zero-$T$ lattices `8^4` at `beta=5.50, 5.70` and `10^4` at `beta=5.85, 6.00` using pure spatial-APE `nHit=0` to eliminate nonlinear multihit trace bias + `6` finite-$T$ `4x10^3` lattices spanning `beta in {5.50, 5.65, 5.75, 5.85, 6.00, 6.20}`, `T/T_c in [0.72, 2.27]`):**
  - **Sub-`0.2%` Flat Five-Irrep Casimir Scaling at `10^4, beta=6.00` (`R=1..4`):**
    - Adjoint `8` (`9/4 = 2.25`): `2.2220..2.2260` (`98.93%`, `0.18%` spread, `236 sigma` at `R=4`)
    - Sextet `6` (`5/2 = 2.50`): `2.4628..2.4660` (`98.64%`, `0.13%` spread, `233 sigma` at `R=4`)
    - Fifteen `15` (`4.00`): `3.8716..3.9186` (`97.96%`, `140 sigma` at `R=4`)
    - Decuplet `10` (`9/2 = 4.50`): `4.2990..4.4010` (`97.80%`, `69 sigma` at `R=4`)
  - **Strict Monotonic Continuum Approach (`5.50 -> 5.70 -> 5.85 -> 6.00`) & Dimension-vs-Casimir Inversion:** `R=2` four-irrep mean Casimir fraction rises monotonically `86.4% -> 95.5% -> 97.1% -> 98.1%`, and every coupling obeys strict Casimir order `3 < 8 < 6 < 15 < 10` rather than dimension order `3 < 6 < 8 < 10 < 15`.
  - **Adjoint `k=0` Gluon-Screening Onset at `8^4, beta=5.50` (`R=1..4`):** `V_8/V_3` drops monotonically by `16.1%` (`2.1423 -> 2.1093 -> 1.9474 -> 1.7975`) as `R=4` reaches `~1.0 fm`.
  - **Finite-$T$ `4x10^3` `N`-ality Separation & `99.1%` Deconfined Polyakov Casimir Scaling:** `k != 0` loops (`3, 6, 15`) vanish within noise below `T_c` (`5.50, 5.65`); above `beta_c(4) ~ 5.695`, unbiased `F_r/F_3 = ln(Re L_r)/ln(Re L_3)` reaches `2.2370 (99.4%), 2.4803 (99.2%), 3.9479 (98.7%), 4.4566 (99.0%)` (`99.09%` mean at `1.65 T_c` and `98.54%` at `2.27 T_c`, decuplet `Re L_10` at `20.2 sigma`).
- **Honest Boundary:** Fixed-`a` finite-volume (`L <= 10`) statistical MC estimates; thin-vortex projection alone misses `k=0` intermediate Casimir scaling (`neg_ctrl_10`); centerless `G_2` (`|Z(G_2)|=1`) also shows intermediate Casimir scaling (`neg_ctrl_11`); the analytic middle canyon and Clay Millennium continuum mass gap (`a -> 0`) remain OPEN (`neg_ctrl_12`).
