# Omega Inspector Static, Dual-Node Lean 4 & 3-Node Capsule Receipts — `su3_fund_adj_fisher_detachment`

Compute Scope: `CPU_ONLY` (pure seeded `OM-2` 2D $(\beta_F, \beta_A)$ 4D $SU(3)$ closest-Fisher-zero analyzer & multi-histogram MC on DGX Spark Grace CPU + zero-float `OMSC01` capsule witness + standalone zero-Mathlib Lean 4; zero GPU/VFIO execution in this paper).

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN` on all 3 `.om` files)
- `src/su3_fisher_detachment.om` (SHA-256 `2201d289737dfe5a865dc71ae6676a4e13238924b30548e04e1f6c0c7883333f`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":43,"edges":70,"max_regs":12,"reg_warn":1,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_fund_adj_detachment.om` (SHA-256 `2d38c8d69d0b5ee65422c690c03503a691bd0ef14a4acde445c779a01396cf33`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":63,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_fund_adj_detachment_publish.om` (SHA-256 `782d7f34d74c713595769d63dcc703954bd7e88650736735c8c7960dda62220d`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":18,"edges":31,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`

## 2. 3-Node Bit-Exact Execution & 672-Byte `OMSC01` Capsule Audit
- Closest-Fisher-Zero Analyzer (`src/su3_fisher_detachment.om`): `3/3` self-tests PASS bit-identically on Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`).
- Zero-Float 672-Byte `OMSC01` Capsule (`paper/su3_fund_adj_fisher_detachment.omp`) — 3-Node Bit-Exact SHA-256 across MacBook (`a64macos`), Spark Grace (`aarch64`), and Pi 5 `hub` (`aarch64`):
  - Capsule `.omp` (672 B): `1057ebcacb373845caaeb5332b28812bfd0bda62f532be72fc6b1c82ab1a67a8`
  - Witness `.out`: `803002de6588177ca168a663b7c5bfcbde543fcf1c48cee3fe79e75cb124704d`
- Verbatim `omega-inspector verify-capsule --json`:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x15bb5c566d5071de","root_digest":"0xedbdf9d3da45225c"}`
- Internal capsule negative controls (`src/omsci_su3_fund_adj_detachment.om`): `6/6 PASS` (`rc=61..66`).
- External 1-bit payload tamper control (`src/omsci_su3_fund_adj_detachment_publish.om`): `rc=61`, `0` bytes emitted.
- Publisher 2-node bit-exact parity (`MacBook == Spark`):
  - `paper/su3_fund_adj_fisher_detachment.tex`: `50e56935309fb3fb05931e940a7de2a1993e48b453449004b124084f8a5c5938`
  - `paper/su3_fund_adj_fisher_detachment.zenodo.json`: `07555d264103b62f8da5bbd360dbda8fd054d315c979b5ba821c5781216e8be5` (`jq empty` valid)
  - `paper/su3_fund_adj_fisher_detachment.cff`: `df5773ffebc8e31981229b0fb5ec72b89452fa63adba5fdfdd765df0f409137b`
  - `paper/su3_fund_adj_fisher_detachment.pdf`: `bc03b9d88abbc1c78fefe6f3ed46e5aa3650b8086f8d3fda932f2d1ae93ba8cc`
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `TECTONIC_RC=0`, `OVERFULL_HBOX=0`.

## 3. Live DGX Spark 2D $(\beta_F, \beta_A)$ Closest-Fisher-Zero Surface ($L = 3, 4, 5, 6$)
| $\beta_A$ | $\beta_F^{\text{pk}}(L=5)$ | $C_V(3\to 4\to 5\to 6)$ | $\beta_I(L=3)$ | $\beta_I(L=4)$ | $\beta_I(L=5)$ | $\beta_I(L=6)$ | $y_t(4\to 5)$ |
|---:|---:|---|---:|---:|---:|---:|---:|
| 0.0 | 5.6168 | `0.44→0.43→0.33→0.29` | `0.14684±0.00246` | `0.09186±0.00116` | `0.08544±0.00534` | `0.06746±0.00220` | 0.32 |
| 0.5 | 5.1768 | `0.63→0.58→0.55` | `0.11391±0.00051` | `0.08434±0.00113` | `0.09939±0.00115` | — | $< 0$ |
| 1.0 | 4.7220 | `0.94→1.24→0.96` | `0.08870±0.00025` | `0.04302±0.00013` | `0.03608±0.00016` | — | 0.79 |
| 1.5 | 4.2614 | `1.60→2.41→2.23→2.04` | `0.06415±0.00011` | `0.02953±0.00009` | `0.02205±0.00006` | `0.01616±0.00011` | 1.31 |
| 2.0 | 3.8401 | `3.49→7.68→9.19→9.52` | `0.03995±0.00004` | `0.01489±0.00002` | `0.009055±0.000005` | `0.006438±0.000013` | 2.23 (`5→6`: 1.87) |
| 2.5 | 3.4632 | `5.60→12.47→23.96→28.87` | `0.03113±0.00004` | `0.01160±0.00001` | `0.005393±0.000001` | `0.003571±0.000001` | 3.43 |
| 3.5 | 2.7660 | `12.04→32.00→66.23` | `0.02088±0.00001` | `0.00721±0.00001` | `0.003234±0.000001` | — | 3.60 |

