# Paper #303 Verification Receipt: Ultra-Low-Growth n=5 Characteristic-Zero Pure Strict-Ternary {-1, 0, +1} Structured Fast Matrix Multiplication Atlas (uk_5 = 50, kk_5 = 56, sk_5 = 58)

- **Paper ID:** `#303` (`char0_n5_strict_ternary_low_gamma_lean4`)
- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`)
- **Live Zenodo DOI:** `10.5281/zenodo.24808722` (`https://zenodo.org/records/24808722`, HTTP `200 OK`; Concept DOI `10.5281/zenodo.24808721`)
- **GPU Scope:** `NOT_RUN` (all $n=5$ flip-graph searches, Lean 4.36.0 proofs, and 3-node `OMSC01` capsules execute deterministically on CPU targets; see companion Papers #277 `https://zenodo.org/records/24793763` and #283 `https://zenodo.org/records/24802118` for live tensor-core verification of companion FMM kernels).

## 1. Lean 4.36.0 Formalization Audit (`proofs/Char0N5TernaryLowGamma.lean`)
- **File SHA-256:** `eb8b727f392dcb26e10c2b956638f545d342733a414ffb5c2ba4fc5e98ddbcfe` (`411` lines, standalone zero-Mathlib, zero-`Classical.choice`)
- **Verification:** DGX Spark Lean 4.36.0 (`taskset -c 0-5`, `SPARK_LEAN_RC=0`, `0` warnings)
- `public_theorems: 88`
- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 4` (`neg_ctrl_uk5_tern_drop0`, `neg_ctrl_kk5_tern_drop0`, `neg_ctrl_sk5_tern_drop0`, `neg_ctrl_uk5_wrong_tgt`)
- `negative_controls: 4` (all 4 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 88 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 (0 warnings): exact characteristic-0 Z certification of 3 ultra-low-growth n=5 pure strict-ternary {-1,0,+1} schemes (uk_5=50 adds=76 gamma=16, kk_5=56 adds=148 gamma=23, sk_5=58 adds=159 gamma=26; 10,000 exact Z Brent triples, scale=1, allDisjoint=true) and 4 broken-model negative controls.`

### `#print axioms` Output (Strictly `[propext]` Only — Zero `Classical.choice`, Zero `Quot.sound`)
```text
'Char0N5TernaryLowGamma.uk5_tern_meta' depends on axioms: [propext]
'Char0N5TernaryLowGamma.uk5_tern_z_ok' depends on axioms: [propext]
'Char0N5TernaryLowGamma.kk5_tern_meta' depends on axioms: [propext]
'Char0N5TernaryLowGamma.kk5_tern_z_ok' depends on axioms: [propext]
'Char0N5TernaryLowGamma.sk5_tern_meta' depends on axioms: [propext]
'Char0N5TernaryLowGamma.sk5_tern_z_ok' depends on axioms: [propext]
'Char0N5TernaryLowGamma.neg_ctrl_uk5_tern_drop0' depends on axioms: [propext]
'Char0N5TernaryLowGamma.neg_ctrl_kk5_tern_drop0' depends on axioms: [propext]
'Char0N5TernaryLowGamma.neg_ctrl_sk5_tern_drop0' depends on axioms: [propext]
'Char0N5TernaryLowGamma.neg_ctrl_uk5_wrong_tgt' depends on axioms: [propext]
```

## 2. Pure Seeded `OM-2` Static Scans & 3-Node Bit-Exact `OMSC01` Capsule Parity
- `src/omsci_char0_n5_strict_ternary_low_gamma_lean4.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=54`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`)
- `src/omsci_char0_n5_strict_ternary_low_gamma_lean4_publish.om`: `CLEAN` (`max_regs=1`)
- Witnesses staged in `experiments/structured_fmm_wave5/schemes/`: `uk_5_n5_s6206.txt` (`98c376ef...`), `kk_5_n5_s6205.txt` (`e54b6775...`), `sk_5_n5_s6207.txt` (`fb31409f...`)
- **Stdout Report (identical on MacBook, DGX Spark Grace, Pi 5 `hub`):**
  `TOTAL_BRENT_TRIPLES=10000 MATH_NEG_CTRLS=4 WITNESS_HASH=0x6fbf1d8b83b70288 X0=0x82736b14dc6a4c29 ROOT=0xff5c623416b76f13 GATES=6/6 PASS`
- **3-Node `.omp` Capsule (`paper/char0_n5_strict_ternary_low_gamma_lean4.omp`, 672 B):**
  - MacBook `a64macos` ≡ DGX Spark Grace ≡ Pi 5 `hub`: `f5c6a371a25a84a9cefb45fb3b0267c70784c3b9a0f4a8a30c609873af67d3a5`
- **Capsule Integrity & Tamper Check:** `omega-inspector verify-capsule` `rc=0 PASS`; byte-192 tamper `rc=61 FAIL`.
