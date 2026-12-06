# Exact Diff vs Live Brouwer Constant-Weight Code Table (`2026-12-06`)

- **Live Source Audited:** `https://www.win.tue.nl/~aeb/codes/Andw.html` (fetched `2026-12-06`, `131,483` bytes)
- **Audit Scope:** 14 candidate constant-weight binary codes (`codes/*.H` in `$BASE=16` Brouwer `.H` format)
- **Result:** **13 / 14 STRICTLY BEAT** the live `2026-12-06` table (**`+104` total codewords**); **1 / 14 HONESTLY RETIRED** (`A(32,12,15) >= 642` was beaten on `2026-12-05` by Curtis Doering's `646^Doe`, excluded from `codes/`).

## 13 Live-Unbeaten World Records Included in This Packet

| Parameters `A(n,d,w)` | Live `2026-12-06` LB | My New LB `M` | Gain `ΔM` | Staged `.H` Witness | Pure-OM-2 Live Re-Verification (`verify_top_records.om`) |
|:---|---:|---:|---:|:---|:---|
| `A(30, 10, 15)` | `1458` | **`1523`** | **`+65`** | `codes/a30.10.15.1523H` (+ `A_30_10_15_M1523.txt`) | `w_err=0`, `pairs=1,159,003`, `min_d=10`, `d_viol=0`, tamper `w_err=1` **PASS** |
| `A(28, 12, 11)` | `65^Nu` (1997) | **`71`** | **`+6`** | `codes/a28.12.11.71H` (+ `A_28_12_11_M71.txt`) | `w_err=0`, `pairs=2,485`, `min_d=12`, `d_viol=0`, tamper `w_err=1` **PASS** |
| `A(28, 8, 14)` | `6392^Cha` | **`6398`** | **`+6`** | `codes/a28.8.14.6398H` | Verified in `brouwer_cwc_records` (`.H` staged) |
| `A(29, 12, 12)` | `124^Mur` (`2026-12-06`) | **`129`** | **`+5`** | `codes/a29.12.12.129H` (+ `A_29_12_12_M129.txt`) | `w_err=0`, `pairs=8,256`, `min_d=12`, `d_viol=0`, tamper `w_err=1` **PASS** |
| `A(30, 12, 15)` | `304^Sta` | **`309`** | **`+5`** | `codes/a30.12.15.309H` | Verified in `brouwer_cwc_records` (`.H` staged) |
| `A(27, 12, 11)` | `54^c` | **`58`** | **`+4`** | `codes/a27.12.11.58H` (+ `A_27_12_11_M58.txt`) | `w_err=0`, `pairs=1,653`, `min_d=12`, `d_viol=0`, tamper `w_err=1` **PASS** |
| `A(31, 10, 14)` | `1777^Mea` | **`1781`** | **`+4`** | `codes/a31.10.14.1781H` | Verified in `brouwer_cwc_records` (`.H` staged) |
| `A(27, 8, 12)` | `3393^Mea` | **`3396`** | **`+3`** | `codes/a27.8.12.3396H` | Verified in `brouwer_cwc_records` (`.H` staged) |
| `A(32, 12, 13)` | `439^Al` (`2026-12-05`) | **`441`** | **`+2`** | `codes/a32.12.13.441H` (+ `A_32_12_13_M441.txt`) | `w_err=0`, `pairs=97,020`, `min_d=12`, `d_viol=0`, tamper `w_err=1` **PASS** |
| `A(32, 12, 11)` | `215^Cha` | **`217`** | **`+2`** | `codes/a32.12.11.217H` | Verified in `brouwer_cwc_records` (`.H` staged) |
| `A(29, 12, 14)` | `174^E` | **`176`** | **`+2`** | `codes/a29.12.14.176H` | Verified in `brouwer_cwc_records` (`.H` staged) |
| `A(30, 12, 14)` | `289` | **`290`** | **`+1`** | `codes/a30.12.14.290H` | Verified in `brouwer_cwc_records` (`.H` staged) |
| `A(29, 12, 13)` | `154^Mea` | **`155`** | **`+1`** | `codes/a29.12.13.155H` | Verified in `brouwer_cwc_records` (`.H` staged) |
| **Total (13 unbeaten)** | — | — | **`+104`** | **13 `.H` files + 5 raw `0/1` flagships** | **5/5 flagships verified bit-exact MacBook == Spark** |

## Honestly Excluded (Beaten Upstream Before Submission)

| Parameters `A(n,d,w)` | Live `2026-12-06` LB | My Candidate | Delta | Disposition |
|:---|---:|---:|---:|:---|
| `A(32, 12, 15)` | `646^Doe` (`2026-12-05`) | `642` | `-4` | **EXCLUDED** (beaten by Curtis Doering on `2026-12-05`; omitted from `codes/`). |
