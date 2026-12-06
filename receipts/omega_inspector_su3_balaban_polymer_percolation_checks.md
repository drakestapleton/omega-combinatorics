# Omega Inspector & Dual-Node Verification Receipt — `su3_balaban_polymer_percolation` (Wave 26, Phase 3 Track 3)

- **Paper:** 4D $\mathrm{SU}(3)$ Balaban Large-Field Polymer Cluster Percolation, Exact $\mathbb{T}^4$ Homology Wrapping, Peierls Exponential Suppression Tail, and Coarse $0^{++}$ Glueball Mass Invariance on $16^4 \to 8^4$ Under Strict Unit-Hypercube HYP ($0.5\,a_c$) Blocking in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU `344 MiB` RSS/job, zero GPU touch; MacBook Apple Silicon AArch64 CPU; Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3BalabanPolymerPercolationLaw.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`19/22` zero-axiom `[]`, `3/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `405 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `86d0ca343e3265bf8232fa2dd2727928d1c09190f326e50856af7dd3a3e63759`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_balaban_polymer_percolation.om`: `rc=0 VERDICT=CLEAN` (`functions=184, max_regs=14, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` zero-error self-test PASS, SHA-256 `3e33ff4de8d6d83155e3175f8293cf3d0f1fa8fc12bad79b04d2b3bd94c5345b`; synthetic `8`-edge wrapping ring `wrap=1`, contractible `4`-edge plaquette `wrap=0`, exact `0.000000000` gauge invariance across polymer & glueball observables, strict `0.5 a_c` distance-2 locality `hyp=0.000000000` vs. `ape2_leak=0.007013069`)
- `src/su3_balaban_polymer_percolation_fit.om`: `rc=0 VERDICT=CLEAN` (`functions=11, max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `b9e011f9c1ecb41e5d6392d25c99157e0678d2962ab6d26afff404708133d1a0`)
- `src/omsci_su3_balaban_polymer_percolation.om`: `rc=0 VERDICT=CLEAN` (`functions=33, max_regs=11, reg_warn=0, spill_regs=0`; 3-node bit-exact witness stdout SHA-256 `b5396c8c815d9f1d57a61f34c629e5a297ca02eda9c46142fb694a102f81acf9`)
- `src/omsci_su3_balaban_polymer_percolation_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_balaban_polymer_percolation.omp` (`672` bytes)
  - `omh08_x0`: `0x237191465c7e5da7`
  - `root_digest`: `0xb3800de11bc50d8d`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `bb3597c70bc3a6366476f5637306c49185d53f463b358f36251f805657feaff0`
