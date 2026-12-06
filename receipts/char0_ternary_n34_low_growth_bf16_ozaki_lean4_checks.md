# Paper #291 Verification Receipt: Ultra-Low-Growth Pure Strict-Ternary {-1, 0, +1} Characteristic-Zero Structured FMM (n = 3, 4) for Deep-Recursion BF16/FP32 OM-Ozaki-FMM

- **Paper ID:** `#291` (`char0_ternary_n34_low_growth_bf16_ozaki_lean4`)
- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`)
- **Live Zenodo DOI:** `10.5281/zenodo.24804491` (`https://zenodo.org/records/24804491`, HTTP `200 OK`; Concept DOI `10.5281/zenodo.24804490`)
- **GPU Scope:** `NOT_RUN` (all formal proofs, sparsity-guided collider runs, deep-recursion `d = 1, 2, 3` IEEE-754 audits, and 3-node `OMSC01` capsules execute on CPU targets; see Papers #277 `https://zenodo.org/records/24793763` and #283 `https://zenodo.org/records/24802118` for live tensor-core verification of companion ring-valid FMM schemes).

## 1. Zero-Choice Lean 4.36.0 Formalization Audit (`proofs/Char0N4N5WorldRecords.lean`)
- **File SHA-256:** `42b44f646dce414b9e85bbe321b94662a668712c4880f57bdeee4172cf5e6df4` (`573` lines, standalone zero-Mathlib, zero `Classical.choice`)
- **Verification Commands:**
  - DGX Spark Lean 4.36.0: `/home/drakestapleton/.elan/bin/lean proofs/Char0N4N5WorldRecords.lean` -> `SPARK_LEAN_RC=0`, `ELAPSED=30s`, `0` errors, `0` warnings
  - MacBook Lean 4.32.2: `RC=0`, `0` errors, `0` warnings
- `public_theorems: 126`
- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 10` (`neg_ctrl_uu4_tern_drop0`, `neg_ctrl_ut4_tern_drop0`, `neg_ctrl_kk4_tern_drop0`, `neg_ctrl_uk4_tern_drop0`, `neg_ctrl_sk4_tern_drop0`, `neg_ctrl_gt3_tern_drop0`, `neg_ctrl_ug3_tern_drop0`, `neg_ctrl_sk3_tern_drop0`, `neg_ctrl_wt3_tern_drop0`, `neg_ctrl_kk4_wrong_tgt`)
- `negative_controls: 10` (all 10 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 126 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0 ([propext] only across all 28 audited #print axioms): exact Z Brent parity across all 5,846 triples of 9 pure strict-ternary {-1,0,+1} schemes (uu_4=19, ut_4=19, kk_4=22, uk_4=25, sk_4=27, gt_3=17, ug_3=17, sk_3=11, wt_3=11), bitplane disjointness, exact schemeAdds and schemeGamma bounds, plus 10 broken-model negative controls.`

### `#print axioms` Output (Strictly `[propext]` Only — Zero `Classical.choice`, Zero `Quot.sound`)
```text
'Char0N4N5WorldRecords.uu4_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.uu4_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.ut4_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.ut4_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.kk4_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.kk4_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.uk4_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.uk4_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.sk4_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.sk4_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.gt3_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.gt3_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.ug3_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.ug3_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.sk3_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.sk3_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.wt3_tern_meta' depends on axioms: [propext]
'Char0N4N5WorldRecords.wt3_tern_z_ok' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_uu4_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_ut4_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_kk4_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_uk4_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_sk4_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_gt3_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_ug3_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_sk3_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_wt3_tern_drop0' depends on axioms: [propext]
'Char0N4N5WorldRecords.neg_ctrl_kk4_wrong_tgt' depends on axioms: [propext]
```

## 2. Pure Seeded `OM-2` Static Scans & 3-Node Bit-Exact `OMSC01` Capsule Parity
- `src/omsci_char0_ternary_n34_low_growth_bf16_ozaki_lean4.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=67`, `edges=128`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`)
- `src/omsci_char0_ternary_n34_low_growth_bf16_ozaki_lean4_publish.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=1`, `max_regs=1`, `reg_over=0`)
- `experiments/structured_fmm_wave4/src/om_f3_dyadic_v2.om` (`b15eb9a0...`): `CLEAN` (`max_regs=15`)
- `experiments/structured_fmm_wave4/src/om_hensel3_dyadic_n45.om` (`af9c3dbf...`): `CLEAN` (`max_regs=13`)
- `experiments/structured_fmm_wave4/src/om_wave4b_deep_rec_audit.om` (`9e383f95...`): `CLEAN` (`max_regs=13`)
- **Stdout Report (identical on MacBook `a64macos`, DGX Spark Grace, Pi 5 `hub`):**
  `TOTAL_BRENT_TRIPLES=5846 MATH_NEG_CTRLS=10 WITNESS_HASH=0xcb4d1403c4c34d05 X0=0x8aa81429c5366934 ROOT=0x8b9e02f86c3c6352 GATES=6/6 PASS`
- **3-Node `.omp` Capsule (`paper/char0_ternary_n34_low_growth_bf16_ozaki_lean4.omp`, 672 B):**
  - MacBook `a64macos`: `3aab81702f133057d328d9f1b57405685653bae0b8c8c23ca9ba5ec347bc6e43`
  - DGX Spark Grace: `3aab81702f133057d328d9f1b57405685653bae0b8c8c23ca9ba5ec347bc6e43`
  - Raspberry Pi 5 `hub`: `3aab81702f133057d328d9f1b57405685653bae0b8c8c23ca9ba5ec347bc6e43`
- **Capsule Integrity & Tamper Check:** `omega-inspector verify-capsule` `rc=0 PASS`; single-byte tamper at offset `192` returns `rc=61 FAIL`.

## 3. Deep-Recursion (`d=1, 2, 3`) IEEE-754 Audit Summary (`experiments/structured_fmm_wave4/logs/om_wave4b_deep_rec_audit.txt`)
- Cross-platform output SHA-256 (MacBook `==` Spark): `86969beb2144a9a2c5585b854b50b4695ab089d481105a24f9fe48c8328d8a39` (`audited=26`, `all_tensor_verified=26`, `STAGE2_AUDIT_COMPLETE status=PASS`).
- `uu_4` ternary (`gamma=13, scale=1`): `d=3` `oz3_rel=1.0713e-5` (`u_oz3=236`) vs Wave-4A `1.2598e-3` (`118x` lower) & raw BF16 drops `86.259 -> 0.46318` (`186x` lower).
- `wt_3` ternary (`gamma=11, scale=1`): `d=3` `oz3_rel=4.9001e-6` (`u_oz3=2024`, beating native FP32 `7.2759e-6` by `1.48x`) vs Wave-4A `2.6957e-4`.
- `gt_3` ternary (`gamma=13, scale=1`): `d=3` `oz3_rel=8.3351e-6` (`u_oz3=280`) vs Wave-4A `3.4906e-5` (`u_oz3=1679`).
