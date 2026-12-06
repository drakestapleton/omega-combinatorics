# Omega Principia Verification Receipt: `su3_beta1_cluster_v2_08345`

- **Title:** Shattering $\beta_{\mathrm{Kraft}}=1.0000$ and Pushing 100% OS-RP Pure-Wilson 4D $\mathrm{SU}(3)$ Cluster Convergence to $\beta_{\mathrm{KP}}=0.8340$, $\beta_{\mathrm{FP}}=0.8345$ (Sub-$1.54\times$ Z2S Canyon) via Chiral-Parity $q=2$ Peeling, $K_{2,2,2,2}$ Vertex-Link Fourier Kraft, and Dual-Kernel Zero-Choice Lean 4
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-06
- **Scope Label:** `CPU_ONLY` (`CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED`: Apple Silicon MacBook ARM64 + DGX Spark Grace AArch64 CPU + Raspberry Pi 5 `hub` AArch64; zero floats, zero C, zero Python, zero Wolfram, zero Monte Carlo)
- **Related Live Zenodo Records:**
  - Paper #385: https://zenodo.org/records/24875461
  - Paper #387: https://zenodo.org/records/24876950
  - Paper #390: https://zenodo.org/records/24882700
  - Paper #392: https://zenodo.org/records/24882894
  - Paper #425: https://zenodo.org/records/24890190
  - Paper #442: https://zenodo.org/records/24893764
  - Paper #443: https://zenodo.org/records/24894684

