---
paper_stem: boolean_multiplicative_complexity_exact_cert
date: 2026-12-01
sorry_count: 0
native_decide_count: 0
axioms: [propext, Quot.sound]
broken_model_controls: ["neg_ctrl_1_and4_no_2and_tree", "neg_ctrl_4_maj5_no_2and_tree", "neg_ctrl_7_det2_1and_refuted", "neg_ctrl_8_corrupted_maj5_rejected", "neg_ctrl_10_degree_bound_not_tight_for_det2"]
---

# Exact Algebraic & Open-Oracle Verification Checks: `boolean_multiplicative_complexity_exact_cert`

- **Date:** 2026-12-01
- **Verification Policy:** 100% open, zero-Wolfram pure-`OM-2` + standalone Lean 4.36.0 / 4.32.2 + `omega-inspector` checks.
- **Compute Policy:** Honest CPU-only DGX Spark Grace + Apple Silicon + Raspberry Pi 5. Zero decoupled GPU benchmarks.

## 1. Exhaustive `n = 4` Exact Multiplicative-Complexity Histogram (`src/omsci_bmc_frontier_collider.om`)
- **DGX Spark Grace CPU Wall Time:** `5 ms` across all $2^{16} = 65{,}536$ four-variable Boolean truth tables.
- **Exact Partition:**
  - $C_0 = 32$ (all affine functions on $\mathbb{F}_2^4$)
  - $C_1 = 1{,}120 = 35 \times 32$ (35 quadratic planes $\times$ 32 affine shifts)
  - $C_2 = 31{,}616$ ($C_0 + C_1 + C_2 = 32{,}768 = 2^{15}$, every degree-$\le 3$ function)
  - $C_3 = 32{,}768 = 2^{15}$ (every degree-$4$ function; $C_\wedge(f) = 3 \iff \deg(f) = 4$ on $\mathbb{F}_2^4$)

## 2. Kernel-Verified Exact Minimum-AND Straight-Line $\mathbb{F}_2$ Circuits (`proofs/BooleanMultiplicativeComplexityLaw.lean`)
- `MAJ_3` ($n=3, \deg=2$): exact LB $1$, 1-AND circuit (`exact_maj3_deg2_1and`) $\implies C_\wedge = 1$.
- `DET_2` ($n=4, \deg=2$): exhaustive 1-AND non-existence (`det2_no_1and_circuit_exhaustive`), 2-AND circuit $\implies C_\wedge = 2$.
- `Sigma_2^4` ($n=4, \deg=2$): exhaustive 1-AND non-existence (`sigma2_4_no_1and_circuit_exhaustive`), 2-AND circuit $\implies C_\wedge = 2$.
- `Sigma_3^4` ($n=4, \deg=3$): exact LB $2$, 2-AND circuit (`exact_sigma3_4_deg3_2and`) $\implies C_\wedge = 2$.
- `AND_4, MAJ_4, MOD_3^4` ($n=4, \deg=4$): exact LB $3$, 3-AND circuits $\implies C_\wedge = 3$.
- `Sigma_2^5` ($n=5, \deg=2$): Dickson rank-4 2-AND circuit (`exact_sigma2_5_deg2_2and`) $\implies C_\wedge = 2$.
- `MAJ_5` ($n=5, \deg=4$): exact LB $3$, full-adder tree + `MAJ_3` 3-AND circuit (`exact_maj5_deg4_3and`) $\implies C_\wedge = 3$.
- `MOD_3^5, AND_5` ($n=5, \deg=5$): exact LB $4$, 4-AND circuits $\implies C_\wedge = 4$.
- `Sigma_2^6` ($n=6, \deg=2$): Dickson rank-6 3-AND circuit (`exact_sigma2_6_deg2_3and`) $\implies C_\wedge = 3$.
- `AND_6` ($n=6, \deg=6$): exact LB $5$, 5-AND circuit (`exact_and6_deg6_5and`) $\implies C_\wedge = 5$.
- `DET_3` ($n=9, \deg=3$): degree-3 leading monomial `x_0 x_4 x_8` (`anfCoeff3 = true`, LB $\ge 2$) + 9-AND Laplace circuit verified across all 512 inputs (`exact_det3_9var_verified`).
- All 10 broken-model negative controls (`neg_ctrl_1..10`) refuted as expected.
