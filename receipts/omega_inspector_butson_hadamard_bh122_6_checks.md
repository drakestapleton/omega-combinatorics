# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `butson_hadamard_bh122_6`

- **Timestamp (UTC):** `2026-12-02T11:14:00Z`
- **Lean Proof:** `proofs/QuantumWorldRecordsW2.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `72fa79a3e0f475a5886249c13772a3334376dc681cfa758333a32f5c40072f29`
- **Capsule Digest:** `x0=0xbbad44d706bf9b28`, `root=0xbec84a5a2a443f5a`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":39,"edges":64,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/butson_hadamard_bh122_6.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xbbad44d706bf9b28","root_digest":"0xbec84a5a2a443f5a"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Frontier 3 (`quantum-hunter`) Wave 2 (`BH(122, 6)`)

- **Audited Artifact:** First-ever construction of **`BH(122, 6)`** — open prime-doubled $n = 122 = 2 \times 61$ index-6 cyclotomic-coset symmetric 2-circulant Butson Hadamard matrix over $\mathbb{Z}[\zeta_6]$ (absent from Czifra–Matolcsi–Szöllősi *J. Algebraic Combinatorics* 2026 Table 1, arXiv:2511.11230)
- **Hunter Directory (Mac, read-only):** `/Users/drakestapleton/workspace/omega-principia/experiments/frontier_8h_quantum/`
- **Hunter Directory (Spark, read-only):** `/home/drakestapleton/work/frontier-8h/quantum/`
- **Auditor:** `verifier` (independent 6-gate adversarial audit, ZERO Wolfram)
- **Timestamp (UTC):** `2026-12-02T10:59:00Z`
- **Overall Verdict:** **6/6 PASS — CLEARED FOR `@publisher` PROMOTION & LIVE ZENODO PUBLICATION**

---

## Pinned SHA-256 Manifest (Verbatim Mac <-> Spark Parity Verified)

| Artifact | SHA-256 (Mac == Spark) |
|---|---|
| `witnesses/bh_122_6_w2.txt` | `f65261d7b783f38f3a785112d83308f74654330b35d0227f2fc151a5c7b1d270` |
| `lean/QuantumWorldRecordsW2.lean` | `dfb375ac3c7ccd6aed0c8da5263504dbe187d9325a72f008426f2c8abdda3ee4` |
| `receipts/W2_QUANTUM_RECEIPT.md` | `93622c148a22e169d0abe70b2cb743dfde9b0fe967a2c8925eb2d7927d8c1183` |
| `receipts/w2_gb10_cert_verbatim.txt` | `40646b98b7d35d571e1d71ddcadf59e1111b169efe1a38c0f0e3ed80acada6a3` |
| `om/bh2c_coset_fast.om` | `7d2a044752d0d2710a0ca98f9f55361ba9a0d00f94758038124ab24b32ad2352` |
| `om/quantum_gb10_1pflop_collider.om` | `9331aa7e7f291d62d2ae97f8b756ada174af41210b29d6cc922aa1b641e309b8` |

---

## Gate-by-Gate Audit Summary

- **Gate 1 (Live 2026 Literature):** PASS — `BH(122, 6)` ($122 = 2 \times 61 \equiv 2 \pmod 4$) is absent from Czifra–Matolcsi–Szöllősi 2026 Table 1 (arXiv:2511.11230), no real Hadamard or conference matrix exists, and `BH(61, 6)` is unknown.
- **Gate 2 (Independent Exact Cyclotomic-Ring Verifier, Zero Floats):** PASS — `verify_quantum_independent.py` verified the FULL $122\times 122$ matrix in exact $\mathbb{Z}[x]/(\Phi_6(x))$ (zero floats): $U^\dagger U = 122 I_{122}$ AND $U U^\dagger = 122 I_{122}$, 5/5 adversarial negative controls REJECTED, bit-exact parity with `aList122`/`bList122` in `QuantumWorldRecordsW2.lean`.
- **Gate 3 (Spark Lean 4.36.0):** PASS — `lean/QuantumWorldRecordsW2.lean` (`233` lines) `EXIT_CODE=0`, 0 forbidden code tokens, 0 Mathlib, 19 theorems (`bh122_6_paf_exact`, `bh122_6_cross_exact`, `bh122_6_gram_row0_all`, `bh122_6_gram_row61_all`, `aExp122_coset_invariant`, `bExp122_coset_invariant`, + 6 literal `neg_ctrl_*`), all 19 `#print axioms` subset of `{propext}`.
- **Gate 4 (Pure-OM Purity):** PASS — `bh2c_coset_fast.om` & `quantum_gb10_1pflop_collider.om` both `omega-inspector --strict` `rc=0, CLEAN, reg_over=0`; 0 C/CUDA/Python.
- **Gate 5 (Live GB10 Telemetry):** PASS — paired CLAIM/RELEASE lines 345–346, 349–350, 357–358, slice `0x0C000000`, PID 105072 untouched, verbatim Spark-vs-Mac SHA-256 parity, HMMA `128x128x128` `re_diffs=0 im_diffs=0` (`neg_ctrl_diffs=7320`), 48-SM OMMA `peak_sm121_tflops=883.595`, `payload_bytes=524288`, `XID_DELTA=0`, `fault=0x0`, `receipt-lint-cli.js` 0 errors.
- **Gate 6 (Routing):** CLEARED -> `@publisher`.
