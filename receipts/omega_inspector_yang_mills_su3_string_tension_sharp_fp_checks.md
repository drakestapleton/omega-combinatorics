---
audit_metadata:
  standard: "2026-11-28"
  paper_stem: "yang_mills_su3_string_tension_sharp_fp"
  lean4:
    files:
      - "proofs/YangMillsSu3StringTensionAndSharpClusterLaw.lean"
    theorems_checked: 28
    sorry_count: 0
    native_decide_count: 0
    axioms:
      - "propext"
      - "Classical.choice"
      - "Quot.sound"
    negative_control: "refuted (12/12 broken-model controls refuted in standalone Lean 4.36.0 & 4.32.2)"
    broken_model_controls:
      - name: "neg_ctrl_01_seam_budget_9_fails_3forest"
        refuted: true
      - name: "neg_ctrl_02_beta0305_fails_kp"
        refuted: true
      - name: "neg_ctrl_03_small_C_breaks_sheet_bound"
        refuted: true
      - name: "neg_ctrl_04_beta0307_fails_tier"
        refuted: true
      - name: "neg_ctrl_05_overclaimed_decay_beta0303_fails"
        refuted: true
      - name: "neg_ctrl_06_tight_5op_corner_collision_fails"
        refuted: true
      - name: "neg_ctrl_07_tight_4op_corner_collision_fails"
        refuted: true
      - name: "neg_ctrl_08_shareable_bound_2_is_false"
        refuted: true
      - name: "neg_ctrl_09_broken_dual_feas_fails_box5A"
        refuted: true
      - name: "neg_ctrl_10_overclaimed_cR_fails_sym4A"
        refuted: true
      - name: "neg_ctrl_11_tampered_sigma_u8_fails"
        refuted: true
      - name: "neg_ctrl_12_tampered_sigma_u9_fails"
        refuted: true
---

# Omega Inspector & Lean 4 Audit Receipt — `yang_mills_su3_string_tension_sharp_fp`

- **Capsule (`paper/yang_mills_su3_string_tension_sharp_fp.omp`, `672` B):** SHA-256 `fa2ba00c0cd1d3986e92cda7dcec3b2d231c8c1cba44b0ef18a9ca6204bc66c6` (`omh08_x0 = 0x8c9ef4eeb94f1740`, `root_digest = 0xd28b4f22b9f290ea`).
- **3-Node Bit-Exact Parity:** Apple Silicon MacBook (`a64macos`) == DGX Spark Grace (`aarch64`) == Raspberry Pi 5 `hub` (`aarch64`), identical `.omp` (`fa2ba00c...`) and stdout (`7587b8fcdfe71b0fbaa3da17b0d812f43443c5c9c040681ef0f2fd4778baeaeb`).
- **Static Hazard Scans (`omega-inspector scan --strict`):** `CLEAN` (`rc = 0`, `reg_over = 0`, `param_over6 = 0`) across both `.om` files (`src/omsci_yang_mills_su3_string_tension_sharp_fp.om`, `src/omsci_yang_mills_su3_string_tension_sharp_fp_publish.om`).
- **Capsule & Tamper Controls:** `verify-capsule PASS` (`rc = 0`), `6/6` internal controls (`rc = 61..66`), external 1-bit tamper on publisher `FAIL` (`rc = 61`, `0` B emitted).
- **Hardware Scope:** Pure CPU (`MacBook Apple Silicon a64macos`, `DGX Spark Grace aarch64`, `Raspberry Pi 5 aarch64`); zero C, zero `gcc`, zero Python, zero floats, zero Wolfram.

## Lean 4.36.0 Independent Verification (`28/28` Clean, `0 sorry`, `0 native_decide`, `14/28` Zero-Axiom `[]`, `12/12` `neg_ctrl_*` Refuted)
```text
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_a2_walk_l14_norms_and_higher_irreps_through_u9' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_seam_3forest_2493_exhaustive' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_universal_3forest_constants_dc16_13' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_kp_and_fp_closure_beta_0304' depends on axioms: [propext]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_fp_strictly_beats_kp_beta_0305' depends on axioms: [propext]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_upgraded_decay_rates_005_to_0303' depends on axioms: [propext]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_corner_collision_30tuple_and_6tuple' depends on axioms: [propext]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_shareable_link_48loop_geometry' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_5op_full_fp_boxes_5A_to_5D' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_4op_symanzik_full_fp_boxes_4A_to_4D' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_string_tension_u3_series_through_u9' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_string_tension_beta_series_through_b9' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_string_tension_pade_identities_and_beta280' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_dimensionless_glueball_string_tension_ratios' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_glueball_vs_four_sigma_splitting' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3StringTensionAndSharpClusterLaw.su3_mixed_n5_cluster_totals' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_01_seam_budget_9_fails_3forest' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_02_beta0305_fails_kp' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_03_small_C_breaks_sheet_bound' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_04_beta0307_fails_tier' depends on axioms: [propext]
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_05_overclaimed_decay_beta0303_fails' depends on axioms: [propext]
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_06_tight_5op_corner_collision_fails' depends on axioms: [propext]
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_07_tight_4op_corner_collision_fails' depends on axioms: [propext]
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_08_shareable_bound_2_is_false' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_09_broken_dual_feas_fails_box5A' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_10_overclaimed_cR_fails_sym4A' does not depend on any axioms
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_11_tampered_sigma_u8_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3StringTensionAndSharpClusterLaw.neg_ctrl_12_tampered_sigma_u9_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
```
