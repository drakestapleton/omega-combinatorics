# Wolfram Language Verification Receipts — *Omega Principia* Flagship Treatise (`2026-11-29`)

All computations below were evaluated verbatim via `WolframLanguageEvaluator` (`Wolfram` MCP) with zero hand-arithmetic shortcuts.

---

## Check 1: Non-Archimedean Ultrametric 2-Adic Multi-Cycle Defect Law ($m = 2 \dots 8$) & Helical Berry Extinction/Revival Ratios

### Input
```wolfram
ToString[Module[{
  cHC = <|2 -> 1, 3 -> -1, 4 -> 2, 5 -> -6, 6 -> -456, 7 -> -15240, 8 -> 487920|>,
  base, defect, v2Base, v2Def, v2Tot, rz127, rz63
},
  base = AssociationMap[((-1)^# * (# - 2)!) &, Range[2, 8]];
  defect = Merge[{cHC, base}, (#[[1]] - #[[2]]) &];
  v2Base = Map[IntegerExponent[#, 2] &, base];
  v2Def = Map[If[# == 0, Infinity, IntegerExponent[#, 2]] &, defect];
  v2Tot = Map[IntegerExponent[#, 2] &, cHC];
  rz127 = Simplify[SolveValues[{1 / Sqrt[1 + (2 * Pi * 16 * rz)^2] == 127/128, rz > 0}, rz][[1]]];
  rz63  = Simplify[SolveValues[{1 / Sqrt[1 + (2 * Pi * 16 * rz)^2] == 63/64, rz > 0}, rz][[1]]];
  <|
    "base_single_cycle" -> base,
    "defect_Delta_m" -> defect,
    "defect_factors" -> Map[If[# == 0, 0, FactorInteger[#]] &, defect],
    "v2_base" -> v2Base,
    "v2_defect" -> v2Def,
    "v2_total" -> v2Tot,
    "ultrametric_strict_678" -> And[v2Def[6] > v2Base[6], v2Def[7] > v2Base[7], v2Def[8] > v2Base[8]],
    "delta_over_fact" -> Table[m -> defect[m] / (m - 2)!, {m, 6, 8}],
    "rz_extinction_127_128_exact" -> rz127,
    "rz_extinction_127_128_num" -> N[rz127, 12],
    "theta_extinction_deg" -> N[ArcCos[127/128] / Degree, 10],
    "rz_revival_63_64_exact" -> rz63,
    "rz_revival_63_64_num" -> N[rz63, 12],
    "theta_revival_deg" -> N[ArcCos[63/64] / Degree, 10],
    "V_co_16_16_at_127_128" -> Abs[Cos[2 * Pi * (16 - 16) * (1 - 127/128)]],
    "V_counter_16_m16_at_127_128" -> Abs[Cos[2 * Pi * (16 - (-16)) * (1 - 127/128)]],
    "V_counter_16_m16_at_63_64" -> Abs[Cos[2 * Pi * (16 - (-16)) * (1 - 63/64)]],
    "twist_diff_21_16" -> 21^2 - 16^2
  |>
], InputForm]
```

### Verbatim Output
```text
<|"base_single_cycle" -> <|2 -> 1, 3 -> -1, 4 -> 2, 5 -> -6, 6 -> 24, 7 -> -120, 8 -> 720|>,
  "defect_Delta_m" -> <|2 -> 0, 3 -> 0, 4 -> 0, 5 -> 0, 6 -> -480, 7 -> -15120, 8 -> 487200|>,
  "defect_factors" -> <|2 -> 0, 3 -> 0, 4 -> 0, 5 -> 0,
    6 -> {{-1, 1}, {2, 5}, {3, 1}, {5, 1}},
    7 -> {{-1, 1}, {2, 4}, {3, 3}, {5, 1}, {7, 1}},
    8 -> {{2, 5}, {3, 1}, {5, 2}, {7, 1}, {29, 1}}|>,
  "v2_base" -> <|2 -> 0, 3 -> 0, 4 -> 1, 5 -> 1, 6 -> 3, 7 -> 3, 8 -> 4|>,
  "v2_defect" -> <|2 -> Infinity, 3 -> Infinity, 4 -> Infinity, 5 -> Infinity, 6 -> 5, 7 -> 4, 8 -> 5|>,
  "v2_total" -> <|2 -> 0, 3 -> 0, 4 -> 1, 5 -> 1, 6 -> 3, 7 -> 3, 8 -> 4|>,
  "ultrametric_strict_678" -> True,
  "delta_over_fact" -> {6 -> -20, 7 -> -126, 8 -> 2030/3},
  "rz_extinction_127_128_exact" -> Sqrt[255]/(4064*Pi),
  "rz_extinction_127_128_num" -> 0.00125073849949099232386452599464849291`12.,
  "theta_extinction_deg" -> 7.1666433969439458293`10.,
  "rz_revival_63_64_exact" -> Sqrt[127]/(2016*Pi),
  "rz_revival_63_64_num" -> 0.00177935031689580836272307958841194501`12.,
  "theta_revival_deg" -> 10.141793365679864832`10.,
  "V_co_16_16_at_127_128" -> 1,
  "V_counter_16_m16_at_127_128" -> 0,
  "V_counter_16_m16_at_63_64" -> 1,
  "twist_diff_21_16" -> 185|>
```

---

## Check 2: Exhaustive $K_4$ (`1,024`) & $K_5$ (`262,144`) Digon-Contraction Renormalization & Nilpotent Zeon Algebra (`z_v^2 = 0`)

### Verbatim Output ($K_4$, `1,024` mutual-digon digraphs)
```text
<|"K4_digon01_total" -> 1024,
  "K4_SC_contraction_defects" -> 0,
  "K4_HC_contracted_true_but_G_false" -> 78,
  "K4_HC_G_true_but_contracted_false" -> 31,
  "K4_first_witness_mask" -> 779,
  "K4_witness_adj" -> {{0, 1, 1, 0}, {1, 0, 0, 0}, {0, 0, 0, 1}, {1, 0, 0, 0}},
  "K4_witness_contracted_adj" -> {{0, 1, 0}, {0, 0, 1}, {1, 0, 0}},
  "K4_witness_closed_4walks_trA4" -> 2|>
```

### Verbatim Output ($K_5$, `262,144` mutual-digon digraphs + Nilpotent Zeon Top-Blade Algebra)
```text
<|"K5_digon_262144_scDef_hcFP_hcFN_tot" -> {0, 13932, 11973, 25905},
  "zeon_blade_witness779" -> 0,
  "walk_trA4_witness779" -> 2,
  "zeon_blade_cyc4" -> 1,
  "zeon_blade_K4_full_is_3fact" -> 6|>
```

---

## Check 3: Paraxial `(16, 21) -> 185` Scale Sensitivity & Quantized Helical Berry Null/Revival Ladders

### Verbatim Output
```text
<|"paraxial_185_at_R_over_Z_1e_3" -> 0.00730350725680612537793752333990835183`12.,
  "codata_alpha" -> 0.00729735256433142503024579526469168323`12.,
  "R_multiplier_for_exact_alpha" -> 0.99957855935166616310818041403846554187`10.,
  "R_percent_change_from_1_over_2000_or_similar" -> -0.0421440648333836892`6.,
  "exact_cos_theta_nulls_16_m16" -> {127/128, 125/128, 123/128, 121/128},
  "exact_cos_theta_revivals_16_m16" -> {1, 63/64, 31/32, 61/64}|>
```
