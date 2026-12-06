# Phase 4 External Submission Execution Log (`2026-12-06`)

**Author:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)  
**Date (UTC):** `2026-12-06`

---

## 1. Live External GitHub Pull Request — `chrispbsmolen/ca-tools`

- **Live PR URL:** `https://github.com/chrispbsmolen/ca-tools/pull/199` (**HTTP `200`**, `state: OPEN`, `mergeStateStatus: CLEAN`)
- **Fork & Branch:** `drakestapleton/ca-tools` (`stapleton-omega-2026-12`, commit `40ba293`, `16` files added strictly under `submissions/stapleton-omega-2026-12/`, `0` tracked files modified)
- **Live Pre-Flight Pruning Catch:** Between Phase 1 (`11:30` CST) and Phase 4 (`13:42` CST), upstream PR `#191` merged `CA_2897_3_15_12.txt` (explicitly citing my `doi:10.5281/zenodo.24771241`). I honestly pruned `CA_2898_3_15_12.txt` before opening PR `#199`, submitting **14 strictly live-unbeaten covering arrays** (`-148` rows saved vs live `table/ca_table.csv`).
- **Official Upstream Verification (`tools/check_submission.py` + `ca_verify` on Linux aarch64):**
  - All 14 arrays pass exact `ca_verify` (`0.00–0.01 s` each), all 14 strictly `exceeds_table`, zero withdrawn starting arrays (`table/withdrawn_files.csv` checked), zero missing `builds_on` citations, and zero `starting-array` credit flags after naming every starting-array author (`Matt Van Horn`, `Bai XunDi`, `Alexander LaVerdi`, `Justus Jeserigk`, `Sherwood, Martirosyan and Colbourn`, `T. N. Sitjar (tns-research)`).
  - First-time contributor PRs wait for maintainer workflow approval on GitHub Actions; PR description includes `Name:`, `Email:`, `Affiliation:`, `ORCID:`, and transparent `## Agent Attribution & Provenance`.

