# Omega Inspector Static, Causal & Capsule Receipts — `transfer_matrix_width4_crt384_law` (Paper #336)

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN`)
- `experiments/ham_tour_discovery/merge_quotient/verify_large.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":21,"max_regs":9,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":7,"unbounded_while":0,"witt_xor_guard":1,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/ham_tour_discovery/merge_quotient/tm_sep_bench.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":117,"edges":252,"max_regs":14,"reg_warn":10,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":26,"unbounded_while":0,"witt_xor_guard":2,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_transfer_matrix_width4_crt384_law.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":63,"max_regs":14,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":5,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_transfer_matrix_width4_crt384_law_publish.om`:
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":16,"edges":23,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`

## 2. 672-Byte `OMSC01` Capsule Audit (`omega-inspector verify-capsule --json`)
- Capsule: `paper/transfer_matrix_width4_crt384_law.omp`
- 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos`, DGX Spark Grace `aarch64`, Raspberry Pi 5 `hub` `aarch64`):
  `3bf2f4aa8fcb217cb80f70402fe2d1cca190e7e6aa05bf8f0d8477aa068cd4e3`
- Verbatim `verify-capsule` JSON:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x880f38c3c805d0d7","root_digest":"0x5d3c3d2d114b658c"}`
- 1-bit tamper control (`omsci_transfer_matrix_width4_crt384_law_publish`): `rc=61`, `0` bytes emitted.
- Solo-author voice gate: `PLURAL_HITS=0`; `tectonic` layout gate: `OVERFULL_HBOX=0`.
