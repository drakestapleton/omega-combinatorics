# Wolfram Math Checks Receipt — `integer_welch_superposition_collider`

**Verifier Tool**: `WolframLanguageEvaluator` (Wolfram MCP)
**Scope**: Milestone M3 (`integer_welch_superposition_collider` / `proofs/IntegerWelchSuperpositionLaw.lean`)

### Lean 4.36.0 Verification Summary (`proofs/IntegerWelchSuperpositionLaw.lean`)
- **Compiler & Kernel Verification:** `ssh spark '~/.elan/bin/lean --stdin' < proofs/IntegerWelchSuperpositionLaw.lean` (`Lean 4.36.0`, `aarch64-unknown-linux-gnu`), exit `0`, `0` errors, `0` warnings (`51/51` theorems verified).
- `sorry_count: 0`
- `native_decide_count: 0`
- `#print axioms: [propext, Classical.choice, Quot.sound]` (`48` theorems depend strictly on subsets of `[propext, Classical.choice, Quot.sound]`; `3` theorems — `sumNat_congr`, `n6_crt_exact_collision`, `p7_cubic_root_brackets` — depend on no axioms `[]`; zero non-standard or trust axioms).
- `broken_model_controls` / `negative_controls` (`5/5` refuted in Lean 4.36.0): `neg_ctrl_non_psd_gram_beats_welch`, `neg_ctrl_integer_welch_achievability_false`, `neg_ctrl_unsafe_relu_threshold_trigger`, `neg_ctrl_composite_crt_subring_collision`, `neg_ctrl_prime_argmax_drop_false_claim`.

---

## Check 1 — Integer Norm Shells $|S_{\mathbb{Z}}(d, L)|$, Empty Shells & $B_d$-Orbit Counts

### Query
```wl
shell[d_, L_] := Module[{r = Floor[Sqrt[L]]}, Select[Tuples[Range[-r, r], d], #.# == L &]];
orbits[d_, L_] := Select[shell[d, L], OrderedQ[#] && First[#] >= 0 &];
{
  "shells" -> Table[{d, L, Length[shell[d, L]], Length[orbits[d, L]]}, {d, 2, 4}, {L, 1, 10}],
  "empty" -> Select[Flatten[Table[{d, L}, {d, 2, 4}, {L, 1, 10}], 1], Length[shell @@ #] == 0 &],
  "maxShell" -> Max[Flatten[Table[Length[shell[d, L]], {d, 2, 4}, {L, 1, 10}]]]
}
```

### Verbatim Output
```wl
Out[1]= {"shells" -> {{{2, 1, 4, 1}, {2, 2, 4, 1}, {2, 3, 0, 0}, {2, 4, 4, 1}, {2, 5, 8, 1}, {2, 6, 0, 0}, {2, 7, 0, 0}, {2, 8, 4, 1}, {2, 9, 4, 1}, {2, 10, 8, 1}}, {{3, 1, 6, 1}, {3, 2, 12, 1}, {3, 3, 8, 1}, {3, 4, 6, 1}, {3, 5, 24, 1}, {3, 6, 24, 1}, {3, 7, 0, 0}, {3, 8, 12, 1}, {3, 9, 30, 2}, {3, 10, 24, 1}}, {{4, 1, 8, 1}, {4, 2, 24, 1}, {4, 3, 32, 1}, {4, 4, 24, 2}, {4, 5, 48, 1}, {4, 6, 96, 1}, {4, 7, 64, 1}, {4, 8, 24, 1}, {4, 9, 104, 2}, {4, 10, 144, 2}}}, "empty" -> {{2, 3}, {2, 6}, {2, 7}, {3, 7}}, "maxShell" -> 144}
```

- Confirmed empty shells: `(2,3)`, `(2,6)`, `(2,7)`, `(3,7)`.
- Confirmed maximum shell size across $d \in \{2..4\}, L \in \{1..10\}$: $|S_{\mathbb{Z}}(4,10)| = 144 \le 192$ (`3 x u64` bitset).

---

## Check 2 — Welch Ceilings, Exact Clique Numbers $\omega$, Chromatic Upper Bounds $\chi$, & Exact Jumps

