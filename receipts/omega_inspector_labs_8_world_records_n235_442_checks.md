# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `labs_8_world_records_n235_442`

- **Timestamp (UTC):** `2026-12-02T11:36:00Z`
- **Lean Proof:** `proofs/LabsWorldRecordsW5.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `987f854fb0fa520ffa0fc23cf79189a47243a9d53a5d88aa1dbfb4721d3368b0`
- **Capsule Digest:** `x0=0xd29119747bf449a3`, `root=0x5d007e560ef9bc00`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":36,"edges":61,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/labs_8_world_records_n235_442.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xd29119747bf449a3","root_digest":"0x5d007e560ef9bc00"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Frontier 1 (`labs-hunter`) Wave 5 (`N = 235..442`, Headline Skew-Symmetric `N=235 E=3005 F=9.1889 > 9.18`)

- **Audited Artifact:** 8 Strictly Beaten Live-2026 General LABS World Records (`N = 235 odd skew, 376, 377 odd skew, 378, 380, 404, 416, 442`)
- **Hunter Directory (Mac, read-only):** `/Users/drakestapleton/workspace/omega-principia/experiments/frontier_8h_labs/`
- **Hunter Directory (Spark, read-only):** `/home/drakestapleton/work/frontier-8h/labs/`
- **Auditor:** `verifier` (independent 6-gate adversarial audit, ZERO Wolfram)
- **Timestamp (UTC):** `2026-12-02T11:10:00Z`
- **Overall Verdict:** **6/6 PASS — CLEARED FOR `@publisher` PROMOTION & LIVE ZENODO PUBLICATION**

---

## Pinned SHA-256 Manifest (Verbatim Mac <-> Spark Parity Verified)

| Artifact | SHA-256 (Mac == Spark) |
|---|---|
| `LabsWorldRecordsW5.lean` | `40232aa7fa60f495b22d3796ac67cba323f7cac77d04c00793a3db55459e631a` |
| `RECEIPT_W5.md` | `b8f4ce3debe2e78e74bdfcb668cb3f3de29403f98e0be4ad21571585479b84d1` |
| `records/w5/labs_w5_records.json` | `a892de091f50e1a3aa0ca6829c309ad434c83178c4111ff3db18c1ed8ebb7a43` |

---

## Gate-by-Gate Audit Summary

- **Gate 1 (Live 2026 Scoreboard):** PASS — all 8/8 strictly beat Brest–Bošković (`arXiv:2011.00068`) & Dimitrov (`arXiv:2206.12070`), headline `N=235 E=3005 < 3101` (`F=9.1889 > 9.18`, skew-symmetric) and `N=377 E=9388 < 9668` (skew-symmetric).
- **Gate 2 (Independent Exact Verifier + Neg Controls + Parity):** PASS — `verify_labs_independent.py` verified 8/8 exact integer `E(S)`, 5/5 neg controls each (`40/40`), and 8/8 bit-exact parity with `LabsWorldRecordsW5.lean`.
- **Gate 3 (Spark Lean 4.36.0):** PASS — `LabsWorldRecordsW5.lean` (`77` lines) `EXIT_CODE=0`, 0 forbidden code tokens, 0 Mathlib, 14 theorems (8 records + 6 literal `neg_ctrl_*`), **0 axioms** on all 14.
- **Gate 4 (Pure-OM Purity):** PASS — all `.om` files `omega-inspector --strict` `rc=0, CLEAN, reg_over=0`; 0 C/CUDA/Python.
- **Gate 5 (Live GB10 Telemetry):** PASS — paired CLAIM/RELEASE on slice `0x08000000`, PID 105072 untouched, verbatim Spark-vs-Mac SHA-256 parity, HMMA `diffs=0`, `payload_bytes=884736`, `XID_DELTA=0`, `fault=0x0`, `receipt-lint-cli.js` 0 errors.
- **Gate 6 (Routing):** CLEARED -> `@publisher`.
