# `omega-inspector` & 3-Node Capsule Verification Receipt — Paper #149 (`can_ca887_t4_k23_v4_world_record`)

- **Date (UTC):** `2026-12-03`
- **Oracle:** Pure Seeded `OM-2` `omega-inspector` (Zero Wolfram)
- **Target:** `CA(887; 4, 23, 4) < 890` (`src/omsci_can_ca887_t4_k23_v4_world_record.om`, `src/omsci_can_ca887_t4_k23_v4_world_record_publish.om`, `paper/can_ca887_t4_k23_v4_world_record.omp`)

## Static Hazard Scan (`omega-inspector scan --strict --json`)

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":65,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Control

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xe4c3b27e67ee183c","root_digest":"0x0e0567c7bd8cad48"}
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0xe4c3b27e67ee183c","root_digest":"0x0e0567c7bd8cad48"}
```

## 3-Node Bit-Exact `.omp` Parity

| Node | Target | `.omp` SHA-256 | Verdict |
|---|---|---|---|
| Apple Silicon MacBook | `a64macos` | `a8febc0bc5ddddca30c9a3acc60e5cea957401e807b2d0424deeb4f62a27df76` | `PASS` |
| DGX Spark Grace | `aarch64` | `a8febc0bc5ddddca30c9a3acc60e5cea957401e807b2d0424deeb4f62a27df76` | `PASS` |
| Raspberry Pi 5 `hub` | `aarch64` | `a8febc0bc5ddddca30c9a3acc60e5cea957401e807b2d0424deeb4f62a27df76` | `PASS` |
