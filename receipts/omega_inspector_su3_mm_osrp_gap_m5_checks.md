# Omega Inspector Static, Dual-Kernel Lean 4 & 3-Node Capsule Receipts — `su3_mm_osrp_gap_m5`

Compute Scope: `CPU_ONLY` (pure seeded `OM-2` SDP/SOS solver, zero-float `OMSC01` capsule witness & fail-closed publisher + standalone zero-Mathlib Lean 4; zero GPU/VFIO execution in this paper).

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN` on all 3 `.om` files)
- `src/su3_mm_osrp_gap_m5.om` (SHA-256 `2c8639ff46caf439f58f6dced568217d6cfa87cf27971858f1123bdb459aeb68`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":256,"edges":543,"max_regs":18,"reg_warn":9,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_mm_osrp_gap_m5.om` (SHA-256 `77d408cb0dca4eedededbf1114c52541ae7391a11d563cd0486b5f49d05061cc`, zero floats):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":96,"edges":170,"max_regs":15,"reg_warn":2,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_mm_osrp_gap_m5_publish.om` (SHA-256 `ee84a868271c4f32e4e14d0364e40c5a1a7d3e9b1473c2bb20aefcc65ea42283`, zero floats):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":18,"edges":30,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`

## 2. 3-Node Bit-Exact Execution & 672-Byte `OMSC01` Capsule Audit
- Full Pure-`OM-2` Zero-Diagonal-RP Zero-`br1` Zero-`bf1/bf2` Zero-`R_corn=0` Strict 2-State Worst-Case-Path Periodic-Torus $(2M)^4$ & $L=\infty$ SDP/SOS Solver (`src/su3_mm_osrp_gap_m5.om`) — 3-Node Bit-Exact SHA-256 across Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`):
  - Summary stdout (`18/18` couplings `pd=1`, `9/9` $\mathbb{Z}^4$ & $10^4/14^4$ torus audits PASS, `10/10` direct $t=4$ to $\beta=1.30$, `11/11` direct $t=6$ to $\beta=1.31$ `+99.7%` past `#387`, `6/6` `8x8` Gram to $\beta=1.15$, `6x6` Gram to $\beta=1.20$, zero-twist 3D-prism `bg4/by4` $\beta=6.00$ $P_3 \le 0.787956 < 0.80$, `9/9` live MC enclosed with `0` violations):
    `f391e4b721530cabac47c6629e766a2e8e8f2a19bed89f3e4b08e446d84aebac`
  - All `244/244` extracted exact integer Cholesky dual SOS certificates (`36 SysM5B` + `208 SysM5A` = `9,792` PSD blocks, zero coefficient rounding, `244/244` independent arbitrary-precision integer replay `0` mismatches):
    `8c5e6a00140d17f509f9eb4adc2edce1705cb0db0241b99de7c52e3279819721`
- Zero-Float 672-Byte `OMSC01` Capsule (`paper/su3_mm_osrp_gap_m5.omp`) — 3-Node Bit-Exact SHA-256 across MacBook (`a64macos`), Spark Grace (`aarch64`), and Pi 5 `hub` (`aarch64`):
  - Capsule `.omp` (672 B): `be69318f0337eb1a6b1d975c976d9c5cedcf2085cdda63d2872eea740fd07589`
  - Witness `.out`: `2cb13b51d3f2e6c4f0f122723baa3c8b891ff9fb04dfd373856fb6b9fff5dc79`
