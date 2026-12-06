# Omega Inspector Static, Dual-Node Lean 4 & 3-Node Capsule Receipts — `su3_mm_osrp_gap_m3`

Compute Scope: `CPU_ONLY` (pure seeded `OM-2` SDP/SOS solver & zero-float `OMSC01` capsule witness + standalone zero-Mathlib Lean 4; zero GPU/VFIO execution in this paper).

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN` & `spill_regs=0` on all 3 `.om` files)
- `src/su3_mm_osrp_gap_m3.om` (SHA-256 `3c4cf29a42a48482b92be050194495e9f7507845a15f3841029a350fddb43749`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":145,"edges":271,"max_regs":14,"reg_warn":7,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_mm_osrp_gap_m3.om` (SHA-256 `e8c61eba665893a74f407d651789e96fdc1f76c5aa6c3e2135659ec129f394c4`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":82,"edges":134,"max_regs":13,"reg_warn":3,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_mm_osrp_gap_m3_publish.om` (SHA-256 `642040a633c1c308767a8f93c194ba7c154135c75645a29d213a0cd8965966e8`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":18,"edges":30,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`

## 2. 3-Node Bit-Exact Execution & 672-Byte `OMSC01` Capsule Audit
- Full Pure-`OM-2` Zero-Diagonal-RP Casimir–Laplacian + Finite-Depth-3 $\mathbb{Z}^4$ SDP & Exact Integer Cholesky SOS Extractor (`src/su3_mm_osrp_gap_m3.om`) — 3-Node Bit-Exact SHA-256 across Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`):
  - Summary stdout (`M3_BOOTSTRAP_SELF_TEST status=PASS z4_geom=4/4 gap_past_m2=3/3(1.10,1.15,1.18) gap_past_poly=7/7 total_gap=8/8 certs=76/76 mc_violations=0 cutoff_open=1.20`):
    `1771abdc8cdb22cabb4d96d251c1a9342391154302fc0c3829c8dc98fa7bfbd7`
  - All 76 extracted exact integer Cholesky dual SOS certificates (`1,656` PSD blocks, `SM_INT=72000`, `QL_INT=50000`, `DEN_INT=1.8e14`, `76/76` independent arbitrary-precision integer replay `0` mismatches):
    `ffcaf9d5162bf2eefde2858d7cdeb8b5f545031cabe3e965bad4f6e3f6df3e6f`
- Zero-Float 672-Byte `OMSC01` Capsule (`paper/su3_mm_osrp_gap_m3.omp`) — 3-Node Bit-Exact SHA-256 across MacBook (`a64macos`), Spark Grace (`aarch64`), and Pi 5 `hub` (`aarch64`):
  - Capsule `.omp` (672 B): `9ad8f294d0f67e5255b5aa9584b441e7db401b7efd760e0c6f164c05d85ca95d`
  - Witness `.out`: `8baaeda3f9b76038b322f250811fac84a70fc50860f3963866a439cededd4738`
- Verbatim `omega-inspector verify-capsule --json`:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xd0e830e812df4311","root_digest":"0x4fd40c9402f23e4a"}`
- Internal capsule negative controls (`src/omsci_su3_mm_osrp_gap_m3.om`): `6/6 PASS` (`rc=61..66`) + `3/3` live SOS tamper rejections (`certLo_100` `lam[0]`, `certR1s0_118` `Lhat[0]`, false MC lower bound).
- External 1-bit tamper controls (`src/omsci_su3_mm_osrp_gap_m3_publish.om`): payload byte `192` -> `rc=61`, `0` bytes emitted; stage-index byte `160` -> `rc=62`, `0` bytes emitted.
- Publisher 2-node bit-exact parity (`MacBook == Spark`):
  - `paper/su3_mm_osrp_gap_m3.tex`: `710bf455c762a2608cb971566a93915f75614cb14ee4b55f0d55dd10ddaecdfb`
  - `paper/su3_mm_osrp_gap_m3.zenodo.json`: `0b2b79ba8daea475daa8c0980f66f5f06ace39732982382acd837f1efc87eee1` (`jq empty` valid)
  - `paper/su3_mm_osrp_gap_m3.cff`: `202dbf911a947ef5c2a05b50be911b33cdfbbf66cc72ba1d488ae48fe74cc63c`
  - `paper/su3_mm_osrp_gap_m3.pdf`: `e80bbb573662e3d0c7eb10e923fa996298e8be13be1798fd706bf4da178ee539`
