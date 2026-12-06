# Wolfram Language Algebraic Verification Receipt — `omega-pnp` (Paper #17)

- **Date:** `2026-11-29`
- **Tool:** `wolfram` MCP (`WolframLanguageEvaluator`, zero warnings)
- **Scope:** Exact algebraic cross-checks for all four developer-tool pillars of `omega-pnp` (`src/omega_pnp.om`).

## Verbatim Wolfram Language Evaluation

```wl
Module[{fGate, mobiusSub, cumulantSub, dGate, allTop, oddCnt, zeroCnt, ghostCnt,
  fDisj, dDisj, kDisj, crossMasks, disjCrossNZ,
  fEnt, dEnt, kEnt, g779, gTwin, gQuot, trA4, sc779, hc779, hcTwin, hcQuot,
  twoSatSat, twoSatUnsat, p10, p10Degs, p10Ham, p10Del9Ham},

  mobiusSub[vals_List, n_Integer] := Module[{d = vals},
    Do[
      Do[
        If[BitAnd[m, BitShiftLeft[1, i]] != 0,
          d[[m + 1]] = d[[m + 1]] - d[[BitXor[m, BitShiftLeft[1, i]] + 1]]
        ],
        {m, 0, 2^n - 1}
      ],
      {i, 0, n - 1}
    ];
    d
  ];

  cumulantSub[d_List, n_Integer] := Module[{k = ConstantArray[0, 2^n], hb, acc},
    For[t = 1, t < 2^n, t++,
      hb = BitShiftLeft[1, Floor[Log2[t]]];
      acc = d[[t + 1]];
      Do[
        If[BitAnd[s, t] == s && BitAnd[s, hb] != 0,
          acc = acc - k[[s + 1]] * d[[BitXor[t, s] + 1]]
        ],
        {s, 1, t - 1}
      ];
      k[[t + 1]] = acc
    ];
    k
  ];

  fGate = Table[
    BitXor[BitAnd[BitGet[m, 0], BitGet[m, 1]], BitAnd[BitGet[m, 2], BitGet[m, 3]]],
    {m, 0, 15}
  ];
  dGate = mobiusSub[fGate, 4];
  allTop = Table[
    Binomial[8, a] * Binomial[8, b] * {
      If[Mod[a - b, 2] != 0, 1, 0],
      If[a == b, 1, 0],
      If[a != b && Mod[a - b, 2] == 0, 1, 0]
    },
    {a, 0, 8}, {b, 0, 8}
  ];
  {oddCnt, zeroCnt, ghostCnt} = Total[Flatten[allTop, 1]];

  fDisj = Table[
    BitXor[1 - BitGet[m, 0], BitGet[m, 1]] * BitXor[1 - BitGet[m, 2], BitGet[m, 3]],
    {m, 0, 15}
  ];
  dDisj = mobiusSub[fDisj, 4];
  kDisj = cumulantSub[dDisj, 4];
  crossMasks = Select[Range[0, 15], BitAnd[#, 3] != 0 && BitAnd[#, 12] != 0 &];
  disjCrossNZ = Count[kDisj[[crossMasks + 1]], Except[0]];

  fEnt = Table[
    Boole[(1 - BitGet[m, 0]) + (1 - BitGet[m, 1]) + (1 - BitGet[m, 2]) + (1 - BitGet[m, 3]) >= 3],
    {m, 0, 15}
  ];
  dEnt = mobiusSub[fEnt, 4];
  kEnt = cumulantSub[dEnt, 4];

  g779 = {{0, 1, 1, 0}, {1, 0, 0, 0}, {0, 0, 0, 1}, {1, 0, 0, 0}};
  gTwin = {{0, 1, 1, 0}, {1, 0, 0, 0}, {0, 0, 0, 1}, {0, 1, 0, 0}};
  gQuot = {{0, 1, 0}, {0, 0, 1}, {1, 0, 0}};
  trA4 = Tr[MatrixPower[g779, 4]];
  sc779 = ConnectedGraphQ[AdjacencyGraph[g779, DirectedEdges -> True]];
  hc779 = HamiltonianGraphQ[AdjacencyGraph[g779, DirectedEdges -> True]];
  hcTwin = HamiltonianGraphQ[AdjacencyGraph[gTwin, DirectedEdges -> True]];
  hcQuot = HamiltonianGraphQ[AdjacencyGraph[gQuot, DirectedEdges -> True]];

  twoSatSat = SatisfiableQ[(!x0 || x1) && (!x1 || x2) && (x0 || x2), {x0, x1, x2}];
  twoSatUnsat = SatisfiableQ[
    (!x0 || x1) && (!x1 || x2) && (!x2 || !x0) && (x0 || !x1) && (x1 || !x2) && (x2 || x0),
    {x0, x1, x2}
  ];
  p10 = PetersenGraph[];
  p10Degs = Union[VertexDegree[p10]];
  p10Ham = HamiltonianGraphQ[p10];
  p10Del9Ham = Count[HamiltonianGraphQ /@ (VertexDelete[p10, #] & /@ VertexList[p10]), True];

  Association[
    "dGate_nonzero" -> Select[MapIndexed[{#2[[1]] - 1, #1} &, dGate], #[[2]] != 0 &],
    "bool4_counts_odd_zero_ghost" -> {oddCnt, zeroCnt, ghostCnt, oddCnt + zeroCnt + ghostCnt},
    "disj_d15_k15_crossNZ" -> {dDisj[[16]], kDisj[[16]], disjCrossNZ},
    "ent_d15_k15_crossNZ_kAll" -> {dEnt[[16]], kEnt[[16]], Count[kEnt[[crossMasks + 1]], Except[0]], kEnt},
    "zeon_g779_trA4_sc_hc_quotHc_twinHc" -> {trA4, sc779, hc779, hcQuot, hcTwin},
    "twoSat_sat_unsat" -> {twoSatSat, twoSatUnsat},
    "petersen_degs_ham10_del9ham" -> {p10Degs, p10Ham, p10Del9Ham}
  ]
]
```

