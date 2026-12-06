# Exact-Algebra & Rational-Enclosure Verification Receipt — `yang_mills_uv_asymptotic_freedom_collider`

- **Oracles:** Zero-Wolfram open verification stack:
  1. Standalone zero-Mathlib Lean 4.36.0 (`proofs/YangMillsUvAsymptoticFreedomLaw.lean`, `30` theorems, `8` `neg_ctrl_*`, `0 sorry`, `0 native_decide`, standard core axioms only).
  2. Pure seeded `OM-2` exact verifier (`src/omsci_yang_mills_uv_af.om`, `omega-inspector scan --strict --json`: `CLEAN`, `max_regs=11`, `reg_over=0`).
  3. `omega-inspector verify-capsule` on `paper/yang_mills_uv_asymptotic_freedom_collider.omp` (`rc=0, PASS`, `omh08_x0=0x2b0b792ed3b40dc9`, `root_digest=0xa447e22cfd9dac44`).
- **Date:** 2026-12-01

## 1. Exact 4D $SU(N)$ Perturbative $\beta$-Function & Caswell–Banks–Zaks Windows
- $b_0^{\text{num}}(N, N_f) = 11N - 2N_f > 0 \iff 2N_f < 11N$ (`asymptotic_freedom_iff`).
- $b_1^{\text{num}}(N, N_f) = 34 N^3 - (13 N^2 - 3) N_f$: pure-YM values $b_1^{\text{num}}(2, 0) = 272$, $b_1^{\text{num}}(3, 0) = 918 = 9 \cdot 102$.
- Exact conformal windows: $SU(2)$ $6 \le N_f \le 10$ (5 integer flavors), $SU(3)$ $9 \le N_f \le 16$ (8 integer flavors), confirmed both in Lean 4 and by exhaustive scan in `src/omsci_yang_mills_uv_af.om`.
- Exact ratios: $\beta_0(SU(3)) / \beta_0(SU(2)) = 3/2$ and $\beta_1(SU(3)) / \beta_1(SU(2)) = 9/4$.

## 2. Exact Rational Enclosures of $\beta_0$ and $2\times$ Wilson Blocking Shift
- $986958/10^5 < \pi^2 < 986966/10^5$ (`pi_sq_rational_enclosure`, zero axioms).
- $464/10^4 < \beta_0(SU(2)) = \frac{11}{24\pi^2} < 465/10^4$ (`su2_beta0_rational_enclosure`).
- $696/10^4 < \beta_0(SU(3)) = \frac{11}{16\pi^2} < 697/10^4$ (`su3_beta0_rational_enclosure`).
- $257/10^3 < |\Delta\beta_{2\times}| = \frac{11}{3\pi^2}\ln 2 < 258/10^3$ (`su2_blocking_shift_rational_enclosure`).

## 3. Balaban Large-Field Peierls Suppression, Star-Cell UV Cliff & Ward Conservation
- $e^{-x} \le 6 / (6 + 6x + 3x^2 + x^3)$: strictly monotone in $x$, $< 3/1000$ at $x=12$ (`balaban_peierls_suppression_at_12`).
- Theorem 13 4D star-cell UV closure at $\beta = 12$: $(161 + 4\cdot 25)/(96\cdot 12) = 261/1152 < 1/4 < 1$, whereas crossover $\beta = 2$ fails (`261 > 192`, `neg_ctrl_star_cell_fails_at_beta2`).
- Discrete Ward–Takahashi conservation & linearity proved unconditionally; broken under unbalanced source $J \ne 0$.
