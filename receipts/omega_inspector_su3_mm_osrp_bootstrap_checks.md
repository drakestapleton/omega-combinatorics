# Omega Inspector Static, Dual-Node Lean 4 & 3-Node Capsule Receipts — `su3_mm_osrp_bootstrap`

Compute Scope: `CPU_ONLY` (pure seeded `OM-2` SDP/SOS solver & zero-float `OMSC01` capsule witness + standalone zero-Mathlib Lean 4; zero GPU/VFIO execution in this paper).

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN` on all 3 `.om` files)
- `src/su3_mm_osrp_bootstrap.om` (SHA-256 `9a760ff8766f71bf93f584ee749845a99aa943d0f41104ad50313826096fbe48`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":109,"edges":196,"max_regs":15,"reg_warn":7,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_su3_mm_osrp_bootstrap.om` (SHA-256 `6d208ed070866952e33769815a2a716e4cbb4602a44564c48dbb2d9e366b3f1d`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":62,"edges":108,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_su3_mm_osrp_bootstrap_publish.om` (SHA-256 `051d52f2b5aa4fca9d4e5df6d066fd268e22b5de58a9d8708bc04779e09fd4d3`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":18,"edges":30,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`

## 2. 3-Node Bit-Exact Execution & 672-Byte `OMSC01` Capsule Audit
- Full Pure-`OM-2` SDP + Integer Cholesky Dual SOS Extractor (`src/su3_mm_osrp_bootstrap.om`) — 3-Node Bit-Exact SHA-256 across Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`):
  - Summary stdout (`BOOTSTRAP_SELF_TEST status=PASS 1p_exact=8/8 broken_nc=16/16 4d_sos_certs=40/40 mc_violations=0`):
    `0c2536664f487e75730c39eef72a202e7f60ee3a8b7fd1bf2593d0694806dd73`
  - All 16 extracted integer Cholesky dual SOS certificates (`728` PSD blocks):
    `7b55596b4c6f47d4311bed58ca3f4f5de13efc2c8328b7605208e7579e84af17`
- Zero-Float 672-Byte `OMSC01` Capsule (`paper/su3_mm_osrp_bootstrap.omp`) — 3-Node Bit-Exact SHA-256 across MacBook (`a64macos`), Spark Grace (`aarch64`), and Pi 5 `hub` (`aarch64`):
  - Capsule `.omp` (672 B): `f1614fccdf1a1776901a6617fa6581aaabe4ce7f54c1d97b75242dcefec82c88`
  - Witness `.out`: `250436eb162742ba511235f39ad9accc6b65061945524b6eddbe84a8402d8d8e`
- Verbatim `omega-inspector verify-capsule --json`:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xee7e3e906816dbb3","root_digest":"0x0f2190094e684894"}`
- Internal capsule negative controls (`src/omsci_su3_mm_osrp_bootstrap.om`): `6/6 PASS` (`rc=61..66`).
- External 1-bit payload tamper control (`src/omsci_su3_mm_osrp_bootstrap_publish.om`): `rc=61`, `0` bytes emitted.
- Publisher 2-node bit-exact parity (`MacBook == Spark`):
  - `paper/su3_mm_osrp_bootstrap.tex`: `c616faaacd40b9fbdd653d72b7d15539ea58f24da2b3be99d43e60f54d2e2b5f`
  - `paper/su3_mm_osrp_bootstrap.zenodo.json`: `7eea8f1aca6d26a3085cc72ac9bfe120344b7def0aad72c1ae498de616dda8ad` (`jq empty` valid)
  - `paper/su3_mm_osrp_bootstrap.cff`: `83612c1697926b4e5178f3cf672e36ad770c9f35363f98bf70dfe35ba49327e`
  - `paper/su3_mm_osrp_bootstrap.pdf`: `acf0568bddf0fce13734b8be9d8b00c8cbdf7f07ff3e608af9a128284e57fbf6`
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `TECTONIC_RC=0`, `OVERFULL_HBOX=0`.

