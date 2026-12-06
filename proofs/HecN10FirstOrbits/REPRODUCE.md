# Reproducing the Lean 4.36.0 Formal Proofs for `HEC_10` First Four Novel Facet Orbits (`NEW10_1..NEW10_4`)

All formal proofs in `proofs/HecN10FirstOrbits/` are **standalone Lean 4.36.0** (zero Mathlib, zero external packages, zero `sorry`, zero `native_decide`, zero compiler warnings, strictly standard core axioms `[propext, Classical.choice, Quot.sound]`).

## Files

- `proofs/HecN8FiveFacets/HECArbitraryGraph.lean` — Shared universal meta-theorems: arbitrary-finite-nonnegative-weighted-graph contraction-map soundness (`OrderedAddCommMonoid W`, covering `ℝ≥0`, `ℚ≥0`, `ℕ`), `BTree` edge-contraction soundness, `QNonneg` instantiation, and modular-inverse linear independence.
- `proofs/HecN10FirstOrbits/HEC10WitnessGraphs.lean` — N=10 (11-party, 1,023D) infrastructure: canonical 1,023-subset ordering `subset10Mask` (10-bit stride), `RealizedHEC10Vector`, closed-form min-cut theorems (`bell11_certified`, `star11_certified`, `doubleStar11_certified`), all 26 pre-certified realized base families (`baseRay10_realized`), `S_11` boundary-relabeling preservation (`realized10_permute_pack`), 1,023-vector arbitrary-graph validity (`facetVec1023_valid_all_finite_graphs_nat`, `facetVec1023_valid_all_finite_graphs_QNonneg`), and Base-`2^21` Kronecker GMP 1,022×1,023 linear independence (`modp_kron1022_implies_linear_indep`).
- For each `k ∈ {1, 2, 3, 4}`:
  - `NewHEC10Facet_<k>_Common.lean` — Exact 1,023-vector `facetVec`, split contraction `(I_idx, alpha_lhs, J_idx)`, packed `BTree m` contraction map (64-leaf `blk_*` subtrees), decomposed `h_map_edges`, universal arbitrary-graph validity (`valid_all_finite_graphs_general`, `valid_all_finite_graphs_QNonneg`, `valid_all_finite_graphs_1023vec`), and packed rank-1,022 mod-11 inverse matrix `WTree : BTree 10`.
  - `NewHEC10Facet_<k>_Part{1..8}.lean` — 8-way parallelized rank-1,022 witness checks (rows `0..127`, `128..255`, `256..383`, `384..511`, `512..639`, `640..767`, `768..895`, `896..1021`: `w_valid_*`, `real_r_*`, `tight_r_*`, `match_r_*`, `inv_r_*`).
  - `NewHEC10Facet_<k>.lean` — Master facet theorem (`master_new_hec10_facet`: arbitrary-graph validity + 1,022 linearly independent realized tight 11-party graphs + strictly positive realized interior ray) and 3 broken-model negative controls (`neg_ctrl_1_tampered_contraction_fails`, `neg_ctrl_2_tightened_facet_violated_by_realized_graph`, `neg_ctrl_3_separating_vector_passes_known_violates_facet` checking all 55 SA + 360 singleton SSA + 120 singleton MMI + all 32 known N<=10/lifted inequalities = 567 total inside the Lean 4 kernel while `dot < 0`).

## Certified Orbits Summary

| Orbit | Hash | `m` | `n_split` | `lhs_wt` | `max_c` | `|Stab(S_11)|` | `|Orbit|` | Rank (mod `p=11`) | Neg Controls |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `NEW10_1` | `0x18fd53d9c82b02ef` | 16 | 18 | 16 | 2 | 6 (`S_3`) | 6,652,800 | 1,022/1,022 | 3 |
| `NEW10_2` | `0x0aba6d433f05c2e4` | 12 | 13 | 12 | 1 | 6 (`S_3`) | 6,652,800 | 1,022/1,022 | 3 |
| `NEW10_3` | `0x0ce9412edc668d7f` | 13 | 15 | 13 | 2 | 6 (`S_3`) | 6,652,800 | 1,022/1,022 | 3 |
| `NEW10_4` | `0xa8d169f30bdbe072` | 16 | 21 | 19 | 2 | 6 (`S_3`) | 6,652,800 | 1,022/1,022 | 3 |

## Exact Reproduction Commands (Lean 4.36.0)

Run from the repository root:

```sh
export LEAN_PATH=proofs/HecN8FiveFacets:proofs/HecN10FirstOrbits
LEAN="${LEAN:-$HOME/.elan/bin/lean}"

# 1. Shared arbitrary-graph & N=10 witness infrastructure
$LEAN -o proofs/HecN8FiveFacets/HECArbitraryGraph.olean proofs/HecN8FiveFacets/HECArbitraryGraph.lean
$LEAN -o proofs/HecN10FirstOrbits/HEC10WitnessGraphs.olean proofs/HecN10FirstOrbits/HEC10WitnessGraphs.lean

# 2. Common modules (contraction maps + universal arbitrary-graph validity)
for k in 1 2 3 4; do
  $LEAN -j 2 -o proofs/HecN10FirstOrbits/NewHEC10Facet_${k}_Common.olean \
             proofs/HecN10FirstOrbits/NewHEC10Facet_${k}_Common.lean
done

# 3. Parallel rank-1022 witness parts (8 parts per facet, <= 8 concurrent cores)
(for k in 1 2 3 4; do for p in 1 2 3 4 5 6 7 8; do echo "$k $p"; done; done) | \
  xargs -P 8 -n 2 sh -c '
    "$0" -j 1 -o "proofs/HecN10FirstOrbits/NewHEC10Facet_${1}_Part${2}.olean" \
              "proofs/HecN10FirstOrbits/NewHEC10Facet_${1}_Part${2}.lean"
  ' "$LEAN"

# 4. Master facet theorems + 3 negative controls + #print axioms
for k in 1 2 3 4; do
  $LEAN -j 1 -o proofs/HecN10FirstOrbits/NewHEC10Facet_${k}.olean \
             proofs/HecN10FirstOrbits/NewHEC10Facet_${k}.lean
done
```

## Axiom & Hygiene Verification

```sh
grep -rnE '\b(sorry|admit|native_decide|axiom)\b' proofs/HecN10FirstOrbits/*.lean
# Expected: 0 matches (exit code 1)
```

Verbatim Spark Lean 4.36.0 `#print axioms` output is recorded in `experiments/hec_n10_first_orbits/spark_lean436_axioms.txt`.
