---
title: "Open Exact-Algebra Verification Receipt — Baker-Gill-Solovay Relativization, Aaronson-Wigderson Algebrization, and MCSP / Natural-Proofs Meta-Complexity"
paper_stem: "pvsnp_algebrization_mcsp_barriers_collider"
oracle_stack: "100% open zero-Wolfram: Lean 4.36.0 / 4.32.2 + pure-OM-2 (omsci_pvsnp_algebrization_mcsp.om) + omega-inspector"
status: "PASS"
---

# Open Exact-Algebra Verification Receipt (`pvsnp_algebrization_mcsp_barriers_collider`)

All query-counting thresholds, Schwartz–Zippel zero bounds, multilinear extension checks, and Shannon counting inequalities below are verified with 100% open, zero-Wolfram oracles (`proofs/AlgebrizationMcspBarriersLaw.lean` in Lean `4.36.0` & `4.32.2`, plus 3-node bit-exact pure-`OM-2` `src/omsci_pvsnp_algebrization_mcsp.om`).

## 1. BGS Relativization Query-Counting Thresholds
- `10^2 = 100 < 1,024 = 2^10`, `10^3 = 1,000 < 1,024 = 2^10`, `17^4 = 83,521 < 131,072 = 2^17`, `23^5 = 6,436,343 < 8,388,608 = 2^23`.
- Universal query-counting diagonalization: any list of `< 2^n` queries in `Fin (2^n)` misses at least one witness `w`.

## 2. Aaronson–Wigderson Schwartz–Zippel & Multilinear Extensions
- Exact 2-variable MLE `(3, 5, 7, 11)` agrees on all 4 corners of `{0,1}^2`; constant MLE `9` evaluates to `9` at off-Boolean point `(7, 13)`.
- Exact 3-variable MLE agrees on all 8 corners of `{0,1}^3` universally in Lean 4.
- Schwartz–Zippel `d * q^2 < q^3` verified across `q ∈ {5, 7, 11, 13, 17}` for `d = 3`, with exact `d = q` total-vanishing negative control (`7 * 7^2 = 7^3`).

## 3. MCSP & Shannon Counting Largeness
- At `n = 4`: `2^(2^4) = 65,536`, `2 * 4,096 = 8,192 <= 65,536`, leaving `61,440` hard functions (`>= 50%` majority-hardness largeness).
- MCSP witness length `3 * s <= 3 * 2^n` verified for `n = 1..12` in pure-`OM-2` and universally in Lean 4.