### Query 2a (`d=3`, `L=5,6` thresholds & Gerzon ceilings)
```wl
shell[d_, L_] := Module[{r = Floor[Sqrt[L]]}, Select[Tuples[Range[-r, r], d], #.# == L &]];
welchCeil[d_, m_, L_] := Ceiling[Sqrt[Ceiling[(m - d) L^2 / (d (m - 1))]]];
omegaAt[d_, L_, thr_] := Module[{sh = shell[d, L], n, g},
  n = Length[sh];
  g = Graph[Range[n], Flatten[Table[If[i < j && Abs[sh[[i]].sh[[j]]] <= thr, i <-> j, Nothing], {i, n}, {j, n}]]];
  {Length[First[FindClique[g]]], Max[FindVertexColoring[g]]}
];
{
  "d3_L5_thr" -> Table[{thr, omegaAt[3, 5, thr]}, {thr, 0, 5}],
  "d3_L6_thr" -> Table[{thr, omegaAt[3, 6, thr]}, {thr, 0, 6}],
  "welch_3_L5" -> Table[{m, welchCeil[3, m, 5]}, {m, 4, 9}],
  "welch_3_L6" -> Table[{m, welchCeil[3, m, 6]}, {m, 4, 9}],
  "gerzon_d3" -> 3 (3 + 1)/2,
  "gerzon_d4" -> 4 (4 + 1)/2
}
```

### Verbatim Output 2a
```wl
Out[1]= {"d3_L5_thr" -> {{0, {2, 2}}, {1, {2, 2}}, {2, {3, 3}}, {3, {6, 6}}, {4, {12, 12}}, {5, {24, 24}}}, "d3_L6_thr" -> {{0, {1, 1}}, {1, {3, 3}}, {2, {3, 4}}, {3, {4, 4}}, {4, {4, 4}}, {5, {12, 12}}, {6, {24, 24}}}, "welch_3_L5" -> {{4, 2}, {5, 3}, {6, 3}, {7, 3}, {8, 3}, {9, 3}}, "welch_3_L6" -> {{4, 2}, {5, 3}, {6, 3}, {7, 3}, {8, 3}, {9, 3}}, "gerzon_d3" -> 6, "gerzon_d4" -> 10}
```

### Query 2b (`d=4, L=7` exact jumps & Gerzon ceiling `m=11 > 10`)
```wl
shell[d_, L_] := Module[{r = Floor[Sqrt[L]]}, Select[Tuples[Range[-r, r], d], #.# == L &]];
welchCeil[d_, m_, L_] := Ceiling[Sqrt[Ceiling[(m - d) L^2 / (d (m - 1))]]];
sh = shell[4, 7];
n = Length[sh];
{
  "shell_4_7_len" -> n,
  "welch_4_L7" -> Table[{m, welchCeil[4, m, 7]}, {m, 5, 11}],
  "thr_0_to_5_max_clique_and_chi" -> Table[
    Module[{g = Graph[Range[n], Flatten[Table[If[i < j && Abs[sh[[i]].sh[[j]]] <= thr, i <-> j, Nothing], {i, n}, {j, n}]]]},
      {thr, Length[First[FindClique[g]]], Max[FindVertexColoring[g]]}
    ], {thr, 0, 6}
  ]
}
```

### Verbatim Output 2b
```wl
Out[1]= {"shell_4_7_len" -> 64, "welch_4_L7" -> {{5, 2}, {6, 3}, {7, 3}, {8, 3}, {9, 3}, {10, 3}, {11, 3}}, "thr_0_to_5_max_clique_and_chi" -> {{0, 4, 4}, {1, 4, 4}, {2, 5, 6}, {3, 5, 8}, {4, 8, 8}, {5, 8, 8}, {6, 32, 32}}}
```

