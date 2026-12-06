# Wolfram `math-check` Receipt — Omega Principia Paper #12 (`bell_compression_collider`)

All numeric, statistical, information-theoretic, and Park–Miller / Fisher–Yates replay constants for Paper #12 (*Bell Correlation Compression, C-Bootstrap ELF Forensics, Marginal-Shuffle Expansion, and the PR-Box Complexity Firewall*) were independently verified via Wolfram MCP (`WolframLanguageEvaluator`).

## 1. Exact Angle Law, Prefix-Code Rate, Shannon Bound & CHSH Statistics (`WolframLanguageEvaluator`, `math-check`)

```mathematica
Out[1]= <|
  "qBellExact" -> (2 + Sqrt[2])/4,
  "qBellNum" -> 0.85355339,
  "parkMillerBellThreshold" -> 1832991947,
  "expectedPrefixBitsPerPair" -> 1 + 3*p - p^2,
  "breakEvenErrorRateExact" -> (3 - Sqrt[5])/2,
  "breakEvenErrorRateNum" -> 0.38196601,
  "vSwitchExact" -> 91,
  "vSwitchFloat" -> 90.156115,
  "expectedAngleBytesTheory" -> 7001.8453,
  "shannonBoundBytes" -> 6559.1882,
  "prBoxAngleBytesExact" -> 6146,
  "copyMode1BytesExact" -> 6145,
  "literalBytesExact" -> 8193,
  "bellWinPcts" -> {84.6764, 85.7419, 84.7447, 85.7708},
  "sBellNum" -> 2.81868,
  "sIndNum" -> -0.0181191,
  "sCopyExact" -> 2
|>
```

## 2. Exact Mode-2 Replay, Seed-`822781` Within-Cell Bob Shuffle & $S=4$ PR-Box (`WolframLanguageEvaluator`, `math-check`)

```mathematica
Out[1]= <|
  "origBellBytes" -> 7003,
  "shufBellBytes" -> 8738,
  "shufWins" -> {4104, 4108, 3985, 3972},
  "counts" -> {8314, 8283, 8089, 8082},
  "sShufNum" -> -0.0526248,
  "prBoxBytes" -> 6146,
  "prBoxCopyBytes" -> 7530
|>
```

## 3. Summary Table of Verified Compression & Complexity Tiers (`32,768` Trials)

| Tier / Regime | CHSH $S$ | Error Rate $p$ | Expected Angle Bytes | Empirical Angle Bytes | Copy Bytes | Literal Bytes |
|---|---:|---:|---:|---:|---:|---:|
| Independent (`mode 0`, `V=1`) | `-0.0181` | `0.5000` | `8,194` (`<91` raw) | **`8,194`** | `8,708` | `8,193` |
| Shuffled Bell (`seed 822781`, `V=255`) | `-0.0526` | `0.5000` | `8,706` (`9/4` bits/pair) | **`8,738`** | `8,713` | `8,193` |
| Classical LHV / Copy (`mode 1`, `V=255`) | `+2.0000` | `>= 0.2500` | `>= 7,554` (`27/16` bits/pair) | **`7,531`** | `6,145` | `8,193` |
| Quantum Tsirelson Bell (`mode 2`, `V=255`) | `+2.8187` | `0.1464` | `7,001.85` (Shannon `6,559.19`) | **`7,003`** | `7,920` | `8,193` |
| Super-Quantum PR-Box (`mode 3`, `V=255`) | `+4.0000` | `0.0000` | `6,146` (`1.5` bits/trial) | **`6,146`** | `7,530` | `8,193` |