- Verbatim `omega-inspector verify-capsule --json`:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0xbcbee858fc53614e","root_digest":"0xcb41a06249778482"}`
- Internal capsule negative controls (`src/omsci_su3_mm_osrp_gap_m5.om`): `6/6 PASS` (`rc=61..66`) + `3/3` live integer certificate tamper rejections (`\beta=1.31` `P3_hi`, `\beta=1.31` `C_0x`, `\beta=6.00` `SysM5B` 116-block `bg4/by4`) + Stage 0 algebra / `W_s` deltoid SOS / `G_HV < 860/100000` / `U^{(0)}, Y^{(0)}` / `bg4` `2.5616` / periodic-$14^4$ torus audit (`offset7=0/6, offset4_nc=PASS`).
- External 1-bit tamper control (`src/omsci_su3_mm_osrp_gap_m5_publish.om`): payload byte `192` flipped (`b[192] ^= 1`) -> `TAMPER_RC=61`, `TAMPER_BYTES=0`.
- Publisher 2-node bit-exact parity (`MacBook a64macos == Spark Grace aarch64`):
  - `paper/su3_mm_osrp_gap_m5.tex`: `a61ad0e0ecbef465605c81d820f66ff303276e853b3307094fb4882a7868eb3d`
  - `paper/su3_mm_osrp_gap_m5.zenodo.json`: `69043ccfdadc5f86e4f9ba3573f385b7690b9a209e99225b6ac680858b59b4af` (`jq empty` `JQ=PASS`)
  - `paper/su3_mm_osrp_gap_m5.cff`: `149eb2852b4c053a80f4d3514dc1a5b4a5d52d0fafdf81e354026b49fda3c38b`
  - `paper/su3_mm_osrp_gap_m5.pdf`: `5289a6ee300d186bcb91830a160e6d4b5566d0ecc25004010ea9bbaa7e0f77b4`
- Solo-author voice gate: `PLURAL_TEX=0`, `PLURAL_ZEN=0`; `tectonic` layout gate: `TECTONIC_RC=0`, `OVERFULL_HBOX=0`.

## 3. Unconditional Periodic Even Torus $(2M)^4$ & $L=\infty$ Bounds (`0` MC Violations)
Domain Hardening Summary (explicitly recorded in abstract, Section 1, and `neg_ctrl_01..18`):
- **Zero-Twist 4-Plaquette 3D-Prism `bg4/by4` vs. Naive `bg6`:** Rejects naive 6-face cube `bg6` (`R_corn = -0.012238 ≠ 0`, `neg_ctrl_02`); uses ONLY exact zero-twist 4-face 3D-prism PSD blocks `bg4` (`6x6`) & `by4` (`2x2`), proving `R_{0,0} ≤ 2.5616 M_0` (`thm_04`) and breaking the `0.80` barrier at $\beta = 6.00$ (`P_3(6.00) ≤ 0.787956 < 0.80`, `E[1 - P_3] ≥ 0.212044 > 0.20`, `thm_25`).
- **Strict 2-State Pointwise Worst-Case-Path Recursion:** Replaces path-averaging (`4/625 < 1/5` at Depth 4, `neg_ctrl_15`) with explicit pointwise `clean` vs `hit1` worst-case transitions across `d = 1..5`, full-prefix leaf accounting (`Depth-2: 148/6972/2688/192`; `Depth-3: 1092/112/1728/192/174940/65824/6112`), and exact `R_{0,0}` Step-2 (`0/25` `r_i`-hits, `121/125` clean triples, `thm_07`).
- **Exact Deltoid SOS `W_s` + Degree-2 Poisson `U^{(0)}, Y^{(0)}` + Finite-Torus `t=6` Hölder:** 7-block Deltoid Putinar SOS for `W_s` (`G_{HV} < 860/100000`, `thm_02`), exact `U^{(0)}/Y^{(0)}` `R_{0,1}/R_{0,2}` box blocks in `SysM5A` (`thm_03`), 3-step Cauchy–Schwarz finite-torus OS-RP Hölder `G(1)^6 ≤ G(0)^5 G(6)` (`thm_05`), and `14^4` offset-7 disjointness (`thm_07`) + `8x8`/`6x6` Sherman–Morrison Gram contraction (`thm_06`).

