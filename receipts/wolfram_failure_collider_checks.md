# Verbatim Wolfram Verification Receipts — Paper #22 (`point_of_failure_collider`)

Date: `2026-11-29`
Tool: Wolfram MCP (`WolframLanguageEvaluator`)

## 1. Pillar I — Exact Quantum Reference-Arm Point of Failure ($w_{\mathrm{ref}}^* = 1/8$ on $P_5^*$)

- Barnum–Saks–Szegedy SDP minimization of total reference-arm weight $w_{\mathrm{ref}} = c_0 + \mathrm{Tr}(M_0)/8 + \mathrm{Tr}(N_0)/8$ across $T=3$ queries on $P_5^*$ (`preds = {0,1,0,7,5}`, `m = 8`, `d = 4`, `incomp = {{0,2},{1,2},{1,4},{3,4}}`, complementary pair `compPairs = {{1,8}}` with `x^(1)=(1,1,1,1)` and `x^(8)=(0,0,0,0)`):
  - `P5_minQuery1_c0 = 0`
  - `P5_minTotalRefWeight_3queries = 1/8` (`0.12500000`), per-query breakdown `{0, 0, 1/8}`
  - `P5_T3_refCap_Below_1_8 -> "INFEASIBLE"` (tested at $w = 1/8 - 1/1000$)
  - `P5_T3_refCap_Exact_0_0_1_8 -> "FEASIBLE"` with `c = {1/4, 1/4, 1/4, 1/4}`, `M_0 = 0`, `N_0 = (1/2)(e_1 + e_8)(e_1 + e_8)^T`, `Tr(N_0)/8 = 1/8`, `Tr(N_k) = 7/4` for $k=1\dots 4$, `maxMinEig t = 6.8748e-9`.
- Negative quantum controls:
  - `C_2 + C_1` ($e=3$) infeasible in $T=1$ (`{}`)
  - `A_3` ($e=6$) infeasible in $T=2$ (`False`)
  - `A_2^{\oplus 3}` ($e=8$) infeasible in $T=2$ (`False`)

## 2. Pillar II — Classical Double-Bit Defect Break at $n=10$ & Gluing Checks

- $P_5^*$ (`preds = {0,1,0,7,5}`): `e = 8`, `C = 4`, `g_rec = {4, 4}` (`defect = +1`).
- $P_5^* \oplus P_5^*$ (`n = 10`, `preds = {0,1,0,7,5,31,63,31,255,191}`): `e = 64 = 2^6`, `ceil(log2 64) = 6`, `C = 4 + 4 = 8` (`defect = +2`).
- Glued $n = 9$ posets:
  - `n=9 GlueA (shared v4=v0', 0..3 < 5..8) e = 49`
  - `n=9 GlueB (shared v3=v0', {0,1,2,4} < 5..8) e = 55`

## 3. Pillar III — $(1+1)\text{D}$ Minkowski Embedding of $H_7^*$

- $H_7^*$ (`preds = {0,0,1,3,11,7,15}`, `e = 40`, `C = 6`, `g_rec = {7, 7}`):
  - `dimH7star = 2`
  - Exact 2-realizer: `L1 = {0, 2, 1, 5, 3, 6, 4}`, `L2 = {1, 0, 3, 4, 2, 6, 5}`
  - Explicit integer $(1+1)\text{D}$ Minkowski coordinates `ptsH7 = {{1,1}, {2,-2}, {5,3}, {6,-2}, {9,-3}, {9,3}, {10,0}}` (verified `21/21` pairs in Lean 4 and pure `OM-2`).
