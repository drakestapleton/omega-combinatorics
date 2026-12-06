# Omega Inspector Static, Dual-Node Lean 4 & 3-Node Capsule Receipts — `su3_fisher_zeros_analyticity_canyon`

Compute Scope: `CPU_ONLY` (pure seeded `OM-2` 4D $SU(3)$ complex-$\beta$ Fisher-zero / Ferrenberg–Swendsen cumulant engine & exact Padé/conformal continuation engine on DGX Spark Grace CPU + zero-float `OMSC01` capsule witness + standalone zero-Mathlib Lean 4; zero GPU/VFIO execution in this paper).

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN` on all 4 `.om` files)
- `src/su3_fisher_zeros.om` (SHA-256 `2e8b8c5607822a3e5db6f7f278c828ed8d91031f797f429bdf4e03dc2e464462`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":130,"edges":246,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":1,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/su3_pade_conformal_canyon.om` (SHA-256 `fdedbd15341225a653154c16e812c84e9c21f5c7fcee197e4b96d96325538868`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":62,"edges":109,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_fisher_zeros.om` (SHA-256 `52c0e2306b0a928a22cefd6ae5dea25a41723d3b611cab4d75204371b1aaa779`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":35,"edges":58,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_fisher_zeros_publish.om` (SHA-256 `3669cb2c498f2c338363054467e726e2fa5496dd3a99e0ecd699bb5e6df93402`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":18,"edges":31,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`

## 2. 3-Node Bit-Exact Execution & 672-Byte `OMSC01` Capsule Audit
- Exact Padé & Fisher-Cut Conformal Engine (`src/su3_pade_conformal_canyon.om`) — 3-Node Bit-Exact SHA-256 across Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`):
  - Full stdout (`SELF_TEST PASS`, complex poles, canyon table, `7/7` Paper `#388` SOS PASS): `e5a4a3d7cd4fd229b1b702a9366a4d787412c893066763a04eacb1d3eae8d51d`
- Zero-Float 672-Byte `OMSC01` Capsule (`paper/su3_fisher_zeros_analyticity_canyon.omp`) — 3-Node Bit-Exact SHA-256 across MacBook (`a64macos`), Spark Grace (`aarch64`), and Pi 5 `hub` (`aarch64`):
  - Capsule `.omp` (672 B): `ed7a81716335978459edd18798270c32389dcd10d6990d8740639c62f1496a86`
  - Witness `.out`: `5753fa159ca96af0f6f783dfac36858ef1de38a844dc62d2eb72dbec9e6bb5a7`
- Verbatim `omega-inspector verify-capsule --json`:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xb2909ab935e4df39","root_digest":"0x94d42937ee962558"}`
- Internal capsule negative controls (`src/omsci_su3_fisher_zeros.om`): `6/6 PASS` (`rc=61..66`).
- External 1-bit payload tamper control (`src/omsci_su3_fisher_zeros_publish.om`): `rc=61`, `0` bytes emitted.
- Publisher 2-node bit-exact parity (`MacBook == Spark`):
  - `paper/su3_fisher_zeros_analyticity_canyon.tex`: `81b2fd58ea574e7619613024e427fe9a7676df1ec73b465e6aa57351a3a028ff`
  - `paper/su3_fisher_zeros_analyticity_canyon.zenodo.json`: `376aaf4d0e18aad66d1e195a1d96944cc84e2259d0ebd04fe8a305c6bbc37b42` (`jq empty` valid)
  - `paper/su3_fisher_zeros_analyticity_canyon.cff`: `aee4b16f17a74fb8e4c90ac54fcf61160f2ddb197746791ef7eaa7ff47322063`
  - `paper/su3_fisher_zeros_analyticity_canyon.pdf`: `911a4c105b8f216d307c030fdc66b1f829ae518da514690076627e8eddcdc680`
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `TECTONIC_RC=0`, `OVERFULL_HBOX=0`.

## 3. Live DGX Spark Finite-Volume Scaling: Pure Wilson ($\beta_A = 0$) vs 1st-Order Positive Control ($\beta_A = 3.5$)
| Regime | $L$ | $N_p = 6L^4$ | $\beta_{\text{peak}}$ | $C_V^{\max}$ | $B_4^{\min}$ | $(2/3 - B_4)\times 10^6$ | $\beta_R(L)$ | $\beta_I(L)$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1st-Order ($\beta_A = 3.5$) | 3 | 486 | 2.7220 | 12.016 | 0.533332 | 133,335 | 2.722114 | 0.020908 |
| 1st-Order ($\beta_A = 3.5$) | 4 | 1,536 | 2.7513 | 31.997 | 0.561848 | 104,819 | 2.751391 | 0.007217 |
| 1st-Order ($\beta_A = 3.5$) | 5 | 3,750 | 2.7660 | 66.229 | 0.582635 | 84,032 | 2.765963 | 0.003234 |
| Pure Wilson ($\beta_A = 0$) | 3 | 486 | 5.3713 | 0.4424 | 0.661520 | 5,147 | 5.336841 | 0.360941 |
| Pure Wilson ($\beta_A = 0$) | 4 | 1,536 | 5.5398 | 0.4309 | 0.665254 | 1,413 | 5.542840 | 0.091916 |
| Pure Wilson ($\beta_A = 0$) | 5 | 3,750 | 5.6180 | 0.3267 | 0.666253 | 414 | 5.654016 | 0.094666 |
| Pure Wilson ($\beta_A = 0$) | 6 | 7,776 | 5.5025 | 0.2891 | 0.666466 | 201 | 5.530753 | 0.078032 |
| Pure Wilson ($\beta_A = 0$) | 8 | 24,576 | 5.5333 | 0.3036 | 0.666602 | 65 | 5.531825 | 0.029532 |
| Pure Wilson ($\beta_A = 0$) | 10 | 60,000 | 5.5400 | 0.2567 | 0.666645 | 22 | — | (sign wall) |
| Pure Wilson ($\beta_A = 0$) | 12 | 124,416 | 5.5400 | 0.3341 | 0.666653 | 14 | — | (sign wall) |

Cross-cited program Zenodo DOIs (all verified HTTP `200`):
- [Paper #388](https://doi.org/10.5281/zenodo.24879616)
- [Paper #381](https://doi.org/10.5281/zenodo.24869639)
- [Paper #376](https://doi.org/10.5281/zenodo.24865692)
- [Paper #353](https://doi.org/10.5281/zenodo.24853272)
- [Paper #352](https://doi.org/10.5281/zenodo.24853198)
- [Paper #349](https://doi.org/10.5281/zenodo.24852366)

## 4. Dual-Node Standalone Zero-Mathlib Lean 4.36.0 / 4.32.2 Formal Proof Metadata
Verified with byte-identical `#print axioms` output, `rc=0`, `0 sorry`, `0 native_decide`, and ZERO `Classical.choice` (`[]`, `[propext]`, `[propext, Quot.sound]` only!) on BOTH DGX Spark Lean `4.36.0` and Apple Silicon MacBook Lean `4.32.2` across all `26/26` `#print axioms` theorems (`14` positive + `12` `neg_ctrl_*`).

Honest Scope Boundary: This study establishes fixed-coupling ($a > 0$), finite-volume ($L \le 12$) analytic crossover scaling, complex-plane Fisher-zero boundedness vs. first-order pinching, and pole-free conformal analytic continuation of strong-coupling series; proving a strictly positive continuum mass gap in the Clay Millennium limit ($a \to 0$) remains OPEN (`neg_ctrl_12_finite_L_analyticity_does_not_imply_continuum_gap`).

```yaml
audit_metadata:
  compute_scope: CPU_ONLY
  lean_file: proofs/SU3FisherZeroAnalyticityLaw.lean
  lean_sha256: 20a0d40dc2d0a1cb646f2bc825c525e0244a3eff2e6c9a9cd807e44b94ab79ca
  lean_versions_verified: ["Spark 4.36.0 (rc=0)", "MacBook 4.32.2 (rc=0)"]
  theorem_count: 26
  positive_theorem_count: 14
  negative_control_count: 12
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Quot.sound]
  negative_control: refuted (12/12 Lean 4 broken-model controls + 4/4 Fisher self-tests + live L=8 coarse-gap 4.9sigma artifact control + live 3-volume beta_A=3.5 1st-order pinch positive control + 6/6 OMSC01 capsule guards rc=61..66 + external 1-bit publisher tamper rc=61 0 B)
  broken_model_controls:
    - { name: "neg_ctrl_01_real_axis_pinch_hits_conformal_wall", refuted: true }
    - { name: "neg_ctrl_02_first_order_two_peak_binder_strictly_below_two_thirds", refuted: true }
    - { name: "neg_ctrl_03_outside_cosine_strip_fails_positivity", refuted: true }
    - { name: "neg_ctrl_04_positive_discriminant_pade_has_real_pole", refuted: true }
    - { name: "neg_ctrl_05_sc6_plaquette_misses_mc_past_crossover", refuted: true }
    - { name: "neg_ctrl_06_raw_sc_string_tension_diverges_beyond_pole_radius", refuted: true }
    - { name: "neg_ctrl_07_unfactored_pade_spurious_pole_blowup", refuted: true }
    - { name: "neg_ctrl_08_unfactored_m2_pade_goes_negative", refuted: true }
    - { name: "neg_ctrl_09_first_order_L4_cv_explosion_separation", refuted: true }
    - { name: "neg_ctrl_10_positive_k4_contradicts_isolated_fisher_pair", refuted: true }
    - { name: "neg_ctrl_11_empty_ensemble_gives_zero_cos_lb", refuted: true }
    - { name: "neg_ctrl_12_finite_L_analyticity_does_not_imply_continuum_gap", refuted: true }
```
