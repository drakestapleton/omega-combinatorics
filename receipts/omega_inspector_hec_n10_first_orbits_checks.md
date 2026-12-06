# `omega-inspector` Verbatim Static & Capsule Audit: `hec_n10_first_orbits`

- **Policy:** Zero Wolfram MCP; 100% open standalone pure-OM-2 static hazard scanning and 672-byte `OMSC01` capsule verification via `~/.local/bin/omega-inspector`.
- **GPU Scope:** `NOT_RUN` (honest CPU-only execution).

## Static Scans (`omega-inspector scan <file.om> --strict --json`)

| Source File | `rc` | Verdict | `functions` | `max_regs` | `reg_over` | `param_over6` | `unbounded_while` |
|---|---:|---|---:|---:|---:|---:|---:|
| `src/omsci_hec_n10_first_orbits.om` | `0` | `CLEAN` | `52` | `14` | `0` | `0` | `0` |
| `src/omsci_hec_n10_first_orbits_publish.om` | `0` | `CLEAN` | `15` | `14` | `0` | `0` | `0` |
| `src/omsci_hec10_ridge_hunter.om` | `0` | `CLEAN` | `68` | `13` | `0` | `0` | `0` |
| `src/omsci_hec10_ridge_walker.om` | `0` | `CLEAN` | `82` | `13` | `0` | `0` | `0` |
| `src/omsci_hec10_contraction_prover.om` | `0` | `CLEAN` | `32` | `12` | `0` | `0` | `0` |
| `src/omsci_hec10_orbit_sep.om` | `0` | `CLEAN` | `43` | `15` | `0` | `0` | `0` |

### Verbatim JSON Outputs
```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":52,"edges":77,"max_regs":14,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":15,"edges":20,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":68,"edges":95,"max_regs":13,"reg_warn":4,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":82,"edges":122,"max_regs":13,"reg_warn":7,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":32,"edges":50,"max_regs":12,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":7,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":43,"edges":51,"max_regs":15,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Negative Control

- **Valid capsule (`paper/hec_n10_first_orbits.omp`, `672` bytes, SHA-256 `af0a8ceb6ef87d156f1a96935e46ea2a6c5ca372a9c2188dbbbc8fdca2899017`):**
```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x0eee04ec0ece9987","root_digest":"0x2c62b3c37985866e"}
```
- **1-bit XOR tamper at byte 192 (`omega-inspector verify-capsule`):**
```json
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0x0eee04ec0ece9987","root_digest":"0x2c62b3c37985866e"}
```
- **1-bit XOR tamper at byte 192 (publisher `src/omsci_hec_n10_first_orbits_publish.om`):** `rc=61`, `0` bytes emitted (`fail-closed PASS`).
