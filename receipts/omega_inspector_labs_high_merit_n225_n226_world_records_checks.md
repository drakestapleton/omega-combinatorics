# `omega-inspector` & 3-Node Capsule Verification Receipt — Paper #150 (`labs_high_merit_n225_n226_world_records`)

- **Date (UTC):** `2026-12-03`
- **Oracle:** Pure Seeded `OM-2` `omega-inspector` (Zero Wolfram)
- **Target:** LABS `N=225` (`E=2800`, skew, `F=9.0402`) & `N=226` (`E=2849`, `-160 E`) (`src/omsci_labs_high_merit_n225_n226_world_records.om`, `src/omsci_labs_high_merit_n225_n226_world_records_publish.om`, `paper/labs_high_merit_n225_n226_world_records.omp`)

## Static Hazard Scan (`omega-inspector scan --strict --json`)

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":37,"edges":62,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Control

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x1c336a9393e12558","root_digest":"0x8532f6d4f1b55608"}
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0x1c336a9393e12558","root_digest":"0x8532f6d4f1b55608"}
```

## 3-Node Bit-Exact `.omp` Parity

| Node | Target | `.omp` SHA-256 | Verdict |
|---|---|---|---|
| Apple Silicon MacBook | `a64macos` | `28ba60a243917e3727ca9b041bed9e9608b30bae1e7f6e3e665881a4a76ce17e` | `PASS` |
| DGX Spark Grace | `aarch64` | `28ba60a243917e3727ca9b041bed9e9608b30bae1e7f6e3e665881a4a76ce17e` | `PASS` |
| Raspberry Pi 5 `hub` | `aarch64` | `28ba60a243917e3727ca9b041bed9e9608b30bae1e7f6e3e665881a4a76ce17e` | `PASS` |
