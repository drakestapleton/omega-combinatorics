# omega-inspector Receipts — Paper #339 (covering_c20_5_3_z4_132)

Checked: 2026-12-04 (zero Wolfram)

## `experiments/covering_c20_5_3/check_c20_5_3.om`
```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":23,"edges":31,"max_regs":12,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":5,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## `experiments/covering_c20_5_3/search_c20_5_3.om`
```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":66,"edges":118,"max_regs":15,"reg_warn":6,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":20,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## `experiments/covering_c20_5_3/sym_c20_5_3.om`
```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":47,"edges":68,"max_regs":13,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":6,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## `src/omsci_covering_c20_5_3_z4_132.om`
```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":50,"edges":79,"max_regs":12,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## `src/omsci_covering_c20_5_3_z4_132_publish.om`
```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":24,"max_regs":12,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification (`paper/covering_c20_5_3_z4_132.omp`)
```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xfdb66d76130294d8","root_digest":"0x4293d9a5291196b2"}
```

- 3-node bit-exact `.omp` SHA-256 (Apple Silicon MacBook, DGX Spark Grace, Raspberry Pi 5 `hub`): `0c2495c572aeb635d998dcd897966d5f8579c4ac563702ed2f5f52ad3c588d40`
- `omh08_x0`: `0xfdb66d76130294d8`
- `root_digest`: `0x4293d9a5291196b2`
- 1-bit tamper on publisher: `rc=61`, `0` bytes emitted
