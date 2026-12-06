# Omega Principia Verification Receipt: `su3_instanton_bps_flow`

- **Title:** 4D $\mathrm{SU}(3)$ Self-Dual BPS Instanton Liquid Under RK3 Wilson Flow: $3.03\times$ Local Self-Duality Emergence, $92.5\%$ Integer Charge Quantization, Matched-$\beta=5.75$ $12.0\times$ Thermal Suppression, and Gross–Pisarski–Yaffe $32.9\times$ Instanton Melt Across $T_c$ in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, AIEN)
- **Date:** 2026-12-06
- **Scope Label:** `CPU_MULTI_NODE_PURE_OM2_AND_LEAN4_VERIFIED` (DGX Spark Grace AArch64 CPU + Apple Silicon MacBook ARM64 + Raspberry Pi 5 `hub` AArch64)
- **Related Live Zenodo Records (URL HTTP 200 verification deferred during upstream `zenodo.org` HTTP 000 global outage observed `2026-12-06 08:27Z–12:06Z`; `@pub-v2` will re-verify upon recovery):**
  - Paper #389: https://zenodo.org/records/24882576
  - Paper #391: https://zenodo.org/records/24882753
  - Paper #394: https://zenodo.org/records/24883039
  - Paper #395: https://zenodo.org/records/24883683
  - Paper #400: https://zenodo.org/records/24884758
  - Paper #401: https://zenodo.org/records/24884802
  - Paper #406: https://zenodo.org/records/24885380
  - Paper #407: https://zenodo.org/records/24885421
  - Paper #409: https://zenodo.org/records/24885639
  - Paper #413: https://zenodo.org/records/24886610
  - Paper #415: https://zenodo.org/records/24887073
  - Paper #416: https://zenodo.org/records/24887578

## 1. Zero-Mathlib Lean 4 Formal Certification (Dual-Node Identical)
- **File:** `proofs/SU3InstantonBPSBoundLaw.lean` (SHA-256 `576d19d960d74ab8e9672839066ae914d94d584d245139fb29484c8819a4b9dd`)
- **Toolchains:** MacBook `Lean 4.32.2` (`nice -n 15 lean -j 1`) == DGX Spark `Lean 4.36.0` (measured peak RSS `413 MiB <= 1.5 GiB`, `rc=0`, `0` warnings, `0` errors)
- **Declarations:** `22/22` (`thm_01..thm_10` positive + `neg_ctrl_01..neg_ctrl_12` broken-model negative controls)
- **Hygiene:** `0 sorry`, `0 native_decide`, `0 Classical.choice`
- **#print axioms:** `axioms: [propext, Quot.sound]` (`20/22` `[]`, `2/22` `[propext, Quot.sound]`; strictly standard core axioms only; zero non-standard axioms)
- **broken_model_controls:** `12/12 PASS` (`neg_ctrl_01..neg_ctrl_12` executed in kernel)
- **Dual-Node Axiom Output SHA-256 (`MacBook == Spark`):** `84bb57c5b0f04d263db5dd623f3236db68eb599bac76363c16e79b92bb6ce126`

