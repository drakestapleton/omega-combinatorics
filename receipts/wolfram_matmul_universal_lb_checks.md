# Wolfram Verification Receipts — `matmul_universal_lb`

Date: `2026-12-01`
Tool: `WolframLanguageEvaluator` (`https://agenttools.wolfram.com/mcp`)
Scope: First-principles symbolic and numeric verification (`math-check`) for `matmul_universal_lb` (`proofs/MatmulUniversalLB/` + `src/omsci_matmul_universal_lb.om` + `src/omsci_matmul_universal_lb_witness.om`), covering:
1. Exact polynomial decompositions and integer-ceiling closing lemmas for **Theorem A** (`R_K(<3,3,m>) >= 6m + 1` for all `m >= 1`, both Case 1 `2*rkH >= rkL + 2` and Case 2 `2*rkH <= rkL + 1` via `n3_nullity_le_one`) and **Theorem B** (`R_K(<n,l,m>) >= (n+l)m + n - 2` for all `n >= 4, l >= 3, n - 1 <= (l - 1)m`).
2. Full conservative Dec 1, 2026 arbitrary-field prior-bound DP closure (`1 <= a <= b <= c <= 10`) combining Bläser (1999/2003), `PALOMAR-2026-10-13-000009` (`AIV5/mmrank21` + conservative `5m + 6` ceiling), `PALOMAR-2026-11-26-000064` (`<4,2,4> = 26`), `PALOMAR-2026-11-29-000120` (`<3,2,7> = 35`), `PALOMAR-2026-11-30-000043` (`<3,2,5k+2> >= 24k + 11`), Yang (`arXiv:2609.14393v3`), and full symmetric ChainStep DP (`R(a,b,c) >= R(a,b-1,c) + max(a,c)`), confirming **27** strictly new records in `3 <= a <= b <= c <= 7` (**22** in `3 <= a <= 5, b <= 6, c <= 7`) and unbounded slope gain `(5 + m)/5` on `<3,3,m>` for all `m >= 6` (while explicitly excluding `m = 4, 5` against `mmrank21`).
3. Exact Master Inequality arithmetic for all 4 pure-`OM-2` finite-field (`F_10007`) witnesses (`<3,3,2>` `r=18`, `<3,3,3>` `r=26`, `<3,3,4>` `r=34`, `<4,3,4>` `r=44`).

### Lean 4.36.0 Verification Summary (`proofs/MatmulUniversalLB/`)
- **Compiler & Mathlib:** `leanprover/lean4:v4.36.0` + Mathlib `v4.36.0` (`fc4f59e5`), `lake build` PASS (`0` errors, `0` warnings; `29` `theorem` declarations including `17` audited headline theorems + `4` broken-model/non-vacuity negative controls).
- `sorry_count: 0`
- `native_decide_count: 0`
- `#print axioms: [propext, Classical.choice, Quot.sound]` (`neg_ctrl_4_broken_algo_without_valid_r0` depends strictly on `[propext, Quot.sound]`; all remaining theorems depend strictly on `[propext, Classical.choice, Quot.sound]`; zero custom axioms, zero `unsafe`, zero `@[extern]`/`@[implemented_by]`).
- `broken_model_controls` / `negative_controls` (`4/4` kernel-proved in Lean 4.36.0): `neg_ctrl_1_naive_336_rank_54`, `neg_ctrl_2_naive_445_rank_80`, `neg_ctrl_3_strassen_refutes_small_n`, `neg_ctrl_4_broken_algo_without_valid_r0`.

---

## 1. Symbolic & Numeric Verification Query

