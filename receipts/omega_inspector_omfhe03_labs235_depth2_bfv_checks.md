# Verbatim `omega-inspector` & 6-Gate Adversarial Verification Receipt — `omfhe03_labs235_depth2_bfv`

- **Timestamp (UTC):** `2026-12-02T11:49:00Z`
- **Lean Proof:** `proofs/OmfheLabs235Law.lean`
- **3-Node Bit-Exact `.omp` SHA-256 (MacBook == Spark == Pi 5 hub):** `4d5d3ed579a58f563adae81efcd8c59f5a939965b6fda1d780b272e8313f3bef`
- **Capsule Digest:** `x0=0x5fa0828ad6ccf116`, `root=0x90fa03f61d0dd2fa`
- **1-Bit Tamper Control (byte 192 flip):** `verify-capsule rc=61`, fail-closed publisher `rc=61`
- **LaTeX Typesetting (`tectonic`):** `OVERFULL_HBOX: 0`, strict sole-author first-person singular (`I`/`my`/`me`, zero `we`/`our`/`us`)

## 1. `omega-inspector scan --strict --json`

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":37,"edges":62,"max_regs":12,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

```json
{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":4,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}
```

## 2. `omega-inspector verify-capsule paper/omfhe03_labs235_depth2_bfv.omp`

```json
{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x5fa0828ad6ccf116","root_digest":"0x90fa03f61d0dd2fa"}
```

## 3. Verbatim Adversarial 6-Gate Audit Dossier (`@verifier`)

# Adversarial 6-Gate Audit Dossier — Frontier 4 (`zk-hunter`) Wave 6 (`OMFHE03` — Blind Encrypted LABS `N=235, E=3005, F=9.1889` Depth-2 BFV)

- **Audited Artifact:** OMFHE03 — Blind Encrypted Homomorphic LABS Autocorrelation & Depth-2 Palindromic Energy Identity (`[X^468] C(X)^2 = (235^2 + 2*3005) mod 257 = 69`) under HES v1.1 128-Bit $N=4096$ RLWE/BFV
- **Hunter Directory (Mac, read-only):** `/Users/drakestapleton/workspace/omega-principia/experiments/frontier_8h_zk/`
- **Hunter Directory (Spark, read-only):** `/home/drakestapleton/work/frontier-8h/zk/`
- **Auditor:** `verifier` (independent 6-gate adversarial audit, ZERO Wolfram)
- **Timestamp (UTC):** `2026-12-02T11:45:00Z`
- **Overall Verdict:** **6/6 PASS — CLEARED FOR `@publisher` PROMOTION & LIVE ZENODO PUBLICATION**

---

## Pinned SHA-256 Manifest (Verbatim Mac <-> Spark Parity Verified)

| Artifact | SHA-256 (Mac == Spark) |
|---|---|
| `omfhe03_labs235_bfv.om` | `9ad2cfcf27b8dabbdebdb95d7df57a469aaba1edeaafe9556451e320b03baf49` |
| `omfhe03_gb10_1pflop.om` | `bbd0d06e849ca8476c27c4aa6f283bad6a5b9553c6d75503fa29d54612057a2f` |
| `OmfheLabs235Law.lean` | `3149b568dbf125b65ff976cd8fb02eb0bbde3182fd9bccc41d580891326f4693` |
| `omfhe03_labs235_witness.bin` | `e640ab248cec06bf839e76b49e21966aded1f6899d5feecabb0a4498d49adbe6` |
| `omfhe03_gb10_receipt.log` | `2c4f7b5d1b2a5431823140699ba52a0c09e53f15e96bc700a1b842f73d14803a` |
| `omfhe03_lean_receipt.log` | `f174c6cdeb3f57b1202a310f83b13cc6f757b5be4bc86c696c03aa05097aaf7a` |
| `omfhe03_spark_receipt.log` | `fc991db68bc568149d67722fd1c07e9b5ee35e0a6a33d1ea4dba09503c4b8eb0` |
| `omfhe03_wave6_receipt.json` (Mac) | `9d1a084a482829ac02d1bdddfc2ef317be79681bdf4bd7647dfee80da17db2bb` |

---

## Gate-by-Gate Audit Summary

- **Gate 1 (HES v1.1 128-Bit Floor + Live LABS Record):** PASS ($N=4096$, Depth 2, $\log_2(Q)=107.9935 \le 109.0$; LABS `N=235 E=3005 < 3101`, `F=9.1889 > 9.18` verified against Brest–Bošković `arXiv:2011.00068`).
- **Gate 2 (Independent Exact Binary Verifier + Neg Controls + Parity):** PASS — verified raw 294,912B `omfhe03_labs235_witness.bin`: **0/4096** mismatches on exact Depth-2 palindromic square `C(X)^2 mod (X^4096+1, 257)`, `[X^468] = 69 == (235^2 + 2*3005) mod 257`, bit-exact parity of `labs_w5_N235.txt` with `OmfheLabs235Law.lean`.
- **Gate 3 (Spark Lean 4.36.0):** PASS — `OmfheLabs235Law.lean` (`147` lines) `EXIT_CODE=0`, 0 forbidden code tokens, 0 Mathlib, 15 theorems (`labs235_energy_exact`, `labs235_beats_live_record`, `labs235_depth2_middle_coeff_exact`, `palindromic_middle_law`, `omfhe03_clears_hes128`, + 7 literal `neg_ctrl_*`), all 30 `#print axioms` subset of `{propext, Classical.choice, Quot.sound}`.
- **Gate 4 (Pure-OM Purity):** PASS — both `.om` files `omega-inspector --strict` `rc=0, CLEAN, reg_over=0`; 0 C/CUDA/Python.
- **Gate 5 (Live GB10 Telemetry):** PASS — paired CLAIM/RELEASE lines 367–368, slice `0x0E000000`, PID 105072 untouched, verbatim Spark-vs-Mac SHA-256 parity, 768-warp/256x-unrolled 48-SM OMMA `peak_sm121_tflops=965.164`, `payload_bytes=524288`, `XID_DELTA=0`, `fault=0x0`, `receipt-lint-cli.js` 0 errors.
- **Gate 6 (Routing):** CLEARED -> `@publisher`.
