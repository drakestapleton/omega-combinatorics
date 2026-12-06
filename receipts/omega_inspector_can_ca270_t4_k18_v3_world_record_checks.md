# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `can_ca270_t4_k18_v3_world_record`

- **Timestamp (UTC):** `2026-12-02T12:44:00Z`
- **Lean Proof:** `proofs/CanWorldRecordsW2a.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `341645f56aae4cd98625767b7d88badced12138ff8186209224a81862110618b`
- **Capsule Digest:** `x0=0x522972b71b9ba557`, `root=0x72261ba491421904`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":65,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/can_ca270_t4_k18_v3_world_record.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x522972b71b9ba557","root_digest":"0x72261ba491421904"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Covering Arrays Frontier Wave 2a (`CA(270; 4, 18, 3) < 271` + 48-SM GB10)

- **Auditor:** `verifier` (Zero-Wolfram adversarial 6-gate audit)
- **Date:** `2026-12-02`
- **Verdict:** **6/6 PASS** (Cleared for `@publisher` — 21st dossier)
- **Target Lane:** `experiments/frontier_8h_can/` (Wave 2a: strictly beaten live-2026 ternary strength-4 covering array world record `CA(270; 4, 18, 3)` vs live `CAN(4, 18, 3) <= 271`, `-1` row, `247,860/247,860` 4-way interactions covered + `951.302 TFLOP/s` 512x-unrolled 768-warp GB10)

---

## Gate 1 — Live 2026 External Scoreboard (`coveringarraytools.org`): **PASS**
- Independently checked pinned `coveringarraytools.org` commit `2b6a78d` (`2026-12-02`, DOI `10.5281/zenodo.24168008`, `tables/ca_table_20261202.csv`):
  - `4,3,17,237` (`CAN(4, 17, 3) <= 237`)
  - `4,3,20,271` (`CAN(4, 20, 3) <= 271`, so live upper bound `CAN(4, 18, 3) <= 271`)
- `N = 270 < 271` strictly beats the live 2026 upper bound by **-1 row**.

## Gate 2 — Independent From-Scratch Exhaustive 4-Tuple Verifier + Neg Controls + Lean Parity: **PASS**
- Independent zero-dependency stdlib Python 3 exhaustive check directly on `records/w2/ca_4_18_3_N270.txt`:
  - Parsed `270 x 18` ternary matrix (`v = 3`).
  - All $\binom{18}{4} \cdot 3^4 = 3{,}060 \times 81 = \mathbf{247{,}860}$ 4-way tuples covered (`uncovered = 0`, `verdict = PASS`).
- **4/4 Adversarial Negative Controls Rejected:**
  - `drop_last_row`: `uncovered = 35` (REJECTED)
  - `zero_col0`: `uncovered = 36,720` (REJECTED)
  - `mutate_5cells_col0`: `uncovered = 322` (REJECTED)
  - `dup_col0_to_col1`: `uncovered = 6,480` (REJECTED)
- **Lean Witness Parity:** Bit-exact `270 x 18` match between `records/w2/ca_4_18_3_N270.txt` and `lean/CanWorldRecordsW2a.lean`.

## Gate 3 — Zero-Mathlib Semantic Lean 4.36.0 on Spark: **PASS**
- Executed via `audit_lean_spark.sh` (`flock /tmp/frontier8h_lean.lock nice -n 19 ~/.elan/bin/lean -j 1`, `task-510`):
  - **File:** `lean/CanWorldRecordsW2a.lean` (`SHA-256: 47e8d765eb10c966cf5b5e4594fbbc90e67c2adef7743d93dd595e43eb2e1279`)
  - **Forbidden code tokens:** `0` (`sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by`, `@[extern]`)
  - **Mathlib imports:** `0`
  - **Spark Lean 4.36.0 Exit Code:** `0`
  - **Theorems checked:** `29` theorems + `6` literal `neg_ctrl_*` negative controls (total `37` `#print axioms` declarations).
  - **Axioms:** All `37` declarations strictly subset of `{propext, Classical.choice, Quot.sound}` (`ca_270_4_18_3_beats_live_2026 : 270 < 271` uses **0 axioms**).
  - **Anti-toy semantic check:** Manually inspected all elaborated `#check` types (`ca_270_4_18_3_covers_all : IsCoveringArray4 270 18 3 caRows`, bitmask soundness lemmas, and 6 genuine `neg_ctrl_*` refutations).

## Gate 4 — `omega-inspector` + Pure-OM Purity: **PASS**
- `audit_om_inspector.sh experiments/frontier_8h_can`: all `18/18` `.om` files (including `can_cphf_collider.om`, `can_cphf_shrink.om`, `can_gb10_1pflop_w3.om`) `rc=0, verdict=CLEAN, reg_over=0`. Zero C/CUDA/Python files.

## Gate 5 — Live 48-SM GB10 Silicon Telemetry Honesty: **PASS**
- **Paired Spark `BOARD.md` CLAIM/RELEASE:** Verified (`2026-12-02T11:24:06Z`, slice `0x0A000000`, `w3_can_sm121_512u`).
- **Shared Daemon Safety:** PID `105072` untouched.
- **Verbatim Spark-vs-Mac Receipt Parity:** Exact SHA-256 match across `w2a_gb10_cert_verbatim.txt`, `w2a_lean_receipt.log`, and `ca_4_18_3_N270.txt`.
- **Fail-Closed Hardware Telemetry:** `peak_sm121_tflops = 951.302` (`0.951 PFLOP/s`), `total_tflops_executed = 606.930`, `payload_bytes = 524288`, `FULL_WORKLOAD_GPU_PASS`, `fault = 0x00000000`, `XID_DELTA = 0`.
- **Receipt Linter:** `receipt-lint-cli.js check W2A_CAN_RECEIPT.md w2a_can_receipt.json` -> `PASS files=2 errors=0 warnings=0`.

## Gate 6 — Pinned SHA-256 Artifact Manifest
| File | SHA-256 |
|---|---|
| `records/w2/ca_4_18_3_N270.txt` | `5c0099011d41c599130fa47114547e614197633010afe78d4ab09636c6105617` |
| `lean/CanWorldRecordsW2a.lean` | `47e8d765eb10c966cf5b5e4594fbbc90e67c2adef7743d93dd595e43eb2e1279` |
| `receipts/w2a_lean_receipt.log` | `5cc4580d0225d586e2562f38ac54ba1231e3d9c8e791a197facb636d9af8335e` |
| `receipts/w2a_gb10_cert_verbatim.txt` | `4bf6f88a58d97d4e962acfc5a43b5ebd2b2d95ba75970a58b736400784e3f9af` |
| `receipts/W2A_CAN_RECEIPT.md` | `7798233e7890013ab46ed462866e726e38b548e904cb38022a81ff0d36807035` |
| `receipts/w2a_can_receipt.json` | `e86f64249ad96f535c4bf18f9fbc4d0ffdb47bbbc4eb741f0ce65af39ebfde40` |
