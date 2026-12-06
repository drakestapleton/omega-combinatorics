# Wolfram Verification Receipts — `discrete_quantum_tur_collider`

Date: `2026-12-01`
Tool: `WolframLanguageEvaluator` (`wolfram` MCP)
Scope: First-principles symbolic and arbitrary-precision verification for Breakthrough A (`discrete_quantum_tur_collider` / `proofs/DiscreteQuantumTurLaw.lean`), covering all classical discrete-time TUR formulas, exact rational `real_givens` (`rat_A`, `rat_B`), `complex_exp`, two-tier entropy production ($S_{\mathrm{meas},B}$ vs. $S_{\mathrm{meas},SB}$), Hasegawa survival activity $\Xi_M(E_{0,M})$ across $M \in \{1,2,4,8,16,64\}$, Lean 4 rational witnesses, `Q32.32` constants, and all 5 scientific negative controls.

### Lean 4.36.0 Verification Summary (`proofs/DiscreteQuantumTurLaw.lean`)
- **Compiler & Kernel Verification:** `ssh spark '~/.elan/bin/lean --stdin' < proofs/DiscreteQuantumTurLaw.lean` (`Lean 4.36.0`, `aarch64-unknown-linux-gnu`), exit `0`, `0` errors, `0` warnings (`58/58` theorems verified).
- `sorry_count: 0`
- `native_decide_count: 0`
- `#print axioms: [propext, Classical.choice, Quot.sound]` (`56` theorems depend strictly on subsets of `[propext, Classical.choice, Quot.sound]`; `2` theorems — `q_eqv_symm`, `factNat_pos` — depend on no axioms `[]`; zero non-standard or trust axioms).
- `broken_model_controls` / `negative_controls` (`5/5` refuted in Lean 4.36.0): `neg_ctrl_unmatched_p0_zero_tur_claim`, `neg_ctrl_sub_third_activity_classical_violation_false`, `neg_ctrl_non_cptp_kraus_breaks_trace`, `neg_ctrl_broken_microreversibility_perpetual_motion`, `neg_ctrl_omitted_s_meas_false_advantage`.

---

## 1. `math-check`: Classical Discrete-Time TUR, 5th-Order Identity & Sweeps

### Query
```wolfram
Module[{qcl, acrit, id5, serAcrit, serFlat, xs, as, sweep, timp, pvdb, gRoot},
  qcl[x_, A_] := (2*ArcTanh[x]/x)*(1 - A*x^2);
  acrit[x_] := (1 - x/ArcTanh[x])/x^2;
  id5 = Simplify[(1 + x^2/3 + x^4/5)*(1 - x^2/3) - (1 + x^4*(4 - 3*x^2)/45)];
  serAcrit = Normal[Series[acrit[x], {x, 0, 8}]];
  serFlat = Normal[Series[qcl[x, 1/3], {x, 0, 8}]];
  gRoot[sig_] := Module[{g}, g /. FindRoot[g*Tanh[g] == sig/2, {g, Max[0.01, sig/2]}, WorkingPrecision -> 30]];
  timp[sig_] := If[sig <= 0, Infinity, Csch[gRoot[sig]]^2];
  pvdb[sig_] := 2/(Exp[sig] - 1);
  xs = {1/10, 1/5, 1/3, 1/2, 2/3, 4/5, 9/10};
  as = {1/10, 1/4, 1/3, 1/2, 3/4, 1};
  sweep = Flatten[Table[
    With[{sig = A*x*2*ArcTanh[x], rv = (1 - A*x^2)/(A*x^2)},
      {N[x, 6], N[A, 6], N[acrit[x], 10], N[rv, 10], N[sig, 10], N[qcl[x, A], 10], N[timp[sig], 10], N[pvdb[sig], 10]}
    ], {x, xs}, {A, as}], 1];
  {
    "id5_zero" -> id5,
    "acrit_series" -> serAcrit,
    "flat_series" -> serFlat,
    "nc1_walk_34_0_14" -> With[{A = 1, x = 1/2}, {A, x, "RelVar" -> (1 - A*x^2)/(A*x^2), "Sigma" -> Simplify[A*x*2*ArcTanh[x]], "Q" -> Simplify[qcl[x, A]], "Q_num" -> N[qcl[x, A], 15]}],
    "sweep_sample" -> Take[sweep, 18],
    "min_Q_A_le_third" -> Min[Select[sweep, #[[2]] <= 0.334 &][[All, 6]]],
    "max_Q_A_eq_third_x_0.9" -> N[qcl[9/10, 1/3], 12]
  }
]
```

