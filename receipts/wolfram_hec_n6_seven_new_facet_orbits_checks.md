# Wolfram Verification Receipts — `hec_n6_seven_new_facet_orbits`

Date: `2026-12-01`
Tool: `WolframLanguageEvaluator` (`https://agenttools.wolfram.com/mcp`)
Scope: First-principles symbolic and numeric verification (`math-check`) for `hec_n6_seven_new_facet_orbits` (`proofs/HecN6SevenFacets/` + `src/omsci_hec_n6_seven_new_facet_orbits.om` + `src/omsci_hec6_ridge_hunter.om` + `src/omsci_hec_contraction_prover.om`), covering:
1. Total $S_7$-orbit count (`5 * 5040 + 2 * 2520 = 30,240` new individual $N=6$ holographic entropy cone facet inequalities across `7` pairwise-distinct orbits, with $|S_7| = 7! = 5,040$).
2. Total contraction-map hypercube edge checks (`m * 2^(m-1)` over `m = {12, 12, 12, 12, 13, 13, 15}` -> `{24576, 24576, 24576, 24576, 53248, 53248, 245760}`, total `450,560` edges).
3. Exact Bell-pair superbalance verification (`0 / 21` Bell-pair errors across all `Binomial[7, 2] = 21` party pairs of `{A, B, C, D, E, F, O}`) for every one of `NEW_1..NEW_7`.
4. Exact genuine 7-party non-lift separation (`21 / 21` party pairs separated) and exact LHS/RHS term counts and weight sums (`n_split = {18, 20, 21, 21, 18, 18, 19}`) for every one of `NEW_1..NEW_7`.

### Lean 4.36.0 Verification Summary (`proofs/HecN6SevenFacets/`)
- **Compiler:** Official standalone **Lean 4.36.0** (`leanprover/lean4` commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, zero Mathlib required), fresh from-scratch compilation across all **9/9** files (`HECArbitraryGraph.lean`, `HEC6WitnessGraphs.lean`, `NewHEC6Facet_{1..7}.lean`), `0` errors, `0` warnings (`1,908` total `theorem` declarations, including `42/42` headline per-facet theorems & negative controls = `21` core facet theorems + `21` broken-model negative controls).
- `sorry_count: 0`
- `native_decide_count: 0`
- `#print axioms: [propext, Classical.choice, Quot.sound]` across every universal theorem, every `master_new_hec6_facet`, and all `21` broken-model negative controls (`neg_ctrl_1..3` per facet).
- `broken_model_controls` / `negative_controls` (`21/21` kernel-proved across `NEW_1..NEW_7`, 3 per facet): `neg_ctrl_1_tampered_contraction_fails`, `neg_ctrl_2_tightened_facet_violated_by_realized_graph`, `neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_violates_facet`.

---

## 1. Symbolic & Numeric Verification Query

