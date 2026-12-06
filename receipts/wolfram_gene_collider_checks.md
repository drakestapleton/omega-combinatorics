# Wolfram Ground-Truth Receipt (`math-check`) — Sub-Microsecond 24-Byte Executable Gene Collider (`OZ07`, `2026-11-29`)

All ratios, bit rates, wire averages, L2 occupancy bounds, 10-core scaling, PMU reductions, and Kraft sums below were computed via `WolframLanguageEvaluator` (zero hand arithmetic, zero warnings).

## Verbatim Query

```wolfram
N[{
  "tok_reduction_pct" -> (1 - 41120/64385)*100,
  "avg_wire_bytes_per_prog" -> 52204/2800,
  "fit24b_128b_pct" -> (2505/2800)*100,
  "fit24b_128b_gain_pp" -> ((2505 - 2084)/2800)*100,
  "fit_gene16_pct" -> (2093/2800)*100,
  "fit_gene24_pct" -> (2576/2800)*100,
  "overflow_pct" -> (224/2800)*100,
  "framed_bpt_orig" -> 218752/64385,
  "net_entropy_bits" -> 218752 - 2800*32,
  "net_bpt_orig" -> (218752 - 2800*32)/64385,
  "net_bits_reduction_vs_p6_pct" -> (1 - (218752 - 2800*32)/152034)*100,
  "sp2_32sym_bytes" -> 256*(64 + (225*32*4)/8),
  "constellation_10x_bytes" -> 10*937984,
  "constellation_l2_total_bytes" -> 10*2097152,
  "constellation_l2_occ_pct" -> (10*937984)/(10*2097152)*100,
  "constellation_scaling" -> 28.942879/2.931095772,
  "dram_miss_per_gene_huge" -> 174529/560000,
  "dram_miss_increase_neg4m_pct" -> ((258965 - 174529)/174529)*100,
  "dram_miss_reduction_huge_vs_neg4m_pct" -> (1 - 174529/258965)*100,
  "l2d_traffic_increase_neg4m_pct" -> ((23708887 - 20203671)/20203671)*100,
  "pi5_wire_ms" -> 1880407/1000000,
  "pi5_wire_mbps" -> (52204*8)/(1880407/1000000000)/1000000,
  "pi5_synth_us_per_gene" -> (318249087/2800)/1000,
  "kraft_sum_gene16_gene24" -> 2^127 * 2^(-128) + 2^191 * 2^(-192)
}, 6]
```

## Verbatim Output

```text
Out[1]= {"tok_reduction_pct" -> 36.1342, "avg_wire_bytes_per_prog" -> 18.6443,
  "fit24b_128b_pct" -> 89.4643, "fit24b_128b_gain_pp" -> 15.0357,
  "fit_gene16_pct" -> 74.7500, "fit_gene24_pct" -> 92.0000,
  "overflow_pct" -> 8.00000, "framed_bpt_orig" -> 3.39756,
  "net_entropy_bits" -> 129152., "net_bpt_orig" -> 2.00593,
  "net_bits_reduction_vs_p6_pct" -> 15.0506, "sp2_32sym_bytes" -> 937984.,
  "constellation_10x_bytes" -> 9.37984*^6, "constellation_l2_total_bytes" -> 2.097152*^7,
  "constellation_l2_occ_pct" -> 44.7266, "constellation_scaling" -> 9.87442,
  "dram_miss_per_gene_huge" -> 0.311659, "dram_miss_increase_neg4m_pct" -> 48.3794,
  "dram_miss_reduction_huge_vs_neg4m_pct" -> 32.6052, "l2d_traffic_increase_neg4m_pct" -> 17.3494,
  "pi5_wire_ms" -> 1.88041, "pi5_wire_mbps" -> 222.097,
  "pi5_synth_us_per_gene" -> 113.660, "kraft_sum_gene16_gene24" -> 1.00000}
```

## Summary Table

| Metric | Exact Expression | Wolfram Value |
|---|---|---:|
| Unseen held-out token reduction | `(1 - 41120/64385) * 100` | `36.13%` |
| Average wire bytes / executable program | `52204 / 2800` | `18.64 B` |
| Matched `<= 128-bit` rANS fit (`2505/2800`) | `(2505 / 2800) * 100` | `89.46%` (`+15.04 pp` vs Paper 6) |
| Self-verifying `OMGENE16` (`16 B` = 2 regs) | `(2093 / 2800) * 100` | `74.75%` |
| Self-verifying `OMGENE24` (`<= 24 B` = 3 regs) | `(2576 / 2800) * 100` | `92.00%` |
| Net entropy stream bits (excl. 32-bit rANS flush) | `218752 - 2800*32` | `129,152` bits (`2.006` b/orig-tok, `-15.05%` vs Paper 6) |
| Equal-budget 32-sym 225-ctx W4 archive | `256 * (64 + (225*32*4)/8)` | `937,984 B` (`44.73%` of `2 MiB` L2) |
| 10-Core X925 constellation parallel scaling | `28.942879 / 2.931095772` | `9.87×` |
| DRAM miss reduction (`HugeTLB` vs `4 MiB` MoE) | `(1 - 174529 / 258965) * 100` | `-32.61%` (`+48.38%` thrash on 4 MiB) |
| Pi 5 raw TCP wire receive throughput (`52,204 B`) | `(52204*8) / 0.001880407` | `222.10 Mbps` (`1.88 ms` for 2,800 progs) |
| Prefix-disambiguated `OMGENE16/24` Kraft sum | `2^127 * 2^-128 + 2^191 * 2^-192` | `1.00000` |