- Solo-author voice gate: `PLURAL_HITS=0` (`PLURAL_TEX=0`, `PLURAL_ZEN=0`); `tectonic` layout gate: `TECTONIC_RC=0`, `OVERFULL_HBOX=0`.

## 3. Zero-Diagonal-RP Periodic Even Torus $(2M)^4$ ($2M \ge 8$) & $L=\infty$ Bounds (`0` MC Violations)
| $\beta$ | Lean 4 $P_{3,\mathrm{lo}}$ | Live Spark MC $P_3$ | Lean 4 $P_{3,\mathrm{hi}}$ | $W_{2\times 1,\mathrm{hi}}$ | $\chi_{8,\mathrm{lo}}$ | $\chi_{8,\mathrm{hi}}$ | Lean 4 $\rho_1$ ($t=1$) | Lean 4 $\rho_2$ ($t=2$) | $a m_{\mathrm{eff},1}$ Floor | Status (Both $(2M)^4$ & $L=\infty$) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0.50 | 0.028810 | 0.029010 | 0.029429 | 0.011036 | -0.011647 | 0.025715 | 0.023 | 0.019 | > 3.772261 | GAP PASS (`7.0x` tighter vs. #390, MC PASS) |
| 0.70 | 0.041017 | — | 0.043726 | 0.022956 | -0.041729 | 0.073891 | 0.067 | 0.057 | > 2.703063 | GAP PASS (`+6.7%` past #387) |
| 0.80 | 0.047202 | — | 0.052733 | 0.031640 | -0.067196 | 0.115984 | 0.108 | 0.095 | > 2.225624 | GAP PASS (`+22.0%` past #387) |
| 0.90 | 0.053478 | — | 0.064482 | 0.043526 | -0.100490 | 0.177200 | 0.173 | 0.155 | > 1.754464 | GAP PASS (`+37.2%` past #387) |
| 1.00 | 0.059856 | 0.060278 | 0.081322 | 0.060991 | -0.139896 | 0.268029 | 0.288 | 0.262 | > 1.244795 | GAP PASS (`1,244x` higher floor vs. #390, MC PASS) |
| 1.10 | 0.066318 | — | 0.109594 | 0.090415 | -0.176464 | 0.409913 | 0.519 | 0.478 | > 0.655851 | GAP PASS (SHATTERS #390 `ADV_110`!) |
| 1.15 | 0.069547 | — | 0.132713 | 0.114465 | -0.182280 | 0.516100 | 0.756 | 0.706 | > 0.279714 | GAP PASS (`+75.3%` past #387) |
| 1.18 | 0.071503 | — | 0.152238 | 0.134730 | -0.181464 | 0.599786 | 0.972 | 0.917 | > 0.028399 | GAP PASS (`+79.9%` past #387) |
| 1.20 | 0.072809 | — | 0.168311 | 0.151480 | -0.180824 | 0.667139 | 1.157 (ub) | 1.098 (ub) | — | UNDECIDED (`OPEN_120`, `neg_ctrl_01`) |
| 1.50 | 0.092759 | 0.094200 | 0.586076 | 0.586076 | -0.162736 | 2.466863 | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692)) |
| 2.00 | 0.126945 | 0.128832 | 0.681130 | 0.681130 | -0.101693 | 3.388175 | — | — | — | Canyon MC PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 2.80 | 0.183110 | 0.189181 | 0.769241 | 0.769241 | 0.063852 | 4.420195 | — | — | — | Canyon MC PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 4.00 | 0.263044 | 0.298100 | 0.837585 | 0.837585 | 0.438158 | 5.345203 | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692)) |
| 5.70 | 0.347095 | 0.549200 | 0.886806 | 0.886806 | 1.117741 | 6.064556 | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692)) |
| 6.00 | 0.357786 | 0.593700 | 0.892965 | 0.892965 | 1.244250 | 6.153240 | — | — | — | Torus $\beta=6.0$ ceiling ($\mathbb{E}[1-P_3]\ge 0.107035$, MC PASS) |

Cross-cited program Zenodo DOIs (all verified HTTP `200`):
- [Paper #390](https://doi.org/10.5281/zenodo.24882700) (direct predecessor, `continues`)
- [Paper #388](https://doi.org/10.5281/zenodo.24879616) (Milestone 1 infinite-volume bootstrap)
- [Paper #387](https://doi.org/10.5281/zenodo.24876950) ($\beta = 0.6560$ strong-coupling polymer ceiling)
- [Paper #392](https://doi.org/10.5281/zenodo.24882894) ($\beta = 0.451$ Mathlib full-Hilbert spectral gap)
- [Paper #395](https://doi.org/10.5281/zenodo.24883683) (4D $SU(3)$ 't Hooft vortex string-tension bootstrap)
- [Paper #376](https://doi.org/10.5281/zenodo.24865692) (Live 4D Spark MC cross-checks)
- [Paper #352](https://doi.org/10.5281/zenodo.24853198) (Live 4D Spark MC cross-checks)

## 4. Dual-Node Standalone Zero-Mathlib Lean 4.36.0 / 4.32.2 Formal Proof Metadata
Verified with `rc=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, and strictly standard core axioms (`[]`, `[propext]`, `[propext, Quot.sound]`, `[propext, Classical.choice, Quot.sound]`) on BOTH DGX Spark Lean `4.36.0` (`SPARK_LEAN_RC=0`) and Apple Silicon MacBook Lean `4.32.2` (`MAC_LEAN_RC=0`) across all `45/45` `#print axioms` theorems (`31` positive `thm_01..31` + `14` `neg_ctrl_01..14`).

Honest Scope Boundary: This formalization proves exact Zero-Diagonal-RP System M3 observable brackets across $\beta \in [0.50, 6.00]$ (holding identically on both isotropic periodic even tori $(2M)^4$, $2M \ge 8$, and $L = \infty$, including the periodic-torus $\beta = 6.0$ ceiling $P_3(6.0) \le 0.892965$) and strict fixed-$a$ 2-edge ($t=1$) and 4-edge ($t=2$) plaquette-channel transfer-matrix contraction $C_c(1)/C_c(0) \le \rho_1 < 1$, $C_c(2)/C_c(0) \le \rho_2 < 1$ through $\beta = 1.18$ (`+79.9%` past Paper `#387`'s $\beta = 0.6560$ polymer ceiling, shattering Paper `#390`'s $\beta = 1.10$ wall). At $\beta = 1.20$, the upper estimates exceed unity (`UNDECIDED`, `neg_ctrl_01`). Finite-step observable contraction does NOT imply the full-Hilbert-space spectral edge $\Delta$ (`neg_ctrl_10..12`), asymmetric cylinders $L^3 \times \infty$ break $B_4$ isotropy, and taking the Clay Millennium continuum limit ($a \to 0$) remains OPEN (`neg_ctrl_14`).

```yaml
audit_metadata:
  compute_scope: CPU_ONLY
  lean_file: proofs/SU3MakeenkoMigdalGapM3Law.lean
  lean_sha256: 9b06f7a4a2ee40c50e304ffc35022a677536d478d42100884128a17f6abc7a26
  lean_versions_verified: ["Spark 4.36.0 (rc=0)", "MacBook 4.32.2 (rc=0)"]
  theorem_count: 45
  positive_theorem_count: 31
  negative_control_count: 14
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (14/14 Lean 4 broken-model controls + 3/3 live capsule SOS tamper controls + 6/6 OMSC01 capsule guards rc=61..66 + external 1-bit payload tamper rc=61 0 B & stage-order tamper rc=62 0 B)
  broken_model_controls:
    - { name: "neg_ctrl_01_beta120_upper_bound_cutoff_undecided", refuted: true }
    - { name: "neg_ctrl_02_tampered_dual_lambda_rejected", refuted: true }
    - { name: "neg_ctrl_03_tampered_cholesky_entry_rejected", refuted: true }
    - { name: "neg_ctrl_04_overtight_rho_118_rejected", refuted: true }
    - { name: "neg_ctrl_05_overtight_Ck2_refuted", refuted: true }
    - { name: "neg_ctrl_06_overtight_grad_chi8_refuted", refuted: true }
    - { name: "neg_ctrl_07_r2_ceiling_16pct_refuted", refuted: true }
    - { name: "neg_ctrl_08_non_psd_matrix_no_integer_cholesky", refuted: true }
    - { name: "neg_ctrl_09_torus_diagonal_rp_glide_obstruction", refuted: true }
    - { name: "neg_ctrl_10_finite_step_contraction_not_full_hilbert_gap_hidden_state", refuted: true }
    - { name: "neg_ctrl_11_finite_step_uv_dilution_in_span_vP", refuted: true }
    - { name: "neg_ctrl_12_finite_r_gram_dark_mode", refuted: true }
    - { name: "neg_ctrl_13_drop_tracelessness_breaks_quartic_polarization", refuted: true }
    - { name: "neg_ctrl_14_fixed_a_not_clay_continuum_gap", refuted: true }
```
