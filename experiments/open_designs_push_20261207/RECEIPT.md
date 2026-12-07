# Open-Design & TSPLIB ATSP CPU-Only Push Receipt (`experiments/open_designs_atsp_push/`)

**Date:** 2026-12-07
**Hardware Scope:** CPU-ONLY — Apple Silicon MacBook (`a64macos`, 8 cores) + NVIDIA DGX Spark (`spark-b87b`, Grace `aarch64`, 20 cores, `nice -n 10`; **ZERO Spark GPU touch**).
**Purity:** 100% Pure Seeded Omega (`OM-2`, zero C, zero `.h`, zero `gcc`, zero CUDA, zero Wolfram) for all search colliders, TSPLIB parser/converter/verifier, and Butson full-matrix verifier, paired with standalone zero-Mathlib Lean 4.36.0 / 4.32.2 kernel proofs.

---

## 1. Executive Summary (What This Unlocks)

1. **Two Newly Discovered & Formally Certified Explicit Non-Kronecker 2-Circulant Butson Hadamard Matrices over $\mathbb{Z}[\zeta_6]$:**
   - **`BH(130, 6)`** ($n = 130 = 2 \times 65$, $H_6 = \langle 4 \rangle \le (\mathbb{Z}/65\mathbb{Z})^\times$, $13$ orbits, $12$ lag classes, parity-locked symmetric 2-circulant): discovered via exact exhaustive parity-locked Meet-in-the-Middle in `bh6_orbit_collider.om` (`Mode 3`), verified across all **$16{,}900$** ($130 \times 130$) exact $\mathbb{Z}[\zeta_6]$ Gram entries in `verify_bh130_bh182_6.om` (bit-exact MacBook == Spark parity) and proved universally for all $16{,}900$ entries in standalone zero-Mathlib Lean 4 (`ButsonBH130BH182Law.lean`).
   - **`BH(182, 6)`** ($n = 182 = 2 \times 91$, 2-generator subgroup $H_{12} = \langle 3, 10 \rangle \le (\mathbb{Z}/91\mathbb{Z})^\times$, $10$ orbits, $9$ lag classes, mixed-parity symmetric 2-circulant): discovered via exact exhaustive full-$\mathbb{Z}_6$ Meet-in-the-Middle (`Mode 1`), verified across all **$33{,}124$** ($182 \times 182$) exact $\mathbb{Z}[\zeta_6]$ Gram entries in `verify_bh130_bh182_6.om` and proved universally in Lean 4 (`ButsonBH130BH182Law.lean`).
   - **Honest Literature Scope:** Kronecker products $\mathrm{BH}(10,6)\otimes \mathrm{BH}(13,6)$ and $\mathrm{BH}(14,6)\otimes \mathrm{BH}(13,6)$ already exist in the literature; our witnesses are brand-new **explicit non-Kronecker 2-circulant constructions** (matching the non-Kronecker 2-circulant line of `BH(242, 6)`, Zenodo `10.5281/zenodo.24765366`).
2. **Honest Exact Coverage on Open Even `BH(n, 6) < 100` (`BH(86, 6)` & `BH(94, 6)`) and Remaining 9 Open Legendre Lengths `< 200`:**
   - **Exhaustive MITM Nonexistence Certificates (`164` subgroups swept across $N = 86..254$):** Proved via exact overflow-free MITM (`bh6_orbit_collider.om`) that NO 2-circulant `BH(86, 6)` ($m = 43$) exists in full $\mathbb{Z}_6$ over $H_{21}, H_{14}, H_7, H_6$ (`ORB = 3, 4, 7, 8`) nor in parity-locked $\mathbb{Z}_6$ over $H_3 = \langle 6 \rangle$ (`ORB = 15`, `9,565,938` candidates, `1,595,349` norm-valid kept, `FOUND = 0`).
   - **Spark Grace Full-$\mathbb{Z}_6$ Tabu Push (`BH(86, 6)`, `BH(94, 6)`, `BH(106, 6)`, `BH(134, 6)`):** `16` parallel workers (`spark_bh_tabu_sweep.txt`): `BH(86, 6)` over $H_3$ reached `BEST_E = 12` (two unit-norm lag classes from zero across `1,000,000` total steps / `240` restarts), `BH(86, 6)` over $H_2$ reached `BEST_E = 30`, `BH(94, 6)` over $H_2$ reached `BEST_E = 46`, `BH(106, 6)` over $H_4$ reached `BEST_E = 24`, `BH(134, 6)` over $H_6$ reached `BEST_E = 24`. **Both `BH(86, 6)` and `BH(94, 6)` remain honestly OPEN.**
   - **Spark Grace Open Legendre Pair `< 200` Sweep (`12` parallel workers, `spark_legendre_sweep.txt`):** Note that after `l = 195` (`10.5281/zenodo.24803808`), the 9 open odd lengths `< 200` are `{115, 145, 159, 161, 169, 175, 177, 185, 187}` (`147` was solved in prior literature). On `l = 115`, our 2-stage `M = 23` compression-decompression PT worker (`lp_decomp_pt`, seed `501`, `60` trials × `8,000` PT iters) reached a new best energy **`GLOB_BEST = 544`** (improving prior `576` in `experiments/beyond_math_legendre/mac_decomp_res.txt`); `l = 187` reached `BEST_E = 704` (`lp_char_tabu`, `G1 = 32`); `l = 145` reached `BEST_OBJ = 1568`; `l = 169` reached `GLOB_BEST = 1632`. **All 9 remaining Legendre lengths `< 200` remain honestly OPEN.**
