# Reproducing the Lean 4.36.0 Formal Proofs for the Universal All-`N` HEC Infinite Family & Symmetric `HEC_9` Orbits (`SYM9_1..SYM9_3`)

All 20 formal proof files in `proofs/HecInfiniteAndSym9/` are **standalone Lean 4.36.0** (zero Mathlib, zero external packages, zero `sorry`, zero `native_decide`, zero compiler warnings, strictly standard core axioms `[propext, Classical.choice, Quot.sound]`).

## Files

- `proofs/HecN8FiveFacets/HECArbitraryGraph.lean` — Shared universal meta-theorems: arbitrary-finite-nonnegative-weighted-graph contraction-map soundness (`OrderedAddCommMonoid W`), `BTree` edge-contraction soundness, `QNonneg` instantiation, and modular-inverse linear independence.
- `proofs/HecN9FirstOrbits/HEC9WitnessGraphs.lean` — N=9 (10-party, 511D) witness infrastructure: `subset9Mask`, `RealizedHEC9Vector`, 21 pre-certified realized base families (`baseRay9_realized`), `S_10` boundary-relabeling preservation (`realized9_permute_pack`), and Base-`2^20` Kronecker GMP 510×511 linear independence (`modp_kron510_implies_linear_indep`).
- `proofs/HecInfiniteAndSym9/ScaledContractionSoundness.lean` — Universal scaled contraction-map soundness (`scaled_contraction_soundness_general`, `scaled_contraction_soundness_nat`, `scaled_contraction_soundness_QNonneg`, `scaled_direct_contraction_soundness_general`), universal arbitrary-`N` infinite-family contraction-composition & subset-popcount bridge lemmas (`contraction_comp_soundness`, `universal_family_edge_contraction_soundness`, `subPopcount_flipBit_eq`, `FamilySeparatesAllPairs`), plus 3 broken-model negative controls (`neg_ctrl_1_scale_zero_breaks_soundness_nat`, `neg_ctrl_2_scale_zero_breaks_soundness_QNonneg`, `neg_ctrl_3_tampered_contraction_fails`).
- `proofs/HecInfiniteAndSym9/InfiniteHECFamily.lean` — Universal All-`N` Telescoping MMI-Gluing Theorem (`glueIter_soundness`) and canonical closed-form all-`N` family `G^k(C_5)` (`N = 5 + k`, all `k : Nat`, covering every integer `N ≥ 5`, both even and odd `N`):
  - `infinite_hec_family_soundness` (any `OrderedAddCommMonoid W`), `infinite_hec_family_soundness_nat`, `infinite_hec_family_soundness_QNonneg`
  - `infinite_hec_family_all_pair_sep` (strictly non-lift: all `(N+1) choose 2` pairs separated for every `k : Nat`)
  - `infinite_hec_family_superbalanced` (0 Bell-pair violations for every `k : Nat`)
  - `infinite_hec_family_vsep_violates` (`dot(G^k(C_5), v_sep k) = -1 < 0` for every `k : Nat`)
  - `infinite_hec_family_vsep_satisfies_SA_SSA_MMI` (universal SA, SSA, MMI clearance for every `N` and all disjoint `A, B, C`)
  - 3 broken-model negative controls (`neg_ctrl_1_tampered_mmi_gadget_fails`, `neg_ctrl_2_trivial_lift_fails_all_pair_sep`, `neg_ctrl_3_tampered_vsep_violates_mmi`).
  - Honest scope: for `k ≥ 1`, `G^k(C_5)` is a glued sum `C_5 + ∑ MMI_t` with exact term cancellation (NOT claimed to be an extreme facet for `k ≥ 1`).
- For each `j ∈ {1, 2, 3}` (`SYM9_1`, `SYM9_2`, `SYM9_3`):
  - `SymHEC9Facet_<j>_Common.lean` — Exact 511-vector `facetVec`, split contraction `(I_idx, alpha_lhs, J_idx)`, packed `BTree m` contraction map (64-leaf `blk_*` subtrees), decomposed `h_map_edges`, universal arbitrary-graph validity (`valid_all_finite_graphs_general`, `valid_all_finite_graphs_QNonneg`, `valid_all_finite_graphs_511vec`), kernel-verified non-trivial `S_10` stabilizer generator theorems (`stabGen_0_preserves_facet`, `stabGen_1_preserves_facet`), and packed rank-510 mod-11 inverse matrix `WTree`.
  - `SymHEC9Facet_<j>_Part{1..4}.lean` — Parallelized rank-510 witness checks (rows `0..127`, `128..255`, `256..383`, `384..509`: `w_valid_*`, `real_r_*`, `tight_r_*`, `match_r_*`, `inv_r_*`).
  - `SymHEC9Facet_<j>.lean` — Master facet theorem (`master_sym_hec9_facet`: arbitrary-graph validity + 510 linearly independent realized tight 10-party graphs + strictly positive realized interior ray) and 3 broken-model negative controls (`neg_ctrl_1_tampered_contraction_fails`, `neg_ctrl_2_tightened_facet_violated_by_realized_graph`, `neg_ctrl_3_separating_vector_passes_known_violates_facet` checking all 409 known N=9 inequalities inside the Lean 4 kernel while `dot < 0`).

