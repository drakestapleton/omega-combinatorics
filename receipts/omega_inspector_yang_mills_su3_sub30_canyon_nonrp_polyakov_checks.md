# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_sub30_canyon_nonrp_polyakov` (Wave 11)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/Python/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`). Accelerator execution: `NOT_RUN` (CPU-only execution).

## 1. Static `omega-inspector scan --strict` Checks (`4/4` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_sub30_canyon_nonrp_polyakov.om` (`95914beab65dd0da2783f02a06e858fe3fa19687e11fa387faf22a6179c7fada`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=61`, `edges=119`, `max_regs=13`, `reg_over=0`, `param_over6=0`
- `src/su3_star56d_cubic.om` (`b0e202b5455554d6708491046f8e736bb3d9a73504d2f50c5a05501f1d08aa70`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=36`, `edges=75`, `max_regs=13`, `reg_over=0`, `param_over6=0`
- `src/su3_nonrp_polyakov.om` (`40c5c33b3a61df90d1b3e439e242ba413988b7042ee122ade0800c614a620a2d`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=141`, `edges=256`, `max_regs=13`, `reg_over=0`, `param_over6=0`
- `src/omsci_yang_mills_su3_sub30_canyon_nonrp_polyakov_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_sub30_canyon_nonrp_polyakov.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `92cb61ad21451e969d06f6c6550026691e8cefc88eac79a26ac2789d319554cf`
  - `omh08_x0 = 0x277c4876e11835d4`, `root_digest = 0xf085613f5292e21b`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `verdict=PASS`
  - External 1-bit tamper on `verify-capsule`: `FAIL (rc=62)`; on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_sub30_canyon_nonrp_polyakov.om` `.out`: `e41f4fa7598bfc1fcfb977b13e7cee3a6acc874e26f87065247f126976aca63b` (`3/3` identical)
  - `su3_star56d_cubic.om` `.out`: `409fad80de68d47da8da764454c3b1ebb694c69d83d2e635a1b7840fdbd00280` (`3/3` identical)

## 3. Verbatim Lean 4 `#print axioms` Logs (`23/23` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 12/12 PASS`, `negative_controls: 12`, proving non-vacuity): `neg_ctrl_cubic_secant_fails_above_M`, `neg_ctrl_uncorrelated_underestimates_k2222`, `neg_ctrl_minkowski_4594_too_small`, `neg_ctrl_ey3_above_jensen_cube`, `neg_ctrl_alpha3_above_0036`, `neg_ctrl_canyon_not_below_29x`, and `neg_ctrl_wave8_not_sub30x`.

### 3.1 Spark Mathlib Lean `4.32.0` (`proofs/SU3StarCell56DCubic.lean`, SHA-256 `3d58a54e2fc02b70d192b32d8160b0c054e3bc2ba900308749c9c3867b6a2305`, `12/12` = `6` pos + `6` `neg_ctrl_*`, `0` errors, `0` warnings)

```text
'SU3StarCell56DCubic.cubic_exp_secant_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.cubic_polar_radial_expectation_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.exact_k2222_quartic_third_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.minkowski_l3_rational_closure' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.su3_56d_cubic_minkowski_4595' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.exact_alpha3_and_sub30_canyon' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.neg_ctrl_cubic_secant_fails_above_M' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.neg_ctrl_uncorrelated_underestimates_k2222' does not depend on any axioms
'SU3StarCell56DCubic.neg_ctrl_minkowski_4594_too_small' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.neg_ctrl_ey3_above_jensen_cube' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.neg_ctrl_canyon_not_below_29x' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubic.neg_ctrl_wave8_not_sub30x' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### 3.2 Zero-Mathlib Standalone Lean `4.36.0` (`proofs/SU3StarCell56DCubicCompanion.lean`, SHA-256 `a6ea6b99a2ccf0f85569490df9cae375d633313f11ff593ea0ba4166b3e71a70`, `11/11` = `5` pos + `6` `neg_ctrl_*`, `10/11` zero-axiom `[]`, `0` errors, `0` warnings)

```text
'SU3StarCell56DCubicCompanion.k2222_structure_and_symmetry' depends on axioms: [propext, Classical.choice, Quot.sound]
'SU3StarCell56DCubicCompanion.p8_exact_specializations' does not depend on any axioms
'SU3StarCell56DCubicCompanion.exact_k2222_quartic_third_moment' does not depend on any axioms
'SU3StarCell56DCubicCompanion.polar_commutator_cube_and_minkowski_4595' does not depend on any axioms
'SU3StarCell56DCubicCompanion.exact_alpha3_and_sub30_canyon' does not depend on any axioms
'SU3StarCell56DCubicCompanion.neg_ctrl_uncorrelated_underestimates_k2222' does not depend on any axioms
'SU3StarCell56DCubicCompanion.neg_ctrl_minkowski_4594_too_small' does not depend on any axioms
'SU3StarCell56DCubicCompanion.neg_ctrl_ey3_above_jensen_cube' does not depend on any axioms
'SU3StarCell56DCubicCompanion.neg_ctrl_alpha3_above_0036' does not depend on any axioms
'SU3StarCell56DCubicCompanion.neg_ctrl_canyon_not_below_29x' does not depend on any axioms
'SU3StarCell56DCubicCompanion.neg_ctrl_wave8_not_sub30x' does not depend on any axioms
```

## 4. Live 4D `SU(3)` Spark Grace CPU Factorized Collinear `K9` Multi-Hit Runs (`8/8` Verified)
- `run1` `4x3x6x6` `(0.0, -8.0)`: `POLY_8(d=1) = -0.0002145 +/- 0.0000371` (`-5.78 sigma`), `unit_err = 0.000000`
- `run2` `4x3x6x6` `(0.0, -12.0)`: `POLY_8(d=1) = -0.0003358 +/- 0.0000581` (`-5.78 sigma`), `unit_err = 0.000000`
- `run3` `4x3x6x6` `(0.305, -8.0)`: `POLY_8(d=1) = -0.0001621 +/- 0.0000321` (`-5.05 sigma`), `unit_err = 0.000000`
- `run4` `4x3x6x6` `(2.0, -8.0)`: `POLY_8(d=1) = -0.0001369 +/- 0.0000358` (`-3.83 sigma`), `POLY_3(d=1) = +0.0002341 +/- 0.0000500` (`+4.68 sigma`, `+6.03 sigma` separation), `unit_err = 0.000000`
- `run8` `4x3x6x6` `(2.0, -24.0)`: `POLY_8(d=1) = -0.0008382 +/- 0.0001107` (`-7.57 sigma`), `unit_err = 0.000000`
- `run5` `4x3x6x6` `(0.305, +4.0)`: `POLY_8(d=1) = +0.0014080 +/- 0.0000642` (`+21.92 sigma`), `unit_err = 0.000000`
- `run6` `4x3x6x6` `(2.0, +4.0)`: `POLY_8(d=1) = +0.0042320 +/- 0.0001792` (`+23.61 sigma`), `POLY_3 = +58.02 sigma`, `BRIDGE_7 = +6.92 sigma`, `unit_err = 0.000000`
- `run7` `4x4x6x6` `(0.0, -8.0)`: `POLY_8(d=1) = -0.0000019 +/- 0.0000104` (`-0.18 sigma`, `5.52 sigma` odd-vs-even contrast), `unit_err = 0.000000`
- Combined Stouffer across all 5 odd-cycle `beta_8 < 0` runs: **`-12.53 sigma` (`p < 3e-36`)**.