## Verbatim Output (Zero Warnings)

```text
Out[1]= <|
  "dGate_nonzero" -> {{3, 1}, {12, 1}, {15, -2}},
  "bool4_counts_odd_zero_ghost" -> {32768, 12870, 19898, 65536},
  "disj_d15_k15_crossNZ" -> {4, 0, 0},
  "ent_d15_k15_crossNZ_kAll" -> {-3, -6, 9, {0, 0, 0, -1, 0, -1, -1, 2, 0, -1, -1, 2, -1, 2, 2, -6}},
  "zeon_g779_trA4_sc_hc_quotHc_twinHc" -> {2, True, False, True, True},
  "twoSat_sat_unsat" -> {True, False},
  "petersen_degs_ham10_del9ham" -> {{3}, False, 10}
|>
```

## Summary of Checked Constants

| Pillar | Check | Verified Exact Value |
|---|---|---|
| **Pillar 1 (`demo1`)** | $(x_0 \land x_1) \oplus (x_2 \land x_3)$ $\mathbb{Z}$-Möbius nonzeros | `d[3]=+1`, `d[12]=+1`, `d[15]=-2` (`deg_Z=4`, `deg_F2=2`, `v2(-2)=1`) |
| **Pillar 1 (`demo1`)** | All $2^{16} = 65,536$ 4-var Boolean functions | `odd_top=32,768`, `zero_top=12,870` ($\binom{16}{8}$), `witt_ghosts=19,898` (`30.36%`) |
| **Pillar 2 (`demo2`)** | Disjoint shards `((1-y0)^y1)*((1-y2)^y3)` | `d[15]=+4`, `k[15]=0`, `cross_shard_nz = 0/9` (`SAFE_PARALLEL_SPLIT`) |
| **Pillar 2 (`demo2`)** | Entangled 3-of-4 quorum | `d[15]=-3`, `k[15]=-6`, `cross_shard_nz = 9/9` (`ENTANGLED_MONOLITH`) |
| **Pillar 3 (`demo3`)** | Retry-digon `G_779` vs. `MDC1` twin `G_B` | `tr(A^4)=2`, `SC_4=True`, `HC_3(G/{0,1})=True`, `HC_4(G_779)=False` (`zeon=0`), `HC_4(G_B)=True` (`zeon=1`) |
| **Pillar 4 (`demo4`)** | 2-SAT SAT vs. UNSAT cycle & Petersen $P_{10}$ | `twoSatSat=True`, `twoSatUnsat=False`, `deg(P10)={3}`, `ham10=False`, `del9_ham=10/10` |