Cross-cited program Zenodo DOIs (all verified HTTP `200`):
- [Paper #391](https://doi.org/10.5281/zenodo.24882753)
- [Paper #390](https://doi.org/10.5281/zenodo.24882700)
- [Paper #389](https://doi.org/10.5281/zenodo.24882576)
- [Paper #388](https://doi.org/10.5281/zenodo.24879616)

## 4. Dual-Node Standalone Zero-Mathlib Lean 4.36.0 / 4.32.2 Formal Proof Metadata
Verified with byte-identical `#print axioms` output, `rc=0`, `0 sorry`, `0 native_decide`, and strictly standard core axioms (`[]`, `[propext, Quot.sound]`, `[propext, Classical.choice, Quot.sound]`) on BOTH DGX Spark Lean `4.36.0` and Apple Silicon MacBook Lean `4.32.2` across all `24/24` `#print axioms` theorems (`12` positive + `12` `neg_ctrl_*`).

Honest Scope Boundary: This study establishes fixed-coupling ($a > 0$), finite-volume ($L \le 6$) 2D $(\beta_F, \beta_A)$ Fisher-zero detachment and 4D Ising critical-endpoint scaling ($\beta_A^* \approx 2.0 \pm 0.2$); proving a strictly positive continuum mass gap in the Clay Millennium limit ($a \to 0$) remains OPEN (`neg_ctrl_12_2d_detachment_does_not_imply_continuum_gap`).

```yaml
audit_metadata:
  compute_scope: CPU_ONLY
  lean_file: proofs/SU3FundAdjFisherDetachmentLaw.lean
  lean_sha256: e7684e389f254d4035bf2a39978151dbca43cc97a646d3c68de94ca02f0a3179
  lean_versions_verified: ["Spark 4.36.0 (rc=0)", "MacBook 4.32.2 (rc=0)"]
  theorem_count: 24
  positive_theorem_count: 12
  negative_control_count: 12
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (12/12 Lean 4 broken-model controls + 3/3 closest-zero multi-root self-tests + 6/6 OMSC01 capsule guards rc=61..66 + external 1-bit publisher tamper rc=61 0 B)
  broken_model_controls:
    - { name: "neg_ctrl_01_fundamental_trace_not_z3_invariant", refuted: true }
    - { name: "neg_ctrl_02_non_unit_twist_breaks_adjoint_invariance", refuted: true }
    - { name: "neg_ctrl_03_non_su3_trace_exceeds_adjoint_ceiling", refuted: true }
    - { name: "neg_ctrl_04_wrong_edge_exponent_fails_yang_lee_law", refuted: true }
    - { name: "neg_ctrl_05_critical_endpoint_r0_collapses_edge_to_zero", refuted: true }
    - { name: "neg_ctrl_06_negative_quartic_destroys_branch_point", refuted: true }
    - { name: "neg_ctrl_07_off_edge_point_strictly_below_maximum", refuted: true }
    - { name: "neg_ctrl_08_single_volume_cannot_separate_exponents", refuted: true }
    - { name: "neg_ctrl_09_ising_L2_vs_first_order_L4_separation_3_to_5", refuted: true }
    - { name: "neg_ctrl_10_negative_covariance_saturates_cauchy_schwarz", refuted: true }
    - { name: "neg_ctrl_11_pure_wilson_refutes_first_order_L4_extrapolation", refuted: true }
    - { name: "neg_ctrl_12_2d_detachment_does_not_imply_continuum_gap", refuted: true }
```
