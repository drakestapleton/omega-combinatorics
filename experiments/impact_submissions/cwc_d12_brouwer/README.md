# Turnkey Submission Kit: Three New `d = 12` Binary Constant-Weight Code Lower Bounds

**Maintainer Target:** Prof. Andries E. Brouwer (`win.tue.nl/~aeb/codes/Andw.html`)  
**Author:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)  
**Zenodo Preprint & Archive (Paper #112):** [DOI 10.5281/zenodo.24739033](https://zenodo.org/records/24739033)  
**Lean 4.36.0 Proof:** `proofs/BrouwerCwcWorldRecords.lean` (69 declarations, `0 sorry`, `0 native_decide`, `5/5` broken-model negative controls refuted)

## Standing-Table Comparison (`Andw.html`, fetched Dec 1, 2026)

| Parameter `A(n, d, w)` | Live `Andw.html` LB | Upper Bound | My New Record | Gain |
|---|---:|---:|---:|---:|
| `A(30, 12, 15)` | `302` (`sb`) | `894` (`Po`) | **`304`** | **`+2`** |
| `A(32, 12, 13)` | `434` | `1497` (`Po`) | **`435`** | **`+1`** |
| `A(32, 12, 15)` | `629` | `2511` (`L`) | **`630`** | **`+1`** |

## 3-Second Zero-Dependency Verification

```sh
shasum -a 256 -c SHA256SUMS.txt
python3 verify.py
```

`verify.py` (45 lines, Python 3 stdlib only, runs in `~0.02 s`) checks every single one of the `1,369` binary codewords for exact length `n`, exact Hamming weight `w`, uniqueness, and exact pairwise Hamming distance `>= 12` across all `338,586` unordered codeword pairs.

## Kit Contents

- `A_30_12_15_M304.txt` — 304 binary codewords (`n=30, d=12, w=15`)
- `A_32_12_13_M435.txt` — 435 binary codewords (`n=32, d=12, w=13`)
- `A_32_12_15_M630.txt` — 630 binary codewords (`n=32, d=12, w=15`)
- `verify.py` — 45-line zero-dependency standalone Python 3 verifier (`~0.02 s`)
- `SUBMISSION_EMAIL.md` — Ready-to-send email to Prof. Andries Brouwer
- `SHA256SUMS.txt` — SHA-256 manifest for all kit files

- **Lean 4 Audit Details:** `#print axioms` (`axioms: [propext, Classical.choice, Quot.sound]`) (`0 sorry`, `0 native_decide`); `5/5` broken-model negative controls (`negative_controls`) formally refuted.

## Consolidated Companion Record: Nine New d=4 Lower Bounds (Paper #78)
To avoid sending two separate submissions, please also note my companion archive of nine Lean-certified `A(n, 4, w)` lower bounds (Zenodo DOI `10.5281/zenodo.24735862`, `https://zenodo.org/records/24735862`):
- `A(25,4,12) >= 231,654` (+100), `A(26,4,12) >= 402,372` (+231), `A(27,4,10) >= 334,992` (+124)
- `A(27,4,12) >= 686,332` (+105), `A(27,4,13) >= 791,677` (+141), `A(28,4,9) >= 263,089` (+81)
- `A(28,4,10) >= 509,014` (+16), `A(28,4,12) >= 1,167,971` (+16), `A(28,4,13) >= 1,421,001` (+81)
