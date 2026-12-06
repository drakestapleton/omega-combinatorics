# Audit Receipt: Sub-3x Z2S (`2.988x`) and Sub-4.5x Full `L^1+FP` (`4.467x`) 100% OS-RP Pure-Wilson 4D `SU(3)` Yang-Mills Canyons (Track 2 Milestone 2B)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, sole human author, first-person singular verified `PLURAL_HITS=0`)
- **Compute Scope:** `CPU_ONLY` (Apple Silicon MacBook `a64macos`, NVIDIA DGX Spark Grace `aarch64`, Raspberry Pi 5 `hub` `aarch64`; zero GPU workload claimed)
- **Purity:** 100% Pure Seeded `OM-2` + Standalone Zero-Mathlib Lean 4 (zero C, zero `gcc`, zero Python, zero Wolfram)
- **Lean 4 Hygiene:** `24/24` `#print axioms` (`12` positive + `12` `neg_ctrl_*`), `0 sorry`, `0 native_decide`, standard core axioms only (`[]`, `[propext]`, `[propext, Quot.sound]`), verified identically on **MacBook Lean `4.32.2`** AND **Spark Lean `4.36.0`**
- **broken_model_controls:** `12/12 PASS` (Lean 4 `neg_ctrl_01..12`) + `6/6 PASS` (internal `OMSC01` capsule controls `rc=61..66`) + `1/1 PASS` (external 1-bit tamper `rc=61`, `0` bytes emitted)
- **negative_controls:** `12`

## 1. Key Mathematical Results (Fixed Lattice Spacing `a > 0`)

