# Wolfram Ground-Truth Math-Check Receipt — Full-Vault Eigen-Swarm & L2 Residency (`2026-11-29`)

All mathematical constants, cache-coloring probabilities, compression ratios, and hardware PMU refill reductions reported in `paper/oz_eigen_swarm_vault.tex` and `receipts/OMEGA_ZERO_VAULT_SWARM_RECEIPT.md` were independently computed via Wolfram MCP (`WolframLanguageEvaluator` + `WolframAlpha`).

## Check 1: Smoke Verification (`WolframLanguageEvaluator` & `WolframAlpha`)

- **Query 1 (`WolframLanguageEvaluator`):** `Integrate[x^2, {x, 0, 1}]`
  - **Output:** `1/3`
- **Query 2 (`WolframAlpha`):** `2^11 bytes in kibibytes`
  - **Output:** `2 KiB (kibibytes)`

## Check 2: `OLLMSP02` W4 Archive, Cortex-X925 `2 MiB` L2 Geometry & Exact Uncolored `4 KiB` Conflict Probability

- **Query (`WolframLanguageEvaluator`):**
  ```wolfram
  Association[
    "strandBytes" -> 80 + 128*8 + (4096/32)*20,
    "swarmBytes" -> 256*(80 + 128*8 + (4096/32)*20),
    "swarmKiB" -> 256*3664 / 1024,
    "swarmMiB" -> N[256*3664 / 1024^2, 6],
    "pages4KiB" -> QuotientRemainder[937984, 4096],
    "lines64B" -> QuotientRemainder[937984, 64],
    "x925L2Bytes" -> 8 * 4096 * 64,
    "x925WayBytes" -> 4096 * 64,
    "x925PageColors" -> (4096 * 64) / 4096,
    "contiguousSetLoad" -> QuotientRemainder[14656, 4096],
    "gb10L2Pct" -> N[100 * 937984 / (24 * 1024^2), 5],
    "x925L2Pct" -> N[100 * 937984 / (2 * 1024^2), 5],
    "sketch256B_28k_Bytes" -> 28000 * 256,
    "distTable_28k_256_u32_Bytes" -> 28000 * 256 * 4,
    "naivePairwise_28k_u16_Bytes" -> 28000^2 * 2
  ]
  ```
- **Verbatim Output:**
  ```text
  <|"strandBytes" -> 3664, "swarmBytes" -> 937984, "swarmKiB" -> 916, "swarmMiB" -> 0.89453125, "pages4KiB" -> {229, 0}, "lines64B" -> {14656, 0}, "x925L2Bytes" -> 2097152, "x925WayBytes" -> 262144, "x925PageColors" -> 64, "contiguousSetLoad" -> {3, 2368}, "gb10L2Pct" -> 3.7272, "x925L2Pct" -> 44.727, "sketch256B_28k_Bytes" -> 7168000, "distTable_28k_256_u32_Bytes" -> 28672000, "naivePairwise_28k_u16_Bytes" -> 1568000000|>
  ```

- **Query (`WolframLanguageEvaluator`, Exact Multinomial DP for `229` Uncolored `4 KiB` Pages in `64` Colors Overflowing `8` Ways):**
  ```wolfram
  dp = Association[{0 -> 1}];
  Do[
    next = Association[];
    KeyValueMap[
      Function[{used, ways},
        Do[
          If[used + c <= 229,
            next[used + c] = Lookup[next, used + c, 0] + ways * Binomial[229 - used, c]
          ],
          {c, 0, 8}
        ]
      ],
      dp
    ];
    dp = next,
    {64}
  ];
  probNoOverflow = dp[229] / 64^229;
  probOverflow = 1 - probNoOverflow;
  Association[
    "exactProbConflictOverflow" -> N[probOverflow, 8],
    "expectedOverflowColors" -> N[64 * Sum[Binomial[229, k] * (1/64)^k * (63/64)^(229 - k), {k, 9, 229}], 6]
  ]
  ```
- **Verbatim Output:**
  ```text
  <|"exactProbConflictOverflow" -> 0.51395849, "expectedOverflowColors" -> 0.679698|>
  ```

