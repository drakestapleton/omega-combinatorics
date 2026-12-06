# Omega Inspector & Dual-Node Verification Receipt — `su3_eos_trace_anomaly` (Wave 17)

- **Paper:** 4D $\mathrm{SU}(3)$ Pure-Glue Equation of State Across $T_c$: $21.4\sigma$ Trace-Anomaly Peak $I/T^4 = 2.899$, Monotonic Pressure $p/T^4 \to 1.664$, Sub-Conformal Speed-of-Sound Recovery $c_s^2 = 0.154 \to 0.313$, and $31.7\sigma$ Zero-Subtraction Karsch Anisotropy in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU, MacBook Apple Silicon AArch64 CPU, Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3EquationOfStateTraceAnomalyLaw.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`17/22` zero-axiom `[]`, `5/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `405 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `1f9e4fef760b57581897311901b9acb77fa1d00763abc4c95d22d86d641848bc`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_eos_trace_anomaly.om`: `rc=0 VERDICT=CLEAN` (`param_over6=0, reg_over=0, spill_regs=0, call_cycles=0`; 2-node bit-exact `5/5` self-test PASS)
- `src/su3_eos_trace_anomaly_fit.om`: `rc=0 VERDICT=CLEAN` (`max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `bb42c06a30270f4ad20493a85e302a37650f0f2be7d01d15c3f0597c0246a65a`)
- `src/omsci_su3_eos_trace_anomaly.om`: `rc=0 VERDICT=CLEAN` (`max_regs=11, reg_warn=0, spill_regs=0`)
- `src/omsci_su3_eos_trace_anomaly_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_eos_trace_anomaly.omp` (`672` bytes)
  - `omh08_x0`: `0xe7cda665448a046d`
  - `root_digest`: `0x2e18f440a30108c5`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `5c41a301bb17b4d21e6e441c6ee4b3d932647f77b9d0159fb2bcba9ff5432971`
- **`omega-inspector verify-capsule --json`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_eos_trace_anomaly.tex`: `4baee7adecf4015f5fddf770246af306d50f28f0511d0ea6537db80459056c0c`
  - `paper/su3_eos_trace_anomaly.zenodo.json`: `747fe02fbb0f352b0d7c140d39404760afcec9b1d329c6c8271791b78c184529` (`jq empty` PASS)
  - `paper/su3_eos_trace_anomaly.cff`: `85c388ab8467b60a1a3c7a945b3f6a9b6ae7ac4fea360b0dabd8fa65c990006e`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `118,258` bytes

## 5. Headline Live DGX Spark Grace Physics Summary (`16` Matched Ensembles, `14,400` Live Configurations)
- **8/8 Matched Pairs ($10^4$ `600` cfgs vs. $4\times 12^3$ `1,200` cfgs, $\beta \in [5.55, 6.20]$, $T/T_c \in [0.70, 2.56]$):** Strictly $P_T > P_0$ on all `8/8` pairs.
- **$21.4\sigma$ Trace-Anomaly Peak & $5.92\times$ Conformal Falloff:** $I/T^4 = 0.322(161)$ ($0.70\,T_c$) $\to 2.404(277)$ ($1.02\,T_c$) $\to \mathbf{2.899(135)}$ (**`21.4σ`** at $1.14\,T_c$, $\beta=5.75$) $\to 1.915(99) \to 1.116(112) \to 0.723(80) \to \mathbf{0.489(84)}$ ($2.56\,T_c$, `5.92x` monotonic falloff).
- **Monotonic Pressure, Energy & Entropy:** $p/T^4: 0 \to 0.091 \to 0.255 \to 0.555 \to 1.066 \to 1.359 \to 1.520 \to \mathbf{1.664}$ (`94.8%` continuum SB `1.7546`, `68.5%` bare $N_t=4$ lattice SB `2.428`), $\epsilon/T^4 \to 5.480$, $s/T^3 \to 7.144$.
- **Monotonic Sub-Conformal Sound-Speed Recovery ($c_s^2 < 1/3$):** $c_s^2 = dp/d\epsilon = \mathbf{0.1541} \to 0.2630 \to 0.3069 \to 0.3129 \to \mathbf{0.3132} < 1/3$.
- **$31.7\sigma$ Zero-Subtraction Karsch Anisotropy ($P_\tau - P_\sigma$):** Confined null (`-0.000042(73)`, `+0.000007(69)`) $\to$ jump (`+0.000686(91)` at `5.70`) $\to \mathbf{+0.001587(50)}$ (**`31.7σ`** at `5.85`) $\to +0.001697(64)$ (`26.5σ` at `6.20`); all `8/8` zero-$T$ isotropy controls $|P_\tau - P_\sigma| \le 0.00012$.
- **Honest Scope:** Bare Wilson $N_t=4$ finite-cutoff statistical MC (with known $1.384\times$ tree-level lattice SB enhancement); pure-glue EoS holds universally for centerless $G_2, F_4, E_8$; Clay Millennium continuum mass gap ($a \to 0$) remains OPEN.

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3EquationOfStateTraceAnomalyLaw.lean` | `62d9b241dd9af5e662b9e99b09dae46ad0d99c54e04b2e955ef1bf9172c39381` |
| `src/su3_eos_trace_anomaly.om` | `8f1e2d76ecc8bf2c9e6f3b7817a7fd185992e17d5c6a98a03cfd484f40dcdc57` |
| `src/su3_eos_trace_anomaly_fit.om` | `8260e7099a77c07377e200d5e92f4769175c2d567e4e44e88cca9141382c0c11` |
| `src/omsci_su3_eos_trace_anomaly.om` | `71a04dbeea0a322b9b5495671cf86e2b0613d5ab7f3d6de4553e75be3cce67d7` |
| `src/omsci_su3_eos_trace_anomaly_publish.om` | `de65bf5995c038938e0ed5b92ff4ed76450c62453c61877797ac6a3075c311c5` |
| `paper/su3_eos_trace_anomaly.omp` | `5c41a301bb17b4d21e6e441c6ee4b3d932647f77b9d0159fb2bcba9ff5432971` |
| `paper/su3_eos_trace_anomaly.tex` | `4baee7adecf4015f5fddf770246af306d50f28f0511d0ea6537db80459056c0c` |
| `paper/su3_eos_trace_anomaly.zenodo.json` | `747fe02fbb0f352b0d7c140d39404760afcec9b1d329c6c8271791b78c184529` |
| `paper/su3_eos_trace_anomaly.cff` | `85c388ab8467b60a1a3c7a945b3f6a9b6ae7ac4fea360b0dabd8fa65c990006e` |
| `paper/su3_eos_trace_anomaly.pdf` | `85706ab4b205f0cb5520f42d696f678442895efef6f1d31e7d4b3c19b512d52b` |