- **Weak-Coupling Left Cliffs (100% Hostile-Referee-Proof 56D Star Cell, `src/su3_sub3x_z2s_sub4p5x_l1fp.om`, exact 512-triple Gell-Mann Wick `R_6`, exact logarithmic Haar `-ln(p^2)`, universal exponential remainder reduction without `e^{D_0}` factor, `C_0` counterterm, straddling-box safe Cantelli truncation, extended `[0, 9/4]` Gribov horizon, strict majority mass `P(Omega) > 50%`):**
  - `beta = 1.94`: `z2s_hi = 1.007030 > 1` (`OPEN`, `neg_ctrl_06`)
  - `beta = 1.95`: `z2s_hi = 1.001485 > 1` (`OPEN`, `neg_ctrl_07`)
  - **`beta_Z2S = 1.96`**: `z2s_hi = 0.996037 < 1` (`CLOSED_Z2S_ONLY`, `P(Omega) = 0.514633 > 50%`, `tMax = 2.225046 < 2.25 < pi`, `thOp = 0.398708 < 1`; `-54.4%` / `2.19x` sharper than Paper `#378`'s `4.30`!)
  - `beta = 2.00`: `z2s_hi = 0.975156 < 1` (`CLOSED_Z2S_ONLY`)
  - `beta = 2.90`: `l1_full = 1.005488 > 1` (`CLOSED_Z2S_ONLY`, `neg_ctrl_08`)
  - **`beta_{L^1,FP} = 2.93`**: `l1_full = 0.999350 < 1` (`l1_exp = 0.344423`, `l1_r6 = 0.100678`, `l1_h4 = 0.016409`, `l1_fp4 = 0.042777`, `l1_tail = 0.495062`, `P(Omega) = 0.504938 > 50%`, `tMax = 1.859106 < 2.25`, `thOp = 0.231942 < 1`; `-49.0%` / `1.96x` sharper than Paper `#378`'s `5.75`!)
  - **`beta = 2.95`**: `l1_full = 0.995372 < 1` (`CLOSED_L1_FULL_FP`, comfortable margin!)
  - `beta = 3.00`: `l1_full = 0.985607 < 1` (`CLOSED_L1_FULL_FP`)
- **Strong-Coupling Right Cliff (100% OS-RP Pure-Wilson `beta_8 = 0`, all irreps, honest link-incompatibility, zero-calculus global Degree-3 Hermite on `chi_8` moments `c_8[2,4,6] = [1, 8, 145]` + Parseval residual -> `W_{1,0} <= 7.512 u_8`, `-11.1%` vs Paper `#377`'s `8.45 u_8`):**
  - `beta = 0.6550`: **KP + FP PASS** (`tot < 0.0485 < ln(1.050) < 0.0500`)
  - **`beta_FP^SU(3) = 0.6560`**: **FP > KP RECORD PASS** (`alpha = 1.050`, `tot < 0.0500`, KP refuted by `neg_ctrl_09`, `0.6570` refuted by `neg_ctrl_10`; `+0.77%` over Paper `#377`'s `0.6510`, `+7.36%` over Paper `#374`, `+39.43%` over Paper `#364`, `32.80x` over Osterwalder-Seiler `0.02`)
  - **`beta = 0.6510`** (Paper `#377`'s old ceiling): strict uniform-in-volume `O(1)` mass-gap floor `e^gamma = 1.0075`, **`m_FP^SU(3)(0.6510) >= 0.0298 > 0`**!
- **Historic 100% OS-RP Pure-Wilson 4D `SU(3)` Canyon Collapse:**
  - **`Z2S` Canyon:** **`[0.6560, 1.96] = 2.9878x < 2.99x < 3.00x`** (`2.21x` cut from Paper `#378`'s `6.605x`, `27.29x` total collapse from `81.55x`)
  - **`Full L^1+FP` Canyon:** **`[0.6560, 2.93] = 4.4665x < 4.47x < 4.50x < 5.00x`** (`[0.6560, 2.95] = 4.4970x < 4.50x`; `1.98x` cut from Paper `#378`'s `8.833x`)
  - **Mathlib Full-Hilbert-Space Canyon vs Paper `#384` (`beta = 0.385`):** **`[0.385, 1.96] = 5.0909x < 5.10x < 6.00x`** (`Z2S`) and **`[0.385, 2.93] = 7.6104x < 7.62x < 8.00x`** (`Full L^1+FP`, `[0.385, 2.95] = 7.6623x < 8.00x`)
- **Explicit Open Scope:** Fixed lattice spacing `a > 0`; the remaining finite coupling canyon (`> 1`) and the Clay Millennium continuum limit (`a -> 0`) remain explicitly **OPEN**.

## 2. Dual-Node Lean 4 Kernel Verification (`proofs/SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.lean`)

- **File SHA-256:** `c9420ecc1ff5a4a14b79baf9bdf2d38a44a56cdc0556815dfd29b411760614f6`
- **MacBook (`Lean 4.32.2`):** EXIT `0`, `24/24` `#print axioms`, `0` errors
- **Spark (`Lean 4.36.0`, `taskset -c 18-19`):** EXIT `0`, `24/24` `#print axioms`, `0` errors

```text
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.su3_gell_mann_512_wick6_exact' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.cantelli_truncation_and_universal_exp_remainder_bounds' depends on axioms: [propext,
 Quot.sound]
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.continuous_haar_fp_gribov_certificates_on_0_to_9_4' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.cantelli_majority_mass_chi2_56_strict_gt_half' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.su3_chi8_hermite_and_parseval_neutral_w10_751' depends on axioms: [propext]
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.su3_rp_safe_kp_and_fp_beta_06550' depends on axioms: [propext]
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.su3_rp_safe_fp_record_beta_06560' depends on axioms: [propext]
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.su3_strict_o1_mass_gap_at_paper377_ceiling_06510' depends on axioms: [propext]
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.weak_coupling_sub2_z2s_and_sub3_l1fp_cliff_records' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.historic_sub3x_z2s_and_sub4p5x_l1fp_pure_wilson_canyon_collapse' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.mathlib_full_hilbert_space_sub5p1x_z2s_sub7p7x_l1fp_canyon' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.joint_2493_peeling_and_27_kraft_two_species_consistency' depends on axioms: [propext,
 Quot.sound]
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_01_wrong_wick6_trace_fails' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_02_naive_linear_haar_underestimates_neg_log' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_03_gribov_horizon_violated_past_pi' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_04_vacuous_u42_violates_majority_mass' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_05_small_kappa_3_violates_majority_mass' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_06_beta_194_z2s_open_fails' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_07_beta_195_z2s_open_fails' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_08_beta_290_l1fp_open_fails' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_09_beta_06560_exceeds_kp_ceiling' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_10_beta_06570_exceeds_fp_ceiling' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_11_overtight_chi8_hermite_680_fails' does not depend on any axioms
'SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.neg_ctrl_12_overclaimed_canyon_ratios_and_open_gap' does not depend on any axioms
```

## 3. Pure-`OM-2` Static Inspection, 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher

- `omega-inspector scan --strict --json src/su3_sub3x_z2s_sub4p5x_l1fp.om`: **`CLEAN`** (`rc=0`, `functions=43`, `reg_over=0`, `param_over6=0`)
- `omega-inspector scan --strict --json src/omsci_su3_sub3x_z2s_sub4p5x_l1fp_canyon.om`: **`CLEAN`** (`rc=0`, `functions=46`, `reg_over=0`, `param_over6=0`)
- `omega-inspector scan --strict --json src/omsci_su3_sub3x_z2s_sub4p5x_l1fp_canyon_publish.om`: **`CLEAN`** (`rc=0`, `functions=16`, `reg_over=0`, `param_over6=0`)
- `omega-inspector verify-capsule paper/su3_sub3x_z2s_sub4p5x_l1fp_canyon.omp`: **`PASS`** (`omh08_x0=0x8f117a024e8fade2`, `root_digest=0xf0961a1384c27b73`)
- **2-Node Bit-Exact Left-Cliff Engine (`src/su3_sub3x_z2s_sub4p5x_l1fp.om`):**
  - MacBook (`a64macos`) == Spark Grace (`aarch64`): `.out` SHA-256 `38e18ede9e036555553de6ec59955f5b8a8e95e9ff40d23d32e485405a7a4c32` (`SELF_TEST PASS`, `9/9`)
- **3-Node Bit-Exact `OMSC01` Capsule (`src/omsci_su3_sub3x_z2s_sub4p5x_l1fp_canyon.om`):**
  - MacBook (`a64macos`) == Spark Grace (`aarch64`) == Pi 5 `hub` (`aarch64`):
    - `.omp` (`672` B) SHA-256: `545da52a3f1015bbe05cd18cb716e54d368eecb1782dbd7f14d68af56dd2fba1`
    - `.out` SHA-256: `8be727f30a98e1be8f43bd23649ec1f12ede21196882ce6303459cdcbbd8f8bd`
- **Fail-Closed Publisher & Typesetting Gates (`src/omsci_su3_sub3x_z2s_sub4p5x_l1fp_canyon_publish.om`):**
  - External 1-bit tamper test: `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_sub3x_z2s_sub4p5x_l1fp_canyon.zenodo.json`: `PASS`
  - Solo-author plural-pronoun check: `PLURAL_HITS=0` (`PASS`)
  - `tectonic` PDF compilation: `OVERFULL_HBOX=0` (`PASS`)

## 4. Artifact SHA-256 Manifest

| File | SHA-256 |
| --- | --- |
| `proofs/SU3Sub3xZ2SSub4p5xL1FPCanyonLaw.lean` | `c9420ecc1ff5a4a14b79baf9bdf2d38a44a56cdc0556815dfd29b411760614f6` |
| `src/su3_sub3x_z2s_sub4p5x_l1fp.om` | `5c91f79bfccf9bfff30929a15f60038030afaf7c2f67ff93a4172282b25e51f8` |
| `src/omsci_su3_sub3x_z2s_sub4p5x_l1fp_canyon.om` | `c4c6224b41ebf459703f33cf375d8a7389968bb6a2894c2b00b4180f74a60142` |
| `src/omsci_su3_sub3x_z2s_sub4p5x_l1fp_canyon_publish.om` | `aa68e5985efb8d2097735bca7c2bac22ef8500ec24e26a452e4793939afc8f7d` |
| `paper/su3_sub3x_z2s_sub4p5x_l1fp_canyon.omp` | `545da52a3f1015bbe05cd18cb716e54d368eecb1782dbd7f14d68af56dd2fba1` |
| `paper/su3_sub3x_z2s_sub4p5x_l1fp_canyon.tex` | `9db7b2e14ccb8eaf20f125dbc4f292709f41703bceac2da2b577a0d7f3fee1c8` |
| `paper/su3_sub3x_z2s_sub4p5x_l1fp_canyon.pdf` | `864cb17e59ede33371a40678cb771304bbef0a14504ddf88b6767e06be68e244` |
| `paper/su3_sub3x_z2s_sub4p5x_l1fp_canyon.zenodo.json` | `2113c2ec7cf93fd52d99e524792db7b4e392346d3b52fd67a49d91560101a6e0` |
| `paper/su3_sub3x_z2s_sub4p5x_l1fp_canyon.cff` | `05960a8bc101adc2289726b752a0579529be439e9010432dc9031b54b5e73f6c` |

## 5. Cross-Cited Live Zenodo Records (HTTP 200 Verified)

- Paper `#375`: https://zenodo.org/records/24865549
- Paper `#377`: https://zenodo.org/records/24868668
- Paper `#378`: https://zenodo.org/records/24868802
- Paper `#383` (Milestone 2A): https://zenodo.org/records/24872346
- Paper `#384` (Mathlib full-Hilbert-space `0.385` gap): https://zenodo.org/records/24873288
