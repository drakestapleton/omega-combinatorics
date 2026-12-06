# `omega-inspector` & 3-Node Capsule Verification Receipt — Paper #154 (`qecc_252_228_5_and_general_bh_qls_laws`)

- **Date (UTC):** `2026-12-03`
- **Oracle:** Pure Seeded `OM-2` `omega-inspector` (Zero Wolfram)

## Static Hazard Scan (`omega-inspector scan --strict --json`)

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":49,"edges":75,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":5,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Control

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x720fc539d037ca87","root_digest":"0x448e1f82ffb58e62"}
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0x720fc539d037ca87","root_digest":"0x448e1f82ffb58e62"}
```

## 3-Node Bit-Exact `.omp` Parity

- MacBook (`a64macos`) == Spark (`aarch64`) == Pi 5 `hub` (`aarch64`): `8da96241426c4d46ebb87632f7048f5b5d0121eb762d3ad1761b2706b5f39efc` (`PASS`)