3. **Genuine Public TSPLIB95 Exact Asymmetric TSP Benchmark (Paper `10.5281/zenodo.24860366`):**
   - Downloaded and dual-mirror-verified (bit-exact SHA-256 match between `rhgrant10/tsplib95` and `pdrozdowski/TSPLib.Net`) **12 authentic TSPLIB95 `.atsp` instances**: `br17`, `ftv33`, `ftv35`, `ftv38`, `p43`, `ftv44`, `ftv47`, `ry48p`, `ft53`, `ftv55`, `ftv64`, `ft70`.
   - Ran the unmodified frozen pure-OM-2 exact solver `v29_atsp64_solver.om` (`AT_EXACT_OP_CAP = 50,000,000`, `MAX_N = 64`) end-to-end with pure-OM-2 `tsplib_verify.om` on **all 10 instances with $n \le 64$**:
     - **Frozen `50M`-op budget:** `A6-ATSP64-Root` & `A6-ATSP64-Adaptive` solved **`7 / 10`** public TSPLIB95 instances to **100% provable exact optimality** (`br17=39`, `ftv33=1286`, `ftv35=1473`, `ftv38=1530`, `ftv44=1613`, `ftv47=1776`, `ftv55=1608`) in `39.7 ms – 545.3 ms` on MacBook (`90.4 ms – 872.9 ms` on Spark), beating baseline Carpaneto–Toth `A0-CT` (**`4 / 10`** solved; failed on `br17`, `ftv47`, `ftv55`) and `A3-adaptive` (**`6 / 10`** solved; failed on `ftv55`) with up to **`48.3×` fewer search nodes** (`ftv35`: `5,456 -> 113`) and **`43.1×` fewer nodes** (`ftv44`: `5,512 -> 128`).
     - **Extended `500M`-op budget (`tsplib_ft53_500m.txt`):** **`ft53`** ($n = 53$, `OPT = 6905`) ALSO closes to exact optimality in `910.5 ms` (`3,655` nodes, `61.8M` ops, bringing exact solves to **`8 / 10`**!).
     - **Bit-exact MacBook == DGX Spark SHA-256 parity:** `tsplib_pure_om_mac.txt` == `tsplib_pure_om_spark.txt` (`SHA-256 e9b54eb6edce89d2ed980c4d3f9ae7d27ab3497b84f28571a61ae51f1ef8e5c1`) across all 40 runs, `7/7` positive tour verifications, and `21/21` (`3/3` × `7`) broken-tour negative controls (`+ 3/3` on `ft53` = `24/24` negative controls caught!).
     - **Honest Limits:** `p43` ($n=43$, AP gap `5472`) and `ry48p` ($n=48$, AP gap `1905`) reach `BUDGET_EXHAUSTED` at `50M` and `500M` ops; `ftv64` ($n=65$) and `ft70` ($n=70$) exceed `MAX_N = 64` (`OUT_OF_RANGE_N_GT_64`).

---

## 2. Pure-OM-2 Static Audit (`omega-inspector scan --strict --json`)

