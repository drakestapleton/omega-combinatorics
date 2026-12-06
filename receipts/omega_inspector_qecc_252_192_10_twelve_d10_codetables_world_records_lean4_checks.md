# omega-inspector Audit Receipt: Paper #275 (`qecc_252_192_10_twelve_d10_codetables_world_records_lean4`)

- **Date:** 2026-12-03
- **Static Scan (`src/omsci_qecc_252_192_10_twelve_d10_codetables_world_records_lean4.om`):** `rc=0` `CLEAN` (`functions=33`, `edges=61`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/gpu_frontier_fmm_qecc/om/qecc_252_d10_exact_verify.om` & `qecc_qc252_d10_bloom.om`):** `2/2` `rc=0` `CLEAN` (`max_regs=11`, `max_regs=14`)
- **Capsule Verification (`paper/qecc_252_192_10_twelve_d10_codetables_world_records_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x2cbc94ae02de2c86`, `root_digest=0xae87fe029596fb75`, 1-bit tamper rejected (`rc=62`).
- **Cross-Node `.omp` Parity:** MacBook `a64macos` ≡ DGX Spark `aarch64` SHA-256 `a9e8e74bb0a4b7cf43b9027597677d99a3019d7b262540395561eb2b48af870f`.
- **Live Zenodo DOI:** `10.5281/zenodo.24787920` (https://zenodo.org/records/24787920)
- **Compute Scope:** `CPU_ONLY` (`NOT_RUN` on GPU).

## Lean 4.36.0 Verification (`proofs/QuantumQECC252D10.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 4` (`neg_ctrl_252d10_zero_h0_breaks_hermitian`, `neg_ctrl_252d10_offdiag_inverse_nonzero_fails`, `neg_ctrl_252d10_equal_wt45_syndromes_give_wt9_zero`, `neg_ctrl_252d10_wrong_shift_breaks_equivariance`)
- `negative_controls: 4` (all 4 broken-model negative controls refuted in Lean 4.36.0, proving non-vacuity)
- `non_vacuity: Proves wt4_wt5_disjoint_implies_no_wt9, zero-axiom bloom_sieve_zero_false_negative, 900/900 Hermitian self-orthogonality, 30x30 full rank, 7,560/7,560 63-cyclic equivariance, and 4 broken-model refutations.`

```text
'QuantumQECC252D10.wt4_wt5_disjoint_implies_no_wt9' depends on axioms: [propext, Quot.sound]
'QuantumQECC252D10.bloom_sieve_zero_false_negative' does not depend on any axioms
'QuantumQECC252D10.qecc252_d10_hermitian_self_orthogonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuantumQECC252D10.qecc252_d10_full_rank_30' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuantumQECC252D10.qecc252_d10_shift_invertible' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuantumQECC252D10.qecc252_d10_63cyclic_equivariance' depends on axioms: [propext, Classical.choice, Quot.sound]
'QuantumQECC252D10.neg_ctrl_252d10_zero_h0_breaks_hermitian' depends on axioms: [propext]
'QuantumQECC252D10.neg_ctrl_252d10_offdiag_inverse_nonzero_fails' depends on axioms: [propext]
'QuantumQECC252D10.neg_ctrl_252d10_equal_wt45_syndromes_give_wt9_zero' depends on axioms: [propext]
'QuantumQECC252D10.neg_ctrl_252d10_wrong_shift_breaks_equivariance' depends on axioms: [propext]
```
