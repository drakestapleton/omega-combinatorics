# Paper #301 Verification Receipt: First-Ever Uncharted n=6 Characteristic-Zero Pure Strict-Ternary {-1, 0, +1} Structured Fast Matrix Multiplication Atlas (kt_6 = 63, uk_6 = 85, kk_6 = 107)

- **Paper ID:** `#301` (`char0_n6_strict_ternary_atlas_lean4`)
- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`)
- **Live Zenodo DOI:** `10.5281/zenodo.24808097` (`https://zenodo.org/records/24808097`, HTTP `200 OK`; Concept DOI `10.5281/zenodo.24808096`)
- **GPU Scope:** `NOT_RUN` (all $n=6$ flip-graph searches, Lean 4.36.0 proofs, and 3-node `OMSC01` capsules execute deterministically on CPU targets; see companion Papers #277 `https://zenodo.org/records/24793763` and #283 `https://zenodo.org/records/24802118` for live tensor-core verification of companion FMM kernels).

## 1. Lean 4.36.0 Formalization Audit (`proofs/Char0N6TernaryAtlas.lean`)
- **File SHA-256:** `a7c15d82e59c3b7eb75d35da47a186695e39a19aa91a7f8ca414bb602e6880f6` (`522` lines, standalone zero-Mathlib, zero-`Classical.choice`)
- **Verification:** DGX Spark Lean 4.36.0 (`taskset -c 0-5`, `SPARK_LEAN_RC=0`, `0` warnings)
- `public_theorems: 106`
- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 4` (`neg_ctrl_kt6_tern_drop0`, `neg_ctrl_uk6_tern_drop0`, `neg_ctrl_kk6_tern_drop0`, `neg_ctrl_kk6_wrong_tgt`)
- `negative_controls: 4` (all 4 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 106 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 (0 warnings): exact characteristic-0 Z certification of 3 first-ever n=6 pure strict-ternary {-1,0,+1} schemes (kt_6=63 adds=141 gamma=18, uk_6=85 adds=164 gamma=25, kk_6=107 adds=313 gamma=42; 24,165 exact Z Brent triples, scale=1, allDisjoint=true) and 4 broken-model negative controls.`

### `#print axioms` Output (Strictly `[propext]` Only — Zero `Classical.choice`, Zero `Quot.sound`)
```text
'Char0N6TernaryAtlas.kt6_tern_meta' depends on axioms: [propext]
'Char0N6TernaryAtlas.kt6_tern_z_ok' depends on axioms: [propext]
'Char0N6TernaryAtlas.uk6_tern_meta' depends on axioms: [propext]
'Char0N6TernaryAtlas.uk6_tern_z_ok' depends on axioms: [propext]
'Char0N6TernaryAtlas.kk6_tern_meta' depends on axioms: [propext]
'Char0N6TernaryAtlas.kk6_tern_z_ok' depends on axioms: [propext]
'Char0N6TernaryAtlas.neg_ctrl_kt6_tern_drop0' depends on axioms: [propext]
'Char0N6TernaryAtlas.neg_ctrl_uk6_tern_drop0' depends on axioms: [propext]
'Char0N6TernaryAtlas.neg_ctrl_kk6_tern_drop0' depends on axioms: [propext]
'Char0N6TernaryAtlas.neg_ctrl_kk6_wrong_tgt' depends on axioms: [propext]
```

## 2. Pure Seeded `OM-2` Static Scans & 3-Node Bit-Exact `OMSC01` Capsule Parity
- `src/omsci_char0_n6_strict_ternary_atlas_lean4.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=54`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`)
- `src/omsci_char0_n6_strict_ternary_atlas_lean4_publish.om`: `CLEAN` (`max_regs=1`)
- `experiments/structured_fmm_wave5/src/om_f3_n6_collider.om` (`bb5a1a41dcf21084049d7dad70b084c42394f6af6fb067190aa0f62b99bee898`): `CLEAN` (`functions=76`, `max_regs=15`, `reg_over=0`)
- Witnesses staged in `experiments/structured_fmm_wave5/schemes/`: `kt_6_n6_p2.txt` (`ab0894a6...`), `uk_6_n6_p2.txt` (`7d30ba55...`), `kk_6_n6_p2.txt` (`b83dac5d...`)
- **Stdout Report (identical on MacBook, DGX Spark Grace, Pi 5 `hub`):**
  `TOTAL_BRENT_TRIPLES=24165 MATH_NEG_CTRLS=4 WITNESS_HASH=0x50d55136133ea9b1 X0=0xd68241b7a3cf224f ROOT=0xac497558b2c83fa2 GATES=6/6 PASS`
- **3-Node `.omp` Capsule (`paper/char0_n6_strict_ternary_atlas_lean4.omp`, 672 B):**
  - MacBook `a64macos` ≡ DGX Spark Grace ≡ Pi 5 `hub`: `b908e8a557509714e73d65baa0b6758859d9e36515d9176a795a93abc0b31501`
- **Capsule Integrity & Tamper Check:** `omega-inspector verify-capsule` `rc=0 PASS`; byte-192 tamper `rc=61 FAIL`.