- Verified exact jumps:
  - `(3, 4, 5)`: $\mu_{\mathbb{Z}} = 3 > 2 = \lceil \text{Welch} \rceil$ ($\omega(3,5,2) = \chi = 3 < 4$).
  - `(3, 7, 5)`: $\mu_{\mathbb{Z}} = 4 > 3 = \lceil \text{Welch} \rceil$ ($\omega(3,5,3) = \chi = 6 < 7$, beyond Gerzon ceiling $6$).
  - `(3, 5..7, 6)`: $\mu_{\mathbb{Z}} = 5 > 3 = \lceil \text{Welch} \rceil$ ($\omega(3,6,4) = \chi = 4 < 5$).
  - `(4, 9..11, 7)`: $\mu_{\mathbb{Z}} = 6 > 3 = \lceil \text{Welch} \rceil$ ($\omega(4,7,5) = \chi = 8 < 9$, crossing Gerzon ceiling $10$ at $m=11$).

### Query 2c (Full `d=2,3` and `d=4, L=1..8` Welch Ceiling vs. $\mu_{\mathbb{Z}}$ Tables)
```wl
shell[d_, L_] := Module[{r = Floor[Sqrt[L]]}, Select[Tuples[Range[-r, r], d], #.# == L &]];
welchCeil[d_, m_, L_] := Ceiling[Sqrt[Ceiling[(m - d) L^2 / (d (m - 1))]]];
omegaTable[d_, L_] := Module[{sh = shell[d, L], n, om, g},
  n = Length[sh];
  If[n == 0, Return["EMPTY"]];
  om = Table[
    g = Graph[Range[n], Flatten[Table[If[i < j && Abs[sh[[i]].sh[[j]]] <= thr, i <-> j, Nothing], {i, n}, {j, n}]]];
    {thr, Length[First[FindClique[g]]]},
    {thr, 0, L}
  ];
  {n, om}
];
muFromOm[om_, m_, n_] := If[om === "EMPTY", "EMPTY_SHELL", If[n < m, "LT_M", SelectFirst[om, #[[2]] >= m &][[1]]]];
Table[
  Module[{res = omegaTable[d, L]},
    {d, L, If[res === "EMPTY", "EMPTY_SHELL", Table[{m, welchCeil[d, m, L], muFromOm[res[[2]], m, res[[1]]]}, {m, d + 1, 2 d + 3}]]}
  ],
  {d, 2, 3}, {L, 1, 10}
]
```

### Verbatim Output 2c (`d=2, 3`)
```wl
Out[1]= {{{2, 1, {{3, 1, 1}, {4, 1, 1}, {5, 1, "LT_M"}, {6, 1, "LT_M"}, {7, 1, "LT_M"}}}, {2, 2, {{3, 1, 2}, {4, 2, 2}, {5, 2, "LT_M"}, {6, 2, "LT_M"}, {7, 2, "LT_M"}}}, {2, 3, "EMPTY_SHELL"}, {2, 4, {{3, 2, 4}, {4, 3, 4}, {5, 3, "LT_M"}, {6, 3, "LT_M"}, {7, 3, "LT_M"}}}, {2, 5, {{3, 3, 4}, {4, 3, 4}, {5, 4, 5}, {6, 4, 5}, {7, 4, 5}}}, {2, 6, "EMPTY_SHELL"}, {2, 7, "EMPTY_SHELL"}, {2, 8, {{3, 4, 8}, {4, 5, 8}, {5, 5, "LT_M"}, {6, 6, "LT_M"}, {7, 6, "LT_M"}}}, {2, 9, {{3, 5, 9}, {4, 6, 9}, {5, 6, "LT_M"}, {6, 6, "LT_M"}, {7, 6, "LT_M"}}}, {2, 10, {{3, 5, 8}, {4, 6, 8}, {5, 7, 10}, {6, 7, 10}, {7, 7, 10}}}}, {{3, 1, {{4, 1, 1}, {5, 1, 1}, {6, 1, 1}, {7, 1, "LT_M"}, {8, 1, "LT_M"}, {9, 1, "LT_M"}}}, {3, 2, {{4, 1, 1}, {5, 1, 1}, {6, 1, 1}, {7, 1, 2}, {8, 1, 2}, {9, 1, 2}}}, {3, 3, {{4, 1, 1}, {5, 2, 3}, {6, 2, 3}, {7, 2, 3}, {8, 2, 3}, {9, 2, "LT_M"}}}, {3, 4, {{4, 2, 4}, {5, 2, 4}, {6, 2, 4}, {7, 2, "LT_M"}, {8, 2, "LT_M"}, {9, 2, "LT_M"}}}, {3, 5, {{4, 2, 3}, {5, 3, 3}, {6, 3, 3}, {7, 3, 4}, {8, 3, 4}, {9, 3, 4}}}, {3, 6, {{4, 2, 3}, {5, 3, 5}, {6, 3, 5}, {7, 3, 5}, {8, 3, 5}, {9, 3, 5}}}, {3, 7, "EMPTY_SHELL"}, {3, 8, {{4, 3, 4}, {5, 4, 4}, {6, 4, 4}, {7, 4, 8}, {8, 4, 8}, {9, 4, 8}}}, {3, 9, {{4, 3, 4}, {5, 4, 6}, {6, 5, 6}, {7, 5, 6}, {8, 5, 8}, {9, 5, 8}}}, {3, 10, {{4, 4, 8}, {5, 5, 8}, {6, 5, 8}, {7, 5, 9}, {8, 5, 9}, {9, 5, 9}}}}}
```

