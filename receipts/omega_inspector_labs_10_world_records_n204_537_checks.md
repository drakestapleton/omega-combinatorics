# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `labs_10_world_records_n204_537`

- **Timestamp (UTC):** `2026-12-02T11:14:00Z`
- **Lean Proof:** `proofs/LabsWorldRecordsW4.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `286b8c1ea7fd2390c30a7fb1d1cf58728dd5f5e59dd01ca2f2fdad0557cc1129`
- **Capsule Digest:** `x0=0x33fd669a7b412322`, `root=0x80ac3fa9162075f3`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":36,"edges":61,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/labs_10_world_records_n204_537.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x33fd669a7b412322","root_digest":"0x80ac3fa9162075f3"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Frontier 1 (`labs-hunter`) Wave 4 (`N = 204..537`, Including 4 Direct Beats Over Oct 2026 `mdayan8/labs-continuation`)

- **Audited Artifact:** 10 Strictly Beaten Live-2026 General LABS World Records (`N = 204, 218, 220, 238, 449 odd, 529 odd, 530, 535 odd, 536, 537 odd`)
- **Hunter Directory (Mac, read-only):** `/Users/drakestapleton/workspace/omega-principia/experiments/frontier_8h_labs/`
- **Hunter Directory (Spark, read-only):** `/home/drakestapleton/work/frontier-8h/labs/`
- **Auditor:** `verifier` (independent 6-gate adversarial audit, ZERO Wolfram)
- **Timestamp (UTC):** `2026-12-02T10:57:30Z`
- **Overall Verdict:** **6/6 PASS — CLEARED FOR `@publisher` PROMOTION & LIVE ZENODO PUBLICATION**

---

## Pinned SHA-256 Manifest (Verbatim Mac <-> Spark Parity Verified)

| Artifact | SHA-256 (Mac == Spark) |
|---|---|
| `LabsWorldRecordsW4.lean` | `6564e87fbc37b8356508cd96442923772daaee8fd187bcae3cc004880968f49b` |
| `RECEIPT_W4.md` | `4a2aedbccb6a14febbd5c58a26ab887963c2ddc6c770aef3bff19dfc8dbd8bd2` |
| `records/w4/labs_w4_records.json` | `e471a1e726bc8916b048112d63f4d9e699673b9a5a61ff8dc5045f2bc7ab3e6c` |

---

## Gate-by-Gate Audit Summary

- **Gate 1 (Live 2026 Scoreboard):** PASS — all 10/10 strictly beat Dimitrov (`arXiv:2206.12070`) and Oct 2026 `mdayan8/labs-continuation` (`N=449 odd -720 E`, `N=529/530/535/536` direct beats over `mdayan8`, `N=537` beating `22956` / `22716`).
- **Gate 2 (Independent Exact Verifier + Neg Controls + Parity):** PASS — `verify_labs_independent.py` verified 10/10 exact integer `E(S)` (confirming `N=449` skew-symmetric), 5/5 neg controls each (`50/50`), and 10/10 bit-exact parity with `LabsWorldRecordsW4.lean`.
- **Gate 3 (Spark Lean 4.36.0):** PASS — `LabsWorldRecordsW4.lean` (`86` lines) `EXIT_CODE=0`, 0 forbidden code tokens, 0 Mathlib, 16 theorems (10 records + 6 literal `neg_ctrl_*`), **0 axioms** on all 16.
- **Gate 4 (Pure-OM Purity):** PASS — all `.om` files `omega-inspector --strict` `rc=0, CLEAN, reg_over=0`; 0 C/CUDA/Python.
- **Gate 5 (Live GB10 Telemetry):** PASS — paired CLAIM/RELEASE on slice `0x08000000`, PID 105072 untouched, verbatim Spark-vs-Mac SHA-256 parity, 48-SM OMMA `peak_sm121_tflops=909.176`, `payload_bytes=524288`, `XID_DELTA=0`, `fault=0x0`, `FULL_WORKLOAD_GPU_PASS`, `receipt-lint-cli.js` 0 errors.
- **Gate 6 (Routing):** CLEARED -> `@publisher`.
