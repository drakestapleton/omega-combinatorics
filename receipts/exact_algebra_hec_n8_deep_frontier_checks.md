# Exact-Algebra & Zero-Wolfram Open Verification Checks: `hec_n8_deep_frontier_and_n9_first_orbit`

- **Policy:** Zero Wolfram MCP (`wolfram-math` unused per standing open-oracle policy). Honest CPU-only (DGX Spark Grace, Apple Silicon, Raspberry Pi 5; zero decoupled GPU GEMM).
- **Open Oracles Used:**
  1. Pure Seeded `OM-2` 219D Ridge Hunter (`hec8_ridge_hunter.om`) + Sparse-Domain AC-3/MRV Contraction-Map Prover (`hec_contraction_prover.om`).
  2. Standalone Zero-Mathlib Lean 4.36.0 (`proofs/HecN8DeepFrontier/NewHEC8DeepFacet_{2..8}.lean`, importing `HECArbitraryGraph` and `HEC8WitnessGraphs`, `0 sorry`, `0 native_decide`, `0` warnings, standard core axioms `[propext, Classical.choice, Quot.sound]`).
  3. Pure Seeded `OM-2` Verifier & Capsule Sealer (`src/omsci_hec_n8_deep_frontier.om`, `omega-inspector scan --strict --json`: `CLEAN`, `max_regs=14`, `reg_over=0`; `omega-inspector verify-capsule`: `rc=0, PASS`).

## Exact Combinatorial & Polyhedral Checks Verified

1. **Eleven Pairwise-$S_9$-Distinct Brand-New $N=8$ Orbits (`3,810,240` Total Inequalities):**
   - Strictly disjoint under all $9! = 362{,}880$ permutations from Paper #86 (`NEW8_1..5`: `0xa1e84cd7b021f5f9`, `0xc8ae01eb155498d9`, `0xd33afcbfebc026ed`, `0xde893f8cceb6033e`, `0x0f937b68d28fd320`) and all 5 published Hippeläinen $N=8$ entries (`Q8A`, `R8`, `Q8`, `Q8'`, `Q8''`).
   - Exact stabilizer & orbit accounting:
     - 6 asymmetric Lean-4.36.0-certified orbits (`IDs 2,4,5,6,7,8`): $6 \times 362{,}880 = 2{,}177{,}280$ facets.
     - 1 $\mathbb{Z}_2$-symmetric Lean-4.36.0-certified orbit (`ID 3`, `0x0f4aa4ea03abbf6b`, $|\mathrm{Stab}_{S_9}|=2$): $362{,}880 / 2 = 181{,}440$ facets.
     - Subtotal (7 Lean-kernel-proved rank-254/254 facet orbits): **$2{,}358{,}720$ facets**.
     - 4 additional pure-`OM-2` contraction-proved orbits (`IDs 1,9,10,11`, $m \in \{11,14,15,15\}$, $|\mathrm{Stab}_{S_9}|=1$): $4 \times 362{,}880 = 1{,}451{,}520$ inequalities.
     - Grand total (11 brand-new contraction-proved orbits): **$3{,}810{,}240$ inequalities**.
2. **Exact Hypercube Contraction Edge Counts ($m \cdot 2^{m-1}$):**
   - 7 Lean-proved maps (`m = 11, 11, 12, 13, 14, 14, 11`): $3 \times 11{,}264 + 24{,}576 + 53{,}248 + 2 \times 114{,}688 = 340{,}992$ edges.
   - 4 additional pure-`OM-2` maps (`m = 11, 14, 15, 15`): $11{,}264 + 114{,}688 + 2 \times 245{,}760 = 617{,}472$ edges.
   - Total verified contraction edges: **$958{,}464$ edges**.
3. **Exhaustive Non-Lift `v_sep` Separation (`7/7` Lean-Certified Orbits):**
   - Each of `IDs 2..8` has an explicit nonnegative separating vector $v_{\mathrm{sep}}$ achieving strict negative dot product (`-32` to `-47`) on the new facet while staying strictly `> 0` on ALL `111,645` submodularity, `31,080` coarse MMI, `103,680` $C_7$ pair-merge lifts, `324` `NEW7` lifts, all `5` Hippeläinen $N=8$ entries (`min_hipp8 = 1343..4212`), and all `7,396,872` `SHC@f0a56ab` triple-merge lifts (`min_SHC_7.4M = 4..12`).
4. **Broken-Model Negative Controls (`21/21` Lean 4.36.0 + `5/5` Pure-`OM-2`):**
   - Every Lean 4.36.0 facet module proves `neg_ctrl_1_tampered_contraction_fails`, `neg_ctrl_2_tightened_facet_violated_by_realized_graph`, and `neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_Q8_violates_facet` — all `REFUTED_AS_EXPECTED`.
