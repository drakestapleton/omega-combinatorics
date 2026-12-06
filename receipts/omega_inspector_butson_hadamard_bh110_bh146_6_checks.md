# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `butson_hadamard_bh110_bh146_6`

- **Timestamp (UTC):** `2026-12-02T12:44:00Z`
- **Lean Proof:** `proofs/QuantumWorldRecordsW3.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `22d345d43430fcd024eb775579a603836247f4faecfa748a79cdd2b5d9322a7e`
- **Capsule Digest:** `x0=0xa13d8dc274333ebf`, `root=0xd096f488e15c4175`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":64,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/butson_hadamard_bh110_bh146_6.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xa13d8dc274333ebf","root_digest":"0xd096f488e15c4175"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Quantum Frontier Wave 3 (Open `BH(110, 6)` & Independent Pure-OM-2 Certification of `BH(146, 6)` + 48-SM GB10)

- **Auditor:** `verifier` (Zero-Wolfram adversarial 6-gate audit)
- **Date:** `2026-12-02`
- **Verdict:** **6/6 PASS** (Cleared for `@publisher` — 20th dossier; passed after `#64` Gate 1 literature-attribution fix in `#66`)
- **Target Lane:** `experiments/frontier_8h_quantum/` (Wave 3: new open live-2026 non-symmetric 2-circulant `BH(110, 6)` + accurately attributed independent Pure-OM-2 construction & zero-axiom Lean 4 / live GB10 `160x160x160` HMMA certification of `BH(146, 6)`)

---

## Gate 1 — Live 2026 Literature Scoreboard: **PASS**
- Re-audited after `#64` bounce fix (`#66`, `W3_QUANTUM_RECEIPT.md` SHA `d1f2917528e7033313e64fd59b4fc969016a3cb606b1c3215200ed22eaeb5766`):
  - **`BH(110, 6)`:** New open live-2026 order (absent from Czifra–Matolcsi–Szöllősi 2026 `arXiv:2511.11230` Table 1; zero Kronecker decompositions since $110 = 2 \cdot 5 \cdot 11$ and `BH(5,6)`, `BH(11,6)`, `BH(55,6)` DNE by de Launey–Winterhof; $110 \equiv 2 \pmod 4$, $110 \equiv 2 \pmod 3$).
  - **`BH(146, 6)`:** Accurately attributed alongside Czifra–Matolcsi–Szöllősi (*J. Algebraic Combinatorics* Vol. 64, 2026, `arXiv:2511.11230`, Table 1) as an independent Pure-OM-2 non-symmetric 2-circulant rediscovery with zero-axiom Lean 4.36.0 & live GB10 `160x160x160` BF16 HMMA certification.

## Gate 2 — Independent From-Scratch Exact Cyclotomic-Ring Verifier + Neg Controls + Lean Parity: **PASS**
- Zero-float `verify_quantum_independent.py` over $\mathbb{Z}[x]/(\Phi_6(x))$ passed on both `witnesses/bh_110_6_w3.txt` ($110 \times 110$, `0` mismatches) and `witnesses/bh_146_6_w3.txt` ($146 \times 146$, `0` mismatches).
- `>= 4` adversarial negative controls per witness rejected; bit-exact exponent parity with `lean/QuantumWorldRecordsW3.lean`.

## Gate 3 — Zero-Mathlib Semantic Lean 4.36.0 on Spark: **PASS**
- Executed via `audit_lean_spark.sh` (`flock /tmp/frontier8h_lean.lock nice -n 19 ~/.elan/bin/lean -j 1`, `task-491`):
  - **File:** `lean/QuantumWorldRecordsW3.lean` (`SHA-256: c45b5d0fc8164182c6c6d6249400f69593fdf1faae18beda98dd096bc8b2d013`)
  - **Forbidden code tokens:** `0` (`sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by`, `@[extern]`)
  - **Mathlib imports:** `0`
  - **Spark Lean 4.36.0 Exit Code:** `0`
  - **Theorems checked:** `24` theorems + `8` literal `neg_ctrl_*` negative controls (total `30` `#print axioms` declarations).
  - **Axioms:** **ZERO AXIOMS** (`does not depend on any axioms` across all 30 checked declarations!).
  - **Anti-toy semantic check:** Manually inspected all elaborated `#check` types for both `BH(110, 6)` and `BH(146, 6)` (`paf_diag`, `paf_offdiag_all`, `cross_all`, `gram_row0_all`, `gram_row55/73_all`, `nonsymmetric`, and 8 genuine `neg_ctrl_*` controls).

