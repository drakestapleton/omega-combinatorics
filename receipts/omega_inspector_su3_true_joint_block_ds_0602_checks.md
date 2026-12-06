# Omega Principia Verification Receipt: `su3_true_joint_block_ds_0602`

- **Title:** Unconditional Full-Hilbert-Space 4D $\mathrm{SU}(3)$ Wilson Mass Gap Across $(0, 301/500] = (0, 0.6020]$ ($L \ge 5$) via True-Joint Non-Additive $W_{1,d_B}$ Source-First Sequential Disintegration Block Dobrushin--Shlosman and Zero-Choice Lean 4
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (`CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED`: Apple Silicon MacBook ARM64 + DGX Spark Grace AArch64 CPU + Raspberry Pi 5 `hub` AArch64; zero GPU/MC/4D-grid dependency)
- **Related Live Zenodo Records:**
  - Paper #385: https://zenodo.org/records/24875461
  - Paper #387: https://zenodo.org/records/24876950
  - Paper #390: https://zenodo.org/records/24882700
  - Paper #391: https://zenodo.org/records/24882753
  - Paper #392: https://zenodo.org/records/24882894
  - Paper #394: https://zenodo.org/records/24883039
  - Paper #414: https://zenodo.org/records/24886895
  - Paper #425: https://zenodo.org/records/24890190
  - Paper #442: https://zenodo.org/records/24893764

