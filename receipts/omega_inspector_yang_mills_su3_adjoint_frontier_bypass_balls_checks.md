---
audit_metadata:
  standard: "2026-11-28"
  paper_stem: "yang_mills_su3_adjoint_frontier_bypass_balls"
  lean4:
    files:
      - "proofs/YangMillsSu3AdjointFrontierAndBypassBallsLaw.lean"
    theorems_checked: 25
    sorry_count: 0
    native_decide_count: 0
    axioms:
      - "propext"
      - "Quot.sound"
    negative_control: "refuted (10/10 zero-axiom broken-model controls refuted in standalone Lean 4.36.0 & 4.32.2)"
    broken_model_controls:
      - name: "neg_ctrl_01_pure_wilson_all_channels_positive"
        refuted: true
      - name: "neg_ctrl_02_u8_not_positive_past_locus"
        refuted: true
      - name: "neg_ctrl_03_u15_not_positive_before_u8_zero"
        refuted: true
      - name: "neg_ctrl_04_u42_not_positive_at_neg0005"
        refuted: true
      - name: "neg_ctrl_05_beta0312_peak_fails"
        refuted: true
      - name: "neg_ctrl_06_pure_pos_adj_0555_fails"
        refuted: true
      - name: "neg_ctrl_07_pure_neg_adj_0650_fails"
        refuted: true
      - name: "neg_ctrl_08_tight_pareto_30tuple_fails"
        refuted: true
      - name: "neg_ctrl_09_overclaimed_cR_fails_5E"
        refuted: true
      - name: "neg_ctrl_10_simultaneous_bypass_k3_outside_5E"
        refuted: true
---

# Omega Inspector & Lean 4 Audit Receipt — `yang_mills_su3_adjoint_frontier_bypass_balls`

- **Capsule (`paper/yang_mills_su3_adjoint_frontier_bypass_balls.omp`, `672` B):** SHA-256 `df2f2655e2992334179e34a16ce7c05adfe683fd7fcf22764704196ea6f5e137` (`omh08_x0 = 0xa7f1fb772cbcfca0`, `root_digest = 0x4c38e31f94006fbd`).
- **3-Node Bit-Exact Parity:** Apple Silicon MacBook (`a64macos`) == DGX Spark Grace (`aarch64`) == Raspberry Pi 5 `hub` (`aarch64`), identical `.omp` (`df2f2655...`) and stdout (`9d2c44125238f716be6ece285bc9b1eb75ec322d9d39d0a76d7b98228ce7f3df`).
- **Static Hazard Scans (`omega-inspector scan --strict`):** `CLEAN` (`rc = 0`, `reg_over = 0`, `param_over6 = 0`) across both `.om` files (`src/omsci_yang_mills_su3_adjoint_frontier_bypass_balls.om`, `src/omsci_yang_mills_su3_adjoint_frontier_bypass_balls_publish.om`).
- **Capsule & Tamper Controls:** `verify-capsule PASS` (`rc = 0`), `6/6` internal controls (`rc = 61..66`), external 1-bit tamper on publisher `FAIL` (`rc = 61`, `0` B emitted).
- **Hardware Scope:** Pure CPU (`MacBook Apple Silicon a64macos`, `DGX Spark Grace aarch64`, `Raspberry Pi 5 aarch64`); zero C, zero `gcc`, zero Python, zero floats, zero Wolfram.

## Lean 4.36.0 Independent Verification (`25/25` Clean, `24/25` Zero-Axiom `[]`, `0 sorry`, `0 native_decide`, `10/10` `neg_ctrl_*` Refuted)
```text
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_toric_trace_and_universal_neg_adjoint_rp_obstruction' depends on axioms: [propext, Quot.sound]
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2d_moments16_walk_exact' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2d_exact_u8_cancellation_and_u15_flips_first' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2d_exact_u42_flips_while_u8_u15_positive' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2d_exact_peak_non_rp_witness' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_3forest_universal_constants_dc54_and_dc1613' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2d_global_fp_peak_0310_neg0085' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2d_u8_zero_locus_0306_and_wilson_0305' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2d_negative_adjoint_arc_and_pure_adj_neg0635' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2d_positive_adjoint_rp_safe_arc_beta_eff_1230' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_pareto_30tuple_balanced_and_mid' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_5op_bypass6_absorb_and_wide_balls_5E_5F' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_5op_high_c3_track3_balls_5G_5H' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_4op_ultra_symanzik_balls_4E_to_4H' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.su3_2g_canyon_and_bypass_coverage_comparisons' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_01_pure_wilson_all_channels_positive' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_02_u8_not_positive_past_locus' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_03_u15_not_positive_before_u8_zero' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_04_u42_not_positive_at_neg0005' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_05_beta0312_peak_fails' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_06_pure_pos_adj_0555_fails' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_07_pure_neg_adj_0650_fails' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_08_tight_pareto_30tuple_fails' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_09_overclaimed_cR_fails_5E' does not depend on any axioms
'YangMillsSu3AdjointFrontierAndBypassBallsLaw.neg_ctrl_10_simultaneous_bypass_k3_outside_5E' does not depend on any axioms
```
