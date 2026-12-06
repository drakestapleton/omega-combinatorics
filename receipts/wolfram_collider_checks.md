# Wolfram MCP Ground-Truth Receipts for the OMSC01 Silicon Collider (`2026-11-29`)

All symbolic and finite-lattice reference values below were computed via the hosted `wolfram` MCP `WolframLanguageEvaluator` tool (`agenttools.wolfram.com/mcp`, [wolfram.com](https://www.wolfram.com)) prior to running the pure-OM-2 Silicon Collider (`math-check`).

## 1. `math-check`: Burnside Orbit Counts & Shannon Thresholds (`m = 3, 4, 5`)

- **Query (`WolframLanguageEvaluator`):**
  ```wolfram
  shannonMinGates[n_] := SelectFirst[Range[1, 5000], (16*(n + #)^2)^# / (#!) >= 2^(2^n) &];
  tableThresholds = Table[{n, 2^n, shannonMinGates[n]}, {n, 3, 8}];
  (* Burnside orbit count of S_m vertex relabelling on {0,1}^(m(m-1)) directed graphs *)
  ```
- **Verbatim Output:**
  ```wolfram
  Out[1]= <|
    "shannon_thresholds_n3_to_8" -> {{3, 8, 1}, {4, 16, 2}, {5, 32, 4}, {6, 64, 7}, {7, 128, 13}, {8, 256, 24}},
    "m3_edges_6_orbits" -> 16,
    "m3_sym_log2_density" -> -48,
    "m4_edges_12_orbits" -> 218,
    "m4_sym_log2_density" -> -3878,
    "m5_edges_20_orbits" -> 9608,
    "m5_sym_log2_density" -> -1038968
  |>
  ```

## 2. `math-check`: VNP Parity vs. NP Boolean OR Multilinear ANF & Ghost Monomials (`m = 2, 3, 4, 5`)

- **Query (`WolframLanguageEvaluator`):**
  ```wolfram
  intMobius[vals_, n_] := Module[{a = vals, step, half},
    Do[half = 2^(bit - 1); step = 2^bit;
       a = Flatten[Map[(Join[#[[1]], #[[2]] - #[[1]]]) &, Partition[#, half] & /@ Partition[a, step]]],
       {bit, 1, n}]; a];
  (* Evaluated over {0,1}^(m(m-1)) for Directed Hamiltonian Cycle existence HC_m^{OR} *)
  ```
- **Verbatim Outputs:**
  ```wolfram
  Out[1]= <|
    "m3_par_monomials" -> 2, "m3_bool_monomials" -> 3,
    "m3_par_deg" -> 3, "m3_bool_deg" -> 6,
    "m3_L1_par" -> 25/4, "m3_L1_bool" -> 41/8,
    "m4_par_monomials" -> 6, "m4_bool_monomials" -> 53,
    "m4_par_deg" -> 4, "m4_bool_deg" -> 11
  |>

  (* Note: In Math-check 4, Pick[zCoeffs5, Unitize[zCoeffs5], 1] hit a Wolfram packed-array
     selector quirk (returning 7986 / 7725). Independent cross-check in Math-check 8 via both
     exact symbolic inclusion-exclusion DP over the 24 cycle masks AND Count[zCheck, Except[0]]
     resolved the exact m=5 counts to:
       m5_nz_Z = 15340, m5_nz_F2 = 14519, m5_ghost_monomials = 821,
       m5_top_coeff = -6, m5_deg19_coeffs = {4}, m5_max_deg_Z = 20, m5_max_deg_F2 = 18. *)
  Out[1]= <|
    "num_cycles_found" -> 24, "exact_dp_nz_Z" -> 15340, "exact_dp_nz_F2" -> 14519,
    "exact_dp_top_coeff" -> -6, "exact_dp_deg19_coeffs" -> {4}, "exact_dp_max_deg_F2" -> 18
  |>
  Out[1]= <|"zCheck_nz_Z" -> 15340, "zCheck_Pick_len" -> 7986|>

  Out[1]= <|
    "m2_top_coeff" -> 1, "m3_top_coeff" -> -1, "m3_nz_Z" -> 3, "m3_nz_F2" -> 3,
    "m4_top_coeff" -> 2, "m4_deg11_coeffs" -> {-1},
    "m5_top_coeff" -> -6, "m5_deg19_coeffs" -> {4},
    "formula_check_m2_to_5" -> {1, -1, 2, -6}
  |>

  Out[1]= <|
    "m3_deg5_coeffs" -> {0},
    "pred_top_m2_to_6" -> {1, -1, 2, -6, 24},
    "pred_subtop_m3_to_6" -> {0, -1, 4, -18},
    "n3_affine_size" -> 16,
    "cube_in_1AND" -> False
  |>
  ```

## 3. `math-check`: `u64` Rademacher Register Constants & Irreducibility of `HC_3^{XOR}` (`m = 3`)

- **Query (`WolframLanguageEvaluator`):**
  ```wolfram
  polysLin = DeleteCases[Tuples[{0, 1}, 6] . {x0, x1, x2, x3, x4, x5}, 0];
  divClean = AnyTrue[polysLin, Last[PolynomialReduce[x0*x1*x2 + x3*x4*x5, {#}, {x0, x1, x2, x3, x4, x5}, Modulus -> 2]] === 0 &];
  <|"hc3Xor_divisible_by_linear_mod2" -> divClean, "factor_mod2" -> Factor[x0*x1*x2 + x3*x4*x5, Modulus -> 2]|>
  ```
- **Verbatim Output:**
  ```wolfram
  Out[1]= <|"hc3Xor_u64_hex" -> "7f80808080808080", "hc3Or_u64_hex" -> "ff80808080808080"|>
  Out[1]= <|"hc3Xor_divisible_by_linear_mod2" -> False, "factor_mod2" -> x0*x1*x2 + x3*x4*x5|>
  ```

## 4. `math-check`: Analytic Vertex-6 Marginalization & Exact `m = 6` (`2^30 = 1,073,741,824` Graphs) Discovery Verification

The pure-OM-2 Silicon Collider falsified the naive extrapolation $(-1)^m (m-2)! = +24$ at $m = 6$, discovering $c_{K_6} = -456 = -19 \times 4!$, $c_{K_6 \setminus \{e\}} = +222$, and the five 2-edge removal Witt orbit coefficients `[-209, -84, -84, -84, -120]` ($\deg_{\mathbb{F}_2}(\mathrm{HC}_6^{\lor}) = 28$, surviving mod 2 exclusively on the 15 antiparallel digon-removal monomials). We independently verified all 7 values in Wolfram by analytically marginalizing out vertex 6's outgoing edges ($\sum_{m_6 \subseteq [5]} (-1)^{|m_6|} [m_6 \cap S \neq \emptyset] = -\mathbf{1}_{S = [5]}$), verified first on $m = 3, 4, 5$ and then evaluated over all $2^{25}$ subgraphs on $\{1..5\}$:

- **Verbatim Outputs (`WolframLanguageEvaluator`):**
  ```wolfram
  Out[1]= <|"trick_m3" -> -1, "trick_m4" -> 2, "trick_m5" -> -6|>
  Out[1]= <|"wolfram_independent_c_K6" -> -456|>
  Out[1]= <|"wolfram_m6_c30_c29_orbits1to5" -> {-456, 222, -209, -84, -84, -84, -120}, "m6_deg_F2" -> 28|>
  Out[1]= <|"m3_ham_digraphs" -> 15, "m4_ham_digraphs" -> 1194|>
  ```

