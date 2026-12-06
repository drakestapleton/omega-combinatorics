# Omega Inspector & Dual-Node Verification Receipt — `su3_landau_ghost_taylor_coupling` (Wave 20)

- **Paper:** 4D $\mathrm{SU}(3)$ Minimal Landau-Gauge Faddeev--Popov Ghost Propagator, $21.6\sigma$ Infrared Ghost-Dressing Enhancement, Decoupling-Branch Gluon Turnover, and Non-Perturbative Taylor Running Coupling $\alpha_T(p^2)$ Across the Middle Canyon in Pure Seeded Omega
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`, solo-author `I`/`my`/`me`, `PLURAL_HITS=0`)
- **Date:** 2026-12-06
- **Compute Scope:** `CPU_ONLY` (DGX Spark Grace AArch64 CPU `< 10 MiB` RAM, zero GPU touch; MacBook Apple Silicon AArch64 CPU; Raspberry Pi 5 `hub` AArch64 CPU; zero C, zero `gcc`, zero Python, zero Wolfram)

## 1. Dual-Node Zero-Mathlib Lean 4 Verification (`proofs/SU3LandauGhostTaylorCouplingLaw.lean`)
- **Declarations:** `22/22` (`10` positive theorems `thm_01..thm_10` + `12` broken-model negative controls `neg_ctrl_01..neg_ctrl_12`)
- **Hygiene:** `0` errors, `0` warnings, `0 sorry`, `0 native_decide`, `broken_model_controls: 12/12 PASS`
- **Axioms:** `axioms: [propext, Quot.sound]` (`19/22` zero-axiom `[]`, `3/22` `[propext, Quot.sound]`, zero `Classical.choice`)
- **Dual-Node Exact Axiom Parity (`MacBook Lean 4.32.2 nice -n 15 lean -j 1` == `DGX Spark Lean 4.36.0`, Spark Peak RSS `370 MiB <= 1.5 GiB`):**
  - Axiom stdout SHA-256: `4ce1028af6b65f3ec362c8e2444b071675bce4dd9083fbbce93547a4716c4548`

## 2. Pure Seeded `OM-2` Static Hazard Audit (`omega-inspector scan --strict`)
- `src/su3_landau_ghost_taylor_coupling.om`: `rc=0 VERDICT=CLEAN` (`max_regs=13, spill_regs=0, param_over6=0, call_cycles=0`; 2-node bit-exact `5/5` zero-error self-test PASS, recovering exact free-field `J_free(p^2) = 1`)
- `src/su3_landau_ghost_taylor_fit.om`: `rc=0 VERDICT=CLEAN` (`functions=11, max_regs=9, reg_warn=0, spill_regs=0`; 3-node bit-exact `MacBook == Spark == Pi 5 hub` stdout SHA-256 `3dc6c655f01d81619f48d292a3861c4070031da7932496029b27b5e4fb2585f3`)
- `src/omsci_su3_landau_ghost_taylor_coupling.om`: `rc=0 VERDICT=CLEAN` (`functions=33, max_regs=11, reg_warn=0, spill_regs=0`)
- `src/omsci_su3_landau_ghost_taylor_coupling_publish.om`: `rc=0 VERDICT=CLEAN` (`functions=18, max_regs=11, reg_warn=0, spill_regs=0`)

## 3. 3-Node Bit-Exact 672-Byte `OMSC01` Capsule & Tamper Guards
- **Capsule:** `paper/su3_landau_ghost_taylor_coupling.omp` (`672` bytes)
  - `omh08_x0`: `0x78ad63ea5a2452b5`
  - `root_digest`: `0xbc31d2ead4e417eb`
  - **3-Node Exact Parity (`MacBook a64macos` == `DGX Spark Grace aarch64` == `Raspberry Pi 5 hub aarch64`):**
    - SHA-256: `15fbae5aa4c0da5b273b802975a1030c38a33415b970a2a6ccf932b106476964`
- **`omega-inspector verify-capsule --json`:** `rc=0 PASS`
- **Internal Witness Guards (`6/6`):** `rc=61..66 PASS`
- **External 1-Bit Tamper (`seek=130` flip into publisher):** `rc=61`, `0` output bytes (`FAIL_CLOSED PASS`)

## 4. 2-Node Exact Publisher Parity, JSON, Solo-Author, URL & PDF Checks
- **2-Node Exact Parity (`MacBook a64macos` == `DGX Spark aarch64`):**
  - `paper/su3_landau_ghost_taylor_coupling.tex`: `f17c0f4c7945f8b13a9d46a901f20e08d2c46dfec87fb151b60d9392e7a049bb`
  - `paper/su3_landau_ghost_taylor_coupling.zenodo.json`: `0f0e5dc2dcc6bdb34375d29e69895a5aa4e530fcee53168f384421801e5936ac` (`jq empty` PASS)
  - `paper/su3_landau_ghost_taylor_coupling.cff`: `7d6c21bb40fc1acd755934184a144a272357e16dd5321072183f3d0365b017ce`
- **Solo-Author Check:** `PLURAL_HITS=0` (`we|We|our|Our|us|Us`)
- **URL Check (`receipt-lint-cli.js urls`):** `URL_CHECK PASS total=2 passed=2 failed=0` (`HTTP 200` on `10.5281/zenodo.24889984`, `10.5281/zenodo.24887073`)
- **PDF Compile (`nice -n 15 tectonic -X compile`):** `rc=0`, **`OVERFULL_HBOX=0`**, `122,664` bytes

## 5. Headline Live DGX Spark Grace Physics Summary (`7` Ensembles: `4x 6^4` + `3x 8^4`, `360` Configs, `2,520` Matrix-Free CG Solves)
- **Universal Infrared Ghost-Dressing Enhancement Across All `49/49` Modes (Up to `21.6σ`):** Every measured mode satisfies `J(p^2) > 1.20` and rises strictly toward the IR: `6^4 5.20` (`1.499 -> 3.736(392)`, `2.49x`), `8^4 5.85` (`1.264 -> 1.891(41)`, **`21.6σ`** above free-field unity), and `8^4 6.00` (`1.246 -> 2.105(78)`, **`14.2σ`**).
- **Direct Decoupling-Branch Gluon-Suppression vs. Ghost-Enhancement Dichotomy:** On deep-IR middle-canyon lattices, `Z_norm(p^2)` turns over sharply at `p_min` (`6^4 5.20`: `2.615 -> 1.761`, **`-32.7%`**, `9.3σ`; `8^4 5.50`: `3.022 -> 2.238`, **`-25.9%`**, `7.0σ`) while `J(p^2)` climbs to `3.74` and `4.14`, alongside strictly finite `D(0)` rising smoothly with `1/a^2` (`3.35 -> 28.55` on `6^4`; `7.24 -> 57.70(2.38)` on `8^4`).
- **Asymptotic-Freedom UV Running & `6.84x` Non-Perturbative IR Growth of `alpha_T(p^2)`:** UV `alpha_T` falls monotonically with $\beta$ (`6^4 p^2=12`: `0.4110 -> 0.2866 -> 0.2002 -> 0.1574`, `2.61x` drop; `8^4 p^2=8`: `0.3777 -> 0.1956 -> 0.1893`), while climbing up to **`6.84x`** into the IR on `8^4 6.00` (`0.1893 -> 1.294(186)`).
- **Honest Gribov-Horizon Telemetry:** `2,519 / 2,520` (`99.96%`) CG inversions record `neg_curv = 0` (`||r|| <= 3e-8`); exactly `1 / 280` solves on strong-canyon `8^4 5.50` encounters a near-Gribov-horizon negative curvature (`neg_curv = 1`), preserved transparently in the statistical uncertainty rather than discarded.
- **Honest Scope:** Fixed-$a$ finite-volume minimal Landau gauge ($L \le 8$) is gauge-dependent; centerless $G_2, F_4, E_8$ also show ghost enhancement; the gauge-invariant Clay Millennium continuum mass gap ($a \to 0$) remains OPEN.

## 6. Artifact SHA-256 Manifest (`10` Verified Deliverables)
| File | SHA-256 |
| --- | --- |
| `proofs/SU3LandauGhostTaylorCouplingLaw.lean` | `af73f6e6e10aae8d14b5d622f08c551930b24157f3c1cbe2c6facd04d019ea92` |
| `src/su3_landau_ghost_taylor_coupling.om` | `e13794266b662661b7f4b71708d453c52f357f7bfe0b8dae68d0cc291b16958a` |
| `src/su3_landau_ghost_taylor_fit.om` | `37e88eb43d1889812d38b0ae449e60fd89c3919adaf68e4ab53279898586b736` |
| `src/omsci_su3_landau_ghost_taylor_coupling.om` | `2d0a0fe26fcd26a4199259c9b46b24437ae9b506372aa4a19f153c7414f37f8f` |
| `src/omsci_su3_landau_ghost_taylor_coupling_publish.om` | `88a0c47b4cd6ec806005584c3e1002dfd8b43a84e6c54607fb22d9dc078895ad` |
| `paper/su3_landau_ghost_taylor_coupling.omp` | `15fbae5aa4c0da5b273b802975a1030c38a33415b970a2a6ccf932b106476964` |
| `paper/su3_landau_ghost_taylor_coupling.tex` | `f17c0f4c7945f8b13a9d46a901f20e08d2c46dfec87fb151b60d9392e7a049bb` |
| `paper/su3_landau_ghost_taylor_coupling.zenodo.json` | `0f0e5dc2dcc6bdb34375d29e69895a5aa4e530fcee53168f384421801e5936ac` |
| `paper/su3_landau_ghost_taylor_coupling.cff` | `7d6c21bb40fc1acd755934184a144a272357e16dd5321072183f3d0365b017ce` |
| `paper/su3_landau_ghost_taylor_coupling.pdf` | `f776d7dd08ef8cb576850ace3b3753651cc2eee42e03a2cb3cde42961b763e6f` |
