# Omega Inspector & Dual-Node Verification Receipt — `su3_polyakov_debye_free_energy` (Wave 19)

- **Paper:** 4D $\mathrm{SU}(3)$ Heavy-Quark Thermal Free Energy Across $T_c$: Direct Confined-Attractive to $115.4\sigma$ Deconfined-Repulsive Color-Octet Sign Flip, Monotonic March to Exact $-1/8$ Casimir Splitting, and $33.0\sigma$ Non-Perturbative Debye Screening Mass $m_D(T)/T$ in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU, MacBook Apple Silicon AArch64 CPU, Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3PolyakovDebyeFreeEnergyLaw.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`17/22` zero-axiom `[]`, `5/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `405 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `ef077e3f201862a8751601d41ac0a292c7d89cefe19ff0f793a38322b72e0aa2`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_polyakov_debye_free_energy.om`: `rc=0 VERDICT=CLEAN` (`max_regs=14, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` self-test PASS, weak-coupling `F_8/F_1 = -0.124981` vs exact `-0.125`)
- `src/su3_polyakov_debye_fit.om`: `rc=0 VERDICT=CLEAN` (`max_regs=10, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `f09240bbcc95f49e1fba4d1b1b6b0c7ccebc30d33f4c2f7b532b8899ac93e17f`)
- `src/omsci_su3_polyakov_debye_free_energy.om`: `rc=0 VERDICT=CLEAN` (`max_regs=11, reg_warn=0, spill_regs=0`)
- `src/omsci_su3_polyakov_debye_free_energy_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_polyakov_debye_free_energy.omp` (`672` bytes)
  - `omh08_x0`: `0xe57d9e90f43870a3`
  - `root_digest`: `0x563a64b381205e2a`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `3d2ae050f8f098a728f894a15dc589ff9a87a4a9186ffb834e17d5856232489c`
- **`omega-inspector verify-capsule --json`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_polyakov_debye_free_energy.tex`: `b0b7fe368a440e118418973fe12036ecf6312b8235e64f52d7a2ed9a98de19ed`
  - `paper/su3_polyakov_debye_free_energy.zenodo.json`: `7d3eef348549e2cb9fe433d4ea45483fe904d04573c8da9b7d2d8a61e7780ee2` (`jq empty` PASS)
  - `paper/su3_polyakov_debye_free_energy.cff`: `7937b16e55f6d785cb4820d06faa8449f7fd6cbeeccdcd5b95769ba4eb71516e`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `118,536` bytes

## 5. Headline Live DGX Spark Grace Physics Summary (`6` Ensembles, `1,800` 3D-Coulomb-Gauge Configs)
- **Exact `3 x 3bar = 1 + 8` Closure & Strict Sandwich:** `id_err = 0.000000000` and strict `dF_1/T < dF_avg/T < dF_8/T` across all `6/6` ensembles (`4x12^3`, $\beta \in \{5.55, 5.65, 5.75, 5.85, 6.00, 6.20\}$, $T/T_c \in [0.70, 2.56]$).
- **Direct Color-Octet Sign Flip Across $T_c$ (Confined Attractive $\to$ `115.4σ` Deconfined Repulsive):** Below $T_c$, $dF_8/T(r=1) = -2.361(96)$ (`24.7σ` attractive at `5.55`) and $-1.114(88)$ (`12.7σ` attractive at `5.65`); immediately above $T_c$, $dF_8/T(r) > 0$ strictly across $r = 1\ldots 5$, reaching $+0.1022(35)$ (`29.4σ`, `5.75`), $+0.1096(11)$ (`96.1σ`, `5.85`), $+0.1072(16)$ (`67.4σ`, `6.00`), and $+0.1007(9)$ (**`115.4σ`**, `6.20`).
- **Monotonic March Toward Exact `-1/8` Casimir Ratio:** $F_8/F_1(r=1) = +0.380 \to +0.229 \to -0.0665 \to -0.0855 \to -0.0965 \to \mathbf{-0.1046(8)}$ (`83.7%` of `-0.125`, reaching `-0.1134(257) = 90.7%` at `r=5`).
- **$23.1\times$ Polyakov Jump, $3.53\times$ Self-Energy Melt & $33.0\sigma$ Debye Mass:** $|L|$ jumps `23.1x` (`0.01254 -> 0.28954`), $F_\infty/T$ melts monotonically `8.757 -> 2.479`, $\sigma_T(r=1)$ collapses `24.2x` (`0.4387 -> 0.0181`), and $m_D^{(1)}/T(r=2\to 3) = \mathbf{2.115(64)}$ (**`33.0σ`** at `5.85`) softening to `1.854(65)` at `6.20` ($r=3\to 4$: `2.36–2.65`, matching Wave 12 $m_E/T = 2.600$).
- **Honest Scope:** Bare Wilson $N_t = 4$ finite-cutoff statistical MC; $F_1, F_8$ use 3D Coulomb gauge ($F_{\mathrm{avg}}$ is strictly gauge-invariant); centerless $G_2$ breaks fundamental strings below $T_c$; Clay Millennium continuum mass gap ($a \to 0$) remains OPEN.

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3PolyakovDebyeFreeEnergyLaw.lean` | `44a069eb4fac69d42c22b6ab6314ac09e58c71e48000ab9810f69390f9994285` |
| `src/su3_polyakov_debye_free_energy.om` | `57357260e9abc012f07fa950f8d42f517a46da3f0501e8dd83688d6f749713b8` |
| `src/su3_polyakov_debye_fit.om` | `17d0b18544bc17bfa295439e24d014ff4296d771fa54f7eb27c021c30b43825a` |
| `src/omsci_su3_polyakov_debye_free_energy.om` | `2309ee4f44fe0fd70693924ebfd75703130f96d23c133c7ef7a1e8be19f55a98` |
| `src/omsci_su3_polyakov_debye_free_energy_publish.om` | `c2bc6833f4dde6755527ac957b8be3a547c783d65f907cbe4847ec8a66b8833b` |
| `paper/su3_polyakov_debye_free_energy.omp` | `3d2ae050f8f098a728f894a15dc589ff9a87a4a9186ffb834e17d5856232489c` |
| `paper/su3_polyakov_debye_free_energy.tex` | `b0b7fe368a440e118418973fe12036ecf6312b8235e64f52d7a2ed9a98de19ed` |
| `paper/su3_polyakov_debye_free_energy.zenodo.json` | `7d3eef348549e2cb9fe433d4ea45483fe904d04573c8da9b7d2d8a61e7780ee2` |
| `paper/su3_polyakov_debye_free_energy.cff` | `7937b16e55f6d785cb4820d06faa8449f7fd6cbeeccdcd5b95769ba4eb71516e` |
| `paper/su3_polyakov_debye_free_energy.pdf` | `cd16894a08f09f24203776c7c5302ca996f09bd3fb9063ab4eac221cc1697fe7` |
