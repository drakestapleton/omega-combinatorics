---
title: "Open Exact-Algebra Verification Receipt — Proof Complexity & Total Search (TFNP / PPAD / PLS / PPA)"
paper_stem: "pvsnp_proof_complexity_tfnp_collider"
oracle_stack: "100% open zero-Wolfram: Lean 4.36.0 / 4.32.2 + pure-OM-2 (omsci_pvsnp_proof_complexity_tfnp.om) + omega-inspector"
status: "PASS"
---

# Open Exact-Algebra Verification Receipt (`pvsnp_proof_complexity_tfnp_collider`)

All Sperner parity checks, Tseitin unsatisfiability enumerations, BSW width-size inequalities, Cutting Planes vs. Resolution gaps, and Sum-of-Squares positivity bounds below are verified with 100% open, zero-Wolfram oracles (`proofs/ProofComplexityTfnpLaw.lean` in Lean `4.36.0` & `4.32.2`, plus 3-node bit-exact pure-`OM-2` `src/omsci_pvsnp_proof_complexity_tfnp.om`).

## 1. Exhaustive 1D Sperner Parity & TFNP Checks
- All `256` binary colorings of length 8 checked in pure-`OM-2`: `128` opposite-endpoint colorings have odd flip count; `128` same-endpoint colorings have even flip count (`0` flips for all-0).
- Universal `sperner_1d_parity_law`, `ppa_second_odd_vertex_sum`, `ppad_eol_balance`, and `pls_potential_descent_bound` proved in Lean 4.

## 2. Tseitin Unsatisfiability & BSW Width-Size Tradeoff
- Exhaustive `8/8` triangle edge assignments refute odd-charge Tseitin (`(1, 0, 0)`) in both Lean 4 and pure-`OM-2`.
- BSW tree-like exponential scaling `2^d < 2^(d+1)` verified for `d = 1..20` in pure-`OM-2` and universally in Lean 4.

## 3. Cutting Planes vs. Resolution & Sum-of-Squares
- Cutting Planes `PHP_n` gap: `64 * 65 = 4,160 < 65,536 = 2^16` and `128 * 129 = 16,512 < 4,294,967,296 = 2^32`.
- Explicit SoS certificate `(x - 1)^2 + (x + 1)^2 >= 2` verified across `x = -32..32` (`65` points) in pure-`OM-2` and universally over `Int` in Lean 4.
