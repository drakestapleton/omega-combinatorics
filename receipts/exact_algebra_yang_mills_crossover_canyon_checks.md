# Exact-Algebra & Outward-Rounded Interval Verification Receipt — `yang_mills_crossover_canyon_collider` (4D $SU(2)$)

- **Oracles:** Zero-Wolfram open verification stack:
  1. Standalone zero-Mathlib Lean 4.36.0 (`proofs/YangMillsCrossoverCanyonLaw.lean`, `28` theorems, `7` `neg_ctrl_*`, `0 sorry`, `0 native_decide`, standard core axioms only).
  2. Pure seeded `OM-2` outward-rounded integer-scaled interval verifier (`src/omsci_yang_mills_canyon.om`, `omega-inspector scan --strict --json`: `CLEAN`, `max_regs=11`, `reg_over=0`).
  3. `omega-inspector verify-capsule` on `paper/yang_mills_crossover_canyon_collider.omp` (`rc=0, PASS`, `omh08_x0=0xb3410d80504597a5`, `root_digest=0x5a156822d3029688`).
- **Date:** 2026-12-01

## 1. Exact Integer-Cleared Kotecký–Preiss Optimal-Weight ($a^* = 1/6$) Closure at $\beta = 35/100$
- Using the monotone Bessel-ratio upper bound $u_{1/2}(\beta) = I_2(\beta)/I_1(\beta) \le \beta/4$ and the rational upper bound $e^{1/6} < 1182/1000$:
  - At $\beta = 35/100 = 0.35$: $u_{1/2}(0.35) \le 35/400 = 7/80 = 0.0875$.
  - $r = 5 \cdot \frac{1182}{1000} \cdot \frac{35}{400} = \frac{206850}{400000} = 0.517125 < 1$ (`kp_4d_su2_beta_035_ratio_lt_one`, zero axioms).
  - $\frac{4 r^6}{1 - r} < \frac{1}{6} \iff 4 \cdot 6 \cdot 206850^6 < 400000^5 \cdot (400000 - 206850)$ (`kp_4d_su2_beta_035_exact_rational_closure`, zero axioms; outward-rounded `OM-2` fixed-point check passes across all 9 couplings $\beta \in \{0.05, 0.11, 0.13, 0.16, 0.18, 0.25, 0.30, 0.34, 0.35\}$).
- **Broken-Model Negative Control (`neg_ctrl_broken_polymer_radius_naive_a1`):** With unoptimized $a = 1$ ($e > 2718/1000$), $5 \cdot 2718 \cdot 35 = 475650 > 400000$, so $r_{\text{naive}} > 1$ diverges at $\beta = 0.35$.

## 2. Prior-Tier Widening & Crossover-Canyon Narrowing
- Prior 4D $SU(2)$ strong-coupling tiers in `workspace/yang`: `T1_TV_OSC` ($1/18$), `T2_TV_S3L1` ($1/9$), `T3_W1_GEOD` ($0.130$), `T3B_TG14_W1` ($0.160$), `T4_KP_CHAR` ($0.180$).
- Exact rational widening ratios (`su2_canyon_widening_ratios`, zero axioms):
  - $\beta_{\text{new}} / \beta_{\text{T4}} = 35/18 > 1.94$ (`1.944×`)
  - $\beta_{\text{new}} / \beta_{\text{T3}} = 35/13 > 2.69$ (`2.692×`)
  - $\beta_{\text{new}} / \beta_{\text{T1}} = 63/10 = 6.30\times$
- Exact canyon width to Theorem 13 star-cell left cliff ($\bar{\beta} = 12.00$): $12.00 - 0.35 = 11.65 < 11.82 = 12.00 - 0.18$ (`canyon_width_at_star_cliff_12`).

## 3. Explicit 4D $SU(2)$ Glueball Mass-Gap Lower Bound
- For $\beta = 0.35$ ($u_{1/2} \le 7/80$, $-\ln(u_{1/2}) \ge 24/10 = 72/30$, $\varepsilon_{\text{KP}} < 1/6 = 5/30$):
  - $\Delta_G(0.35) \ge 4 \cdot \frac{24}{10} - 4 \cdot \frac{1}{6} = \frac{134}{15} > \frac{89}{10} = 8.9 > 0$ (`su2_glueball_mass_gap_positive_035`, zero axioms).

## 4. Tomboulis–Yaffe Decimation, Lorentz Boost, and $\mathbb{Z}_2$ Gauge Invariance
- **Decimation:** $u_{1/2}(2.30) \le 48/100 \implies u_{1/2}(2.30)^4 < 54/1000$ closes `kpSumLt 1182 1000 54 1000 1 6` (`tomboulis_yaffe_decimation_beta_230_closure`).
- **Lorentz Mass Hyperboloid:** Boost $(c=5, s=4, d=3)$ satisfies $5^2 - 4^2 = 3^2$, preserves $\operatorname{minkowskiSquare}$ (`scaledBoostX_preserves_minkowskiSquare`), and maps $p = (5, 4, 0, 0)$ ($\Delta = 4$, outside energy strip $p_0 = 5 \ge 4$ but inside mass hyperboloid $p_0^2 - p_1^2 = 9 < 16$) into the scaled rest-frame strip $(9, 0, 0, 0)$ ($0 < 9 < 12$).
- **$\mathbb{Z}_2$ Plaquette Gauge Invariance:** Proved symbolically in Lean 4 (`z2_plaquette_gauge_invariant`) and checked exhaustively across all $2^8 = 256$ assignments in `src/omsci_yang_mills_canyon.om`.
