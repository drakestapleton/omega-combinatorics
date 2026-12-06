# Omega Inspector Static, Dual-Node Lean 4 & 3-Node Capsule Receipts — `su3_mm_osrp_gap_m2`

Compute Scope: `CPU_ONLY` (pure seeded `OM-2` SDP/SOS solver & zero-float `OMSC01` capsule witness + standalone zero-Mathlib Lean 4; zero GPU/VFIO execution in this paper).

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN` on all 3 `.om` files)
- `src/su3_mm_osrp_gap_m2.om` (SHA-256 `d55112e0c4b1fcb9d9478942c86c79fd6565a6be93ff88703329bc31b62d7f84`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":115,"edges":223,"max_regs":14,"reg_warn":5,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_mm_osrp_gap_m2.om` (SHA-256 `6d6a98a1fe93d50c887144d15865eb9c129e68b31b7dc6fdc654ad87881e1085`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":57,"edges":94,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_mm_osrp_gap_m2_publish.om` (SHA-256 `91312ab7fac1c6fbae0659a557807690c12780bbba683a8268a355a92c2bb9cc`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":18,"edges":30,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`

## 2. 3-Node Bit-Exact Execution & 672-Byte `OMSC01` Capsule Audit
- Full Pure-`OM-2` Multi-Channel OS-RP + Double-SD SDP & Exact Integer Cholesky SOS Extractor (`src/su3_mm_osrp_gap_m2.om`) — 3-Node Bit-Exact SHA-256 across Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`):
  - Summary stdout (`M2_BOOTSTRAP_SELF_TEST status=PASS gap_past_polymer=4/4(0.7,0.8,0.9,1.0) total_gap=5/5 certs=25/25 mc_violations=0 ceiling_beta_fail=1.10`):
    `30c3ba0ee6d13fd105e78963ed5a320996e15cd732449ca3be28ad2f7b0148c8`
  - All 25 extracted integer Cholesky dual SOS certificates (`1,880` PSD blocks, `SM_INT=4000`, `QL_INT=500000`, `DEN_INT=10^15`):
    `334e26b16bf2650427d3d0f42894dff1080735722d3e74a580c72d9f07e632bd`
- Zero-Float 672-Byte `OMSC01` Capsule (`paper/su3_mm_osrp_gap_m2.omp`) — 3-Node Bit-Exact SHA-256 across MacBook (`a64macos`), Spark Grace (`aarch64`), and Pi 5 `hub` (`aarch64`):
  - Capsule `.omp` (672 B): `857914cb476f332b826a39f3f6e6ee084738b2511aeb2ed4075d699f21427558`
  - Witness `.out`: `d982807da65cd18fd44ed796e2fc28cf69a1e2b29ac8f884350f6f8a438eddd7`
- Verbatim `omega-inspector verify-capsule --json`:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x1e5c80f60d4c6da3","root_digest":"0x1476ba48876c6dbf"}`
- Internal capsule negative controls (`src/omsci_su3_mm_osrp_gap_m2.om`): `6/6 PASS` (`rc=61..66`).
- External 1-bit payload tamper control (`src/omsci_su3_mm_osrp_gap_m2_publish.om`): `rc=61`, `0` bytes emitted.
- Publisher 2-node bit-exact parity (`MacBook == Spark`):
  - `paper/su3_mm_osrp_gap_m2.tex`: `f4a6a0af0005de10736467724de789689544563bcf3e46a64027454da0e69e18`
  - `paper/su3_mm_osrp_gap_m2.zenodo.json`: `92745b13273d11e6dba45d8f2a72f18ce6795362fee9b79538080e30a48d3aa2` (`jq empty` valid)
  - `paper/su3_mm_osrp_gap_m2.cff`: `b5143247617b0a51f0058e8fb997e05cf32328b7a2382ad4ae8e346a46b52bb1`
  - `paper/su3_mm_osrp_gap_m2.pdf`: `2dbc0ee68a698cca6b1f8581618fa21d4d69aa4684df2a43cc6369b9d4330957`
- Solo-author voice gate: `PLURAL_HITS=0` (`PLURAL_TEX=0`, `PLURAL_ZEN=0`); `tectonic` layout gate: `TECTONIC_RC=0`, `OVERFULL_HBOX=0`.

