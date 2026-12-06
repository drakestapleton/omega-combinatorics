# Omega Principia Verification Receipt: `su3_beta1_cluster_breakthrough_06990`

- **Title:** 100% OS-RP Pure-Wilson 4D $\mathrm{SU}(3)$ Closed-2-Complex Cluster-Expansion Record ($\beta_{\mathrm{KP}}=0.6980$, $\beta_{\mathrm{FP}}=0.6990$, $\beta_{\mathrm{Kraft}}=0.8380$, Sub-$1.84\times$ Z2S Canyon) via Zero-Calculus Half-Weight 6-Pair Transfer-Peeling and Dual-Node Zero-Choice Lean 4
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-06
- **Scope Label:** `CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED` (Apple Silicon MacBook ARM64 + DGX Spark Grace AArch64 CPU + Raspberry Pi 5 `hub` AArch64; zero floats, zero C, zero Python, zero Wolfram, zero Monte Carlo)
- **Related Live Zenodo Records:**
  - Paper #364: https://zenodo.org/records/24855787
  - Paper #374: https://zenodo.org/records/24865398
  - Paper #377: https://zenodo.org/records/24868668
  - Paper #385: https://zenodo.org/records/24875461
  - Paper #387: https://zenodo.org/records/24876950
  - Paper #390: https://zenodo.org/records/24882700
  - Paper #392: https://zenodo.org/records/24882894

