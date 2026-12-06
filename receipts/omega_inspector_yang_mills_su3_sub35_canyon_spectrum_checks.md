---
audit_metadata:
  standard: "2026-11-28"
  paper_stem: "yang_mills_su3_sub35_canyon_spectrum"
  lean4:
    files:
      - "proofs/SU3StarCell56DQuadratic.lean"
      - "proofs/SU3StarCell56DQuadraticCompanion.lean"
    theorems_checked: 23
    sorry_count: 0
    native_decide_count: 0
    axioms:
      - "propext"
      - "Classical.choice"
      - "Quot.sound"
    negative_control: "refuted (10/10 broken-model controls refuted in Lean 4: 5 Mathlib Lean 4.32.0 + 5 standalone Lean 4.36.0)"
    broken_model_controls:
      - name: "neg_ctrl_quad_secant_fails_above_M"
        refuted: true
      - name: "neg_ctrl_naive_exp_lower_fails_half"
        refuted: true
      - name: "neg_ctrl_ey2_below_ey_sq_impossible"
        refuted: true
      - name: "neg_ctrl_alpha2_strictly_below_third_of_alpha1"
        refuted: true
      - name: "neg_ctrl_cliff_10_4_not_closed"
        refuted: true
      - name: "neg_ctrl_missing_orbit_breaks_576"
        refuted: true
      - name: "neg_ctrl_ey2_below_cauchy_schwarz_fails"
        refuted: true
      - name: "neg_ctrl_minkowski_202_too_small"
        refuted: true
      - name: "neg_ctrl_alpha2_not_ge_third_of_alpha1"
        refuted: true
      - name: "neg_ctrl_cliff_10_4_fails"
        refuted: true
---

# Omega Inspector & Lean 4 Audit Receipt — `yang_mills_su3_sub35_canyon_spectrum`

- **Capsule (`paper/yang_mills_su3_sub35_canyon_spectrum.omp`, `672` B):** SHA-256 `428eb0ade5960fd99d35d5cc23f527b40ae02ea2136d102e3e43bd3d740e20db` (`omh08_x0 = 0xff1cd5148298c7b1`, `root_digest = 0x7151c22c93a6e25e`).
- **3-Node Bit-Exact Parity:** Apple Silicon MacBook (`a64macos`) == DGX Spark Grace (`aarch64`) == Raspberry Pi 5 `hub` (`aarch64`), identical `.omp` (`428eb0ad...`) and stdout (`ee23f5e377c696886473a1ba3d5471b4b1b412bc93c4a26c64f309784cc04463`).
- **Static Hazard Scans (`omega-inspector scan --strict`):** `CLEAN` (`rc = 0`, `reg_over = 0`, `param_over6 = 0`) across all 4 `.om` files (`src/omsci_yang_mills_su3_sub35_canyon_spectrum.om`, `src/omsci_yang_mills_su3_sub35_canyon_spectrum_publish.om`, `src/su3_star56d_quad.om`, `src/su3_spectrum_creutz.om`).
- **Capsule & Tamper Controls:** `verify-capsule PASS` (`rc = 0`), `6/6` internal controls (`rc = 61..66`), external 1-bit tamper on publisher `FAIL` (`rc = 61`, `0` B emitted).
- **Hardware Scope:** Pure CPU (`MacBook Apple Silicon a64macos`, `DGX Spark Grace aarch64`, `Raspberry Pi 5 aarch64`); zero C, zero `gcc`, zero Python, zero Wolfram.

## Lean 4 Independent Verification (`23/23` Clean, `0 sorry`, `0 native_decide`, `10/10` `neg_ctrl_*` Refuted)

### `proofs/SU3StarCell56DQuadratic.lean` (DGX Spark Mathlib Lean 4.32.0, `11/11`)
```text
'SU3StarCell56DQuadratic.quadratic_exp_secant_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.sin_ge_sub_cube_div_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.exp_chord_lower_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.concave_one_sub_exp_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.exact_k2222_quartic_second_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.su3_56d_quadratic_minkowski_and_canyon' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.neg_ctrl_quad_secant_fails_above_M' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.neg_ctrl_naive_exp_lower_fails_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.neg_ctrl_ey2_below_ey_sq_impossible' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.neg_ctrl_alpha2_strictly_below_third_of_alpha1' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadratic.neg_ctrl_cliff_10_4_not_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### `proofs/SU3StarCell56DQuadraticCompanion.lean` (DGX Spark Standalone Lean 4.36.0, `12/12`)
```text
'SU3StarCell56DQuadraticCompanion.k2222_edge_cov_orbit_histogram' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadraticCompanion.exact_yq2_integer_identity' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.adjRow_matches_gellMann2f_all_512' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DQuadraticCompanion.su3_gellmann_commutator_fourth_moment_exact' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.exact_minkowski_ey2_bound_1014_over_5' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.exact_alpha2_576_over_6293' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.exact_canyon_sub37_sub70' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.neg_ctrl_missing_orbit_breaks_576' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.neg_ctrl_ey2_below_cauchy_schwarz_fails' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.neg_ctrl_minkowski_202_too_small' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.neg_ctrl_alpha2_not_ge_third_of_alpha1' does not depend on any axioms
'SU3StarCell56DQuadraticCompanion.neg_ctrl_cliff_10_4_fails' does not depend on any axioms
```
