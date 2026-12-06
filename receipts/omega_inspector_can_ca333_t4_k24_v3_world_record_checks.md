# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `can_ca333_t4_k24_v3_world_record`

- **Timestamp (UTC):** `2026-12-02T12:08:00Z`
- **Lean Proof:** `proofs/CanWorldRecordsW1.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `d7d1c6d77eb360288905cea2235512cb7caf6a89d43fb62d03dcaaa017a32bd2`
- **Capsule Digest:** `x0=0x77ab67320211c382`, `root=0x12c2a70c2b13e956`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":65,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/can_ca333_t4_k24_v3_world_record.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x77ab67320211c382","root_digest":"0x12c2a70c2b13e956"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Frontier 2 (`can-hunter`) Wave 1 (`CA(333; 4, 24, 3) < 337`)

- **Audited Artifact:** Strictly Beaten Live-2026 Covering Array World Record **`CA(333; 4, 24, 3)`** vs live `CAN(4, 24, 3) <= 337` (`-4` rows, **860,706 / 860,706** 4-way interactions covered)
- **Hunter Directory (Mac, read-only):** `/Users/drakestapleton/workspace/omega-principia/experiments/frontier_8h_can/`
- **Hunter Directory (Spark, read-only):** `/home/drakestapleton/work/frontier-8h/can/`
- **Auditor:** `verifier` (independent 6-gate adversarial audit, ZERO Wolfram)
- **Timestamp (UTC):** `2026-12-02T11:52:00Z`
- **Overall Verdict:** **6/6 PASS — CLEARED FOR `@publisher` PROMOTION & LIVE ZENODO PUBLICATION**

---

## Pinned SHA-256 Manifest (Verbatim Mac <-> Spark Parity Verified)

| Artifact | SHA-256 (Mac == Spark) |
|---|---|
| `records/w1/ca_4_24_3_N333.txt` | `048d03128e2688da347f041656153493576b5e0837c9885765ca3f22f8180bb5` |
| `lean/CanWorldRecordsW1.lean` | `46ecb065316b8828bb9bb094b36817e5f22276765092fd1d13f9cae136560934` |
| `receipts/w1_gb10_cert_verbatim.txt` | `bfbbadef6cee7293b180c089c7f315e85d160b9ac006e310e754c33b3ee1310c` |
| `receipts/W1_CAN_RECEIPT.md` (Mac) | `9a68808ab74d0e426b995c6be9180609adfde0ed7e3f34849f0bcba600a178f9` |
| `receipts/w1_can_receipt.json` (Mac) | `40750bacc15ea46f94ecb712ee29a19bf3b865463d43d1f21650ebc218f70184` |

---

## Gate-by-Gate Audit Summary

- **Gate 1 (Live 2026 Covering Array Tables):** PASS — independently verified `coveringarraytools.org` live build (commit `2b6a78d`, `2026-12-02`, DOI `10.5281/zenodo.24168008`) & `ca_table_20261202.csv:609`: live upper bound for `CAN(4, 24, 3)` is `337` (Colbourn / Torres-Jimenez CPHF 3-stage). `CA(333; 4, 24, 3)` strictly beats it by `-4` rows (`333 < 337`).
- **Gate 2 (Independent Exhaustive Verifier + Neg Controls + Parity):** PASS — `verify_can_independent.py` exhaustively checked all $\binom{24}{4} \cdot 3^4 = 10,626 \times 81 =$ **860,706 / 860,706** 4-way tuples (`0` missing), **5/5 adversarial negative controls REJECTED**, and **333/333 rows** verified bit-for-bit against `CanWorldRecordsW1.lean`.
- **Gate 3 (Zero-Mathlib Semantic Lean 4.36.0 on Spark):** PASS — `lean/CanWorldRecordsW1.lean` (`800` lines) compiled on Spark `Lean 4.36.0` (`flock /tmp/frontier8h_lean.lock nice -n 19 ~/.elan/bin/lean -j 1`): `EXIT_CODE=0`, 0 forbidden code tokens, 0 Mathlib, 20 theorems (`ca_333_4_24_3_covers_all : IsCoveringArray4 333 24 3 ca333_rows`, `ca_333_4_24_3_beats_live_2026 : 333 < 337`, + 6 literal `neg_ctrl_*` proving `¬ IsCoveringArray4` on dropped row, corrupted cell, constant col, duplicate col, out-of-alphabet, and `¬ 337 < 337`), all 28 `#print axioms` subset of `{propext, Classical.choice, Quot.sound}`.
- **Gate 4 (`omega-inspector` + Pure-OM Purity):** PASS — all 13 `.om` files in `experiments/frontier_8h_can/` pass `omega-inspector scan --strict --json` with `rc=0, verdict=CLEAN, reg_over=0`; zero C/CUDA/Python files.
- **Gate 5 (Live 48-SM GB10 Silicon Telemetry Honesty):** PASS — paired CLAIM/RELEASE lines 365–366, slice `0x0A000000`, PID 105072 untouched, verbatim Spark-vs-Mac SHA-256 parity, wall-clock guard verified (`dt = max(lres[0], host_ns)`), `peak_sm121_tflops=839.342`, `payload_bytes=524288`, `XID_DELTA=0`, `fault=0x00000000`, `FULL_WORKLOAD_GPU_PASS`, `receipt-lint-cli.js` 0 errors on both `W1_CAN_RECEIPT.md` and `w1_can_receipt.json`.
- **Gate 6 (Routing):** CLEARED -> `@publisher`.
