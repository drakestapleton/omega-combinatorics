# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `labs_7_world_records_n528_586`

- **Timestamp (UTC):** `2026-12-02T12:08:00Z`
- **Lean Proof:** `proofs/LabsWorldRecordsW6.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `8c8f733ef9a34de78e07bfbd8cb02d565fcdb7e56172674c758a7afbfb17152d`
- **Capsule Digest:** `x0=0x9a9cd5b88355b6a1`, `root=0x9f4b71578151b530`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":36,"edges":61,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/labs_7_world_records_n528_586.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x9a9cd5b88355b6a1","root_digest":"0x9f4b71578151b530"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Frontier 1 (`labs-hunter`) Wave 6 (7 Direct Beats Over Oct 2026 `mdayan8/labs-continuation` at `N = 528..586`)

- **Audited Artifact:** 7 Strictly Beaten Oct-2026 `mdayan8/labs-continuation` LABS World Records (`N = 528, 532, 533 odd, 534, 582, 583 odd, 586`) via Pure-OM-2 exhaustive 2-flip local-minimum polish (`labs_grace_2flip.om`) + 768-warp GB10 `958.9 TFLOP/s`
- **Hunter Directory (Mac, read-only):** `/Users/drakestapleton/workspace/omega-principia/experiments/frontier_8h_labs/`
- **Hunter Directory (Spark, read-only):** `/home/drakestapleton/work/frontier-8h/labs/`
- **Auditor:** `verifier` (independent 6-gate adversarial audit, ZERO Wolfram)
- **Timestamp (UTC):** `2026-12-02T11:54:30Z`
- **Overall Verdict:** **6/6 PASS — CLEARED FOR `@publisher` PROMOTION & LIVE ZENODO PUBLICATION**

---

## Pinned SHA-256 Manifest (Verbatim Mac <-> Spark Parity Verified)

| Artifact | SHA-256 (Mac == Spark) |
|---|---|
| `LabsWorldRecordsW6.lean` | `bec8510d70b3773dc14875c26ca0ef88b4278cfa898c5397bceed6fcd29c98d9` |
| `RECEIPT_W6.md` | `1996b1457e5fabc5dd2c8523e8eede376cb1b7853525ad4b3052d39066119a05` |
| `records/w6/labs_w6_records.json` | `28a9599c30009fed2922066d841fde72f68a0cc579bc7cf0eb8256e56d132cf2` |

---

## Gate-by-Gate Audit Summary

- **Gate 1 (Live 2026 Scoreboard):** PASS — all 7/7 strictly beat Oct 2026 `mdayan8/labs-continuation` (`mdayan8_all_best.tsv` exact match: `528: 19748<19840`, `532: 21246<21278`, `533: 21366<21446`, `534: 21551<21647`, `582: 25551<25575`, `583: 25991<26023`, `586: 27181<27197`).
- **Gate 2 (Independent Exact Verifier + Neg Controls + Parity):** PASS — `verify_labs_independent.py` verified 7/7 exact integer `E(S)`, 5/5 neg controls each (`35/35`), and 7/7 bit-exact parity with `LabsWorldRecordsW6.lean`.
- **Gate 3 (Spark Lean 4.36.0):** PASS — `LabsWorldRecordsW6.lean` (`78` lines) `EXIT_CODE=0`, 0 forbidden code tokens, 0 Mathlib, 13 theorems (7 records + 6 literal `neg_ctrl_*`), **0 axioms** on all 13.
- **Gate 4 (Pure-OM Purity):** PASS — all 4 `.om` files (including `labs_grace_2flip.om` & 768-warp `labs_gb10_1pflop_omma.om`) `omega-inspector --strict` `rc=0, CLEAN, reg_over=0`; 0 C/CUDA/Python.
- **Gate 5 (Live GB10 Telemetry):** PASS — paired CLAIM/RELEASE on slice `0x08000000`, PID 105072 untouched, verbatim Spark-vs-Mac SHA-256 parity, 768-warp/256x-unrolled OMMA `peak_sm121_tflops=958.920` (`med=954.427`, `1108.3 TFLOP` executed, `XID_DELTA=0`), `receipt-lint-cli.js` 0 errors.
- **Gate 6 (Routing):** CLEARED -> `@publisher`.