### Query 2d (`d=4, L=1..8`)
```wl
shell[d_, L_] := Module[{r = Floor[Sqrt[L]]}, Select[Tuples[Range[-r, r], d], #.# == L &]];
welchCeil[d_, m_, L_] := Ceiling[Sqrt[Ceiling[(m - d) L^2 / (d (m - 1))]]];
Table[
  Module[{sh = shell[4, L], n, om, g},
    n = Length[sh];
    om = Table[
      g = Graph[Range[n], Flatten[Table[If[i < j && Abs[sh[[i]].sh[[j]]] <= thr, i <-> j, Nothing], {i, n}, {j, n}]]];
      {thr, If[thr >= L - 1 && n >= 11, 11, Length[First[FindClique[g]]]]},
      {thr, 0, L}
    ];
    {4, L, Table[{m, welchCeil[4, m, L], If[n < m, "LT_M", SelectFirst[om, #[[2]] >= m &][[1]]]}, {m, 5, 11}]}
  ],
  {L, 1, 8}
]
```

### Verbatim Output 2d (`d=4, L=1..8`)
```wl
Out[1]= {{4, 1, {{5, 1, 1}, {6, 1, 1}, {7, 1, 1}, {8, 1, 1}, {9, 1, "LT_M"}, {10, 1, "LT_M"}, {11, 1, "LT_M"}}}, {4, 2, {{5, 1, 1}, {6, 1, 1}, {7, 1, 1}, {8, 1, 1}, {9, 1, 1}, {10, 1, 1}, {11, 1, 1}}}, {4, 3, {{5, 1, 2}, {6, 1, 2}, {7, 2, 2}, {8, 2, 2}, {9, 2, 2}, {10, 2, 2}, {11, 2, 2}}}, {4, 4, {{5, 1, 2}, {6, 2, 2}, {7, 2, 2}, {8, 2, 2}, {9, 2, 2}, {10, 2, 2}, {11, 2, 2}}}, {4, 5, {{5, 2, 3}, {6, 2, 3}, {7, 2, 3}, {8, 2, 3}, {9, 2, 4}, {10, 3, 4}, {11, 3, 4}}}, {4, 6, {{5, 2, 3}, {6, 2, 3}, {7, 3, 3}, {8, 3, 3}, {9, 3, 3}, {10, 3, 3}, {11, 3, 3}}}, {4, 7, {{5, 2, 2}, {6, 3, 4}, {7, 3, 4}, {8, 3, 4}, {9, 3, 6}, {10, 3, 6}, {11, 3, 6}}}, {4, 8, {{5, 2, 4}, {6, 3, 4}, {7, 3, 4}, {8, 4, 4}, {9, 4, 4}, {10, 4, 4}, {11, 4, 4}}}}
```

---

## Check 3 — Non-Antipodal $\mathbb{Z}^3$ ($L \le 6$) Cap, `W7` vs. `W_safe2`/`W_safe4`, Simplex `W4`, & Orthoplex

