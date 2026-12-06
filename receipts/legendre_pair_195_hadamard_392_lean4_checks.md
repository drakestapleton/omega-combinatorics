# omega-inspector Audit Receipt: Paper #290 (`legendre_pair_195_hadamard_392_lean4`)

- **Date:** 2026-12-03
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Static Scan (`src/omsci_legendre_pair_195_hadamard_392_lean4.om`):** `rc=0` `CLEAN` (`functions=43`, `edges=80`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_legendre_pair_195_hadamard_392_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/beyond_math_legendre/verify_lp195.om`):** `rc=0` `CLEAN` (`functions=10`, `edges=9`, `max_regs=9`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `eager_bounds=0`, `call_cycles=0`)
- **Static Scan (`experiments/beyond_math_legendre/lp_orbit_tabu.om`):** `rc=0` `CLEAN` (`functions=36`, `edges=50`, `max_regs=12`, `reg_over=0`, `param_over6=0`, `eager_bounds=0`, `call_cycles=0`)
- **Capsule Verification (`paper/legendre_pair_195_hadamard_392_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0x911f27103bb6c532`, `root_digest=0x676c9c34a51e6414`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`), header stage-mask tamper at byte 12 rejected (`rc=62` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `hub` `aarch64` SHA-256 `ec13d1f2d0fcd2ecb92aed31a1fd44184c6b9c62cbd027daa5af819abd17029f` (`TOTAL_EXACT_CHECKS=77814`, `MATH_NEG_CTRLS=5`, `WITNESS_HASH=0x026943bfce316ab1`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24803808` (https://zenodo.org/records/24803808, HTTP 200 OK; concept `10.5281/zenodo.24803807`).
- **GPU Scope:** `NOT_RUN` (Apple Silicon macOS, DGX Spark Grace CPU, and Raspberry Pi 5 CPU pure seeded `OM-2` orbit-space tabu search and 3-node capsule verification).

## Lean 4.36.0 Verification (`proofs/LP195Hadamard392.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 5` (`neg_ctrl_flip_a0_breaks_sum`, `neg_ctrl_flip_b0_breaks_sum`, `neg_ctrl_swap_a09_preserves_sum_but_breaks_paf`, `neg_ctrl_wrong_paf_target`, `neg_ctrl_wrong_hadamard_diag`)
- `negative_controls: 5` (all 5 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 45 public theorems in zero-Mathlib Lean 4.36.0 (SHA-256 0cfdb9f94249673e8f785d94b3028e2e5f8d98ec5e8807f208fea94606daf1d5, LEAN_EXIT=0, 0 sorry, 0 native_decide, 0 Classical.choice): general two-circulant-core Hadamard theorem, concrete Legendre pair of previously open length l = 195 (sum A = 1, sum B = 1, PAF_A(s)+PAF_B(s)=-2 for all 1 <= s < 195), H_392 entries in {+1,-1}, H_392 * H_392^T = 392 * I_392, and 5 broken-model controls.`

```text
'lp195_legendre_pair' depends on axioms: [propext, Quot.sound]
'hadamard392_entries_pm1' depends on axioms: [propext]
'hadamard392_orthogonal' depends on axioms: [propext, Quot.sound]
'neg_ctrl_flip_a0_breaks_sum' depends on axioms: [propext]
'neg_ctrl_flip_b0_breaks_sum' depends on axioms: [propext]
'neg_ctrl_swap_a09_preserves_sum_but_breaks_paf' depends on axioms: [propext]
'neg_ctrl_wrong_paf_target' depends on axioms: [propext]
'neg_ctrl_wrong_hadamard_diag' depends on axioms: [propext, Quot.sound]
```
