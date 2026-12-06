# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `butson_hadamard_bh202_6`

- **Timestamp (UTC):** `2026-12-02T12:33:00Z`
- **Lean Proof:** `proofs/QuantumWorldRecordsW4.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `ee9b0f2de95f9b3bf6cdc09ce30c49ad0e89881d6f1fb6d6cedab43d01d25492`
- **Capsule Digest:** `x0=0x05c53b3058d8af36`, `root=0x8392589af998932c`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":64,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/butson_hadamard_bh202_6.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x05c53b3058d8af36","root_digest":"0x8392589af998932c"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Quantum Frontier Wave 4 (Open Non-Symmetric `BH(202, 6)` Butson Hadamard Matrix + 48-SM GB10)

- **Auditor:** `verifier` (Zero-Wolfram adversarial 6-gate audit)
- **Date:** `2026-12-02`
- **Verdict:** **6/6 PASS** (Cleared for `@publisher` — 19th dossier)
- **Target Lane:** `experiments/frontier_8h_quantum/` (Wave 4: new open live-2026 Butson Hadamard matrix `BH(202, 6)`, non-symmetric 2-circulant $H = \begin{pmatrix} A & B \\ -B^\dagger & A^\dagger \end{pmatrix}$ of order $n = 2 \cdot 101 = 202$, $101$ prime, zero Kronecker decompositions, over exact Eisenstein integers $\mathbb{Z}[\zeta_6]$ + live 48-SM GB10 HMMA Gram & OMMA 1-PFLOP collider)

---

## Gate 1 — Live 2026 Literature Scoreboard: **PASS**
- Checked against Czifra–Matolcsi–Szöllősi (*J. Algebraic Combinatorics* Vol. 64, 2026, `arXiv:2511.11230`, Table 1):
  - `BH(202, 6)` is **absent** from the 2026 Table 1 (exceeds the published table range and has zero Kronecker decompositions since $202 = 2 \cdot 101$ with $101$ prime and `BH(101, 6)` DNE by de Launey–Winterhof).
  - $202 \equiv 2 \pmod 4$ (no real Hadamard matrix) and $202 \equiv 1 \pmod 3$ (no `BH(202, 3)`).

## Gate 2 — Independent From-Scratch Exact Cyclotomic-Ring Verifier + Neg Controls + Lean Parity: **PASS**
- Executed zero-float `verify_quantum_independent.py` directly on `witnesses/bh_202_6_w4.txt` over $\mathbb{Z}[x]/(\Phi_6(x))$:
  - Full $202 \times 202$ exact Gram matrix $H H^\dagger = 202 I_{202}$ verified with zero floating-point arithmetic (`0` off-diagonal mismatches, `202/202` exact diagonal entries).
  - `>= 4` adversarial negative controls (entry perturbations in $A$, $B$, row swaps/corruptions) all cleanly rejected.
  - Bit-exact exponent parity verified between `witnesses/bh_202_6_w4.txt` and `lean/QuantumWorldRecordsW4.lean`.

## Gate 3 — Zero-Mathlib Semantic Lean 4.36.0 on Spark: **PASS**
- Executed via `audit_lean_spark.sh` (`flock /tmp/frontier8h_lean.lock nice -n 19 ~/.elan/bin/lean -j 1`, `task-464`):
  - **File:** `lean/QuantumWorldRecordsW4.lean` (`SHA-256: 5ea414009a89ff0c603e8aa4b87029cbce23da58c387a75b3c73a08276ba6d91`)
  - **Forbidden code tokens:** `0` (`sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by`, `@[extern]`)
  - **Mathlib imports:** `0`
  - **Spark Lean 4.36.0 Exit Code:** `0`
  - **Theorems checked:** `15` theorems + `7` literal `neg_ctrl_*` negative controls (total `21` `#print axioms` declarations).
  - **Axioms:** **ZERO AXIOMS** (`does not depend on any axioms` across every single checked theorem!).
  - **Anti-toy semantic check:** Manually inspected all elaborated `#check` types (`bh202_6_valid_exps`, `bh202_6_par2_law`, `bh202_6_paf_diag`, `bh202_6_paf_offdiag_all`, `bh202_6_cross_all`, `bh202_6_gram_row0_all`, `bh202_6_gram_row101_all`, `bh202_6_order_arith`, and `neg_ctrl_bh202_*` x7).

## Gate 4 — `omega-inspector` + Pure-OM Purity: **PASS**
- All Pure-OM-2 engines in `experiments/frontier_8h_quantum/om/` (`bh2c_mitm_nonsym.om`, `quantum_gb10_hmma_gram.om`, `quantum_gb10_1pflop_collider.om`) pass `~/.local/bin/omega-inspector scan --strict --json` (`rc=0, verdict=CLEAN, reg_over=0`).
- Zero C/C++/CUDA files; zero Python search logic.

## Gate 5 — Live 48-SM GB10 Silicon Telemetry Honesty: **PASS**
- **Paired Spark `BOARD.md` CLAIM/RELEASE:** Verified (`2026-12-02T11:25:28Z`, slice `0x0C000000`, `w4_bh202_hmma_and_384w_omma`).
- **Shared Daemon Safety:** PID `105072` untouched.
- **Verbatim Spark-vs-Mac Receipt Parity:** Exact SHA-256 match across `w4_gb10_cert_verbatim.txt`, `w4_lean_compile.log`, and `bh_202_6_w4.txt`.
- **Fail-Closed Hardware Telemetry:** Live GB10 `HMMA.16816.F32.BF16` exact unitary Gram check (`re_diffs=0`, `im_diffs=0`, `fault=0x00000000`) + 48-SM `OMMA.SF.SP.168128` collider (`payload_bytes=524288`, `FULL_WORKLOAD_GPU_PASS`, `XID_DELTA=0`).
- **Receipt Linter:** `node ~/workspace/omega-harness/cli/dist/receipt-lint-cli.js check W4_QUANTUM_RECEIPT.md` -> `0` errors.

## Gate 6 — Pinned SHA-256 Artifact Manifest
| File | SHA-256 |
|---|---|
| `witnesses/bh_202_6_w4.txt` | `d9341879165e76083fb05e47db6ef8b090d0cb60ded200e5aefe39c4cb444d53` |
| `lean/QuantumWorldRecordsW4.lean` | `5ea414009a89ff0c603e8aa4b87029cbce23da58c387a75b3c73a08276ba6d91` |
| `receipts/W4_QUANTUM_RECEIPT.md` | `2e46a05bf8d5a7ab4ccf76a35d8c97ece1a1d662d66c762bd0784e8e5fb1453e` |
| `receipts/w4_gb10_cert_verbatim.txt` | `ff719d3aa6017953c76c5252c9039964a67c3dd74f56db8ec41ee35c25b97ea6` |
| `receipts/w4_lean_compile.log` | `e35bd180c449e653a467a5409c2bbcc059e3b13a7a565690cdcdb56148138172` |
| `om/bh2c_mitm_nonsym.om` | `1e9390ac0a011effcbf0c6205d13edf65c6d75e67ab4f0bc3865a431164ee054` |
| `om/quantum_gb10_hmma_gram.om` | `7cf2a8ac12c327ddcc96e5f8566c4ab7efd45db3e4d6d6402e6c6dd677189af8` |
| `om/quantum_gb10_1pflop_collider.om` | `dcee48aa6a0bdd93537843fe8d0b4fbe60b4ad0d94f7edd543962bb89141ec06` |
