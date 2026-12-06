# omega-inspector Audit Receipt: Paper #292 (`qecc_62_10_13_hilbert90_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_qecc_62_10_13_hilbert90_lean4.om`):** `rc=0` `CLEAN` (`functions=50`, `edges=87`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_qecc_62_10_13_hilbert90_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/beyond_math_qldpc/om/verify_qecc_62_10_d13.om`):** `rc=0` `CLEAN` (`functions=20`, `edges=23`, `max_regs=9`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `unbounded_while=0`)
- **Capsule Verification (`paper/qecc_62_10_13_hilbert90_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x138477cabcc3d2e2`, `root_digest=0x24f3a882762b20c2`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`), header stage-mask tamper at byte 12 rejected (`rc=62` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `47fac4286217e55910a1af33f335fbc977a1cd61675d8c10349e843222f93a9a` (`TOTAL_EXACT_CHECKS=2872`, `MATH_NEG_CTRLS=5`, `WITNESS_HASH=0x6bd7b8c21086e794`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24804525` (https://zenodo.org/records/24804525, HTTP 200 OK; concept `10.5281/zenodo.24804524`).
- **GPU Scope:** `NOT_RUN` (Apple Silicon macOS, DGX Spark Grace CPU, and Raspberry Pi 5 CPU pure seeded `OM-2` Hilbert-90 search, 8-shard exact distance certifier, and 3-node capsule verifier).

## Lean 4.36.0 Verification (`proofs/QECC62K10D13.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 5` (`neg_ctrl_flip_h00_breaks_hermitian`, `neg_ctrl_flip_u0_breaks_unitary`, `neg_ctrl_offdiag_left_inv_fails`, `neg_ctrl_wrong_shift_breaks_equivariance`, `neg_ctrl_wt6_wt7_exceeds_12`)
- `negative_controls: 5` (all 5 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 16 public theorems in zero-Mathlib Lean 4.36.0 (SHA-256 d28ac29602dd89e8110b44413ea0e7a465aa581d46fed361f76a1281cabc2309, LEAN_EXIT=0, 0 sorry, 0 native_decide, 0 Classical.choice): Hilbert-90 unitarity u*ubar=1, b=f*u, Hermitian self-orthogonality H*H^dagger=0, exact ranks 26/26, k=10, 31-cyclic equivariance, exhaustive 4-case weight decomposition for d>=13, cyclic pigeonhole gap>=6 lemma, and 5 broken-model negative controls.`

```text
'qecc62_u_unitary' depends on axioms: [propext]
'qecc62_b_equals_f_mul_u' depends on axioms: [propext]
'qecc62_hermitian_self_orthogonal' depends on axioms: [propext]
'qecc62_left_block_rank_26' depends on axioms: [propext]
'qecc62_right_block_rank_26' depends on axioms: [propext]
'qecc62_shift_invertible' depends on axioms: [propext]
'qecc62_31cyclic_equivariance' depends on axioms: [propext]
'block_split_exhaustive_d13' depends on axioms: [propext, Quot.sound]
'cyclic_gap_ge6_of_sum31' depends on axioms: [propext, Quot.sound]
'qecc62_k_equals_10' does not depend on any axioms
'neg_ctrl_flip_h00_breaks_hermitian' depends on axioms: [propext]
'neg_ctrl_flip_u0_breaks_unitary' depends on axioms: [propext]
'neg_ctrl_offdiag_left_inv_fails' depends on axioms: [propext]
'neg_ctrl_wrong_shift_breaks_equivariance' depends on axioms: [propext]
'neg_ctrl_wt6_wt7_exceeds_12' does not depend on any axioms
```
