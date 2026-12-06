# Wolfram Symbolic & Numeric Verification — `omega-trace` v1.0 (`2026-11-29`)

Executed via `WolframLanguageEvaluator` MCP kernel on `2026-11-29`:

```mathematica
Out[1]= <|
  "local16_bijective" -> True,
  "local16_derangement" -> True,
  "bell_delta_bytes" -> 1735,
  "bell_blowup_pct" -> 24.775,
  "vis91_err_threshold" -> 0.37383,
  "ramp_global_mismatches" -> 512,
  "ramp_local16_mismatches" -> 0,
  "drop_positional_mismatches" -> 511,
  "hall_4_over_3_violated" -> True
|>
```

## Checked Identities
1. **Local $k = 16$ Derangement Bijection:** $\pi(i) = (5i + 3) \bmod 16$ satisfies $\pi^{-1}(\pi(i)) = i$ ($\pi^{-1}(y) = 13(y+13) \bmod 16$) and $\pi(i) \neq i$ for all $i \in \{0,\dots,15\}$.
2. **Bell / Coupled Reference Blowup:** $8,738 - 7,003 = 1,735\text{ B}$ ($+24.775\% \approx +24.8\%$), and raw-fallback floor $V = 91$ satisfies $(1 - 91/(255\sqrt{2}))/2 = 0.37383 < 3/8 = 0.375$.
3. **Trap #1 (Smooth Load Ramp):** Global reversal over a 512-request two-regime load ramp produces `512` false mismatches, whereas `k = 16` local window shuffle produces **`0` mismatches**.
4. **Trap #2 (Dropped Event Alignment):** Dropping `1` event shifts `511 / 511` alternating positional pairs into mismatches; `req_id`-keyed join with explicit `DROP = 3` preserves `100%` alignment.
5. **Hall Capacity Witness:** `4` jobs competing over `3`-bit mask `0x7` (`popcount = 3`) satisfies `4 > 3`.
