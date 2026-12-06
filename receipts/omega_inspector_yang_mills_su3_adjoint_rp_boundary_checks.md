---
audit_metadata:
  standard: "2026-11-28"
  paper_stem: "yang_mills_su3_adjoint_rp_boundary"
  lean4:
    files:
      - "proofs/su3_adjoint_rp_boundary/SU3ThreeOpTransferGap.lean"
      - "proofs/su3_adjoint_rp_boundary/SU3AdjointReflectionPositivity.lean"
      - "proofs/SU3AdjointRPCompanion.lean"
    theorems_checked: 48
    sorry_count: 0
    native_decide_count: 0
    axioms:
      - "propext"
      - "Classical.choice"
      - "Quot.sound"
    negative_control: "refuted (7/7 broken-model controls refuted in Lean 4: 3 Mathlib Lean 4.32.0 + 4 standalone Lean 4.36.0)"
    broken_model_controls:
      - name: "neg_ctrl_pos_mirror_012_008_006_strictly_pos"
        refuted: true
      - name: "neg_ctrl_cos2_pos_b_is_posDef"
        refuted: true
      - name: "neg_ctrl_single_adj_plaquette_even_power_nonneg"
        refuted: true
      - name: "neg_ctrl_pos_mirror_012_008_006_escapes_nogo"
        refuted: true
      - name: "neg_ctrl_single_adj_plaquette_even_power_nonneg_companion"
        refuted: true
      - name: "neg_ctrl_sextet_cancels_neg_adjoint_at_threshold"
        refuted: true
      - name: "neg_ctrl_pure_wilson_not_in_nogo"
        refuted: true
---

# Omega Inspector & Lean 4 Audit Receipt — `yang_mills_su3_adjoint_rp_boundary`

- **Capsule (`paper/yang_mills_su3_adjoint_rp_boundary.omp`, `672` B):** SHA-256 `700580a99dc578c97fb5b9494a3cf6da8aba9f02252812926274edb1476bfe7e` (`omh08_x0 = 0x640b517d4ae667e3`, `root_digest = 0xe988cfa3da34adf2`).
- **3-Node Bit-Exact Parity:** Apple Silicon MacBook (`a64macos`) == DGX Spark Grace (`aarch64`) == Raspberry Pi 5 `hub` (`aarch64`), identical `.omp` (`700580a9...`) and stdout (`9c796491cedf409bae77a5b83b869292d8ccd8e553b3f7b60ee9c8a34914bbb0`).
- **Static Hazard Scans (`omega-inspector scan --strict`):** `CLEAN` (`rc = 0`, `reg_over = 0`, `param_over6 = 0`) across both `.om` files (`src/omsci_yang_mills_su3_adjoint_rp_boundary.om` `max_regs=11, reg_warn=0`, `src/omsci_yang_mills_su3_adjoint_rp_boundary_publish.om`).
- **Capsule & Tamper Controls:** `verify-capsule PASS` (`rc = 0`), `6/6` internal controls (`rc = 61..66`), external 1-bit tamper on publisher `FAIL` (`rc = 61`, `0` B emitted).
- **Lean 4 Verification (`48/48` Clean, `0 sorry`, `0 native_decide`, `7/7` `neg_ctrl_*` Refuted):**
  - Spark Mathlib Lean 4.32.0 (`yang-lean-bridge`, Mathlib `81a5d257c8e410db227a6665ed08f64fea08e997`): `lake build SU3ThreeOpTransferGap SU3AdjointReflectionPositivity` (`8,678/8,678` jobs, `rc = 0`, `0` warnings, `5,122` lines, `19,884` cumulative across 13 `SU(3)` modules, `37/37` `#print axioms` = `34` pos + `3` `neg_ctrl_*`). Full raw kernel log archived at `receipts/su3_adjoint_rp_boundary_lean_axioms_receipt.txt`.
  - Spark Standalone Lean 4.36.0 (`proofs/SU3AdjointRPCompanion.lean`, `158` lines): `rc = 0`, `0` warnings, `11/11` `#print axioms` (`7` pos + `4` `neg_ctrl_*`, `7` zero-axiom `[]` + `2` `[propext]` + `2` std core).
- **Hardware Scope:** Pure CPU (`MacBook Apple Silicon a64macos`, `DGX Spark Grace aarch64`, `Raspberry Pi 5 aarch64`); zero C, zero `gcc`, zero Python, zero floats, zero Wolfram.

## Verbatim `#print axioms` Sample (`48/48` Audited in `receipts/su3_adjoint_rp_boundary_lean_axioms_receipt.txt`)
```text
'YangMills.SU3ThreeOp.su3_threeOp_quadratic_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3ThreeOp.su3_threeOp_twoStep_posSemidef_all_real' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3ThreeOp.su3_threeOp_unconditional_spectral_mass_gap_at_012_008_006' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3AdjointRP.su3_threeOp_not_posDef_of_three_b8_add_four_b6_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3AdjointRP.su3_fund_adj_posDef_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3AdjointRP.su3_track3_bypass_points_not_posDef' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3AdjointRP.su3_fund_adj_physical_transfer_neg_at_012_neg008' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3AdjointRP.su3_fund_adj_physical_transfer_neg_at_k3_bypass' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3AdjointRP.neg_ctrl_pos_mirror_012_008_006_strictly_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3AdjointRP.neg_ctrl_cos2_pos_b_is_posDef' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMills.SU3AdjointRP.neg_ctrl_single_adj_plaquette_even_power_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSU3AdjointRPCompanion.threeOp_cos2_coeff_neg_iff' does not depend on any axioms
'YangMillsSU3AdjointRPCompanion.neg_ctrl_pos_mirror_012_008_006_escapes_nogo' does not depend on any axioms
'YangMillsSU3AdjointRPCompanion.neg_ctrl_sextet_cancels_neg_adjoint_at_threshold' does not depend on any axioms
'YangMillsSU3AdjointRPCompanion.neg_ctrl_pure_wilson_not_in_nogo' does not depend on any axioms
```