### Verbatim Result
```
Out[1]= {"id5_zero" -> 0, "acrit_series" -> 1/3 + (4*x^2)/45 + (44*x^4)/945 + (428*x^6)/14175 + (10196*x^8)/467775, "flat_series" -> 2 + (8*x^4)/45 + (16*x^6)/105 + (8*x^8)/63, "nc1_walk_34_0_14" -> {1, 1/2, "RelVar" -> 3, "Sigma" -> ArcTanh[1/2], "Q" -> 3*ArcTanh[1/2], "Q_num" -> 1.64791843300216453709286785538378855698`15.}, ... "min_Q_A_le_third" -> 2.0000179314394399073388159377301096422`10., "max_Q_A_eq_third_x_0.9" -> 2.388267171990557262007322250309036758`12.}
```

### Additional Classical Sweep & Flatness Check
Query:
```wolfram
Module[{qcl, qclT3, xs, as, sweep, matched},
  qcl[x_, A_] := (2*ArcTanh[x]/x)*(1 - A*x^2);
  qclT3[x_, A_] := 2*(1 + x^2/3 + x^4/5 + x^6/7)*(1 - A*x^2);
  xs = {1/10, 1/5, 1/3, 1/2, 2/3, 4/5, 9/10};
  as = {1/10, 1/4, 1/3, 1/2, 3/4, 1};
  sweep = Table[{x, A, N[(1 - x/ArcTanh[x])/x^2, 8], N[qcl[x, A], 8]}, {x, xs}, {A, as}];
  matched = Table[
    With[{sigB = 0.032411670295474652, A = 10565453952/229553954225},
      With[{xm = x /. FindRoot[A*x*2*ArcTanh[x] == sigB, {x, 0.5}, WorkingPrecision -> 30]},
        {"A" -> N[A, 8], "x_matched" -> N[xm, 10], "Q_cl_matched" -> N[qcl[xm, A], 10]}
      ]
    ], {1}];
  {
    "qClTaylor3_diff" -> Expand[qclT3[x, 1/3] - (2 + (8/45)*x^4 + (16/105)*x^6 - (2/21)*x^8)],
    "acrit_grid" -> Table[{N[x, 4], N[(1 - x/ArcTanh[x])/x^2, 10], N[qcl[x, 1/3], 10]}, {x, xs}],
    "min_Q_A_le_third_all42" -> Min[Select[Flatten[sweep, 1], #[[2]] <= 1/3 &][[All, 4]]],
    "matched_ratA_classical" -> matched
  }
]
```
Verbatim Result:
```
Out[1]= {"qClTaylor3_diff" -> 0, "acrit_grid" -> {{0.1`4., 0.33422690872054224535348251480108308332`10., 2.00001793143943990733917855040340004444`10.}, {0.2`4., 0.33696537623568313992089931509265879318`10., 2.00029453333361095109299672346104887955`10.}, {0.3333333333333333333`4., 0.3438297546662195558404519139886471755`10., 2.00242518828428644942755946199028786333`10.}, {0.5`4., 0.35904309349265042554303933705557199757`10., 2.01412252922486776755794960102463045853`10.}, {0.6666666666666666667`4., 0.38599519632116456787840183545828224764`10., 2.0565039992213504786565258146779064283`10.}, {0.8`4., 0.42470096671645325798219979282986624924`10., 2.16060416771394905974398229928096721915`10.}, {0.9`4., 0.47984951924543769024414937433828950286`10., 2.38826717199055726200732225030903675797`10.}}, "min_Q_A_le_third_all42" -> 2.0000179314394399073`8., "matched_ratA_classical" -> {{"A" -> 0.0460260159214863553`8., "x_matched" -> 0.55841908109129575241585398982971599687`10., "Q_cl_matched" -> 2.22586698547545473461176126242575162863`10.}}}
```

---

## 2. `math-check`: Exact Rational `real_givens` Collision Witnesses (`rat_A` & `rat_B`) & Two-Tier Entropies

### Query
```wolfram
Module[{analyzeGivens},
  analyzeGivens[cth_, sth_, cph_, sph_, q0_, q1_] := Module[
    {R, Usw, U, K, cptp, vec3, mat3, M, MJ, MJ2, ss, rhs, vsol, jmean, anz, varJ, relVar,
     rhoSS, rhoB, rhoSB, rhoBp, rhoSB00, rhoSB11, eigs2, vN2, sigHeat, dSB, sMeasB, qMeasB, dSSB, sMeasSB, qMeasSB,
     gRoot, timp, pvdb, sqrtBrack},
    R = {{cth, -sth}, {sth, cth}};
    Usw = {{1, 0, 0, 0}, {0, cph, -sph, 0}, {0, sph, cph, 0}, {0, 0, 0, 1}};
    U = Usw . KroneckerProduct[R, IdentityMatrix[2]];
    K = Table[U[[1 + {0, 2} + n, 1 + {0, 2} + m]], {n, 0, 1}, {m, 0, 1}];
    cptp = Simplify[Sum[(If[m == 0, q0, q1])*Transpose[K[[n + 1, m + 1]]] . K[[n + 1, m + 1]], {n, 0, 1}, {m, 0, 1}] - IdentityMatrix[2]];
    vec3[mat_] := {mat[[1, 1]], mat[[1, 2]], mat[[2, 2]]};
    mat3[v_] := {{v[[1]], v[[2]]}, {v[[2]], v[[3]]}};
    M = Transpose[Table[vec3[Sum[(If[m == 0, q0, q1])*K[[n + 1, m + 1]] . mat3[UnitVector[3, i]] . Transpose[K[[n + 1, m + 1]]], {n, 0, 1}, {m, 0, 1}]], {i, 1, 3}]];
    MJ = Transpose[Table[vec3[Sum[(n - m)*(If[m == 0, q0, q1])*K[[n + 1, m + 1]] . mat3[UnitVector[3, i]] . Transpose[K[[n + 1, m + 1]]], {n, 0, 1}, {m, 0, 1}]], {i, 1, 3}]];
    MJ2 = Transpose[Table[vec3[Sum[(n - m)^2*(If[m == 0, q0, q1])*K[[n + 1, m + 1]] . mat3[UnitVector[3, i]] . Transpose[K[[n + 1, m + 1]]], {n, 0, 1}, {m, 0, 1}]], {i, 1, 3}]];
    ss = LinearSolve[ReplacePart[IdentityMatrix[3] - M, 3 -> {1, 0, 1}], {0, 0, 1}];
    jmean = (MJ . ss)[[1]] + (MJ . ss)[[3]];
    anz = (MJ2 . ss)[[1]] + (MJ2 . ss)[[3]];
    rhs = (MJ . ss) - jmean*ss;
    vsol = LinearSolve[ReplacePart[IdentityMatrix[3] - M, 3 -> {1, 0, 1}], ReplacePart[rhs, 3 -> 0]];
    varJ = anz - jmean^2 + 2*((MJ . vsol)[[1]] + (MJ . vsol)[[3]]);
    relVar = varJ / jmean^2;
    rhoSS = mat3[ss]; rhoB = DiagonalMatrix[{q0, q1}];
    rhoSB = U . KroneckerProduct[rhoSS, rhoB] . Transpose[U];
    rhoBp = {{rhoSB[[1,1]] + rhoSB[[3,3]], rhoSB[[1,2]] + rhoSB[[3,4]]},
             {rhoSB[[2,1]] + rhoSB[[4,3]], rhoSB[[2,2]] + rhoSB[[4,4]]}};
    rhoSB00 = rhoSB[[{1, 3}, {1, 3}]]; rhoSB11 = rhoSB[[{2, 4}, {2, 4}]];
    eigs2[mat_] := Eigenvalues[N[mat, 40]];
    vN2[mat_] := With[{ev = Select[eigs2[mat], # > 0 &]}, -Total[ev*Log[ev]]];
    sigHeat = (rhoBp[[2, 2]] - q1)*Log[q0/q1];
    dSB = (-rhoBp[[1,1]]*Log[rhoBp[[1,1]]] - rhoBp[[2,2]]*Log[rhoBp[[2,2]]]) - vN2[rhoBp];
    sMeasB = sigHeat + dSB; qMeasB = relVar * sMeasB;
    dSSB = vN2[rhoSB00] + vN2[rhoSB11] - (vN2[rhoSS] - q0*Log[q0] - q1*Log[q1]);
    sMeasSB = sigHeat + dSSB; qMeasSB = relVar * sMeasSB;
    ...
  ];
  {"rat_A" -> analyzeGivens[1599/1601, 80/1601, 35/37, 12/37, 4/5, 1/5],
   "rat_B" -> analyzeGivens[1599/1601, 80/1601, 12/13, 5/13, 4/5, 1/5]}
]
```

### Verbatim Result (`rat_A`)
- `cptp_zero -> {{0, 0}, {0, 0}}`
- `ss -> {20948804/33536005, 1343160/6707201, 12587201/33536005}`
- `anz -> 10565453952/229553954225` (`0.0460260159215`)
- `meanJ -> 138240/6707201` (`0.0206106839500`)
- `vsol -> {796142438508462886404/7543345032921591040025, 29967155951892274752/301733801316863641601, -796142438508462886404/7543345032921591040025}`
- `varJ -> 7722669329459020800/301733801316863641601` (`0.0255943129200`)
- `relVar -> 33518530075777/556322079744` (`60.250224278714692`)
- `rhoBp -> {{26137604/33536005, -1381536/33536005}, {-1381536/33536005, 7398401/33536005}}`
- `rhoSB00 -> {{81030416/167680025, 1074528/6707201}, {1074528/6707201, 49657604/167680025}}`
- `rhoSB11 -> {{23713604/167680025, 268632/6707201}, {268632/6707201, 13278401/167680025}}`
- `sigHeat -> 0.028572474938683615`, `Q_heat -> 1.7214980232536426`
- `dSB -> 0.003839195356791037`, `S_meas_B -> 0.032411670295474652`, `Q_meas_B -> 1.9528104045501027` (`< 2`)
- `Timp_B -> 61.040947154538657` (`g_B -> 0.12764700415544532`), `PVdB_B -> 60.711570701609923`
- `dSSB -> 0.026892685877829962`, `S_meas_SB -> 0.055465160816513577`, `Q_meas_SB -> 3.3417883788499212` (`> 2`)
- `Timp_SB -> 35.394482752198078` (`g_SB -> 0.16730466727724990`)
- `sqrtBrack_SS -> {250324283289609/1124663631360025, 23589/50000, 471781/1000000}`
- `sqrtBrack_B -> {358792295952393/1124663631360025, 28241/50000, 564821/1000000}`
- `sqrtBrack_00 -> {3870779389747344/28116590784000625, 371037/1000000, 185519/500000}`
- `sqrtBrack_11 -> {289301340211209/28116590784000625, 25359/250000, 101437/1000000}`

### Verbatim Result (`rat_B`, `NC5` Witness)
- `cptp_zero -> {{0, 0}, {0, 0}}`
- `ss -> {15475204/22800005, 921024/4560001, 7324801/22800005}`
- `anz -> 46214408/770640169` (`0.059968854284`)
- `meanJ -> 96000/4560001` (`0.021052626962`)
- `varJ -> 2442343743160480000/94818878380813680001` (`0.025757990232`)
- `relVar -> 15264648394753/262656057600` (`58.116490951065733`)
- `rhoBp -> {{17760004/22800005, -230256/4560001}, {-230256/4560001, 5040001/22800005}}`
- `sigHeat -> 0.029185138044379705`, `Q_heat -> 1.6961378110617974` (`< 2`)
- `dSB -> 0.005769997004846448`, `S_meas_B -> 0.034955135049226153`, `Q_meas_B -> 2.0314697897816324` (`> 2`)
- `Timp_B -> 56.551092129868364`, `PVdB_B -> 56.222025794320292`
- `dSSB -> 0.027508871311454008`, `S_meas_SB -> 0.056694009355833713`, `Q_meas_SB -> 3.2948568817079460` (`> 2`)
- `sqrtBrack_SS -> {151257589920009/519840228000025, 107883/200000, 67427/125000}`
- `sqrtBrack_B -> {167100258873609/519840228000025, 566961/1000000, 283481/500000}`

---

## 3. `math-check`: `complex_exp`, Hasegawa $\Xi_M(E_{0,M})$ Sweeps ($M \in \{1,2,4,8,16,64\}$) & Negative Controls

### Verbatim Result (`complex_exp` 4x4 Drazin)
- `ss4 -> {11923426052/15695510065, 541562112/15695510065, -1654907436/15695510065, 3772084013/15695510065}`
- `meanJ4 -> 14881536/3139102013`
- `anz4 -> 3921837860736/107435766394925`
- `varJ4 -> 1212466908181819676874322176/154662951087530120446403580985`
- `relVar4 -> 244423742585809625473/700719894211979520` (`348.818043564590652`)
- `S_meas_B -> 0.008096144940681829`, `Q_meas_B -> 2.824081438623995` (`> 2`)

### Verbatim Result (Hasegawa $\Xi_M(E_{0,M})$ Exact $M \in \{1,2\}$ & Full Sweep $M \in \{1,2,4,8,16,64\}$)
Exact `M=1,2`:
- `M=1`:
  - `p0_null = p0_J0 = 218988500273/229553954225`
  - `Xi_null = Xi_J0 = 13907784380544/281759916005369`
  - `invXi_null = invXi_J0 = 281759916005369/13907784380544`
- `M=2`:
  - `p0_null = 732789671581766230793/805509914357136214025`
  - `Xi_null = 8083178369081232561914338039774464/77764688034677408862044099401875761`
  - `invXi_null = 77764688034677408862044099401875761/8083178369081232561914338039774464`
  - `p0_J0 = 734212076431577769737/805509914357136214025`
  - `Xi_J0 = 317868186181758515355422785814784/3122879491425691933505597112866009`
  - `invXi_J0 = 3122879491425691933505597112866009/317868186181758515355422785814784`

High-precision sweep (`M in {1,2,4,8,16,64}`):
| $M$ | $\mathrm{RelVar}_M$ | $p_{0,\mathrm{null}}$ | $1/\Xi_{\mathrm{null}}$ | $\frac{p_{0,\mathrm{null}}}{1-p_{0,\mathrm{null}}}$ | $p_{0,J=0}$ | $1/\Xi_{J=0}$ | $\frac{p_{0,J=0}}{1-p_{0,J=0}}$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| $1$ | $107.347420405$ | $0.953973984079$ | $20.2591518747$ | $20.7268425255$ | $0.953973984079$ | $20.2591518747$ | $20.7268425255$ |
| $2$ | $51.1042954487$ | $0.909721480171$ | $9.62055821162$ | $10.0768320294$ | $0.911487324172$ | $9.82444808000$ | $10.2978168454$ |
| $4$ | $23.2390377834$ | $0.826167177852$ | $4.32280706314$ | $4.75265354174$ | $0.835669952819$ | $4.60986399252$ | $5.08531438500$ |
| $8$ | $9.79156964656$ | $0.676903837639$ | $1.72751376843$ | $2.09505378428$ | $0.712416484728$ | $2.02999610361$ | $2.47725077029$ |
| $16$ | $3.85932145225$ | $0.440110295199$ | $0.547954040520$ | $0.786066061629$ | $0.536083324921$ | $0.833554028207$ | $1.15555950825$ |
| $64$ | $0.903005185474$ | $0.029999811637$ | $0.030714619548$ | $0.030927634857$ | $0.165320280129$ | $0.190113701025$ | $0.198064330777$ |

### Verbatim Result (Lean Rational Witnesses, `Q32.32` Constants, Negative Controls)
- `lean_g_witness_check`:
  - `gBhi = 1277/10000`: `gBhi*Tanh[gBhi] = 0.016219221847536 > 0.016205835147737 = S_meas_B/2`, `Csch[gBhi]^2 = 60.99001853744523 > 60.2502242787 = relVar`
  - `gSBlo = 1672/10000`: `gSBlo*Tanh[gSBlo] = 0.027698210849320 < 0.027732580408257 = S_meas_SB/2`, `Csch[gSBlo]^2 = 35.43922337164619 < 60.2502242787 = relVar`
- `Q32.32` constants:
  - `ONE_Q32 -> 4294967296`, `LN2_LO -> 2977044471`, `LN2_HI -> 2977044472`, `INV_SQRT2_Q32 -> 3037000499`, `SQRT2_Q32 -> 6074001000`
  - `ln_tail_bound_12 -> 2.5820371278840228*^-11` ULPs, `exp_tail_bound_16 -> 1.4771753291888924*^-11` ULPs
- Negative control checks:
  - `NC1`: `A=1, x=1/2` gives `RelVar = 3, Sigma = ArcTanh[1/2], Q = 3*ArcTanh[1/2] = 1.647918433002165 < 2`
  - `NC2`: `min_Q_A_le_third_all42 = 2.00001793143944 >= 2` (`0` violations for $A \le 1/3$)
  - `NC3`: Perturbing $K_{0,0}[0,0]$ by $+1/1601$ gives `cptp_diff = {{12796/12816005, -64/2563201}, {-64/2563201, 0}} != 0`
  - `NC4`: Setting $q_0 = q_1 = 1/2$ in $\Delta s = \ln(q_0/q_1) = 0$ while preserving biased jump weights gives $\Sigma_{\mathrm{heat}} = 0$ with `meanJ = 138240/6707201 != 0`
  - `NC5`: `rat_B` has `Q_heat = 1.696138 < 2` while `Q_meas_B = 2.031470 > 2`; `rat_A` lifts from `Q_meas_B = 1.952810 < 2` to `Q_meas_SB = 3.341788 > 2`
