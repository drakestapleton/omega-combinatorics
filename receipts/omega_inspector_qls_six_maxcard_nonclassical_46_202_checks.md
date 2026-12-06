# `omega-inspector` & 3-Node Capsule Verification Receipt — Paper #151 (`qls_six_maxcard_nonclassical_46_202`)

- **Date (UTC):** `2026-12-03`
- **Oracle:** Pure Seeded `OM-2` `omega-inspector` (Zero Wolfram)

## Static Hazard Scan (`omega-inspector scan --strict --json`)

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":50,"edges":83,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Control

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x0f570c3828ce500e","root_digest":"0xba3854f578c1393b"}
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0x0f570c3828ce500e","root_digest":"0xba3854f578c1393b"}
```

## 3-Node Bit-Exact `.omp` Parity

- MacBook (`a64macos`) == Spark (`aarch64`) == Pi 5 `hub` (`aarch64`): `5109ad91fce9fb4dd2364b6c86ef0884cd38ec630b4427575a68786ea6a91e45` (`PASS`)
