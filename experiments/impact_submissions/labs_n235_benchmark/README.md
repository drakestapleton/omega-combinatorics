# Turnkey Submission Kit: LABS `N = 235` (`E = 3005`, `F = 9.1889`, Skew-Symmetric) + 7 Additional W5 Records

**Maintainer Target:** LABS Benchmark Maintainers (Janez Brest, Borko Bošković, Miroslav Dimitrov)  
**Author:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)  
**Zenodo Preprint & Archive (Paper #125):** [DOI 10.5281/zenodo.24748121](https://zenodo.org/records/24748121)  
**Lean 4.36.0 Proof:** `proofs/LabsWorldRecordsW5.lean` (`theorem wr_N235` through `theorem wr_N442`, 14 theorems, `6/6` `neg_ctrl_*`, **0 axioms**, `0 sorry`, `0 native_decide`, zero Mathlib)

## Standing-Table Comparison (Brest–Bošković `arXiv:2011.00068` & Dimitrov et al. `arXiv:2206.12070`)

| Length `N` | Prior Best `E` | My New `E` | `ΔE` | New Merit `F = N^2 / (2E)` | Skew-Symmetric |
|---:|---:|---:|---:|---:|:---:|
| **`235`** (Headline) | `3101` | **`3005`** | **`-96`** | **`9.1889`** (`> 9.18`) | **Yes** |
| `376` | `9708` | **`9524`** | `-184` | `7.4221` | No |
| `377` | `9668` | **`9388`** | `-280` | `7.5697` | **Yes** |
| `378` | `10037` | **`9621`** | `-416` | `7.4256` | No |
| `380` | `10286` | **`10118`** | `-168` | `7.1358` | No |
| `404` | `11610` | **`11590`** | `-20` | `7.0412` | No |
| `416` | `12276` | **`12196`** | `-80` | `7.0948` | No |
| `442` | `13797` | **`13781`** | `-16` | `7.0882` | No |
| **Total (8 records)** | — | — | **`-1,260`** | — | — |

## 3-Second Zero-Dependency Verification

```sh
shasum -a 256 -c SHA256SUMS.txt
python3 verify.py
```

`verify.py` (58 lines, Python 3 stdlib only, runs in `~0.02 s`) recomputes the exact integer sidelobe energy `E(S) = sum_{k=1}^{N-1} C_k^2`, merit factor `F(S) = N^2 / (2 E(S))`, and odd skew-symmetry for `N = 235` and all 8 records in `labs_w5_all8_witnesses.json`.

## Kit Contents

- `labs_n235_witness.txt` — Headline skew-symmetric `N = 235` binary spin witness (`0/1` encoding, `E = 3005`, `F = 9.1889`)
- `labs_w5_all8_witnesses.json` — All 8 W5 binary spin witnesses (`N in {235, 376, 377, 378, 380, 404, 416, 442}`) in both `0/1` and `+/-` formats
- `verify.py` — 58-line zero-dependency exact-integer Python 3 verifier (`~0.02 s`)
- `SUBMISSION_EMAIL.md` — Ready-to-send email to the LABS Benchmark Maintainers
- `SHA256SUMS.txt` — SHA-256 manifest for all kit files

- **Lean 4 Audit Details:** `#print axioms wr_N235` (`axioms: []`) (axiom-free, `0 sorry`, `0 native_decide`); `6/6` broken-model negative controls (`neg_ctrl_1_flip_bit0` .. `neg_ctrl_6_wrong_length` / `negative_controls`) formally refuted.
