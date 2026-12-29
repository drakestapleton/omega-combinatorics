# Gold Standard Audit Dossier — Step 0 (`ext-consensus`)

- **Track:** Step 0 — Public Front-Door External-503 Root-Cause Fix + 5 Turnkey External Maintainer Submission Kits
- **Package Dir:** `/Users/drakestapleton/workspace/omega-principia/experiments/impact_submissions/`
- **Auditor:** `verifier`
- **Verdict:** **PASS (100% Independent Verification Cleared)**

---

## Part A — Public Front-Door External-503 Root-Cause Fix: PASS
- **Root Cause Independently Confirmed:** Pure-OM-2 `omega-edge-v3-pi` lacked RFC 8446 §4.1.4 `HelloRetryRequest` (HRR) and direct `secp256r1` (`0x0017`) `key_share`, causing TLS Fatal Alert 40 (`handshake_failure`) before headers on OpenSSL 3.5+ / Envoy PQ-first (`X25519MLKEM768:X25519`) and `P-256` clients.
- **Independent Live Verification (`OpenSSL 3.6.3`, 2026-12-02):**
  - `www.aienos.com:443`: `X25519` PASS, `P-256` PASS, `X25519MLKEM768:X25519` (HRR) PASS (`TLSv1.3, TLS_CHACHA20_POLY1305_SHA256`).
  - public TLS edge: `X25519` PASS, `P-256` PASS, `X25519MLKEM768:X25519` (HRR) PASS (`TLSv1.3, TLS_CHACHA20_POLY1305_SHA256`).
  - Live `https://www.aienos.com/library/` -> `HTTP 200` (`292,524 B`, `32 ms`), `https://github.com/drakestapleton/omega-principia` -> `HTTP 200` (`197,631 B`, `27 ms`).

## Part B — 5 Turnkey External Maintainer Submission Kits: 5/5 PASS
All 5 kits verified independently via `shasum -a 256 -c SHA256SUMS.txt` (`OK`), line counts (`< 100` lines each), zero-dep Python 3 execution (`< 3s` each), sole-author voice (`0` editorial `we`/`our`/`us` hits across 11 Markdown files), `omega-receipt-lint check` (`0` errors, `0` warnings), and live HTTP 200 on all 6 Zenodo DOIs:

| # | Kit | Standing Target | `verify.py` Lines | Runtime | Verified Result | Live Zenodo URL |
|---|---|---|---:|---:|---|---|
| 1 | `qec_101_68_7_codetables` | Markus Grassl (`codetables.de`) | 87 | `0.856s` | `[[101,68,7]]_2`: rank 33, comm OK, `4,545,304` distinct $w \le 3$ syndromes $\Rightarrow d \ge 7$ | `https://zenodo.org/records/24734160` (200) |
| 2 | `cwc_d12_brouwer` | Andries Brouwer (`Andw.html`) | 45 | `0.021s` | `A(30,12,15)>=304`, `A(32,12,13)>=435`, `A(32,12,15)>=630` (`1,369` codewords, `338,586` pairs) | `https://zenodo.org/records/24739033` (200) |
| 3 | `fmm_9x21x23_lille` | `fmm.univ-lille.fr` | 63 | `1.178s` | `<9x21x23: 2486>` over $\mathbb{Z}[1/2]$ ($D=512$): all `18,896,409` Brent eqs exact (carry-free L1 bound checked) | `https://zenodo.org/records/24733821` (200) |
| 4 | `can_ca333_ca270_colbourn` | Charlie Colbourn (CAN Tables) | 50 | `0.056s` | `CA(333;4,24,3)` + `CA(270;4,18,3)`: `1,108,566` 4-way tuples covered (`0` missing) | `https://zenodo.org/records/24749025`, `24749963` (200) |
| 5 | `labs_n235_benchmark` | Brest / Bošković / Dimitrov | 58 | `0.022s` | `LABS N=235 E=3005 F=9.1889` skew + all 8 W5 records ($\Delta E = -1{,}260$) | `https://zenodo.org/records/24748121` (200) |
