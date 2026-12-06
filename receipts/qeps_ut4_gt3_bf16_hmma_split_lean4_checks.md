# Paper #289 Verification Receipt: Characteristic-Zero Z[eps]/(eps^2) Border-Rank World Records (ut_4 = 18 < 19, gt_3 = 16 < 17) & Algebraic eps^1-Split 2-Slice BF16 HMMA

- **Paper ID:** `#289` (`qeps_ut4_gt3_bf16_hmma_split_lean4`)
- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`)
- **Live Zenodo DOI:** `10.5281/zenodo.24803980` (`https://zenodo.org/records/24803980`, HTTP `200 OK`; Concept DOI `10.5281/zenodo.24803979`)
- **GPU Scope:** `NOT_RUN` (all formal proofs, pure-`OM-2` IEEE-754 algebraic-split audits, and 3-node `OMSC01` capsules execute on CPU targets; see Papers #277 `https://zenodo.org/records/24793763` and #283 `https://zenodo.org/records/24802118` for live tensor-core verification of companion ring-valid FMM schemes).

## 1. Lean 4.36.0 Formalization Audit (`proofs/QEpsN4N5BorderRecords.lean`)
- **File SHA-256:** `07202a849abf958f7d5a09cded135589e78f4c46240e5cbdb6fbd19f1fe52646` (`241` lines, standalone zero-Mathlib)
- **Verification Command (DGX Spark Grace cores 6-11):** `taskset -c 6-11 /home/drakestapleton/.elan/bin/lean proofs/QEpsN4N5BorderRecords.lean`
- **Result:** `LEAN_RC=0` (`24 s`), `0` errors, `0` warnings
- `public_theorems: 29`
- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 4` (`neg_ctrl_ut4_drop0`, `neg_ctrl_gt3_drop0`, `neg_ctrl_ut4_c0_only_fails`, `neg_ctrl_gt3_c0_only_fails`)
- `negative_controls: 4` (all 4 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 29 public theorems in zero-Mathlib Lean 4.36.0 (0 warnings, verified on DGX Spark Lean 4.36.0): exact algebraic eps^1-split identity, kernel-checked ut_4=18 < 19 (1,000 triples, maxc=3, e2<=12, e3<=18) and gt_3=16 < 17 (486 triples, maxc=3, e2<=31, e3<=23), plus 4 broken-model negative controls.`

### `#print axioms` Output (Strictly Standard Lean Core Axioms)
```text
'QEpsN4N5BorderRecords.eps1_algebraic_split_exact' depends on axioms: [propext, Quot.sound]
'QEpsN4N5BorderRecords.ut4_zeps_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'QEpsN4N5BorderRecords.ut4_zeps_maxc' does not depend on any axioms
'QEpsN4N5BorderRecords.gt3_zeps_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'QEpsN4N5BorderRecords.gt3_zeps_maxc' does not depend on any axioms
'QEpsN4N5BorderRecords.neg_ctrl_ut4_drop0' depends on axioms: [propext, Classical.choice, Quot.sound]
'QEpsN4N5BorderRecords.neg_ctrl_gt3_drop0' depends on axioms: [propext, Classical.choice, Quot.sound]
'QEpsN4N5BorderRecords.neg_ctrl_ut4_c0_only_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
'QEpsN4N5BorderRecords.neg_ctrl_gt3_c0_only_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 2. Pure Seeded `OM-2` Static Scans & 3-Node Bit-Exact `OMSC01` Capsule Parity
- `src/omsci_qeps_ut4_gt3_bf16_hmma_split_lean4.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=61`, `edges=125`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `eager_bounds=0`)
- `src/omsci_qeps_ut4_gt3_bf16_hmma_split_lean4_publish.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=1`, `max_regs=1`, `reg_over=0`)
- `experiments/structured_fmm_wave4/src/om_zeps_warmstart.om` (`1c1eea8bbce69f85ae546b871cf705dcc58bd2c15ba5cbd65c034bbb1292623f`): `CLEAN` (`max_regs=13`)
- `experiments/structured_fmm_wave4/src/om_stage2b_zeps_rns_audit.om` (`ef9723885f91d65ba385a2f6cf2c8a87af40519a6bec2155244a05eaf2043c52`): `CLEAN` (`max_regs=13`)
- **Stdout Report (identical on MacBook `a64macos`, DGX Spark Grace, Pi 5 `hub`):**
  `TOTAL_BRENT_TRIPLES=1486 MATH_NEG_CTRLS=4 WITNESS_HASH=0xfe203d30768b5083 X0=0x4ca7b7345cdc4b27 ROOT=0x0d46d40ecf6b3683 GATES=6/6 PASS`
- **3-Node `.omp` Capsule (`paper/qeps_ut4_gt3_bf16_hmma_split_lean4.omp`, 672 B):**
  - MacBook `a64macos`: `48a1dcfed756e3e043fdb05c7ec244a01328be4192eeaa61f394b78d623f71e6`
  - DGX Spark Grace: `48a1dcfed756e3e043fdb05c7ec244a01328be4192eeaa61f394b78d623f71e6`
  - Raspberry Pi 5 `hub`: `48a1dcfed756e3e043fdb05c7ec244a01328be4192eeaa61f394b78d623f71e6`
- **Capsule Integrity & Tamper Check:** `omega-inspector verify-capsule` `rc=0 PASS`; single-byte tamper at offset `192` returns `rc=61 FAIL`.

## 3. IEEE-754 Stage-2B Audit Summary (`experiments/structured_fmm_wave4/logs/om_stage2b_zeps_rns_audit.txt`)
- Cross-platform output SHA-256 (MacBook `==` Spark): `56ccafef469df9f4fbc4e70377757365ccd5456679f336debacf4cde107a2600`
- `ut_4 = 18 < 19` (`maxc=3, err0_err1=0`): Naive BF16 explodes to `3.8206` and Bini FP32 degrades to `2.5488e-1` at `eps = 2^-22`, while Omega algebraic `eps^1` 2-slice BF16 HMMA holds flat at `1.3109e-5` (`2.91e5x` vs BF16, `1.94e4x` vs Bini FP32).
- `gt_3 = 16 < 17` (`maxc=3, err0_err1=0`): Naive BF16 explodes to `6.6314e+3` and Bini FP32 degrades to `7.4893e-2` at `eps = 2^-22`, while Omega algebraic `eps^1` 2-slice BF16 HMMA holds flat at `1.2418e-4` (`5.34e7x` vs BF16, `603x` vs Bini FP32).
- `Q[w]` `OM-RNS-HMMA` CRT vs IEEE FP64 (`ss_2=5`, `st_4=20`, `ss_4=33`, `st_5=35` + cancellation controls `256+1-256`, `16M+1-16M`): `fp_brent_errs=0`, `crt_max_abs_err=0`, `crt_vs_fp64_ulp=0`.