## 3. Infinite-Volume ($L=\infty$) 4D $SU(3)$ Canyon Bounds & Live Spark MC Cross-Check (`0` Violations)
| $\beta$ | Lean 4 $P_{3,\mathrm{lo}}$ | Live Spark MC $P_3$ | Lean 4 $P_{3,\mathrm{hi}}$ | $W_{2\times 1,\mathrm{lo}}$ | $W_{2\times 1,\mathrm{hi}}$ | $\chi_{8,\mathrm{lo}}$ | $\chi_{8,\mathrm{hi}}$ | $C(1)_{\mathrm{hi}}$ | Source / Status |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0.5 | 0.028862 | — | 0.053460 | 0.000833 | 0.053441 | -0.146902 | 0.178720 | 0.031797 | $C_c(1)/C_c(0) < 0.5387$ ($a m_{\mathrm{eff}} > 0.618$) |
| 1.0 | 0.059914 | 0.060278 | 0.197865 | 0.003590 | 0.197872 | -0.184846 | 0.743379 | 0.114152 | PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 1.5 | 0.092811 | — | 0.371838 | 0.008614 | 0.371827 | -0.163904 | 1.745663 | 0.245219 | Certified $L=\infty$ SOS |
| 2.0 | 0.127108 | 0.128832 | 0.504424 | 0.016156 | 0.504425 | -0.102821 | 2.772916 | 0.356944 | PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 2.8 | 0.183390 | 0.189181 | 0.635973 | 0.033632 | 0.635997 | +0.062624 | 4.005236 | 0.495143 | PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198), $\chi_8 > 0$) |
| 4.0 | 0.263264 | 0.290694 | 0.741624 | 0.069308 | 0.741621 | +0.436928 | 5.102777 | 0.624868 | PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198), $\chi_8 > 0$) |
| 5.7 | 0.347875 | 0.549320 | 0.817451 | 0.121017 | 0.817441 | +1.116479 | 5.925919 | 0.727190 | PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692) $32^4$, $\chi_8 > 0$) |
| 6.0 | 0.358989 | 0.591330 | 0.826523 | 0.128873 | 0.826500 | +1.243062 | 6.025611 | 0.739816 | PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692) $32^4$, $\chi_8 > 0$) |

Cross-cited program Zenodo DOIs (all verified HTTP `200`):
- [Paper #387](https://doi.org/10.5281/zenodo.24876950)
- [Paper #386](https://doi.org/10.5281/zenodo.24876298)
- [Paper #385](https://doi.org/10.5281/zenodo.24875461)
- [Paper #381](https://doi.org/10.5281/zenodo.24869639)
- [Paper #376](https://doi.org/10.5281/zenodo.24865692)
- [Paper #352](https://doi.org/10.5281/zenodo.24853198)

## 4. Dual-Node Standalone Zero-Mathlib Lean 4.36.0 / 4.32.2 Formal Proof Metadata
Verified identically with `rc=0`, `0 sorry`, `0 native_decide`, and strictly standard core axioms (`[]`, `[propext]`, `[propext, Quot.sound]`, `[propext, Classical.choice, Quot.sound]`) on BOTH DGX Spark Lean `4.36.0` and Apple Silicon MacBook Lean `4.32.2` across all `31/31` `#print axioms` theorems (`19` positive + `12` `neg_ctrl_*`).

Honest Scope Boundary: This formalization proves exact infinite-volume ($L = \infty$) observable brackets and reflection-positivity correlation inequalities at fixed lattice spacing $a > 0$; proving a strictly positive continuum physical mass gap in the Clay Millennium limit ($a \to 0$) remains OPEN (`neg_ctrl_12_fixed_a_plaquette_bracket_does_not_imply_continuum_gap`).

```yaml
audit_metadata:
  compute_scope: CPU_ONLY
  lean_file: proofs/SU3MakeenkoMigdalBootstrapLaw.lean
  lean_sha256: 6f1f6ea5dac3798ae4f93cf6f27924478731f6a3982012ec95f1f586853548b2
  lean_versions_verified: ["Spark 4.36.0 (rc=0)", "MacBook 4.32.2 (rc=0)"]
  theorem_count: 31
  positive_theorem_count: 19
  negative_control_count: 12
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (12/12 Lean 4 broken-model controls + 16/16 1-plaquette broken-model controls + 6/6 OMSC01 capsule guards rc=61..66 + external 1-bit publisher tamper rc=61 0 B)
  broken_model_controls:
    - { name: "neg_ctrl_01_drop_tracelessness_breaks_su3_fierz_and_beta2", refuted: true }
    - { name: "neg_ctrl_02_drop_det1_cayley_hamilton_breaks_identity_trace", refuted: true }
    - { name: "neg_ctrl_03_point_minus_half_violates_steiner_deltoid", refuted: true }
    - { name: "neg_ctrl_04_overtight_two_thirds_K2_ceiling_fails_on_rational_su3", refuted: true }
    - { name: "neg_ctrl_05_osrp_hankel_violation_produces_negative_quad_form", refuted: true }
    - { name: "neg_ctrl_06_w21_exceeding_p3_breaks_osrp_contractivity", refuted: true }
    - { name: "neg_ctrl_07_non_psd_dual_matrix_refuted_by_negative_pivot", refuted: true }
    - { name: "neg_ctrl_08_tampered_dual_multiplier_fails_cert_check", refuted: true }
    - { name: "neg_ctrl_09_overtight_false_bound_exceeding_mc_fails_cert_check", refuted: true }
    - { name: "neg_ctrl_10_wchair_below_w21_breaks_diag_osrp_block", refuted: true }
    - { name: "neg_ctrl_11_large_n_factorization_contradicts_finite_n3_haar_variance", refuted: true }
    - { name: "neg_ctrl_12_fixed_a_plaquette_bracket_does_not_imply_continuum_gap", refuted: true }
```
