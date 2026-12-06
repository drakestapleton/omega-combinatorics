# Omega Inspector & Dual-Node Verification Receipt — `su3_balaban_fatlink_beta6` (Wave 22, Phase 3 Track 3)

- **Paper:** 4D $\mathrm{SU}(3)$ Gauge-Covariant APE Fat-Link and Intra-Corridor $32$-Path Balaban Block-Spin Blocking Across $\beta \in [5.55, 12.0]$: Pushing the 1-Loop Crossover $\beta_{\mathrm{cross}}$ From $11.4$ Down Below Physical $\beta = 6.00$ With $98.3\%$--$94.1\%$ Coarse Creutz-Ratio IR Confinement Fidelity in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU `< 10 MiB` RAM/job, zero GPU touch; MacBook Apple Silicon AArch64 CPU; Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3BalabanFatlinkBeta6Law.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`19/22` zero-axiom `[]`, `3/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `356 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `7753f424227fad88e3720f9a55a32cb8d714512af701313d13422296201e1de1`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_balaban_fatlink_beta6.om`: `rc=0 VERDICT=CLEAN` (`functions=133, max_regs=14, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` zero-error self-test PASS, SHA-256 `ff8f35f3dff064f8bfc84e81de99ee8718965c9365f2bf9e31d9783a50f565cd`, exact APE & 32-path gauge covariance `0.000000000`)
- `src/su3_balaban_fatlink_fit.om`: `rc=0 VERDICT=CLEAN` (`functions=12, max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `ce1cbd1a58e0e31365994883faa87f46fccd284181c80e2b8b624c9688a527a8`)
- `src/omsci_su3_balaban_fatlink_beta6.om`: `rc=0 VERDICT=CLEAN` (`functions=33, max_regs=11, reg_warn=0, spill_regs=0`)
- `src/omsci_su3_balaban_fatlink_beta6_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_balaban_fatlink_beta6.omp` (`672` bytes)
  - `omh08_x0`: `0x3b66604afabe6f75`
  - `root_digest`: `0xb639eaf31b23ef75`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `efbc392d402668ab80afa4085caf50e85f5dd18f6d198406cad3c6165b076c2a`
- **`omega-inspector verify-capsule --json`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author, URL & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_balaban_fatlink_beta6.tex`: `46816eaba920ba94a65e20a12c56d4d2d51f9d7b4b53bb1f28629cee2f1e1989`
  - `paper/su3_balaban_fatlink_beta6.zenodo.json`: `bfb75b62c768d2d74591bfd564c6aaa249c1439bbb1783ded00b2e2a5cc5442e` (`jq empty` PASS)
  - `paper/su3_balaban_fatlink_beta6.cff`: `ebdc5f97ce3d297c9f1e94eb2ed4619cf218eba3800bb208e86fe50334cbba6f`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **URL Check (`receipt-lint-cli.js urls`):** `URL_CHECK PASS total=2 passed=2 failed=0` (`HTTP 200` on `10.5281/zenodo.24891290`, `10.5281/zenodo.24887073`)
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `125,476` bytes

## 5. Headline Live DGX Spark Grace Physics Summary (`7` Ensembles, `700` Configs × `10` Schemes = `7,168,000` Coarse Edges)
- **Zero-Radius `corr32_raw` Limit:** Strictly intra-corridor 32-path averaging boosts coarse stiffness `+9%` (`4.170 -> 4.546` at $\beta = 6.00$) with `99.4%` Creutz fidelity (`0.3642` vs. `0.3664`), yet honestly leaves a `-0.875` gap below $\beta_1 = 5.421$.
- **One-Step APE Breakthrough ($\beta_{\mathrm{cross}}: 11.4 \to 5.59$, Below Physical $\beta = 6.00$!):** A single gauge-covariant fine APE step (`ape1_a50_k8`, $\alpha = 0.50$, $+0.5 a_c$) overtakes 1-loop $\beta_1$ already at $\beta = 5.75$ (`6.558 > 5.171`) and hits `beta_SD = 7.866(18)` at physical $\beta = 6.00$ (`3.53x` over `straightPath`), lifts `smin_min` `11.3x` (`0.0104 -> 0.1178`), turns on `r_8 < 1` (`0.18%` at `6.00` $\to$ `91.84%` at `12.00`), and retains **`98.3%`** IR Creutz fidelity (`0.3601(87)` vs. `0.3664(122)`).
- **Two-Step APE & Exact Soft-Gaussian Lock on $\beta_1 = 5.421$ at Physical $\beta = 6.00$:** `ape2_a50_k8` (`+1.0 a_c`) reaches `19.07%` deterministic `r_8 < 1` at physical $\beta = 6.00$ (`50.85%` at `6.50`, `95.86%` at `8.00`, `100.00%` at `12.00`) with **`94.1%`** IR Creutz fidelity (`0.3446(78)`), while normalized soft-Gaussian smearing brackets exact 1-loop $\beta_1 = 5.421$ between $\kappa_B = 8$ (`4.561`) and $\kappa_B = 16$ (`6.507`) with `chi_c(2,2)` flat to `< 1.4%` (`0.344–0.349`).
- **Three-Step APE & Honest Oversmearing Boundary:** `ape3_a50_k8` (`+1.5 a_c`) drives `r_mean = 0.916 < 1` and `72.22%` `r_8 < 1` right at physical $\beta = 6.00$, while honestly exhibiting a `-11.9%` (`-18.4%` at `12.00`) finite-loop IR Creutz bleed, pinpointing `n_APE = 1–2` as the optimal Balaban fat-link window.
- **Honest Scope:** Single-step $8^4 \to 4^4$ finite-volume MC with explicit locality-radius accounting (`+0.5 a_c` per fine APE step); multi-step iterated RG induction and the Clay Millennium continuum mass gap ($a \to 0$) remain OPEN.

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3BalabanFatlinkBeta6Law.lean` | `7943f5eb33ea6febbd4b558b6af0da7e70d986882f77c3a2dd93a5a7067f823a` |
| `src/su3_balaban_fatlink_beta6.om` | `6b038876adc2c983660864c9f6e9756f0e5ce27e68cb4a9d35793d1db07c7acc` |
| `src/su3_balaban_fatlink_fit.om` | `4675e64a7371be06f15f3059d7480193de17506b561c2072f92c72bd3976e65f` |
| `src/omsci_su3_balaban_fatlink_beta6.om` | `2b56f2deded05e3b4645463dfdc6cd468383c9b513a5984228536f2da1066b73` |
| `src/omsci_su3_balaban_fatlink_beta6_publish.om` | `92f926ce32567602fff37058ab69d10cb3c4909633acd40f7f3f6410dc289db3` |
| `paper/su3_balaban_fatlink_beta6.omp` | `efbc392d402668ab80afa4085caf50e85f5dd18f6d198406cad3c6165b076c2a` |
| `paper/su3_balaban_fatlink_beta6.tex` | `46816eaba920ba94a65e20a12c56d4d2d51f9d7b4b53bb1f28629cee2f1e1989` |
| `paper/su3_balaban_fatlink_beta6.zenodo.json` | `bfb75b62c768d2d74591bfd564c6aaa249c1439bbb1783ded00b2e2a5cc5442e` |
| `paper/su3_balaban_fatlink_beta6.cff` | `ebdc5f97ce3d297c9f1e94eb2ed4619cf218eba3800bb208e86fe50334cbba6f` |
| `paper/su3_balaban_fatlink_beta6.pdf` | `03a5caa1392567e649cc60059c9966c3af508690b6597eff4f975a63faaf36fb` |