- **`omega-inspector verify-capsule`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author, URL & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_balaban_polymer_percolation.tex`: `b000f4406b702db1a7d663d4f44d51474d498d3623c5cd908af1243bcd79977f`
  - `paper/su3_balaban_polymer_percolation.zenodo.json`: `e7594ad9ab9ac1effaad5f4181f80a5b9ecc19614be4b955ceb3ac8bdcbe5d59` (`jq empty` PASS)
  - `paper/su3_balaban_polymer_percolation.cff`: `e43a836a70684c3cada163b6dfb44e70da2975d35843778bd0ffb3bb5c295c3a`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **URL Check (`receipt-lint-cli.js urls`):** `HTTP 200` on `10.5281/zenodo.24891290`, `10.5281/zenodo.24892038`, `10.5281/zenodo.24892616`, `10.5281/zenodo.24893527`, `10.5281/zenodo.24895103`
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `126,049` bytes

## 5. Headline Live DGX Spark Grace $16^4 \to 8^4$ Summary (`7` Ensembles, `140` Configs × `5` Schemes = `11,468,800` Coarse Edges & `2,867,200` Coarse Sites Audited by Exact $\mathbb{T}^4$ Homology BFS)
- **Sharp 4D Polymer De-Percolation Transition at $\beta_c^{\mathrm{poly}} \approx 6.08\text{--}6.15$ Under Strict `0.5 a_c` `hyp1_hk`:**
  - While `bal8_raw` (`100%`), `ape1_a50` (`99.5%`), and `ape2_a50` (`68.0%`, `P_wrap = 1.00`) stay deeply percolated at $\beta = 6.20$, `hyp1_hk` drops below the 4D hypercubic bond-percolation threshold $p_c^{(4\mathrm{D})} \approx 0.1601$ (`p_LF: 0.2255 -> 0.1072`): `S_max` collapses `18.3x` (`0.2101 -> 0.0115`, **`59x` smaller than `ape2` at HALF radius!**) and `P_wrap` drops `1.00 -> 0.05` (`19/20` configs zero-wrapping!).
  - At $\beta = 6.50$, `hyp1_hk` hits **`P_wrap = 0.00` (`0/20`)** and **`S_max = 0.000775` (`642x` smaller than `ape2`'s percolating `0.4977`!)**, reaching `4` monomers at `8.00` and `0 / 327,680` at `12.00`.
- **Critical 4D Fisher Scaling to Exponential Peierls Tail Crossover:**
  - At $\beta = 6.20$ (`P_wrap = 0.05`): `N(|C| >= 1/2/4/8/16) = 487.1 -> 222.9 -> 93.1 -> 38.1 -> 15.5` (`2.19x, 2.39x, 2.44x, 2.46x` per octave — matching exact 4D percolation $2^{\tau-1} \approx 2.48$!).
  - At $\beta = 6.50$ (`P_wrap = 0.00`): `400.4 -> 123.1 -> 27.0 -> 4.20 -> 0.15` (`3.25x -> 4.57x -> 6.42x -> 28.0x` accelerating exponential Peierls decay = **`2,669x` total drop over 4 octaves!**).
  - Independent local action-density site polymers (`e(s) > 0.165`) confirm the exact same de-percolation (`S_max = 0.0186` at `6.20`, `0.000574` at `6.50` [`904x` below `ape2`], `0 / 81,920` at `8.00`).
- **Simultaneous Preserved Coarse $0^{++}$ Scalar Glueball Mass Gap:** `hyp1_hk` maintains `C(0) > C(1) > 0` across all `7/7` couplings, matching all 5 schemes at $\beta = 6.00$ (`a_c m_{0++} = 1.82(76)` vs. raw `2.28(1.16)`) and resolving a **`9.2σ`** positive mass gap `a_c m_{0++} = 1.32(14)` directly inside the `P_wrap = 0.00` Peierls gas at $\beta = 6.50$.
- **Honest Scope:** Single-step $16^4 \to 8^4$ finite-volume MC (`β = 6.00` single-step `hyp1_hk` is still at `P_wrap = 1.00`, `p_LF = 0.226`, de-percolating by `β = 6.20` — or right at `β = 6.00` under 2-step Level-2 contraction in `#445`); center-independent across $G_2, F_4, E_8$ (`neg_ctrl_11`); arbitrary-step ($k \to \infty$) polymer convergence and the Clay Millennium continuum mass gap ($a \to 0$) remain OPEN (`neg_ctrl_12`).

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3BalabanPolymerPercolationLaw.lean` | `3b6e21203f2a04f481e46c0f3e50cacf0c3062871b779ecf6a6d432acf1e911e` |
| `src/su3_balaban_polymer_percolation.om` | `9972d56328caf3b8ec2876bfb02d17dc02dd83d7966abb4dcad6ac04141253b7` |
| `src/su3_balaban_polymer_percolation_fit.om` | `a07f1e64b6440fb0c75c32405af8a1ad2241d05ded791ab08c49fe93bfa1c115` |
| `src/omsci_su3_balaban_polymer_percolation.om` | `780a8bfe5d311de559a16d1883ad123a3981c18cfe3b95b7c6b76b3535f02f97` |
| `src/omsci_su3_balaban_polymer_percolation_publish.om` | `69249c6f02c015d4b4a11221e3cfa5c26d6321b156c4444d5174a0f1db6e5147` |
| `paper/su3_balaban_polymer_percolation.omp` | `bb3597c70bc3a6366476f5637306c49185d53f463b358f36251f805657feaff0` |
| `paper/su3_balaban_polymer_percolation.tex` | `b000f4406b702db1a7d663d4f44d51474d498d3623c5cd908af1243bcd79977f` |
| `paper/su3_balaban_polymer_percolation.zenodo.json` | `e7594ad9ab9ac1effaad5f4181f80a5b9ecc19614be4b955ceb3ac8bdcbe5d59` |
| `paper/su3_balaban_polymer_percolation.cff` | `e43a836a70684c3cada163b6dfb44e70da2975d35843778bd0ffb3bb5c295c3a` |
| `paper/su3_balaban_polymer_percolation.pdf` | `3f1f925fb457e92af22d1ff0a51e6f32c14ccfab6e3107a89aa30a11277fed0c` |
