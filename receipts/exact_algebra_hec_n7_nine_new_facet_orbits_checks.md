# Exact Algebraic & Combinatorial Verification Receipt — `hec_n7_nine_new_facet_orbits`

- **Date:** `2026-12-01`
- **Scope:** First-principles independent exact integer replay (`python3`, arbitrary-precision integers, zero floats; Wolfram Engine not invoked on this host) directly parsing all **11** standalone Lean 4.36.0 files in `proofs/HecN7NineFacets/` and all **9** contraction map binaries `cand7_*_map.bin`:
  1. Exact superbalance (`0 / 28` Bell-pair errors) and genuine 8-party non-liftness (`28 / 28` party pairs separated) across all 9 facets.
  2. Exhaustive `S_8` symmetry audit across all `40,320` permutations of `{A..G, O}`: `9 / 9` pairwise-distinct canonical orbits (`6` completely asymmetric `|Stab| = 1`, `2` involution-symmetric `|Stab| = 2`, `1` order-4 symmetric `|Stab| = 4`), totaling **`292,320`** new individual `N = 7` facet inequalities.
  3. Exhaustive contraction-map verification across all **`87,744`** hypercube edges (`f(0) = 0`, all `7` party boundary occurrences exact, `0` edge violations).
  4. Separating witness `v_sep` audit: strictly negative dot product against `NEW7_k` (`-15` to `-74`), strictly positive (`>= +1`) across all `26,335` non-trivial 8-party submodularity pairs and all `8` other `NEW7_j` facets (`j != k`), complementing Spark's verified `6,804` coarse MMI triples, `2,880` `C_7` permutations, and `28 × 88,058 = 2,465,624` canonical pair-merge lifted `SHC@f0a56ab` `N = 6` `S_7`-orbit reps.

### Standalone Lean 4.36.0 Verification Summary (`proofs/HecN7NineFacets/`)
- **Compiler:** Official standalone **Lean 4.36.0** (`leanprover/lean4` commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, zero Mathlib), fresh from-scratch compilation across all **11/11** files (`2,978,660` exact bytes): **`4,767` public `theorem` declarations** (`0` `private`, `0` `lemma`; `36` headline theorems + `27` broken-model negative controls `neg_ctrl_1..3`), `0` errors, `0` warnings.
- `sorry_count: 0`
- `native_decide_count: 0`
- `#print axioms: [propext, Classical.choice, Quot.sound]` across all 9 `valid_all_finite_graphs_general`, `valid_all_finite_graphs_QNonneg`, `master_new_hec7_facet`, and `27/27` broken-model negative controls (`neg_ctrl_1_tampered_contraction_fails`, `neg_ctrl_2_tightened_facet_violated_by_realized_graph`, `neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_violates_facet`).

| ID | Hash Tag | `m` | `n` | `maxc` | `L_1` | `|Stab|` | `|S_8 · F|` | Edges | `v_sep · F` | `min` submod (`26,335`) | `min` other 8 `NEW7_j` |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | `0xbe753a92be5c68b8` | 7 | 8 | 1 | 15 | 2 | 20,160 | 448 | -15 | +1 | +35 |
| 2 | `0x3d6a1e7e93544f8d` | 8 | 9 | 1 | 17 | 1 | 40,320 | 1,024 | -17 | +1 | +37 |
| 3 | `0xee9e07cd142e0f02` | 8 | 9 | 1 | 17 | 4 | 10,080 | 1,024 | -17 | +1 | +39 |
| 4 | `0xf25550c4b3b55890` | 9 | 11 | 2 | 21 | 1 | 40,320 | 2,304 | -23 | +1 | +23 |
| 5 | `0x6f0295df2a97469d` | 11 | 13 | 2 | 25 | 1 | 40,320 | 11,264 | -27 | +1 | +47 |
| 6 | `0x7a06e9a39b857087` | 11 | 14 | 2 | 26 | 1 | 40,320 | 11,264 | -30 | +12 | +285 |
| 7 | `0x5386316545d68a99` | 11 | 14 | 2 | 26 | 2 | 20,160 | 11,264 | -32 | +9 | +134 |
| 8 | `0x254aed1880c986e1` | 12 | 15 | 2 | 28 | 1 | 40,320 | 24,576 | -32 | +3 | +61 |
| 9 | `0x364f833503e34e4d` | 12 | 22 | 3 | 42 | 1 | 40,320 | 24,576 | -74 | +3 | +64 |
| **Total** | **9 distinct orbits** | — | — | **1..3** | — | — | **292,320** | **87,744** | **< 0** | **>= +1** | **>= +1** |
