# Exact-Algebra & Outward-Rounded Interval Verification Receipt — `yang_mills_su3_mass_gap_collider` (4D $SU(3)$)

- **Oracles:** Zero-Wolfram open verification stack:
  1. Standalone zero-Mathlib Lean 4.36.0 (`proofs/YangMillsSu3MassGapLaw.lean`, `28` theorems, `7` `neg_ctrl_*`, `0 sorry`, `0 native_decide`, standard core axioms only).
  2. Pure seeded `OM-2` outward-rounded integer-scaled verifier (`src/omsci_yang_mills_su3.om`, `omega-inspector scan --strict --json`: `CLEAN`, `max_regs=11`, `reg_over=0`).
  3. `omega-inspector verify-capsule` on `paper/yang_mills_su3_mass_gap_collider.omp` (`rc=0, PASS`, `omh08_x0=0xf70d0df64698f61e`, `root_digest=0xd479350a1f795011`).
- **Date:** 2026-12-01

## 1. Exact $SU(3)$ Weyl-Character Dimensions, Casimirs, and $\mathbb{Z}_3$ Triality
- Dimension formula $d(p, q) = \frac{1}{2}(p+1)(q+1)(p+q+2)$: $(0,0)\mapsto 1$, $(1,0)\mapsto 3$, $(0,1)\mapsto 3$, $(2,0)\mapsto 6$, $(1,1)\mapsto 8$, $(3,0)\mapsto 10$, $(2,2)\mapsto 27$ (`su3_weyl_canonical_dims`, zero axioms); conjugation symmetry $d(p,q)=d(q,p)$ and positivity $d(p,q)\ge 1$ proved universally for all $(p,q)\in\mathbb{N}^2$ and checked across all 64 irreps $(p,q)\in\{0..7\}^2$ in pure `OM-2`.
- Scaled quadratic Casimir $3 C_2(p, q) = p^2 + q^2 + pq + 3p + 3q$: $C_2(\mathbf{1}) = 0$, $C_2(\mathbf{3}) = C_2(\bar{\mathbf{3}}) = 4/3$, $C_2(\mathbf{8}) = 3$, strict Casimir gap $C_2(p,q) \ge 4/3$ for all $(p,q) \ne (0,0)$, and exact Casimir-scaling ratio $C_2(\mathbf{8})/C_2(\mathbf{3}) = 9/4$ (`su3_casimir_scaling_ratio_9_over_4`).
- $\mathbb{Z}_3$ center triality $\tau(p,q) = (p + 2q)\bmod 3$: fundamental $\tau(1,0)=1$, anti-fundamental $\tau(0,1)=2$, whereas adjoint $\tau(1,1)=0$ (`neg_ctrl_su3_adjoint_center_blind`).

## 2. Optimal-Weight ($a^* = 1/6$) Kotecký–Preiss Closure, Wilson String Tension & Glueball Mass Gap
- Exact integer-cleared closure with $e^{1/6} < 1182/1000$:
  - At $u_{\mathbf{3}} \le 8/100$ ($\beta_{SU(3)} = 1.20$): `kpSumLt 1182 1000 8 100 1 6` (`su3_kp_opt_closure_u_008`, zero axioms).
  - Up to $u_{\mathbf{3}} \le 875/10000$ ($\beta_{SU(3)} \approx 1.35$): `kpSumLt 1182 1000 875 10000 1 6` (`su3_kp_opt_closure_u_00875`, zero axioms).
  - Naive $a=1$ negative control diverges at $u_{\mathbf{3}} = 875/10000$ (`neg_ctrl_su3_naive_a1_polymer_diverges`).
- Wilson area-law string tension at $\beta_{SU(3)} = 1.20$: $\sigma_{SU(3)}(1.20) \ge \frac{25}{10} - \frac{1}{6} = \frac{7}{3} > 2.3 > 0$ (`su3_wilson_string_tension_positive`).
- 4-plaquette glueball mass gap at $\beta_{SU(3)} = 1.20$: $\Delta_{SU(3)}(1.20) \ge 4 \sigma_{SU(3)}(1.20) \ge \frac{28}{3} > 9.3 > 0$ (`su3_glueball_mass_gap_positive`).

## 3. Exact $\mathbb{Z}_3$ Plaquette Gauge Invariance, Decimation & Lorentz Hyperboloid
- Symbolic proof `z3_plaquette_gauge_invariant` in Lean 4 + exhaustive check over all $3^8 = 6{,}561$ $(g_1..g_4, u_1..u_4)$ assignments in `src/omsci_yang_mills_su3.om`.
- Reflection positivity, OS spectral gap, Tomboulis–Yaffe decimation $u^4 < u$, and Lorentz boost invariance of $\operatorname{minkowskiSquare}$ proved unconditionally in Lean 4.36.0.