## Check 3: Measured Full-Vault Sieve, `FasterPAM`, Equal-Budget MoE vs. Swarm & `armv8_pmuv3_1` Hardware Counters

- **Query (`WolframLanguageEvaluator`):**
  ```wolfram
  Association[
    "sieveCollapseRatio" -> N[158071 / 32768, 5],
    "alias15BytesExact" -> Ceiling[125303 * 15 / 8],
    "shardLeakPct" -> N[100 * 14841 / 15242, 5],
    "fpamReductionVsK1Pct" -> N[100 * (8424172 - 3910196) / 8424172, 5],
    "fpamReductionVsInitPct" -> N[100 * (5678764 - 3910196) / 5678764, 5],
    "hammingWorseVsFpamRatio" -> N[9385760 / 3910196, 5],
    "bpt_k1" -> N[175308 / 64385, 5],
    "bpt_k16" -> N[163324 / 64385, 5],
    "bpt_k64" -> N[156532 / 64385, 5],
    "bpt_swarm256_1b" -> N[152034 / 64385, 5],
    "bpt_jmoe_seq" -> N[200561 / 64385, 5],
    "bpt_jmoe_tok" -> N[268078 / 64385, 5],
    "bpt_swarm256_0b" -> N[286297 / 64385, 5],
    "bpt_neg_ham" -> N[169261 / 64385, 5],
    "bpt_neg_unbal" -> N[166872 / 64385, 5],
    "swarmVsK1Pct" -> N[100 * (175308 - 152034) / 175308, 5],
    "swarmVsHamPct" -> N[100 * (169261 - 152034) / 169261, 5],
    "swarmVsJmoeSeqPct" -> N[100 * (200561 - 152034) / 200561, 5],
    "fit24bPct" -> N[100 * 2084 / 2800, 5],
    "equalBudgetCheck" -> 256 * 3600 + 16384 == 937984,
    "l2RefillDropPct" -> N[100 * (119233 - 67345) / 119233, 5],
    "l3RefillDropPct" -> N[100 * (19899 - 8130) / 19899, 5],
    "dramMissDropPct" -> N[100 * (19919 - 8152) / 19919, 5],
    "tlbRefillDropPct" -> N[100 * (7414 - 5481) / 7414, 5],
    "wbDropPct" -> N[100 * (83479 - 46059) / 83479, 5],
    "l3MoeVsL2Speedup" -> N[2493 / 596, 5],
    "l3MoeVsL2TrafficRatio" -> N[17042489 / 3172032, 5],
    "l5EvictVsL2RefillRatio" -> N[24378568 / 67345, 5],
    "l5EvictVsL2DramRatio" -> N[152547 / 8152, 5]
  ]
  ```
- **Verbatim Output:**
  ```text
  <|"sieveCollapseRatio" -> 4.8239, "alias15BytesExact" -> 234944, "shardLeakPct" -> 97.369, "fpamReductionVsK1Pct" -> 53.584, "fpamReductionVsInitPct" -> 31.144, "hammingWorseVsFpamRatio" -> 2.4003, "bpt_k1" -> 2.7228, "bpt_k16" -> 2.5367, "bpt_k64" -> 2.4312, "bpt_swarm256_1b" -> 2.3613, "bpt_jmoe_seq" -> 3.1150, "bpt_jmoe_tok" -> 4.1637, "bpt_swarm256_0b" -> 4.4466, "bpt_neg_ham" -> 2.6289, "bpt_neg_unbal" -> 2.5918, "swarmVsK1Pct" -> 13.276, "swarmVsHamPct" -> 10.178, "swarmVsJmoeSeqPct" -> 24.196, "fit24bPct" -> 74.429, "equalBudgetCheck" -> True, "l2RefillDropPct" -> 43.518, "l3RefillDropPct" -> 59.144, "dramMissDropPct" -> 59.074, "tlbRefillDropPct" -> 26.072, "wbDropPct" -> 44.826, "l3MoeVsL2Speedup" -> 4.1829, "l3MoeVsL2TrafficRatio" -> 5.3727, "l5EvictVsL2RefillRatio" -> 362.00, "l5EvictVsL2DramRatio" -> 18.713|>
  ```
