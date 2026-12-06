# Paper #293 Verification Receipt: Exact OM-RNS-HMMA Accumulator Cutoffs, Mode-A Pre-Modulo Reduction, and Eisenstein Prime-Bank Compatibility

- **Paper ID:** `#293` (`omega_rns_hmma_cutoff_bridge_lean4`)
- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`)
- **Live Zenodo DOI:** `10.5281/zenodo.24804634` (`https://zenodo.org/records/24804634`, HTTP `200 OK`; Concept DOI `10.5281/zenodo.24804633`)
- **GPU Scope:** `NOT_RUN` (all formal proofs, pure-`OM-2` `HMMA.16816` arithmetic cutoff audits, and 3-node `OMSC01` capsules execute on CPU targets; see Papers #277 `https://zenodo.org/records/24793763` and #283 `https://zenodo.org/records/24802118` for live tensor-core verification of companion ring-valid FMM schemes).

## 1. Lean 4.36.0 Formalization Audit (`proofs/OmegaRnsHmmaBridge.lean`)
- **File SHA-256:** `978a63cd9b1ff7a6dfad71abfc297c0dfc2aaf1c7d4780ba122566ea27cbd764` (`548` lines, standalone zero-Mathlib)
- **Verification:** DGX Spark Lean 4.36.0 (`SPARK_LEAN_RC=0`, `9s`, `0` warnings) and MacBook Lean 4.32.2 (`MAC_LEAN_RC=0`, `0` warnings)
- `public_theorems: 43`
- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 9` (`neg_ctrl_bf16_257_loses_lsb`, `neg_ctrl_hmma_k1166_loses_exactness`, `neg_ctrl_small_9p_fails_st5`, `neg_ctrl_dropped_prime_crt_aliasing`, `neg_ctrl_st4_f7_drop_term0_fails`, plus Mode-B unreduced overflow & `K=2048` controls)
- `negative_controls: 9` (all 9 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 43 public theorems in zero-Mathlib Lean 4.36.0 (0 warnings): BF16 [-256,256] exactness, FP32 2^24 exactness, exact HMMA K_max cutoffs (1165, 12945, 11030), signed CRT uniqueness, ss2_r5_fp32_8p_certified, st4_r20_f7_brent_verified (1,000 triples), and 9 broken-model negative controls.`

### `#print axioms` Output (Strictly Standard Lean Core Axioms)
```text
'OmegaRnsHmmaBridge.bf16_exact_256' depends on axioms: [propext, Quot.sound]
'OmegaRnsHmmaBridge.fp32_exact_2pow24' depends on axioms: [propext, Quot.sound]
'OmegaRnsHmmaBridge.centered_fp_exact_bf16' depends on axioms: [propext, Classical.choice, Quot.sound]
'OmegaRnsHmmaBridge.hmma_partial_fp32_exact' depends on axioms: [propext, Quot.sound]
'OmegaRnsHmmaBridge.hmma_k1024_all_banks_exact' depends on axioms: [propext, Quot.sound]
'OmegaRnsHmmaBridge.crt_signed_unique_list' depends on axioms: [propext, Quot.sound]
'OmegaRnsHmmaBridge.om_rns_hmma_bridge_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'OmegaRnsHmmaBridge.ss2_r5_fp32_8p_certified' depends on axioms: [propext]
'OmegaRnsHmmaBridge.st4_r20_f7_brent_verified' depends on axioms: [propext]
'OmegaRnsHmmaBridge.neg_ctrl_bf16_257_loses_lsb' depends on axioms: [propext]
'OmegaRnsHmmaBridge.neg_ctrl_hmma_k1166_loses_exactness' depends on axioms: [propext]
'OmegaRnsHmmaBridge.neg_ctrl_small_9p_fails_st5' depends on axioms: [propext, Classical.choice, Quot.sound]
'OmegaRnsHmmaBridge.neg_ctrl_dropped_prime_crt_aliasing' does not depend on any axioms
'OmegaRnsHmmaBridge.neg_ctrl_st4_f7_drop_term0_fails' depends on axioms: [propext]
```

## 2. Pure Seeded `OM-2` Static Scans & 3-Node Bit-Exact `OMSC01` Capsule Parity
- `src/omsci_omega_rns_hmma_cutoff_bridge_lean4.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=43`, `max_regs=11`, `reg_warn=0`, `eager_bounds=0`)
- `src/omsci_omega_rns_hmma_cutoff_bridge_lean4_publish.om`: `CLEAN` (`max_regs=1`)
- `experiments/structured_fmm_wave4/src/om_rns_hmma_audit.om` (`5be5cd6a...`): `CLEAN` (`max_regs=13`, `hmma_audit_mac.txt` `e2fb2100...` MacBook `==` Spark)
- `experiments/structured_fmm_wave4/src/om_fp_flip_collider_r2.om` (`09c31f31...`): `CLEAN` (`max_regs=15`)
- **Stdout Report (identical on MacBook, DGX Spark Grace, Pi 5 `hub`):**
  `TOTAL_HMMA_CHECKS=827 MATH_NEG_CTRLS=9 WITNESS_HASH=0xbe6e703466d80319 X0=0xf03ee919a92568fe ROOT=0xfe381e14af73c322 GATES=6/6 PASS`
- **3-Node `.omp` Capsule (`paper/omega_rns_hmma_cutoff_bridge_lean4.omp`, 672 B):**
  - MacBook `a64macos` ≡ DGX Spark Grace ≡ Pi 5 `hub`: `eeb0001a284107d3dc99aa4173707b307f9afc7b8960692f00065ea22a5e7304`
- **Capsule Integrity & Tamper Check:** `omega-inspector verify-capsule` `rc=0 PASS`; byte-192 tamper `rc=61 FAIL`.