| Source File | Verdict | `rc` | Functions | `max_regs` | `reg_over` | `spill_regs` | `unbounded_while` | `call_cycles` |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| `bh6_orbit_collider.om` | `CLEAN` | `0` | `48` | `13` | `0` | `0` | `0` | `0` |
| `verify_bh130_bh182_6.om` | `CLEAN` | `0` | `15` | `10` | `0` | `0` | `0` | `0` |
| `tsplib_verify.om` | `CLEAN` | `0` | `18` | `13` | `0` | `0` | `0` | `0` |

---

## 3. Formal Lean 4 Verification Receipt (`ButsonBH130BH182Law.lean`)

- **File:** `experiments/open_designs_atsp_push/ButsonBH130BH182Law.lean` (standalone zero-Mathlib Lean 4)
- **Toolchains Verified (`rc = 0`, 0 errors, 0 warnings):**
  - MacBook Apple Silicon Lean `4.36.0` (`5.258 s`, `lean436_mac_axioms.txt`)
  - MacBook Apple Silicon Lean `4.32.2` (`8.908 s`, `lean432_mac_axioms.txt`)
  - DGX Spark Grace `aarch64` Lean `4.36.0` (`lean436_spark_axioms.txt`, **0 byte diffs** vs MacBook Lean `4.36.0`)
- sorry_count: 0
- native_decide_count: 0
- axioms: [propext, Classical.choice, Quot.sound]
- Axiom breakdown: `8/17` audited declarations are completely axiom-free (`[]`, including `bh130_12_reps_paf_zero`, `bh182_9_reps_paf_zero`, and all `6/6` negative controls); `9/17` universal theorems depend only on `[propext, Classical.choice, Quot.sound]`.
- **Key Proved Theorems:**
  - `bh2c_full_4m2_hadamard`: universal all-$4m^2$-entries 2-circulant Hadamard unitarity for arbitrary $m > 0$.
  - `bh2c_orbit_collapse_all_m`: universal cyclotomic-coset PAF orbit collapse for arbitrary coprime multiplier $g \bmod m$.
  - `bh130_6_full_130x130_hadamard`: complete $130 \times 130$ ($16{,}900$-entry) exact $\mathbb{Z}[\zeta_6]$ Hadamard unitarity of `BH(130, 6)`.
  - `bh182_6_full_182x182_hadamard`: complete $182 \times 182$ ($33{,}124$-entry) exact $\mathbb{Z}[\zeta_6]$ Hadamard unitarity of `BH(182, 6)`.
- **`broken_model_controls` (`6/6` refuted `REFUTED_AS_EXPECTED`, all axiom-free `[]`):**
  1. `neg_ctrl_1_bh130_a_flip_refuted`: 1-entry phase flip on `a130Fn[1]` breaks PAF at lag 1 (`refuted: true`).
  2. `neg_ctrl_2_bh130_b_flip_refuted`: 1-entry phase flip on `b130Fn[1]` breaks PAF at lag 1 (`refuted: true`).
  3. `neg_ctrl_3_bh182_a_flip_refuted`: 1-entry phase flip on `a182Fn[1]` breaks PAF at lag 1 (`refuted: true`).
  4. `neg_ctrl_4_bh182_b_flip_refuted`: 1-entry phase flip on `b182Fn[1]` breaks PAF at lag 1 (`refuted: true`).
  5. `neg_ctrl_5_wrong_generator_refuted`: wrong multiplier `g = 2` breaks orbit invariance on both witnesses (`refuted: true`).
  6. `neg_ctrl_6_bh130_wrong_sign_refuted`: replacing `-B^dagger` with `+B^dagger` breaks cross-block orthogonality (`refuted: true`).

---

## 4. Public TSPLIB95 Exact ATSP Head-to-Head Table (`v29_atsp64_solver.om`, Frozen `50M`-op Cap)

