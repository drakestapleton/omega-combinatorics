# omega-inspector Audit Receipt: Paper #296 (`qecc_74_2_18_hilbert90_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_qecc_74_2_18_hilbert90_lean4.om`):** `rc=0` `CLEAN` (`functions=49`, `edges=86`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_qecc_74_2_18_hilbert90_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/beyond_math_qldpc/om/verify_qecc_74_2_d18.om`):** `rc=0` `CLEAN` (`functions=19`, `edges=22`, `max_regs=9`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `unbounded_while=0`)
- **Capsule Verification (`paper/qecc_74_2_18_hilbert90_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xcfa0f35520aac6d3`, `root_digest=0x2cc08a7b6313d587`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`), header stage-mask tamper at byte 12 rejected (`rc=62` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `6ef5ea922602fe4a49a929c43ae70a9d85e98b1f1009bc2b66e26da2386f6d55` (`TOTAL_EXACT_CHECKS=1490`, `MATH_NEG_CTRLS=5`, `WITNESS_HASH=0x27957219ce8c81a9`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24805542` (https://zenodo.org/records/24805542, HTTP 200 OK; concept `10.5281/zenodo.24805541`).
- **GPU Scope:** `NOT_RUN` (Apple Silicon macOS, DGX Spark Grace CPU, and Raspberry Pi 5 CPU pure seeded `OM-2` Hilbert-90 search, 17-shard exact distance certifier, and 3-node capsule verifier).

## Lean 4.36.0 Verification (`proofs/QECC74K2D18.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 5` (`neg_ctrl_74_flip_h00_breaks_hermitian`, `neg_ctrl_74_flip_u0_breaks_unitary`, `neg_ctrl_74_offdiag_left_inv_fails`, `neg_ctrl_74_wrong_shift_breaks_equivariance`, `neg_ctrl_74_wt9_wt9_exceeds_17`)
- `negative_controls: 5` (all 5 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 16 public theorems in zero-Mathlib Lean 4.36.0 (SHA-256 0b019b819e23b69553008ec77115f0e26564fd6560a5df66d7f604a1f2b78008, LEAN_EXIT=0, 0 sorry, 0 native_decide, 0 Classical.choice): Hilbert-90 unitarity u*ubar=1, b=(1+x)*u, Hermitian self-orthogonality H*H^dagger=0, exact ranks 36/36, k=2, 37-cyclic equivariance, exhaustive block split for d>=18, cyclic pigeonhole gap>=5 lemma, and 5 broken-model negative controls.`

```text
'qecc74_u_unitary' depends on axioms: [propext]
'qecc74_b_equals_f_mul_u' depends on axioms: [propext]
'qecc74_hermitian_self_orthogonal' depends on axioms: [propext]
'qecc74_left_block_rank_36' depends on axioms: [propext]
'qecc74_right_block_rank_36' depends on axioms: [propext]
'qecc74_shift_invertible' depends on axioms: [propext]
'qecc74_37cyclic_equivariance' depends on axioms: [propext]
'block_split_exhaustive_d18' depends on axioms: [propext, Quot.sound]
'cyclic_gap_ge5_of_sum37' depends on axioms: [propext, Quot.sound]
'qecc74_k_equals_2' does not depend on any axioms
'neg_ctrl_74_flip_h00_breaks_hermitian' depends on axioms: [propext]
'neg_ctrl_74_flip_u0_breaks_unitary' depends on axioms: [propext]
'neg_ctrl_74_offdiag_left_inv_fails' depends on axioms: [propext]
'neg_ctrl_74_wrong_shift_breaks_equivariance' depends on axioms: [propext]
'neg_ctrl_74_wt9_wt9_exceeds_17' does not depend on any axioms
```