## 3. Infinite-Volume ($L=\infty$) 4D $SU(3)$ Past-Polymer Mass-Gap & Canyon Bounds (`0` MC Violations)
| $\beta$ | Lean 4 $P_{3,\mathrm{lo}}$ | Live Spark MC $P_3$ | Lean 4 $P_{3,\mathrm{hi}}$ | $W_{2\times 1,\mathrm{hi}}$ | $W_{\mathrm{ch},\mathrm{hi}}$ | $W_{\mathrm{fold8},\mathrm{hi}}$ | $C(1)_{\mathrm{hi}}$ | Lean 4 $\rho_{\mathrm{hi}}$ | $a m_{\mathrm{eff}}$ Floor | Status vs. Paper #387 ($\beta=0.6560$) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0.50 | 0.028907 | — | 0.033268 | 0.012494 | 0.012480 | 0.012479 | 0.010831 | 0.184 | > 1.6928 | GAP PASS (`5.6x` tighter vs. #388) |
| 0.70 | 0.041094 | — | 0.054754 | 0.028754 | 0.028751 | 0.028747 | 0.023877 | 0.402 | > 0.9113 | GAP PASS (`+6.7%` past #387) |
| 0.80 | 0.047310 | — | 0.069561 | 0.041753 | 0.041741 | 0.041739 | 0.033539 | 0.567 | > 0.5674 | GAP PASS (`+22.0%` past #387) |
| 0.90 | 0.053613 | — | 0.088647 | 0.059851 | 0.059843 | 0.059848 | 0.046137 | 0.782 | > 0.2459 | GAP PASS (`+37.2%` past #387) |
| 1.00 | 0.059992 | 0.060278 | 0.113777 | 0.085335 | 0.085337 | 0.085337 | 0.062073 | 0.999 | > 0.0010 | GAP PASS (`+52.4%` past #387, MC #352 PASS) |
| 1.10 | 0.066446 | — | 0.147141 | 0.121395 | 0.121385 | 0.121380 | 0.081934 | OPEN | — | Exact cutoff (`ADV_110`, `neg_ctrl_01`) |
| 1.20 | 0.072972 | — | 0.190908 | 0.171803 | 0.171833 | 0.171871 | 0.105742 | OPEN | — | Certified $L=\infty$ bracket |
| 1.50 | 0.092942 | — | 0.346166 | 0.346165 | 0.367176 | 0.389442 | 0.204495 | OPEN | — | Certified $L=\infty$ bracket |
| 2.00 | 0.127307 | 0.128832 | 0.504301 | 0.504301 | 0.558548 | 0.642104 | 0.341042 | OPEN | — | MC PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 2.80 | 0.183567 | 0.189181 | 0.635830 | 0.635934 | 0.679549 | 0.748273 | 0.483543 | OPEN | — | MC PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |

Cross-cited program Zenodo DOIs (all verified HTTP `200`):
- [Paper #388](https://doi.org/10.5281/zenodo.24879616) (direct predecessor)
- [Paper #387](https://doi.org/10.5281/zenodo.24876950) (`\beta = 0.6560` strong-coupling polymer ceiling)
- [Paper #386](https://doi.org/10.5281/zenodo.24876298)
- [Paper #385](https://doi.org/10.5281/zenodo.24875461)
- [Paper #381](https://doi.org/10.5281/zenodo.24869639)
- [Paper #376](https://doi.org/10.5281/zenodo.24865692)
- [Paper #352](https://doi.org/10.5281/zenodo.24853198)

## 4. Dual-Node Standalone Zero-Mathlib Lean 4.36.0 / 4.32.2 Formal Proof Metadata
Verified identically with `rc=0`, `0 sorry`, `0 native_decide`, and strictly standard core axioms (`[]`, `[propext]`, `[propext, Quot.sound]`, `[propext, Classical.choice, Quot.sound]`) on BOTH DGX Spark Lean `4.36.0` and Apple Silicon MacBook Lean `4.32.2` across all `36/36` `#print axioms` theorems (`24` positive + `12` `neg_ctrl_*`).

Honest Scope Boundary: This formalization proves exact infinite-volume ($L = \infty$) observable brackets and strict fixed-$a$ transfer-matrix mass-gap certificates $C_c(1)/C_c(0) \le \rho < 1$ ($a m_{\mathrm{eff}}(0\to 1) > 0$) up to $\beta = 1.00$ ($+52.4\%$ past the Paper `#387` strong-coupling polymer ceiling $\beta = 0.6560$), together with an exact primal truncation-cutoff witness at $\beta = 1.10$ (`ADV_110`, `neg_ctrl_01`). Proving a strictly positive mass gap for $\beta \ge 1.10$ and taking the Clay Millennium continuum limit ($a \to 0$) remain OPEN (`neg_ctrl_12_fixed_a_gap_at_beta_1_does_not_imply_continuum_gap`).

```yaml
audit_metadata:
  compute_scope: CPU_ONLY
  lean_file: proofs/SU3MakeenkoMigdalGapM2Law.lean
  lean_sha256: 81525141b6c579c70bc2eb633eae799b1e7e036b26c71a0550332c81898af071
  lean_versions_verified: ["Spark 4.36.0 (rc=0)", "MacBook 4.32.2 (rc=0)"]
  theorem_count: 36
  positive_theorem_count: 24
  negative_control_count: 12
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (12/12 Lean 4 broken-model controls + 2/2 live capsule SOS tamper controls + 6/6 OMSC01 capsule guards rc=61..66 + external 1-bit publisher tamper rc=61 0 B)
  broken_model_controls:
    - { name: "neg_ctrl_01_truncation_ceiling_bottleneck_beta_110", refuted: true }
    - { name: "neg_ctrl_02_overtight_rho_beta_100_fails_cert", refuted: true }
    - { name: "neg_ctrl_03_tampered_gap_multiplier_beta_090_fails_cert", refuted: true }
    - { name: "neg_ctrl_04_tampered_cholesky_entry_beta_070_fails_cert", refuted: true }
    - { name: "neg_ctrl_05_overtight_k0_ceiling_068_fails_on_rational_su3", refuted: true }
    - { name: "neg_ctrl_06_overtight_e0_ceiling_below_8_9_fails_at_diag_m1_m1_1", refuted: true }
    - { name: "neg_ctrl_07_drop_k1_sym_identity_term_fails_at_diag_i_i_m1", refuted: true }
    - { name: "neg_ctrl_08_wrong_sign_sd_cy1_breaks_positivity", refuted: true }
    - { name: "neg_ctrl_09_poly_diff_violation_m40_exceeds_g1_when_c1_eq_m20", refuted: true }
    - { name: "neg_ctrl_10_wfold8_exceeding_3_c1_plus_cy1_breaks_4corner_osrp", refuted: true }
    - { name: "neg_ctrl_11_non_psd_dual_matrix_refuted_by_negative_pivot", refuted: true }
    - { name: "neg_ctrl_12_fixed_a_gap_at_beta_1_does_not_imply_continuum_gap", refuted: true }
```
