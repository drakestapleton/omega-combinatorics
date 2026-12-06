# Omega Inspector Static, Causal & Capsule Receipts — `yang_mills_su3_glueball_l2_fp`

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN`)
- `src/omsci_yang_mills_su3_glueball_l2_fp.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":65,"edges":108,"max_regs":14,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":1,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_yang_mills_su3_glueball_l2_fp_publish.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":16,"edges":23,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`

## 2. 672-Byte `OMSC01` Capsule Audit (`omega-inspector verify-capsule --json`)
- Capsule: `paper/yang_mills_su3_glueball_l2_fp.omp`
- 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos`, DGX Spark Grace `aarch64`, Raspberry Pi 5 `hub` `aarch64`):
  `1868307e161d43fbb97c8f9b15ddd6f515c8558518eeed6b33c85078e188a209`
- Verbatim `verify-capsule` JSON:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x6138adf9c47ee1f8","root_digest":"0x75f4e32fe176499d"}`
- 1-bit tamper control (`omsci_yang_mills_su3_glueball_l2_fp_publish`): `rc=61`, `0` bytes emitted.
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `OVERFULL_HBOX=0`.

## 3. Standalone Lean 4.36.0 Formal Proof Metadata
```yaml
audit_metadata:
  lean_file: proofs/YangMillsSu3GlueballSeriesAndL2ClusterLaw.lean
  lean_sha256: 32b3d5818be1e8229ba3b345ad0d127b5125af6481bd837267391eeeba88abf7
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (10/10 Lean 4 broken-model controls + 6/6 OMSC01 capsule guards rc=61..66 + 1-bit publisher tamper rc=61)
  broken_model_controls:
    - { name: "neg_ctrl_kp_strictly_fails_at_beta_0287", refuted: true }
    - { name: "neg_ctrl_upgraded_ceiling_fails_at_beta_0340", refuted: true }
    - { name: "neg_ctrl_k4_not_a_single_tree", refuted: true }
    - { name: "neg_ctrl_dropping_priority_e1_fails_at_beta_0287", refuted: true }
    - { name: "neg_ctrl_2pp_not_degenerate_with_0pp_at_u4", refuted: true }
    - { name: "neg_ctrl_g1_derivative_identity_breaks_at_u6", refuted: true }
    - { name: "neg_ctrl_omitting_A11_baryons_breaks_engine_parity", refuted: true }
    - { name: "neg_ctrl_wrong_c_minus_orientation_breaks_1pm_u4", refuted: true }
    - { name: "neg_ctrl_5op_Linf_fails_at_track3_k2_cR_0016", refuted: true }
    - { name: "neg_ctrl_non_substochastic_kraft_exceeds_one", refuted: true }
```