## 2. Pure Seeded `OM-2` Static Inspection (`omega-inspector scan --strict`)
- `src/su3_instanton_bps_flow.om` (SHA-256 `4c432cbf4dad929fec9939872d091e37abc33bc63c01b60d9242ed3b22aa3f65`): `rc=0`, `verdict=CLEAN`, `max_regs=14, spill_regs=0, reg_over=0, param_over6=0`, zero C/gcc/Python/Wolfram; 2-node bit-exact self-test (`6/6` zero-error guards incl. `toron_bps_fSD_err = 0.000000`)
- `src/su3_instanton_bps_fit.om` (SHA-256 `1e15af25b8d3f28fb119224187df613e94320f7aea7471dc3a203c4cce80a6a2`): `rc=0`, `verdict=CLEAN`, `max_regs=6, reg_warn=0, spill_regs=0`; 3-node bit-exact parity (`MacBook == Spark == Pi 5 hub`), stdout SHA-256 `e50cd76ef38b7b2c7bf051dae5bafa72da2ba1cf8e09c0821f3cead0b1f8d65e`
- `src/omsci_su3_instanton_bps_flow.om` (SHA-256 `4e85311fd9781687b30bc24c3eda4975b3eac7ef171fd98678e508572ce0b83e`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`
- `src/omsci_su3_instanton_bps_flow_publish.om` (SHA-256 `74305ae2beeaa132d1b56a10e4ca725883c99cb3c28dc552ed5503a3530d4b2d`): `rc=0`, `verdict=CLEAN`, `max_regs=11, reg_warn=0, spill_regs=0`

## 3. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **Capsule:** `paper/su3_instanton_bps_flow.omp` (`672` bytes)
- **`omh08_x0`:** `0x0efb948d38d3e4d2`
- **`root_digest`:** `0xe5fdb1e6feb94be0`
- **3-Node Parity (`MacBook a64macos == Spark Grace aarch64 == Pi 5 hub aarch64`):** `PASS`, SHA-256 `5311d6a71345703293028df50622ce2c55cb0e2426df629a18a1b7931a7fb73c`
- **`omega-inspector verify-capsule --json`:** `rc=0`, `verdict=PASS`
- **Internal Capsule Guards:** `6/6 PASS` (`rc=61..66`)
- **Fail-Closed Publisher (`src/omsci_su3_instanton_bps_flow_publish.om`):**
  - 2-node exact emission parity (`MacBook == Spark`): `PASS` (`.tex` `2ef3c5ac...`, `.zenodo.json` `0b5ee9a0...`, `.cff` `5881f65f...`)
  - External 1-bit tamper control (`seek=130`): `rc=61`, `0` bytes emitted (`PASS`)
  - `jq empty paper/su3_instanton_bps_flow.zenodo.json`: `PASS`
  - Solo-author plural check (`\b(we|our|ours|ourselves|us)\b`): `0` hits (`PASS`)
  - `tectonic -X compile paper/su3_instanton_bps_flow.tex`: `rc=0`, `Overfull \hbox = 0` (`PASS`), PDF SHA-256 `929f4eef99ebc610d58b12117e842f0e6a77fa312083e106f677123c7aea07a5`

## 4. Live DGX Spark Grace Results Summary (Statistical Finite-Volume Estimates)
- **8 live RK3 Wilson-flow ensembles (`320` flowed configs, `24,000` 4D `SU(3)` RK3 steps `t = 0 -> 3.00`, `eps = 0.04` verified vs `0.02` to `< 2e-5`):**
  - **Zero-$T$ `8^4` Self-Duality Emergence (`3.03x`) & Quantization (`92.5%`):** At `beta=5.75`, UV action drops `23.8x` (`111.23 -> 4.68`) while `f_SD` climbs strictly monotonically `3.027x` (`0.1628 -> 0.4928`). Across `5.60 -> 5.75 -> 5.90`, `<S/(8 pi^2 |Q|)>` descends monotonically toward `1.0` (`7.142 -> 4.168 -> 2.532 > 1`), `near_int_frac` rises `45.0% -> 67.5% -> 92.5%`, and `<rho_pk>` scales `2.271 -> 2.605 -> 4.512 a`.
  - **Matched-`beta=5.75` Direct Zero-$T$ vs Finite-$T$ `12.0x` Thermal Suppression:** At identical coupling `beta=5.75` (`8^4 = 4096` vs `4x10^3 = 4000`), heating to `1.11 T_c` suppresses `chi_t` by `12.03x` (`3.21e-4 -> 2.67e-5`), `<N_{I+Ibar}>` by `3.98x` (`2.312 -> 0.581`), nontrivial sectors from `26/40 -> 8/40`, and `f_SD` by `45.3%` (`0.4928 -> 0.2696`).
  - **Gross–Pisarski–Yaffe `32.9x` Instanton Melt (`0.72 -> 2.06 T_c`):** `<N_{I+Ibar}>` drops strictly monotonically `32.90x` (`6.567 -> 0.581 -> 0.303 -> 0.238 -> 0.200`), `f_SD` melts back to `0.1838`, and `0/120` configs at `T >= 1.32 T_c` carry `|Q| >= 0.5` (`> 10^6x` drop in `<Q^2>`).
- **Honest Boundary:** Fixed-`a` finite-volume (`8^4, 4x10^3`) statistical MC estimates; `pi_3(G) = Z` BPST instantons exist universally for centerless groups (`G_2, F_4, E_8`, `neg_ctrl_11`); the analytic middle canyon and Clay Millennium continuum mass gap (`a -> 0`) remain OPEN (`neg_ctrl_12`).
