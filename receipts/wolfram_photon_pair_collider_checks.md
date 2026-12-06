# Wolfram Symbolic & Numeric Verification Receipt — Omega Principia Paper #19 (`photon_pair_collider`)

All symbolic and numeric derivations for the DGX Spark partner-photon benchmark (`spark_photon_pairs.py`), focal-plane aperture selection bias, peaked-source Huffman wall, Malus $\Phi^+$ polarization entropy, active 2x2 CHSH hyperentangled bounds, and 64-bit rANS rate comparisons were computed via the hosted Wolfram Language MCP (`WolframLanguageEvaluator` + `WolframAlpha`).

---

## Check 1 (`math-check`): Malus $\Phi^+$ Polarization Entropy on `(0°, 23°, 45°, 90°)`

### Query (`WolframLanguageEvaluator`)
```wolfram
Module[{settings = {0, 23, 45, 90}, pMatch, h2, polEntropies, avgPolH},
  h2[p_] := If[p <= 0 || p >= 1, 0, -p Log2[p] - (1 - p) Log2[1 - p]];
  pMatch = Table[N[Cos[s Degree]^2, 12], {s, settings}];
  polEntropies = Table[N[h2[1 - Cos[s Degree]^2], 12], {s, settings}];
  avgPolH = Mean[polEntropies];
  <|
    "check_int" -> Integrate[x^2, {x, 0, 1}],
    "pMatch_0_23_45_90" -> pMatch,
    "H_pol_per_setting" -> polEntropies,
    "H_pol_given_left_and_setting" -> avgPolH,
    "I_pol_mutual_info_bits" -> 1 - avgPolH
  |>
]
```

### Verbatim Result
```text
<|"check_int" -> 1/3,
  "pMatch_0_23_45_90" -> {1., 0.847329185229, 0.5, 0},
  "H_pol_per_setting" -> {0, 0.616483857762, 1., 0},
  "H_pol_given_left_and_setting" -> 0.404120964440,
  "I_pol_mutual_info_bits" -> 0.595879035560|>
```

### Cross-Check (`WolframAlpha`)
- Query: `cos(23 degrees)^2`
- Result: `cos^2((23 pi)/180) = 0.8473291852294986433282031497113431149599...`

---

## Check 2 (`math-check`): Exact 32x32 Continuous-to-Discrete Focal-Plane Joint Integral

### Query (`WolframLanguageEvaluator`)
```wolfram
Module[{f = 25., pitch = 0.75, sig = 0.18, thMax = 24. * Pi / 180., pBin, joint, margL, margR, hMargR, hCondRGivenL, modeR, residDist, hGlobalResid, hPol = N[-Sin[23 Degree]^2 Log2[Sin[23 Degree]^2]/4 - Cos[23 Degree]^2 Log2[Cos[23 Degree]^2]/4 + 1/4, 12], a, b},
  pBin[k_, mu_] := Which[
    k == 0, 0.5 Erfc[-((1 - 16) pitch - mu)/(Sqrt[2.] sig)],
    k == 31, 0.5 Erfc[((31 - 16) pitch - mu)/(Sqrt[2.] sig)],
    True, 0.5 (Erfc[((k - 16) pitch - mu)/(Sqrt[2.] sig)] - Erfc[((k + 1 - 16) pitch - mu)/(Sqrt[2.] sig)])
  ];
  joint = Table[
    If[Abs[(i + j) - 31] > 5, 0.,
      a = Max[-thMax, ArcTan[((i - 16) pitch - 10 sig)/f]];
      b = Min[thMax, ArcTan[((i + 1 - 16) pitch + 10 sig)/f]];
      If[a >= b, 0., Quiet @ NIntegrate[pBin[i, f Tan[th]] * pBin[j, -f Tan[th]] / (2 thMax), {th, a, b}]]
    ],
    {i, 0, 31}, {j, 0, 31}
  ];
  margL = Total[joint, {2}]; margR = Total[joint, {1}];
  hMargR = -Sum[If[p > 0, p Log2[p], 0], {p, margR}];
  hCondRGivenL = -Sum[If[joint[[i, j]] > 0, joint[[i, j]] Log2[joint[[i, j]] / margL[[i]]], 0], {i, 1, 32}, {j, 1, 32}];
  modeR = Table[Ordering[joint[[i]], -1][[1]] - 1, {i, 1, 32}];
  residDist = Table[0., {32}];
  Do[residDist[[Mod[(j - 1) - modeR[[i]], 32] + 1]] += joint[[i, j]], {i, 1, 32}, {j, 1, 32}];
  hGlobalResid = -Sum[If[p > 0, p Log2[p], 0], {p, residDist}];
  <|
    "sumJoint" -> Total[joint, 2],
    "H_rp_marginal" -> hMargR,
    "H_rp_given_lp_exact" -> hCondRGivenL,
    "H_global_residual_delta" -> hGlobalResid,
    "modeR_table" -> modeR,
    "Row1_Shannon_RightAlone" -> hMargR + 1.,
    "Row2_Shannon_LeftPixel" -> hCondRGivenL + 1.,
    "Row3_Shannon_LeftPortSettings" -> hMargR + hPol,
    "Row4_Shannon_Both" -> hCondRGivenL + hPol,
    "Spatial_Mutual_Info_I_lp_rp" -> hMargR - hCondRGivenL,
    "Total_Mutual_Info_bits" -> (hMargR + 1.) - (hCondRGivenL + hPol),
    "residDist_near0" -> {residDist[[31]], residDist[[32]], residDist[[1]], residDist[[2]], residDist[[3]]}
  |>
]
```