```wolfram
Module[{idA1, idA2, idB, ceilA1, ceilA2, ceilB, coeffNonneg, ourOrd, ourSym, priorOrd, priorSym, dp, rec37, rec567, seq33m, witChecks, slopeGain},
  (* 1. Exact algebraic identities + integer ceiling refutations *)
  idA1 = Expand[4*(r - 6*m) - 2 - ((4*r + rkL - 24*m - 2*rkH) + (2*rkH - rkL - 2))] === 0;
  ceilA1 = Reduce[Element[d, Integers] && 4*d >= 2 && d < 1, d] === False;

  idA2 = Expand[5*(r - 6*m) - (3*m - 2) - ((4*r + rkL - 24*m - 2*rkH) + (r - 5*m - rkL) + 2*(rkH + 1 - 2*m))] === 0;
  ceilA2 = Reduce[Element[{m, d}, Integers] && m >= 1 && 5*d >= 3*m - 2 && d < 1, {m, d}] === False;

  idB = Expand[
    2*(n-1)*((l-1)*(r - (n+l)*m - (n-2)) + 1) - (
      2*((l-1)*(n-1)*r + rkL - (l-1)*(n-1)*(n+l)*m - (l-1)*rkH)
      + (l-1)*(2*rkH - (n-1)*rho - (n-3)*rkL)
      + (l-1)*(n-1)*(rho - (n-1))
      + ((l-1)*(n-3) - 2)*(rkL - (n-1))
    )] === 0;
  coeffNonneg = Reduce[n >= 4 && l >= 3 && (l - 1)*(n - 3) - 2 < 0, {n, l}] === False;
  ceilB = Reduce[Element[{l, d}, Integers] && l >= 3 && (l - 1)*d >= -1 && d < 0, {l, d}] === False;

  (* 2. Exact bound functions (Dec 1, 2026 live arbitrary-field floor) *)
  ourOrd[n_, l_, m_] := Max[
    If[n == 3 && l == 3 && m >= 1, 6*m + 1, 0],
    If[n >= 4 && l >= 3 && (l - 1)*m >= n - 1, (n + l)*m + n - 2, 0]
  ];
  ourSym[a_, b_, c_] := Max @@ (ourOrd @@@ Permutations[{a, b, c}]);

  priorOrd[n_, l_, m_] := Max[
    If[m >= n && n >= 2, n*l + l*m + n - l + m - 3, 0],
    If[n == m && l >= n && n >= 3, 2*l*n + 2*n - l - 2, 0],
    If[n == 3 && l == 3 && m >= 3, 5*m + 6, 0],
    If[l >= 2 && m >= n && n == 3,
      Quotient[24*m + 6, 5] + If[Mod[m, 5] == 2, 1, 0] + (l - 2)*m, 0],
    If[l >= 2 && m >= n && n >= 4,
      (n + l)*m + n - 3 + If[n == 4 && m == 4, 1, 0], 0]
  ];
  priorSym[a_, b_, c_] := Max @@ (priorOrd @@@ Permutations[{a, b, c}]);

  dp = Association[];
  Do[
    Module[{key = Sort[{a, b, c}], val},
      val = Max[a*b, a*c, b*c, priorSym[a, b, c]];
      If[a > 1, val = Max[val, dp[Sort[{a - 1, b, c}]] + Max[b, c]]];
      If[b > 1, val = Max[val, dp[Sort[{a, b - 1, c}]] + Max[a, c]]];
      If[c > 1, val = Max[val, dp[Sort[{a, b, c - 1}]] + Max[a, b]]];
      dp[key] = val;
    ],
    {a, 1, 10}, {b, a, 10}, {c, b, 10}
  ];

  rec37 = Select[
    Flatten[Table[
      With[{pr = dp[{a, b, c}], ou = ourSym[a, b, c]},
        {a, b, c, priorSym[a, b, c], pr, ou, ou - pr}],
      {a, 3, 7}, {b, a, 7}, {c, b, 7}], 2],
    #[[7]] > 0 &
  ];
  rec567 = Select[rec37, #[[1]] <= 5 && #[[2]] <= 6 &];
  seq33m = Table[
    With[{pr = dp[Sort[{3, 3, m}]], ou = ourSym[3, 3, m]},
      {m, priorSym[3, 3, m], pr, ou, ou - pr}],
    {m, 1, 10}
  ];
  slopeGain = Simplify[(6*m + 1) - ((24*m/5) + m)];

  witChecks = {
    {"<3,3,2>", 18, 8, 4, 16 == (3-1)*(3-1)*2 + (3-1)*4, (3-1)*4 - 8 == 0, (3-1)*(3-1)*(18 - (3+3)*2) == 24},
    {"<3,3,3>", 26, 11, 6, 24 == (3-1)*(3-1)*3 + (3-1)*6, (3-1)*6 - 11 == 1, (3-1)*(3-1)*(26 - (3+3)*3) == 32},
    {"<3,3,4>", 34, 14, 8, 32 == (3-1)*(3-1)*4 + (3-1)*8, (3-1)*8 - 14 == 2, (3-1)*(3-1)*(34 - (3+3)*4) == 40},
    {"<4,3,4>", 44, 20, 24, 72 == (4-1)*(3-1)*4 + (3-1)*24, (3-1)*24 - 20 == 28, (3-1)*(4-1)*(44 - (4+3)*4) == 96}
  };

  Association[
    "idA1" -> idA1,
    "ceilA1_no_counterexample" -> ceilA1,
    "idA2" -> idA2,
    "ceilA2_no_counterexample" -> ceilA2,
    "idB" -> idB,
    "coeff_nonneg_all_n4_l3" -> coeffNonneg,
    "ceilB_no_counterexample" -> ceilB,
    "slope_gain_33m" -> slopeGain,
    "count_3_to_7_beats_full_DP" -> Length[rec37],
    "count_567_beats_full_DP" -> Length[rec567],
    "records_3_to_7" -> rec37,
    "seq_3_3_m_1_to_10" -> seq33m,
    "witness_checks" -> witChecks
  ]
]
```

