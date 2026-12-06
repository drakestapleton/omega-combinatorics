# Exact-Algebra & Zero-Wolfram Open Verification Checks: `hec_n9_first_orbits`

- **Policy:** Zero Wolfram MCP (`wolfram-math` unused per standing open-oracle policy). Honest CPU-only (DGX Spark Grace, Apple Silicon, Raspberry Pi 5; zero C/GCC, zero CUDA, zero decoupled GPU claims).
- **Open Oracles Used:**
  1. Pure Seeded `OM-2` 466D/511D Ridge Hunter (`src/omsci_hec9_ridge_hunter.om`), 464D Ridge Walker (`src/omsci_hec9_ridge_walker.om`), Sparse-Domain AC-3/MRV Contraction-Map Prover (`src/omsci_hec9_contraction_prover.om`), and Exact $S_{10}$ Orbit/Separation Verifier (`src/omsci_hec9_orbit_sep.om`).
  2. Standalone Zero-Mathlib Lean 4.36.0 (`proofs/HecN9FirstOrbits/`, 25 files, `10,599` theorems, `12` broken-model negative controls, `0 sorry`, `0 native_decide`, standard core axioms `[propext, Classical.choice, Quot.sound]`).
  3. Pure Seeded `OM-2` Live Verifier & Capsule Sealer (`src/omsci_hec_n9_first_orbits.om`, `omega-inspector scan --strict --json`: `CLEAN`, `max_regs=14`, `reg_over=0`; `omega-inspector verify-capsule`: `rc=0, PASS`).

## Exact Combinatorial & Polyhedral Checks Verified

1. **Four Pairwise-$S_{10}$-Distinct Brand-New $N=9$ Facet Orbits (`14,515,200` Total Facets):**
   - Strictly disjoint under all $10! = 3{,}628{,}800$ permutations from all `28` known reference inequalities (`4` genuine $N=9$ topological facets `C_9`, `I_3_7`, `I_5_5`, `RP2_5`; `2` non-facet Hippeläinen $N=9$ star inequalities `G9`, `H9`; `22` $N=7,8$ lifts `LIFT_NEW8_1..5`, `LIFT_NEW8Deep_1..11`, `LIFT_Q8A/R8/Q8/Q8'/Q8''`, `LIFT_C_7`) and pairwise disjoint from each other:
     - `NEW9_1` (`0xa924bc8760e83a8c`): `(m, n) = (14, 17)`, `lhs_wt = 15`, `max|c| = 2`, `45/45` pair-sep, `0/45` superbalanced, `3,518` tight rays, `|Stab| = 1`, `|Orb| = 3,628,800`, `114,688` contraction edges, rank `510/510` over $\mathbb{Q}$.
     - `NEW9_2` (`0xba3b07faffac064c`): `(m, n) = (14, 17)`, `lhs_wt = 15`, `max|c| = 2`, `45/45` pair-sep, `0/45` superbalanced, `3,181` tight rays, `|Stab| = 1`, `|Orb| = 3,628,800`, `114,688` contraction edges, rank `510/510` over $\mathbb{Q}$.
     - `NEW9_3` (`0x9f96fd61304ddca4`): `(m, n) = (14, 16)`, `lhs_wt = 14`, `max|c| = 2`, `45/45` pair-sep, `0/45` superbalanced, `6,717` tight rays, `|Stab| = 1`, `|Orb| = 3,628,800`, `114,688` contraction edges, rank `510/510` over $\mathbb{Q}$.
     - `NEW9_4` (`0x9601ef99a58072c0`): `(m, n) = (13, 16)`, `lhs_wt = 14`, `max|c| = 2`, `45/45` pair-sep, `0/45` superbalanced, `3,301` tight rays, `|Stab| = 1`, `|Orb| = 3,628,800`, `53,248` contraction edges, rank `510/510` over $\mathbb{Q}$.
   - Grand total: `4 × 3,628,800 = 14,515,200` new facet inequalities and `3 × 114,688 + 53,248 = 397,312` verified hypercube contraction edges.
2. **Exact Realized 10-Party Rank `510/510` Over $\mathbb{Q}$ (`465` Realized + `45` Bell):**
   - Realized bank (`16,563` non-Bell rays from `13` 1-bulk stars + `7` 2-bulk double-stars) has exact rank `466/466` (`511/511` with `45` Bell rays).
   - For each of `NEW9_1..NEW9_4`, `465` tight realized star/double-star rays + `45` Bell rays satisfy `M · v = 0` identically over $\mathbb{Z}$ and attain exact rank `510/510` over $\mathbb{Q}$ (verified mod `10^9+7`, mod `998244353`, and inside Lean 4.36.0 via Base-$2^{20}$ Kronecker GMP mod-11 inverse certificates).
3. **Explicit Nonnegative Separating Vectors `v_sep` (`4 × 4` Cross-Dot Matrix):**
   - `NEW9_1`: `[-2, 542, 440, 517]`, `min_known_dot = 256`
   - `NEW9_2`: `[468, -2, 372, 20]`, `min_known_dot = 256`
   - `NEW9_3`: `[722, 872, -1, 846]`, `min_known_dot = 190`
   - `NEW9_4`: `[446, 28, 386, -2]`, `min_known_dot = 252`
   - All 4 `v_sep` vectors verified `>= 0` on all `28` known inequalities, `45` SA, `11,475` 10-party SSA, `120` single-party MMI, and `34,105` disjoint-subset 9-party MMI instances.
4. **Broken-Model Negative Controls (`12/12` Lean 4.36.0 + `6/6` Pure-`OM-2` Runtime):**
   - `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`
   - `broken_model_controls: 12/12 executed (neg_ctrl_1_tampered_contraction_fails, neg_ctrl_2_tightened_facet_violated_by_realized_graph, neg_ctrl_3_separating_vector_passes_known_violates_facet across NewHEC9Facet_1..4) — REFUTED_AS_EXPECTED (refuted: true)`
