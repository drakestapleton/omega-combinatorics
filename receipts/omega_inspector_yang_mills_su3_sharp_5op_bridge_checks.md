---
audit_metadata:
  standard: "2026-11-28"
  paper_stem: "yang_mills_su3_sharp_5op_bridge"
  lean4:
    files:
      - "proofs/su3_sharp_5op_bridge/SU3SharpClusteringGap.lean"
      - "proofs/su3_sharp_5op_bridge/SU3MultiLoopOpenBall.lean"
      - "proofs/su3_sharp_5op_bridge/SU3BlockingAndContinuumBridge.lean"
      - "proofs/SU3Milestone1DCompanion.lean"
    theorems_checked: 71
    sorry_count: 0
    native_decide_count: 0
    axioms:
      - "propext"
      - "Classical.choice"
      - "Quot.sound"
    negative_control: "refuted (9/9 broken-model controls refuted in Lean 4: 6 Mathlib Lean 4.32.0 + 3 standalone Lean 4.36.0)"
    broken_model_controls:
      - name: "neg_ctrl_u3_violates_su3_cubic_cofactor_bound"
        refuted: true
      - name: "neg_ctrl_su3RowSharp_gt_one_at_024"
        refuted: true
      - name: "neg_ctrl_fiveOp_track3_k2_outside_ball"
        refuted: true
      - name: "neg_ctrl_raw_link_breaks_gauge_invariance"
        refuted: true
      - name: "neg_ctrl_su3_minorization_vanishes_at_large_volume"
        refuted: true
      - name: "neg_ctrl_block_translate_collapses_at_period_one"
        refuted: true
      - name: "neg_ctrl_u3_cofactor_double_violation"
        refuted: true
      - name: "neg_ctrl_su3RowSharp_at_024_sq_gt_one"
        refuted: true
      - name: "neg_ctrl_5op_track3_k2_outside_ball"
        refuted: true
---

# Omega Inspector & Lean 4 Audit Receipt — `yang_mills_su3_sharp_5op_bridge`

- **Capsule (`paper/yang_mills_su3_sharp_5op_bridge.omp`, `672` B):** SHA-256 `5948acfe3ca96b7a68684c27976c8baaf8251ccc39eb1cbd9dd77f9f01e0aa88` (`omh08_x0 = 0x7f793dacc53264fe`, `root_digest = 0xf2426a3beab7a934`).
- **3-Node Bit-Exact Parity:** Apple Silicon MacBook (`a64macos`) == DGX Spark Grace (`aarch64`) == Raspberry Pi 5 `hub` (`aarch64`), identical `.omp` (`5948acfe...`) and stdout (`e2088df41af4f1f624e3e90aa5a8fe573bd5a619f4a081f9730ac4a50813d644`).
- **Static Hazard Scans (`omega-inspector scan --strict`):** `CLEAN` (`rc = 0`, `reg_over = 0`, `param_over6 = 0`) across both `.om` files (`src/omsci_yang_mills_su3_sharp_5op_bridge.om` `max_regs=11, reg_warn=0`, `src/omsci_yang_mills_su3_sharp_5op_bridge_publish.om`).
- **Capsule & Tamper Controls:** `verify-capsule PASS` (`rc = 0`), `6/6` internal controls (`rc = 61..66`), external 1-bit tamper on publisher `FAIL` (`rc = 61`, `0` B emitted).
- **Lean 4 Verification (`71/71` Clean, `0 sorry`, `0 native_decide`, `9/9` `neg_ctrl_*` Refuted):**
  - Spark Mathlib Lean 4.32.0 (`yang-lean-bridge`, Mathlib `81a5d257c8e410db227a6665ed08f64fea08e997`): `lake build SU3SharpClusteringGap SU3MultiLoopOpenBall SU3BlockingAndContinuumBridge` (`8,678/8,678` jobs, `rc = 0`, `8,285` lines, `60/60` `#print axioms` = `54` pos + `6` `neg_ctrl_*`, strictly `[propext, Classical.choice, Quot.sound]` / `[propext, Quot.sound]`). Full raw kernel log archived at `receipts/su3_sharp_5op_bridge_lean_axioms_receipt.txt`.
  - Spark Standalone Lean 4.36.0 (`proofs/SU3Milestone1DCompanion.lean`, `151` lines): `rc = 0`, `0` warnings, `11/11` `#print axioms` (`8` pos + `3` `neg_ctrl_*`, `9` zero-axiom `[]` + `2` std core).
- **Hardware Scope:** Pure CPU (`MacBook Apple Silicon a64macos`, `DGX Spark Grace aarch64`, `Raspberry Pi 5 aarch64`); zero C, zero `gcc`, zero Python, zero floats, zero Wolfram.

## Verbatim `#print axioms` Sample (`71/71` Audited in `receipts/su3_sharp_5op_bridge_lean_axioms_receipt.txt`)
```text
'YangMills.SU3SharpGap.su3_haar_entry_triple' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3SharpGap.su3_haar_entry_two_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3SharpGap.su3_adjugate_sub_one_trace_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3SharpGap.su3_sharp_unconditional_spectral_mass_gap_at_0235' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3SharpGap.neg_ctrl_u3_violates_su3_cubic_cofactor_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3SharpGap.neg_ctrl_su3RowSharp_gt_one_at_024' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3MultiLoop.su3FiveOpEnergy_gauge_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3MultiLoop.su3_fiveOp_box_spatial_clustering' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3MultiLoop.su3_fiveOp_open_ball_010' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3MultiLoop.su3_fiveOp_open_ball_neg_adjoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3MultiLoop.neg_ctrl_fiveOp_track3_k2_outside_ball' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3MultiLoop.neg_ctrl_raw_link_breaks_gauge_invariance' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3ContinuumBridge.su3_blocked_plaquette_clustering' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3ContinuumBridge.su3_kernel_minorization' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3ContinuumBridge.su3_part1_conditional_mass_gap_over_openai_ym' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3ContinuumBridge.neg_ctrl_su3_minorization_vanishes_at_large_volume' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3ContinuumBridge.neg_ctrl_block_translate_collapses_at_period_one' depends on axioms: [propext, Quot.sound]
'YangMills.SU3Milestone1DCompanion.su3RowSharp_at_0235_sq_lt_one' does not depend on any axioms
'YangMills.SU3Milestone1DCompanion.su3_5op_open_ball_010_certified' does not depend on any axioms
'YangMills.SU3Milestone1DCompanion.neg_ctrl_5op_track3_k2_outside_ball' does not depend on any axioms
```