## 2. Verbatim Wolfram Result

```
Out[1]= <|"idA1" -> True, "ceilA1_no_counterexample" -> True, "idA2" -> True, "ceilA2_no_counterexample" -> True, "idB" -> True, "coeff_nonneg_all_n4_l3" -> True, "ceilB_no_counterexample" -> True, "slope_gain_33m" -> (5 + m)/5, "count_3_to_7_beats_full_DP" -> 27, "count_567_beats_full_DP" -> 22, "records_3_to_7" -> {{3, 3, 6, 36, 36, 37, 1}, {3, 3, 7, 42, 42, 43, 1}, {3, 4, 5, 36, 36, 37, 1}, {3, 4, 6, 43, 43, 44, 1}, {3, 4, 7, 50, 50, 51, 1}, {3, 5, 5, 42, 42, 43, 1}, {3, 5, 6, 50, 50, 51, 1}, {3, 5, 7, 58, 58, 59, 1}, {3, 6, 6, 57, 57, 58, 1}, {3, 6, 7, 66, 66, 67, 1}, {3, 7, 7, 74, 74, 75, 1}, {4, 4, 5, 41, 41, 42, 1}, {4, 4, 6, 49, 49, 50, 1}, {4, 4, 7, 57, 57, 58, 1}, {4, 5, 5, 47, 47, 48, 1}, {4, 5, 6, 56, 56, 57, 1}, {4, 5, 7, 65, 65, 66, 1}, {4, 6, 6, 63, 63, 64, 1}, {4, 6, 7, 73, 73, 74, 1}, {4, 7, 7, 81, 81, 82, 1}, {5, 5, 6, 62, 62, 63, 1}, {5, 5, 7, 72, 72, 73, 1}, {5, 6, 6, 69, 69, 70, 1}, {5, 6, 7, 80, 80, 81, 1}, {5, 7, 7, 88, 88, 89, 1}, {6, 6, 7, 87, 87, 88, 1}, {6, 7, 7, 95, 95, 96, 1}}, "seq_3_3_m_1_to_10" -> {{1, 8, 9, 7, -2}, {2, 15, 15, 13, -2}, {3, 21, 21, 19, -2}, {4, 26, 26, 25, -1}, {5, 31, 31, 31, 0}, {6, 36, 36, 37, 1}, {7, 42, 42, 43, 1}, {8, 47, 47, 49, 2}, {9, 53, 53, 55, 2}, {10, 59, 59, 61, 2}}, "witness_checks" -> {{"<3,3,2>", 18, 8, 4, True, True, True}, {"<3,3,3>", 26, 11, 6, True, True, True}, {"<3,3,4>", 34, 14, 8, True, True, True}, {"<4,3,4>", 44, 20, 24, True, True, True}}|>
```
