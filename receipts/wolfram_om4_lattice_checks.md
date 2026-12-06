# Wolfram Ground-Truth Receipt (`math-check`) — `OM4` Exact 4-Bit Signed Integer Sub-Lattice (`OZ08`, `2026-11-29`)

All 20 exact integer bounds, `FP32` `2^24` accumulator horizons, limb reductions, and L2 occupancy figures were verified via `WolframLanguageEvaluator` (zero hand arithmetic, zero warnings).

## Verbatim Query

```wolfram
{
  "pow_8_22" -> 8^22,
  "pow_2_64" -> 2^64,
  "b8_max_unsigned_22" -> 4*(8^22 - 1)/7,
  "b8_coverage_ratio" -> N[(4*(8^22 - 1)/7)/(2^64 - 1), 6],
  "limb_reduction_pct" -> N[(1 - 22/32)*100, 6],
  "partial_prod_22" -> 22^2,
  "partial_prod_32" -> 32^2,
  "partial_prod_reduction_pct" -> N[(1 - 22^2/32^2)*100, 6],
  "fp32_max" -> 2^24,
  "t910_full_dense" -> 910*128*144,
  "t911_full_dense_overflow" -> 911*128*144,
  "t1820_full_sparse" -> 1820*64*144,
  "t1_full_shift10" -> 1*64*144*2^10,
  "t8192_b8_dense" -> 8192*128*16,
  "t16384_b8_sparse" -> 16384*64*16,
  "t64_b8_shift8" -> 64*64*16*2^8,
  "tile_bytes_22x_2to4" -> 22*(2*32 + 2*16 + 8),
  "l2_256vecs_bytes" -> 256*2288,
  "l2_256vecs_occ_pct" -> N[(256*2288)/2097152*100, 6],
  "f32_tile_checks_total" -> 256*22*22
}
```

## Verbatim Output

```text
Out[1]= {"pow_8_22" -> 73786976294838206464, "pow_2_64" -> 18446744073709551616,
  "b8_max_unsigned_22" -> 42163986454193260836, "b8_coverage_ratio" -> 2.28571,
  "limb_reduction_pct" -> 31.2500, "partial_prod_22" -> 484, "partial_prod_32" -> 1024,
  "partial_prod_reduction_pct" -> 52.7344, "fp32_max" -> 16777216,
  "t910_full_dense" -> 16773120, "t911_full_dense_overflow" -> 16791552,
  "t1820_full_sparse" -> 16773120, "t1_full_shift10" -> 9437184,
  "t8192_b8_dense" -> 16777216, "t16384_b8_sparse" -> 16777216,
  "t64_b8_shift8" -> 16777216, "tile_bytes_22x_2to4" -> 2288,
  "l2_256vecs_bytes" -> 585728, "l2_256vecs_occ_pct" -> 27.9297,
  "f32_tile_checks_total" -> 123904}
```