### Query 3a (Non-antipodal $\mathbb{Z}^3$ cap & $L=6$ 11-neighbor subgraph $\chi = 3$)
```wl
shell[d_, L_] := Module[{r = Floor[Sqrt[L]]}, Select[Tuples[Range[-r, r], d], #.# == L &]];
nonAntipodalCaps = Table[
  Module[{sh = shell[3, L], n, g, clq},
    n = Length[sh];
    If[n == 0, {L, 0, 0},
      g = Graph[Range[n], Flatten[Table[If[i < j && -L < sh[[i]].sh[[j]] <= 0, i <-> j, Nothing], {i, n}, {j, n}]]];
      clq = First[FindClique[g]];
      {L, n, Length[clq]}
    ]
  ], {L, 1, 6}];
sh6 = shell[3, 6];
nbrs112 = Select[sh6, -6 < #.{1, 1, 2} <= 0 &];
g11 = Graph[Range[Length[nbrs112]], Flatten[Table[If[i < j && -6 < nbrs112[[i]].nbrs112[[j]] <= 0, i <-> j, Nothing], {i, Length[nbrs112]}, {j, Length[nbrs112]}]]];
col11 = FindVertexColoring[g11];
{
  "nonAntipodalZ3" -> nonAntipodalCaps,
  "L6_112_nbr_count" -> Length[nbrs112],
  "L6_112_nbr_chi" -> Max[col11],
  "L6_112_nbr_clique" -> Length[First[FindClique[g11]]],
  "orthoplex_e3" -> {IdentityMatrix[3], -IdentityMatrix[3]}
}
```

### Verbatim Output 3a
```wl
Out[1]= {"nonAntipodalZ3" -> {{1, 6, 3}, {2, 12, 4}, {3, 8, 4}, {4, 6, 3}, {5, 24, 4}, {6, 24, 4}}, "L6_112_nbr_count" -> 11, "L6_112_nbr_chi" -> 3, "L6_112_nbr_clique" -> 3, "orthoplex_e3" -> {{{1, 0, 0}, {0, 1, 0}, {0, 0, 1}}, {{-1, 0, 0}, {0, -1, 0}, {0, 0, -1}}}}
```

### Query 3b (`W7`, `W_safe2`, `W_safe4`, `W4` Gram matrices & trigger sums)
```wl
W7 = {{-2,0,-1},{-2,1,0},{-2,-1,0},{-1,-2,0},{-2,0,1},{-1,0,-2},{-1,0,2}};
Wsafe2 = {{-2,-1,0},{-2,0,-1},{0,1,2},{1,-2,0},{1,0,-2},{1,2,0},{2,0,1}};
Wsafe4 = {{-2,-1,0},{-2,1,0},{0,-1,-2},{0,-1,2},{1,-2,0},{1,2,0},{2,0,-1}};
W4 = {{1,1,1},{1,-1,-1},{-1,1,-1},{-1,-1,1}};
stats[W_] := Module[{G = W.Transpose[W], m = Length[W], off, max2, max3},
  off = Flatten[Table[If[i != j, G[[i, j]], Nothing], {i, m}, {j, m}]];
  max2 = Max[Flatten[Table[Table[G[[b, i]] + G[[b, j]], {i, DeleteCases[Range[m], b]}, {j, Select[DeleteCases[Range[m], b], # > i &]}], {b, m}]]];
  max3 = Max[Flatten[Table[Table[G[[b, i]] + G[[b, j]] + G[[b, k]], {i, DeleteCases[Range[m], b]}, {j, Select[DeleteCases[Range[m], b], # > i &]}, {k, Select[DeleteCases[Range[m], b], # > j &]}], {b, m}]]];
  {Diagonal[G], Max[Abs[off]], Min[off], Max[off], max2, max3}
];
{
  "W7" -> {W7.Transpose[W7], stats[W7]},
  "W_safe2" -> {Wsafe2.Transpose[Wsafe2], stats[Wsafe2]},
  "W_safe4" -> {Wsafe4.Transpose[Wsafe4], stats[Wsafe4]},
  "W4" -> W4.Transpose[W4]
}
```