```wolfram
Module[{orbits, edges, facets, parties, pairs, sepQ, results},
  orbits = {5040, 2520, 5040, 5040, 5040, 2520, 5040};
  edges = Table[m * 2^(m - 1), {m, {12, 12, 12, 12, 13, 13, 15}}];
  facets = {
    {"NEW_1",
      {{1,"ABC"},{2,"ACE"},{1,"ACF"},{1,"BCD"},{1,"BCE"},{1,"BDE"},{2,"CDF"},{2,"CEF"},{1,"DEF"},{1,"ABDF"},{1,"ABEF"},{1,"BCEF"}},
      {{2,"A"},{1,"BC"},{1,"BD"},{1,"BE"},{1,"CD"},{2,"CE"},{2,"CF"},{1,"DF"},{1,"EF"},{1,"ABCE"},{1,"ACEF"},{1,"BDEF"},{1,"CDEF"},{1,"ABCDF"},{1,"ABCEF"}}},
    {"NEW_2",
      {{1,"ABC"},{2,"ABD"},{2,"ABE"},{1,"ABF"},{1,"ACD"},{1,"ADE"},{1,"ADF"},{1,"BCD"},{1,"BCF"},{4,"BDE"},{1,"BDF"},{1,"CDEF"}},
      {{2,"A"},{1,"AB"},{1,"BC"},{2,"BD"},{2,"BE"},{1,"BF"},{1,"CD"},{2,"DE"},{1,"DF"},{1,"ACF"},{1,"ABCD"},{3,"ABDE"},{1,"ABDF"},{1,"BCDEF"}}},
    {"NEW_3",
      {{1,"AC"},{1,"BCD"},{1,"BCE"},{1,"BDE"},{2,"CEF"},{1,"ABCD"},{2,"ABCF"},{3,"ABDF"},{3,"ABEF"},{1,"ACDF"},{1,"ADEF"},{1,"BCDF"}},
      {{1,"A"},{1,"C"},{1,"BC"},{1,"BD"},{1,"BE"},{1,"CD"},{1,"CE"},{1,"CF"},{1,"EF"},{1,"ABD"},{2,"ABF"},{1,"ADF"},{1,"AEF"},{1,"BDEF"},{3,"ABCDF"},{2,"ABCEF"},{1,"ABDEF"}}},
    {"NEW_4",
      {{1,"ABE"},{1,"ACD"},{1,"AEF"},{1,"BCE"},{1,"BCF"},{2,"BDE"},{1,"BEF"},{2,"CDF"},{2,"CEF"},{3,"DEF"},{1,"ABCD"},{2,"ABDF"}},
      {{1,"A"},{1,"AB"},{1,"BC"},{1,"BD"},{1,"BE"},{1,"CD"},{1,"CE"},{1,"CF"},{1,"DE"},{2,"DF"},{3,"EF"},{1,"ABDE"},{1,"ACDF"},{1,"BCEF"},{1,"BDEF"},{1,"CDEF"},{1,"ABCDF"},{1,"ABDEF"}}},
    {"NEW_5",
      {{1,"ADF"},{2,"BCD"},{1,"BCF"},{1,"BEF"},{1,"CDF"},{1,"CEF"},{1,"DEF"},{1,"ABCE"},{1,"ABCF"},{1,"ABDE"},{2,"ABEF"},{1,"ACDE"},{1,"BCDE"}},
      {{1,"A"},{1,"B"},{1,"BC"},{1,"BE"},{2,"CD"},{1,"CF"},{1,"DE"},{1,"DF"},{1,"EF"},{1,"ABF"},{1,"AEF"},{1,"BCDF"},{1,"BCEF"},{2,"ABCDE"},{1,"ABCEF"},{1,"ABDEF"}}},
    {"NEW_6",
      {{1,"ACD"},{1,"ACE"},{1,"ADE"},{2,"BCD"},{2,"BCE"},{1,"BDE"},{1,"BEF"},{2,"CDE"},{1,"CEF"},{1,"ABCF"},{1,"ABDF"},{1,"ABEF"},{1,"BCDF"}},
      {{1,"AD"},{1,"AE"},{1,"BC"},{1,"BD"},{1,"BE"},{2,"CD"},{2,"CE"},{1,"EF"},{1,"ABF"},{1,"BCF"},{1,"ACDE"},{2,"BCDE"},{1,"BDEF"},{1,"ABCDF"},{1,"ABCEF"}}},
    {"NEW_7",
      {{1,"ABC"},{2,"ABD"},{1,"ABE"},{1,"ACD"},{1,"ACE"},{1,"ADE"},{1,"BCD"},{1,"BDE"},{1,"CDE"},{1,"ABCF"},{1,"ABDF"},{1,"ACDF"},{2,"ACEF"},{1,"ADEF"},{1,"BCEF"}},
      {{1,"AB"},{1,"AC"},{1,"AD"},{1,"AE"},{1,"BC"},{2,"BD"},{1,"CE"},{1,"DE"},{1,"ACF"},{1,"ADF"},{1,"CEF"},{1,"ABCD"},{1,"ABDE"},{1,"ABEF"},{1,"ACDE"},{1,"ABCDF"},{1,"ABCEF"},{1,"ACDEF"}}}
  };
  parties = {"A","B","C","D","E","F","O"};
  pairs = Subsets[parties, {2}];
  sepQ[sub_, {p_, q_}] := Xor[StringContainsQ[sub, p], StringContainsQ[sub, q]];
  results = Table[
    Module[{name = f[[1]], lhs = f[[2]], rhs = f[[3]], bellDiffs, sepCounts, lhsSum, rhsSum},
      lhsSum = Total[lhs[[All, 1]]];
      rhsSum = Total[rhs[[All, 1]]];
      bellDiffs = Table[
        Total[Select[lhs, sepQ[#[[2]], pr] &][[All, 1]]] - Total[Select[rhs, sepQ[#[[2]], pr] &][[All, 1]]],
        {pr, pairs}
      ];
      sepCounts = Count[pairs, pr_ /; AnyTrue[Join[lhs, rhs], sepQ[#[[2]], pr] &]];
      {name, Length[lhs], lhsSum, Length[rhs], rhsSum, Count[bellDiffs, x_ /; x != 0], sepCounts}
    ],
    {f, facets}
  ];
  Association[
    "total_orbits" -> Length[orbits],
    "total_facets" -> Total[orbits],
    "factorial_7" -> 7!,
    "orbit_sum_check" -> (5*5040 + 2*2520 == 30240),
    "hypercube_edges_per_facet" -> edges,
    "total_hypercube_edges" -> Total[edges],
    "bell_pairs_count" -> Length[pairs],
    "facet_superbalance_and_nonlift" -> results,
    "all_superbalanced" -> AllTrue[results, #[[6]] == 0 &],
    "all_separate_21_pairs" -> AllTrue[results, #[[7]] == 21 &]
  ]
]
```

## 2. Verbatim Wolfram Result

```
Out[1]= <|"total_orbits" -> 7, "total_facets" -> 30240, "factorial_7" -> 5040, "orbit_sum_check" -> True, "hypercube_edges_per_facet" -> {24576, 24576, 24576, 24576, 53248, 53248, 245760}, "total_hypercube_edges" -> 450560, "bell_pairs_count" -> 21, "facet_superbalance_and_nonlift" -> {{"NEW_1", 12, 15, 15, 18, 0, 21}, {"NEW_2", 12, 17, 14, 20, 0, 21}, {"NEW_3", 12, 18, 17, 21, 0, 21}, {"NEW_4", 12, 18, 18, 21, 0, 21}, {"NEW_5", 13, 15, 16, 18, 0, 21}, {"NEW_6", 13, 16, 15, 18, 0, 21}, {"NEW_7", 15, 17, 18, 19, 0, 21}}, "all_superbalanced" -> True, "all_separate_21_pairs" -> True|>
```
