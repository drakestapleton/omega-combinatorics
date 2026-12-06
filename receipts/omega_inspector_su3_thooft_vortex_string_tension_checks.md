# Omega Principia Verification Receipt: `su3_thooft_vortex_string_tension`

- **Paper Title:** *4D $\mathrm{SU}(3)$ 't Hooft $\mathbb{Z}_3$ Center-Vortex Area-Law String Tension Across $\beta \in [5.70, 6.20]$: $18.69\sigma$ Equal-Perimeter Refutation, Transverse-Stack Linear Extensivity, Short-Circle Deconfined Interface Obstruction, and Lean 4 Certification in Pure Seeded Omega*
- **Author:** M. Drake Stapleton (AIEN / Omega Principia, ORCID `0009-0002-6890-7111`)
- **Date:** 2026-12-05
- **Continuation / References:**
  - Paper `#389` (Weapon 1 Center-Vortex Percolation): https://zenodo.org/records/24882576
  - Paper `#391` (Weapon 2 Fisher Zeros & Conformal Continuation): https://zenodo.org/records/24882753
  - Paper `#394` (2D Fundamental–Adjoint Fisher-Zero Detachment): https://zenodo.org/records/24883039
  - Paper `#388` (Infinite-Volume Makeenko–Migdal SOS Bootstrap): https://zenodo.org/records/24879616

## 1. Standalone Zero-Mathlib Lean 4 Verification (Dual-Node Exact)

- **File:** `proofs/SU3THooftVortexStringTensionLaw.lean` (`SHA-256: e264f97571056afead17b9f92bfbc7aa9ad1db26992abc3284c23e9f9dafa6d9`)
- **Nodes:** DGX Spark (`Lean 4.36.0`) and Apple Silicon MacBook (`Lean 4.32.2`)
- **Result:** `rc = 0`, `0` warnings, `0 sorry`, `0 native_decide`, **ZERO `Classical.choice`**, byte-for-byte identical `#print axioms` output across both nodes (`WAVE4_LEAN_DUAL_NODE_EXACT=PASS`)
- **`#print axioms`:** `axioms: [propext, Quot.sound]` (`4/23`), `[propext]` (`1/23`), `[]` (`18/23`; zero `Classical.choice`, standard core axioms only)
- **Negative controls:** `broken_model_controls: 12/12 PASS` (`neg_ctrl_01` .. `neg_ctrl_12`, executed broken-model controls)
- **Declarations:** `23 / 23` total (`11` positive theorems `thm_01..thm_11` + `12` executed broken-model negative controls `neg_ctrl_01..neg_ctrl_12`, `18 / 23` zero-axiom `[]`, `4 / 23` `[propext, Quot.sound]`, `1 / 23` `[propext]`):
  - `thm_01_area_law_geometric_progression`
  - `thm_02_rational_exp_taylor_lower_bracket`
  - `thm_03_exact_su3_two_loop_asymptotic_scaling_constants` (`11*3=33`, `51/121`, `2.3926 < 8π²/33 < 2.3927`)
  - `thm_04_tomboulis_vortex_to_electric_flux_residual` (`F_s(D+2r)-(D-r)(3D-2F_s) = 3D(r-(D-F_s))`)
  - `thm_05_equal_perimeter_area_vs_perimeter_law` (`s² - L_0 L_1 = (L_0 - s)² > 0`)
  - `thm_06_live_spark_equal_perimeter_refutation` (`9.66σ`, `9.93σ`, `12.54σ`, combined `18.69σ`; `4×10` vs `7×7` `2.22σ`)
  - `thm_07_live_spark_short_circle_interface_obstruction` (`4×10` `A=40` `F=0.858` > `6×6` `A=36` `F=0.428`)
  - `thm_08_live_spark_beta620_monotone_collapse` (`7/7` strictly monotone `3×3..12×12`, `>6.7σ` drop `4×4→12×12`)
  - `thm_09_exact_transverse_stack_linear_extensivity` (`4^2×6^2/4^4 = 2.42` vs `2.25`; `4^2×8^2/4^4 = 3.74` vs `4.00`; `5^2×6^2/5^2×4^2 = 1.95` vs `2.25`)
  - `thm_10_live_spark_vortex_sigma_and_2loop_scaling` (`σ(6.20)/σ(6.00) = 0.6606` within `3.7%` of `R_2loop = 0.6371`)
  - `thm_11_live_spark_Lperp6_area_decay_consistency` (`4×4×6^2 > 5×5×6^2 > 6×6×6^2`, slope `0.0887` matching `L_perp=4`)
  - `neg_ctrl_01..neg_ctrl_12` (incl. `neg_ctrl_11` centerless `G_2, F_4, E_8` `|Z|=1` honesty and `neg_ctrl_12` Clay `a → 0` continuum-limit honesty)