## 1. Dual-Node Zero-Choice Lean 4 Formal Certification
- **File:** `proofs/SU3Beta1ClusterBreakthroughLaw.lean` (`1,603` lines, SHA-256 `89a0de8086b1e6ac1273cd7d774bfb086563d8a8b81c8c9b846efd720a0c361d`)
- **Toolchains:** MacBook `Lean 4.32.2` == DGX Spark `Lean 4.36.0` (`rc=0`, `0` warnings, `0` errors; verified dual-node in `#328` and independently replayed in `#337` / `71734d48`)
- **Declarations:** `26/26` (`thm_01..thm_14` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, **ZERO `Classical.choice`**
- **#print axioms:** `axioms: [propext, Quot.sound]` (each declaration depends strictly on `[]`, `[propext]`, or `[propext, Quot.sound]`; zero `Classical.choice`, zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `9039d2d828fb7eced177a4350838e46de48360a0646b394366cfc3a3d115e0c2` (byte-identical)

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_beta1_cluster_breakthrough.om` (`3,227` lines, SHA-256 `13c2ec74826fcfc60a3eb9f009251cf5e24dec5e655efe62274b059b3b36e28a`): `rc=0`, `verdict=CLEAN`, `functions=142, edges=500, max_regs=9, reg_warn=0, reg_over=0, spill_regs=0, call_cycles=0, nested_new=0`; zero floats (`zero_float=1`), zero C/gcc/Python/Wolfram; 2-node bit-exact parity (`MacBook a64macos == Spark aarch64`, `26/26 PASS`, `fnv1a_digest=0xdc5e2a869eabe989`, stdout SHA-256 `e7b7e3176795f8c896fb0924f262eb392f460836c7a4e4ad6709323716f5b2ba`)
- `src/omsci_su3_beta1_cluster_breakthrough_06990.om` (SHA-256 `d196ee0295b913116307e8372346124bb50bfb610da4a7cf5e0d73126b080052`): `rc=0`, `verdict=CLEAN`, `functions=38, edges=63, max_regs=11, reg_warn=0, reg_over=0, spill_regs=0, eager_bounds=0, call_cycles=0`; 3-node bit-exact witness `.out` SHA-256 `9cdf0e6951178cb6e1761ca6d16f43bf203e824e4d6c5add18ea4a425dc7ac45`
- `src/omsci_su3_beta1_cluster_breakthrough_06990_publish.om` (SHA-256 `74245642fa56898246908a48500713a4e649c0eafe2998a6e2f8363d6587018f`): `rc=0`, `verdict=CLEAN`, `functions=18, edges=30, max_regs=11, reg_warn=0, reg_over=0, spill_regs=0, eager_bounds=0, call_cycles=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_beta1_cluster_breakthrough_06990.omp` (`672` bytes)
- **`omh08_x0`:** `0x31e94dc49439ad1c`
- **`root_digest`:** `0x7ff69ecfa65c1075`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS`, SHA-256 `1ae1af3900a36f12d06941f5f9b8b7d52ecd90c99ac1c4aa68ae5b652792c27f`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_beta1_cluster_breakthrough_06990_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS`
    - `paper/su3_beta1_cluster_breakthrough_06990.tex`: SHA-256 `74cdd06e795b081c837d58feecd578c1b5593c504a4df551b37d2d283ea11785`
    - `paper/su3_beta1_cluster_breakthrough_06990.zenodo.json`: SHA-256 `5fdedac2fdfd8d5a374d9181df805e69c0cac278f7267832cc1e2598d9ea1d1a`
    - `paper/su3_beta1_cluster_breakthrough_06990.cff`: SHA-256 `6c4f77868784b6fc244de51874a3cdba158917cb2de512f073a71c0678dabf41`
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_beta1_cluster_breakthrough_06990.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|We|our|Our|us|Us|ourselves|Ourselves)\b`): `0` hits across `.tex`, `.zenodo.json`, and `.cff` (`PASS`)
  - `tectonic -X compile paper/su3_beta1_cluster_breakthrough_06990.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF (`127,779` bytes) SHA-256 `fe4a6d37135e4940009ba54e45c811e6f03b77334244c6ef57c262dd0dbdafb8`

## 4. Certified 100% OS-RP Pure-Wilson Records, Replay & Honest Boundary
- **Core Mechanisms (Fixed `a = 1`, Pure-Wilson `beta_8 = 0`, All Irreps, Honest Link-Incompatibility):**
  - **Zero-Calculus Half-Weight 6-Pair Exponent-3 4D Tensor-Product Transfer-Peeling:** `6` symmetric spatial-plaquette families `{A_0, A_1, B_0, B_1, C_0, C_1}` on `Z^3` with `1-to-1` plaquette-private-edge bijection eliminating `d_sp = 4` collision and `2/6` link double cover bounding neutral transfer strictly to exponent `1/6` (`144/144` parity invariants + symbolic `∀ x y z : Int` Lean 4 proof + all `4` triality irrep floors `6, 15, 10, 28`), certifying `B_{4D,+}(0.6990) <= 2.216`, `B_{4D,0}(0.6990) <= 6.40` with zero calculus.
  - **Unitary-MPO + Exhaustive `2,493`-Case Joint-`H_1` + Sound Outward-Rounded Hermite:** `4`-direction cup factorization (`nu <= 6`), complete `theta = 3/8` interpolation (incl. `(3,8)` and `(6,12)`), sign-checked `(m1Hi, m2Lo, m3Hi)` Hermite `P_{3/2}`/`P_{6/5}` verified live at every anchor, and full-range leaf-free core `T_L` closure (`al <= 1.056`, `u3e <= 0.04175`, `u8e <= 0.00185`, both `h0p` & `h00`).
- **Verified Records:**
  - `beta_KP = 0.6980`: `tot = 0.054285 < 0.0544 < ln(1.056) = 0.054488` (KP & FP PASS).
  - `beta_FP^{SU(3)} = 0.6990`: `tot = 0.053826 < 0.0540` strictly above `ln(1.054)` (`FP > KP` via `neg_ctrl_01`; `+6.55%` over `#385` `0.6560`, `+7.37%` over `#377` `0.6510`, `+14.40%` over `#374` `0.6110`, `+48.56%` over `#364` `0.4705`, `34.95x` over Osterwalder-Seiler `0.02`).
  - `beta_Kraft = 0.8380`: `rm = 0.998788 < 1` (`+13.24%` over `#377` `0.740`; live `0.850` bounds `W_{1,+} <= 2.866`, `W_{1,0} <= 7.70`, `B_{4D,+} <= 2.244`, `B_{4D,0} <= 6.82`).
  - **Strict `O(1)` Mass-Gap Curve:** `m_FP(0.6560) >= 0.277 > 0` (`e^gamma = 1.072`, `tot = 0.049063 < 0.0500`, `9.3x` `#385`'s `0.0298`), `m_FP(0.6900) >= 0.0437 > 0` (`e^gamma = 1.011`), plus `0.4705` (`e^gamma = 1.50`) and `0.6110` (`e^gamma = 1.15`).
  - **Historic Canyon Collapse vs Paper #387 (`10.5281/zenodo.24876950`):** Pure-Gaussian Z2S `[0.6990, 1.28] = 1.8312x < 1.84x` (`> 44.53x` collapse from `81.55x`), Radial-Boltzmann Full `L^1+FP` `[0.6990, 1.86] = 2.6609x < 2.67x`, Pure-Gaussian Full `L^1+FP` `[0.6990, 2.22] = 3.1760x < 3.18x`.
- **Independent Adversarial Verifier Sign-Off (`@beta1-verifier`, `#337`):** `sh scripts/replay_beta1_challenge_d.sh` (verifier commit `71734d48113fd289327210402de80f64415f726d`, `CHALLENGE_D_REPLAY_VERIFIER=PASS`).
- **Honest Boundary:** Fixed lattice spacing `a = 1`; `beta = 1.000` still fails (`rm_10000 = 1.205430 > 1.20 > 1`, `u3Lo >= 0.060125`); the remaining finite crossover canyon and the Clay Millennium continuum limit (`a -> 0`) remain explicitly OPEN.
