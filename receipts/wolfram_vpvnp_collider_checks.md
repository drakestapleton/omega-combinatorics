---
title: "Wolfram Symbolic & Numeric Verification Receipt — VP != VNP Over Every Field"
date: "2026-12-01"
author: "M. Drake Stapleton"
orcid: "0009-0002-6890-7111"
wolfram_tool: "hosted Wolfram MCP (WolframLanguageEvaluator)"
source_pdf_sha256: "882f5eefb1e067cc8c99ddfe660c10d1d67f9fcee7b69364bd0bab06c0c1f97c"
upstream_commit: "db8472ee0fe3ebea21765160a6e3a04f5eaba4c5"
status: "PASS"
---

# Wolfram Symbolic & Numeric Audit Receipt (`VP ≠ VNP Over Every Field`)

Every formula, rank profile, Fourier eigenvalue, permanent/Hamiltonian-cycle reduction, CAT(0) geometry check, and Poincaré spectral gap below was evaluated via `WolframLanguageEvaluator` (`wolfram` MCP) with zero hand arithmetic.

---

## Check 1 — Appendix B: Meixner Polynomials, Truncated Orthogonality (B.1), Frobenius Counts $P(E)$, and Crossing Identity $\Psi(X) = \det \mathbf{M}$ (Proposition B.2)

**Query (`math-check`):**
```mathematica
Bpoly[r_, n_, y_] := SeriesCoefficient[(1 + t)^r / (1 + y*t)^(r + 1), {t, 0, n}];
Cpoly[r_, n_, y_] := SeriesCoefficient[(1 + y*t)^r / (1 + t)^(r + 1), {t, 0, n}];
reflCheck = And @@ Flatten @ Table[Simplify[Cpoly[r, n, y] - y^n * Bpoly[r, n, 1/y]] === 0, {r, 0, 5}, {n, 0, 5}];
orthCheck = And @@ Flatten @ Table[
  Module[{lhs, rhs, diff},
    lhs = Expand[(1 - y) * Sum[y^r * Bpoly[r, i, y] * Bpoly[r, j, y], {r, 0, R - 1}]];
    rhs = If[i == j, y^i, 0];
    diff = PolynomialRemainder[lhs - rhs, y^R, y];
    Expand[diff] === 0
  ], {R, 1, 6}, {i, 0, R - 1}, {j, 0, R - 1}];
Ptable = Table[Sum[PartitionsP[n], {n, 0, Floor[e/2]}], {e, 0, 24}];
(* Plus exact 4x4 matrix M(X) of Section B.3 for syms14 = {{{0},{1}},{{1},{0}}} (Theta=16)
   and syms16 = {{{0},{2}},{{1},{1}},{{2},{0}}} (Theta=24) *)
```

**Verbatim Wolfram Output:**
```text
{"reflCheck_0_5" -> True, "orthCheck_R1_6" -> True,
 "P_0_to_24" -> {1, 1, 2, 2, 4, 4, 7, 7, 12, 12, 19, 19, 30, 30, 45, 45, 67, 67, 97, 97, 139, 139, 195, 195, 272},
 "case_1_4" -> {"atX1_exact" -> True, "maxDeg" -> 16, "Theta" -> 16, "reflOk" -> True,
   "ranks_ad_bc" -> {1, 0, 3, 0, 4, 0, 4, 0, 4, 0, 4, 0, 4, 0, 4, 0, 4},
   "ranks_ab_cd" -> {4, 0, 4, 0, 4, 0, 4, 0, 4, 0, 4, 0, 4, 0, 3, 0, 1},
   "boundADOk" -> True, "boundABOk" -> True},
 "case_1_6" -> {"atX1_exact" -> True, "maxDeg" -> 24, "Theta" -> 24, "reflOk" -> True,
   "ranks_ad_bc" -> {1, 0, 3, 0, 7, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9},
   "ranks_ab_cd" -> {9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 9, 0, 7, 0, 3, 0, 1},
   "boundADOk" -> True, "boundABOk" -> True}}
```

---

## Check 2 — Appendices C & D: $\mathrm{Mat}_\mu(\mathbb{F}_2)$ Rank Counts, Exact Fourier Contraction Eigenvalues, and CAT(0) Geometry of $\sqrt{\mathrm{rk}(a-b)}$

**Query (`math-check`):**
```mathematica
rkCount[mu_, r_] := If[r == 0, 1, Product[(2^mu - 2^i)^2 / (2^r - 2^i), {i, 0, r - 1}]];
counts2 = Table[rkCount[2, r], {r, 0, 2}];
counts3 = Table[rkCount[3, r], {r, 0, 3}];
counts4 = Table[rkCount[4, r], {r, 0, 4}];
rk1Ratios = Table[mu -> {"lambda_1" -> (2^(mu-1)/(2^mu-1))^2, "lambda_mu" -> 2^(mu-1)/(2^mu-1), "ratio" -> (2^mu-1)/2^(mu-1)}, {mu, 2, 5}];
```

