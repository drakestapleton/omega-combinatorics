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
    "clientInfo": {"name": "smolensky-williams-wolfram", "version": "1.0"}
}, 1)

def w_eval(code, req_id):
    _, res = mcp_call("tools/call", {"name": "WolframLanguageEvaluator", "arguments": {"code": code}}, req_id, sid)
    txt = "\n".join(c.get("text", "") for c in res.get("result", {}).get("content", []))
    return txt

q1 = r'''
(* Check 1: Universal-n Smolensky bounds (sharp Floor[(n+d)/2] vs classic Floor[n/2]+d)
   and exact finite discrepancy tables for PARITY_n, MOD3_n, MAJ_n, HC_3 over F_2, F_3, F_5 *)
Module[{smolTable, exactErrFp, hc3ErrF3},
  smolTable = Table[
    With[{kSharp = Floor[(n + d)/2], kClassic = Floor[n/2] + d},
      <|"n" -> n, "d" -> d,
        "maxAgree_sharp" -> Sum[Binomial[n, j], {j, 0, Min[n, kSharp]}],
        "minErr_sharp" -> Sum[Binomial[n, j], {j, Min[n, kSharp] + 1, n}],
        "maxAgree_classic" -> Sum[Binomial[n, j], {j, 0, Min[n, kClassic]}],
        "minErr_classic" -> Sum[Binomial[n, j], {j, Min[n, kClassic] + 1, n}],
        "total" -> 2^n|>
    ],
    {n, {3, 4, 5, 6, 8, 10, 12}}, {d, {1, 2}}
  ];

  (* Exact minimum Hamming error of degree<=d polynomials over F_p approximating target fn on {0,1}^n *)
  exactErrFp[n_, d_, p_, targetFn_] := Module[{pts = Tuples[{0, 1}, n], mons, B, tgt, best = 2^n},
    mons = Flatten[Table[Subsets[Range[n], {k}], {k, 0, d}], 1];
    B = Table[Times @@ (pt[[#]] & /@ m), {pt, pts}, {m, mons}];
    tgt = targetFn /@ pts;
    Do[
      Module[{pred = Mod[B . c, p], err},
        err = Count[MapThread[#1 != #2 &, {pred, tgt}], True];
        If[err < best, best = err];
      ], {c, Tuples[Range[0, p - 1], Length[mons]]}];
    <|"n" -> n, "d" -> d, "p" -> p, "min_err" -> best, "total" -> 2^n, "err_frac" -> best/2^n|>
  ];

  (* Exact deg<=1 F_3 approximation error of XOR-HC_3 on {0,1}^6 (7 coeffs -> 3^7 = 2187) *)
  hc3ErrF3 = exactErrFp[6, 1, 3, Function[pt, Mod[pt[[1]]*pt[[2]]*pt[[3]] + pt[[4]]*pt[[5]]*pt[[6]], 2]]];

  <|
    "smolensky_table" -> smolTable,
    "PARITY_F3" -> {exactErrFp[3, 1, 3, Mod[Total[#], 2] &], exactErrFp[4, 1, 3, Mod[Total[#], 2] &], exactErrFp[5, 1, 3, Mod[Total[#], 2] &]},
    "PARITY_F5" -> {exactErrFp[3, 1, 5, Mod[Total[#], 2] &], exactErrFp[4, 1, 5, Mod[Total[#], 2] &]},
    "MOD3_F2"   -> {exactErrFp[3, 1, 2, Boole[Mod[Total[#], 3] == 0] &], exactErrFp[4, 1, 2, Boole[Mod[Total[#], 3] == 0] &], exactErrFp[5, 1, 2, Boole[Mod[Total[#], 3] == 0] &], exactErrFp[4, 2, 2, Boole[Mod[Total[#], 3] == 0] &]},
    "MAJ_F2"    -> {exactErrFp[3, 1, 2, Boole[Total[#] >= 2] &], exactErrFp[5, 1, 2, Boole[Total[#] >= 3] &], exactErrFp[5, 2, 2, Boole[Total[#] >= 3] &]},
    "MAJ_F3"    -> {exactErrFp[3, 1, 3, Boole[Total[#] >= 2] &], exactErrFp[5, 1, 3, Boole[Total[#] >= 3] &]},
    "HC3_XOR_F3_d1" -> hc3ErrF3,
    "HC3_XOR_F2_d1" -> exactErrFp[6, 1, 2, Function[pt, Mod[pt[[1]]*pt[[2]]*pt[[3]] + pt[[4]]*pt[[5]]*pt[[6]], 2]]]
  |>
]
'''

