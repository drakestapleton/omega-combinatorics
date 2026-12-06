# Omega Inspector Static, Causal & Capsule Receipts — `yang_mills_su3_surface_audit`

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN`)
- `src/omsci_yang_mills_su3_surface_audit.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":51,"edges":87,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":1,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_yang_mills_su3_surface_enum.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":23,"edges":34,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_yang_mills_su3_surface_audit_publish.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":16,"edges":23,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`

## 2. 672-Byte `OMSC01` Capsule Audit (`omega-inspector verify-capsule --json`)
- Capsule: `paper/yang_mills_su3_surface_audit.omp`
- 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos`, DGX Spark Grace `aarch64`, Raspberry Pi 5 `hub` `aarch64`):
  `2effec7cff241e775359140568d14e7df2c5c6a4e9b5c388b55f580e27a5a76b`
- Verbatim `verify-capsule` JSON:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x889c72bb31c54663","root_digest":"0x77b28a8760ae1058"}`
- 1-bit tamper control (`omsci_yang_mills_su3_surface_audit_publish`): `rc=61`, `0` bytes emitted.
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `OVERFULL_HBOX=0`.

## 3. Lean 4.36.0 Formal Proof Metadata
```yaml
audit_metadata:
  lean_file: proofs/YangMillsSu3SurfaceAuditAndClusterLaw.lean
  lean_sha256: c7cdccf6b024f5e7873878979e2e4243df3c4922b21aa809581d0d36940aec87
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (10/10 Lean 4 broken-model controls + 6/6 OMSC01 capsule guards rc=61..66 + 1-bit publisher tamper rc=61)
  broken_model_controls:
    - { name: "neg_ctrl_paper105_c4_12_wrong_420", refuted: true }
    - { name: "neg_ctrl_paper105_a11_violates_even_conservation", refuted: true }
    - { name: "neg_ctrl_paper105_plaquette_disjoint_factorization_false", refuted: true }
    - { name: "neg_ctrl_paper105_tierC_kp_fails_at_A12", refuted: true }
    - { name: "neg_ctrl_paper105_a12_tail_violated_at_A12", refuted: true }
    - { name: "neg_ctrl_kp_fails_at_beta_0233_alpha_1032", refuted: true }
    - { name: "neg_ctrl_fp_fails_above_ceiling_beta_0280", refuted: true }
    - { name: "neg_ctrl_non_substochastic_kraft_exceeds_one", refuted: true }
    - { name: "neg_ctrl_zero_decay_rate_fails_gap", refuted: true }
    - { name: "neg_ctrl_dangling_deg1_link_vanishes", refuted: true }
```
