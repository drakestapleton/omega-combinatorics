# Exact Diff vs Live `chrispbsmolen/ca-tools` `ca_table.csv` (`2026-12-06`)

- **Live Source Audited:** `https://raw.githubusercontent.com/chrispbsmolen/ca-tools/main/table/ca_table.csv` (fetched `2026-12-06`, `4,744,379` bytes)
- **Audit Scope:** All 31 arrays originally staged on `2026-12-03` in `experiments/upstream_submissions/ca_tools/submissions/stapleton-omega-2026-12/claims.csv`
- **CRITICAL AUDIT CATCH:**
  - **15 / 31 STILL STRICTLY BEAT** live `ca_table.csv` (**`-162` total rows saved**) — retained in this freshly pruned `claims.csv` + 15 `CA_*.txt` files.
  - **16 / 31 ARE NOW STALE (3 TIED, 13 BEATEN)** by Dec 4–6 upstream commits — **STRICTLY PRUNED AND EXCLUDED** from this packet!

## 15 Live-Unbeaten Covering Arrays Retained in `claims.csv`

| Covering Array `CA(N; t, k, v)` | Live `2026-12-06` `N` | My New `N` | Savings `ΔN` | Staged Witness |
|:---|---:|---:|---:|:---|
| **`CA(1672; 3, 13, 10)`** | `1727` | **`1672`** | **`-55`** | `CA_1672_3_13_10.txt` (re-verified in `verify_top_records.om`: `286,000/286,000`, `missing=0`, tamper `missing=133` **PASS**) |
| **`CA(5236; 3, 19, 14)`** | `5255` | **`5236`** | **`-19`** | `CA_5236_3_19_14.txt` |
| **`CA(2898; 3, 15, 12)`** | `2912` | **`2898`** | **`-14`** | `CA_2898_3_15_12.txt` |
| `CA(2545; 3, 25, 10)` | `2557` | **`2545`** | **`-12`** | `CA_2545_3_25_10.txt` |
| `CA(1859; 3, 13, 11)` | `1870` | **`1859`** | **`-11`** | `CA_1859_3_13_11.txt` |
| `CA(2568; 3, 28, 10)` | `2579` | **`2568`** | **`-11`** | `CA_2568_3_28_10.txt` |
| `CA(225; 2, 172, 10)` | `234` | **`225`** | **`-9`** | `CA_225_2_172_10.txt` |
| `CA(2555; 3, 27, 10)` | `2564` | **`2555`** | **`-9`** | `CA_2555_3_27_10.txt` |
| `CA(2550; 3, 26, 10)` | `2558` | **`2550`** | **`-8`** | `CA_2550_3_26_10.txt` |
| `CA(239; 3, 86, 4)` | `245` | **`239`** | **`-6`** | `CA_239_3_86_4.txt` |
| `CA(321; 3, 33, 5)` | `323` | **`321`** | **`-2`** | `CA_321_3_33_5.txt` |
| `CA(3370; 3, 12, 14)` | `3372` | **`3370`** | **`-2`** | `CA_3370_3_12_14.txt` |
| `CA(6374; 3, 19, 16)` | `6376` | **`6374`** | **`-2`** | `CA_6374_3_19_16.txt` |
| `CA(109; 2, 91, 7)` | `110` | **`109`** | **`-1`** | `CA_109_2_91_7.txt` |
| `CA(811; 3, 11, 8)` | `812` | **`811`** | **`-1`** | `CA_811_3_11_8.txt` |
| **Total (15 unbeaten)** | — | — | **`-162`** | **15 arrays + pruned `claims.csv`** |

## 16 Stale Dec-3 Candidates Honestly Pruned (Excluded From PR)

| Candidate `CA(N; t, k, v)` | Live `2026-12-06` `N` | Delta vs Live | Disposition |
|:---|---:|---:|:---|
| `CA(216; 3, 11, 5)` | `216` | `0` | **PRUNED (TIE)** |
| `CA(904; 3, 17, 8)` | `904` | `0` | **PRUNED (TIE)** |
| `CA(1868; 3, 14, 10)` | `1868` | `0` | **PRUNED (TIE)** |
| `CA(249; 6, 18, 2)` | `248` | `+1` | **PRUNED (BEATEN)** |
| `CA(327; 4, 24, 3)` | `326` | `+1` | **PRUNED (BEATEN)** |
| `CA(333; 4, 25, 3)` | `331` | `+2` | **PRUNED (BEATEN)** |
| `CA(601; 3, 19, 6)` | `597` | `+4` | **PRUNED (BEATEN)** |
| `CA(944; 3, 18, 8)` | `936` | `+8` | **PRUNED (BEATEN)** |
| `CA(604; 3, 11, 7)` | `594` | `+10` | **PRUNED (BEATEN)** |
| `CA(2441; 6, 14, 3)` | `2431` | `+10` | **PRUNED (BEATEN)** |
| `CA(902; 5, 16, 3)` | `864` | `+38` | **PRUNED (BEATEN)** |
| `CA(962; 5, 17, 3)` | `918` | `+44` | **PRUNED (BEATEN)** |
| `CA(770; 5, 14, 3)` | `723` | `+47` | **PRUNED (BEATEN)** |
| `CA(1021; 5, 18, 3)` | `924` | `+97` | **PRUNED (BEATEN)** |
| `CA(3769; 6, 18, 3)` | `3650` | `+119` | **PRUNED (BEATEN)** |
| `CA(3433; 6, 17, 3)` | `3288` | `+145` | **PRUNED (BEATEN)** |