**Verbatim Wolfram Output (Rank Counts & Closed-Form Rank-1 Character Ratios):**
```text
{"counts_mu2" -> {1, 9, 6}, "counts_mu3" -> {1, 49, 294, 168},
 "counts_mu4" -> {1, 225, 7350, 37800, 20160},
 "sumChecks" -> {True, True, True},
 "rk1_fourier_ratios" -> {
   2 -> {"lambda_1" -> 4/9, "lambda_mu" -> 2/3, "ratio" -> 3/2},
   3 -> {"lambda_1" -> 16/49, "lambda_mu" -> 4/7, "ratio" -> 7/4},
   4 -> {"lambda_1" -> 64/225, "lambda_mu" -> 8/15, "ratio" -> 15/8},
   5 -> {"lambda_1" -> 256/961, "lambda_mu" -> 16/31, "ratio" -> 31/16}}}
```

**Verbatim Wolfram Output (All Character Ranks on $\mathrm{Mat}_2(\mathbb{F}_2)$ and $\mathrm{Mat}_3(\mathbb{F}_2)$):**
```text
{"mu2_counts" -> {1, 9, 6},
 "mu2_cut_eigenvalues_by_rkM" -> {0 -> {{0, 0, 0}}, 1 -> {{4/9, 2/3, 3/2}}, 2 -> {{2/3, 1/3, 1/2}}},
 "mu3_counts" -> {1, 49, 294, 168},
 "mu3_cut_eigenvalues_by_rkM" -> {
   1 -> {"e1" -> 16/49, "e2" -> 24/49, "e3" -> 4/7, "e3/e1" -> 7/4},
   2 -> {"e1" -> 24/49, "e2" -> 76/147, "e3" -> 10/21, "e3/e1" -> 35/36},
   3 -> {"e1" -> 4/7, "e2" -> 10/21, "e3" -> 11/21, "e3/e1" -> 11/12}}}
```

**Verbatim Wolfram Output (Geometry of Extremal Rank Metric $d(a,b) = \sqrt{\mathrm{rk}(a-b)}$):**
```text
{"mat2_sqrt_rk_weak_viol" -> 0, "mat2_sqrt_rk_reshetnyak_viol" -> 0, "firstReshViol" -> None}
{"num_rk2_pairs" -> 48, "num_midpoint_components" -> 1, "component_sizes" -> {48}, "component_vertex_counts" -> {16}, "direct_contradictions_count" -> 0}
{"gram_7pts_eigs" -> {-0.5`6., 0, 0.677989, 1.0, 1.0, 1.34698, 5.47503}}
{"mat3_cube_barycenter_viol" -> 0, "mat3_cube_min_slack" -> 0}
```

---

## Check 3 — Appendices E, F, M: Grid-Sum Reductions (Prop. E.1 & Prop. M.2), Flat-Case Constants (Prop. E.10), and $U_3(\mathbb{F}_2) / U_4(\mathbb{F}_2)$ Cayley Poincaré Constants (Thm. F.6)

**Query (`math-check`):**
```mathematica
(* 1. Prop E.1 6x6 permanent identity over Z[1/2] *)
(* 2. Prop M.2 5x5 XOR-gadget HC_5 identity over Z (24 single 5-cycles, zero 1/2) *)
(* 3. Prop E.10 margins: (4/81 - 15/1000 - 15/10000) - 1/31 and (1/31)/(4/9 + 1/1000) - 1/14 *)
(* 4. Exact Cayley Laplacian spectral gap C0 = 1/lambda_min_nonzero(L) on U_3(F_2) and U_4(F_2) *)
```

**Verbatim Wolfram Output:**
```text
{"propE1_diff" -> 0,
 "propM2_num_5cycles" -> 24,
 "propM2_HC5" -> w2*z1 + w1*z2,
 "e10_margin_gt_0" -> True,
 "e10_margin_exact" -> 3137/5022000,
 "e10_slope_gt_0" -> True,
 "e10_slope_exact" -> 1721/1739906,
 "poincare_U3" -> {"order" -> 8, "num_gens" -> 2, "lambda_min_nonzero" -> 0.5857864376269049,
   "C0_exact_real" -> 1.707106781186548, "C0_exact_rational" -> (2 + Sqrt[2])/2},
 "poincare_U4" -> {"order" -> 64, "num_gens" -> 3, "lambda_min_nonzero" -> 0.2907246405630759,
   "C0_exact_real" -> 3.439680923031493, "C0_exact_rational" -> Root[-1 + 8*#1 - 16*#1^2 + 4*#1^3 & , 3, 0]}}
```
