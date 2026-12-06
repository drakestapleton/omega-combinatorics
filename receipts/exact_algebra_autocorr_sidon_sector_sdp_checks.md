# Exact Algebraic Verification Receipt — `autocorr_sidon_sector_sdp`

- **Date:** `2026-12-01`
- **Oracle Policy:** Open zero-Wolfram verification (`omega-inspector`, standalone official Lean 4.36.0, and pure seeded `OM-2` exact integer arithmetic).
- **Pure-`OM-2` Exact Verification (`src/omsci_autocorr_sidon_sdp.om`):**
  - Discrete autoconvolution mass conservation on $N=4$ (`sum(f*f) = 16 = 4^2`, `peak = 4`) and $N=6$ (`sum(f*f) = 196 = 14^2`, `11 * peak >= 196`).
  - Exhaustive `101 x 101 = 10,201` integer $Q_1$ lattice coverage by the 5 rational sectors `(1,0)->(6,1)->(3,1)->(3,2)->(1,1)->(0,1)` with nonnegative RLT products.
  - Exact $4 \times 4$ real-block Hermitian Toeplitz integer SDD-Cholesky (`R = 16M - L L^T` strictly SDD).
  - Live Spark `autocorr_sdp` sweep (`experiments/autocorr_sidon_sector_sdp/spark_autocorr_sdp_sweep.txt`): `K=4: 1.192383`, `K=8: 1.244330`, `K=12: 1.264724`, `K=16: 1.276163`, `K=20: 1.283383`, `K=24: 1.288347` (`pr <= 9.7e-8`, floating-point ADMM primal-dual values).
- **Standalone Lean 4.36.0 (`proofs/AutocorrSidonSdpLaw.lean`):**
  - `36` public `theorem`s (`0` private, `0` lemma), `0` warnings.
  - `sorry_count: 0`
  - `native_decide_count: 0`
  - `axioms: [propext, Classical.choice, Quot.sound]`
  - `broken_model_controls`: `7/7` executed (`neg_ctrl_1_signed_signal_breaks_nonneg`, `neg_ctrl_2_indefinite_toeplitz_fails_psd`, `neg_ctrl_3_broken_sdd_fails_dominance`, `neg_ctrl_4_missing_sector4_misses_Q1`, `neg_ctrl_5_missing_sector2_misses_Q1`, `neg_ctrl_6_opposite_sign_rlt_negative`, `neg_ctrl_7_non_skew_breaks_hermEmbed_symm`) — `REFUTED_AS_EXPECTED` (`refuted: true`).