| TSPLIB95 Instance | $n$ | Known OPT | `A0-CT` (Nodes / Mac ms / Spark ms) | `A3-adaptive` (Nodes / Mac ms / Spark ms) | **`A6-ATSP64-Root`** (OPT / Nodes / Mac ms / Spark ms) | **`A6-ATSP64-Adaptive`** (OPT / Nodes / `v20p` / Mac ms / Spark ms) | `tsplib_verify` + `3/3` Neg-Ctrl |
|---|---:|---:|---|---|---|---|---|
| `br17` (`+1` shift) | 17 | **39** | FAIL (`112,471` / `724.7` / `1064.7`) | **39** (`26,691` / `411.9` / `489.1`) | **39** (`26,691` / `423.7` / `556.5`) | **39** (`8,182` / `499` / `511.4` / `584.0`) | **PASS** (`swap=49`, `3/3`) |
| `ftv33` | 34 | **1286** | **1286** (`12,637` / `469.5` / `652.7`) | **1286** (`1,779` / `177.2` / `240.5`) | **1286** (`1,181` / `131.6` / `351.5`) | **1286** (`1,120` / `19` / `231.4` / `286.2`) | **PASS** (`swap=1364`, `3/3`) |
| `ftv35` | 36 | **1473** | **1473** (`5,456` / `230.6` / `291.5`) | **1473** (`583` / `68.6` / `86.0`) | **1473** (`155` / `42.2` / `228.5`) | **1473** (`113` / `8` / `102.8` / `233.1`) | **PASS** (`swap=1499`, `3/3`) |
| `ftv38` | 39 | **1530** | **1530** (`2,836` / `163.1` / `184.8`) | **1530** (`452` / `58.3` / `72.5`) | **1530** (`185` / `39.7` / `91.5`) | **1530** (`134` / `14` / `106.8` / `90.4`) | **PASS** (`swap=1608`, `3/3`) |
| `p43` (`+1` shift) | 43 | 5620 | CAP (`5,528`, `ub0=5684`) | CAP (`7,244`, `ub0=5684`) | CAP (`5,699`, **`ub0=5624`**) | CAP (`3,268` / `159`, **`ub0=5624`**) | `BUDGET_EXHAUSTED` (`lb0=148`) |
| `ftv44` | 45 | **1613** | **1613** (`5,512` / `306.4` / `434.4`) | **1613** (`912` / `116.7` / `148.0`) | **1613** (`454` / `81.1` / `97.4`) | **1613** (`128` / `5` / `86.4` / `115.3`) | **PASS** (`swap=1693`, `3/3`) |
| `ftv47` | 48 | **1776** | FAIL (`8,111` / `610.8` / `838.9`) | **1776** (`2,124` / `307.5` / `324.2`) | **1776** (`947` / `163.1` / `136.7`) | **1776** (`437` / `22` / `239.1` / `318.2`) | **PASS** (`swap=1922`, `3/3`) |
| `ry48p` | 48 | 14422 | CAP (`7,545`, `ub0=15575`) | CAP (`4,037`, `ub0=15575`) | CAP (`3,949`, `ub0=14859`) | CAP (`2,549` / `170`, `ub0=14859`) | `BUDGET_EXHAUSTED` (`lb0=12517`) |
| `ft53` | 53 | **6905** | CAP (`4,187`) | CAP (`3,205`) | CAP@50M (**`6905`** @500M: `3,655` nd, `910.5 ms`) | CAP@50M (**`6905`** @500M: `3,497` nd, `52` `v20p`, `1273.9 ms`) | **PASS @500M** (`swap=7137`, `3/3`) |
| `ftv55` | 56 | **1608** | FAIL (`6,172` / `569.9` / `816.4`) | FAIL (`3,902` / `527.2` / `432.7`) | **1608** (`2,004` / `357.8` / `513.7`) | **1608** (`1,681` / `48` / `545.3` / `872.9`) | **PASS** (`swap=1681`, `3/3`) |
| `ftv64` | 65 | 1839 | `OUT_OF_RANGE` (`n > 64`) | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `OUT_OF_RANGE` | Archived & dual-mirror verified |
| `ft70` | 70 | 38673 | `OUT_OF_RANGE` (`n > 64`) | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `OUT_OF_RANGE` | Archived & dual-mirror verified |

---

## 5. Cross-Host Bit-Exact SHA-256 Parity Receipts (`MacBook a64macos == DGX Spark aarch64`)

- `verify_bh130_bh182_mac.txt` == `verify_bh130_bh182_spark.txt`: `a18d37a1197450d0e946992f3fe1b97b56d8d9b72a2bd4a75c409286dd596df1`
- `tsplib_pure_om_mac.txt` == `tsplib_pure_om_spark.txt`: `e9b54eb6edce89d2ed980c4d3f9ae7d27ab3497b84f28571a61ae51f1ef8e5c1`
- `lean436_mac_axioms.txt` == `lean436_spark_axioms.txt`: bit-exact `0` diffs across all 17 `#print axioms` declarations.