| $\beta$ | $P_{3,\mathrm{lo}}$ | Live Spark MC | $P_{3,\mathrm{hi}}$ | $W_{2\times 1,\mathrm{hi}}$ | $\chi_{8,\mathrm{hi}}$ | $r_2$ ($t=2$) | $r_4$ ($t=4$) | $r_6$ ($t=6$) | $r_{y6}$ ($t=6$) | Gram $q$ | Status (Both $(2M)^4$ & $L=\infty$) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0.50 | 0.028512 | 0.029010 | 0.029353 | 0.011007 | 0.017588 | 0.0632 | 0.1095 | 0.1807 | 0.1539 | 8x8: 0.2276 | GAP_T4 ($a m_{\mathrm{eff}} > 2.7614$, MC PASS) |
| 0.70 | 0.039326 | 0.041232 | 0.042932 | 0.022539 | 0.044088 | 0.1101 | 0.1849 | 0.2561 | 0.2423 | 8x8: 0.3227 | GAP_T4 (`+6.7%` past #387, MC PASS) |
| 0.90 | 0.047713 | — | 0.059703 | 0.040299 | 0.100313 | 0.1931 | 0.3002 | 0.3783 | 0.3764 | 8x8: 0.4773 | GAP_T4 ($a m_{\mathrm{eff}} > 1.6445$) |
| 1.00 | 0.049226 | 0.060278 | 0.070960 | 0.053220 | 0.152213 | 0.2639 | 0.3836 | 0.4641 | 0.4679 | 8x8: 0.5927 | GAP_T4 (`8x8` Gram, $a m_{\mathrm{eff}} > 1.3321$, MC PASS) |
| 1.10 | 0.046134 | — | 0.087120 | 0.071874 | 0.239182 | 0.3780 | 0.4978 | 0.5734 | 0.5860 | 8x8: 0.7545 | GAP_T4 (`8x8` Gram, $a m_{\mathrm{eff}} > 0.9728$) |
| 1.15 | 0.041623 | — | 0.099857 | 0.086126 | 0.310815 | 0.4710 | 0.5770 | 0.6437 | 0.6637 | 8x8: 0.8786 | GAP_T4 (`6/6` `8x8` Gram, $a m_{\mathrm{eff}} > 0.7528$) |
| 1.20 | 0.042704 | — | 0.114148 | 0.102733 | 0.400085 | 0.5947 | 0.6708 | 0.7225 | 0.7540 | 6x6: 0.9774 | GAP_T4 (`6x6` Gram `+0.20` past M4!) |
| 1.22 | 0.042898 | — | 0.125166 | 0.114527 | 0.464171 | 0.6814 | 0.7284 | 0.7680 | — | — | GAP_T4 ($a m_{\mathrm{eff}} > 0.3836$) |
| 1.25 | 0.043377 | — | 0.140142 | 0.131383 | 0.561573 | 0.8445 | 0.8263 | 0.8422 | — | — | GAP_T4 ($a m_{\mathrm{eff}} > 0.1907$) |
| 1.30 | 0.044349 | — | 0.165555 | 0.161416 | 0.734539 | 1.1112 (ub) | 0.9744 | 0.9512 | — | — | GAP_T4 (`10/10` direct $t=4$, $a m_{\mathrm{eff}} > 0.0500$) |
| 1.31 | 0.044341 | — | 0.183507 | 0.180296 | 0.853462 | 1.2091 (ub) | 1.0246 (ub) | 0.9868 | — | — | GAP_T6 (`11/11` direct $t=6$, `+99.7%` past #387, $a m_{\mathrm{eff}} > 0.0132$) |
| 1.32 | 0.044543 | — | 0.193413 | 0.191479 | 0.922501 | 1.2707 (ub) | 1.0563 (ub) | 1.0095 (ub) | — | — | UNDECIDED (`OPEN_132`, `UNDECIDED_UPPER_BOUND_GT_1`, `neg_ctrl_08`) |
| 1.50 | 0.048350 | 0.093536 | 0.329777 | 0.329787 | 1.122605 | — | — | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692), [Paper #412](https://doi.org/10.5281/zenodo.24886254)) |
| 2.00 | 0.058946 | 0.128832 | 0.441645 | 0.441658 | 1.739710 | — | — | — | — | — | Canyon MC PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 2.80 | 0.076607 | 0.189181 | 0.571764 | 0.571765 | 2.665975 | — | — | — | — | — | Canyon MC PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 4.00 | 0.100288 | 0.290468 | 0.688491 | 0.688505 | 3.751790 | — | — | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692), [Paper #412](https://doi.org/10.5281/zenodo.24886254)) |
| 5.70 | 0.127956 | 0.549134 | 0.777209 | 0.777209 | 4.768231 | — | — | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692), [Paper #412](https://doi.org/10.5281/zenodo.24886254)) |
| 6.00 | 0.132020 | 0.593700 | 0.787956 | 0.787959 | 4.902992 | — | — | — | — | — | Torus $\beta=6.0 < 0.80$ ($\mathbb{E}[1-P_3] \ge 0.212044 > 0.20$, MC PASS) |

Cross-cited live Zenodo program DOIs (verified HTTP `200` via `receipt-lint-cli.js urls`):
- [Paper #424](https://doi.org/10.5281/zenodo.24890086) (direct predecessor Milestone 4, `continues`)
- [Paper #398](https://doi.org/10.5281/zenodo.24884642) (Milestone 3 bootstrap)
- [Paper #390](https://doi.org/10.5281/zenodo.24882700) (Milestone 2 bootstrap)
- [Paper #388](https://doi.org/10.5281/zenodo.24879616) (Milestone 1 infinite-volume bootstrap)
- [Paper #404](https://doi.org/10.5281/zenodo.24885130) (Exact finite-$N=3$ dual-SOS bridge)
- [Paper #387](https://doi.org/10.5281/zenodo.24876950) ($\beta = 0.6560$ strong-coupling polymer ceiling)
- [Paper #392](https://doi.org/10.5281/zenodo.24882894) ($\beta = 0.451$ Mathlib full-Hilbert spectral gap)
- [Paper #411](https://doi.org/10.5281/zenodo.24886182) (4D $SU(3)$ Wilson mass-gap / crossover synthesis)
- [Paper #412](https://doi.org/10.5281/zenodo.24886254) (Live 4D Spark MC cross-checks)
- [Paper #414](https://doi.org/10.5281/zenodo.24886895) (Foundational Balaban UV collapse)
- [Paper #425](https://doi.org/10.5281/zenodo.24890190) (Pure-Wilson $\beta=0.6990$ cluster breakthrough)
- [Paper #427](https://doi.org/10.5281/zenodo.24890312) (Balaban sub-1k UV collapse)
- [Paper #428](https://doi.org/10.5281/zenodo.24890345) (Mathlib Milestone 3 bridge)
- [Paper #376](https://doi.org/10.5281/zenodo.24865692) (Live 4D Spark MC cross-checks)
- [Paper #352](https://doi.org/10.5281/zenodo.24853198) (Live 4D Spark MC cross-checks)

## 4. Dual-Kernel Standalone Zero-Mathlib Lean 4 (`4.36.0` & `4.32.0`) Formal Proof Metadata
Verified on DGX Spark (`128 GB` RAM) across TWO independent Lean 4 kernels — **Spark Lean `4.36.0`** (`SPARK_436_RC=0`, `0` errors, `0` warnings, `5:41.86` wall / `426.85s` user, measured peak RSS `7,192,068 KB` = `6.86 GiB` via `/usr/bin/time -v`, `#print axioms` SHA-256 `c404b7f5c0cdb731f92879cc84b27d09aade0ac1e395f68a29d77ea9b832e1ee`) and **Spark Lean `4.32.0`** (`SPARK_432_RC=0`, `0` errors, `0` warnings, `5:21.62` wall / `449.70s` user, measured peak RSS `9,266,032 KB` = `8.84 GiB` via `/usr/bin/time -v`, `#print axioms` SHA-256 `5344db4c83bc6cbfca93f64dd01d9cb5edc7c792b631095822b5f6b1d8b2e82f`, `0 sorry`, `0 native_decide`) — across all `45/45` `#print axioms` theorems (`27` positive `thm_01..27` + `18` `neg_ctrl_01..18`, `0 sorry`, `0 native_decide`, strictly standard core axioms only: `14/45 []`, `4/45 [propext]`, `4/45 [propext, Quot.sound]`, `23/45 [propext, Classical.choice, Quot.sound]` on `4.36.0`). Local Apple Silicon MacBook Lean `4.32.2` is honestly marked `NOT_RUN (exceeds 8 GB MacBook 1.5 GiB RSS safety ceiling; measured Spark peak RSS is 6.86 GiB on 4.36.0 and 8.84 GiB on 4.32.0 across all 244 full exact integer Cholesky certificates / 9,792 PSD blocks)`.

Honest Scope Boundary: This formalization proves exact Zero-Diagonal-RP, Zero-`br1`, Zero-`bf1/bf2`, Zero-`R_corn=0`, strict 2-state worst-case-path Milestone 5 observable brackets across $\beta \in [0.50, 6.00]$ (holding identically on BOTH finite periodic even tori $(2M)^4$ — $2M \ge 4$ for `SysM5B`, $2M \ge 10$ for $t=4$, $2M \ge 14$ for $t=6$ and $8\times 8$/$6\times 6$ Gram — AND $L = \infty$, including the periodic-torus $\beta = 6.00$ ceiling $P_3(6.00) \le 0.787956 < 0.80$), strict fixed-$a$ direct $t=4$ contraction through $\beta = 1.30$, direct $t=6$ contraction through $\beta = 1.31$ (`+99.7%` past Paper `#387`'s $\beta = 0.6560$ polymer ceiling, ZERO Hankel fallback), and unconditional $8\times 8$ spatial-slice glueball Gram contraction through $\beta = 1.15$ plus $6\times 6$ Gram through $\beta = 1.20$. At $\beta = 1.32$, the upper estimates cross unity (`OPEN_132`, strictly `UNDECIDED_UPPER_BOUND_GT_1`, `neg_ctrl_08`). Finite-channel and $8\times 8$/$6\times 6$ spatial-slice Gram contraction remain strictly distinct from the full-Hilbert-space spectral edge $\Delta$ (`neg_ctrl_16`), and proving a strictly positive continuum mass gap in the Clay Millennium limit ($a \to 0$) remains OPEN (`neg_ctrl_18`).

```yaml
audit_metadata:
  compute_scope: CPU_ONLY
  lean_file: proofs/SU3MakeenkoMigdalGapM5Law.lean
  lean_sha256: 23328c1fcabf8ca99a6395cf43982cbe451ec984a9ac3d01ecce6cf6221ff160
  lean_versions_verified: ["Spark 4.36.0 (rc=0, peak_rss=6.86GiB)", "Spark 4.32.0 (rc=0, peak_rss=8.84GiB)", "MacBook 4.32.2 (NOT_RUN: 6.86-8.84 GiB peak RSS exceeds 8GB-MacBook 1.5 GiB safety ceiling)"]
  theorem_count: 45
  positive_theorem_count: 27
  negative_control_count: 18
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (18/18 Lean 4 broken-model controls + 3/3 live capsule integer-cert tamper rejections + 6/6 OMSC01 capsule guards rc=61..66 + external 1-bit payload tamper rc=61 0 B)
  broken_model_controls:
    - { name: "neg_ctrl_01_torus_br1_counterexample_balaban_lean", refuted: true }
    - { name: "neg_ctrl_02_naive_bg6_rcorn_zero_shortcut_refuted", refuted: true }
    - { name: "neg_ctrl_03_schur_25_b1_shortcut_fails", refuted: true }
    - { name: "neg_ctrl_04_bf1_wfold8_small_beta_obstruction", refuted: true }
    - { name: "neg_ctrl_05_periodic_10x4_offset4_collision", refuted: true }
    - { name: "neg_ctrl_06_periodic_14x4_offset4_collision", refuted: true }
    - { name: "neg_ctrl_07_diag_rp_glide_reflection_obstruction", refuted: true }
    - { name: "neg_ctrl_08_open_132_undecided_cutoff", refuted: true }
    - { name: "neg_ctrl_09_beta_131_cert_tamper_fails", refuted: true }
    - { name: "neg_ctrl_10_beta_600_bg4_by4_cert_tamper_fails", refuted: true }
    - { name: "neg_ctrl_11_beta_131_tightening_below_cert_fails", refuted: true }
    - { name: "neg_ctrl_12_beta_600_tightening_below_cert_fails", refuted: true }
    - { name: "neg_ctrl_13_sherman_morrison_8x8_rho_1_7_sharp", refuted: true }
    - { name: "neg_ctrl_14_sherman_morrison_6x6_rho_1_5_sharp", refuted: true }
    - { name: "neg_ctrl_15_worst_path_2state_vs_path_average_refutation", refuted: true }
    - { name: "neg_ctrl_16_finite_gram_8x8_not_full_hilbert_gap", refuted: true }
    - { name: "neg_ctrl_17_traceless_quartic_fails_non_traceless", refuted: true }
    - { name: "neg_ctrl_18_fixed_a_does_not_imply_clay_continuum", refuted: true }
```
