# Wolfram Verification Receipts — `omega_million_uring_collider`

Date: `2026-12-01`
Tool: `WolframLanguageEvaluator` (`wolfram` MCP)
Scope: First-principles symbolic and numeric verification for `omega_million_uring_collider` (`omega-million` Rung 5 + `proofs/OmegaMillionUringLaw.lean`), covering reap-gated software CQE ring headroom, 64-bit `ur_pack_cli` bitfield capacity, `gzpack` Trap-3 output-capacity bounds (`6400 B` fast pool and `52200 B` large pool + broken-model `6401 B` overflow), per-connection memory footprint (`20 B/slot`, `53.7–73.5 B/user` across 1M–1.8M live users), latency speedup ratios (`R5` vs `R4c`/`R3`), and `OMFD01` vs JSON wire byte reductions.

### Lean 4.36.0 Verification Summary (`proofs/OmegaMillionUringLaw.lean`)
- **Compiler & Kernel Verification:** `ssh spark '~/.elan/bin/lean ~/work/omega-million/docs/proofs/OmegaMillionUringLaw.lean'` (`Lean 4.36.0`, `aarch64-unknown-linux-gnu`), exit `0`, `0` errors, `0` warnings (`28/28` theorems verified).
- `sorry_count: 0`
- `native_decide_count: 0`
- `#print axioms: [propext, Classical.choice, Quot.sound]` (`ring_index_in_bounds` and `neg_ctrl_stale_gen_aliasing` depend on `[]`; all remaining theorems depend strictly on subsets of `[propext, Classical.choice, Quot.sound]`; zero non-standard or trust axioms).
- `broken_model_controls` / `negative_controls` (`5/5` refuted in Lean 4.36.0): `neg_ctrl_unmasked_reap_overflow`, `neg_ctrl_stale_gen_aliasing`, `neg_ctrl_premature_write_reply`, `neg_ctrl_fast_tx_overflow`, `neg_ctrl_large_tx_overflow`.

---

## 1. Symbolic & Numeric Verification Query

```wolfram
Association[
  "cq_reap_max" -> 49151 + 4096,
  "cq_ring_cap" -> 2^16,
  "cq_reap_safe" -> (49151 + 4096 <= 2^16),
  "cq_reap_headroom" -> 2^16 - (49151 + 4096),
  "pack_cli_bits" -> 4 + 12 + 28 + 20,
  "pack_cli_max_val" -> 15*2^60 + 4095*2^48 + (2^28 - 1)*2^20 + (2^20 - 1),
  "pack_cli_lt_2_64" -> (15*2^60 + 4095*2^48 + (2^28 - 1)*2^20 + (2^20 - 1) == 2^64 - 1),
  "fast_gz_need_6400" -> 6400 + Quotient[6400, 4] + 32 + 160,
  "fast_tx_sz" -> 8192,
  "fast_gz_safe" -> (6400 + Quotient[6400, 4] + 32 + 160 <= 8192),
  "fast_gz_6401_overflow" -> (6401 + Quotient[6401, 4] + 32 + 160 > 8192),
  "large_gz_need_52200" -> 52200 + Quotient[52200, 4] + 32 + 160,
  "large_tx_sz" -> 65536,
  "large_gz_safe" -> (52200 + Quotient[52200, 4] + 32 + 160 <= 65536),
  "conn_bytes_per_slot" -> 4 + 1 + 1 + 2 + 4 + 4 + 4,
  "max_conns_bss_bytes" -> 2^20 * 20,
  "bytes_per_user_2c_1m_5m" -> N[(53.93 * 1024^2) / 1000000, 5],
  "bytes_per_user_2c_1300k_5m" -> N[(66.63 * 1024^2) / 1300000, 5],
  "bytes_per_user_4c_1800k_5m" -> N[(126.14 * 1024^2) / 1800000, 5],
  "r5_vs_r4c_600k_p99_ratio" -> N[46.69 / 8.78, 5],
  "r5_vs_r3_1m_p99_ratio" -> N[306.19 / 7.71, 5],
  "omfd01_vs_json_rps_ratio" -> N[48358 / 43970, 5],
  "omfd01_raw_byte_reduction_pct" -> N[100 * (1 - 3956 / 5303), 5],
  "omfd01_gz_byte_reduction_pct" -> N[100 * (1 - 2180 / 2359), 5],
  "omfd01_avg_wire_reduction_pct" -> N[100 * (1 - 366 / 427), 5]
]
```

## 2. Verbatim Wolfram Result

```
Out[1]= <|"cq_reap_max" -> 53247, "cq_ring_cap" -> 65536, "cq_reap_safe" -> True, "cq_reap_headroom" -> 12289, "pack_cli_bits" -> 64, "pack_cli_max_val" -> 18446744073709551615, "pack_cli_lt_2_64" -> True, "fast_gz_need_6400" -> 8192, "fast_tx_sz" -> 8192, "fast_gz_safe" -> True, "fast_gz_6401_overflow" -> True, "large_gz_need_52200" -> 65442, "large_tx_sz" -> 65536, "large_gz_safe" -> True, "conn_bytes_per_slot" -> 20, "max_conns_bss_bytes" -> 20971520, "bytes_per_user_2c_1m_5m" -> 56.54970368, "bytes_per_user_2c_1300k_5m" -> 53.743552984615384, "bytes_per_user_4c_1800k_5m" -> 73.4818759111111, "r5_vs_r4c_600k_p99_ratio" -> 5.317767653758542, "r5_vs_r3_1m_p99_ratio" -> 39.71335927367056, "omfd01_vs_json_rps_ratio" -> 1.0997953149874914714`5., "omfd01_raw_byte_reduction_pct" -> 25.4007165755232887045`5., "omfd01_gz_byte_reduction_pct" -> 7.5879610004239084358`5., "omfd01_avg_wire_reduction_pct" -> 14.2857142857142857143`5.|>
```
