# Exact Algebraic & Combinatorial Verification Receipt — `hec_n8_five_new_facet_orbits`

- **Date:** `2026-12-01`
- **Scope:** First-principles independent exact integer replay (`python3`, arbitrary-precision integers, zero floats; Wolfram Engine not invoked on this host) directly parsing all **7** standalone Lean 4.36.0 files in `proofs/HecN8FiveFacets/` and all **5** contraction map binaries `cand8_*_*.bin`:
  1. Exact superbalance (`0 / 180` Bell-pair errors) and genuine 9-party non-liftness (`180 / 180` party pairs separated) across all 5 facets.
  2. Exhaustive `S_9` symmetry audit across all `362,880` permutations of `{A..H, O}`: `5 / 5` pairwise-distinct canonical orbits, all `5` completely asymmetric (`|Stab| = 1`, `|S_9 · F| = 362,880`), totaling **`1,814,400`** new individual `N = 8` facet inequalities (`0` cross-orbit collisions).
  3. Exhaustive contraction-map verification across all **`132,096`** hypercube edges (`21,504` map vertices, `f(0) = 0`, all `40 / 40` party boundary occurrences exact, `0` edge violations).
  4. Separating witness `v_sep` audit: strictly negative dot product against `NEW8_k` (`-24` to `-39`), strictly positive (`>= +1`) across all `4` other `NEW8_j` facets (`j != k`), complementing Spark's independent `verify_all_new8_facets.py` audit of all `111,645` non-trivial 9-party submodularity pairs (`>= +4`), all `31,080` coarse MMI triples (`>= +1`), all `103,680` `36 x S_8 · C_7` pair-merge lifts (`>= +684`), all `324` `36 x NEW7_1..9` lifts (`>= +86`), all `5` Hippeläinen `N = 8` inequalities (`>= +1,388`), all `7,396,872` `84 x SHC@f0a56ab` triple-merge lifts (`>= +4`), and `1,530` Edmonds-Karp max-flows.

### Standalone Lean 4.36.0 Verification Summary (`proofs/HecN8FiveFacets/`)
- **Compiler:** Official standalone **Lean 4.36.0** (`leanprover/lean4` commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, zero Mathlib), fresh from-scratch compilation across all **7/7** files (`5,213,796` exact bytes): **`6,557` public `theorem` declarations** (`0` `private`, `0` `lemma`; `20` headline theorems + `15` broken-model negative controls `neg_ctrl_1..3`), `0` errors, `0` warnings.
- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]` across all 5 `valid_all_finite_graphs_general`, `valid_all_finite_graphs_QNonneg`, `master_new_hec8_facet`, and `15/15` broken-model negative controls.
- `broken_model_controls`: `15/15` executed (`neg_ctrl_1_tampered_contraction_fails`, `neg_ctrl_2_tightened_facet_violated_by_realized_graph`, `neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_Q8_violates_facet` across `NewHEC8Facet_1..5`) — `REFUTED_AS_EXPECTED` (`refuted: true`).

| ID | Hash Tag | `m` | `n` | `max|c|` | `L_1` | `|Stab|` | `|S_9 · F|` | Edges | `v_sep · F` | `min` other 4 `NEW8_j` |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | `0xa1e84cd7b021f5f9` | 10 | 12 | 2 | 22 | 1 | 362,880 | 5,120 | -24 | +212 |
| 2 | `0xc8ae01eb155498d9` | 12 | 14 | 2 | 26 | 1 | 362,880 | 24,576 | -28 | +374 |
| 3 | `0xd33afcbfebc026ed` | 12 | 14 | 2 | 26 | 1 | 362,880 | 24,576 | -28 | +170 |
| 4 | `0xde893f8cceb6033e` | 12 | 16 | 3 | 29 | 1 | 362,880 | 24,576 | -39 | +258 |
| 5 | `0x0f937b68d28fd320` | 13 | 16 | 2 | 30 | 1 | 362,880 | 53,248 | -36 | +258 |
| **Total** | **5 distinct orbits** | — | — | **2..3** | — | **1** | **1,814,400** | **132,096** | **< 0** | **>= +1** |
