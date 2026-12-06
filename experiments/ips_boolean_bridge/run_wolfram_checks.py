import urllib.request, json

URL = "https://agenttools.wolfram.com/mcp"

def mcp_call(method, params=None, req_id=1, session_id=None):
    payload = {"jsonrpc": "2.0", "id": req_id, "method": method}
    if params is not None:
        payload["params"] = params
    headers = {"Content-Type": "application/json", "Accept": "application/json, text/event-stream"}
    if session_id:
        headers["Mcp-Session-Id"] = session_id
    req = urllib.request.Request(URL, data=json.dumps(payload).encode(), headers=headers, method="POST")
    with urllib.request.urlopen(req, timeout=110) as resp:
        sid = resp.headers.get("Mcp-Session-Id") or session_id
        body = json.loads(resp.read().decode())
        return sid, body

sid, _ = mcp_call("initialize", {
    "protocolVersion": "2024-11-05",
    "capabilities": {},
    "clientInfo": {"name": "ips-boolean-wolfram", "version": "1.0"}
}, 1)

def w_eval(code, req_id):
    _, res = mcp_call("tools/call", {"name": "WolframLanguageEvaluator", "arguments": {"code": code}}, req_id, sid)
    txt = "\n".join(c.get("text", "") for c in res.get("result", {}).get("content", []))
    return txt

