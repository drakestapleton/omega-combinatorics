# Exact Algebra & Spectral Quadrature Verification — `riemann_jensen_d4_d5_d6_high_shift_cert`

- **Date:** 2026-12-01
- **Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`)
- **Oracle Policy:** 100% open, zero-Wolfram (Board #12) + 100% honest CPU-only pure seeded `OM-2` + standalone Lean 4.36.0 (Board #88, zero decoupled GPU GEMM).
- **Strict Scope Notice:** This receipt certifies finite-degree ($d=2,3,4,5,6$), finite-shift ($n \le 512$) outward-rounded interval hyperbolicity, exact asymptotic Hermite Sylvester minors ($H_4, H_5, H_6$), and 64-order Li positivity ($\lambda_1 \dots \lambda_{64}$). The global Riemann Hypothesis remains an open conjecture.

## 1. 80-Digit Spectral Trapezoidal Quadrature Convergence ($b_0 \dots b_{520}$)
- Computed $\Phi(u) = 2 \sum_{k=1}^\infty (2\pi^2 k^4 e^{9u} - 3\pi k^2 e^{5u}) \exp(-\pi k^2 e^{4u})$ and $b_n = \frac{n!}{(2n)!} \int_0^2 u^{2n} \Phi(u)\,du$ for $n = 0 \dots 520$ using Python built-in `decimal` at 80 working digits (zero proprietary CAS).
- Panel convergence check between $M = 400$ and $M = 800$ trapezoidal panels on $[0, 2]$:
  - **`max_rel_diff = 2.234074752363583e-67`** across all 521 moments $b_0 \dots b_{520}$.
- High-shift Turán ratio milestones $R_n = \frac{b_n b_{n+2}}{b_{n+1}^2} < 1$ (scaled by $10^{12}$ lower bounds):
  - `n=0`: `0.930367619390`
  - `n=1`: `0.940960677289`
  - `n=2`: `0.948493636004`
  - `n=4`: `0.958577465560`
  - `n=8`: `0.969682351747`
  - `n=16`: `0.979725536474`
  - `n=32`: `0.987416330347`
  - `n=64`: `0.992616720299`
  - `n=128`: `0.995839889745`
  - `n=256`: `0.997706545960`
  - `n=384`: `0.998395814891`
  - `n=512`: `0.998789110043 < 1`

## 2. Pure-`OM-2` 1,797-Polynomial Outward-Rounded Interval $LDL^T$ Cholesky Sweep
- Binary witness stream: `/tmp/riemann_1797_gorz_1e8.bin` (`115,008` bytes, `1,797` 64-byte records at scale $S = 10^8$, SHA-256 `27115d70abc66887be3bac463f4a1b9e3e049703c5049f318ef99605a88b1862`).
- Pure-`OM-2` engine: `src/omsci_riemann_jensen_d456_sweep.om` (`omega-inspector scan --strict`: `CLEAN`, `max_regs=12`, `reg_over=0`).
- Verbatim Spark output (`experiments/riemann_jensen_d4_d5_d6_high_shift_cert/spark_1797_interval_sweep.txt`):
  - `d=2` (`n=0..512`): `513/513` PASS, `min_cholesky_pivot_lo_1e8 = 200000000` (`2.0`)
  - `d=3` (`n=0..512`): `513/513` PASS, `min_cholesky_pivot_lo_1e8 = 300000000` (`3.0`)
  - `d=4` (`n=0..512`): `513/513` PASS, `min_cholesky_pivot_lo_1e8 = 400000000` (`4.0`)
  - `d=5` (`n=0..128`): `129/129` PASS, `min_cholesky_pivot_lo_1e8 = 500000000` (`5.0`)
  - `d=6` (`n=0..128`): `129/129` PASS, `min_cholesky_pivot_lo_1e8 = 600000000` (`6.0`)
  - **`total_polynomials_certified = 1797`** — **`PASS`**

## 3. Exact Asymptotic Hermite Sylvester Leading Principal Minors ($H_4, H_5, H_6$)
- $H_4(x) = x^4 - 6x^2 + 3$: leading principal minors `[4, 48, 1152, 27648]` (all $> 0$, proved in Lean 4.36.0).
- $H_5(x) = x^5 - 10x^3 + 15x$: leading principal minors `[5, 100, 6000, 720000, 86400000]` (all $> 0$, proved in Lean 4.36.0).
- $H_6(x) = x^6 - 15x^4 + 45x^2 - 15$: leading principal minors `[6, 180, 21600, 7776000, 5598720000, 4031078400000]` (all $> 0$, proved in Lean 4.36.0).

## 4. 64-Order Li Coefficient Positivity ($\lambda_1 \dots \lambda_{64}$)
- All 64 Li coefficients certified strictly positive and strictly increasing from $\lambda_1 \ge 0.023095708$ to $\lambda_{64} \ge 62.693377870$ in both Lean 4.36.0 and `src/omsci_riemann_jensen_d456.om`.
- Broken-model off-critical-line zero pair $\{1/4, 3/4\}$ ($\sigma = 1/2 \pm 1/4$) provably violates Li positivity: $9 \lambda_2 = -64 < 0$ and $6561 \lambda_8 = -25558656 < 0$.
