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
    "clientInfo": {"name": "ips-boolean-wolfram-5", "version": "1.0"}
}, 1)

def w_eval(code, req_id):
    _, res = mcp_call("tools/call", {"name": "WolframLanguageEvaluator", "arguments": {"code": code}}, req_id, sid)
    txt = "\n".join(c.get("text", "") for c in res.get("result", {}).get("content", []))
    return txt

q5 = r'''
Module[{hamCycles, edgesOf, spdRanks, tseitinExact, c3Edges, k4Edges, php23DualCheck, php23F2RefCheck},
  hamCycles[m_] := Select[Permutations[Range[m]],
    Module[{cs = First[PermutationCycles[#]]}, Length[cs] == 1 && Length[First[cs]] == m] &];
  edgesOf[m_] := Flatten[Table[If[i != j, {i, j}, Nothing], {i, 1, m}, {j, 1, m}], 1];

  (* Exact shifted partial derivative rank (k=1 derivs, l=1 shifts) in free F_2[x] vs mod I_Bool *)
  spdRanks[m_] := Module[{edges = edgesOf[m], cycs = hamCycles[m], n, vars, pos, poly, d1, shFree, shBool,
    rulesFree, rulesBool, monsFree, monsBool, idxF, idxB, matF, matB},
    n = Length[edges];
    vars = Array[x, n];
    pos = AssociationThread[edges -> Range[n]];
    poly = Total[Table[Times @@ Table[vars[[pos[{i, cyc[[i]]}]]], {i, 1, m}], {cyc, cycs}]];
    d1 = Table[D[poly, v], {v, vars}];
    shFree = Flatten[Table[Expand[v * d], {v, Join[{1}, vars]}, {d, d1}]];
    rulesFree = CoefficientRules[#, vars] & /@ shFree;
    (* Modulo I_Bool: replace every exponent >= 1 by 1 *)
    rulesBool = Table[
      Normal[Merge[Map[(Map[Min[#, 1] &, First[#]] -> Last[#]) &, r], Total]],
      {r, rulesFree}];
    monsFree = Union[Flatten[Map[First, rulesFree, {2}], 1]];
    monsBool = Union[Flatten[Map[First, rulesBool, {2}], 1]];
    idxF = AssociationThread[monsFree -> Range[Length[monsFree]]];
    idxB = AssociationThread[monsBool -> Range[Length[monsBool]]];
    matF = Table[Module[{row = ConstantArray[0, Length[monsFree]]},
      Do[row[[idxF[First[kv]]]] = Mod[Last[kv], 2], {kv, r}]; row], {r, rulesFree}];
    matB = Table[Module[{row = ConstantArray[0, Length[monsBool]]},
      Do[row[[idxB[First[kv]]]] = Mod[Last[kv], 2], {kv, r}]; row], {r, rulesBool}];
    (* Also compute exact multilinear coefficient-matrix rank across balanced n/2 | n/2 cut *)
    Module[{half = n/2, halfMonsA, halfMonsB, coeffMat, rkCut},
      coeffMat = Normal[SparseArray[
        Table[
          Module[{ebits = Table[pos[{i, cyc[[i]]}], {i, 1, m}], aKey, bKey},
            aKey = Select[ebits, # <= half &];
            bKey = Select[ebits, # > half &];
            {aKey, bKey}
          ], {cyc, cycs}] // Function[pairs,
            Module[{uA = Union[First /@ pairs], uB = Union[Last /@ pairs], iA, iB},
              iA = AssociationThread[uA -> Range[Length[uA]]];
              iB = AssociationThread[uB -> Range[Length[uB]]];
              Map[{iA[First[#]], iB[Last[#]]} -> 1 &, pairs]
            ]
          ]]];
      rkCut = MatrixRank[coeffMat, Modulus -> 2];
      <|"m" -> m, "n" -> n, "cycles" -> Length[cycs],
        "spd_k1_l1_free_F2" -> MatrixRank[matF, Modulus -> 2],
        "spd_k1_l1_modIBool_F2" -> MatrixRank[matB, Modulus -> 2],
        "spd_drop_from_IBool" -> MatrixRank[matF, Modulus -> 2] - MatrixRank[matB, Modulus -> 2],
        "balanced_cut_F2_rank" -> rkCut|>
    ]
  ];

  (* Exact Tseitin NS degree for C_3 (d=3,4) and K_4 (d=5,6) over F_3 and Q, PLUS explicit dual functional vector *)
  tseitinExact[nV_, edges_, charges_, dList_, modP_] := Module[{mE = Length[edges], inc, res = <||>},
    inc = Table[Flatten[Position[edges, e_ /; MemberQ[e, v]]], {v, 1, nV}];
    Do[
      Module[{monsAll, monIdx, rows = {}, rhs, rkA, rkAug, hasRef, dual = None},
        monsAll = Subsets[Range[mE]];
        monIdx = AssociationThread[monsAll -> Range[Length[monsAll]]];
        Do[
          Module[{fv = inc[[v]], degF = Length[inc[[v]]], ch = charges[[v]], multMons},
            If[d >= degF,
              multMons = Flatten[Table[Subsets[Range[mE], {k}], {k, 0, Min[mE, d - degF]}], 1];
              Do[
                Module[{row = ConstantArray[0, Length[monsAll]], prodMon},
                  prodMon = Sort[SymmetricDifference[mm, fv]];
                  row[[monIdx[prodMon]]] += 1;
                  row[[monIdx[mm]]] -= ch;
                  AppendTo[rows, row];
                ], {mm, multMons}];
            ];
          ], {v, 1, nV}];
        rhs = UnitVector[Length[monsAll], 1];
        Module[{mat = Transpose[rows], aug = Transpose[Append[rows, rhs]], ns},
          If[modP == 0,
            rkA = MatrixRank[mat]; rkAug = MatrixRank[aug],
            rkA = MatrixRank[mat, Modulus -> modP]; rkAug = MatrixRank[aug, Modulus -> modP]
          ];
          hasRef = (rkA == rkAug);
          If[!hasRef,
            ns = If[modP == 0, NullSpace[rows], NullSpace[rows, Modulus -> modP]];
            (* Find a dual vector with L(1) != 0 *)
            With[{cand = SelectFirst[ns, First[#] != 0 &]},
              If[!MissingQ[cand],
                dual = If[modP == 0, cand / First[cand], Mod[cand * PowerMod[First[cand], -1, modP], modP]];
              ];
            ];
          ];
        ];
        res[d] = <|"rk" -> rkA, "refutable" -> hasRef, "has_dual" -> (dual =!= None),
                   "dual_nonzero_entries" -> If[dual === None, 0, Count[dual, _?(# != 0 &)]],
                   "dual_sample" -> If[dual === None, None,
                     Select[Thread[monsAll -> dual], Last[#] != 0 &] // Take[#, UpTo[12]] &]|>;
      ], {d, dList}];
    res
  ];

  c3Edges = {{1,2}, {2,3}, {3,1}};
  k4Edges = Subsets[Range[4], {2}];

  (* Verify explicit PHP_2^3 degree-2 F_2 refutation & degree-2 Z/F_3 dual L(1)=2, L(x_{ij})=1, L(x_{i1}x_{i'2})=1 (i!=i') *)
  Module[{x11, x12, x21, x22, x31, x32, p1, p2, p3, s1, s2, refF2},
    p1 = x11 + x12 - 1; p2 = x21 + x22 - 1; p3 = x31 + x32 - 1;
    s1 = x11 + x21 + x31; s2 = x12 + x22 + x32;
    (* Exact identity over Z:
       s1*(p1+p2+p3) - (x11*p1 + x21*p2 + x31*p3) - (p1*p2 + p1*p3 + p2*p3) ... let's check directly:
       Over Z mod (x^2-x, x_{ij}x_{i'j}):
       p1*p2 + p1*p3 + p2*p3 = (x11x22 + x12x21 + x11x32 + x12x31 + x21x32 + x22x31) - 2*(s1+s2) + 3
       and s1*(p1+p2+p3) = (x11+x21+x31)^2 + s1*s2 - 3*s1 = s1 + (x11x12+x21x22+x31x32) + (cross) - 3*s1 = cross + diag - 2*s1.
       Also x11*p1 + x21*p2 + x31*p3 = diag.
       So s1*(p1+p2+p3) - (x11*p1+x21*p2+x31*p3) - (p1*p2+p1*p3+p2*p3) - 2*(p1+p2+p3)
       = -2*s1 + 2*(s1+s2) - 3 - 2*(s1+s2) + 6 = 3 - 2*s1 !! *)
    refF2 = Expand[
      s1*(p1 + p2 + p3) - (x11*p1 + x21*p2 + x31*p3) - (p1*p2 + p1*p3 + p2*p3) - 2*(p1 + p2 + p3)
      /. {x11^2 -> x11, x12^2 -> x12, x21^2 -> x21, x22^2 -> x22, x31^2 -> x31, x32^2 -> x32,
          x11*x21 -> 0, x11*x31 -> 0, x21*x31 -> 0, x12*x22 -> 0, x12*x32 -> 0, x22*x32 -> 0}
    ];
    php23F2RefCheck = <|"exact_Z_mod_bool_hole" -> refF2, "mod2_is_1" -> (PolynomialMod[refF2, 2] === 1)|>;
  ];

  <|
    "spd_HC3" -> spdRanks[3],
    "spd_HC4" -> spdRanks[4],
    "spd_HC5" -> spdRanks[5],
    "C3_odd_Q_d3_4" -> tseitinExact[3, c3Edges, {-1, 1, 1}, {2, 3, 4}, 0],
    "C3_odd_F3_d3_4" -> tseitinExact[3, c3Edges, {-1, 1, 1}, {2, 3, 4}, 3],
    "K4_odd_Q_d5_6" -> tseitinExact[4, k4Edges, {-1, 1, 1, 1}, {4, 5, 6}, 0],
    "K4_odd_F3_d5_6" -> tseitinExact[4, k4Edges, {-1, 1, 1, 1}, {4, 5, 6}, 3],
    "PHP23_deg2_F2_refutation" -> php23F2RefCheck
  |>
]
'''

out5 = w_eval(q5, 20)
print("=== WOLFRAM CHECK 5 ===")
print(out5)
with open("experiments/ips_boolean_bridge/wolfram_raw.txt", "a") as f:
    f.write("=== WOLFRAM CHECK 5 ===\n" + out5 + "\n\n")
