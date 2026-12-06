# Audit Receipt — Milestone 3 Makeenko–Migdal + OSRP Mathlib 4-File Suite (`yang_mills_su3_mm_osrp_m3_mathlib`)

- **Date:** 2026-12-06
- **Author:** M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
- **Compute Scope:** `CPU_ONLY` (Pure Seeded OM-2 + Lean 4 Mathlib & Zero-Mathlib Dual-Node Verification; Zero C, Zero Python, Zero Wolfram)
- **Upstream `yang` Commit:** `d19d4b531839b3508be60c9948d1ecf3cc6c7ad5` (4-way `HEAD == spark/main == origin/main == github/main`; `INTERPLANE_HTTP=200`, `GITHUB_HTTP=200`; Modules `#34–#37`; cumulative suite `37` modules, `106,526` lines, `693/693` `#print axioms`)

## 1. Lean 4 Formal Verification Gate (`0 sorry`, `0 native_decide`, Standard Core Axioms Only)
- **Mathlib Lean 4.32.0 Modules `#34–#37` (`proofs/yang_su3_mathlib/SU3MakeenkoMigdalM3{Certs,Core,Depth2,Mathlib}.lean`, `14,545` lines total):**
  - `#34` `SU3MakeenkoMigdalM3Certs.lean` (`1,673` L, `32/32` `#print axioms`): SHA-256 `23435d7dbec5a304ec68b7366e2d3cffa94c1e8b9164631fd8e4f2dfce6839d5`
  - `#35` `SU3MakeenkoMigdalM3Core.lean` (`5,439` L, `6` headline theorems audited in `#print axioms`): SHA-256 `687fd8e8d18b0fd84208312645b10184747037488f1c860ffa54177be6c06b8c`
  - `#36` `SU3MakeenkoMigdalM3Depth2.lean` (`4,944` L, `3` headline theorems audited in `#print axioms`): SHA-256 `f5da24809d0a5ba1bcac3255c81187d7075012b2d216290e51a996b71dac1401`
  - `#37` `SU3MakeenkoMigdalM3Mathlib.lean` (`2,489` L, `21/21` `#print axioms` = `14` positive + `7` `neg_ctrl_01..07`): SHA-256 `453b93d7f8450f4787e9e878d1355abeceb21e09dbb58b01b2f03fa434d53c8b`
  - Spark `lake build SU3MakeenkoMigdalM3Certs SU3MakeenkoMigdalM3Core SU3MakeenkoMigdalM3Depth2 SU3MakeenkoMigdalM3Mathlib`: `Build completed successfully (8688 jobs). LAKE_BUILD_RC=0` (`277s`, `7.995 GiB` peak RSS, `0` swaps), `0` errors, `0` warnings, `0 sorry`, `0 native_decide` (local 8 GB MacBook Mathlib rebuild `NOT_RUN` per `1.5 GiB` MacBook RAM safety guard)
  - `#print axioms` (`53/53` = `32` `Certs` + `14` `Core/Depth2/Mathlib` + `7` `neg_ctrl_01..07`): strictly `axioms: [propext, Classical.choice, Quot.sound]`
- **Zero-Mathlib Dual-Node Companion (`proofs/SU3MakeenkoMigdalM3Companion.lean`):**
  - SHA-256: `be875d21be4950f86a99fbea2b25033992a1876975c5407d2502b25487d96c92` (`163` lines)
  - Verified byte-identically on BOTH MacBook Lean `4.32.2` (`nice -n 15 lean -j 1`) AND Spark Lean `4.36.0` (`1.78s`, `396 MiB` peak RSS `<= 1.5 GiB`; axiom output SHA-256 `3632a3ab3c45759c20e94ca27df6cb21c64b9f142193bebf3ed459830ce6bdc8`)
  - `#print axioms` (`16/16` = `9` positive + `7` `neg_ctrl_01..07`, ALL `16/16` strictly `[]` zero axioms, ZERO `Classical.choice`, `0 sorry`, `0 native_decide`)
- **Combined Formal Counts:** `69` `#print axioms` declarations (`55` positive + `14` negative controls).
- broken_model_controls: 14 (`neg_ctrl_01_site_rp_and_b3_star_gram_fail_rext_psd`, `neg_ctrl_02_k0_exceeds_68_100_on_su3`, `neg_ctrl_03_e0_attains_8_9_on_su3`, `neg_ctrl_04_r2_exceeds_16_100_on_su3`, `neg_ctrl_05_adj_casimir_grad_exceeds_12_on_su3`, `neg_ctrl_06_quartic_identity_fails_without_traceless`, `neg_ctrl_07_single_plaquette_contraction_does_not_imply_full_gap` in Mathlib + `neg_ctrl_01..07` in companion, all refuted in Lean 4 kernel).

