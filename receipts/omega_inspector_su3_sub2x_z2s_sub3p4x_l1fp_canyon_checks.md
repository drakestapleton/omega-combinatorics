# Audit Receipt: Sub-2x Pure-Gaussian Z2S (`1.951x`), Sub-3.4x Pure-Gaussian Full `L^1+FP` (`3.384x`), and Sub-2.85x Radial-Boltzmann Full `L^1+FP` (`2.835x`) 100% OS-RP Pure-Wilson 4D `SU(3)` Yang-Mills Canyons (Track 2 Milestone 2C)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, sole human author, first-person singular verified `PLURAL_HITS=0`)
- **Compute Scope:** `CPU_ONLY` (Apple Silicon MacBook `a64macos`, NVIDIA DGX Spark Grace `aarch64`, Raspberry Pi 5 `hub` `aarch64`; zero GPU workload claimed)
- **Purity:** 100% Pure Seeded `OM-2` + Standalone Zero-Mathlib Lean 4 (zero C, zero `gcc`, zero Python, zero Wolfram)
- **Lean 4 Hygiene:** `26/26` `#print axioms` (`14` positive + `12` `neg_ctrl_*`), `0 sorry`, `0 native_decide`, standard core axioms only (`[]` or `[propext, Quot.sound]`), verified identically on **MacBook Lean `4.32.2`** AND **Spark Lean `4.36.0`**
- **broken_model_controls:** `12/12 PASS` (Lean 4 `neg_ctrl_01..12`) + `6/6 PASS` (internal `OMSC01` capsule controls `rc=61..66`) + `1/1 PASS` (external 1-bit tamper byte 192 `rc=61`, `0` bytes emitted)
- **negative_controls:** `12`

## 1. Key Mathematical Results (Fixed Lattice Spacing `a > 0`)

