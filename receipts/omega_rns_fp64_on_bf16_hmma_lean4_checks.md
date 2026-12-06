# Paper #300 Verification Receipt: Zero-ULP IEEE-754 binary64 (FP64) Structured Matrix Multiplication on BF16 HMMA.16816 Tensor Cores via 16- and 17-Prime Eisenstein RNS Banks

- **Paper ID:** `#300` (`omega_rns_fp64_on_bf16_hmma_lean4`)
- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`)
- **Live Zenodo DOI:** `10.5281/zenodo.24807457` (`https://zenodo.org/records/24807457`, HTTP `200 OK`; Concept DOI `10.5281/zenodo.24807456`)
- **GPU Scope:** `NOT_RUN` (all formal proofs, pure-`OM-2` 128-bit `FP64`-on-`BF16` `HMMA.16816` arithmetic audits, and 3-node `OMSC01` capsules execute deterministically on CPU targets; see companion Papers #277 `https://zenodo.org/records/24793763` and #283 `https://zenodo.org/records/24802118` for live tensor-core verification of companion FMM kernels).

## 1. Lean 4.36.0 Formalization Audit (`proofs/OmegaRnsFp64OnBf16Hmma.lean`)
- **File SHA-256:** `5f3f5251fb61ee906388b490358f7d5f44197fbd3da4b11456c0f5c00456781e` (`463` lines, standalone zero-Mathlib)
- **Verification:** DGX Spark Lean 4.36.0 (`SPARK_LEAN_RC=0`, `7s`, `0` warnings) and MacBook Lean 4.32.2 (`MAC_LEAN_RC=0`, `4.6s`, `0` warnings)
- `public_theorems: 31`
- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 7` (`neg_ctrl_bf16_257_loses_lsb`, `neg_ctrl_fp32_2pow24_plus1_loses_lsb`, `neg_ctrl_fp64_2pow53_plus1_loses_lsb`, `neg_ctrl_hmma_k1166_loses_exactness`, `neg_ctrl_15p_fails_k64_uncancelled`, `neg_ctrl_16p_uncancelled_k1024_exceeds_m16`, `neg_ctrl_ss2_fp64_drop_term0_fails`)
- `negative_controls: 7` (all 7 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 31 public theorems in zero-Mathlib Lean 4.36.0 (0 warnings): BF16 [-256,256] exactness, FP32 2^24 exactness, FP64 2^53 exactness, exact HMMA K_max=1165 accumulator bound, exact 128-bit M_16 > 2^116.3 and M_17 > 2^122.5 products and st_5 dynamic-range cutoffs, end-to-end 0-ULP om_rns_fp64_on_bf16_hmma_exact, ss2_r5_fp64_17p_certified across all 17 primes, and 7 broken-model negative controls.`

### `#print axioms` Output (Strictly Standard Lean Core Axioms)
```text
'OmegaRnsFp64OnBf16Hmma.bf16_exact_256' depends on axioms: [propext, Quot.sound]
'OmegaRnsFp64OnBf16Hmma.fp32_exact_2pow24' depends on axioms: [propext, Quot.sound]
'OmegaRnsFp64OnBf16Hmma.fp64_exact_2pow53' depends on axioms: [propext, Quot.sound]
'OmegaRnsFp64OnBf16Hmma.centered_fp_exact_bf16' depends on axioms: [propext, Classical.choice, Quot.sound]
'OmegaRnsFp64OnBf16Hmma.hmma_partial_fp32_exact' depends on axioms: [propext, Quot.sound]
'OmegaRnsFp64OnBf16Hmma.fp64_16p_and_17p_products_exact' does not depend on any axioms
'OmegaRnsFp64OnBf16Hmma.fp64_16p_fits_st5_uncancelled_k128' does not depend on any axioms
'OmegaRnsFp64OnBf16Hmma.fp64_17p_fits_st5_uncancelled_k1165' does not depend on any axioms
'OmegaRnsFp64OnBf16Hmma.crt_signed_unique_list' depends on axioms: [propext, Quot.sound]
'OmegaRnsFp64OnBf16Hmma.om_rns_fp64_on_bf16_hmma_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'OmegaRnsFp64OnBf16Hmma.ss2_r5_fp64_17p_certified' depends on axioms: [propext]
'OmegaRnsFp64OnBf16Hmma.neg_ctrl_bf16_257_loses_lsb' depends on axioms: [propext]
'OmegaRnsFp64OnBf16Hmma.neg_ctrl_fp32_2pow24_plus1_loses_lsb' depends on axioms: [propext]
'OmegaRnsFp64OnBf16Hmma.neg_ctrl_fp64_2pow53_plus1_loses_lsb' depends on axioms: [propext]
'OmegaRnsFp64OnBf16Hmma.neg_ctrl_hmma_k1166_loses_exactness' depends on axioms: [propext]
'OmegaRnsFp64OnBf16Hmma.neg_ctrl_15p_fails_k64_uncancelled' does not depend on any axioms
'OmegaRnsFp64OnBf16Hmma.neg_ctrl_16p_uncancelled_k1024_exceeds_m16' does not depend on any axioms
'OmegaRnsFp64OnBf16Hmma.neg_ctrl_ss2_fp64_drop_term0_fails' depends on axioms: [propext]
```

## 2. Pure Seeded `OM-2` Static Scans & 3-Node Bit-Exact `OMSC01` Capsule Parity
- `src/omsci_omega_rns_fp64_on_bf16_hmma_lean4.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=52`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`)
- `src/omsci_omega_rns_fp64_on_bf16_hmma_lean4_publish.om`: `CLEAN` (`max_regs=1`)
- `experiments/structured_fmm_wave5/src/om_rns_fp64_on_bf16_hmma.om` (`9bd2c377deecd2d54e12d5539e2f8a20f231cb6266e978ca6885857c15248415`, `1,779` lines): `CLEAN` (`functions=105`, `max_regs=13`, `reg_over=0`); audit log `experiments/structured_fmm_wave5/logs/fp64_hmma_audit.txt` (`c01309ded7750f15f4508d9310d7d25cc47c8a0393a5fa6e6e4db92edf841197`, MacBook `==` Spark bit-exact, `FP64_HMMA_AUDIT_PASS=1`, `0-ULP` across all 5 `Q[w]` schemes `ss_2=5, st_3=10, st_4=20, ss_4=33, st_5=35` + 3 non-zero negative controls `> 9.25e18` ULP).
- **Stdout Report (identical on MacBook, DGX Spark Grace, Pi 5 `hub`):**
  `TOTAL_FP64_HMMA_CHECKS=906 MATH_NEG_CTRLS=7 WITNESS_HASH=0xa75f08b7baf20424 X0=0x79896f5291005c8d ROOT=0xbb142a72a3044b6a GATES=6/6 PASS`
- **3-Node `.omp` Capsule (`paper/omega_rns_fp64_on_bf16_hmma_lean4.omp`, 672 B):**
  - MacBook `a64macos` ≡ DGX Spark Grace ≡ Pi 5 `hub`: `1ce88e9f279dece4a87b362bd214ffbbe9f7250304adfe8d566b2569a0a84483`
- **Capsule Integrity & Tamper Check:** `omega-inspector verify-capsule` `rc=0 PASS`; byte-192 tamper `rc=61 FAIL`.
