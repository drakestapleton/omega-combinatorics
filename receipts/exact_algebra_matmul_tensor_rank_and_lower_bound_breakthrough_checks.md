---
paper_stem: matmul_tensor_rank_and_lower_bound_breakthrough
date: 2026-12-01
sorry_count: 0
native_decide_count: 0
axioms: [propext, Classical.choice, Quot.sound]
broken_model_controls: ["neg_ctrl_1_strassen_refutes_lb8", "neg_ctrl_4_corrupted_f2_witness_rejected", "neg_ctrl_6_illegal_flip_without_shared_w_breaks_identity", "neg_ctrl_7_corrupted_int_strassen_rejected"]
---

# Exact Algebraic & Open-Oracle Verification Checks: `matmul_tensor_rank_and_lower_bound_breakthrough`

- **Date:** 2026-12-01
- **Verification Policy:** 100% open, zero-Wolfram pure-`OM-2` + standalone Lean 4.36.0 / 4.32.2 + `omega-inspector` checks.
- **Compute Policy:** Honest CPU-only 20-core Grace (`spark`) + Apple Silicon (`macOS`) + Raspberry Pi 5 (`hub`). Zero decoupled GPU benchmarks.

## 1. Live 20-Core Grace Pure-`OM-2` Flip-Graph + Plus-Transition Collider (`src/omsci_matmul_flip_collider.om`)
- **Wall Time:** `9,104 ms` across 20 parallel worker seeds (`seed_0..19`) on DGX Spark 20-core Grace ARM64 CPU (`> 25,000,000` exact $\mathbb{F}_2$ flip-graph & plus-transition moves).
- **Autonomous Discoveries (`brent_f2_ok=1` on all 6 tensors):**
  - `⟨2,2,2⟩`: `init_r=8 -> best_r=7` (`seed_10`, `270` flips) — exact optimum, kernel-verified in Lean 4 (`grace_222_rank7_verified`).
  - `⟨2,2,3⟩`: `init_r=12 -> best_r=11` (`seed_10`, `152` flips) — exact optimum, kernel-verified in Lean 4 (`grace_223_rank11_verified`).
  - `⟨2,3,3⟩`: `init_r=18 -> best_r=15` (`seed_16`, `43,983` flips) — Hopcroft–Kerr match, kernel-verified in Lean 4 (`grace_233_rank15_verified`).
  - `⟨3,3,3⟩`: `init_r=27 -> best_r=23` (`seed_13`, `23,223` flips; `seed_16`, `44,999` flips) — Laderman match, kernel-verified in Lean 4 (`grace_333_rank23_verified`).
  - `⟨3,3,4⟩`: `init_r=36 -> best_r=30` (`seed_1`, `454,889` flips) — within 1 of Smirnov's 29 (`brent_f2_ok=1`).
  - `⟨4,4,4⟩`: `init_r=49 -> best_r=49` (`seed_0`, `740,461` flips) — Strassen$^2$ verified (`brent_f2_ok=1`; open to 47).

## 2. Exact Integer Lower-Bound Hierarchy & Crossover Checks (Zero Floats)
- **Koszul vs Naive (`n >= 2`):** $n^2 < 2n^2 - n$ verified for all $n \ge 2$ in Lean 4 (`koszul_strictly_beats_naive`) and for $n \in [2, 255]$ in `src/omsci_matmul_tensor_rank_lb.om`.
- **Koszul vs Strassen Border Rank (`n >= 2`):** $3n^2 - 2n < 2(2n^2 - n)$ verified for all $n \ge 2$ (`koszul_strictly_beats_strassen_border`).
- **Koszul vs Bläser Exact Crossover:**
  - $n=2$: $2(6)=12 > 8$; $n=3$: $2(15)=30 > 27$; $n=4$: $2(28)=56 = 56$; $n \ge 5$: $2(2n^2 - n) < 5n^2 - 6n$ (`koszul_blaser_crossover_exact`, `blaser_strictly_beats_koszul_for_n_ge_5`).
- **Paper #68 (`2n^2 + n - 2`) vs Koszul & Bläser:**
  - Beats Koszul by $2n - 2$ for all $n \ge 4$ (`paper68_square_beats_koszul`).
  - Beats Bläser for $n \in \{4, 5, 6, 7\}$ (`paper68_beats_blaser_square_4_to_7`).
  - Beaten by Bläser for all $n \ge 8$ (`blaser_beats_paper68_square_ge_8`).

## 3. Exact Integer Matrix Multiplication Exponent Separators (Zero Floats)
- $7^k < 8^k$ for all $k \ge 1$ (`strassen_beats_naive_all_k`).
- $7^{89} < 2^{250}$ ($\omega < 250/89 \approx 2.80899 < 2.81$, `strassen_omega_lt_250_div_89`).
- $7^6 = 117{,}649 < 131{,}072 = 2^{17}$ and $3^{17} = 129{,}140{,}163 < 148{,}035{,}889 = 23^6$ ($\log_2 7 < 17/6 < \log_3 23$, `strassen_beats_laderman_asymptotically`).
- $47^5 = 229{,}345{,}007 < 268{,}435{,}456 = 4^{14} < 282{,}475{,}249 = 49^5$ ($\log_4 47 < 14/5 < \log_2 7$, `f2_47_beats_strassen_asymptotically`).