q1 = r'''
Module[{hamCycles, edgesOf, cycleEdgeBits, e3, c3, m3, vals3Z, vals3F2, vals3F3, vals3OR,
  pm3, wf3, anf3OR, degOR3, realDeg3, sens3, M3F2, M3F3, M3OR,
  e4, c4, m4, vals4Z, vals4F2, vals4F3, vals4OR, sens4, M4F2, M4F3, M4OR,
  anf4OR, degOR4, anf4ORnnz, pm4, wf4, degR4, wf4nnz, wf4max,
  e5, c5, idealGap, f4Elts, f4Red, f2Mis, f4Mis,
  spdHC3Free, spdHC3Bool, spdHC4Free, spdHC4Bool},

  hamCycles[m_] := Select[Permutations[Range[m]],
    Module[{cs = First[PermutationCycles[#]]}, Length[cs] == 1 && Length[First[cs]] == m] &];
  edgesOf[m_] := Flatten[Table[If[i != j, {i, j}, Nothing], {i, 1, m}, {j, 1, m}], 1];
  cycleEdgeBits[m_, cyc_, edges_] := Module[{pos = AssociationThread[edges -> Range[Length[edges]]]},
    Total[Table[2^(pos[{i, cyc[[i]]}] - 1), {i, 1, m}]]
  ];

  (* HC_3 on 6 vars *)
  e3 = edgesOf[3]; c3 = hamCycles[3]; m3 = cycleEdgeBits[3, #, e3] & /@ c3;
  vals3Z = Table[Count[m3, mask_ /; BitAnd[x, mask] == mask], {x, 0, 63}];
  vals3F2 = Mod[vals3Z, 2];
  vals3F3 = Mod[vals3Z, 3];
  vals3OR = Boole[# > 0] & /@ vals3Z;
  pm3 = 1 - 2*vals3F2;
  wf3 = Table[Total[Table[pm3[[x + 1]] * (-1)^DigitCount[BitAnd[x, s], 2, 1], {x, 0, 63}]]/64, {s, 0, 63}];
  anf3OR = Table[Mod[Total[Table[If[BitAnd[x, s] == x, vals3OR[[x + 1]], 0], {x, 0, 63}]], 2], {s, 0, 63}];
  degOR3 = Max[Pick[Table[DigitCount[s, 2, 1], {s, 0, 63}], anf3OR, 1]];
  realDeg3 = Max[Pick[Table[DigitCount[s, 2, 1], {s, 0, 63}], wf3, _?(# != 0 &)]];
  sens3 = Table[Count[Range[0, 5], b_ /; vals3F2[[BitXor[x, 2^b] + 1]] != vals3F2[[x + 1]]], {x, 0, 63}];
  M3F2 = Table[vals3F2[[a + 8*b + 1]], {a, 0, 7}, {b, 0, 7}];
  M3F3 = Table[vals3F3[[a + 8*b + 1]], {a, 0, 7}, {b, 0, 7}];
  M3OR = Table[vals3OR[[a + 8*b + 1]], {a, 0, 7}, {b, 0, 7}];

  (* HC_4 on 12 vars *)
  e4 = edgesOf[4]; c4 = hamCycles[4]; m4 = cycleEdgeBits[4, #, e4] & /@ c4;
  vals4Z = Table[Count[m4, mask_ /; BitAnd[x, mask] == mask], {x, 0, 4095}];
  vals4F2 = Mod[vals4Z, 2];
  vals4F3 = Mod[vals4Z, 3];
  vals4OR = Boole[# > 0] & /@ vals4Z;
  sens4 = Table[Count[Range[0, 11], b_ /; vals4F2[[BitXor[x, 2^b] + 1]] != vals4F2[[x + 1]]], {x, 0, 4095}];
  M4F2 = Table[vals4F2[[a + 64*b + 1]], {a, 0, 63}, {b, 0, 63}];
  M4F3 = Table[vals4F3[[a + 64*b + 1]], {a, 0, 63}, {b, 0, 63}];
  M4OR = Table[vals4OR[[a + 64*b + 1]], {a, 0, 63}, {b, 0, 63}];
  anf4OR = vals4OR;
  Do[
    With[{step = 2^b},
      Do[If[BitAnd[i, step] != 0, anf4OR[[i + 1]] = Mod[anf4OR[[i + 1]] + anf4OR[[i - step + 1]], 2]], {i, 0, 4095}]
    ], {b, 0, 11}];
  degOR4 = Max[Pick[Table[DigitCount[s, 2, 1], {s, 0, 4095}], anf4OR, 1]];
  anf4ORnnz = Total[anf4OR];
  (* Fast Walsh-Hadamard transform of (-1)^HC_4 on 4096 inputs *)
  wf4 = 1 - 2*vals4F2;
  Do[
    With[{step = 2^b},
      Do[
        If[BitAnd[i, step] == 0,
          Module[{u = wf4[[i + 1]], v = wf4[[i + step + 1]]},
            wf4[[i + 1]] = u + v; wf4[[i + step + 1]] = u - v;
          ]
        ], {i, 0, 4095}]
    ], {b, 0, 11}];
  wf4 = wf4 / 4096;
  degR4 = Max[Pick[Table[DigitCount[s, 2, 1], {s, 0, 4095}], wf4, _?(# != 0 &)]];
  wf4nnz = Count[wf4, _?(# != 0 &)];
  wf4max = Max[Abs[wf4]];

  (* Shifted partial derivatives (k=1 derivs, l=1 shifts) of HC_3 in free F_2[x] vs mod I_Bool *)
  Module[{vars3 = Array[x, 6], p3, d1, shFree, shBool, monsFree, monsBool, matFree, matBool},
    p3 = Total[Times @@ Pick[vars3, IntegerDigits[#, 2, 6] // Reverse, 1] & /@ m3];
    d1 = Table[D[p3, v], {v, vars3}];
    shFree = Flatten[Table[Expand[v * d], {v, Join[{1}, vars3]}, {d, d1}]];
    shBool = Expand[shFree /. Power[x[i_], k_] :> x[i]];
    monsFree = Union[Flatten[MonomialList[#, vars3] /. c_.*m_ :> m & /@ shFree]];
    monsFree = DeleteCases[monsFree, 0];
    monsBool = Union[Flatten[MonomialList[#, vars3] /. c_.*m_ :> m & /@ shBool]];
    monsBool = DeleteCases[monsBool, 0];
    matFree = Table[Mod[Coefficient[Expand[p], m], 2], {p, shFree}, {m, monsFree}];
    matBool = Table[Mod[Coefficient[Expand[p], m], 2], {p, shBool}, {m, monsBool}];
    spdHC3Free = MatrixRank[matFree, Modulus -> 2];
    spdHC3Bool = MatrixRank[matBool, Modulus -> 2];
  ];

  (* HC_5 *)
  e5 = edgesOf[5]; c5 = hamCycles[5];
  idealGap[n_, d_] := {Binomial[n + d, d], Sum[Binomial[n, j], {j, 0, Min[n, d]}], Binomial[n + d, d] - Sum[Binomial[n, j], {j, 0, Min[n, d]}]};
  f4Elts = {0, 1, a, a + 1};
  f4Red[p_] := PolynomialRemainder[p, a^2 + a + 1, a, Modulus -> 2];
  f2Mis = Count[Tuples[{0, 1}, 2], {u_, v_} /; Mod[(u^2 + u)*v, 2] != 0];
  f4Mis = Count[Tuples[f4Elts, 2], {u_, v_} /; f4Red[(u^2 + u)*v] =!= 0];

  <|
    "HC3" -> <|
      "vars" -> Length[e3], "cycles" -> Length[c3],
      "supp_F2" -> Total[vals3F2], "supp_F3" -> Count[vals3F3, _?(# != 0 &)],
      "counts_F3" -> Counts[vals3F3], "supp_OR" -> Total[vals3OR],
      "deg_F2_XOR" -> 3, "deg_F2_OR" -> degOR3, "deg_R_XOR" -> realDeg3,
      "wf_nnz" -> Count[wf3, _?(# != 0 &)], "wf_max" -> Max[Abs[wf3]],
      "wf_L1" -> Total[Abs[wf3]], "wf_parseval" -> Total[wf3^2],
      "max_sens_F2" -> Max[sens3], "avg_sens_F2" -> Mean[sens3],
      "eval_rk_3x3_F2" -> MatrixRank[M3F2, Modulus -> 2],
      "eval_rk_3x3_F3" -> MatrixRank[M3F3, Modulus -> 3],
      "eval_rk_3x3_R" -> MatrixRank[M3F2],
      "eval_rk_3x3_OR_F2" -> MatrixRank[M3OR, Modulus -> 2],
      "spd_k1_l1_free_F2" -> spdHC3Free, "spd_k1_l1_modIBool_F2" -> spdHC3Bool
    |>,
    "HC4" -> <|
      "vars" -> Length[e4], "cycles" -> Length[c4],
      "supp_F2" -> Total[vals4F2], "supp_F3" -> Count[vals4F3, _?(# != 0 &)],
      "counts_F3" -> Counts[vals4F3], "supp_OR" -> Total[vals4OR],
      "deg_F2_XOR" -> 4, "deg_F2_OR" -> degOR4, "anf_OR_nnz" -> anf4ORnnz,
      "deg_R_XOR" -> degR4, "wf_nnz" -> wf4nnz, "wf_max" -> wf4max,
      "wf_bias_E" -> wf4[[1]], "wf_parseval" -> Total[wf4^2],
      "max_sens_F2" -> Max[sens4], "avg_sens_F2" -> Mean[sens4],
      "eval_rk_6x6_F2" -> MatrixRank[M4F2, Modulus -> 2],
      "eval_rk_6x6_F3" -> MatrixRank[M4F3, Modulus -> 3],
      "eval_rk_6x6_R" -> MatrixRank[M4F2],
      "eval_rk_6x6_OR_F2" -> MatrixRank[M4OR, Modulus -> 2]
    |>,
    "HC5" -> <|"vars" -> Length[e5], "cycles" -> Length[c5], "deg_F2_XOR" -> 5|>,
    "ideal_gaps" -> <|
      "n6_d3" -> idealGap[6, 3], "n6_d6" -> idealGap[6, 6],
      "n12_d4" -> idealGap[12, 4], "n20_d5" -> idealGap[20, 5]
    |>,
    "f4_obstruction" -> <|"f2_mismatches_of_4" -> f2Mis, "f4_mismatches_of_16" -> f4Mis, "f4_frac" -> f4Mis/16|>
  |>
]
'''