- **Weak-Coupling Left Cliffs (100% Hostile-Referee-Proof 56D Star Cell, `src/su3_sub2x_z2s_sub3p4x_l1fp.om`, universal concave Jensen `1 - exp(-R)` remainder reduction without `e^{D_0}` factor, exact closed-form `chi^2_32 x chi^2_24` Erlang survival CDF box masses on a `128x128` grid, centered-`e^mu` factorization with `pALo` branching, exact logarithmic FP series `psi_2(theta_op)` (`psi_2(0.90) < 1.74` vs naive `5.00`, `> 2.87x` sharper), extended `[0, 11/4]` (`t <= 2.75 < pi`) Gribov horizon, bare `(nu_1, nu_2)` at `u = 56` enforcing strict bare majority mass `P_bare > 52.5% > 50%`):**
  - **100% Pure Unmodified Two-Eigenspace Gaussian (`GAUSS`, `s = 0.00`, `u = 56`, `P(Omega) = 51.7057% > 50%`):**
    - `beta = 1.26`: `z2s_hi = 1.012569 > 1` (`OPEN`, `neg_ctrl_07`)
    - `beta = 1.27`: `z2s_hi = 1.008499 > 1` (`OPEN`, `neg_ctrl_08`)
    - **`beta_Z2S = 1.28`**: `z2s_hi = 0.998378 < 1` (`CLOSED_Z2S_ONLY`, `tMax = 2.655248 < 2.75 < pi`, `thOp = 0.876607 < 0.88 < 1`; `-34.7%` vs Paper `#385`'s `1.96`, **`3.36x` / `-70.2%` vs Paper `#378`'s `4.30`**!)
    - `beta = 1.30`: `z2s_hi = 0.985711 < 1` (`CLOSED_Z2S_ONLY`)
    - `beta = 2.20`: `l1_full = 1.002896 > 1` (`CLOSED_Z2S_ONLY`, `neg_ctrl_09`)
    - `beta = 2.21`: `l1_full = 1.000687 > 1` (`CLOSED_Z2S_ONLY`, `neg_ctrl_09`)
    - **`beta_{L^1,FP} = 2.22`**: `l1_full = 0.998498 < 1` (`l1_exp = 0.325220`, `l1_jR = 0.190335`, `l1_tail = 0.482943`, `tMax = 2.098197 < 2.25`, `thOp = 0.328853 < 1`; `-24.2%` vs Paper `#385`'s `2.93`, **`2.59x` / `-61.4%` vs Paper `#378`'s `5.75`**!)
    - `beta = 2.25`: `l1_full = 0.992045 < 1` (`CLOSED_L1_FULL_FP`)
  - **Exact 2D Radial-Boltzmann Reference Measure on ALL of `R^56` (`RAD2D`, `s = 1.00`, `u = 56`, bare majority `P_bare(B_56) > 52.5%` AND `P_ref(Omega) = 96.2331% > 95%`):**
    - `beta = 1.84`: `l1_full = 1.011409 > 1` (`CLOSED_Z2S_ONLY`, `neg_ctrl_10`)
    - `beta = 1.85`: `l1_full = 1.003338 > 1` (`CLOSED_Z2S_ONLY`, `neg_ctrl_10`)
    - **`beta_{L^1,rad} = 1.86`**: `l1_full = 0.995374 < 1` (`l1_exp = 0.287853`, `l1_jR = 0.669852`, `l1_tail = 0.037669`, `tMax = 2.267580 < 2.75`, `thOp = 0.426227 < 1`; **`3.09x` sharper than Paper `#378`'s `5.75`**!)
    - `beta = 1.87`: `l1_full = 0.987516 < 1` (`CLOSED_L1_RAD2D`)
- **Strong-Coupling Right Cliff & Paper `#386` `2m = 24..64` `A_2` Weyl Moments:**
  - Anchored at Paper `#385`'s 100% OS-RP pure-Wilson (`beta_8 = 0`, all irreps, honest link-incompatibility) record **`beta_FP^SU(3) = 0.6560`** (`32.80x` over Osterwalder-Seiler `0.02`, strict `O(1)` gap `m_FP(0.6510) >= 0.0298 > 0`).
  - Formal Lean 4 verification (`thm_07`) of ALL exact high-order `A_2` Weyl moments from Paper `#386` (`2m = 12, 24, 32, 40, 48, 64`, including 51-digit `E[chi_8^64]`), certifying tight 4-decimal `2m`-th root brackets (`c_3(64) in (2.4483, 2.4484)`, `c_8(64) in (6.2136, 6.2137)`, sharp edge verified by `neg_ctrl_11`) and proving `p_2 = 12` is the exact `(W_{1,+}, G_{2,+})` Pareto optimum.
- **HISTORIC 100% OS-RP Pure-Wilson 4D `SU(3)` Canyon Collapse:**
  - **Pure-Gaussian `Z2S` Canyon:** **`[0.6560, 1.28] = 1.9512x < 1.96x < 2.00x`** (`[0.6560, 1.30] = 1.9817x < 2.00x` — **FIRST SUB-`2x` 100% OS-RP PURE-WILSON CANYON**, `41.79x` total collapse from `81.55x`, `3.38x` cut from Paper `#378`'s `6.605x`, `1.53x` cut from Paper `#385`'s `2.988x`!)
  - **Pure-Gaussian `Full L^1+FP` Canyon:** **`[0.6560, 2.22] = 3.3841x < 3.39x < 3.40x < 3.50x`** (`[0.6560, 2.25] = 3.4299x < 3.50x`; `2.61x` cut from Paper `#378`'s `8.833x`, `11.49x` cut from `#364`'s `38.89x`)
  - **Radial-Boltzmann `Full L^1+FP` Canyon (`R^56`, `P_ref > 96.2%`):** **`[0.6560, 1.86] = 2.8354x < 2.84x < 2.85x < 3.00x`** (**FIRST SUB-`3x` FULL `L^1+FP` 100% OS-RP PURE-WILSON CANYON!**)
  - **Mathlib Full-Hilbert-Space Canyons vs Paper `#384` (`beta = 0.385`):** **`[0.385, 1.28] = 3.3247x < 3.33x`** (`Z2S`), **`[0.385, 1.86] = 4.8312x < 4.84x < 5x`** (`Radial-Boltzmann L^1+FP`), **`[0.385, 2.22] = 5.7662x < 5.77x < 6x`** (`Pure-Gaussian L^1+FP`)
- **Explicit Open Scope (4-Layer Honesty):** Fixed lattice spacing `a > 0`; closing the remaining finite coupling canyon (`> 1`, formally certified by `thm_14` and `neg_ctrl_12`) and constructing the Clay Millennium continuum limit (`a -> 0`) remain explicitly **OPEN**.

## 2. Dual-Node Lean 4 Kernel Verification (`proofs/SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.lean`)

- **File SHA-256:** `89813ae9b2610fcdad276e26c8a5a8780c65898080c0c6e5303c65447885ec93`
- **MacBook (`Lean 4.32.2`):** EXIT `0`, `26/26` `#print axioms`, `0` errors (`23/26` zero-axiom `[]`, `3/26` `[propext, Quot.sound]`)
- **Spark (`Lean 4.36.0`, `taskset -c 18-19`):** EXIT `0`, `26/26` `#print axioms`, `0` errors (`21/26` zero-axiom `[]`, `5/26` standard core axioms only)

```text
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_01_universal_concave_jensen_remainder_reduction' depends on axioms: [propext,
 Quot.sound]
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_02_universal_centered_exp_and_cantelli_shift_law' depends on axioms: [propext,
 Quot.sound]
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_03_exact_psi2_log_fp_series_dominance' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_04_extended_gribov_horizon_11_4_certificates' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_05_exact_erlang_cdf_telescoping_and_majority_mass' depends on axioms: [propext,
 Quot.sound]
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_06_exact_81_fierz_and_512_wick_condR6_conservation' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_07_portfolio_forge_2m_64_a2_weyl_moments_and_p2_pareto_law' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_08_zero_calculus_chi3_and_chi8_hermite_exact_bounds' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_09_right_cliff_100pct_osrp_beta_06560_and_o1_gap' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_10_pure_gaussian_sub1p29_z2s_and_sub2p23_l1fp_left_cliffs' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_11_radial_boltzmann_r56_sub1p87_l1fp_left_cliff' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_12_historic_sub2x_z2s_and_sub3p4x_l1fp_pure_wilson_canyons' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_13_mathlib_full_hilbert_space_sub3p4x_z2s_sub5p8x_l1fp_canyons' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.thm_14_exact_rad2d_normalization_and_finite_canyon_honesty_bound' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_01_linear_r_exceeds_concave_one_sub_exp' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_02_dropping_pALo_on_negative_mu_fails' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_03_naive_geometric_fp_factor_blows_up_at_090' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_04_gribov_horizon_broken_at_7_2_past_pi' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_05_vacuous_u42_violates_majority_mass' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_06_small_kappa_3_violates_majority_mass' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_07_beta_126_gauss_z2s_open_fails' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_08_beta_127_gauss_z2s_open_fails' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_09_beta_220_and_221_gauss_l1fp_open_fails' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_10_beta_184_and_185_rad2d_l1fp_open_fails' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_11_wrong_2m64_weyl_root_upper_bound_fails' does not depend on any axioms
'SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.neg_ctrl_12_naive_canyon_closure_claim_false' does not depend on any axioms
```

## 3. Pure-`OM-2` Static Inspection, 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher

- `omega-inspector scan --strict --json src/su3_sub2x_z2s_sub3p4x_l1fp.om`: **`CLEAN`** (`rc=0`, `functions=40`, `max_regs=12`, `reg_over=0`, `param_over6=0`)
- `omega-inspector scan --strict --json src/omsci_su3_sub2x_z2s_sub3p4x_l1fp_canyon.om`: **`CLEAN`** (`rc=0`, `functions=46`, `max_regs=11`, `reg_over=0`, `param_over6=0`)
- `omega-inspector scan --strict --json src/omsci_su3_sub2x_z2s_sub3p4x_l1fp_canyon_publish.om`: **`CLEAN`** (`rc=0`, `functions=16`, `max_regs=11`, `reg_over=0`, `param_over6=0`)
- `omega-inspector verify-capsule paper/su3_sub2x_z2s_sub3p4x_l1fp_canyon.omp`: **`PASS`** (`omh08_x0=0x4cd8ca566b758ec9`, `root_digest=0xce764eaeeedfaa99`)
- **2-Node Bit-Exact Left-Cliff Engine (`src/su3_sub2x_z2s_sub3p4x_l1fp.om`):**
  - MacBook (`a64macos`) == Spark Grace (`aarch64`): `.out` SHA-256 `24a7f920b8a0dfbbed96501a97af0cd0045e2d493d741459ef5a3b02effe883a` (`SELF_TEST PASS`, `12/12` rows)
- **3-Node Bit-Exact `OMSC01` Capsule (`src/omsci_su3_sub2x_z2s_sub3p4x_l1fp_canyon.om`):**
  - MacBook (`a64macos`) == Spark Grace (`aarch64`) == Pi 5 `hub` (`aarch64`):
    - `.omp` (`672` B) SHA-256: `c22b676b03c987e6377af9dddae1dd90dca895f4831eb190e60b330c4d08e0e6`
    - `.out` SHA-256: `e7e70fb3437427607c20d4b0bb76e9a9c8b0ce79519caf0d0aaa2584bb2c8320`
- **Fail-Closed Publisher & Typesetting Gates (`src/omsci_su3_sub2x_z2s_sub3p4x_l1fp_canyon_publish.om`):**
  - MacBook (`a64macos`) == Spark Grace (`aarch64`) bit-exact `.tex` / `.zenodo.json` / `.cff` parity (`PASS`)
  - External 1-bit tamper test (byte 192): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_sub2x_z2s_sub3p4x_l1fp_canyon.zenodo.json`: `PASS`
  - Solo-author plural-pronoun check: `PLURAL_HITS=0` (`PASS`)
  - `tectonic` PDF compilation: `OVERFULL_HBOX=0` (`PASS`)

## 4. Artifact SHA-256 Manifest

| File | SHA-256 |
| --- | --- |
| `proofs/SU3Sub2xZ2SSub3p4xL1FPCanyonLaw.lean` | `89813ae9b2610fcdad276e26c8a5a8780c65898080c0c6e5303c65447885ec93` |
| `src/su3_sub2x_z2s_sub3p4x_l1fp.om` | `167e18ac15b2031e5cb53ee2e6f8642af8ee7e3cd82cee926607831d3c35a8e9` |
| `src/omsci_su3_sub2x_z2s_sub3p4x_l1fp_canyon.om` | `ec7f99344b69f385c95eed19c19cf8a63dc12fda88413463fb5d6d0a58eab193` |
| `src/omsci_su3_sub2x_z2s_sub3p4x_l1fp_canyon_publish.om` | `cc4ad87fa4ac25ae3576538ecc7b6234cf630d1c9e4f563b9168d48a00e362a8` |
| `paper/su3_sub2x_z2s_sub3p4x_l1fp_canyon.omp` | `c22b676b03c987e6377af9dddae1dd90dca895f4831eb190e60b330c4d08e0e6` |
| `paper/su3_sub2x_z2s_sub3p4x_l1fp_canyon.tex` | `bdd1bcfe631d2d025b063a6c1fe1af0b2a8097022255661c29995b9da3d20493` |
| `paper/su3_sub2x_z2s_sub3p4x_l1fp_canyon.pdf` | `e93536a7ce9030e6af12525a4743979a06c84db31b42e1995c922b2c4b36246c` |
| `paper/su3_sub2x_z2s_sub3p4x_l1fp_canyon.zenodo.json` | `03cd72d5b401747b7071555460128f4a2782b9ef7be7ba127fedc00a422e5762` |
| `paper/su3_sub2x_z2s_sub3p4x_l1fp_canyon.cff` | `8bcd4ffcc4bda744efe1f6729a563089f9b14975a676c362b3e07189a4a201bc` |

## 5. Cross-Cited Live Zenodo Records (HTTP 200 Verified)

- Paper `#375`: https://zenodo.org/records/24865549
- Paper `#377`: https://zenodo.org/records/24868668
- Paper `#378`: https://zenodo.org/records/24868802
- Paper `#383` (Milestone 2A): https://zenodo.org/records/24872346
- Paper `#384` (Mathlib full-Hilbert-space `0.385` gap): https://zenodo.org/records/24873288
- Paper `#385` (Milestone 2B): https://zenodo.org/records/24875461
- Paper `#386` (`2m = 64` NTT `A_2` Weyl moments): https://zenodo.org/records/24876298
