# Omega Inspector & Dual-Node Verification Receipt — `su3_middle_canyon_unified_synthesis` (Wave 11 Capstone)

- **Paper:** The 4D $\mathrm{SU}(3)$ Yang--Mills Middle Canyon ($\beta \in [0.70, 6.20]$): A 19-Probe Pure Seeded Omega Unified Synthesis of Center-Vortex Percolation, Analytic Continuation, Spectral Mass Gap, Confinement Mechanisms, Finite-Temperature Deconfinement, and Honest Continuum Boundaries
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU, MacBook Apple Silicon AArch64 CPU, Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3MiddleCanyonUnifiedSynthesisLaw.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`18/22` zero-axiom `[]`, `4/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `430 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `002adf0d45c42a1258263a4dd1f5faf3ade4afd81dcd758fd6bd31806eeb7e64`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_middle_canyon_unified_fit.om`: `rc=0 VERDICT=CLEAN` (`max_regs=6, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `7dbb2d25fc7aa8a99521e379223b24f0a0119590ad08ce5a13b1dfb076b7e9a5`)
- `src/omsci_su3_middle_canyon_unified_synthesis.om`: `rc=0 VERDICT=CLEAN` (`max_regs=11, reg_warn=0, spill_regs=0`)
- `src/omsci_su3_middle_canyon_unified_synthesis_publish.om`: `rc=0 VERDICT=CLEAN` (`max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_middle_canyon_unified_synthesis.omp` (`672` bytes)
  - `omh08_x0`: `0x575f26b6e28234ac`
  - `root_digest`: `0xdc7639631287dde1`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `6e23652ba35dae0a7093eaa2011ad9c7a9402961e344d0b162c2fe49db7caf82`
- **`omega-inspector verify-capsule --json`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author, 18-DOI URL & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_middle_canyon_unified_synthesis.tex`: `a07fc30df0263a8b56c0a10d625a50d0cd18dc2024c6daa87188855e3169e857`
  - `paper/su3_middle_canyon_unified_synthesis.zenodo.json`: `c2eb8d429c758c212aa0bb4588409c7e338adefeb9aa6038825dab6432ca6631` (`jq empty` PASS)
  - `paper/su3_middle_canyon_unified_synthesis.cff`: `4f751cd5803a675602bd3a4b48386a9a60e3cc0d735aeb6fb44384398ab4dc4c`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **Live Zenodo DOI URL Check (`receipt-lint-cli.js urls`):** `URL_CHECK PASS total=18 passed=18 failed=0` (`HTTP 200` on all 18 live Zenodo DOIs `#389..#430`)
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `131,096` bytes

## 5. Unified 19-Probe Middle-Canyon Synthesis Summary
- **Unifying Thesis:** Across `18` live Zenodo-minted pure-`OM-2` papers (`#389..#430`) plus Wave 20 (`su3_landau_ghost_taylor_coupling`), zero bulk real-axis phase transition occurs anywhere along the fundamental Wilson axis $\beta \in [0.70, 6.20]$: bulk Fisher zeros stay strictly detached from the real axis (in sharp contrast to first-order thermal Fisher-zero collapse at $T_c$ in `#423`), center-vortex percolation, Abelian-monopole dominance, Casimir scaling across 5 representations (`#416`), logarithmic Lüscher flux-tube widening (`#413`), $0^{++}$ glueball mass gap (`#418`), Wilson-flow topology & BPS instantons (`#407, #426`), Landau gluon positivity violation & ghost-Taylor running (`#422`, Wave 20), smooth $b=2$ MCRG step-scaling (`#415`), and the finite-temperature deconfinement trace anomaly & singlet/octet Debye transition (`#400, #429, #430`) all cross the crossover peak $\beta \approx 5.55$–$5.70$ smoothly.
- **Honest 4-Layer Scope:** Fixed-$a$ finite-volume lattice ensembles; centerless groups ($G_2, F_4, E_8$) have $|Z|=1$ (Point-6 honesty); and the Clay Millennium continuum mass gap ($a \to 0$) remains explicitly OPEN.

## 6. Artifact SHA-256 Manifest (`9` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3MiddleCanyonUnifiedSynthesisLaw.lean` | `f6653b6c43bedbf1a5640ab851979c0c25c0f10d64e560b9151f144799b8e392` |
| `src/su3_middle_canyon_unified_fit.om` | `4876a9482279d388f3a23f235f8045cf5fea73c754fab3c312f064c10bc40b90` |
| `src/omsci_su3_middle_canyon_unified_synthesis.om` | `18b23bdbb5e1524108e97bad25e7ae7aecf38c292e65810211d6c2a2a0613e6d` |
| `src/omsci_su3_middle_canyon_unified_synthesis_publish.om` | `383762b925cbc99769555d4a9c601641890907904691cedbd81cdf3501d194c5` |
| `paper/su3_middle_canyon_unified_synthesis.omp` | `6e23652ba35dae0a7093eaa2011ad9c7a9402961e344d0b162c2fe49db7caf82` |
| `paper/su3_middle_canyon_unified_synthesis.tex` | `a07fc30df0263a8b56c0a10d625a50d0cd18dc2024c6daa87188855e3169e857` |
| `paper/su3_middle_canyon_unified_synthesis.zenodo.json` | `c2eb8d429c758c212aa0bb4588409c7e338adefeb9aa6038825dab6432ca6631` |
| `paper/su3_middle_canyon_unified_synthesis.cff` | `4f751cd5803a675602bd3a4b48386a9a60e3cc0d735aeb6fb44384398ab4dc4c` |
| `paper/su3_middle_canyon_unified_synthesis.pdf` | `1492f2cfb76ff0dbca9f7f9e46955df22c75450140afb73d9c36903c9e62999e` |