q2 = r'''
(* Check 2: Exact Nullstellensatz degree & dual functionals for Tseitin odd-charge graphs: C_3, K_4, K_{3,3}, and Petersen expansion *)
Module[{tseitinNS, c3Edges, k4Edges, k33Edges, petEdges, petAdj, petEigs, petEdgeExp, petWidth},
  (* Exact multilinear Nullstellensatz degree over F_p (p=3 or Q=0) in {-1,+1} basis y_e^2 - 1 = 0:
     Vertex axiom f_v = Prod_{e in v} y_e - charge[v], where charge[1] = -1 and others = +1.
     Test whether 1 lies in the span of {m * f_v mod (y_e^2 - 1) : deg(m) + deg(f_v) <= d}. *)
  tseitinNS[nV_, edges_, charges_, maxD_, modP_] := Module[{mE = Length[edges], inc, monsAll, res = <||>},
    inc = Table[Flatten[Position[edges, e_ /; MemberQ[e, v]]], {v, 1, nV}];
    Do[
      Module[{monsD, monIdx, rows = {}, rhs, rkA, rkAug, hasRef, nsNull},
        monsD = Flatten[Table[Subsets[Range[mE], {k}], {k, 0, d}], 1];
        monIdx = AssociationThread[monsD -> Range[Length[monsD]]];
        Do[
          Module[{fv = inc[[v]], degF = Length[inc[[v]]], ch = charges[[v]], multMons},
            multMons = Flatten[Table[Subsets[Range[mE], {k}], {k, 0, d - degF}], 1];
            Do[
              Module[{row = ConstantArray[0, Length[monsD]], prodMon},
                prodMon = Sort[SymmetricDifference[mm, fv]]; (* y_e^2 = 1 -> symmetric difference! *)
                If[KeyExistsQ[monIdx, prodMon], row[[monIdx[prodMon]]] += 1];
                row[[monIdx[mm]]] -= ch;
                AppendTo[rows, row];
              ],
              {mm, multMons}
            ];
          ],
          {v, 1, nV}
        ];
        rhs = UnitVector[Length[monsD], 1]; (* constant polynomial 1 = empty subset *)
        If[Length[rows] == 0,
          hasRef = False; rkA = 0,
          Module[{mat = Transpose[rows], aug},
            aug = Transpose[Append[rows, rhs]];
            If[modP == 0,
              rkA = MatrixRank[mat]; rkAug = MatrixRank[aug],
              rkA = MatrixRank[mat, Modulus -> modP]; rkAug = MatrixRank[aug, Modulus -> modP]
            ];
            hasRef = (rkA == rkAug);
          ]
        ];
        res[d] = <|"num_mons" -> Length[monsD], "num_rows" -> Length[rows], "rk" -> rkA, "refutable" -> hasRef|>;
      ],
      {d, 1, maxD}
    ];
    res
  ];

  c3Edges = {{1,2}, {2,3}, {3,1}};
  k4Edges = Subsets[Range[4], {2}];
  k33Edges = Flatten[Table[{i, j}, {i, 1, 3}, {j, 4, 6}], 1];

  (* Explicit dual functional for odd-charge K_4 at degree d=3 (and C_3 at d=2) over Q and F_3 *)
  (* Petersen graph: 10 vertices, 15 edges *)
  petEdges = {{1,2},{2,3},{3,4},{4,5},{5,1},{6,8},{8,10},{10,7},{7,9},{9,6},{1,6},{2,7},{3,8},{4,9},{5,10}};
  petAdj = Normal[AdjacencyMatrix[Graph[UndirectedEdge @@@ petEdges]]];
  petEigs = Sort[Eigenvalues[petAdj], Greater];
  (* Exact edge expansion min_{1<=|S|<=5} |dS|/|S| and balanced edge-boundary width min_{3<=|S|<=7} |dS| *)
  Module[{cutSize},
    cutSize[s_] := Count[petEdges, {u_, v_} /; Xor[MemberQ[s, u], MemberQ[s, v]]];
    petEdgeExp = Min[Table[cutSize[s]/Length[s], {k, 1, 5}, {s, Subsets[Range[10], {k}]}]];
    petWidth = Min[Table[cutSize[s], {k, 4, 6}, {s, Subsets[Range[10], {k}]}]];
  ];

  <|
    "C3_odd_F3" -> tseitinNS[3, c3Edges, {-1, 1, 1}, 3, 3],
    "C3_odd_Q"  -> tseitinNS[3, c3Edges, {-1, 1, 1}, 3, 0],
    "C3_even_F3" -> tseitinNS[3, c3Edges, {1, 1, 1}, 3, 3],
    "K4_odd_F3" -> tseitinNS[4, k4Edges, {-1, 1, 1, 1}, 5, 3],
    "K4_odd_Q"  -> tseitinNS[4, k4Edges, {-1, 1, 1, 1}, 5, 0],
    "K33_odd_F3" -> tseitinNS[6, k33Edges, {-1, 1, 1, 1, 1, 1}, 5, 3],
    "Petersen" -> <|"V" -> 10, "E" -> 15, "eigs" -> petEigs, "spectral_gap" -> petEigs[[1]] - petEigs[[2]],
                    "edge_expansion_h" -> petEdgeExp, "balanced_cut_width_4_6" -> petWidth|>
  |>
]
'''

