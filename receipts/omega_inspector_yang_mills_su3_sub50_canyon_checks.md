---
audit_metadata:
  standard: "2026-11-28"
  paper_stem: "yang_mills_su3_sub50_canyon"
  lean4:
    files:
      - "proofs/SU3StarCell56DSharp.lean"
      - "proofs/SU3StarCell56DSharpCompanion.lean"
    theorems_checked: 20
    sorry_count: 0
    native_decide_count: 0
    axioms:
      - "propext"
      - "Classical.choice"
      - "Quot.sound"
    negative_control: "refuted (9/9 broken-model controls refuted in Lean 4: 4 Mathlib Lean 4.32.0 + 5 standalone Lean 4.36.0)"
    broken_model_controls:
      - name: "neg_ctrl_polygon4_const_too_small"
        refuted: true
      - name: "neg_ctrl_heron_violates_triangle"
        refuted: true
      - name: "neg_ctrl_k2222_quartic_below_one_sixth"
        refuted: true
      - name: "neg_ctrl_sharp_ratio_mismatch"
        refuted: true
      - name: "neg_ctrl_polygon4_const_2_fails_3111"
        refuted: true
      - name: "neg_ctrl_heron_non_triangle_fails"
        refuted: true
      - name: "neg_ctrl_k2222_below_one_sixth_fails"
        refuted: true
      - name: "neg_ctrl_old_ratio_173_928_mismatch"
        refuted: true
      - name: "neg_ctrl_cliff_14_0_not_closed"
        refuted: true
---

# Omega Inspector & Lean 4 Audit Receipt — `yang_mills_su3_sub50_canyon`

- **Capsule (`paper/yang_mills_su3_sub50_canyon.omp`, `672` B):** SHA-256 `2b3c096d93eac5e9ac90f7df750221c655199095ee82f6ed051a7fb2d94ac75c` (`omh08_x0 = 0x0e87ad0156c417b4`, `root_digest = 0x0428b6aa4943446e`).
- **3-Node Bit-Exact Parity:** Apple Silicon MacBook (`a64macos`) == DGX Spark Grace (`aarch64`) == Raspberry Pi 5 `hub` (`aarch64`), identical `.omp` (`2b3c096d...`) and stdout (`d8eff0819ef8df3faa0fc2b86ae91f54745f2f09bbc780aaa06a3baba8be10d6`).
- **Static Hazard Scans (`omega-inspector scan --strict`):** `CLEAN` (`rc = 0`, `reg_over = 0`, `param_over6 = 0`) across all 5 `.om` files (`src/omsci_yang_mills_su3_sub50_canyon.om`, `src/omsci_yang_mills_su3_sub50_canyon_publish.om`, `src/su3_star56d_sharp.om`, `src/su3_sd_tomog_L32.om`, `src/su3_glueball_corr.om`).
- **Capsule & Tamper Controls:** `verify-capsule PASS` (`rc = 0`), `6/6` internal controls (`rc = 61..66`), external 1-bit tamper on publisher `FAIL` (`rc = 61`, `0` B emitted).
- **Hardware Scope:** Pure CPU (`MacBook Apple Silicon a64macos`, `DGX Spark Grace 20-core aarch64`, `Raspberry Pi 5 aarch64`); zero C, zero `gcc`, zero Python, zero Wolfram in all shipped `.om` artifacts.

## Lean 4 Independent Verification (`20/20` Clean, `0 sorry`, `0 native_decide`, `9/9` `neg_ctrl_*` Refuted)

### `proofs/SU3StarCell56DSharp.lean` (DGX Spark Mathlib Lean 4.32.0, `8/8`)
```text
'SU3StarCell56DSharp.heron_triangle_quartic_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharp.polygon4_quartic_sharp_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharp.k2222_heron_c4_quartic_7_over_40' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharp.su3_56d_sharp_ceiling_constants' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharp.neg_ctrl_polygon4_const_too_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharp.neg_ctrl_heron_violates_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharp.neg_ctrl_k2222_quartic_below_one_sixth' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharp.neg_ctrl_sharp_ratio_mismatch' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### `proofs/SU3StarCell56DSharpCompanion.lean` (DGX Spark Standalone Lean 4.36.0, `12/12`)
```text
'SU3StarCell56DSharpCompanion.heron_triangle_quartic_int' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharpCompanion.muirhead_sos_12pr_int' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharpCompanion.polygon4_endpoint_B_int' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharpCompanion.polygon4_endpoint_A_int' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharpCompanion.k2222_group_7_over_40_int' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DSharpCompanion.su3_56d_sharp_exact_rationals' does not depend on any axioms
'SU3StarCell56DSharpCompanion.su3_canyon_narrowing_exact' does not depend on any axioms
'SU3StarCell56DSharpCompanion.neg_ctrl_polygon4_const_2_fails_3111' does not depend on any axioms
'SU3StarCell56DSharpCompanion.neg_ctrl_heron_non_triangle_fails' does not depend on any axioms
'SU3StarCell56DSharpCompanion.neg_ctrl_k2222_below_one_sixth_fails' does not depend on any axioms
'SU3StarCell56DSharpCompanion.neg_ctrl_old_ratio_173_928_mismatch' does not depend on any axioms
'SU3StarCell56DSharpCompanion.neg_ctrl_cliff_14_0_not_closed' does not depend on any axioms
```
