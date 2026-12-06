# Wolfram Language Verification Receipts — *Omega Principia* Paper #7 (`2026-11-29`)

All computations below were evaluated verbatim via `WolframLanguageEvaluator` (`Wolfram` MCP).

---

## Check 1: Helical Optical Balanced Ports & Linear Analyzer Continuations (`(+16, -16)` vs. `(+16, +16)` at $\cos\theta = 127/128$)

### Verbatim Output
```text
<|"unfiltered_port_plus_counter" -> 1/2,
  "unfiltered_port_minus_counter" -> 1/2,
  "unfiltered_sum_ports" -> 1,
  "analyzer_counter_general_psi" -> (2 + Cos[delta - 2*psi] + Cos[delta + 2*psi])/8,
  "analyzer_co_general_psi" -> (Cos[delta/2]^2*(Cos[psi] + Sin[psi])^2)/2,
  "analyzer_psi_0_counter_vs_co" -> {(1 + Cos[delta])/4, (1 + Cos[delta])/4},
  "analyzer_psi_PiOver2_counter_vs_co" -> {(1 - Cos[delta])/4, (1 + Cos[delta])/4},
  "analyzer_psi_mPiOver4_counter_vs_co" -> {1/4, 0},
  "analyzer_sum_0_plus_PiOver2_counter" -> 1/2|>
```

---

## Check 2: Directed Single-Cycle Cut-Holonomy Matrices $H_k[\pi, \sigma] = [\sigma \circ \pi \in C_{(k)}]$ ($k = 2 \dots 6$) & $S_3$ Alternating Nullspace

### Verbatim Output ($k = 2, 3, 4, 5$)
```text
<|"H2_dim_rkQ_rkF2" -> {2, 2, 2},
  "H3_dim_rkQ_rkF2" -> {6, 6, 4},
  "H4_dim_rkQ_rkF2" -> {24, 20, 8},
  "H5_dim_rkQ_rkF2" -> {120, 70, 16},
  "H3_matrix" -> {{0, 0, 0, 1, 1, 0},
                  {0, 0, 1, 0, 0, 1},
                  {0, 1, 0, 0, 0, 1},
                  {1, 0, 0, 1, 0, 0},
                  {1, 0, 0, 0, 1, 0},
                  {0, 1, 1, 0, 0, 0}}|>
```

### Verbatim Output ($k = 6$, $720 \times 720$, Murnaghan–Nakayama / Vandermonde Identity)
```text
<|"H6_dim_rkQ_rkF2" -> {720, 252, 32},
  "binomial_10_5_and_2pow5" -> {252, 32}|>
```

### Verbatim Output ($S_3$ Mod-2 Nullspace vs. Boolean OR Continuation Witness)
```text
<|"H3_rows_perms" -> {{1, 2, 3}, {1, 3, 2}, {2, 1, 3}, {2, 3, 1}, {3, 1, 2}, {3, 2, 1}},
  "mod2_vs_OR_pair_witness" -> {{1, 2, 3}, {2, 3, 1}, {2, 3, 1}, 1, 0},
  "H3_mod2_nullspace_subsets" -> {{{1, 2, 3}, {2, 3, 1}, {3, 1, 2}},
                                  {{1, 3, 2}, {2, 1, 3}, {3, 2, 1}},
                                  {{1, 2, 3}, {1, 3, 2}, {2, 1, 3}, {2, 3, 1}, {3, 1, 2}, {3, 2, 1}}}|>
```

---

## Check 3: Non-Abelian $Q_8 \subset SU(2)$ 3D Cube Gauge Lattice (`32,768` Gauge-Fixed States $= 8^{12} / 8^7$ of `68,719,476,736` Link States)

### Verbatim Output
```text
<|"Q8_32768_naive_plus1_minus1_other" -> {17408, 15360, 0},
  "Q8_32768_surface_ordered_plus1" -> 32768|>
```

---

## Check 4: Number-Theory, Collatz $\mathbb{Z}_2$, and 2D vs. 3D Trace-Free Strain Checks

### Verbatim Output
```text
<|"Chebyshev_first_flip_prime" -> 26861,
  "pi_4_1_vs_pi_4_3_at_flip" -> {1473, 1472},
  "Liouville_hyperbolic_sum_1000_eq_floorSqrt" -> {31, 31},
  "Collatz_cycle_m1" -> {-1, -1, -1, -1},
  "Collatz_cycle_m5" -> {-5, -7, -10, -5, -7},
  "Collatz_cycle_m17_start_end_len18" -> {-17, -91, 11},
  "Collatz_mod256_parity_bijection_count" -> 256,
  "div_u_3D_mode" -> 0,
  "trace_free_cubic_identity_1_1_m2" -> {0, -6, -6},
  "factor_906150257" -> {{10039, 1}, {90263, 1}},
  "liouville_906150257" -> 1|>
```
