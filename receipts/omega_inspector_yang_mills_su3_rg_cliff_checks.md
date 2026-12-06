# Omega Inspector Static, Causal & Capsule Receipts — `yang_mills_su3_rg_cliff`

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN`)
- `src/omsci_yang_mills_su3_rg_cliff.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":71,"edges":124,"max_regs":12,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_yang_mills_su3_star56d_cert.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":30,"edges":60,"max_regs":13,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_yang_mills_su3_sd_tomog.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":115,"edges":228,"max_regs":15,"reg_warn":4,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_yang_mills_su3_turing_arms.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":23,"edges":40,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_yang_mills_su3_rg_cliff_publish.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":16,"edges":23,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`

## 2. 672-Byte `OMSC01` Capsule Audit (`omega-inspector verify-capsule --json`)
- Capsule: `paper/yang_mills_su3_rg_cliff.omp`
- 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos`, DGX Spark Grace `aarch64`, Raspberry Pi 5 `hub` `aarch64`):
  `9ecab8d0278c665d4e3754a42ad67ef7c5f095a6d60fb47976ce66493e82632b`
- Verbatim `verify-capsule` JSON:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x7381fa7fa651774f","root_digest":"0xbba5942e54be3ea1"}`
- 1-bit tamper control (`omsci_yang_mills_su3_rg_cliff_publish`): `rc=61`, `0` bytes emitted.
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `OVERFULL_HBOX=0`; Compute scope: `CPU_GRACE_AND_DETERMINISTIC_ZERO_MC`.

## 3. Lean 4.32.0 + Mathlib Formal Proof Metadata
```yaml
audit_metadata:
  lean_file: proofs/SU3StarCell56D.lean
  lean_sha256: 6181e34b7df0d4f39c762fde41f09325badbc77911f2048661ffc0e1da067603
  lean_toolchain: Lean 4.32.0 + Mathlib (yang-lean-bridge)
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (6/6 Lean 4 broken-model controls + 1 beta=10.0 OPEN control + 3 Turing negative controls <= 0 + 6/6 OMSC01 capsule guards rc=61..66 + 1-bit publisher tamper rc=61)
  broken_model_controls:
    - { name: "neg_ctrl_non_traceless_quartic", refuted: true }
    - { name: "neg_ctrl_non_landau_spectral_gap", refuted: true }
    - { name: "neg_ctrl_bottcher_wenzel_const_too_small", refuted: true }
    - { name: "neg_ctrl_wrong_effective_resistance", refuted: true }
    - { name: "neg_ctrl_polar_convexity_exceeds_y0", refuted: true }
    - { name: "neg_ctrl_truncated_moment_not_S28", refuted: true }
```
