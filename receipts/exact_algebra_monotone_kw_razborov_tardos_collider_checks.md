---
title: "Open Exact-Algebra Verification Receipt — Monotone Circuit Lower Bounds, Razborov-Alon-Boppana Sunflower Approximation, Monotone KW Duality, and Tardos / Lovasz-Theta Gap"
paper_stem: "monotone_kw_razborov_tardos_collider"
oracle_stack: "100% open zero-Wolfram: Lean 4.36.0 / 4.32.2 + pure-OM-2 (omsci_monotone_kw_razborov_tardos.om) + omega-inspector"
status: "PASS"
---

# Open Exact-Algebra Verification Receipt (`monotone_kw_razborov_tardos_collider`)

All sunflower thresholds, pigeonhole checks, monotone Karchmer–Wigderson witnesses, Lovász-theta integer sandwich bounds, and Tardos exponential-vs-polynomial gaps below are verified with 100% open, zero-Wolfram oracles (`proofs/MonotoneKwRazborovTardosLaw.lean` in Lean `4.36.0` & `4.32.2`, plus 3-node bit-exact pure-`OM-2` `src/omsci_monotone_kw_razborov_tardos.om`).

## 1. Exact Erdős–Rado Sunflower Table ($F(p, \ell) = \ell! (p-1)^\ell$)
- `(3,1) -> 2`, `(3,2) -> 8`, `(3,3) -> 48`, `(3,4) -> 384`, `(4,2) -> 18`, `(4,3) -> 162`, `(5,3) -> 384`.
- Boundary negative control: `F(1, ell) = 0` for all `ell >= 1`.
- Exhaustive $K_3$ 2-coloring pigeonhole check: `8/8` colorings contain a monochromatic edge.

## 2. Exact Monotone KW Duality & $\mathrm{MAJ}_3$ / $\mathrm{PARITY}_2$ Witnesses
- `MAJ_3` has exact monotone formula depth `3` and monotone KW protocol depth `3`, matching truth table across all `8` inputs and finding a valid `(x_i=1, y_i=0)` witness across all `16` `(YES, NO)` pairs.
- `PARITY_2` breaks monotonicity at `x = (0,1) <= y = (1,1)` (`1 > 0`).

## 3. Exact Lovász-Theta Sandwich & Tardos Exponential Gap
- Pentagon $C_5$ (scaled by `1000`): `2000 <= 2236 <= 3000`, `2236^2 = 4,999,696 < 5,000,000 < 5,004,169 = 2237^2`.
- Bipartite $K_{2,2}$ has exactly `2` perfect matchings; $K_{1,3}$ has `0`.
- Matching gap at $n=64$: $64^3 = 262{,}144$ vs $64^6 = 68{,}719{,}476{,}736$ (`262,144x`).
- Universal exponential-vs-cubic dominance $m^3 < 2^m$ proved for all $m \ge 10$ in Lean 4 and checked for $m = 10..28$ in pure-`OM-2`.
