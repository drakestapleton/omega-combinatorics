# omega-inspector Audit Receipt: Paper #297 (`qecc_68_4_16_unitary_4circ_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_qecc_68_4_16_unitary_4circ_lean4.om`):** `rc=0` `CLEAN` (`functions=47`, `edges=81`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_qecc_68_4_16_unitary_4circ_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/beyond_math_qldpc/om/verify_qecc_68_4_d16.om`):** `rc=0` `CLEAN` (`functions=17`, `edges=19`, `max_regs=9`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `unbounded_while=0`)
- **Capsule Verification (`paper/qecc_68_4_16_unitary_4circ_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x79c9b8a1573cd29b`, `root_digest=0x5a9916f902d90619`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`), header stage-mask tamper at byte 12 rejected (`rc=62` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `001ba164edef325bc5fe443de128d807bf91a2203ac19448bb2ba810f10a10d8` (`TOTAL_EXACT_CHECKS=1191`, `MATH_NEG_CTRLS=5`, `WITNESS_HASH=0x014688a0da6e976f`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24805913` (https://zenodo.org/records/24805913, HTTP 200 OK; concept `10.5281/zenodo.24805912`).
- **GPU Scope:** `NOT_RUN` (Apple Silicon macOS, DGX Spark Grace CPU, and Raspberry Pi 5 CPU pure seeded `OM-2` 4-circulant unitary search, 17-shard exact distance certifier, and 3-node capsule verifier).

## Lean 4.36.0 Verification (`proofs/QECC68K4D16.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 5` (`neg_ctrl_68_flip_h00_breaks_hermitian`, `neg_ctrl_68_offdiag_left_inv_fails`, `neg_ctrl_68_offdiag_right_inv_fails`, `neg_ctrl_68_wrong_shift_breaks_equivariance`, `neg_ctrl_68_wt8_wt8_exceeds_15`)
- `negative_controls: 5` (all 5 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 13 public theorems in zero-Mathlib Lean 4.36.0 (SHA-256 f6d11ad9decf12319d34a0302168dc3be9e066fc8ecbbc4c4acddb6dc416ec61, LEAN_EXIT=0, 0 sorry, 0 native_decide, 0 Classical.choice): Hermitian self-orthogonality H*H^dagger=0, exact half-block ranks 32/32, k=4, 17-cyclic equivariance, exhaustive block split for d>=16, and 5 broken-model negative controls.`

```text
'qecc68_hermitian_self_orthogonal' depends on axioms: [propext]
'qecc68_left_half_rank_32' depends on axioms: [propext]
'qecc68_right_half_rank_32' depends on axioms: [propext]
'qecc68_shift_invertible' depends on axioms: [propext]
'qecc68_17cyclic_equivariance' depends on axioms: [propext]
'block_split_exhaustive_d16' depends on axioms: [propext, Quot.sound]
'qecc68_k_equals_4' does not depend on any axioms
'neg_ctrl_68_flip_h00_breaks_hermitian' depends on axioms: [propext]
'neg_ctrl_68_offdiag_left_inv_fails' depends on axioms: [propext]
'neg_ctrl_68_offdiag_right_inv_fails' depends on axioms: [propext]
'neg_ctrl_68_wrong_shift_breaks_equivariance' depends on axioms: [propext]
'neg_ctrl_68_wt8_wt8_exceeds_15' does not depend on any axioms
```
