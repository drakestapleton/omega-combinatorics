# Audit Receipt — Foundational Balaban Lemma #16 (`yang_mills_su3_balaban_sub100_uv_collapse`)

- **Date:** 2026-12-06
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `1ba51b7bb0ef2adb735bb11e066f15fe8211d232` (4-way `HEAD == spark/main == origin/main == github/main`; `INTERPLANE_HTTP=200`, `GITHUB_HTTP=200`; Module #40; cumulative suite `40` modules, `130,318` lines, `769/769` `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Module #40 (`proofs/yang_su3_mathlib/SU3BalabanSub100UVCollapse.lean`):**
  - SHA-256: `864dee19a30a01af7acc70406cbfd580203455f9621cd207a01733f408dd624f` (`10,856` lines)
  - Spark `lake build SU3BalabanSub100UVCollapse`: `Build completed successfully (8695 jobs). BUILD_RC=0` (`535s`, `15.04 GiB` peak RSS, `0` swaps), `0` errors, `0` warnings, `0 sorry`, `0 native_decide` (local 8 GB MacBook Mathlib rebuild `NOT_RUN` per `1.5 GiB` MacBook RAM safety guard)
  - `#print axioms` (`29/29` = `23` positive + `6` `neg_ctrl_01..06`): strictly `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3BalabanSub100UVCollapseCompanion.lean`):**
  - SHA-256: `8ac77a29f8ed604a5cda5f17fd2f5fdc9cabab49d79c5858ba7cb16db841cc03` (`182` lines)
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` (`nice -n 15 lean -j 1`) AND Spark Lean `4.36.0` (`1.05s`, `685.6 MiB` peak RSS `<= 1.5 GiB`, `0` swaps; axiom output SHA-256 `31a9b456b908de9dc44432cc5eb2229cee9f33377a7ba4113ec998743154234f`)
  - `#print axioms` (`16/16` = `8` positive + `8` `neg_ctrl_01..08`, `15/16` strictly `[]`, `1/16` `[propext]`, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `45` `#print axioms` declarations (`31` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_lemma15_bfs_allM_fails_at_93`, `neg_ctrl_02_lemma15_bfs_Mge2_fails_at_93`, `neg_ctrl_03_sixth_power_peierls_fails_at_93`, `neg_ctrl_04_cut_locus_diag_minus1_attains_four_thirds`, `neg_ctrl_05_bfs_has_seven_four_chord_plaqs_vs_zero_balanced`, `neg_ctrl_06_canyon_open_at_beta_6_for_sub100_uv_estimate` in Mathlib + `neg_ctrl_01..08` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sub100_uv_collapse.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`, `param_over6=0`), SHA-256 `e73eac1ba98e1afab8f383b923983c3c9215939a6248fd9560411c69fd571821` (`591` lines)