### Verbatim Result
```text
<|"sumJoint" -> 0.9999999999978706,
  "H_rp_marginal" -> 4.915128682739083,
  "H_rp_given_lp_exact" -> 1.1037229136702682,
  "H_global_residual_delta" -> 1.1079492251114114,
  "modeR_table" -> {30, 30, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 1},
  "Row1_Shannon_RightAlone" -> 5.915128682739083,
  "Row2_Shannon_LeftPixel" -> 2.103722913670268,
  "Row3_Shannon_LeftPortSettings" -> 5.3192496471795145,
  "Row4_Shannon_Both" -> 1.5078438781106995,
  "Spatial_Mutual_Info_I_lp_rp" -> 3.811405769068815,
  "Total_Mutual_Info_bits" -> 4.407284804628384,
  "residDist_near0" -> {0.0001532485238078185, 0.13342547257777854, 0.7328425575973462, 0.13342547257777854, 0.00015324852380781874}|>
```

---

## Check 3 (`math-check`): Focal-Plane Edge Selection-Bias Posterior at `lp = 0`

### Query (`WolframLanguageEvaluator`)
```wolfram
Module[{f = 25., pitch = 0.75, sig = 0.18, thMax = 24. * Pi / 180., pBin, p0r29, p0r30, p0r31, p0tot},
  pBin[k_, mu_] := Which[
    k == 0, 0.5 Erfc[-((1 - 16) pitch - mu)/(Sqrt[2.] sig)],
    k == 31, 0.5 Erfc[((31 - 16) pitch - mu)/(Sqrt[2.] sig)],
    True, 0.5 (Erfc[((k - 16) pitch - mu)/(Sqrt[2.] sig)] - Erfc[((k + 1 - 16) pitch - mu)/(Sqrt[2.] sig)])
  ];
  p0tot = NIntegrate[pBin[0, f Tan[th]] / (2 thMax), {th, -thMax, 0}];
  p0r29 = NIntegrate[pBin[0, f Tan[th]] * pBin[29, -f Tan[th]] / (2 thMax), {th, -thMax, 0}] / p0tot;
  p0r30 = NIntegrate[pBin[0, f Tan[th]] * pBin[30, -f Tan[th]] / (2 thMax), {th, -thMax, 0}] / p0tot;
  p0r31 = NIntegrate[pBin[0, f Tan[th]] * pBin[31, -f Tan[th]] / (2 thMax), {th, -thMax, 0}] / p0tot;
  <|
    "xAtMinus24InPixels" -> f Tan[-thMax] / pitch + 16,
    "PLp0" -> p0tot,
    "PRp29GivenLp0" -> p0r29,
    "PRp30GivenLp0" -> p0r30,
    "PRp31GivenLp0" -> p0r31,
    "Ratio30Over31" -> p0r30 / p0r31
  |>
]
```

### Verbatim Result
```text
<|"xAtMinus24InPixels" -> 1.159043823048794,
  "PLp0" -> 0.0010940759714707943,
  "PRp29GivenLp0" -> 0.0041828026341338646,
  "PRp30GivenLp0" -> 0.8544623576113218,
  "PRp31GivenLp0" -> 0.1413548368620218,
  "Ratio30Over31" -> 6.044804525828663|>
```

---

## Check 4 (`math-check`): Classical Chained-Bell Floor, Active 2x2 CHSH Joint Bounds & Byte-to-Bit Conversions

