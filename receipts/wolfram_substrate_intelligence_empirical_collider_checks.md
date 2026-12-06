# Wolfram MCP Statistical Receipts (`omega-substrate-bench`, 7-Arm Hierarchical Suite)

Verified via `wolfram` MCP (`WolframLanguageEvaluator`), 2026-12-01.

## 1. H1 Admission Ladder (`N_valid = 3000`, `N_adv = 3000`, `p = 0.5`)

- Exact one-sided 95% upper bound on `0/3000` false accepts (`1 - 0.05^(1/3000)`): **`0.000998079`** (`< 0.10%`).

| Arm | FP Rate (95% Clopper-Pearson CI) | Coverage `a` | Posterior `P(invalid \| accept)` |
| --- | --- | --- | --- |
| `Arm2_Exec_Untyped` | `1.000000` (`[0.998771, 1.000000]`) | `1.000000` | `0.500000` |
| `Arm3a_TypedDSL_Standard` | `0.857333` (`[0.844304, 0.869662]`) | `1.000000` | `0.461594` |
| `Arm3b_TypedDSL_Hardened` | `0.286000` (`[0.269878, 0.302540]`) | `1.000000` | `0.222395` |
| `Arm4a_Omega_Static` | `0.286000` (`[0.269878, 0.302540]`) | `1.000000` | `0.222395` |
| `Arm4b_Omega_FullRoot` | `0.000000` (`[0.000000, 0.001229]`) | `1.000000` | `0.000000` |
| `Ctrl_Vacuous_Refusal` | `0.000000` (`[0.000000, 0.001229]`) | `0.000000` | Undefined (`0/0`) |

## 2. H2 7-Arm Lossless Turing Accounting (`400` worlds, `3,200` held-out obs, `Null = 102,464 bits`)

| Arm | Hit Rate (95% CP CI) | Total Real Bits (`\|M\| + \|D\|`) | `T_real` (bits) | `T_ideal` (bits) | `T_real / obs` |
| --- | --- | ---: | ---: | ---: | ---: |
| `CTRL_Null_Uniform` | `0.000000` (`[0.000000, 0.001152]`) | `102,464` | `0` | `0.0` | `0.0000` |
| `CTRL_Retrieval` | `0.005000` (`[0.002861, 0.008107]`) | `107,208` | **`-4,744`** | `-1,689.3` | `-1.4825` |
| `CTRL_Symbolic_BFS` | `0.059688` (`[0.051729, 0.068463]`) | `99,552` | `+2,912` | `+5,068.1` | `+0.9100` |
| `Arm3a_TypedDSL_FlatMITM` | `0.155938` (`[0.143530, 0.168977]`) | `94,568` | `+7,896` | `+9,097.6` | `+2.4675` |
| `Arm3b_TypedDSL_Hier` | `0.304688` (`[0.288768, 0.320964]`) | `79,336` | `+23,128` | `+23,489.8` | `+7.2275` |
| `Arm5a_Omega_FlatMITM` | `0.213125` (`[0.199047, 0.227729]`) | `88,712` | `+13,752` | `+14,560.3` | `+4.2975` |
| `Arm5b_Omega_Hierarchical` | `0.384375` (`[0.367477, 0.401485]`) | `71,176` | **`+31,288`** | **`+31,412.6`** | **`+9.7775`** |

### Full-Incremental Turing Break-Even (`Arm5b_Omega_Hierarchical`, gross saving = `36,160 bits` = `11.30 bits/obs`)

- State-only (`609 B = 4,872 bits`): `n* = 432` observations (`T_real(3200) = +31,288 bits`).
- **Spark Linux ELF full-incremental** (`609 B state + 388 B omc binary = 7,976 bits`): **`n* = 706` observations** (**`T_real(3200) = +28,184 bits`**).
- **MacBook Mach-O full-incremental** (`609 B state + 51,136 B Mach-O binary = 413,960 bits`): **`n* = 36,634` observations** (**`T_real(3200) = -377,800 bits`**).
- Hierarchical-over-Flat `T_real` gain: `31,288 / 13,752 = 2.275×` (`+17,536 bits`) at identical `NODE_BUDGET = 4096` and identical `609 B` model state.
- `S3_RENAMED` hierarchical hit ratio (`Arm5b` / `Arm3b`): `371 / 120 = 3.092×`.

## 3. Holm-Bonferroni Adjusted Exact Two-Sided Fisher Tests (10 Primary Endpoints)

| Endpoint | Raw Fisher `p` | Holm-Bonferroni `p_adj` | Verdict |
| --- | ---: | ---: | --- |
| `H2_A5b_vs_A5a_S1_Hits` (`114/800` vs `0/800`) | `4.11e-21` | `4.11e-20` | Significant (`p < 1e-19`) |
| `H2_Corrupt_50_vs_0` (`50/50` vs `0/50`) | `7.65e-21` | `6.88e-20` | Significant (`p < 1e-19`) |
| `H2_A5b_vs_A3b_S3_Hits` (`371/800` vs `120/800`) | `1.59e-20` | `1.27e-19` | Significant (`p < 2e-19`) |
| `H1_A4b_vs_A4a_FP` (`0/3000` vs `858/3000`) | `2.48e-20` | `1.74e-19` | Significant (`p < 2e-19`) |
| `H2_A5b_vs_A5a_TotHits` (`1230/3200` vs `682/3200`) | `4.89e-20` | `2.93e-19` | Significant (`p < 3e-19`) |
| `H2_A5b_vs_A3b_TotHits` (`1230/3200` vs `975/3200`) | `2.28e-11` | `1.14e-10` | Significant (`p < 2e-10`) |
| `H2_A5b_vs_A3b_S3_Worlds` (`51/100` vs `16/100`) | `2.22e-7` | `8.86e-7` | Significant (`p < 1e-6`) |
| `H2_A5b_vs_A5a_S1_Worlds` (`15/100` vs `0/100`) | `3.46e-5` | `1.04e-4` | Significant (`p < 2e-4`) |
| `H2_A5b_vs_A3b_S2_Worlds` (`20/100` vs `18/100`) | `0.8572` | `0.8572` | **Not significant (honest tie)** |
| `H2_A5b_vs_A3b_S1_Worlds` (`15/100` vs `17/100`) | `0.8473` | `1.0000` | **Not significant (`Arm3b` +2w edge)** |
