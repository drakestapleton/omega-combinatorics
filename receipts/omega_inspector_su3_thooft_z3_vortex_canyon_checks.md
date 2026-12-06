# Omega Inspector Static, Dual-Node Lean 4 & 3-Node Capsule Receipts — `su3_thooft_z3_vortex_canyon`

Compute Scope: `CPU_ONLY` (pure seeded `OM-2` 4D $SU(3)$ 't Hooft $\mathbb{Z}_3$ center-vortex Snake-BAR & Kovács–Tomboulis engine on DGX Spark Grace CPU + zero-float `OMSC01` capsule witness + standalone zero-Mathlib Lean 4; zero GPU/VFIO execution in this paper).

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN` on all 3 `.om` files)
- `src/su3_thooft_z3_vortex.om` (SHA-256 `fa966db71ea69a23bb83db0f954c0c0b9572f3a37e120491009712fc28baf479`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":134,"edges":284,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_thooft_z3_vortex.om` (SHA-256 `2133707710685cb27468221cc3c586a82dfc5a5ec57d2ff65a21bb058dd69772`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":41,"edges":69,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_thooft_z3_vortex_publish.om` (SHA-256 `de9f1eb8a8360dee14cf9b415699ba25698143f000cf19472e6df842aae18ac4`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":18,"edges":31,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`

## 2. 3-Node Bit-Exact Execution & 672-Byte `OMSC01` Capsule Audit
- Zero-Float 672-Byte `OMSC01` Capsule (`paper/su3_thooft_z3_vortex_canyon.omp`) — 3-Node Bit-Exact SHA-256 across Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`):
  - Capsule `.omp` (672 B): `3eadd06f2d32d11b18ad600e059a4bfe4d4484137837cda9cc0ccf918c0e7be5`
  - Witness `.out`: `fd39823ac8ab992846c2d6cd339fc4a879b1e08c3ebd513e0c9da74479340923`
- Verbatim `omega-inspector verify-capsule --json`:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x3cba7390abe9d7ba","root_digest":"0xc01318553c406166"}`
- Internal capsule negative controls (`src/omsci_su3_thooft_z3_vortex.om`): `6/6 PASS` (`rc=61..66`).
- External 1-bit payload tamper control (`src/omsci_su3_thooft_z3_vortex_publish.om`): `rc=61`, `0` bytes emitted.
- Publisher 2-node bit-exact parity (`MacBook == Spark`):
  - `paper/su3_thooft_z3_vortex_canyon.tex`: `b6b49b085767c5022a6745108467e45d1e59f5f07a110e161c82a60cf8d3ba36`
  - `paper/su3_thooft_z3_vortex_canyon.zenodo.json`: `f867e13a30a7a97957484237fca917ac3f8f04588b59adbbb3ccd997e3434c0c` (`jq empty` valid)
  - `paper/su3_thooft_z3_vortex_canyon.cff`: `deff35870702652b9b05b6541b5b54de24a6aaf6baf570c251c453de2be21fbd`
  - `paper/su3_thooft_z3_vortex_canyon.pdf`: `68ee491515435fc41fa245ec01e3fa260cbdd7f4d144bdc97726b5edeb8e4f24`
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `TECTONIC_RC=0`, `OVERFULL_HBOX=0`.

## 3. Live DGX Spark 4D $SU(3)$ 't Hooft $\mathbb{Z}_3$ Center-Vortex Matrix ($\beta \in [1.0, 6.0]$)
| $\beta$ | $2^4$ | $4^4$ | $6^4$ | $8^4$ (iso.) | $8^2 \times 4^2$ | $12^2 \times 4^2$ | $L=4$ `betaint` $\Delta E$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1.0 | $-0.001 \pm 0.010$ | $-0.015 \pm 0.035$ | $-0.022 \pm 0.060$ | — | — | — | $+0.094 \pm 0.402$ |
| 2.0 | $-0.026 \pm 0.023$ | $+0.052 \pm 0.078$ | $-0.059 \pm 0.127$ | — | — | — | $+0.202 \pm 0.421$ |
| 2.8 | $-0.005 \pm 0.027$ | $+0.141 \pm 0.099$ | $+0.024 \pm 0.175$ | — | — | — | $-0.644 \pm 0.567$ |
| 4.0 | $+0.062 \pm 0.043$ | $+0.195 \pm 0.155$ | $-0.451 \pm 0.258$ | — | — | — | $-0.467 \pm 0.616$ |
| 5.0 | $+1.586 \pm 0.069$ | $+0.277 \pm 0.208$ | $-0.484 \pm 0.384$ | — | — | — | $+0.228 \pm 1.242$ |
| 5.5 | $+2.950 \pm 0.075$ | $+0.469 \pm 0.267$ | $+0.067 \pm 0.512$ | $+0.865 \pm 0.781$ | $+0.367 \pm 0.248$ | $+0.075 \pm 0.259$ | $+3.281 \pm 3.427$ |
| 5.7 | $+3.426 \pm 0.078$ | $+1.163 \pm 0.297$ | $-0.233 \pm 0.555$ | $+0.000 \pm 0.894$ | $+0.198 \pm 0.284$ | $+0.399 \pm 0.295$ | $+5.898 \pm 1.674$ |
| 6.0 | $+3.921 \pm 0.086$ | $+2.625 \pm 0.302$ | $+1.076 \pm 0.590$ | $+0.498 \pm 0.947$ | $+0.107 \pm 0.306$ | $-0.505 \pm 0.300$ | $+3.871 \pm 0.914$ |

Isotropic $8^4$ quarter-stack monopole-boundary annihilation (`c0` open -> `c3` close):
- $\beta = 5.5$: `+6.392617 + 0.386067 - 0.478564 - 5.435267 = +0.864853 ± 0.780704` (`86.5%` cancellation, `1.11σ` from `0`).
- $\beta = 5.7$: `+11.484979 - 0.120002 + 0.319403 - 11.684304 = +0.000076 ± 0.893683` (`> 99.999%` cancellation, `0.000085σ` from `0`).
- $\beta = 6.0$: `+20.566003 + 1.192580 - 0.671794 - 20.589093 = +0.497696 ± 0.947350` (`> 97.5%` cancellation, `0.53σ` from `0`).

Cross-cited program Zenodo DOIs (all verified HTTP `200`):
- [Paper #388](https://doi.org/10.5281/zenodo.24879616)
- [Paper #381](https://doi.org/10.5281/zenodo.24869639)
- [Paper #376](https://doi.org/10.5281/zenodo.24865692)
- [Paper #353](https://doi.org/10.5281/zenodo.24853272)
- [Paper #352](https://doi.org/10.5281/zenodo.24853198)
- [Paper #349](https://doi.org/10.5281/zenodo.24852366)

## 4. Dual-Node Standalone Zero-Mathlib Lean 4.36.0 / 4.32.2 Formal Proof Metadata
Verified identically with `rc=0`, `0 sorry`, `0 native_decide`, and strictly standard core axioms (`[]`, `[propext]`, `[propext, Quot.sound]`, `[propext, Classical.choice, Quot.sound]`) on BOTH DGX Spark Lean `4.36.0` and Apple Silicon MacBook Lean `4.32.2` across all `30/30` `#print axioms` theorems (`18` positive + `12` `neg_ctrl_*`).

Honest Scope Boundary: This study proves exact finite-torus $\mathbb{Z}_3$ center-vortex algebra, Osterwalder–Seiler reflection positivity, Tomboulis duality, and live fixed-coupling ($a > 0$), finite-volume ($L \le 12$) vortex percolation across $\beta \in [1.0, 6.0]$; proving a strictly positive continuum mass gap in the Clay Millennium limit ($a \to 0$) remains OPEN (`neg_ctrl_12_fixed_a_vortex_percolation_does_not_imply_continuum_gap`).

```yaml
audit_metadata:
  compute_scope: CPU_ONLY
  lean_file: proofs/SU3THooftZ3VortexLaw.lean
  lean_sha256: 47b7e43bc8ecda3d3fce6603f57881d4e704c26d5d1e51885deae98138a6c691
  lean_versions_verified: ["Spark 4.36.0 (rc=0)", "MacBook 4.32.2 (rc=0)"]
  theorem_count: 30
  positive_theorem_count: 18
  negative_control_count: 12
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (12/12 Lean 4 broken-model controls + 6/6 analytical OM-2 self-tests + live direct 1-step overlap collapse control ov=0.001395 + 6/6 OMSC01 capsule guards rc=61..66 + external 1-bit publisher tamper rc=61 0 B)
  broken_model_controls:
    - { name: "neg_ctrl_01_su2_minus_one_not_in_su3_center", refuted: true }
    - { name: "neg_ctrl_02_half_twist_not_in_z3_center", refuted: true }
    - { name: "neg_ctrl_03_wrong_sign_cocycle_shift_doubles_twist", refuted: true }
    - { name: "neg_ctrl_04_open_partial_sheet_leaks_monopole_flux", refuted: true }
    - { name: "neg_ctrl_05_broken_osrp_gives_negative_electric_flux", refuted: true }
    - { name: "neg_ctrl_06_broken_charge_conj_gives_nonreal_electric_flux", refuted: true }
    - { name: "neg_ctrl_07_deconfined_coulomb_model_refutes_area_law", refuted: true }
    - { name: "neg_ctrl_08_wrong_bar_shift_breaks_exact_balance", refuted: true }
    - { name: "neg_ctrl_09_missing_antifund_sheet_is_nonreal", refuted: true }
    - { name: "neg_ctrl_10_direct_1step_overlap_collapse_control", refuted: true }
    - { name: "neg_ctrl_11_small_box_L2_mimics_deconfinement", refuted: true }
    - { name: "neg_ctrl_12_fixed_a_vortex_percolation_does_not_imply_continuum_gap", refuted: true }
```