### Query (`WolframLanguageEvaluator`)
```wolfram
Module[{h2, p23, p225, hPol4, hLhv4, hQmChsh, hLhvChsh, hSpatial = 1.1037229136702682, nTest = 80000, pyS23 = {62115, 25721, 56664, 20270}, omS23 = {59240, 21404, 53252, 15414}, omShufS23 = {59240, 153952, 88826, 183538}, omS73 = {59246, 21398, 53302, 15454}},
  h2[p_] := -p Log2[p] - (1 - p) Log2[1 - p];
  p23 = N[Sin[23 Degree]^2, 12];
  p225 = N[Sin[(45/2) Degree]^2, 12];
  hPol4 = N[(0 + h2[p23] + 1 + 0)/4, 12];
  hLhv4 = N[(0 + h2[1/4] + 1 + 0)/4, 12];
  hQmChsh = N[h2[p225], 12];
  hLhvChsh = N[h2[1/4], 12];
  <|
    "PyS23_bpr" -> N[8 * pyS23 / nTest, 6],
    "OmS23_bpr" -> N[8 * omS23 / nTest, 6],
    "OmShufS23_bpr" -> N[8 * omShufS23 / nTest, 6],
    "OmS73_bpr" -> N[8 * omS73 / nTest, 6],
    "SavingsBytes_S23" -> (pyS23 - omS23),
    "SavingsPct_Both_S23" -> N[100 * (20270 - 15414) / 20270, 5],
    "OmS23_GapToShannon_Both" -> N[8 * 15414 / nTest - (hSpatial + hPol4), 6],
    "HuffmanOpt_3pt_bits" -> N[1 * 0.7328425575973462 + 2 * 0.13342547257777854 + 3 * (1 - 0.7328425575973462 - 0.13342547257777854), 8],
    "ActiveCHSH_Quantum_Joint_bpr" -> N[hSpatial + hQmChsh, 8],
    "ActiveCHSH_ClassicalLHV_Joint_bpr" -> N[hSpatial + hLhvChsh, 8],
    "ActiveCHSH_QuantumAdvantage_bpr" -> N[hLhvChsh - hQmChsh, 8],
    "Classical4Setting_PolFloor_bytes80k" -> N[hLhv4 * nTest / 8, 7],
    "Quantum4Setting_PolFloor_bytes80k" -> N[hPol4 * nTest / 8, 7]
  |>
]
```

### Verbatim Result
```text
<|"PyS23_bpr" -> {6.2115, 2.5721, 5.6664, 2.027},
  "OmS23_bpr" -> {5.924, 2.1404, 5.3252, 1.5414},
  "OmShufS23_bpr" -> {5.924, 15.3952, 8.8826, 18.3538},
  "OmS73_bpr" -> {5.9246, 2.1398, 5.3302, 1.5454},
  "SavingsBytes_S23" -> {2875, 4317, 3412, 4856},
  "SavingsPct_Both_S23" -> 23.957,
  "OmS23_GapToShannon_Both" -> 0.0335561,
  "HuffmanOpt_3pt_bits" -> 1.4008894,
  "ActiveCHSH_Quantum_Joint_bpr" -> 1.7045990,
  "ActiveCHSH_ClassicalLHV_Joint_bpr" -> 1.9150010,
  "ActiveCHSH_QuantumAdvantage_bpr" -> 0.21040209,
  "Classical4Setting_PolFloor_bytes80k" -> 4528.195,
  "Quantum4Setting_PolFloor_bytes80k" -> 4041.210|>
```

---

## Check 5 (`math-check`): Exact Measured Pure-`OM-2` 3-Byte-Header Wire Rates & 20-Core `1.28B` Collider Metrics

### Query (`WolframLanguageEvaluator`)
```wolfram
Module[{nTest = 80000, pyS23 = {62115, 25721, 56664, 20270}, omS23 = {59241, 21405, 53253, 15415}, omShufS23 = {59241, 154419, 88591, 183767}, omS73 = {59247, 21399, 53303, 15455}, pairs20 = 1280000000, wins20 = 1070449750, e030 = 4160420, e031 = 750200},
  <|
    "OmS23_exact_bpr" -> N[8 * omS23 / nTest, 6],
    "OmShufS23_exact_bpr" -> N[8 * omShufS23 / nTest, 6],
    "OmS73_exact_bpr" -> N[8 * omS73 / nTest, 6],
    "SavingsBytes_S23" -> (pyS23 - omS23),
    "SavingsPct_Both_S23" -> N[100 * (20270 - 15415) / 20270, 5],
    "PolBytes_OM2_S23_implied" -> (59241 - 53253),
    "PolCost_OM2_S23_bpr" -> N[1 - 8 * (59241 - 53253) / nTest, 6],
    "Collider20_winRate" -> N[wins20 / pairs20, 6],
    "Collider20_CHSH_S" -> N[4 * (2 * wins20 / pairs20 - 1), 6],
    "Collider20_edgeRatio" -> N[e030 / e031, 6],
    "Collider20_MpairsPerSec" -> N[pairs20 / (2.230 * 10^6), 6]
  |>
]
```

### Verbatim Result
```text
<|"OmS23_exact_bpr" -> {5.9241, 2.1405, 5.3253, 1.5415},
  "OmShufS23_exact_bpr" -> {5.9241, 15.4419, 8.8591, 18.3767},
  "OmS73_exact_bpr" -> {5.9247, 2.1399, 5.3303, 1.5455},
  "SavingsBytes_S23" -> {2874, 4316, 3411, 4855},
  "SavingsPct_Both_S23" -> 23.952,
  "PolBytes_OM2_S23_implied" -> 5988,
  "PolCost_OM2_S23_bpr" -> 0.4012,
  "Collider20_winRate" -> 0.836289,
  "Collider20_CHSH_S" -> 2.69031,
  "Collider20_edgeRatio" -> 5.54575,
  "Collider20_MpairsPerSec" -> 573.991|>
```
