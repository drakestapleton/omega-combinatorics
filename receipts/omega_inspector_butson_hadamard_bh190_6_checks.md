# `omega-inspector` & 3-Node Capsule Verification Receipt — Paper #148 (`butson_hadamard_bh190_6`)

- **Date (UTC):** `2026-12-03`
- **Oracle:** Pure Seeded `OM-2` `omega-inspector` (Zero Wolfram)
- **Target:** `BH(190, 6)` + `QLS(190)` (`src/omsci_butson_hadamard_bh190_6.om`, `src/omsci_butson_hadamard_bh190_6_publish.om`, `paper/butson_hadamard_bh190_6.omp`)

## Static Hazard Scan (`omega-inspector scan --strict --json`)

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":64,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Control

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x48ba05da68226802","root_digest":"0xa3eeb9b96d1e7e7e"}
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0x48ba05da68226802","root_digest":"0xa3eeb9b96d1e7e7e"}
```

## 3-Node Bit-Exact `.omp` Parity

| Node | Target | `.omp` SHA-256 | Verdict |
|---|---|---|---|
| Apple Silicon MacBook | `a64macos` | `72c99bfbecb82d7c13426d7f518108cdcb75f16277772425fe59045bb5902e4d` | `PASS` |
| DGX Spark Grace | `aarch64` | `72c99bfbecb82d7c13426d7f518108cdcb75f16277772425fe59045bb5902e4d` | `PASS` |
| Raspberry Pi 5 `hub` | `aarch64` | `72c99bfbecb82d7c13426d7f518108cdcb75f16277772425fe59045bb5902e4d` | `PASS` |