## 1. Dual-Node Zero-Choice Lean 4 Formal Certification & Mathlib `ℝ` Instantiation
- **File:** `proofs/SU3TrueJointBlockDSLaw.lean` (`1,585` lines, SHA-256 `9783266e6b1cfbf8d435c3d45cdaf9b69b7832243baa90347aea179ebdce3ab0`)
- **Toolchains:** MacBook `Lean 4.32.2` (`3.30s`, `495 MiB` RSS) == DGX Spark `Lean 4.36.0` (`1.69s`, `498 MiB` RSS; `rc=0`, `0` warnings, `0` errors)
- **Declarations:** `30/30` (`thm_01..thm_16` positive + `neg_ctrl_01..neg_ctrl_14` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, **ZERO `Classical.choice`**
- **#print axioms:** `axioms: [propext, Quot.sound]` (strictly subsets of `{propext, Quot.sound}`: `thm_10` uses `[]`, `thm_01/04/09` and `neg_ctrl_03/08` use `[propext]`, all remaining use `[propext, Quot.sound]`; zero `Classical.choice`, zero non-standard axioms)
- **broken_model_controls:** `14/14 PASS` (`neg_ctrl_01..neg_ctrl_14` executed in kernel, including `neg_ctrl_01` 2D Ising `(a_i, b_i)` pair counterexample, `neg_ctrl_06` `ti=0` `L^inf`, `neg_ctrl_07` `L^2` pair-contract counterexample, `neg_ctrl_11..13` above-frontier witnesses `NC2..NC4`, and `neg_ctrl_14` honest open boundary)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `2bdaedbf6fcfae7c5131d0d7efb36d333a448ba2440f411d2a133aab0b5b3dc6` (byte-identical)
- **Spark Mathlib `ℝ` Instantiation (`~/workspace/yang-lean-bridge`):** `REAL_INST_RC=0` (`0` errors, `0` warnings; `OrderedExpField ℝ` faithfully instantiated with `Real.exp` and `Real.log`)

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_true_joint_block_ds.om` (`2,661` lines, SHA-256 `6d92816941548be6351de16626bab9974ab17856c91f983f49f00412e6530c64`): `rc=0`, `verdict=CLEAN`, `functions=155, edges=331, max_regs=15, spill_regs=0, param_over6=0, call_cycles=0`; zero C/gcc/Python/Wolfram/MC/4D-grids/transfer-matrix/heuristics; 2-node bit-exact parity (`MacBook a64macos == Spark aarch64`, `TRUE_JOINT_CERT_PASS=9 CERT_FAIL=0 MAX_ALPHA_TJ=0.9932 MIN_GAP_LO=0.0068 FRONTIER_BETA=0.6020`, `NC1_ISING_PAIR=4.0000`, `NC2..NC4=1.0660/1.0820/1.1199`, stdout SHA-256 `4567bcaf23bfd2863cfbab109c1a011cd3b179fd68957c27e4d5dc931136e12b`)
- `src/omsci_su3_true_joint_block_ds_0602.om` (SHA-256 `b17ffdcc9751bf16019ff60543d30798e2cbd3c22f925c4f05c8027cdf355641`): `rc=0`, `verdict=CLEAN`, `functions=36, edges=59, max_regs=11, reg_warn=0, spill_regs=0, eager_bounds=0`; 3-node bit-exact witness `.out` SHA-256 `1111605504c1735d996ae24673b188122ba008b16bfccf4454cd2d6108436e0e`
- `src/omsci_su3_true_joint_block_ds_0602_publish.om` (SHA-256 `178abe708c3bdfaa961c2a2c3a8597850a6fc300c0d68402f1ffb742cef7668b`): `rc=0`, `verdict=CLEAN`, `functions=18, edges=30, max_regs=11, reg_warn=0, spill_regs=0, eager_bounds=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_true_joint_block_ds_0602.omp` (`672` bytes)
- **`omh08_x0`:** `0x94f668634f8d41a0`
- **`root_digest`:** `0x6871a1ec24a6c7a9`
- **3-Node Native Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS`, SHA-256 `31d1ccd9693f06fd6f25e8960270c89d0fbced6f80bf87d00540d54b4ebab3bb`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_true_joint_block_ds_0602_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS`
    - `paper/su3_true_joint_block_ds_0602.tex`: SHA-256 `aa1f0f55631bf9f6b747477b8163bebec95394e85c3f67e031563b33c55892c9`
    - `paper/su3_true_joint_block_ds_0602.zenodo.json`: SHA-256 `44baa0c636b1563adfd11ff9d2055df455742a48238fdfff974c44f2f41d7afb`
    - `paper/su3_true_joint_block_ds_0602.cff`: SHA-256 `8463f5a02db5b7a5020bc1872d70bf0fe82bd9127e2a087e5e29e733d85057b7`
  - External 1-bit tamper control (`seek=192`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_true_joint_block_ds_0602.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|We|our|Our|us|Us|ourselves|Ourselves)\b`): `0` hits (`PASS`)
  - Spark `tectonic -X compile paper/su3_true_joint_block_ds_0602.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF (`145,078` B) SHA-256 `4ce09bc6565b1d98c2ac10ab246a5d969a50dc838f329631bda949f864f80a13`

## 4. Certified True-Joint Frontier, Independent Replay & Honest Boundary
- **Gap-Free 10-Interval Unconditional True-Joint Cover (Fixed `a = 1`, Periodic `L^3 x inf`, Temporal Gauge `U_0 = I`, Zero MC, Zero 4D Grids):**
  - Rung 0 (Landed Mathlib Paper #392): `(0, 0.4510]`, `L >= 2`, `q <= 9999/10000`
  - Rung 1 (`B_{cube3}`, `12` links, `6` faces, `b_t = 1`, `64` subsets): `[0.4510, 0.5830]` (`5` closed intervals), `L >= 3`, max `alpha_TJ = 0.9932` (`gap_lo >= 0.0068`)
  - Rung 2 (`B_{2x1x1}`, `20` links, `11` faces, `3`-axis rot, `b_t = 1`, `2,048` subsets): `[0.5830, 0.5960]` (`2` closed intervals), `L >= 4`, max `alpha_TJ = 0.9907` (`gap_lo >= 0.0093`)
  - Rung 3 (`B_{3x1x1}`, `28` links, `16` faces, `3`-axis rot, `b_t = 1`, `65,536` subsets, `mid_C1`): `[0.5960, 0.6020]` (`2` closed intervals), `L >= 5`, max `alpha_TJ = 0.9905` (`gap_lo >= 0.0095`)
- **Uniform Global Bound (`∀ beta in (0, 301/500] = (0, 0.6020], ∀ L >= 5`):** `max alpha_TJ = 9932/10000 < 1` and `Delta(beta, L) >= -log(9932/10000) >= 68/10000 = 0.0068 > 0` across `[0.4510, 0.6020]` (`q_all <= 9999/10000`, `Delta >= 0.0001 > 0` across all `(0, 0.6020]`), widening Paper #392 (`0.4510`) by `+33.48%` and Paper #442 (`0.4670`) by `+28.91%`.
- **Independent Adversarial Verifier Sign-Off (`@beta16-verifier`, `#422`):** `sh scripts/replay_true_joint_block_ds_0602.sh --spark` (verifier commit `8bbe1dbf4636989cf79c18d2b4b946005cc68379`, `PASS`), after catching and resolving the omitted `Z_{A \setminus f}` numerator in `evalTypeIIFaceSelf` via exact cancellation (`zRat = min((2-zMin)/zMin, 1 + (2-zMin)*dZ_raw/zMin)`) and outward rounding of `coshM1DivM2`.
- **Honest Boundary:** Fixed lattice spacing `a = 1`; `(0.6020, 1.00]`, the analytic middle crossover canyon `(1, 6]`, and the Clay Millennium continuum limit (`a -> 0`) remain explicitly OPEN.
