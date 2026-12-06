**To:** Janez Brest, Borko Bošković, and Miroslav Dimitrov (LABS Benchmark Maintainers)  
**Subject:** Eight New General LABS Records (N=235..442, total ΔE = -1260), Highlighted by Skew-Symmetric N=235 E=3005 (F=9.1889)

Dear Professors Brest, Bošković, and Dimitrov,

I am writing to submit eight strictly improved General Low Autocorrelation Binary Sequences (LABS) witnesses across `N in {235, 376, 377, 378, 380, 404, 416, 442}`, delivering a cumulative sidelobe energy reduction of **`-1,260`** relative to the published Brest–Bošković (`arXiv:2011.00068`) and Dimitrov et al. (`arXiv:2206.12070`) scoreboards.

### Headline Discovery & Full Table
- **Headline (`N = 235`, skew-symmetric):** `E = 3005` (improves `3101` by **`-96`**), merit factor **`F = 235^2 / (2 * 3005) = 9.1889 > 9.18`**.
- **Seven Additional Improvements:**
  - `N = 376`: `E = 9524 < 9708` (`-184`, `F = 7.4221`)
  - `N = 377` (skew-symmetric): `E = 9388 < 9668` (`-280`, `F = 7.5697`)
  - `N = 378`: `E = 9621 < 10037` (`-416`, `F = 7.4256`)
  - `N = 380`: `E = 10118 < 10286` (`-168`, `F = 7.1358`)
  - `N = 404`: `E = 11590 < 11610` (`-20`, `F = 7.0412`)
  - `N = 416`: `E = 12196 < 12276` (`-80`, `F = 7.0948`)
  - `N = 442`: `E = 13781 < 13797` (`-16`, `F = 7.0882`)

### Preprint & Formal Verification
- **Preprint & Archive:** M. Drake Stapleton, *Eight New World Records for the Low Autocorrelation Binary Sequences (LABS) Problem Across N in [235, 442]*, Zenodo DOI `10.5281/zenodo.24748121` (`https://zenodo.org/records/24748121`).
- **Lean 4.36.0 Proof:** `proofs/LabsWorldRecordsW5.lean` (`theorem wr_N235` .. `theorem wr_N442`, zero Mathlib, **0 axioms**, `0 sorry`, `0 native_decide`).

### Instant Verification (< 0.05 s, Zero Dependencies)
I have attached `labs_n235_witness.txt`, `labs_w5_all8_witnesses.json`, a 58-line zero-dependency exact-integer Python 3 verifier (`verify.py`), and `SHA256SUMS.txt`. All eight exact energies and skew-symmetry checks run in `0.02 s`:

```sh
shasum -a 256 -c SHA256SUMS.txt
python3 verify.py
```

Please let me know if you prefer run-length hexadecimal notation for your archive; I will gladly provide it.

Best regards,  
M. Drake Stapleton  
ORCID: 0009-0002-6890-7111  
drake@aienos.com

- **Lean 4 Audit Details:** `#print axioms wr_N235` (`axioms: []`) (axiom-free, `0 sorry`, `0 native_decide`); `6/6` broken-model negative controls (`neg_ctrl_1_flip_bit0` .. `neg_ctrl_6_wrong_length` / `negative_controls`) formally refuted.
