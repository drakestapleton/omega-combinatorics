# `omega-inspector` & 3-Node Capsule Verification Receipt — Paper #288 (`hec_n9_first_orbits`)

- **Date (UTC):** `2026-12-03`
- **Oracle:** Pure Seeded `OM-2` `omega-inspector` (Zero Wolfram)
- **Target:** First Four Certified Non-Lift Facet Orbits of `HEC_9` (`N=9`, 10-Party, 511D) (`NEW9_1..NEW9_4`, `14,515,200` new facets)

## Static Hazard Scan (`omega-inspector scan --strict --json`)

All 6 pure seeded `OM-2` sources pass strict static hazard scanning (`rc=0`, `verdict="CLEAN"`, `reg_over=0`):

```json
{"file":"src/omsci_hec_n9_first_orbits.om","tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":52,"edges":77,"max_regs":14,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"file":"src/omsci_hec_n9_first_orbits_publish.om","tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":15,"edges":20,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"file":"src/omsci_hec9_ridge_hunter.om","tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":51,"edges":77,"max_regs":15,"reg_warn":4,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"file":"src/omsci_hec9_ridge_walker.om","tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":54,"edges":80,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"file":"src/omsci_hec9_contraction_prover.om","tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":32,"edges":50,"max_regs":12,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":7,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"file":"src/omsci_hec9_orbit_sep.om","tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":40,"edges":48,"max_regs":15,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Control

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x480e3632f86629bb","root_digest":"0xeab05574e30fb355"}
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0x480e3632f86629bb","root_digest":"0xeab05574e30fb355"}
```

- Publisher tamper control (1-bit XOR at byte 192 of `paper/hec_n9_first_orbits.omp`): `rc=61`, `0` bytes emitted (`PASS`).

## 3-Node Bit-Exact `.omp` Parity

| Node | Target | `.omp` SHA-256 | Verdict |
|---|---|---|---|
| Apple Silicon MacBook | `a64macos` | `1b1abf6ae0e7eb2ea9ce30d545524df5232249b8943e629bc22eeb22dca8afec` | `PASS` |
| DGX Spark Grace | `aarch64` | `1b1abf6ae0e7eb2ea9ce30d545524df5232249b8943e629bc22eeb22dca8afec` | `PASS` |
| Raspberry Pi 5 `hub` | `aarch64` | `1b1abf6ae0e7eb2ea9ce30d545524df5232249b8943e629bc22eeb22dca8afec` | `PASS` |
| Cross-compile check | `x86linux` | Compiled non-empty binary (`PASS`) | `PASS` |
