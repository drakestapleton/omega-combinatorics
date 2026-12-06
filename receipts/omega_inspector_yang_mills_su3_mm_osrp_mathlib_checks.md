# Audit Receipt — Paper #404 (`yang_mills_su3_mm_osrp_mathlib`, Mathlib Modules #25–#26)

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `29bff1789d10ee4153ee1e097184b63ee0bd3545` (Modules #25–#26; cumulative suite 26 modules, 70,541 lines, 503/503 `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #25 (`proofs/yang_su3_mathlib/SU3MakeenkoMigdalCerts.lean`):**
  - SHA-256: `aa7dd7edab4e765bb2b4b532f918ef072242aff7144de8f175fd552b9f355959` (`2,040` lines)
  - `#print axioms` (`17/17` positive): `axioms: [propext, Classical.choice, Quot.sound]`
- **Mathlib Lean 4.32.0 Module #26 (`proofs/yang_su3_mathlib/SU3MakeenkoMigdalMathlib.lean`):**
  - SHA-256: `9c50a3f886f8ade2a90c7da86e82fb18552578644fcd865172cbb7971371b659` (`7,207` lines)
  - Spark `lake build SU3MakeenkoMigdalCerts SU3MakeenkoMigdalMathlib`: `Build completed successfully (8682 jobs). BUILD_RC=0`, `0` errors, `0` warnings, `0 sorry`, `0 native_decide`
  - `#print axioms` (`40/40` = `33` positive + `7` `neg_ctrl_01..07`): `axioms: [propext, Classical.choice, Quot.sound]` (`neg_ctrl_01` zero `Classical.choice`, `neg_ctrl_06` strictly `[propext]`)
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3MakeenkoMigdalMathlibCompanion.lean`):**
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` AND Spark Lean `4.36.0` (`diff -u` empty)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext, Quot.sound]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `73` `#print axioms` declarations (`58` positive + `15` negative controls).
- broken_model_controls: 15 (`neg_ctrl_01_no_periodic_torus_has_both_site_and_diag_rp`, `neg_ctrl_02_u3_minus_id_breaks_deltoid_and_half_bound`, `neg_ctrl_03_point_minus_half_violates_steiner_deltoid`, `neg_ctrl_04_overtight_two_thirds_K_sq_refuted_on_G3`, `neg_ctrl_05_drop_tracelessness_breaks_casimir`, `neg_ctrl_06_tampered_dual_cert_rejected`, `neg_ctrl_07_false_canyon_bound_exceeding_mc_rejected` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_mm_osrp_mathlib.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_mm_osrp_mathlib_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_mm_osrp_mathlib.omp` (672 bytes): SHA-256 `d05597e805cc281e292f49715ece5d691b884a73c980ee492b56533f958e5621`
  - `omh08_x0`: `0x13a5b8a88fd8dec6`
  - `root_digest`: `0x0afa67d14d284bb1`
  - Witness stdout SHA-256 (3-node identical): `69ce1d14e83bb56d98aef4647a0a2c9171b1ba8900a378045dd8c6daa93f1d48`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper `rc=61`, `0` bytes emitted.

## 3. Cross-Cited Preprints (HTTP 200 Verified)
- Paper #388 (Standalone MM+OS-RP SOS): https://zenodo.org/records/24879616
- Paper #398 (Zero-Diagonal-RP m=3): https://zenodo.org/records/24884642
- Paper #392 (0.451 full-Hilbert gap): https://zenodo.org/records/24882894
- Paper #390 (m=2 gap): https://zenodo.org/records/24882700

## 4. Honest Mathematical Scope Boundary
- All theorems hold at fixed lattice spacing $a > 0$.
- On symmetric finite boxes $[-N, N]^4$ ($N \ge 1$) and $N \to \infty$ cluster points, `FeasibleSysA`, all 8 canyon plaquette lower bounds (`0.02581..0.52809`), and $\mathbb{E}[\chi_8] > 0$ at $\beta = 5.7, 6.0$ are **100% UNCONDITIONAL** directly from Mathlib `su3Haar` and `PublicWilson.wilsonLaw`.
- Two-sided upper bounds remain conditional on `FeasibleSysB` (to be discharged unconditionally via Zero-Diagonal-RP `SysM3`); the $\beta = 0.5$ contraction is single-plaquette channel only (full-Hilbert-space Mathlib ceiling remains $\beta \le 0.451$); and the Clay Millennium continuum limit ($a \to 0$) remains explicitly OPEN.