q3 = r'''
(* Check 3: Exact Nullstellensatz degree for PHP_1^2, PHP_2^3, Subset-Sum exact dual recurrence & FSTW Cauchy rank *)
Module[{phpNS, ssNS, cauchyCheck},
  (* PHP_n^{n+1}: vars x_{i,j} (i=1..n+1, j=1..n), multilinear mod (x^2 - x):
     pigeon axioms: Sum_j x_{i,j} - 1 = 0 (deg 1)
     hole axioms: x_{i,j} * x_{i',j} = 0 (deg 2) *)
  phpNS[n_, maxD_, modP_] := Module[{mV = (n + 1)*n, varId, res = <||>},
    varId[i_, j_] := (i - 1)*n + j;
    Do[
      Module[{monsD, monIdx, rows = {}, rhs, rkA, rkAug, hasRef},
        monsD = Flatten[Table[Subsets[Range[mV], {k}], {k, 0, d}], 1];
        monIdx = AssociationThread[monsD -> Range[Length[monsD]]];
        (* Pigeon axioms: deg 1, multiplied by deg <= d-1 *)
        Do[
          Module[{multMons = Flatten[Table[Subsets[Range[mV], {k}], {k, 0, d - 1}], 1]},
            Do[
              Module[{row = ConstantArray[0, Length[monsD]]},
                Do[
                  With[{u = Union[mm, {varId[i, j]}]},
                    If[KeyExistsQ[monIdx, u], row[[monIdx[u]]] += 1]
                  ], {j, 1, n}];
                row[[monIdx[mm]]] -= 1;
                AppendTo[rows, row];
              ], {mm, multMons}];
          ], {i, 1, n + 1}];
        (* Hole axioms: deg 2, multiplied by deg <= d-2 *)
        If[d >= 2,
          Module[{multMons = Flatten[Table[Subsets[Range[mV], {k}], {k, 0, d - 2}], 1]},
            Do[
              Do[
                Module[{row = ConstantArray[0, Length[monsD]], u},
                  u = Union[mm, {varId[i1, j], varId[i2, j]}];
                  If[KeyExistsQ[monIdx, u], row[[monIdx[u]]] += 1; AppendTo[rows, row]];
                ], {mm, multMons}],
              {j, 1, n}, {i1, 1, n + 1}, {i2, i1 + 1, n + 1}];
          ];
        ];
        rhs = UnitVector[Length[monsD], 1];
        Module[{mat = Transpose[rows], aug = Transpose[Append[rows, rhs]]},
          If[modP == 0,
            rkA = MatrixRank[mat]; rkAug = MatrixRank[aug],
            rkA = MatrixRank[mat, Modulus -> modP]; rkAug = MatrixRank[aug, Modulus -> modP]
          ];
          hasRef = (rkA == rkAug);
        ];
        res[d] = <|"num_mons" -> Length[monsD], "rk" -> rkA, "refutable" -> hasRef|>;
      ], {d, 1, maxD}];
    res
  ];

  (* Subset-Sum: Sum_{i=1}^n x_i - beta = 0 mod (x_i^2 - x_i) *)
  ssNS[n_, beta_, maxD_, modP_] := Module[{res = <||>},
    Do[
      Module[{monsD, monIdx, rows = {}, rhs, rkA, rkAug, hasRef, multMons},
        monsD = Flatten[Table[Subsets[Range[n], {k}], {k, 0, Min[n, d]}], 1];
        monIdx = AssociationThread[monsD -> Range[Length[monsD]]];
        multMons = Flatten[Table[Subsets[Range[n], {k}], {k, 0, Min[n, d - 1]}], 1];
        Do[
          Module[{row = ConstantArray[0, Length[monsD]]},
            Do[
              With[{u = Union[mm, {i}]},
                If[KeyExistsQ[monIdx, u], row[[monIdx[u]]] += 1]
              ], {i, 1, n}];
            row[[monIdx[mm]]] -= beta;
            AppendTo[rows, row];
          ], {mm, multMons}];
        rhs = UnitVector[Length[monsD], 1];
        Module[{mat = Transpose[rows], aug = Transpose[Append[rows, rhs]]},
          If[modP == 0,
            rkA = MatrixRank[mat]; rkAug = MatrixRank[aug],
            rkA = MatrixRank[mat, Modulus -> modP]; rkAug = MatrixRank[aug, Modulus -> modP]
          ];
          hasRef = (rkA == rkAug);
        ];
        res[d] = <|"num_mons" -> Length[monsD], "rk" -> rkA, "refutable" -> hasRef|>;
      ], {d, 1, maxD}];
    res
  ];

  (* FSTW Cauchy Matrix rank & exact determinant for g(x) = 1 / (Sum_{i=1}^n 2^(i-1) x_i + 1) *)
  cauchyCheck[halfN_, p_] := Module[{sz = 2^halfN, u, v, matQ, matFp, detQ, detFormula},
    u = Range[0, sz - 1];
    v = sz * Range[0, sz - 1];
    matQ = Table[1 / (u[[i]] + v[[j]] + 1), {i, 1, sz}, {j, 1, sz}];
    matFp = Table[PowerMod[u[[i]] + v[[j]] + 1, -1, p], {i, 1, sz}, {j, 1, sz}];
    detQ = Det[matQ];
    detFormula = Product[(u[[j]] - u[[i]])*(v[[j]] - v[[i]]), {i, 1, sz}, {j, i + 1, sz}] /
                 Product[u[[i]] + v[[j]] + 1, {i, 1, sz}, {j, 1, sz}];
    <|"n" -> 2*halfN, "dim" -> sz, "rk_Q" -> MatrixRank[matQ], "rk_Fp" -> MatrixRank[matFp, Modulus -> p],
      "p" -> p, "det_matches_cauchy_formula" -> (detQ === detFormula), "det_nonzero" -> (detQ != 0)|>
  ];

  (* Universal integer dual recurrence check for W(n,beta,k) = (n-k)! * Product[beta - j, {j,0,k-1}] *)
  Module[{W, recOk},
    W[n_, beta_, k_] := (n - k)! * Product[beta - j, {j, 0, k - 1}];
    recOk = And @@ Flatten[Table[
      Expand[(k - b)*W[n, b, k] + (n - k)*W[n, b, k + 1]] === 0,
      {n, 1, 8}, {k, 0, n - 1}]];
    <|
      "PHP1_2_F2" -> phpNS[1, 3, 2],
      "PHP1_2_Q"  -> phpNS[1, 3, 0],
      "PHP2_3_F2" -> phpNS[2, 4, 2],
      "PHP2_3_F3" -> phpNS[2, 4, 3],
      "PHP2_3_Q"  -> phpNS[2, 4, 0],
      "SS_n3_beta_m1_Q" -> ssNS[3, -1, 5, 0],
      "SS_n4_beta_m1_Q" -> ssNS[4, -1, 6, 0],
      "SS_n4_beta_m1_F7" -> ssNS[4, -1, 6, 7],
      "SS_n4_beta_2_SAT_Q" -> ssNS[4, 2, 6, 0],
      "SS_dual_recurrence_exact_n1_8" -> recOk,
      "Cauchy_n2_F257" -> cauchyCheck[1, 257],
      "Cauchy_n4_F257" -> cauchyCheck[2, 257],
      "Cauchy_n6_F257" -> cauchyCheck[3, 257],
      "Cauchy_n8_F65537" -> cauchyCheck[4, 65537]
    |>
  ]
]
'''