q2 = r'''
(* Check 2: Barrington-Beigel-Rudich (BBR) composite-modulus Z/6Z sublinear-degree weak representation of OR_n
   vs prime-modulus F_p exact degree = n and weak degree >= Ceiling[n/(p-1)] *)
Module[{bbrCheck, primeORExact, primeWeakLower, bbrCases},
  (* For any a >= 1, b >= 1, n = 2^a * 3^b - 1:
     Q2(s) = 1 - Product[1 - Binomial[s, 2^j], {j, 0, a-1}] (deg 2^a - 1, 0 mod 2 iff 2^a | s)
     Q3(s) = 1 - Product[1 - Binomial[s, 3^j]^2, {j, 0, b-1}] (deg 3^b - 1, 0 mod 3 iff 3^b | s)
     P_{a,b}(s) = Mod[3*Q2(s) + 4*Q3(s), 6] (deg Max[2^a - 1, 3^b - 1]):
     Verify P_{a,b}(s) == 0 mod 6 iff s == 0 across ALL s = 0..n! *)
  bbrCheck[a_, b_] := Module[{n = 2^a * 3^b - 1, deg = Max[2^a - 1, 3^b - 1], q2, q3, p6, zeros},
    q2[s_] := Mod[1 - Product[1 - Mod[Binomial[s, 2^j], 2], {j, 0, a - 1}], 2];
    q3[s_] := Mod[1 - Product[1 - Mod[Binomial[s, 3^j]^2, 3], {j, 0, b - 1}], 3];
    p6[s_] := Mod[3*q2[s] + 4*q3[s], 6];
    zeros = Select[Range[0, n], p6[#] == 0 &];
    <|"a" -> a, "b" -> b, "n" -> n, "deg_Z6" -> deg, "deg_F2_weak" -> n, "deg_F3_weak_lb" -> Ceiling[n/2],
      "speedup_vs_F2" -> N[n/deg, 5], "zeros_in_0_to_n" -> zeros, "valid_weak_OR" -> (zeros === {0})|>
  ];

  bbrCases = {bbrCheck[1, 1], bbrCheck[2, 1], bbrCheck[2, 2], bbrCheck[3, 2], bbrCheck[4, 2], bbrCheck[4, 3], bbrCheck[5, 3]};

  (* Explicit expanded BBR degree-2 polynomial for OR_5 mod 6: P(x) = e1(x) + 2*e2(x) mod 6 *)
  Module[{or5Vals, or5Zeros, or11Vals, or11Zeros},
    or5Vals = Table[Mod[s + 2*Binomial[s, 2], 6], {s, 0, 5}];
    or5Zeros = Select[Range[0, 5], Mod[# + 2*Binomial[#, 2], 6] == 0 &];
    (* Explicit OR_11 degree-3 polynomial mod 6:
       Q2(s) = 1 - (1 - s)(1 - Binomial[s,2]) = s + Binomial[s,2] - s*Binomial[s,2] mod 2
       Note s*Binomial[s,2] = 3*Binomial[s,3] + 2*Binomial[s,2] == Binomial[s,3] mod 2!
       So Q2(s) == e1 + e2 + e3 (mod 2) (exact degree 3 multilinear symmetric poly!)
       And Q3(s) == e1 + 2*e2 (mod 3) (exact degree 2!)
       CRT: 3*(e1+e2+e3) + 4*(e1+2*e2) == 7*e1 + 11*e2 + 3*e3 == e1 + 5*e2 + 3*e3 (mod 6)!! *)
    or11Vals = Table[Mod[Binomial[s, 1] + 5*Binomial[s, 2] + 3*Binomial[s, 3], 6], {s, 0, 11}];
    or11Zeros = Select[Range[0, 11], Mod[Binomial[#, 1] + 5*Binomial[#, 2] + 3*Binomial[#, 3], 6] == 0 &];

    (* Exact OR_n multilinear polynomial over any field: 1 - Product[1 - x_i] has top coeff (-1)^(n-1) != 0 *)
    primeORExact = Table[
      With[{vars = Array[x, n], poly},
        poly = Expand[1 - Product[1 - x[i], {i, 1, n}]];
        <|"n" -> n, "top_coeff" -> Coefficient[poly, Times @@ vars], "deg" -> n|>
      ], {n, 1, 6}];

    (* Beigel-Tarui / Williams fast batching ratio: 2^n * Sum[Binomial[n,j],{j,0,d}] vs n * 2^n *)
    Module[{williamsBatch},
      williamsBatch = Table[
        With[{naiveOps = 2^n * Sum[Binomial[n, j], {j, 0, d}], fastMobiusOps = n * 2^n},
          <|"n" -> n, "d" -> d, "monomials" -> Sum[Binomial[n, j], {j, 0, d}],
            "naive_eval_ops" -> naiveOps, "fast_mobius_ops" -> fastMobiusOps,
            "saving_ratio" -> N[naiveOps / fastMobiusOps, 5]|>
        ], {n, {10, 16, 20}}, {d, {2, 3, 4}}];

      <|
        "BBR_family" -> bbrCases,
        "OR5_deg2_vals_mod6" -> or5Vals,
        "OR5_deg2_valid" -> (or5Zeros === {0}),
        "OR11_deg3_vals_mod6" -> or11Vals,
        "OR11_deg3_valid" -> (or11Zeros === {0}),
        "prime_OR_exact_deg" -> primeORExact,
        "williams_batch_savings" -> williamsBatch
      |>
    ]
  ]
]
'''

with open("experiments/smolensky_williams_ac0p/wolfram_raw.txt", "w") as f:
    for idx, q in enumerate([q1, q2], start=1):
        out = w_eval(q, 30 + idx)
        header = f"=== WOLFRAM CHECK {idx} ==="
        print(header)
        print(out)
        f.write(header + "\n" + out + "\n\n")