- `omega-inspector scan --strict src/omsci_yang_mills_su3_balaban_sub100_uv_collapse_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`, `param_over6=0`), SHA-256 `111b7083c85169eb9f1512732d1cb2604de6cbfadd98a89527da78a3b986a1f8` (`329` lines)
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_balaban_sub100_uv_collapse.omp` (`672` bytes): SHA-256 `b764aa1481b787b9574032ea9a95e7ea43bd1ea392f1f22f8dd21b9cb08ad4d3`
  - `omh08_x0`: `0x75bf5081a0876244`
  - `root_digest`: `0x337e945e102dddb1`
  - Witness stdout SHA-256 (3-node identical): `ab7174a84e4d37676179c43ae47eef8730fc69680db779a1f79bcbf17590b2ee`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper (`byte 192 ^= 1`) `rc=61`, `0` bytes emitted.
- **2-Node Bit-Exact Fail-Closed Publisher (`MacBook == Spark`) & PDF Gate:**
  - `paper/yang_mills_su3_balaban_sub100_uv_collapse.tex`: SHA-256 `f3c780868d4add5cb08af0f0ef2fb4315d44a7057bb3069f86babb77dfb4479a`
  - `paper/yang_mills_su3_balaban_sub100_uv_collapse.zenodo.json`: SHA-256 `8963280b7251c8c415879bb149f80df3499758f8d8316f36c035116b059fe9df` (`JSON_VALID=PASS`)
  - `paper/yang_mills_su3_balaban_sub100_uv_collapse.cff`: SHA-256 `7a6307271751deeda75655aecca2473596213efcf11f47108937e3ae0e712145`
  - `paper/yang_mills_su3_balaban_sub100_uv_collapse.pdf` (`101,946` bytes): SHA-256 `18a81fd173b287c49a65ba08e6276f3b2f59bf57502054b8f53649dd6f506418`, Spark `tectonic rc=0`, `OVERFULL_HBOX=0`, `PLURAL_HITS=0`.

## 3. Cross-Cited Preprints (Canonical Live Zenodo URLs, Verified `HTTP 200`)
- Paper #447 (Pure-Wilson `0.8345` OS-RP Cluster World Record): https://zenodo.org/records/24896372
- Paper #442 (Module #39 True-Joint `0.4670` Mathlib Block-DS): https://zenodo.org/records/24893764
- Paper #435 (Lemma #15): https://zenodo.org/records/24891986
- Paper #427 (Lemma #14): https://zenodo.org/records/24890312
- Paper #425 (Pure-Wilson `0.6990` Cluster): https://zenodo.org/records/24890190
- Paper #421 (Lemma #13): https://zenodo.org/records/24889724
- Paper #414 (Lemma #12): https://zenodo.org/records/24886895
- Paper #411 (Lemma #11): https://zenodo.org/records/24886182

## 4. Honest Mathematical Scope & Open Boundaries
- **Verified Scope:** Fixed lattice spacing `a > 0`, 4D `SU(3)` Wilson lattice gauge theory (`PublicWilson.wilsonLaw su3GaugeGroup`, `su3Haar`, `balAxialFix`, `balDampedHessianOp`, `su3BalDampedGaussWeight`), ALL finite lattice sizes `M : ℕ+` (`M = 1, 2, 3, ...`, ZERO `M >= 2` restriction!). Proves `3.35x` sharper `D_8^* = Z^8 union (Z + 1/2)^8` lattice covering (`<= 31,000 beta^4` for all `beta >= 90`); `6`-oriented-species fixed-orientation Peierls (`16 * pf^1`, eliminating Lemma #15's `1/6` Hölder exponent) at cut-locus-safe `delta = 5/4 < 4/3` (`Re Tr U_p >= -3/4 > -1`, excluding `diag(-1,-1,1)`) and exact vortex-exclusion `delta = 1` (`Re Tr U_p >= 0`); first-principles `7`-species `(N_9 SF, 6 x N_33 Oriented LF)` Fernández–Procacci partition non-vanishing (`BUD_SF = 277,977/10^7`, `BUD_LF = 938/10^9`); balanced zero-`4`-chord `Q_4` spanning tree `balTree15` (`0` four-chord plaquettes vs `7` BFS, `16/24` zero-cubic, `43` active face-bridges, `lambda_min >= 4/51`) with exact `M = 1` inverse `balInvM1` and unimodular contiguous-`M = 2` `balStar9` flows slashing cubic cumulants `4.06x–6.13x` to `1.31/beta` (`M = 1`), `1.14/beta` (`M = 2`), and `1.13/beta` (`M >= 3`); first-principles real symmetric Loewner trace-square monotonicity (`0 <= A <= B => Tr(A^2) <= Tr(B^2)` via `Matrix.IsHermitian.spectral_theorem`) slashing full-24 vacuum-subtracted quartic variance `3.55x` to `98/beta^2` (`M = 1`) and `110/beta^2` (`M >= 2`); and unconditional sub-`100` all-`M` 5-channel UV collapse + exact 2-loop `R_Lambda^{exact}` invariance for **`beta >= 93`** (`delta = 5/4`, `exp(+/- 1/46)`, cutting the Mathlib canyon vs Paper `#442` `0.4670` below `200x` to `199.1x` and vs Paper `#447` `0.8345` OS-RP cluster to `111.4x`) and **`beta >= 120`** (`delta = 1`, `exp(+/- 1/60)`).
- **Open Boundaries (NOT Proved):** `beta >= 93` (`delta = 5/4`) and `beta >= 120` (`delta = 1`) are strictly where this sharp analytic upper estimate certifies multi-step UV stability across all `M : ℕ+` (not physical failure bounds below `93`). The remaining intermediate crossover canyon between verified unconditional strong-coupling frontiers (`0.4670` Mathlib / `0.8345` OS-RP cluster) and `beta = 93`, plus the Clay Millennium continuum limit (`a -> 0`), remain explicitly OPEN.
- **Voice & Provenance:** Solo human author M. Drake Stapleton (`I`/`my`/`me`, `PLURAL_HITS=0`); AI tooling disclosed transparently in provenance section.
