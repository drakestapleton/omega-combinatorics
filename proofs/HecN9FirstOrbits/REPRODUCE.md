# Reproducing the Lean 4.36.0 Formal Proofs for `HEC_9` First Four Novel Facet Orbits (`NEW9_1..NEW9_4`)

All formal proofs in `proofs/HecN9FirstOrbits/` are **standalone Lean 4.36.0** (zero Mathlib, zero external packages, zero `sorry`, zero `native_decide`, zero compiler warnings, strictly standard core axioms `[propext, Classical.choice, Quot.sound]`).

## Files

- `proofs/HecN8FiveFacets/HECArbitraryGraph.lean` — Shared universal meta-theorems: arbitrary-finite-nonnegative-weighted-graph contraction-map soundness (`OrderedAddCommMonoid W`, covering `ℝ≥0`, `ℚ≥0`, `ℕ`), `BTree` edge-contraction soundness, `QNonneg` instantiation, and modular-inverse linear independence.
- `proofs/HecN9FirstOrbits/HEC9WitnessGraphs.lean` — N=9 (10-party, 511D) infrastructure: canonical 511-subset ordering `subset9Mask`, `RealizedHEC9Vector`, closed-form min-cut theorems (`bell10_certified`, `star10_certified`, `doubleStar10_certified`), all 21 pre-certified realized base families (`baseRay9_realized`), `S_10` boundary-relabeling preservation (`realized9_permute_pack`), 511-vector arbitrary-graph validity (`facetVec511_valid_all_finite_graphs_nat`, `facetVec511_valid_all_finite_graphs_QNonneg`), and Base-`2^20` Kronecker GMP 510×511 linear independence (`modp_kron510_implies_linear_indep`).
- For each `k ∈ {1, 2, 3, 4}`:
  - `NewHEC9Facet_<k>_Common.lean` — Exact 511-vector `facetVec`, split contraction `(I_idx, alpha_lhs, J_idx)`, packed `BTree m` contraction map (64-leaf `blk_*` subtrees), decomposed `h_map_edges`, universal arbitrary-graph validity (`valid_all_finite_graphs_general`, `valid_all_finite_graphs_QNonneg`, `valid_all_finite_graphs_511vec`), and packed rank-510 mod-11 inverse matrix `WTree`.
  - `NewHEC9Facet_<k>_Part{1..4}.lean` — Parallelized rank-510 witness checks (rows `0..127`, `128..255`, `256..383`, `384..509`: `w_valid_*`, `real_r_*`, `tight_r_*`, `match_r_*`, `inv_r_*`).
  - `NewHEC9Facet_<k>.lean` — Master facet theorem (`master_new_hec9_facet`: arbitrary-graph validity + 510 linearly independent realized tight 10-party graphs + strictly positive realized interior ray) and 3 broken-model negative controls (`neg_ctrl_1_tampered_contraction_fails`, `neg_ctrl_2_tightened_facet_violated_by_realized_graph`, `neg_ctrl_3_separating_vector_passes_known_violates_facet` checking all 45 SA + 252 singleton SSA + 84 singleton MMI + all 28 known N=9/lifted inequalities inside the Lean 4 kernel while `dot < 0`).

## Certified Orbits Summary

| Orbit | Hash | `m` | `n_split` | `lhs_wt` | `max_c` | `|Stab(S_10)|` | `|Orbit|` | Rank (mod `p=11`) | Neg Controls |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `NEW9_1` | `0xa924bc8760e83a8c` | 14 | 17 | 15 | 2 | 1 | 3,628,800 | 510/510 | 3 |
| `NEW9_2` | `0xba3b07faffac064c` | 14 | 17 | 15 | 2 | 1 | 3,628,800 | 510/510 | 3 |
| `NEW9_3` | `0x9f96fd61304ddca4` | 14 | 16 | 14 | 2 | 1 | 3,628,800 | 510/510 | 3 |
| `NEW9_4` | `0x9601ef99a58072c0` | 13 | 16 | 14 | 2 | 1 | 3,628,800 | 510/510 | 3 |

## Exact Reproduction Commands (Lean 4.36.0)

Run from the repository root:

```sh
export LEAN_PATH=proofs/HecN8FiveFacets:proofs/HecN9FirstOrbits
LEAN="${LEAN:-$HOME/.elan/bin/lean}"

# 1. Shared arbitrary-graph & N=9 witness infrastructure
$LEAN -o proofs/HecN8FiveFacets/HECArbitraryGraph.olean proofs/HecN8FiveFacets/HECArbitraryGraph.lean
$LEAN -o proofs/HecN9FirstOrbits/HEC9WitnessGraphs.olean proofs/HecN9FirstOrbits/HEC9WitnessGraphs.lean

# 2. Common modules (contraction maps + universal arbitrary-graph validity)
for k in 1 2 3 4; do
  $LEAN -o proofs/HecN9FirstOrbits/NewHEC9Facet_${k}_Common.olean \
           proofs/HecN9FirstOrbits/NewHEC9Facet_${k}_Common.lean
done

# 3. Parallel rank-510 witness parts (4 parts per facet)
printf "1 1\n1 2\n1 3\n1 4\n2 1\n2 2\n2 3\n2 4\n3 1\n3 2\n3 3\n3 4\n4 1\n4 2\n4 3\n4 4\n" | \
  xargs -P 8 -n 2 sh -c '
    "$0" -j 2 -o "proofs/HecN9FirstOrbits/NewHEC9Facet_${1}_Part${2}.olean" \
              "proofs/HecN9FirstOrbits/NewHEC9Facet_${1}_Part${2}.lean"
  ' "$LEAN"

# 4. Master facet theorems + 3 negative controls + #print axioms
for k in 1 2 3 4; do
  $LEAN -o proofs/HecN9FirstOrbits/NewHEC9Facet_${k}.olean \
           proofs/HecN9FirstOrbits/NewHEC9Facet_${k}.lean
done
```

## Axiom & Hygiene Verification

```sh
grep -rnE '\b(sorry|admit|native_decide|axiom)\b' proofs/HecN9FirstOrbits/*.lean
# Expected: 0 matches (exit code 1)
```

Verbatim Spark Lean 4.36.0 `#print axioms` output is recorded in `experiments/hec_n9_first_orbits/spark_lean436_axioms.txt`.
