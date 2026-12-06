# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_exact_floor_blocked_rp` (Wave 13)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`4/4` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_exact_floor_blocked_rp.om` (`2e11434e18f30eaf3932e7c690406af610cf684cc9ab4629354f7a6941570efc`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=65`, `edges=137`, `max_regs=14`, `reg_over=0`, `param_over6=0`
- `src/su3_star56d_exact_floor.om` (`71fff539d5592cdf240f276ed4205a6c9dcafd346ccb150c5fd3c100a31b071f`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=40`, `edges=92`, `max_regs=14`, `reg_over=0`, `param_over6=0`
- `src/su3_blocked_rp_check.om` (`48ea4c446af295ac3014474759afe5a700c3c859a0c19bb83f5e115d85ee0caa`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=128`, `edges=242`, `max_regs=13`, `reg_over=0`, `param_over6=0`
- `src/omsci_yang_mills_su3_exact_floor_blocked_rp_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_exact_floor_blocked_rp.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `766928dba929f450ee529f76d8e98149425488c7dcfb07d080569223c8e6a02a`
  - `omh08_x0 = 0x5dbe2db6e57c485d`, `root_digest = 0x7743f06e302bd4f4`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_exact_floor_blocked_rp.om` `.out`: `267caad1ca1934e60412e4c59a2073bf725fd4cd132bd20d6508efae9050d824` (`3/3` identical)
  - `su3_star56d_exact_floor.om` `.out`: `021e277e0453746750784f5e801b39f98927da1d8a0882d1dba7d2c8a4c75e47` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Logs (`20/20` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 12/12 PASS`, `negative_controls: 12`, proving non-vacuity): `neg_ctrl_cubic_taylor_not_upper_bound`, `neg_ctrl_cross_exceeds_uncorrelated`, `neg_ctrl_comm_var_positive`, `neg_ctrl_minkowski_4023_too_small`, `neg_ctrl_canyon_not_below_28x`, `neg_ctrl_wave11_not_sub29x`, and `neg_ctrl_single_star_floor_not_below_16x`.

### 3.1 Spark Mathlib Lean `4.32.0` (`proofs/SU3StarCell56DExactFloor.lean`, SHA-256 `aea8b862ecd5d6cc3b527934bef877978f7bb1afa166b4fc4b039b80a51e74ed`, `11/11` = `5` pos + `6` `neg_ctrl_*`, `0` errors, `0` warnings)

```text
'SU3StarCell56DExactFloor.exp_sub_one_ge_cubic_taylor' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.convex_exp_sub_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.exact_zero_slack_second_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.sharp_minkowski_4024' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.sharp_canyon_and_floor_proximity' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.neg_ctrl_cubic_taylor_not_upper_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.neg_ctrl_cross_exceeds_uncorrelated' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.neg_ctrl_minkowski_4023_too_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.neg_ctrl_canyon_not_below_28x' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.neg_ctrl_wave11_not_sub29x' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloor.neg_ctrl_single_star_floor_not_below_16x' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### 3.2 Zero-Mathlib Standalone Lean `4.36.0` (`proofs/SU3StarCell56DExactFloorCompanion.lean`, SHA-256 `b7242120f1950276a92882ca5a0e581f9064fd6a592a78709a85c2c4dd32c831`, `9/9` = `3` pos + `6` `neg_ctrl_*`, `8/9` zero-axiom `[]` on Spark 4.36.0 / `9/9` on MacBook 4.32.2, `0` errors, `0` warnings)

```text
'SU3StarCell56DExactFloorCompanion.exact_576pair_cross_and_comm_moments' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DExactFloorCompanion.exact_ey2_and_sharp_minkowski_4024' does not depend on any axioms
'SU3StarCell56DExactFloorCompanion.sharp_alpha3_sub29_canyon_and_floor_gap' does not depend on any axioms
'SU3StarCell56DExactFloorCompanion.neg_ctrl_cross_exceeds_uncorrelated' does not depend on any axioms
'SU3StarCell56DExactFloorCompanion.neg_ctrl_comm_var_positive' does not depend on any axioms
'SU3StarCell56DExactFloorCompanion.neg_ctrl_minkowski_4023_too_small' does not depend on any axioms
'SU3StarCell56DExactFloorCompanion.neg_ctrl_canyon_not_below_28x' does not depend on any axioms
'SU3StarCell56DExactFloorCompanion.neg_ctrl_wave11_not_sub29x' does not depend on any axioms
'SU3StarCell56DExactFloorCompanion.neg_ctrl_single_star_floor_not_below_16x' does not depend on any axioms
```

## 4. Live 6-Run `2x`-Blocked Spark Grace CPU Verification (`8x6x8x8 -> 4x3x4x4`, `unit_err = 0.000000`)
- `blk4` `(5.50, 0)` `alpha=0.50`: `BLK_POLY_8(d=1) = -0.0031 +/- 0.0023` (`-1.36 sigma`, confined null)
- `blk1` `(5.70, 0)` `alpha=0.50`: `BLK_POLY_8(d=1) = +0.0027 +/- 0.0023` (`+1.17 sigma`), `BLK_POLY_3 = +21.88 sigma`
- `blk2` `(5.85, 0)` `alpha=0.50`: `BLK_POLY_8(d=1) = +0.0133 +/- 0.0033` (`+4.08 sigma`), `P0 = +3.55 sigma`, `d=2 = +3.04 sigma`
- `blk3` `(6.00, 0)` `alpha=0.50`: `BLK_POLY_8(d=1) = +0.0352 +/- 0.0051` (`+6.91 sigma`), `P0 = +9.05 sigma`, `d=2 = +7.84 sigma`, `BLK_POLY_3 = +12.48 sigma`
- `blk5` `(5.85, 0)` `alpha=0.00`: `BLK_POLY_8(d=1) = -0.0048 +/- 0.0028` (`-1.72 sigma`, un-stapled control)
- `blk6` `(2.00, -8.0)` `alpha=0.50`: `BLK_POLY_8(d=1) = +0.0057 +/- 0.0026` (`+2.24 sigma` POSITIVE restoration under `d_fine = 2` vs `-3.83 sigma` bare `d_fine = 1` in Paper #360!)
