# Audit Receipt — Paper #399 (`yang_mills_su3_balaban_averaged_block_spin`, Foundational Balaban Lemma #6)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `d8d3c61c92d481169b9e4f127d26f38e7230a4bc` (Module #23; cumulative suite 23 modules, 58,971 lines, 420/420 `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module (`proofs/yang_su3_mathlib/SU3BalabanAveragedBlockSpin.lean`):**
  - SHA-256: `a2e4e5c98214feb7b56232921e13f77ac4ecbde478b34f403c6f250f299da742` (`1,107` lines)
  - Spark `lake build SU3BalabanAveragedBlockSpin`: `Build completed successfully (8685 jobs). BUILD_RC=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`23/23` = `17` positive + `6` `neg_ctrl_01..06`): `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanAveragedBlockSpinCompanion.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`): `axioms: []` (16/16 strictly zero-axiom, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `39` `#print axioms` declarations (`25` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_straight_path_only_pins_one_of_eight`, `neg_ctrl_02_straight_path_asymptotic_overshoot`, `neg_ctrl_03_naive_untransported_sum_breaks_gauge_covariance`, `neg_ctrl_04_large_spread_avg_hits_zero_matrix`, `neg_ctrl_05_unnormalized_kernel_breaks_partition_function`, `neg_ctrl_06_single_path_stiffness_four_times_weaker` in Mathlib + `neg_ctrl_01..08` in zero-axiom companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_averaged_block_spin.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_averaged_block_spin_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_averaged_block_spin.omp` (672 bytes): SHA-256 `c6880fb326f73cf10a141d7ac9bb5d69b62360514b5276c147127bbb76c54d8b`
  - `omh08_x0`: `0x51a2811f4f1c259f`
  - `root_digest`: `0xbe3876feff3ac85f`
  - Witness stdout SHA-256 (3-node identical): `25902eda588a00b4268e8b350d057f8f13fd6b83743ff4cfd9d8f0b77a283844`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #397 (Lemma #5): https://zenodo.org/records/24884568
- Paper #396 (Lemma #4): https://zenodo.org/records/24884479
- Paper #393 (Lemma #3): https://zenodo.org/records/24882974
- Paper #382 (Lemma #2): https://zenodo.org/records/24870766
- Paper #380 (Lemma #1): https://zenodo.org/records/24869558

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$ on finite periodic tori of every size $M \ge 1$.
- This module constructs the gauge-covariant 8-path averaged block-spin kernel, proves exact unit-marginal / expectation preservation, and proves the $4\times$ transverse-face stiffness jump eliminating `straightPath`'s $1/8$-pinning obstruction.
- Weak-coupling polymer bounds for the averaged kernel, nonzero-polymer strong-coupling handoff (Lemma #7), the intermediate crossover band around $\beta = 6.0$, and the Clay Millennium continuum limit ($a \to 0$) remain explicitly OPEN.
