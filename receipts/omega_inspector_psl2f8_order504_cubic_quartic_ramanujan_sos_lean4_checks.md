# omega-inspector Audit Receipt: Paper #273 (`psl2f8_order504_cubic_quartic_ramanujan_sos_lean4`)

- **Date:** 2026-12-03
- **Static Scan (`src/omsci_psl2f8_order504_cubic_quartic_ramanujan_sos_lean4.om`):** `rc=0` `CLEAN` (`functions=33`, `edges=61`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`experiments/gpu_frontier_theory/track3b_wave2_psl2f8_verify.om`):** `rc=0` `CLEAN` (`functions=30`, `edges=36`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Capsule Verification (`paper/psl2f8_order504_cubic_quartic_ramanujan_sos_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xb9145d2eab740b5a`, `root_digest=0x938489b4bcd7bac6`, 1-bit tamper rejected (`rc=62`).
- **Cross-Node `.omp` Parity:** MacBook `a64macos` ≡ DGX Spark `aarch64` SHA-256 `9c40ff9ca5eb0415f5c554c7b2eefaa99c7efd4251f6102a2b1ad298b1d7b1df`.
- **Live Zenodo DOI:** `10.5281/zenodo.24785078` (https://zenodo.org/records/24785078)
- **GPU Scope:** `NOT_RUN` (CPU-only).

## Lean 4.36.0 Verification (`proofs/Track3BWave2PSL2F8RamanujanSOS.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 4` (`neg_ctrl_psl2f8_nonabelian`, `neg_ctrl_cubic_B7_breaks_margin`, `neg_ctrl_quartic_B10_breaks_margin`, `neg_ctrl_Z2_is_bipartite`)
- `negative_controls: 4` (all 4 broken-model negative controls refuted in Lean 4.36.0 and 4/4 in pure `OM-2`, proving non-vacuity)
- `non_vacuity: Explicit 504-element SL_2(F_8) group table, symmetric generating sets S_3 and S_4, 9 permutation tables, and exact polynomial-in-A_S^2 SOS certificates with strictly positive Gershgorin margins.`

```text
'Track3BWave2PSL2F8.simple_group_cayley_never_bipartite' depends on axioms: [propext]
'Track3BWave2PSL2F8.gershgorin_pair_amgm' depends on axioms: [propext, Classical.choice, Quot.sound]
'Track3BWave2PSL2F8.cert_psl2f8_order504_inverses' does not depend on any axioms
'Track3BWave2PSL2F8.cert_psl2f8_gens_and_perms' does not depend on any axioms
'Track3BWave2PSL2F8.cert_psl2f8_cubic_ramanujan_sos' depends on axioms: [propext]
'Track3BWave2PSL2F8.cert_psl2f8_quartic_ramanujan_sos' depends on axioms: [propext]
'Track3BWave2PSL2F8.neg_ctrl_psl2f8_nonabelian' does not depend on any axioms
'Track3BWave2PSL2F8.neg_ctrl_cubic_B7_breaks_margin' does not depend on any axioms
'Track3BWave2PSL2F8.neg_ctrl_quartic_B10_breaks_margin' does not depend on any axioms
'Track3BWave2PSL2F8.neg_ctrl_Z2_is_bipartite' does not depend on any axioms
```
