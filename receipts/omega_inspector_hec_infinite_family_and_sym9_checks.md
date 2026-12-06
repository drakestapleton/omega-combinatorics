# `omega-inspector` Verbatim Static & Capsule Audit: `hec_infinite_family_and_sym9`

- **Policy:** Zero Wolfram MCP; 100% open standalone pure-OM-2 static hazard scanning and 672-byte `OMSC01` capsule verification via `~/.local/bin/omega-inspector`.
- **GPU Scope:** `NOT_RUN` (honest CPU-only execution).

## Static Scans (`omega-inspector scan <file.om> --strict --json`)

| Source File | `rc` | Verdict | `functions` | `max_regs` | `reg_over` | `param_over6` | `unbounded_while` |
|---|---:|---|---:|---:|---:|---:|---:|
| `src/omsci_hec_infinite_family_and_sym9.om` | `0` | `CLEAN` | `54` | `15` | `0` | `0` | `0` |
| `src/omsci_hec_infinite_family_and_sym9_publish.om` | `0` | `CLEAN` | `15` | `14` | `0` | `0` | `0` |
| `src/omsci_hec9_sym_hunter.om` | `0` | `CLEAN` | `72` | `11` | `0` | `0` | `0` |
| `src/omsci_hec9_scaled_prover.om` | `0` | `CLEAN` | `33` | `15` | `0` | `0` | `0` |
| `src/omsci_hec_inf_verify.om` | `0` | `CLEAN` | `24` | `15` | `0` | `0` | `0` |

### Verbatim JSON Outputs
```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":54,"edges":80,"max_regs":15,"reg_warn":3,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":6,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":15,"edges":20,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":72,"edges":96,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":2,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":33,"edges":51,"max_regs":15,"reg_warn":4,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":6,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":24,"edges":37,"max_regs":15,"reg_warn":4,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## Capsule Verification & 1-Bit Tamper Negative Control

- **Valid capsule (`paper/hec_infinite_family_and_sym9.omp`, `672` bytes, SHA-256 `f06d2069464f7cd7dc7884e627e3b08c5a14c974c7030a036a305c47d06d7c1c`):**
```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x9372572c3ba68a73","root_digest":"0xe99ffdb6cada6e23"}
```
- **1-bit XOR tamper at byte 192 (`omega-inspector verify-capsule`):**
```json
{"tool":"omega-inspector","command":"verify-capsule","rc":61,"verdict":"FAIL","omh08_x0":"0x9372572c3ba68a73","root_digest":"0xe99ffdb6cada6e23"}
```
- **1-bit XOR tamper at byte 192 (publisher `src/omsci_hec_infinite_family_and_sym9_publish.om`):** `rc=61`, `0` bytes emitted (`fail-closed PASS`).