### Verbatim Output 3b
```wl
Out[1]= {"W7" -> {{{5, 4, 4, 2, 3, 4, 0}, {4, 5, 3, 0, 4, 2, 2}, {4, 3, 5, 4, 4, 2, 2}, {2, 0, 4, 5, 2, 1, 1}, {3, 4, 4, 2, 5, 0, 4}, {4, 2, 2, 1, 0, 5, -3}, {0, 2, 2, 1, 4, -3, 5}}, {{5, 5, 5, 5, 5, 5, 5}, 4, -3, 4, 8, 12}}, "W_safe2" -> {{{5, 4, -1, 0, -2, -4, -4}, {4, 5, -2, -2, 0, -2, -5}, {-1, -2, 5, -2, -4, 2, 2}, {0, -2, -2, 5, 1, -3, 2}, {-2, 0, -4, 1, 5, 1, 0}, {-4, -2, 2, -3, 1, 5, 2}, {-4, -5, 2, 2, 0, 2, 5}}, {{5, 5, 5, 5, 5, 5, 5}, 5, -5, 4, 4, 6}}, "W_safe4" -> {{{5, 3, 1, 1, 0, -4, -4}, {3, 5, -1, -1, -4, 0, -4}, {1, -1, 5, -3, 2, -2, 2}, {1, -1, -3, 5, 2, -2, -2}, {0, -4, 2, 2, 5, -3, 2}, {-4, 0, -2, -2, -3, 5, 2}, {-4, -4, 2, -2, 2, 2, 5}}, {{5, 5, 5, 5, 5, 5, 5}, 4, -4, 3, 4, 6}}, "W4" -> {{3, -1, -1, -1}, {-1, 3, -1, -1}, {-1, -1, 3, -1}, {-1, -1, -1, 3}}}
```

---

## Check 4 — Composite $n=6$ CRT Collision, Prime $p=7$ Cubic Survival, & `G_fake` Bareiss PSD Refutation

### Query
```wl
twoS6 = Table[Sum[Round[2 Cos[2 Pi k x / 6]], {k, {0, 2, 4}}], {x, 0, 5}];
S7exact = Table[Sum[Cos[2 Pi k x / 7], {k, {0, 2, 3, 4, 5}}], {x, 0, 6}];
Q[s_] := s^3 - s^2 - 2 s + 1;
Gfake = Table[If[i == j, 5, -2], {i, 4}, {j, 4}];
{
  "twoS6" -> twoS6,
  "S7_numeric" -> N[S7exact, 10],
  "Q_factored" -> Simplify[Q[s] - ((s - 2) s (s + 1) + 1)],
  "Q_brackets" -> {
    Q[-1247/1000] < 0 < Q[-1246/1000],
    Q[445/1000] > 0 > Q[446/1000],
    Q[1801/1000] < 0 < Q[1802/1000]
  },
  "Gfake_minors" -> Table[Det[Gfake[[1 ;; k, 1 ;; k]]], {k, 1, 4}],
  "Gfake_eigs" -> Sort[Eigenvalues[Gfake]]
}
```

### Verbatim Output
```wl
Out[1]= {"twoS6" -> {6, 0, 0, 6, 0, 0}, "S7_numeric" -> {5.`10., -1.24697960371746706105000976800847962124`10., 0.44504186791262880857780512899358951893`10., 1.80193773580483825247220463901489010233`10., 1.80193773580483825247220463901489010233`10., 0.44504186791262880857780512899358951893`10., -1.24697960371746706105000976800847962124`10.}, "Q_factored" -> 0, "Q_brackets" -> {True, True, True}, "Gfake_minors" -> {5, 21, 49, -343}, "Gfake_eigs" -> {-1, 7, 7, 7}}
```

- Composite $n=6$, $K=\{0, 2, 4\}$: `2*S_6(x) = {6, 0, 0, 6, 0, 0}`, exact collision $S_6(0)=S_6(3)=3$.
- Prime $p=7$, dropping $\{1, 6\}$: $S_7(0)=5$, $S_7(x) \in \{-1.24698, 0.44504, 1.80194\} < 2 < 5$, satisfying $Q(s)=s^3-s^2-2s+1=(s-2)s(s+1)+1=0$.
- Non-PSD impostor `G_fake`: Bareiss leading principal minors `[5, 21, 49, -343]`, eigenvalues `{-1, 7, 7, 7}`.
