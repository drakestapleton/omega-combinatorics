# Exact Algebraic Verification Receipt — `flag_k7_matrix_lifting`

- **Date:** `2026-12-01`
- **Oracle Policy:** Open zero-Wolfram verification (`omega-inspector`, standalone official Lean 4.36.0, and pure seeded `OM-2` exact integer arithmetic).
- **Exact Rational $N=8$ $K_5$ Bound:**
  - `C_NUM = 61,453,505,942,362`, `C_DEN = 10^12`, `K_CHOL = 2^24 = 16,777,216`, `n_blocks = 86`, `classes = 6,178`.
  - `c(K_5) >= 61,453,505,942,362 / (40,320 * 10^12) = 0.0015241444926181052 = 0.78036198022047 * 2^-9`.
  - Live `omsci_flag8_mat_cert.om` output on `cert_mat_n8.bin` (SHA-256 `51a03899061e662a9df70f7c07e21073ac63f2881914c794519bec48068ca598`): `SDD_CHOLESKY_128BIT_ALL_BLOCKS: PASS`, `min_slack=998`, `c_min=928`, `4/4` built-in runtime negative controls (`NEG_CTRL_1_CNUM_PLUS_1`, `NEG_CTRL_2_ZERO_MAT`, `NEG_CTRL_3_BREAK_SDD_CHOLESKY`, `NEG_CTRL_4_TRUNC_CLASS`) `PASS_REJECTED`.
- **Standalone Lean 4.36.0 (`proofs/FlagAlgebraMatLift/`):**
  - `11` files (`437,906` bytes), `220` public + `31` private = `251` theorems, `0` warnings.
  - `sorry_count: 0`
  - `native_decide_count: 0`
  - `axioms: [propext, Classical.choice, Quot.sound]`
  - `broken_model_controls`: `6/6` executed (`neg_ctrl_1_indefinite_matrix_not_psd`, `neg_ctrl_2_broken_sdd_fails_dominance`, `neg_ctrl_3_neg_def_matrix_fails_psd`, `neg_ctrl_4_k5_free_graph8_zero_k5`, `neg_ctrl_5_complete_k8_has_56_k5`, `neg_ctrl_6_non_isomorphic_graphs_distinguished`) — `REFUTED_AS_EXPECTED` (`refuted: true`).