| # | Submitted Array | Live `table/ca_table.csv` | Delta | Starting Array & Author Credited | Pure-OM-2 Exhaustive Check (`verify_ca15_gemm.om`) |
|---:|:---|---:|---:|:---|:---|
| 1 | `CA(109; 2, 91, 7)` | `110` | `-1` | `CA_110_2_91_7.txt` (Matt Van Horn) | `4,095` subsets, `200,655` tuples, `missing=0`, tamper `1,102` PASS |
| 2 | `CA(225; 2, 172, 10)` | `234` | `-9` | `CA_234_2_172_10.txt` (Matt Van Horn) | `14,706` subsets, `1,470,600` tuples, `missing=0`, tamper `252` PASS |
| 3 | `CA(239; 3, 86, 4)` | `245` | `-6` | `CA_232_3_84_4.txt` (Bai XunDi) | `102,340` subsets, `6,549,760` tuples, `missing=0`, tamper `34` PASS |
| 4 | `CA(321; 3, 33, 5)` | `323` | `-2` | `CA_323_3_33_5.txt` (Alexander LaVerdi) | `5,456` subsets, `682,000` tuples, `missing=0`, tamper `62` PASS |
| 5 | `CA(811; 3, 11, 8)` | `812` | `-1` | `CA_812_3_11_8.txt` (Bai XunDi) | `165` subsets, `84,480` tuples, `missing=0`, tamper `78` PASS |
| 6 | `CA(1672; 3, 13, 10)` | `1727` | **`-55`** | `CA_1727_3_13_10.txt` (Justus Jeserigk) | `286` subsets, `286,000` tuples, `missing=0`, tamper `133` PASS |
| 7 | `CA(1859; 3, 13, 11)` | `1870` | `-11` | `CA_1870_3_13_11.txt` (Justus Jeserigk) | `286` subsets, `380,666` tuples, `missing=0`, tamper `55` PASS |
| 8 | `CA(2545; 3, 25, 10)` | `2557` | `-12` | `CA_2557_3_25_10.txt` (Sherwood–Martirosyan–Colbourn) | `2,300` subsets, `2,300,000` tuples, `missing=0`, tamper `170` PASS |
| 9 | `CA(2550; 3, 26, 10)` | `2558` | `-8` | `CA_2558_3_26_10.txt` (Sherwood–Martirosyan–Colbourn) | `2,600` subsets, `2,600,000` tuples, `missing=0`, tamper `227` PASS |
| 10 | `CA(2555; 3, 27, 10)` | `2564` | `-9` | `CA_2564_3_27_10.txt` (Sherwood–Martirosyan–Colbourn) | `2,925` subsets, `2,925,000` tuples, `missing=0`, tamper `172` PASS |
| 11 | `CA(2568; 3, 28, 10)` | `2579` | `-11` | `CA_2579_3_28_10.txt` (Sherwood–Martirosyan–Colbourn) | `3,276` subsets, `3,276,000` tuples, `missing=0`, tamper `234` PASS |
| 12 | `CA(3370; 3, 12, 14)` | `3372` | `-2` | `CA_3372_3_12_14.txt` (Alexander LaVerdi) | `220` subsets, `603,680` tuples, `missing=0`, tamper `217` PASS |
| 13 | `CA(5236; 3, 19, 14)` | `5255` | **`-19`** | `CA_5255_3_19_14.txt` (T. N. Sitjar) | `969` subsets, `2,658,936` tuples, `missing=0`, tamper `79` PASS |
| 14 | `CA(6374; 3, 19, 16)` | `6376` | `-2` | `CA_6376_3_19_16.txt` (Bai XunDi) | `969` subsets, `3,969,024` tuples, `missing=0`, tamper `111` PASS |
| **Total** | **14 arrays** | — | **`-148` rows** | `0` credit flags (`CA_2898` honestly retired post-PR #191) | **`140,593` subsets, `27,986,801` tuples, `missing=0`, `14/14` tampers** |

---

## 2. Pure Seeded OM-2 Exhaustive Verifier & `256 x 64 x 512` GEMM Parity

- **Source:** [`verify_ca15_gemm.om`](verify_ca15_gemm.om) — SHA-256 `53a8dca1b1f7052050a58ce427a90baef595a0132d562c1b2e8620e56441b2b8`
- **Static Audit:** `omega-inspector scan --strict` -> **`CLEAN`** (`functions=33`, `edges=51`, `max_regs=11`, `reg_warn=0`, `reg_over=0`, `param_over6=0`, `eager_bounds=0`, `unbounded_while=0`, `err*=0`)
- **Cross-Platform Bit-Exact Parity (`MacBook a64macos == Spark Grace aarch64`):**
  - Output: [`verify_ca15_gemm_results.txt`](verify_ca15_gemm_results.txt) — SHA-256 `3b869e2a6f6b359d82d88c2a690f4e59b9d0ad5a814c79a9ee8bac425e6264e7` on BOTH hosts.
- **Exact `256 x 64 x 512` Binary `{0, 1}` Covering-Array Coverage-Count GEMM (`C = A * B`, BF16 & NVFP4 exact):**
  - Combines Block 1 `CA(109; 2, 91, 7)` (`21` cols in `A[0..146, 0..108]`, `6` cols + sum col `42` in `B[0..108, 0..42]`) and Block 2 `CA(225; 2, 172, 10)` (`10` cols in `A[156..255, 256..480]`, `2` cols + sum col `63` in `B[256..480, 43..63]`).
  - Reference metrics: `A_nnz=4539`, `B_nnz=1438`, `C_min=0`, `C_max=24`, `C_sum=22773`, `ca109_off_miss=0` (`5,880` pairs), `ca225_off_miss=0` (`1,800` pairs), `rowsum_err=0`, `C[0,0]=16`, `C[0,42]=16`, `C[156,63]=23`, **`mix64_C=0xec38deadcdf0b7b4`**, `tamper_B0_42_diffs=21`.

---

## 3. Ready-to-Email Maintainer Bundles (`ready_to_email/`)

All 4 email-only maintainer kits are packaged as clean `.tar.gz` archives with [`ready_to_email/SEND_CHECKLIST.md`](ready_to_email/SEND_CHECKLIST.md) (zero emails sent automatically):

| Archive (`experiments/impact_pack_2026/ready_to_email/`) | Size | SHA-256 | Maintainer Target |
|:---|---:|:---|:---|
| `brouwer_cwc_13_unbeaten.tar.gz` | `82 KB` | `f6d45ec791f4d4f793eca318ab2613eec476f5a9f5e0e937e5929729a3275215` | Andries E. Brouwer (`aeb@cwi.nl`) — 13/14 live-unbeaten CWCs (`+104`) |
| `lille_fmm_71_unbeaten.tar.gz` | `752 KB` | `c837f87219bc371e3dec3d00d5424ce9eddcea0e85b5033ecefb9f0fbfcd0d7c` | Alexandre Sedoglavic (`alexandre.sedoglavic@univ-lille.fr`) — 71/71 FMM (`-3,337`) |
| `codetables_qecc_162_unbeaten.tar.gz` | `15 KB` | `38d04d4818dc70ae498590ee5d41bb321677a8554663a033d35758c96e74965a` | Markus Grassl (`markus.grassl@ug.edu.pl`) — 8 roots / 162 QECCs (`+1` dist) |
| `labs_n235_w5_unbeaten.tar.gz` | `2.2 KB` | `4e77fba241c5348bd9d8f1826ae3e4f5e9f4b868a6ee813f351bfea180cb82e4` | Brest, Bošković, Dimitrov — `N=235` (`E=3005, F=9.1889`) + 7 W5 (`-1,260`) |
