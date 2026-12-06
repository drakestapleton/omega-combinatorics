# Paper #294 Verification Receipt: Wave-4C Characteristic-Zero Pure Strict-Ternary {-1, 0, +1} Structured FMM at n = 4, 5 (ut_5 = 34, ug_4 = 38, gt_4 = 39) & F_5 Collider

- **Paper ID:** `#294` (`char0_wave4c_n45_ternary_f5_lean4`)
- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`)
- **Live Zenodo DOI:** `10.5281/zenodo.24804803` (`https://zenodo.org/records/24804803`, HTTP `200 OK`; Concept DOI `10.5281/zenodo.24804802`)
- **GPU Scope:** `NOT_RUN` (all formal proofs, pure-`OM-2` $\mathbb{F}_3/\mathbb{F}_5$ collider runs, and 3-node `OMSC01` capsules execute on CPU targets; see Papers #277 `https://zenodo.org/records/24793763` and #283 `https://zenodo.org/records/24802118` for live tensor-core verification of companion ring-valid FMM schemes).

## 1. Zero-Choice Lean 4.36.0 Formalization Audit (`proofs/Char0Wave4CN5Ternary.lean`)
- **File SHA-256:** `068411f8646470ede6b5225a93bcca0a039082a5f5f97c21fa12ebbb6d903ebf` (`305` lines, standalone zero-Mathlib, zero `Classical.choice`)
- **Verification (DGX Spark Lean 4.36.0 `taskset -c 0-5`):** `SPARK_LEAN_RC=0`, `104s`, `0` errors, `0` warnings
- `public_theorems: 51`
- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 4` (`neg_ctrl_ut5_tern_drop0`, `neg_ctrl_ug4_tern_drop0`, `neg_ctrl_gt4_tern_drop0`, `neg_ctrl_ug4_wrong_tgt`)
- `negative_controls: 4` (all 4 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 51 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 ([propext] only across all 10 audited #print axioms): exact Z Brent parity across 8,495 triples of 3 pure strict-ternary {-1,0,+1} n=4,5 schemes (ut_5=34 adds=23 gamma=20, ug_4=38 adds=67 gamma=30, gt_4=39 adds=66 gamma=24), bitplane disjointness, plus 4 broken-model negative controls.`

### `#print axioms` Output (Strictly `[propext]` Only — Zero `Classical.choice`, Zero `Quot.sound`)
```text
'Char0Wave4CN5Ternary.ut5_tern_meta' depends on axioms: [propext]
'Char0Wave4CN5Ternary.ut5_tern_z_ok' depends on axioms: [propext]
'Char0Wave4CN5Ternary.ug4_tern_meta' depends on axioms: [propext]
'Char0Wave4CN5Ternary.ug4_tern_z_ok' depends on axioms: [propext]
'Char0Wave4CN5Ternary.gt4_tern_meta' depends on axioms: [propext]
'Char0Wave4CN5Ternary.gt4_tern_z_ok' depends on axioms: [propext]
'Char0Wave4CN5Ternary.neg_ctrl_ut5_tern_drop0' depends on axioms: [propext]
'Char0Wave4CN5Ternary.neg_ctrl_ug4_tern_drop0' depends on axioms: [propext]
'Char0Wave4CN5Ternary.neg_ctrl_gt4_tern_drop0' depends on axioms: [propext]
'Char0Wave4CN5Ternary.neg_ctrl_ug4_wrong_tgt' depends on axioms: [propext]
```

## 2. Pure Seeded `OM-2` Static Scans & 3-Node Bit-Exact `OMSC01` Capsule Parity
- `src/omsci_char0_wave4c_n45_ternary_f5_lean4.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=54`, `max_regs=11`, `reg_warn=0`, `reg_over=0`)
- `src/omsci_char0_wave4c_n45_ternary_f5_lean4_publish.om`: `CLEAN` (`max_regs=1`)
- `experiments/structured_fmm_wave4/src/om_f5_collider.om` (`4271dfce8283...`): `CLEAN` (`max_regs=15`)
- **Stdout Report (identical on MacBook, DGX Spark Grace, Pi 5 `hub`):**
  `TOTAL_BRENT_TRIPLES=8495 MATH_NEG_CTRLS=4 WITNESS_HASH=0xbcab3cb581ce5fdc X0=0xdf363a3c1c89668b ROOT=0x5d50d6c3ef13172f GATES=6/6 PASS`
- **3-Node `.omp` Capsule (`paper/char0_wave4c_n45_ternary_f5_lean4.omp`, 672 B):**
  - MacBook `a64macos` ≡ DGX Spark Grace ≡ Pi 5 `hub`: `e6d667095e7380efe6bdd830810b12da61cd5a0d3ec2c3fe6f8d7333e16b313b`
- **Capsule Integrity & Tamper Check:** `omega-inspector verify-capsule` `rc=0 PASS`; byte-192 tamper `rc=61 FAIL`.