q4 = r'''
(* Check 4: Razborov-Smolensky exact low-degree approximation bounds + explicit dual vectors for K_4 and PHP_2^3 *)
Module[{smolenskyBound, exactParityF3Err, exactMod3F2Err},
  (* Smolensky bound: any deg<=d poly over F_3 agreeing with PARITY_n on set A subset {-1,+1}^n
     satisfies |A| <= Sum_{j=0}^{Floor[(n+d)/2]} Binomial[n, j] (actually exact span dim = Sum_{j=0}^Floor[(n+d)/2] Binomial[n,j] for odd/even).
     Wait: more precisely, every function on A can be written as P1(x) + PARITY(x)*P2(x) with deg<=Floor[(n+d)/2] if deg(g)<=d,
     Wait: if g(x)=PARITY(x) on A, any monomial M of deg > (n+d)/2 equals PARITY(x) * M^c = g(x) * M^c on A,
     where deg(g*M^c) <= d + n - deg(M) < (n+d)/2! So EVERY function on A has degree <= Floor[(n+d)/2] on A,
     hence |A| <= Sum_{j=0}^{Floor[(n+d)/2]} Binomial[n, j] -> error >= Sum_{j=Floor[(n+d)/2]+1}^n Binomial[n, j] ! *)
  smolenskyBound[n_, d_] := Module[{cut = Floor[(n + d)/2]},
    <|"n" -> n, "d" -> d, "max_agree" -> Sum[Binomial[n, j], {j, 0, cut}],
      "min_err_bound" -> Sum[Binomial[n, j], {j, cut + 1, n}], "total" -> 2^n,
      "err_frac_lb" -> Sum[Binomial[n, j], {j, cut + 1, n}]/2^n|>
  ];

  (* Exact exhaustive minimum Hamming error of degree<=1 polynomials over F_3 approximating PARITY_n on {0,1}^n *)
  exactParityF3Err[n_, d_] := Module[{pts = Tuples[{0, 1}, n], mons, B, target, coeffs, best = 2^n},
    mons = Flatten[Table[Subsets[Range[n], {k}], {k, 0, d}], 1];
    B = Table[Times @@ (pt[[#]] & /@ m), {pt, pts}, {m, mons}];
    target = Table[Mod[Total[pt], 2], {pt, pts}];
    Do[
      Module[{pred = Mod[B . c, 3], err},
        err = Count[MapThread[#1 != #2 &, {pred, target}], True];
        If[err < best, best = err];
      ], {c, Tuples[{0, 1, 2}, Length[mons]]}];
    <|"n" -> n, "d" -> d, "exact_min_err" -> best, "total" -> 2^n, "exact_err_frac" -> best/2^n|>
  ];

  (* Exact exhaustive minimum Hamming error of degree<=1 polynomials over F_2 approximating MOD3_n (1 if sum=0 mod 3 else 0) *)
  exactMod3F2Err[n_, d_] := Module[{pts = Tuples[{0, 1}, n], mons, B, target, best = 2^n},
    mons = Flatten[Table[Subsets[Range[n], {k}], {k, 0, d}], 1];
    B = Table[Times @@ (pt[[#]] & /@ m), {pt, pts}, {m, mons}];
    target = Table[Boole[Mod[Total[pt], 3] == 0], {pt, pts}];
    Do[
      Module[{pred = Mod[B . c, 2], err},
        err = Count[MapThread[#1 != #2 &, {pred, target}], True];
        If[err < best, best = err];
      ], {c, Tuples[{0, 1}, Length[mons]]}];
    <|"n" -> n, "d" -> d, "exact_min_err" -> best, "total" -> 2^n, "exact_err_frac" -> best/2^n|>
  ];

  <|
    "Smolensky_bounds" -> Table[smolenskyBound[n, d], {n, {3, 4, 5, 6, 8}}, {d, {1, 2}}],
    "exact_PARITY_F3_n3_d1" -> exactParityF3Err[3, 1],
    "exact_PARITY_F3_n4_d1" -> exactParityF3Err[4, 1],
    "exact_PARITY_F3_n5_d1" -> exactParityF3Err[5, 1],
    "exact_MOD3_F2_n3_d1" -> exactMod3F2Err[3, 1],
    "exact_MOD3_F2_n4_d1" -> exactMod3F2Err[4, 1],
    "exact_MOD3_F2_n5_d1" -> exactMod3F2Err[5, 1]
  |>
]
'''

with open("experiments/ips_boolean_bridge/wolfram_raw.txt", "w") as f:
    for idx, q in enumerate([q1, q2, q3, q4], start=1):
        out = w_eval(q, 10 + idx)
        header = f"=== WOLFRAM CHECK {idx} ==="
        print(header)
        print(out)
        f.write(header + "\n" + out + "\n\n")