## 2. Pure Seeded `OM-2` Verification & 3-Node Bit-Exact `OMSC01` Capsule

- **Static Purity (`omega-inspector scan --strict --json`, zero C, zero `gcc`, zero Python, zero Wolfram):**
  - `src/su3_vortex_sigma_fit.om`: `CLEAN`, `max_regs=12`, `spill_regs=0`, `param_over6=0` (`SHA-256: f950179a5dccbefb661eb9a355402e78b6b7a1d9c983484b882d9e2cdd29dde5`)
  - `src/omsci_su3_vortex_string_tension.om`: `CLEAN`, `max_regs=11`, `reg_warn=0`, `spill_regs=0`, `param_over6=0` (`SHA-256: 7b47911cb8c7121a60133ab3598ee740f77e48106beff5091d29b9832d878a0f`)
  - `src/omsci_su3_vortex_string_tension_publish.om`: `CLEAN`, `max_regs=11`, `reg_warn=0`, `spill_regs=0`, `param_over6=0` (`SHA-256: 3d4a440e7ac3d92e22b3eecea0c49e64ebd7c10d4922bbb133882a7c42607f70`)
- **3-Node Bit-Exact Fitter Output (`su3_vortex_sigma_fit analyze`):**
  - `FITTER_3NODE_EXACT=PASS` (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`, output `SHA-256: f1d176897bcd1811350d96436843675421e1ed2707871f0e3f139eecd27c94e7`, `SELF_TEST PASS 0.000000`)
- **3-Node Bit-Exact 672-Byte `OMSC01` Capsule:**
  - `paper/su3_thooft_vortex_string_tension.omp`: `3NODE_OMP_EXACT=PASS`, `3NODE_OUT_EXACT=PASS` (`MacBook == Spark == Pi 5 hub`)
  - `SHA-256 (.omp)`: `f242ad66c7a3d10ecee80c9c1a955b72f9467d1ca9e634439cc9a61f57ff2f84` (`672` bytes)
  - `SHA-256 (.out)`: `b1db58c44041d6422c7c98ada42d34e971781d048fa96bcee9b0a95aaed1efe0`
  - `omega-inspector verify-capsule --json`: `rc = 0`, `verdict = PASS`, `omh08_x0 = 0x6aaba04c2a37b899`, `root_digest = 0x62e09772cdf893ce`
  - Internal capsule tamper guards: `6/6 PASS` (`rc = 61, 62, 63, 64, 65, 66`)
- **Fail-Closed Publisher & Artifact Checks:**
  - `PUB_2NODE_EXACT=PASS` (`MacBook == Spark` byte-exact `.tex`, `.zenodo.json`, `.cff`)
  - External 1-bit tamper check (`seek=130`): `TAMPER_RC=61`, `BAD_BYTES=0`
  - `jq empty paper/su3_thooft_vortex_string_tension.zenodo.json`: `ZENODO_JSON=PASS`
  - First-person solo-author voice audit: `PLURAL_HITS=0`
  - `tectonic -X compile`: `TECTONIC_RC=0`, `OVERFULL_HBOX=0` (`paper/su3_thooft_vortex_string_tension.pdf`, `SHA-256: 8ae11ceca8fef18d9e28d23c955261b3e1bcb0fb266e2b2c61f5d736d81fd95a`)

## 3. Compute Scope & Honest Boundary

- **Compute Platform:** Live DGX Spark Grace AArch64 CPU (`CPU_ONLY_PURE_OM2`, pure seeded Omega userspace binaries on CPU cores).
- **Honest Scope:** All Snake-BAR Monte Carlo results are statistical finite-volume ($L \le 12$), fixed-coupling ($a > 0$) estimates and are never claimed as certified analytical base cases. Centerless gauge groups ($G_2, F_4, E_8$, $|Z(G)|=1$) lie outside 't Hooft center-vortex methods (`neg_ctrl_11`), and the Clay Millennium continuum mass gap ($a \to 0$) remains open (`neg_ctrl_12`).
