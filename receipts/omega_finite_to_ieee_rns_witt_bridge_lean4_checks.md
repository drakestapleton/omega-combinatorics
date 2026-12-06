# omega-inspector Audit Receipt: Paper #287 (`omega_finite_to_ieee_rns_witt_bridge_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_omega_finite_to_ieee_rns_witt_bridge_lean4.om`):** `rc=0` `CLEAN` (`functions=39`, `edges=73`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_omega_finite_to_ieee_rns_witt_bridge_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/structured_fmm_wave4/src/om_witt_gr2k_hensel.om`):** `rc=0` `CLEAN` (`functions=100`, `max_regs=15`, `reg_over=0`, `param_over6=0`)
- **Static Scan (`experiments/structured_fmm_wave4/src/om_rns_fmm_ieee.om`):** `rc=0` `CLEAN` (`functions=133`, `max_regs=12`, `reg_over=0`, `param_over6=0`)
- **Static Scan (`experiments/structured_fmm_wave4/src/om_fp_flip_collider.om`):** `rc=0` `CLEAN` (`functions=113`, `max_regs=15`, `reg_over=0`, `param_over6=0`)
- **Capsule Verification (`paper/omega_finite_to_ieee_rns_witt_bridge_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xbbcadfd9c29238cc`, `root_digest=0xe0da29334f4b298a`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `94cc3cbb1db4e59b95954c478476ae8cc9bb06cf1dd6f066c2c1fc39d45b5ebf` (`TOTAL_BRIDGE_CHECKS=10139`, `MATH_NEG_CTRLS=9`, `WITNESS_HASH=0xce5ffc974ef3e618`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24803608` (https://zenodo.org/records/24803608, HTTP 200 OK; concept `10.5281/zenodo.24803607`).
- **GPU Scope:** `NOT_RUN` (Apple Silicon macOS and DGX Spark Grace CPU cores 12--15 Witt--Galois $\mathrm{GR}(2^k,2)$ Hensel lifter, `OM-RNS-FMM` Eisenstein prime-CRT suite, and $\mathbb{F}_p$ collider; see companion Paper #277 at https://zenodo.org/records/24793763 and Paper #283 at https://zenodo.org/records/24802118 for live tensor-core verification of companion ring-valid FMM schemes).

## Lean 4.36.0 Verification (`proofs/OmegaFiniteToIEEEBridge.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 9` (`neg_ctrl_noncoprime_255`, `neg_ctrl_noncoprime_256`, `neg_ctrl_f5_no_eisenstein_root`, `neg_ctrl_dropped_prime_wraparound`, `neg_ctrl_tampered_residue`, `neg_ctrl_bf16_cancellation_loss`, `neg_ctrl_ss2_drop_term0_gr256`, `neg_ctrl_kk3_gr4_obstruction`, `neg_ctrl_one_third_not_dyadic`)
- `negative_controls: 9` (all 9 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 37 public theorems in zero-Mathlib Lean 4.36.0 (0 warnings, verified on both DGX Spark Lean 4.36.0 and MacBook Lean 4.32.2): coprime CRT uniqueness & Garner-4 exactness, exact modular inverses for {2,3,4,6,7,12,147,5733} across all 8 primes FP32_8P, Eisenstein ring homomorphism Z[w] -> F_p for all p === 1 (mod 3), GR(2^k,2) real & dual-real embeddings, kernel-checked ss_2=5 and st_3=10 lifts across GR(2^8..24,2), Q[w], and F_p, block-aligned BF16/FP32 recovery bounds, kk_3=8 GR(4,2) obstruction, and 9 broken-model controls.`

```text
'crt_pair_unique' depends on axioms: [propext, Quot.sound]
'bf16_4p_crt_unique' depends on axioms: [propext, Quot.sound]
'garner4_exact' depends on axioms: [propext, Quot.sound]
'fp32_8p_rational_inverses_exist' does not depend on any axioms
'eisenstein_hom_add' depends on axioms: [propext]
'eisenstein_hom_mul' depends on axioms: [propext, Quot.sound]
'fp32_8p_omega_roots_valid' depends on axioms: [propext, Classical.choice, Quot.sound]
'gr2k_real_im0_preserved' depends on axioms: [propext]
'gr2k_dual_real_shared_b' depends on axioms: [propext]
'ss2_brent_qw_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss2_brent_gr256_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss2_brent_gr65536_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss2_brent_gr16m_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss2_brent_f241_scalar_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'ss2_brent_fp32_8p_scalar_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'st3_brent_zw_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'st3_brent_fp32_8p_scalar_exact' depends on axioms: [propext]
'centered_roundtrip' depends on axioms: [propext, Quot.sound]
'bf16_block_dot_fits_4p' does not depend on any axioms
'fp32_block_dot_fits_8p' does not depend on any axioms
'neg_ctrl_noncoprime_255' depends on axioms: [propext, Quot.sound]
'neg_ctrl_noncoprime_256' depends on axioms: [propext, Quot.sound]
'neg_ctrl_f5_no_eisenstein_root' depends on axioms: [propext, Quot.sound]
'neg_ctrl_dropped_prime_wraparound' does not depend on any axioms
'neg_ctrl_tampered_residue' does not depend on any axioms
'neg_ctrl_bf16_cancellation_loss' does not depend on any axioms
'neg_ctrl_ss2_drop_term0_gr256' depends on axioms: [propext, Classical.choice, Quot.sound]
'kk3_f4_verified' depends on axioms: [propext]
'neg_ctrl_kk3_gr4_obstruction' depends on axioms: [propext]
'neg_ctrl_one_third_not_dyadic' depends on axioms: [propext, Quot.sound]
```