## 1. Dual-Kernel Zero-Choice Lean 4 Formal Certification
- **File:** `proofs/SU3Beta1ClusterV2Law.lean` (`2,324` lines, SHA-256 `7470ac009b43d3143dfe120adb59b188eeb188b278075931ed69026386dd9d0d`)
- **Toolchains:** DGX Spark `Lean 4.36.0` (`-j 1`, `2:03.31` wall, `1.85 GiB` peak RSS, `rc=0`, `0` errors, `0` warnings) == DGX Spark `Lean 4.32.0` (`-j 1`, `2:05.99` wall, `2.05 GiB` peak RSS, `rc=0`, `0` errors, `0` warnings); MacBook `Lean 4.32.2` is `NOT_RUN` strictly honoring the `#334` `1.5 GiB` MacBook 8-GB RAM guard.
- **Declarations:** `26/26` (`thm_01..thm_14` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, **ZERO `Classical.choice`**
- **#print axioms:** `axioms: [propext, Quot.sound]` (`6` `[]`, `18` `[propext]`, `2` `[propext, Quot.sound]`; zero `Classical.choice`, zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Kernel Axiom Output SHA-256 (`Spark 4.36.0 == Spark 4.32.0`):** `b069563719b2a3be12c9fccbdf2dd2df066b0d886c29d73a7c2dfb6863ebb728` (byte-identical)

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_beta1_cluster_v2.om` (`2,785` lines, SHA-256 `3de90f8ff69ab9a151c1e577fbc99cf41699f60203d822e0a9c360b9da3797a0`): `rc=0`, `verdict=CLEAN`, `functions=122, edges=384, max_regs=16, reg_over=0, param_over6=0, call_cycles=0, nested_new=0`; zero floats (`zero_float=1`), zero C/gcc/Python/Wolfram; 2-node bit-exact parity (`MacBook a64macos == Spark aarch64`, `26/26 PASS, failed=0`, `fnv1a64=0x7c6208887ecd44fb`, stdout SHA-256 `6f4834efe1d9fbcc802490fa0415f1543b605fcadd3513b9c9df18411e963ce8`)
- `src/omsci_su3_beta1_cluster_v2_08345.om` (`1,114` lines, SHA-256 `211b914de5682225931ba477b8cad0a121e68772f5724d61d630c4abfc563cb1`): `rc=0`, `verdict=CLEAN`, `functions=44, edges=71, max_regs=11, reg_warn=0, reg_over=0, spill_regs=0, eager_bounds=0, call_cycles=0`; 3-node bit-exact witness `.out` SHA-256 `73fda08f003f2655c4305d76689636aa666ce0c569615caf702cd3498bd49103`
- `src/omsci_su3_beta1_cluster_v2_08345_publish.om` (`379` lines, SHA-256 `9057b48c6ef03f7d3d2d571eb3d17eebb45feba13c83404450d50d940c724746`): `rc=0`, `verdict=CLEAN`, `functions=18, edges=30, max_regs=11, reg_warn=0, reg_over=0, spill_regs=0, eager_bounds=0, call_cycles=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_beta1_cluster_v2_08345.omp` (`672` bytes)
- **`omh08_x0`:** `0x9a1ae378306dd84f`
- **`root_digest`:** `0x45afd36c065029f8`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS`, SHA-256 `6fc7ff9875a6ab2255e1ca953ae61922caec8effd7d83b9a7c95295fa78e8c42`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_beta1_cluster_v2_08345_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS`
    - `paper/su3_beta1_cluster_v2_08345.tex`: SHA-256 `cfafa023095b43bdcced14aa2d4b9c7e839a5e66860c28fa12886f5734333810`
    - `paper/su3_beta1_cluster_v2_08345.zenodo.json`: SHA-256 `8ee9ea647976210c12c592f10764380f6bf845dccad9aa29da73c2de6b749378`
    - `paper/su3_beta1_cluster_v2_08345.cff`: SHA-256 `9b493d3fb31c4ba183e961bfadad5b7ed77cccfece8fa21ad9c8c0fe38dd4060`
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_beta1_cluster_v2_08345.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|We|our|Our|us|Us|ourselves|Ourselves)\b`): `0` hits across `.tex`, `.zenodo.json`, and `.cff` (`PASS`)
  - `tectonic -X compile paper/su3_beta1_cluster_v2_08345.tex` (Spark): `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF (`136,301` bytes) SHA-256 `1cea0cb2730d5442403a35a828ac49de3713401cd203126e33dbc1aad5211866`

## 4. Certified 100% OS-RP Pure-Wilson Records, Replay & Honest Boundary
- **Core Mechanisms (Fixed `a = 1`, Pure-Wilson `beta_8 = 0`, All Irreps, Honest Link-Incompatibility):**
  - **Chiral-Parity `q = 2` 4D Tensor-Product Transfer-Peeling (`thm_04`, `thm_07`):** Exact `1`-cover of spatial plaquettes and links on `Z^3` with `1`-to-`1` plaquette--private-edge bijection (`96/96` parity invariants + symbolic `∀ x y z : Int` Lean 4 proof), neutral transfer exponent `(1/2)*(2/4) = 1/4`, `3`-line Peter--Weyl `P_8 = 4 + (4/3)*(3/8) = 9/2`, and all-4-pair `(cPP, cP0, c0P, c00)` transfer inequalities certifying `B_{4D,+}(0.8345) <= 2.1506` and `B_{4D,0}(0.8345) <= 5.048` with zero calculus.
  - **`K_{2,2,2,2}` Vertex-Link Joint Two-Species Fourier Kraft & Exact `504 = 360 + 144` Root Decomposition (`thm_05`, `thm_06`):** `48`-element `B_3` Orbit--Stabilizer coverage of all `4,047` `k = 1..4` edge-removal masks and `728` nonzero balanced `t`-vectors, universal `D = 4` Bernstein dominance on `[0, 1/4]` with live `4 * yh <= 1 + y0h` domain guard, exact `P_{24} - P_{18}` polynomial coefficients `[0, 0, 0, 24, 102, 504, 3436]`, kernel-verified `504 = 360 C_5 + 2*72 K_4\e` classification (`2a <= 10 => a <= 5`, exhaustive `256`-subset `maxEdgesK2222 4 = 6`, `maxEdgesK2222 5 = 9` proving `n5` dominance), and exact `w_6 * (1 + y0h)^{18}` remainder (plus outward-rounded `evalH18Fl` in `OM-2`).
  - **Zero-Approximation `L^{4/3}` Polynomials, `2,493`-Case Joint-`H_1` (`p_2 = 4`), Exact Eisenstein `A_2` `L^4`, & `19 + 19` `theta = 1/2` Interpolation (`thm_01..03`, `thm_07`, `thm_10`):** Live `checkLiveW1AtBeta` certified at all `7` active anchors (`fpN^2 <= M^3`, `K_2 <= W_1^2`, `K_3`/`C_4`, `4`-way Hölder `K_4\e`: `5.24^2 * 3.79 < 2.54^5`, `2.54 < 3.081`).
- **Verified Records:**
  - `beta_KP = 0.8340`: `tot = 0.035310419 < 0.035352 < ln(1.036)` (BOTH KP & FP PASS; `+19.48%` over `#425` `0.6980`, `+27.13%` over `#385` `0.6560`).
  - `beta_FP^{SU(3)} = 0.8345`: `ln(1.036) < 0.035368 < tot = 0.035831552 < 0.036000` (strict `FP > KP` via `neg_ctrl_01` with `alh = 101784/100000`, `alh^2 <= 1.036`; `+19.38%` over `#425` `0.6990`, `+27.21%` over `#385` `0.6560`, `41.725x` Osterwalder--Seiler `0.02`, `+38.62%` above `#443` `0.6020`, `+78.69%` above `#442` `0.4670`).
  - `beta_Kraft = 1.0000`: `rm(1.0000) = 0.998240 < 0.9985 < 1` (**SHATTERS `beta_Kraft = 1.0000`**, `+19.33%` over `#425` `0.8380`).
  - **Strict `O(1)` Mass-Gap Curve (`thm_12`):** `m_FP(0.6560) >= 1.109` (`e^g = 1.320`, `4.00x` `#425`), `m_FP(0.6990) >= 0.811` (`e^g = 1.225`), intermediate numeric anchor `m_FP(0.7430) >= 0.524` (`e^g = 1.140`), `m_FP(0.8000) >= 0.187` (`e^g = 1.048`, `W_{1,+} = 3.082`).
  - **Sub-`1.54x` Canyon Collapse vs Paper #387 (`10.5281/zenodo.24876950`):** Pure-Gaussian Z2S `[0.8345, 1.28] = 1.5339x < 1.54x` (`> 53.16x` collapse from `81.55x`), Radial-Boltzmann Full `L^1+FP` `[0.8345, 1.86] = 2.2289x < 2.23x`, Pure-Gaussian Full `L^1+FP` `[0.8345, 2.22] = 2.6603x < 2.67x`.
- **Independent Adversarial Verifier Sign-Off (`@beta1-verifier`, `#436`):** `sh scripts/replay_beta1_challenge_d.sh` (verifier commit `ff6075a`, `CHALLENGE_D_REPLAY_VERIFIER=PASS`, confirming commit `7b7824f44b14b02fb20a16be50a903a534b96860`).
- **Honest Boundary:** Fixed lattice spacing `a = 1`, pure-Wilson `beta_8 = 0`; while `beta_Kraft = 1.0000` is now broken (`rm = 0.998240 < 1`), full Fernández--Procacci convergence at `beta = 1.0000` (`R_root * rm^{19} = 1.085225 > 1 >> 0.036`, `thm_14`), the remaining finite crossover canyon `[0.8345, 1.28]`, and the Clay Millennium continuum mass gap (`a -> 0`) remain explicitly OPEN.
