# Exact-Algebra & Open-Oracle Verification Receipt — `navier_stokes_dyadic_bkm_collider`

All mathematical identities, scaling thresholds, finite-cascade sums, Prodi–Serrin criticality pairs, BKM vorticity-depletion thresholds, and exhaustive 4,096-state 2-shell Arnold helicity checks for `navier_stokes_dyadic_bkm_collider` are verified exclusively via open, zero-Wolfram oracles: standalone Lean 4.36.0 (`proofs/NavierStokesDyadicBkmLaw.lean`), pure seeded `OM-2` (`src/omsci_navier_stokes_dyadic_bkm.om`), and `omega-inspector` (`scan --strict --json`, `verify-capsule`).

## Certified Exact Algebraic Identities & Checks

| Check | Exact Statement | Open Oracle | Verdict |
|---|---|---|---|
| **Leray–Hopf Telescoping** | $\sum_{j=0}^{m-1} u_j (\lambda_{j-1}^\beta u_{j-1}^2 - \lambda_j^\beta u_j u_{j+1}) = 0$ (proved symbolically for $m=2,3,4$ and checked for $m=10$ across 16 trials) | Lean 4.36.0 + Pure-`OM-2` Stage 0 | **PASS** |
| **Lions Criticality** | $2\alpha \ge 5/2 \iff \alpha \ge 5/4$ (integer quarters: $2p \ge 10 \iff p \ge 5$); classical $\alpha=1$ leaves gap $5/2 - 2 = 1/2$ | Lean 4.36.0 + Pure-`OM-2` Stage 1 | **PASS** |
| **Finite Cascade Sums** | $\sum_{j=0}^{N-1} 2^{N-1-j} + 1 = 2^N$ ($E < 1$) and $3\sum_{j=0}^{N-1} 4^{N-1-j} + 1 = 4^N$ ($T^* \le 4/3 < \infty$) for all $N \in \mathbb{N}$ (Lean induction) and $N=1\dots 16$ (`OM-2`) | Lean 4.36.0 + Pure-`OM-2` Stage 1 | **PASS** |
| **Prodi–Serrin Hyperbola** | $(p-2)(q-3) = 6 \iff pq = 3p + 2q$; certified at $(3,9)$, $(4,6)$, $(5,5)$; refuted at $(2,2)$ ($10 \ne 4$) | Lean 4.36.0 + Pure-`OM-2` Stage 2 | **PASS** |
| **BKM Depletion Threshold** | $\beta_{\text{eff}} = 5/2 - d/4 \le 2 \iff d \ge 2$ ($\delta \ge 1/2$); refuted at $d = 1$ ($\delta = 1/4$) | Lean 4.36.0 + Pure-`OM-2` Stage 3 | **PASS** |
| **Arnold Helicity Bound** | $H^2 \le E_2 \Omega_2$ for all signed helical modes $(l_0,l_1,p_0,m_0,p_1,m_1) \in \mathbb{Z}^6$ (Lean SOS proof) + exhaustive `4,096`-state `OM-2` check (`0` violations) | Lean 4.36.0 + Pure-`OM-2` Stage 3 | **PASS** |
| **`omega-inspector` Gate** | `scan --strict --json` `CLEAN` (`reg_over=0`) on all 3 `.om` files; `verify-capsule` `rc=0, PASS` (`x0=0x9bc3ba7bf686b2df`, `root=0xf2cd4e64124f76e6`) | `omega-inspector` | **PASS** |