## Gate 4 — `omega-inspector` + Pure-OM Purity: **PASS**
- All Pure-OM-2 engines (`bh2c_mitm_nonsym.om`, `quantum_gb10_hmma_gram.om`, `quantum_gb10_1pflop_collider.om`) pass `~/.local/bin/omega-inspector scan --strict --json` (`rc=0, verdict=CLEAN, reg_over=0`). Zero C/CUDA/Python discovery.

## Gate 5 — Live 48-SM GB10 Silicon Telemetry Honesty: **PASS**
- **Paired Spark `BOARD.md` CLAIM/RELEASE:** Verified (`2026-12-02T11:04:41Z`, slice `0x0C000000`, `w3_bh110_bh146_hmma_and_384w_omma`).
- **Shared Daemon Safety:** PID `105072` untouched.
- **Fail-Closed Hardware Telemetry:** Live GB10 `HMMA.16816.F32.BF16` exact Gram on `BH(110, 6)` (`re_diffs=0, im_diffs=0, neg_ctrl_diffs=1540`) and `BH(146, 6)` (`re_diffs=0, im_diffs=0, neg_ctrl_diffs=10512`), plus 48-SM `OMMA.SF.SP.168128` collider (`payload_bytes=524288`, `peak_sm121_tflops=876.264`, `total_tflops_executed=494.780`, `FULL_WORKLOAD_GPU_PASS`, `fault=0x00000000`, `XID_DELTA=0`).
- **Receipt Linter:** `node ~/workspace/omega-harness/cli/dist/receipt-lint-cli.js check W3_QUANTUM_RECEIPT.md` -> `PASS files=1 errors=0 warnings=0`.

## Gate 6 — Pinned SHA-256 Artifact Manifest
| File | SHA-256 |
|---|---|
| `witnesses/bh_110_6_w3.txt` | `4195e78bccaa9f83b069bd48c35bafab8419461e6bb782e0f63514b801f84f92` |
| `witnesses/bh_146_6_w3.txt` | `b5456af42da61c4e45e7d9a0019f187b9b3ec5b56fb6980a3a365bc370f12bcb` |
| `lean/QuantumWorldRecordsW3.lean` | `c45b5d0fc8164182c6c6d6249400f69593fdf1faae18beda98dd096bc8b2d013` |
| `receipts/W3_QUANTUM_RECEIPT.md` | `d1f2917528e7033313e64fd59b4fc969016a3cb606b1c3215200ed22eaeb5766` |
| `receipts/w3_gb10_cert_verbatim.txt` | `811b85b44305189593e0584f69ebd2034d76175ce56003677a56a93a03a1ffc9` |
| `receipts/w3_lean_compile.log` | `a557a0415c267ca26ab2ef87423f88a93baa0b58c9dc68cff0ef738c5a06fc37` |
| `om/bh2c_mitm_nonsym.om` | `4f00619d5576c2f5e9db509338bbae7ff8a9f860dac6cbc6dd3615bc19d65111` |
| `om/quantum_gb10_hmma_gram.om` | `2e2138538e2defe3800140cae91b081a83cb84867f09f217bcc68eb2c8a55ab5` |
| `om/quantum_gb10_1pflop_collider.om` | `d81335a664f7eaeedca4116917e42b44536b7c31fbfd612488ec392416759371` |
