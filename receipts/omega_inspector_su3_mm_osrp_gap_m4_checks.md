# Omega Inspector Static, Dual-Kernel Lean 4 & 3-Node Capsule Receipts — `su3_mm_osrp_gap_m4`

Compute Scope: `CPU_ONLY` (pure seeded `OM-2` SDP/SOS solver, zero-float `OMSC01` capsule witness & fail-closed publisher + standalone zero-Mathlib Lean 4; zero GPU/VFIO execution in this paper).

Zero-Wolfram pure-Omega verification receipts via `~/.local/bin/omega-inspector`:

## 1. Static Audit (`omega-inspector scan --strict --json`, `rc=0 CLEAN` on all 3 `.om` files)
- `src/su3_mm_osrp_gap_m4.om` (SHA-256 `3ac3ab7765e5fcc7d8ca0ab2f55d3ec6a1713d6c37e19c0099084aaab9a4e9e1`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":219,"edges":464,"max_regs":20,"reg_warn":13,"reg_over":0,"spill_regs":2,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_mm_osrp_gap_m4.om` (SHA-256 `906dd5c06a886eaa427583e68c90e693c4d906f7ef8a66e5cab0134fec867209`, zero floats):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":96,"edges":170,"max_regs":15,"reg_warn":2,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`
- `src/omsci_su3_mm_osrp_gap_m4_publish.om` (SHA-256 `0f5bbf2ee7178263ae4276bc475d2a4e7ac3e71ead98cfc89f0e753d85193826`, zero floats):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":18,"edges":30,"max_regs":11,"reg_warn":0,"reg_over":0,"spill_regs":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":0,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0,"err16_syntax":0,"err11_ambig":0,"err9_params":0,"err25_target":0}`

## 2. 3-Node Bit-Exact Execution & 672-Byte `OMSC01` Capsule Audit
- Full Pure-`OM-2` Zero-Diagonal-RP Zero-`br1` Zero-`bf1/bf2` Periodic-Torus $(2M)^4$ & $L=\infty$ SDP/SOS Solver (`src/su3_mm_osrp_gap_m4.om`) — 3-Node Bit-Exact SHA-256 across Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`):
  - Summary stdout (`20/20` couplings `pd=1`, `12/12` direct $t=1,2$ to $\beta=1.26$, $t=2$ + OS-RP Hankel at $\beta=1.27$, `10/10` Depth-2 $t=4$ to $\beta=1.22$, `6x6` Gram to $\beta=1.00$, `5x5` at $1.05$, `3x3` at $1.10$, $\beta=6.00$ $P_3 \le 0.826487 < 0.8265$, `9/9` live MC enclosed with `0` violations):
    `5969cc8f94c65801b3d922b6af22ae15f974756a0b3d09a62009cb7a9e446988`
  - All `374/374` extracted exact integer Cholesky dual SOS certificates (`12,242` PSD blocks, zero coefficient rounding, `374/374` independent arbitrary-precision integer replay `0` mismatches):
    `ea9e326dffd2068fb63d0559dec39ace8d7ed13e71c04fb9249dfc2a6c5f1539`
- Zero-Float 672-Byte `OMSC01` Capsule (`paper/su3_mm_osrp_gap_m4.omp`) — 3-Node Bit-Exact SHA-256 across MacBook (`a64macos`), Spark Grace (`aarch64`), and Pi 5 `hub` (`aarch64`):
  - Capsule `.omp` (672 B): `a84d02b85141e56245a4a82783763a18f08b5f41ba6ecaa09e9241682014345e`
  - Witness `.out`: `e3d4409c45596d95cd60bf65771543bdda1d2f14bb61eb014927de09a6231b54`
- Verbatim `omega-inspector verify-capsule --json`:
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x5acf1cfcc76f7c63","root_digest":"0x8785e910c98a0d12"}`
- Internal capsule negative controls (`src/omsci_su3_mm_osrp_gap_m4.om`): `6/6 PASS` (`rc=61..66`) + `3/3` live integer certificate tamper rejections (`\beta=1.26` `t=1`, `\beta=1.27` `t=2`, `\beta=6.00` `SysM4B` 114-block) + Stage 0 algebra/SOS/periodic-$10^4$ torus audit (`offset5=0/15, offset4=4`).
- External 1-bit tamper control (`src/omsci_su3_mm_osrp_gap_m4_publish.om`): payload byte `192` flipped (`b[192] ^= 1`) -> `TAMPER_RC=61`, `TAMPER_BYTES=0`.
- Publisher 2-node bit-exact parity (`MacBook a64macos == Spark Grace aarch64`):
  - `paper/su3_mm_osrp_gap_m4.tex`: `783d1e85a3c7cd268717de2cd1e3976e328488a6679452b57677f9ea55a3012b`
  - `paper/su3_mm_osrp_gap_m4.zenodo.json`: `2c8b0e170beb15c58c951e550f227f646d9790d638baf70820c14c3e48b5a946` (`jq empty` `JQ=PASS`)
  - `paper/su3_mm_osrp_gap_m4.cff`: `babd33a4599be40236cce6feb94026f1f4aa0fa056c2c9d4345a0e98717a4def`
  - `paper/su3_mm_osrp_gap_m4.pdf`: `b1b6916133e226d081be13dc0b4af453346f7e1498a325ff58e40a8f3828f55d`
- Solo-author voice gate: `PLURAL_TEX=0`, `PLURAL_ZEN=0`; `tectonic` layout gate: `TECTONIC_RC=0`, `OVERFULL_HBOX=0`.

## 3. Unconditional Periodic Even Torus $(2M)^4$ & $L=\infty$ Bounds (`0` MC Violations)
Domain Hardening Clarification (explicitly recorded in abstract, Section 1, and `neg_ctrl_01..05`):
- **Paper `#398` `br1` ($R_{\mathrm{ext}} \succeq 0$):** holds on $L = \infty$ and open hypercubes $[-N, N]^4$ via $R_{\mathrm{orth}} \succeq 0$, but fails on finite periodic even tori $(2M)^4$ (exact counterexample $M_0 = 36, R_{\mathrm{opp}} = 4, R_{\mathrm{orth}} = -9 \Rightarrow R_{\mathrm{ext}} = -32 < 0$, proved in `neg_ctrl_01`). Milestone 4 replaces `br1` with the unconditionally valid pure-Gram inequality $M_0 + R_{\mathrm{ext}} \succeq 0$.
- **Paper `#390` `bf1/bf2` ($W_{\mathrm{fold8}} \le 3(C(1)+C_y(1))$):** fails at small $\beta$ because $W_{\mathrm{fold8}} = O(\beta^3) > O(\beta^4)$ (`neg_ctrl_03`). Eliminated from `SysM4B` alongside all four Diagonal-RP ($R_{\mathrm{diag}}$) blocks (`neg_ctrl_05`).
- **AM-GM & `25*B_1` Elimination:** replaced with exact $(1-\rho)p^2 \ge (1-\rho)(2mp - m^2)$ polynomial objective (`thm_09`) and exact $5 e_{k0c2} + 20 B_1$ (`neg_ctrl_02`).

| $\beta$ | $P_{3,\mathrm{lo}}$ | Live Spark MC | $P_{3,\mathrm{hi}}$ | $W_{2\times 1,\mathrm{hi}}$ | $\chi_{8,\mathrm{hi}}$ | $\rho_1$ ($t=1$) | $\rho_2$ ($t=2$) | $\rho_4$ ($t=4$) | $\rho_{y4}$ ($t=4$) | Gram $q$ | Status (Both $(2M)^4$ & $L=\infty$) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0.50 | 0.027639 | 0.029010 | 0.030230 | 0.011336 | 0.200455 | 0.0316 | 0.0286 | 0.0027 | 0.0028 | 6x6: 0.3032 | GAP PASS ($a m_{\mathrm{eff}} > 3.4546$, MC PASS) |
| 0.70 | 0.037297 | 0.041232 | 0.045302 | 0.023783 | 0.311766 | 0.0664 | 0.0581 | 0.0125 | 0.0145 | 6x6: 0.4601 | GAP PASS (`+6.7%` past #387, MC PASS) |
| 0.80 | 0.040942 | — | 0.054636 | 0.032782 | 0.380365 | 0.0922 | 0.0804 | 0.0270 | 0.0322 | 6x6: 0.5669 | GAP PASS ($a m_{\mathrm{eff}} > 2.3838$) |
| 0.90 | 0.043376 | — | 0.066669 | 0.045002 | 0.462137 | 0.1296 | 0.1128 | 0.0598 | 0.0735 | 6x6: 0.7130 | GAP PASS ($a m_{\mathrm{eff}} > 2.0433$) |
| 1.00 | 0.044178 | 0.060278 | 0.084389 | 0.063292 | 0.566373 | 0.1865 | 0.1619 | 0.1253 | 0.1669 | 6x6: 0.9311 | GAP PASS (`6x6` Gram, $a m_{\mathrm{eff}} > 1.6793$, MC PASS) |
| 1.05 | 0.044078 | — | 0.096842 | 0.076263 | 0.633126 | 0.2318 | 0.1999 | 0.1836 | 0.2583 | 5x5: 0.9659 | GAP PASS (`5x5` Gram, $a m_{\mathrm{eff}} > 1.4619$) |
| 1.10 | 0.043761 | — | 0.113518 | 0.093652 | 0.706901 | 0.3086 | 0.2665 | 0.3058 | 0.4424 | 3x3: 0.9689 | GAP PASS (`3x3` Gram, $a m_{\mathrm{eff}} > 1.1757$) |
| 1.15 | 0.041595 | — | 0.154804 | 0.133518 | 0.877740 | 0.4266 | 0.3741 | 0.5327 | — | — | GAP PASS (Depth-2 $t=4$, $a m_{\mathrm{eff}} > 0.8519$) |
| 1.20 | 0.042697 | — | 0.175731 | 0.158158 | 0.979218 | 0.5653 | 0.4959 | 0.7533 | — | — | GAP PASS (shatters #398 `OPEN_120`!) |
| 1.22 | 0.042866 | — | 0.201053 | 0.183963 | 1.087792 | 0.6967 | 0.6104 | 0.9266 | — | — | GAP PASS (`10/10` Depth-2 $t=4$!) |
| 1.25 | 0.043377 | — | 0.226007 | 0.211882 | 1.198669 | 0.9331 | 0.8295 | — | — | — | GAP PASS ($a m_{\mathrm{eff}} > 0.0692$) |
| 1.26 | 0.043525 | — | 0.235384 | 0.222437 | 1.239303 | 0.9790 | 0.8743 | — | — | — | GAP PASS (`12/12` direct $t=1$, $a m_{\mathrm{eff}} > 0.0212$) |
| 1.27 | 0.043688 | — | 0.242298 | 0.230789 | 1.280985 | — | 0.9958 | — | — | — | HANKEL PASS (`+93.6%` past #387, $a m_{\mathrm{eff}} > 0.0021$) |
| 1.28 | 0.043858 | — | 0.248373 | 0.238438 | 1.327158 | 1.2126 (ub) | 1.1041 (ub) | — | — | — | UNDECIDED (`OPEN_128`, `UNDECIDED_UPPER_BOUND_GT_1`, `neg_ctrl_06`) |
| 1.50 | 0.048354 | 0.093536 | 0.359870 | 0.359854 | 1.703190 | — | — | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692), [Paper #412](https://doi.org/10.5281/zenodo.24886254)) |
| 2.00 | 0.058951 | 0.128832 | 0.504359 | 0.504359 | 2.774503 | — | — | — | — | — | Canyon MC PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 2.80 | 0.076545 | 0.189181 | 0.635922 | 0.635928 | 4.008088 | — | — | — | — | — | Canyon MC PASS ([Paper #352](https://doi.org/10.5281/zenodo.24853198)) |
| 4.00 | 0.099159 | 0.290468 | 0.741573 | 0.741574 | 5.108677 | — | — | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692), [Paper #412](https://doi.org/10.5281/zenodo.24886254)) |
| 5.70 | 0.122669 | 0.549134 | 0.817486 | 0.817480 | 5.934017 | — | — | — | — | — | Canyon MC PASS ([Paper #376](https://doi.org/10.5281/zenodo.24865692), [Paper #412](https://doi.org/10.5281/zenodo.24886254)) |
| 6.00 | 0.125666 | 0.593700 | 0.826487 | 0.826478 | 6.034389 | — | — | — | — | — | Torus $\beta=6.0$ ceiling ($\mathbb{E}[1-P_3] \ge 0.173513 > 0.165$, MC PASS) |

Cross-cited program Zenodo DOIs (verbatim `spark/main` live records; note upstream `zenodo.org` outage at `2026-12-06 08:27Z–09:55Z` — `@pub-v2` will re-confirm `HTTP 200` on every URL before live minting):
- [Paper #398](https://doi.org/10.5281/zenodo.24884642) (direct predecessor Milestone 3, `continues`)
- [Paper #390](https://doi.org/10.5281/zenodo.24882700) (Milestone 2 bootstrap)
- [Paper #388](https://doi.org/10.5281/zenodo.24879616) (Milestone 1 infinite-volume bootstrap)
- [Paper #404](https://doi.org/10.5281/zenodo.24885130) (Exact finite-$N=3$ dual-SOS bridge)
- [Paper #387](https://doi.org/10.5281/zenodo.24876950) ($\beta = 0.6560$ strong-coupling polymer ceiling)
- [Paper #392](https://doi.org/10.5281/zenodo.24882894) ($\beta = 0.451$ Mathlib full-Hilbert spectral gap)
- [Paper #411](https://doi.org/10.5281/zenodo.24886182) (4D $SU(3)$ Wilson mass-gap / crossover synthesis)
- [Paper #412](https://doi.org/10.5281/zenodo.24886254) (Live 4D Spark MC cross-checks)
- [Paper #414](https://doi.org/10.5281/zenodo.24886895) (Foundational Balaban UV collapse)
- [Paper #376](https://doi.org/10.5281/zenodo.24865692) (Live 4D Spark MC cross-checks)
- [Paper #352](https://doi.org/10.5281/zenodo.24853198) (Live 4D Spark MC cross-checks)

## 4. Dual-Kernel Standalone Zero-Mathlib Lean 4 (`4.36.0` & `4.32.0`) Formal Proof Metadata
Verified on DGX Spark (`128 GB` RAM) across TWO independent Lean 4 kernels — **Spark Lean `4.36.0`** (`SPARK_LEAN_RC=0`, `0` errors, `0` warnings, `555.55s` wall / `678.87s` user, `#print axioms` SHA-256 `2d124d21c629b42b52db6f89a9a30df72ed130d5dd2266f29f87a9fafd522f39`) and **Spark Lean `4.32.0`** (`SPARK_LEAN432_RC=0`, `0` errors, `0` warnings, `400.73s` wall / `686.92s` user, measured peak RSS `14,575,940 KB` = `13.90 GiB` via `/usr/bin/time -v`, `#print axioms` SHA-256 `006c4aedcf6910d84eddc2103bee3580d9960f431341ad770c42ba389d19b562`, `0 sorry`, `0 native_decide`) — across all `47/47` `#print axioms` theorems (`31` positive `thm_01..31` + `16` `neg_ctrl_01..16`, `0 sorry`, `0 native_decide`, strictly standard core axioms only: `15/47 []`, `2/47 [propext]`, `5/47 [propext, Quot.sound]`, `25/47 [propext, Classical.choice, Quot.sound]` on `4.36.0`). Local Apple Silicon MacBook Lean `4.32.2` is honestly marked `NOT_RUN (exceeds 8 GB MacBook 1.5 GiB RSS safety ceiling; measured Spark peak RSS is 13.90 GiB across all 374 full exact integer Cholesky certificates / 12,242 PSD blocks)`.

Honest Scope Boundary: This formalization proves exact Zero-Diagonal-RP, Zero-`br1`, Zero-`bf1/bf2` Milestone 4 observable brackets across $\beta \in [0.50, 6.00]$ (holding identically on BOTH finite periodic even tori $(2M)^4$ — $2M \ge 4$ for `SysM4B`, $2M \ge 8$ for `SysM4A`, $2M \ge 10$ for $6\times 6$ Gram — AND $L = \infty$, including the periodic-torus $\beta = 6.00$ ceiling $P_3(6.00) \le 0.826487 < 0.8265$), strict fixed-$a$ $t=1,2$ contraction through $\beta = 1.26$ plus $t=2$ + finite-torus OS-RP Hankel contraction at $\beta = 1.27$ (`+93.6%` past Paper `#387`'s $\beta = 0.6560$ polymer ceiling), direct Depth-2 $t=4$ contraction through $\beta = 1.22$, and unconditional $6\times 6$ spatial-slice glueball Gram contraction through $\beta = 1.00$ ($5\times 5$ at $1.05$, $3\times 3$ at $1.10$). At $\beta = 1.28$, the upper estimates cross unity (`OPEN_128`, strictly `UNDECIDED_UPPER_BOUND_GT_1`, `neg_ctrl_06`). Finite-channel and $6\times 6$ spatial-slice Gram contraction remain strictly distinct from the full-Hilbert-space spectral edge $\Delta$ (`neg_ctrl_14`), and proving a strictly positive continuum mass gap in the Clay Millennium limit ($a \to 0$) remains OPEN (`neg_ctrl_16`).

```yaml
audit_metadata:
  compute_scope: CPU_ONLY
  lean_file: proofs/SU3MakeenkoMigdalGapM4Law.lean
  lean_sha256: 7c1ebe09ee47b204529d71fabf0e4700e127b3068747b5ffb72126c149b23dba
  lean_versions_verified: ["Spark 4.36.0 (rc=0)", "Spark 4.32.0 (rc=0, peak_rss=13.90GiB)", "MacBook 4.32.2 (NOT_RUN: 13.90 GiB peak RSS exceeds 8GB-MacBook 1.5 GiB safety ceiling)"]
  theorem_count: 47
  positive_theorem_count: 31
  negative_control_count: 16
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  negative_control: refuted (16/16 Lean 4 broken-model controls + 3/3 live capsule integer-cert tamper rejections + 6/6 OMSC01 capsule guards rc=61..66 + external 1-bit payload tamper rc=61 0 B)
  broken_model_controls:
    - { name: "neg_ctrl_01_torus_br1_counterexample_balaban_lean", refuted: true }
    - { name: "neg_ctrl_02_schur_25_b1_shortcut_fails", refuted: true }
    - { name: "neg_ctrl_03_bf1_wfold8_small_beta_obstruction", refuted: true }
    - { name: "neg_ctrl_04_periodic_10x4_offset4_collision", refuted: true }
    - { name: "neg_ctrl_05_diag_rp_glide_reflection_obstruction", refuted: true }
    - { name: "neg_ctrl_06_open_128_undecided_cutoff", refuted: true }
    - { name: "neg_ctrl_07_beta_127_cert_tamper_fails", refuted: true }
    - { name: "neg_ctrl_08_beta_600_cert_tamper_fails", refuted: true }
    - { name: "neg_ctrl_09_beta_126_tightening_below_cert_fails", refuted: true }
    - { name: "neg_ctrl_10_wsy_grad_bound_below_1_200_fails", refuted: true }
    - { name: "neg_ctrl_11_wk0_grad_bound_below_514_100000_fails", refuted: true }
    - { name: "neg_ctrl_12_ck2_below_214_10000_fails", refuted: true }
    - { name: "neg_ctrl_13_sherman_morrison_rho_1_5_sharp", refuted: true }
    - { name: "neg_ctrl_14_finite_gram_6x6_not_full_hilbert_gap", refuted: true }
    - { name: "neg_ctrl_15_traceless_quartic_fails_non_traceless", refuted: true }
    - { name: "neg_ctrl_16_fixed_a_does_not_imply_clay_continuum", refuted: true }
```
