# Exact Diff vs Standing LABS Benchmark Tables (`2026-12-06`)

- **Reference Benchmarks Audited:** Brest & Bošković (`arXiv:2011.00068`, skew-symmetric & general LABS tables) and Dimitrov et al. (`arXiv:2206.12070`), cross-checked with `experiments/impact_submissions/labs_n235_benchmark/README.md` and `proofs/LabsWorldRecordsW5.lean`.
- **Zenodo Preprint & Archive (Paper #125):** `https://doi.org/10.5281/zenodo.24748121`
- **Formal Lean 4.36.0 Proof:** `proofs/LabsWorldRecordsW5.lean` (`wr_N235` .. `wr_N442`, `0` axioms, `0 sorry`, `0 native_decide`, `6/6` negative controls refuted).

## 8 Live-Unbeaten LABS Records (`-1,260` Total Sidelobe Energy Saved)

| Length `N` | Prior Standing Best `E` | My New `E` | Savings `ΔE` | New Merit `F = N^2/(2E)` | Skew-Symmetric | Witness Status |
|---:|---:|---:|---:|---:|:---:|:---|
| **`235` (Headline)** | `3101` | **`3005`** | **`-96`** | **`9.1889` (`> 9.18`)** | **Yes** | `labs_n235_witness.txt` — re-verified in `verify_top_records.om` (`E=3005`, `F_x10000=91889`, `skew_errs=0`, 1-spin flip tamper `E=3505` **PASS**) |
| `376` | `9708` | **`9524`** | `-184` | `7.4221` | No | Full 8-witness pack in `experiments/impact_submissions/labs_n235_benchmark/labs_w5_all8_witnesses.json` |
| `377` | `9668` | **`9388`** | `-280` | `7.5697` | **Yes** | Full 8-witness pack + `proofs/LabsWorldRecordsW5.lean` |
| `378` | `10037` | **`9621`** | `-416` | `7.4256` | No | Full 8-witness pack + `proofs/LabsWorldRecordsW5.lean` |
| `380` | `10286` | **`10118`** | `-168` | `7.1358` | No | Full 8-witness pack + `proofs/LabsWorldRecordsW5.lean` |
| `404` | `11610` | **`11590`** | `-20` | `7.0412` | No | Full 8-witness pack + `proofs/LabsWorldRecordsW5.lean` |
| `416` | `12276` | **`12196`** | `-80` | `7.0948` | No | Full 8-witness pack + `proofs/LabsWorldRecordsW5.lean` |
| `442` | `13797` | **`13781`** | `-16` | `7.0882` | No | Full 8-witness pack + `proofs/LabsWorldRecordsW5.lean` |
| **Total (8 records)** | — | — | **`-1,260`** | — | — | **Axiom-free Lean 4.36.0 + bit-exact OM-2 MacBook == Spark** |