## 2. Pure-OM-2 Static Scan & 3-Node Bit-Exact 672-Byte `OMSC01` Capsule Parity
- `omega-inspector scan --strict src/omsci_yang_mills_su3_mm_osrp_m3_mathlib.om`: `rc=0 CLEAN` (`max_regs=10`, `reg_warn=0`, `spill_regs=0`), SHA-256 `dfc80be8e3c779929ce27b037c7080aaf6df4975032759256269e4a2ac7e7a3d`
- `omega-inspector scan --strict src/omsci_yang_mills_su3_mm_osrp_m3_mathlib_publish.om`: `rc=0 CLEAN` (`max_regs=9`, `reg_warn=0`, `spill_regs=0`), SHA-256 `7df4dd9904b7708dc0f822f7937a64085cd2982b68fa28e20c9a41bcc07ec428`
- **3-Node Bit-Exact `.omp` Capsule (`MacBook a64macos == DGX Spark aarch64 == Raspberry Pi 5 hub aarch64`):**
  - `paper/yang_mills_su3_mm_osrp_m3_mathlib.omp` (`672` bytes): SHA-256 `7c4a4034d40573255f0e1acec8f9494b47905b8c728ac315857c232b9181c3e4`
  - `omh08_x0`: `0x5f38f798c75163c6`
  - `root_digest`: `0xef0181dde9064e11`
  - Witness stdout SHA-256 (3-node identical): `cc4a108ea19f02b4dc797298c9e614153a54a01d517f14595c5780af11b9802a`
  - `omega-inspector verify-capsule`: `rc=0 PASS`; `6/6` internal tamper guards (`rc=61..66`); external 1-bit publisher tamper (`seek=130`) `rc=61`, `0` bytes emitted.
- **2-Node Bit-Exact Fail-Closed Publisher (`MacBook == Spark`) & PDF Gate:**
  - `paper/yang_mills_su3_mm_osrp_m3_mathlib.tex`: SHA-256 `30ec531c534ebf0fcb626e574ba03f7f543bd366d7b08e949931415aea1165ba`
  - `paper/yang_mills_su3_mm_osrp_m3_mathlib.zenodo.json`: SHA-256 `34547d45ac807d2e2f8e8949f638a7ab2db8548c95452258cef57e56e1317021` (`JSON_VALID=PASS`)
  - `paper/yang_mills_su3_mm_osrp_m3_mathlib.cff`: SHA-256 `c1bc483c076035487dc856a6de44f030e76919f355ac434c0a060d1b41d24c15`
  - `paper/yang_mills_su3_mm_osrp_m3_mathlib.pdf` (`94,920` bytes): SHA-256 `34a40724754a88a9de3a188d20f573c07c341a115197db503eda1f5a3b1470de`, `tectonic rc=0`, `OVERFULL_HBOX=0`, `PLURAL_HITS=0`.

## 3. Cross-Cited Preprints (Canonical Live Zenodo URLs)
- Paper #404 (Makeenko–Migdal + OSRP Modules `#25–#26`): https://zenodo.org/records/24885130
- Paper #398 (Zero-Diagonal-RP & `L = inf` SOS/SDP Certificates): https://zenodo.org/records/24884642
- Paper #384 (Casimir-IBP Frobenius-`W_1` Spectral Gap `<= 0.385`): https://zenodo.org/records/24873288
- *(Honest network note: `zenodo.org` had an ongoing upstream outage during packaging; all 3 DOIs were previously HTTP `200` verified upon publication and will be re-verified HTTP `200` by `@pub-v2` prior to Zenodo minting.)*

## 4. Honest Mathematical Scope & Open Boundaries
- **Verified Scope:** Fixed lattice spacing `a > 0`, 4D `SU(3)` Wilson lattice gauge theory (`PublicWilson.wilsonLaw su3GaugeGroup (evenSide M) beta`) across every even periodic 4D torus `(2M)^4`: (1) explicit audit showing `6 x 6` `B_3`-star Gram and `12 x 12` Site-RP do NOT imply `R_ext >= 0` (`neg_ctrl_01`); (2) unconditional Zero-Diagonal-RP periodic-torus `(2M)^4` (`M >= 2`) canyon brackets across `beta in {1.50..6.00}`, tightening `P_3(6.0) < 0.892175` (`E[1 - P_3] >= 0.107825`, beating Paper `#398`'s `0.892965` without Diagonal-RP); (3) universal Depth-2 & Depth-(2,1) `|R_{0,0}|` bounds, `380`-pair off-diagonal double-SD cleanliness, and unconditional `(2M)^4` (`M >= 4`) strict `t = 1` & `t = 2` single-plaquette connected-correlator contraction across `beta in {0.50..1.10}` (`r_1(1.10) < 0.692`, `r_2(1.10) < 0.639`) plus `t = 2` contraction at `beta = 1.15` (`r_2 < 0.968 < 1`); and (4) conditional Paper `#398` `SysM3InfVol` lift under explicit `hRext_psd` certifying strict `t = 1, 2` contraction to `beta = 1.18` (`r_1 < 0.972`, `r_2 < 0.917`).
- **Open Boundaries (NOT Proved):** Single-plaquette `t = 1, 2` contraction does NOT imply a full-Hilbert-space spectral mass gap (`neg_ctrl_07`; unconditional Mathlib full-Hilbert spectral gap ceiling remains `beta <= 0.451`); `SysM3InfVol` to `beta = 1.18` is strictly conditional on `hRext_psd`; and the remaining crossover canyon and Clay Millennium continuum limit (`a -> 0`) remain explicitly OPEN.
- **Voice & Provenance:** Solo human author M. Drake Stapleton (`I`/`my`/`me`, `PLURAL_HITS=0`); AI tooling disclosed transparently in provenance section.
