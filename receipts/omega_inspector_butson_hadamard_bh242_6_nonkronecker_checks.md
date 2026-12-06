# `omega-inspector` & 3-Node Capsule Verification Receipt — Paper #153 (`butson_hadamard_bh242_6_nonkronecker`)

- **Date (UTC):** `2026-12-03`
- **Oracle:** Pure Seeded `OM-2` `omega-inspector` (Zero Wolfram)

## Static Hazard Scan (`omega-inspector scan --strict --json`)

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":41,"edges":69,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Control

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x4f4fb38228ad1013","root_digest":"0xae89ab478a218f23"}
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0x4f4fb38228ad1013","root_digest":"0xae89ab478a218f23"}
```

## 3-Node Bit-Exact `.omp` Parity

- MacBook (`a64macos`) == Spark (`aarch64`) == Pi 5 `hub` (`aarch64`): `3e2cd70e0a421c8a4b651c01b5eb1a735e960f3fa355e285fd6bbafc67e94516` (`PASS`)
