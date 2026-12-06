# omega-inspector Audit Receipt: Paper #298 (`qecc_66_4_15_dft3_6circ_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_qecc_66_4_15_dft3_6circ_lean4.om`):** `rc=0` `CLEAN` (`functions=49`, `edges=83`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_qecc_66_4_15_dft3_6circ_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/beyond_math_qldpc/om/verify_qecc_66_4_d15.om`):** `rc=0` `CLEAN` (`functions=19`, `edges=21`, `max_regs=9`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `unbounded_while=0`)
- **Capsule Verification (`paper/qecc_66_4_15_dft3_6circ_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xdf75dbe1a6e246d4`, `root_digest=0x562b53fb1baf51a6`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`), header stage-mask tamper at byte 12 rejected (`rc=62` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `8a2122bd36003f2a1d9ecc67d37e7b5af34e41a5c0be4d871b7ec0a3d316db45` (`TOTAL_EXACT_CHECKS=1157`, `MATH_NEG_CTRLS=5`, `WITNESS_HASH=0xc7805362d52de17b`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24807352` (https://zenodo.org/records/24807352, HTTP 200 OK; concept `10.5281/zenodo.24807351`).
- **GPU Scope:** `NOT_RUN` (Apple Silicon macOS, DGX Spark Grace CPU, and Raspberry Pi 5 CPU pure seeded `OM-2` 6-circulant `DFT_3` unitary search, 17-shard exact distance certifier, and 3-node capsule verifier).

## Lean 4.36.0 Verification (`proofs/QECC66K4D15.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 5` (`neg_ctrl_66_flip_h00_breaks_hermitian`, `neg_ctrl_66_offdiag_left_inv_fails`, `neg_ctrl_66_offdiag_right_inv_fails`, `neg_ctrl_66_wrong_shift_breaks_equivariance`, `neg_ctrl_66_wt8_wt8_exceeds_14`)
- `negative_controls: 5` (all 5 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 13 public theorems in zero-Mathlib Lean 4.36.0 (SHA-256 e2c7c7636e5d01f8108157684723f11fc3bd76c603a24beb022309a8b1c7b029, LEAN_EXIT=0, 0 sorry, 0 native_decide, 0 Classical.choice): Hermitian self-orthogonality H*H^dagger=0, exact half-block ranks 31/31, k=4, 11-cyclic equivariance, exhaustive block split for d>=15, and 5 broken-model negative controls.`

```text
'qecc66_hermitian_self_orthogonal' depends on axioms: [propext]
'qecc66_left_half_rank_31' depends on axioms: [propext]
'qecc66_right_half_rank_31' depends on axioms: [propext]
'qecc66_shift_invertible' depends on axioms: [propext]
'qecc66_11cyclic_equivariance' depends on axioms: [propext]
'block_split_exhaustive_d15' depends on axioms: [propext, Quot.sound]
'qecc66_k_equals_4' does not depend on any axioms
'neg_ctrl_66_flip_h00_breaks_hermitian' depends on axioms: [propext]
'neg_ctrl_66_offdiag_left_inv_fails' depends on axioms: [propext]
'neg_ctrl_66_offdiag_right_inv_fails' depends on axioms: [propext]
'neg_ctrl_66_wrong_shift_breaks_equivariance' depends on axioms: [propext]
'neg_ctrl_66_wt8_wt8_exceeds_14' does not depend on any axioms
```
