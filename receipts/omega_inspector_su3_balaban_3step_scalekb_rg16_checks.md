# Omega Inspector & Dual-Node Verification Receipt — `su3_balaban_3step_scalekb_rg16` (Wave 27, Phase 3 Track 3)

- **Paper:** Three-Step Iterated 4D $\mathrm{SU}(3)$ Strictly Unit-Hypercube HYP ($R_{\mathrm{cum}}^{(k)}=(1-2^{-k})a_k < 1\,a_k$ for All $k$) and Scale-Dependent Soft-Gaussian $\kappa_B(\beta_0)=c_\kappa\beta_0$ Balaban Renormalization Group on $16^4 \to 8^4 \to 4^4 \to 2^4$ in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU `310 MiB` RSS/job, zero GPU touch; MacBook Apple Silicon AArch64 CPU; Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3Balaban3StepScaleKBRG16Law.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` incl. universal all-$k$ induction `thm_01_all_k_hyp_sub_unity_locality_theorem` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`18/22` zero-axiom `[]`, `4/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `428 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `fb474b3b145232d5bf4c79437507c62e06746ae757c62473236e464d2eedf839`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_balaban_3step_scalekb_rg16.om`: `rc=0 VERDICT=CLEAN` (`functions=201, edges=550, max_regs=13, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` zero-error self-test PASS, SHA-256 `4188761f33f870efe51e0ccb26d861fd0a76f2352dbf75535e71ab7356972c84`; exact `b^3=8` 3-step covariance `0.000000000` for both `bal8_3step` and `hypHK_polar`, strict distance-4 locality `hyp=0.000000000` vs. `ape2_leak=0.000130684`, strictly rising Cardano `smin = 0.898951 -> 0.985906 -> 0.997938`, exact cold/loop invariance `0.000000000`)
- `src/su3_balaban_3step_scalekb_rg16_fit.om`: `rc=0 VERDICT=CLEAN` (`functions=12, max_regs=5, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `0795e429c9e00752b7bb088fa5fc7d8d23fe9a47645690cf17133d81f8b2326a`)
- `src/omsci_su3_balaban_3step_scalekb_rg16.om`: `rc=0 VERDICT=CLEAN` (`functions=31, max_regs=11, reg_warn=0, spill_regs=0`; 3-node bit-exact witness stdout SHA-256 `e668f07040bdf9de362780328adc4c9c115777cbee4868b61dabbd318c485d6e`)
- `src/omsci_su3_balaban_3step_scalekb_rg16_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_balaban_3step_scalekb_rg16.omp` (`672` bytes)
  - `omh08_x0`: `0xd16b5a9002d99300`
  - `root_digest`: `0xb8a4bc0b613e4aaf`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `95fb40c7486b9832f02b4ee738cde81d4d4da2ae230d2e8dcd013e9f18e0625e`
- **`omega-inspector verify-capsule`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=192` witness-payload flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`; `seek=160` stage-id flip also verified `rc=62`, `0` bytes)

## 4. 3-Node Exact Publisher Parity, JSON, Solo-Author, URL & PDF Checks
- **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64` == `Raspberry Pi 5 hub aarch64`):**
  - `paper/su3_balaban_3step_scalekb_rg16.tex`: `0d620e68abeac61b9479f87fd13e825b4a39725e90ec954cf0f9e538c9baf2ba`
  - `paper/su3_balaban_3step_scalekb_rg16.zenodo.json`: `a6936f647cb49067ebfcc5d2eaff2e4995776d146331ee2220fcb4d484139dc0` (`jq empty` PASS)
  - `paper/su3_balaban_3step_scalekb_rg16.cff`: `71f7e29f178224d46e989b06bedd832795107f06345a3e1486fd637ef2291694`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **URL Check (`receipt-lint-cli.js urls`):** `HTTP 200` on `10.5281/zenodo.24891290`, `10.5281/zenodo.24892038`, `10.5281/zenodo.24892616`, `10.5281/zenodo.24893527`, `10.5281/zenodo.24895103`, `10.5281/zenodo.24896501`
- **PDF Compile (`nice -n 15 tectonic`):** `rc=0`, **`OVERFULL_HBOX=0`**, `126,258` bytes

