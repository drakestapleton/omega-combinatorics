# Adversarial 6-Gate Audit Dossier — Frontier 1 (`labs-hunter`) Wave 3 (`N = 318..391` Odd & Even)

- **Audited Artifact:** 14 Strictly Beaten Live-2026 General LABS World Records (`N = 318..391`, both odd `[337, 355, 361, 391]` and even; headline `N=361 odd skew E=8356 F=7.7980` vs live `9084 / 7.1731`)
- **Hunter Directory (Mac, read-only):** `/Users/drakestapleton/workspace/omega-principia/experiments/frontier_8h_labs/`
- **Hunter Directory (Spark, read-only):** `/home/drakestapleton/work/frontier-8h/labs/`
- **Auditor:** `verifier` (independent 6-gate adversarial audit, ZERO Wolfram)
- **Timestamp (UTC):** `2026-12-02T10:33:15Z`
- **Overall Verdict:** **6/6 PASS — CLEARED FOR `@publisher` PROMOTION & LIVE ZENODO PUBLICATION**

---

## Pinned SHA-256 Manifest (Verbatim Mac <-> Spark Parity Verified)

| Artifact | SHA-256 (Mac == Spark) |
|---|---|
| `LabsWorldRecordsW3.lean` | `37619c5d89004c2488ed5709bd3fd4c3cd040cecb6717f4ad14d190577038b0f` |
| `RECEIPT_W3.md` | `9f47b5ee96d6f8724cfc82aa386fe20769aa570529faa3bc99428585c199fed5` |
| `records/w3/labs_w3_records.json` | `2fc59ff488a4fb635810f2c8b05ee7f616814f0d4946504b4499a6c1b01dd29a` |

---

## Gate-by-Gate Audit Summary

### Gate 1 — Live External Scoreboard (Dec 2, 2026): **PASS**
- Independently cross-checked all 14 lengths (`318, 328, 334, 336, 337, 338, 344, 346, 355, 356, 360, 361, 388, 391`) against Dimitrov (*arXiv:2206.12070*) and `2016/2018-labs-skew.txt`.
- **14/14** strictly beat live 2026 published energy `E_new < E_live_record` (deltas `-16` to `-728`).

### Gate 2 — Independent From-Scratch Brute-Force + Neg Controls + Parity: **PASS**
- `verify_labs_independent.py` verified **14/14 PASS** exact integer `E(S)` (confirming `N=355` and `N=361` are skew-symmetric), **5/5 adversarial negative controls** per witness (`70/70`), and **14/14 bit-exact parity** with `LabsWorldRecordsW3.lean`.

### Gate 3 — Zero-Mathlib Semantic Lean 4.36.0 on Spark: **PASS**
- `LabsWorldRecordsW3.lean` (`102` lines) compiled on Spark `Lean 4.36.0` (`flock /tmp/frontier8h_lean.lock nice -n 19 ~/.elan/bin/lean -j 1`): `EXIT_CODE=0`, 0 forbidden code tokens, 0 Mathlib, 20 theorems (14 records + 6 literal `neg_ctrl_*`), **0 axioms** on all 20.

### Gate 4 — `omega-inspector` + Pure-OM Purity: **PASS**
- All 3 `.om` files `omega-inspector --strict` `rc=0, verdict=CLEAN, reg_over=0`; zero C/CUDA/Python.

### Gate 5 — Live 48-SM GB10 Silicon Telemetry Honesty: **PASS**
- Paired `CLAIM`/`RELEASE` on slice `0x08000000`, PID 105072 untouched, verbatim Spark-vs-Mac SHA-256 parity, HMMA `diffs=0` (`payload_bytes` up to `788480`), `fault=0x00000000`, `XID_DELTA=0`, `FULL_WORKLOAD_GPU_PASS`, `receipt-lint-cli.js check RECEIPT_W3.md` -> `errorCount: 0`.

### Gate 6 — Routing: **CLEARED -> `@publisher`**