## Certified Orbits & Compilation Summary (Spark Lean 4.36.0)

| Target | Hash | `m` | `n_split` | `lhs_wt` | `|Stab(S_10)|` | Group | `|Orbit|` | Rank (mod `p=11`) | Neg Controls | Spark Compile (`Common` / `Parts` / `Master`) |
|---|---|---:|---:|---:|---:|---|---:|---:|---:|---|
| `ScaledContractionSoundness` | — | — | — | — | — | — | — | — | 3 | `2s` (`0` warnings) |
| `InfiniteHECFamily` (`∀ k : Nat`) | — | `5+2k` | `6+3k` | `5+2k` | — | — | `∞` (`N ≥ 5`) | — | 3 | `3s` (`0` warnings) |
| `SYM9_1` | `0xc96292c113dd18b5` | 13 | 16 | 14 | 6 | `S_3 (D_3)` | 604,800 | 510/510 | 3 | `47s` / `820–1031s` / `7s` (`0` warnings) |
| `SYM9_2` | `0xd7664db8bd6c3123` | 16 | 18 | 17 | 6 | `S_3 (D_3)` | 604,800 | 510/510 | 3 | `453s` / `617–731s` / `7s` (`0` warnings) |
| `SYM9_3` | `0x7610acd95b240733` | 16 | 18 | 16 | 3 | `Z_3` | 1,209,600 | 510/510 | 3 | `488s` / `244–454s` / `7s` (`0` warnings) |

- Total: **20 `.lean` files**, **8,702 theorems**, **15 broken-model negative controls** (`neg_ctrl_*`), **2,419,200** new symmetric Cone 9 facets + universal `∀ k : Nat` infinite family (`N = 5 + k`).

## Exact Reproduction Commands (Lean 4.36.0)

Run from the repository root:

```sh
export LEAN_PATH=proofs/HecN8FiveFacets:proofs/HecN9FirstOrbits:proofs/HecInfiniteAndSym9
LEAN="${LEAN:-$HOME/.elan/bin/lean}"

# 1. Shared arbitrary-graph & N=9 witness infrastructure
$LEAN -j 4 -o proofs/HecN8FiveFacets/HECArbitraryGraph.olean proofs/HecN8FiveFacets/HECArbitraryGraph.lean
$LEAN -j 4 -o proofs/HecN9FirstOrbits/HEC9WitnessGraphs.olean proofs/HecN9FirstOrbits/HEC9WitnessGraphs.lean

# 2. Scaled contraction soundness & universal all-N infinite family
$LEAN -j 4 -o proofs/HecInfiniteAndSym9/ScaledContractionSoundness.olean proofs/HecInfiniteAndSym9/ScaledContractionSoundness.lean
$LEAN -j 4 -o proofs/HecInfiniteAndSym9/InfiniteHECFamily.olean proofs/HecInfiniteAndSym9/InfiniteHECFamily.lean

# 3. Symmetric Cone 9 common modules (3 parallel, -j 2)
printf "1\n2\n3\n" | xargs -P 3 -I{} \
  "$LEAN" -j 2 -o "proofs/HecInfiniteAndSym9/SymHEC9Facet_{}_Common.olean" \
                  "proofs/HecInfiniteAndSym9/SymHEC9Facet_{}_Common.lean"

# 4. Parallel rank-510 witness parts (4 parallel, -j 2)
printf "1 1\n1 2\n1 3\n1 4\n2 1\n2 2\n2 3\n2 4\n3 1\n3 2\n3 3\n3 4\n" | \
  xargs -P 4 -n 2 sh -c '
    "$0" -j 2 -o "proofs/HecInfiniteAndSym9/SymHEC9Facet_${1}_Part${2}.olean" \
              "proofs/HecInfiniteAndSym9/SymHEC9Facet_${1}_Part${2}.lean"
  ' "$LEAN"

# 5. Master facet theorems + 3 negative controls + #print axioms
for k in 1 2 3; do
  $LEAN -j 2 -o "proofs/HecInfiniteAndSym9/SymHEC9Facet_${k}.olean" \
                "proofs/HecInfiniteAndSym9/SymHEC9Facet_${k}.lean"
done
```

## Axiom & Hygiene Verification

```sh
grep -rnE '\b(sorry|admit|native_decide|axiom)\b' proofs/HecInfiniteAndSym9/*.lean
# Expected: 0 matches (exit code 1)
grep -c "warning:" experiments/hec_infinite_family_and_sym9/spark_lean436_axioms.txt
# Expected: 0
```

Verbatim Spark Lean 4.36.0 `#print axioms` output is recorded in `experiments/hec_infinite_family_and_sym9/spark_lean436_axioms.txt`.
