**To:** Andries E. Brouwer (`aeb@cwi.nl` / `win.tue.nl/~aeb/codes/Andw.html`)  
**Subject:** Three New Constant-Weight Code Lower Bounds at d=12: A(30,12,15) >= 304, A(32,12,13) >= 435, A(32,12,15) >= 630

Dear Professor Brouwer,

I am writing to submit three improved lower bounds for your `Andw.html` binary constant-weight code tables at minimum distance `d = 12`:

- **`A(30, 12, 15) >= 304`** (improves `302` by `+2`; upper bound `894`)
- **`A(32, 12, 13) >= 435`** (improves `434` by `+1`; upper bound `1497`)
- **`A(32, 12, 15) >= 630`** (improves `629` by `+1`; upper bound `2511`)

Each code is constructed from an odd-weight or shortened coset of the extended dual `[32, 11, 12]` BCH code augmented by a compatible non-linear maximum-clique extension.

### Preprint & Formal Verification
- **Preprint & Archive:** M. Drake Stapleton, *Three New Lower Bounds on Binary Constant-Weight Codes at Minimum Distance d=12*, Zenodo DOI `10.5281/zenodo.24739033` (`https://zenodo.org/records/24739033`).
- **Lean 4.36.0 Proof:** `proofs/BrouwerCwcWorldRecords.lean` (zero Mathlib, 69 declarations, `0 sorry`, `0 native_decide`).

### Instant Verification (< 0.05 s, Zero Dependencies)
I have attached the three plain-text codeword files (`A_30_12_15_M304.txt`, `A_32_12_13_M435.txt`, `A_32_12_15_M630.txt`), a 45-line zero-dependency Python 3 verifier (`verify.py`), and `SHA256SUMS.txt`. All `1,369` codewords and all `338,586` unordered pairs can be verified locally in `0.02 s`:

```sh
shasum -a 256 -c SHA256SUMS.txt
python3 verify.py
```

Thank you for maintaining these canonical tables.

Best regards,  
M. Drake Stapleton  
ORCID: 0009-0002-6890-7111  
drake@aienos.com

- **Lean 4 Audit Details:** `#print axioms` (`axioms: [propext, Classical.choice, Quot.sound]`) (`0 sorry`, `0 native_decide`); `5/5` broken-model negative controls (`negative_controls`) formally refuted.
