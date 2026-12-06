# omega-inspector Audit Receipt: Paper #299 (`qecc_44_4_11_unitary_4circ_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_qecc_44_4_11_unitary_4circ_lean4.om`):** `rc=0` `CLEAN` (`functions=47`, `edges=81`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_qecc_44_4_11_unitary_4circ_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/beyond_math_qldpc/om/verify_qecc_44_4_d11.om`):** `rc=0` `CLEAN` (`functions=17`, `edges=19`, `max_regs=9`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `unbounded_while=0`)
- **Capsule Verification (`paper/qecc_44_4_11_unitary_4circ_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xfb86283755c886ab`, `root_digest=0xbc86527983da4220`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`), header stage-mask tamper at byte 12 rejected (`rc=62` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `2e0f44f4c72dc9a4b8cd791153e488c44628adaa2dcf0c712a2f33f13c9e3d5e` (`TOTAL_EXACT_CHECKS=519`, `MATH_NEG_CTRLS=5`, `WITNESS_HASH=0xfc6bf312a1313fde`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24807448` (https://zenodo.org/records/24807448, HTTP 200 OK; concept `10.5281/zenodo.24807447`).
- **GPU Scope:** `NOT_RUN` (Apple Silicon macOS, DGX Spark Grace CPU, and Raspberry Pi 5 CPU pure seeded `OM-2` 4-circulant unitary search, exact distance certifier, and 3-node capsule verifier).

## Lean 4.36.0 Verification (`proofs/QECC44K4D11.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 5` (`neg_ctrl_44_flip_h00_breaks_hermitian`, `neg_ctrl_44_offdiag_left_inv_fails`, `neg_ctrl_44_offdiag_right_inv_fails`, `neg_ctrl_44_wrong_shift_breaks_equivariance`, `neg_ctrl_44_wt6_wt6_exceeds_10`)
- `negative_controls: 5` (all 5 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 13 public theorems in zero-Mathlib Lean 4.36.0 (SHA-256 caf0abfcc460cd142a75654b277acf4d68872c04977da629e10263a4d50beb09, LEAN_EXIT=0, 0 sorry, 0 native_decide, 0 Classical.choice): Hermitian self-orthogonality H*H^dagger=0, exact half-block ranks 20/20, k=4, 11-cyclic equivariance, exhaustive block split for d>=11, and 5 broken-model negative controls.`

```text
'qecc44_hermitian_self_orthogonal' depends on axioms: [propext]
'qecc44_left_half_rank_20' depends on axioms: [propext]
'qecc44_right_half_rank_20' depends on axioms: [propext]
'qecc44_shift_invertible' depends on axioms: [propext]
'qecc44_11cyclic_equivariance' depends on axioms: [propext]
'block_split_exhaustive_d11' depends on axioms: [propext, Quot.sound]
'qecc44_k_equals_4' does not depend on any axioms
'neg_ctrl_44_flip_h00_breaks_hermitian' depends on axioms: [propext]
'neg_ctrl_44_offdiag_left_inv_fails' depends on axioms: [propext]
'neg_ctrl_44_offdiag_right_inv_fails' depends on axioms: [propext]
'neg_ctrl_44_wrong_shift_breaks_equivariance' depends on axioms: [propext]
'neg_ctrl_44_wt6_wt6_exceeds_10' does not depend on any axioms
```
