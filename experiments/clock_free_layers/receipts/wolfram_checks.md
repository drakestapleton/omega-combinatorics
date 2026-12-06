# Wolfram Language `math-check` Verification Receipts (Layers 1–10)

All numeric derivations, combinatorics, statistical tolerances, discrete lattice ball volumes, precision/recall F1 scores, and Layer 10 MDL bit budgets were computed and independently verified through Wolfram MCP (`WolframLanguageEvaluator` + `WolframAlpha`).

## Session Math-Capability Verification
- `WolframLanguageEvaluator: Integrate[x^2, {x, 0, 1}] -> 1/3`
- `WolframAlpha: sqrt(27)/2 -> (3 sqrt(3))/2`

## Layer 1 — Reversible Family Closure, Cycle Decomposition & Inverse Divergence
- **Family cardinality & exact closure under inversion:**
  - `2 * 4 * (3 * 16 * 16)^2 -> 4718592`
  - `f_A = {0, 10, 15, 0, 5, 9, 2, 0}`, `f_B_inv = {0, 6, 15, 0, 11, 9, 2, 1}`
  - Verbatim output: `<|"invOK1" -> True, "invOK2" -> True, "diffCount512" -> 512, "cycleLengthTally" -> {{48, 8}, {16, 8}}, "sameCycleSets" -> True, "heldoutDiffsOutOf120" -> 118, "familySize" -> 4718592|>`

## Layer 2 — Linear Extensions & Pair Counts
- `Binomial[6, 2] -> 15`, `Binomial[8, 2] -> 28`, `Binomial[10, 2] -> 45`
- Exact 6-event FIFO linear extensions (`A0<A1<A2, B0<B1<B2, A1<B1`): `{Length[perms], Count[B0 < A0], Count[A0 < B0]} -> {10, 3, 7}`

## Layer 3 — Dual-Core Relative Rate & Workload-Shift Breakdown
- Training (`n = 16`): `<|"n" -> 16, "sumA" -> 457705, "sumB" -> 300652, "r_BA_sum_ratio" -> 0.656868507008, "r_BA_ols_origin" -> 0.656486175720, "ratio_mean" -> 0.659012976466, "ratio_sd" -> 0.008239797824, "ratio_cv_pct" -> 1.25032, "mean_B_exact" -> 18790.75, "mean_B_round" -> 18791|>`
- Held-out improvement over fixed baseline: `42.221 / 0.622 -> 67.8794` (`67.9x`)
- Workload-shift ratio drop (3A -> 3B): `0.654022 / 0.208441 -> 3.13768` (`3.14x`)

## Layer 4 — 3-Process Transitive Scale, Predeclared 3-Sigma Tolerance & Contention Cancellation
- Clean & contended calibration: `<|"r_BA" -> 0.623506988564, "r_CB" -> 0.860250667885, "r_CA_chain" -> 0.536372303343, "sigma_BA" -> 0.009592868277, "sigma_CB" -> 0.007274334393, "rel_tol_BA_pct" -> 2.87786, "rel_tol_CB_pct" -> 2.18230, "rel_tol_CA_pct" -> 3.61172, "r_BA_cont" -> 0.449221734922, "r_CB_cont" -> 1.192527937986, "r_CA_cont_chain" -> 0.535709469245, "chain_cancel_diff_pct" -> 0.123577|>`

## Layer 5 — Clock Synchronization Bounds & Symmetric-Delay Error
- Quantization + drift widening (`dq=4` => `±3`, `eps_r=0.01`): `<|"s5b_0" -> <|"naive" -> {-732, -636, 96}, "widened" -> {-772, -611, 161}|>, "s5b_1" -> <|"naive" -> {1836, 1908, 72}, "widened" -> {1824, 1959, 135}|>|>`
- Mean 5A symmetric-delay error (min-RTT): `(57.0 + 54.5 + 53.5 + 61.0)/4 -> 56.5` ticks

## Layer 6 — Map Recovery Precision, Recall, F1 & Metric Equivalence
- `M_6B_min` (`18` edges) vs `M_6B_alt` (`42` edges = `18 + 24` tie chords): `<|"n_min_edges" -> 18, "n_tie_chords_le4" -> 24, "n_alt_edges" -> 42, "all_91_pairs_metric_equivalent" -> True|>`
- F1 checks: `M_6A2_min = 0.97436`, `M_6B_min = 0.94737`, `M_6B_alt = 0.64516`

## Layer 7 — Analytical Discrete L1 Lattice Ball Volumes & Doubling Ratios (`r=4 -> r=8`)
- `Z1`: `(2*8+1)/(2*4+1) -> 1.88889` (`slope_4_8 = 0.9175`, `mean_456 = 0.9313`)
- `Z2`: `(2*64+16+1)/(2*16+8+1) -> 3.53659` (`mean_456 = 1.8534`)
- `Z3`: `((4*512+6*64+8*8+3)/3)/((4*64+6*16+8*4+3)/3) -> 6.45736` (`mean_456 = 2.7490`)
- `Tree3`: `(3*2^8-2)/(3*2^4-2) -> 16.6522` (`slope_4_8 = 4.0576`, diverging monotonically)

## Layer 10 — Two-Part MDL Bit Accounting, Random Control & Runtime Speedup
- Raw payload bits: `16 * 64 * 14 * 9 -> 129024` bits (`16,128` B)
- `mdl_generative_fA` total: `288 + 3808 + 16 -> 4112` bits
- Compression ratio vs payload: `129024 / 4112 -> 31.3774` (`31.38x`)
- Compression ratio vs `raw_trace` (with identical side info `132,832` bits): `132832 / 4112 -> 32.3035` (`32.30x`)
- Standalone 1-run ratio (`527` bits vs `8,064` bits): `8064 / 527 -> 15.3017` (`15.30x`)
- Random-input control bit error rate: `100 * 64271 / 129024 -> 49.8132%`
- Rollout runtime vs `gzip -dc` (tracked separately from compression ratio): `1953066 / 479890 -> 4.0698x`