## 5. Headline Live DGX Spark Grace $16^4 \to 8^4 \to 4^4 \to 2^4$ Summary (`7` Ensembles, `168` Configs × `5` Schemes × `17,472` Edges = `14,676,480` Blocked Coarse Edges)
- **Universal All-$k$ Sub-Unity `HYP` Locality Theorem (`thm_01`, `neg_ctrl_01`):** Proved by formal induction for EVERY $k \in \mathbb{N}$ that $R_{\mathrm{HYP}}^{(k)} = 2^k - 1 = (1 - 2^{-k}) a_k < 1\,a_k$ (`0.875 a_3` at $k=3$), whereas iterated `APE-2` exceeds $1\,a_k$ for all $k \ge 2$ (`1.75 a_3` at $k=3$).
- **Scale-Dependent $\kappa_B(\beta_0) = 1.5\,\beta_0$ (`hypHK_skb15`) Eliminates Wave 25 UV Saturation & Pins $c_\kappa^* \approx 1.5$:**
  - Linear UV tracking across all 3 scales: `β_1 = 5.647 -> 18.802` (`3.03x` above Wave 25's saturated fixed-`κ_B=8` ceiling `6.21` at `β_0=20`, `1.93x` above `5.97` at `β_0=12`; `β_1/β_0 ∈ [0.940, 0.972]`) and `β_3 = 4.037 -> 18.567` (avoiding `hypHK_polar`'s `β_3 = 667.9` UV blow-up!).
  - Maintains BOTH `Δβ_1 > 0` AND total 3-step `Δβ_{0→3} > 0` on **all `7/7` ensembles** (`+1.962, +0.893, +0.416, +0.347, +0.565, +1.080, +1.430`), whereas `c_κ = 2.2` and `3.0` already overshoot `β_1 > β_0` at every coupling.
- **Strict 3-Step Monotonic Small-Field Contraction & Physical Confinement Crossing:**
  - At `β_0 ∈ {8, 12, 16, 20}`, `hypHK_skb15` contracts `r_8` monotonically across all 3 levels (`0.602 -> 0.565 -> 0.550` through `0.315 -> 0.295 -> 0.269`) with **`100.0%` `r_8 < 1` at `L_3`** (`94.7%` already at `β_0 = 6.50`), vs. `0.0%` for bare `bal8_3step` through `β_0 = 8.0`; `100%` Cardano non-singularity across all `14,676,480` edges (`hypHK_skb15` global `σ_min = 0.0999`, `55x` safer than `bal8_3step`'s `0.0018`).
  - Right at physical `β_0 = 6.00` (`a_3 = 8 a_0 ≈ 0.74 fm > 1/√σ`), `hypHK_skb15` flows strictly monotonically across all 3 steps (`5.999 -> 5.647 -> 5.538 -> 4.037`, `χ_2/χ_1 = 2.104 > 2`), legitimately crossing into the confining strong-coupling regime (`r_8 = 1.514`), while `β_0 = 6.20` (`a_3 ≈ 0.54 fm`) still retains `65.9%` (`hypHK_skb15`) to `88.3%` (`hypHK_polar`) `r_8 < 1` at `L_3`.
- **Sub-1% IR Creutz Ratio $\chi_1(2,2)$ Invariance:** Sweeping `κ_B` across `[1.5 β_0, ∞)` shifts physical `χ_1(2,2)` by `< 1.0%` across all `7/7` ensembles (`0.97%` max at `6.00`, `0.13%` at `20.00`).
- **Honest Scope:** Finite-volume $16^4 \to 2^4$ MC (`L_3 = 2^4` small-torus zero-mode effects and non-recursive `κ_B = 1.5 β_0` cause a slight `L_1 -> L_2` `β_2` uptick `-0.029..-0.380` at `β_0 >= 6.50` before `β_3` drops below `β_0`); center-independent across $G_2, F_4, E_8$ (`neg_ctrl_11`); infinite-volume ($L, k \to \infty$) RG/polymer convergence and the Clay Millennium continuum mass gap ($a \to 0$) remain OPEN (`neg_ctrl_12`).

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3Balaban3StepScaleKBRG16Law.lean` | `34eda42f37c50393c14269f8cc041a9d016be119e1dc786d363cff50190c8a4e` |
| `src/su3_balaban_3step_scalekb_rg16.om` | `003815595de7d3563ca0c0054ec452e8b2f42d1b84fe64da8e0087d11c30a657` |
| `src/su3_balaban_3step_scalekb_rg16_fit.om` | `fb1aa2949d571295a7681f3ff7a1746249cb41af43a7b7e9e295bc20fd652852` |
| `src/omsci_su3_balaban_3step_scalekb_rg16.om` | `785783fcaacc983b637bb1e689fbaba9390198d6f6070dfa33e5d44551c966eb` |
| `src/omsci_su3_balaban_3step_scalekb_rg16_publish.om` | `5b17180592886b857ed09152b243787d08b6e1229a355bf0e6054274db2cfbc1` |
| `paper/su3_balaban_3step_scalekb_rg16.omp` | `95fb40c7486b9832f02b4ee738cde81d4d4da2ae230d2e8dcd013e9f18e0625e` |
| `paper/su3_balaban_3step_scalekb_rg16.tex` | `0d620e68abeac61b9479f87fd13e825b4a39725e90ec954cf0f9e538c9baf2ba` |
| `paper/su3_balaban_3step_scalekb_rg16.zenodo.json` | `a6936f647cb49067ebfcc5d2eaff2e4995776d146331ee2220fcb4d484139dc0` |
| `paper/su3_balaban_3step_scalekb_rg16.cff` | `71f7e29f178224d46e989b06bedd832795107f06345a3e1486fd637ef2291694` |
| `paper/su3_balaban_3step_scalekb_rg16.pdf` | `2d9c702dfa83668d857d079ea15ecae97219e1a8cb16679010b0fda096a495bf` |
