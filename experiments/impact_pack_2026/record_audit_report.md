# Phase 1 Canonical External World-Record Audit Report (`2026-12-06`)

**Author:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)  
**Audit Date:** `2026-12-06` (live upstream tables downloaded and diffed directly on `2026-12-06`)  
**Pure-OM-2 Verifier:** [`verify_top_records.om`](verify_top_records.om) (SHA-256 `78783ff9486def643fd9eb8609c74a72eb1a2298d68d145d2574128152d0b524`)  
**Verified Output (MacBook == Spark bit-exact):** [`verify_top_records_results.txt`](verify_top_records_results.txt) (SHA-256 `cfbf1e32ef979cb1bbf7774710a996bc1e91d231aeec11f27beac4c5fccb1456`)  
**Static Gate:** `omega-inspector scan --strict` -> **`CLEAN`** (`functions=51`, `max_regs=14`, `reg_over=0`, `eager_bounds=0`, `unbounded_while=0`, `err11/16/9/25=0`)  
**Outreach Status:** **STAGED DRAFTS ONLY** — zero external emails sent and zero external GitHub PRs opened automatically.

---

## 1. Executive Live `2026-12-06` Scoreboard Audit (Radical Honesty)

Every standing external benchmark table was re-checked live on `2026-12-06` so that every staged packet contains **only** genuinely unbeaten world records and explicitly retires any claim tied or superseded upstream.

| Track / External Maintainer | Live Source Audited (`2026-12-06`) | Audited | Live-Unbeaten | Retired / Excluded | Total Gain vs Live | Staged Packet Directory |
|:---|:---|---:|---:|---:|:---|:---|
| **1. Brouwer CWC** (Andries E. Brouwer) | `win.tue.nl/~aeb/codes/Andw.html` (`131,483 B`) | `14` | **`13`** | `1` beaten (`A(32,12,15): 642 < 646^Doe`) | **`+104` codewords** (led by `A(30,10,15) +65`, `A(28,12,11) +6`) | [`packets/brouwer_cwc_13_unbeaten/`](packets/brouwer_cwc_13_unbeaten/) |
| **2. Lille FMM** (Alexandre Sedoglavic) | `fmm.univ-lille.fr/` (`5,426` formats) | `71` | **`71`** | `0` | **`-3,337` mults** (led by `<15,19,29> -148`, `<15,20,31> -90`, `<9,16,32> -80`) | [`packets/lille_fmm_71_unbeaten/`](packets/lille_fmm_71_unbeaten/) |
| **3. `codetables.de` QECC** (Markus Grassl) | `codetables.de/QECC/QECC.php?q=4&n=...` | `8` roots (`162` entries) | **`8` roots (`162` entries)** | `0` | **`+1` distance** on `[[189,131,10]]_2`, `[[252,192,10]]_2`, `[[189,137,9]]_2` + 5 roots | [`packets/codetables_qecc_162_unbeaten/`](packets/codetables_qecc_162_unbeaten/) |
| **4. `ca-tools` Covering Arrays** (C. Smolen) | `chrispbsmolen/ca-tools` `table/ca_table.csv` (`4,744,379 B`) | `31` | **`15`** | **`16` pruned** (`3` tied, `13` beaten Dec 4–6) | **`-162` rows** (led by `CA(1672;3,13,10) -55`, `CA(5236;3,19,14) -19`) | [`packets/ca_tools_15_pruned_unbeaten/`](packets/ca_tools_15_pruned_unbeaten/) |
| **5. LABS Benchmark** (Brest, Bošković, Dimitrov) | `arXiv:2011.00068`, `arXiv:2206.12070`, `LabsWorldRecordsW5.lean` | `8` | **`8`** | `0` | **`-1,260` energy** (headline `N=235: E=3005, F=9.1889`, `-96`) | [`packets/labs_n235_w5_unbeaten/`](packets/labs_n235_w5_unbeaten/) |
| **6. Gordon LJCR Covering Designs** | `dmgordon.org/covering-designs/` + `receipts/covering_ljcr_collider_law.md` | `7` | **`0`** | **`7` excluded** (`C(20,7,3)=45` **TIE**; 6 open targets are partial `1–3` missing trios) | `0` (honestly classified as tie / partial) | *Excluded from record submissions* |
| **7. HEC Registry** (companion pre-staged kit) | `experiments/upstream_submissions/hec_registry/` | `43` orbits | **`43` orbits** | `0` | `49,492,800` inequalities (`39/43` Lean 4.36.0 full-rank facets + All-`N` `G^k(C_5)`) | `experiments/upstream_submissions/hec_registry/` (already turnkey) |

### Why Live Re-Auditing Mattered (Critical Catches)

1. **`ca-tools` Stale-Claim Pruning (16 / 31 rows removed):** Between `2026-12-03` and `2026-12-06`, upstream commits to `chrispbsmolen/ca-tools` improved 16 of my Dec-3 entries (3 exact ties: `CA(216;3,11,5)`, `CA(904;3,17,8)`, `CA(1868;3,14,10)`; and 13 superseded rows, e.g., `CA(3433;6,17,3)` vs live `3288`, `CA(3769;6,18,3)` vs live `3650`, `CA(1021;5,18,3)` vs live `924`). Submitting the unpruned Dec-3 CSV would have failed CI and damaged credibility. All 16 stale rows were pruned cleanly; the remaining **15 rows** strictly beat live `ca_table.csv` by `-162` rows total.
2. **Brouwer CWC `A(32, 12, 15)` Retirement (1 / 14 retired):** Curtis Doering's `646^Doe` (`2026-12-05`) beats my `642` by 4 codewords. `a32.12.15.642H` is explicitly excluded from `packets/brouwer_cwc_13_unbeaten/codes/`, leaving **13 / 13** genuinely live-unbeaten `.H` files (`+104` codewords total), including `A(29,12,12) >= 129` beating `124^Mur` posted on `2026-12-06` and `A(32,12,13) >= 441` beating `439^Al` posted on `2026-12-05`.
3. **Gordon LJCR `C(20, 7, 3)` Honest Classification:** My `45`-block covering of `C(20,7,3)` (`1140/1140` triples) ties LJCR's standing `45`, and the 6 remaining open targets (`C(22,7,3)` `58` blocks, `C(20,7,3)` `44` blocks, etc.) are near-complete partial coverings with `1–3` uncovered triples. None are submitted as world records.

---

## 2. Pure Seeded OM-2 Independent Verification & Cross-Platform Parity

`experiments/impact_pack_2026/verify_top_records.om` is a single self-contained, zero-dependency pure seeded OM-2 binary (`0` C, `0` gcc, `0` Python, `0` Wolfram) that reads staged plain-ASCII witness files directly from `experiments/impact_pack_2026/packets/` and verifies both positive witnesses and 1-element tamper negative controls across all 5 active record families:

| Family | Staged Witnesses Re-Verified From Disk | Exact Mechanical Check | Tamper Negative Control | Status |
|:---|:---|:---|:---|:---|
| **[1] Brouwer CWC** | `A(30,10,15) M=1523`, `A(28,12,11) M=71`, `A(29,12,12) M=129`, `A(32,12,13) M=441`, `A(27,12,11) M=58` | Exact weight `w` (`w_err=0`) + exhaustive all-pairs `1,268,417` Hamming distances (`d_viol=0`) | 1-bit flip on codeword 0 -> `tamper_w_err=1` on all 5 | **PASS** |
| **[2] Lille FMM** | `<9,16,19:1674>` over `Z_T = {-1,0,+1}` | All **`7,485,696`** exact integer Brent tensor equations -> `bad=0` | Flip sign of `u[0]` -> `tamper_bad=24` | **PASS** |
| **[3] `codetables.de` QECC** | `[[189,131,10]]_2`, `[[252,192,10]]_2`, `[[189,137,9]]_2` | Exact `GF(4)` RREF rank (`29, 30, 26`), `k_cert = 131, 192, 137`, Hermitian self-orthogonality `herm_errs=0` (dual distance certified separately by Magma `verify_all_14_root_qecc.m`) | Flip `H[0,0] ^= 1` -> `tamper_herm_errs = 29, 30, 26` | **PASS** |
| **[4] `ca-tools` CA** | `CA(1672; 3, 13, 10)` (`-55` vs live `1727`) | Exhaustive check of all `C(13,3) = 286` triples (`286,000 / 286,000` tuples covered, `missing=0`) | Drop row 0 -> `tamper_drop0_missing=133` | **PASS** |
| **[5] LABS Benchmark** | `N=235` skew-symmetric (`labs_n235_witness.txt`) | Exact sidelobe energy `E=3005`, `F_x10000=91889` (`F=9.1889`), odd skew-symmetry `skew_errs=0` | Flip spin 0 -> `tamper_flip0_E=3505` (`+500`) | **PASS** |

- **MacBook ARM64 (`target a64macos`, `~/.local/bin/omc`):** SHA-256 `cfbf1e32ef979cb1bbf7774710a996bc1e91d231aeec11f27beac4c5fccb1456`
- **DGX Spark Grace ARM64 (`~/canon/omega-mv/seed/out/omc`):** SHA-256 `cfbf1e32ef979cb1bbf7774710a996bc1e91d231aeec11f27beac4c5fccb1456`
- **Parity:** **`BIT_EXACT_MATCH`** across independent macOS Mach-O and Linux ELF AArch64 binaries.

---

## 3. Exact `256 x 64 x 512` BF16 / NVFP4-Exact Phase-1 Witness GEMM Spec (for `@gb10-silicon` & `@lean-formal`)

To let `@gb10-silicon` verify two headline Phase-1 world records (`LABS N=235` + `Brouwer A(28,12,11) >= 71`) in a single hardware-exact Blackwell SM121 `256 x 64 x 512` GEMM (`HMMA.16816.F32.BF16` and `OMMA.SF.SP.168128` NVFP4 ternary) with zero rounding error:

- **Dimensions:** `M = 256`, `N = 64`, `K = 512`, entries strictly in `{-1, 0, +1}`:
  - **LABS `N=235` Toeplitz autocorrelation block (`k in [0, 234]`, `j in [0, 31]`):**
    - `A[i, k] = s[i + k]` for `0 <= i < 235`, `0 <= k < 235 - i` (else `0`)
    - `B[k, j] = s[k + j]` for `0 <= j < 32`, `0 <= k < 235 - j` (else `0`)
    - Column `j = 0` computes the exact full autocorrelation vector `C[i, 0] = C_i(s)`: `C[0, 0] = 235`, and `sum_{i=1}^{234} C[i, 0]^2 == 3005`.
  - **Brouwer `A(28, 12, 11) >= 71` Gram overlap block (`k in [256, 283]`, `j in [32, 63]`):**
    - `A[i, 256 + b] = bit(cwc71[i], b)` for `0 <= i < 71`, `0 <= b < 28`
    - `B[256 + b, 32 + m] = bit(cwc71[m], b)` for `0 <= m < 32`, `0 <= b < 28`
    - Computes the exact `71 x 32` pairwise bit-overlap matrix: `C[i, 32+m] == 11` for `i == m`, and `C[i, 32+m] <= 5` (`d_H = 22 - 2*overlap >= 12`) for `i != m` (`cwc71_gram_viol = 0`).
- **Exact CPU Reference Checksums (`verify_top_records_results.txt`):**
  - `A_nnz = 28511`, `B_nnz = 7376`
  - `C_min = -17`, `C_max = 235`, `C_sum = 16909`
  - `C[0,0] = 235`, `labs_E_from_col0 = 3005`, `cwc71_gram_viol = 0`, `C[0,32] = 11`, `C[0,33] = 5`
  - `mix64_C = 0xaa83732159761caf` (row-major `i=0..255, j=0..63`, `h0 = 0x9e3779b97f4a7c15`, `mix64(h, ulong(C[i,j] + 1000000))`)
  - 1-entry flip tamper (`A[0,0] -> -A[0,0]`): `tamper_A00_diffs = 32` in row `0`.

- **Exact Embedded Witnesses:**
  - `LABS N=235` (`0 -> -1`, `1 -> +1`):
    `1000111000111000110011100001110101010100011110101000111111000101011011110000001101010110010001000111010100100001100111011001101000111111011011101110011111110010101101000111111011010100100000010110111111111101101001001100100100100100100`
  - `Brouwer A(28, 12, 11) >= 71` (71 28-bit hex codewords, LSB = bit 0):
    `0xc2e18a8 0x0989ce4 0x5a40c63 0x5852319 0x00d0fb2 0xb3c9401 0x4e03654 0x856b218 0xc894668 0x2c6d821 0x24a2e2c 0xd1489d0 0xcb0d032 0x30493ac 0x50352a3 0x18dd142 0x0146ae9 0x08aa273 0x006547e 0x211de0a 0xe8c8a06 0x31a4586 0x03fc224 0x3d91230 0x281e534 0xd60a528 0xbb0620c 0x9497809 0xc0223ce 0x0e243b8 0x8a09b49 0x26186e1 0x2b612c2 0x66460a6 0x558a285 0x4b141c5 0x5d45488 0x962d0c4 0x6ef0500 0x82c6d44 0x5730a48 0x6192c51 0x4c1192e 0x0b33429 0x1d62164 0xc05b065 0x49ae908 0x6485bc0 0x78a104d 0x98c40b5 0x9222e91 0xa59814c 0x706e640 0x0e8c40f 0xc5e4043 0x638032b 0xb031d60 0x4161f05 0x328c878 0x075a903 0xc5304b4 0x912882f 0x7a1b880 0x93920e2 0x270189d 0x0c36cc2 0xb40c313 0x54a9c12 0x807c589 0x82b1117 0xa88349a`

---

## 4. Staged Packet Index

1. [`packets/brouwer_cwc_13_unbeaten/`](packets/brouwer_cwc_13_unbeaten/) — `DIFF_VS_LIVE_20261206.md`, `EMAIL_DRAFT_BROUWER.md`, `codes/*.H` (13 files, `a32.12.15.642H` excluded), + 5 flagship `0/1` files.
2. [`packets/lille_fmm_71_unbeaten/`](packets/lille_fmm_71_unbeaten/) — `DIFF_VS_LIVE_20261206.md`, `EMAIL_DRAFT_LILLE.md`, `lille_71_world_records.csv`, + 4 flagship plain-ASCII triad witnesses (`WR_9x16x19_r1674_ZT.txt`, `WR_9x16x32_r2676_ZT.txt`, `WR_15x20x31_r5226_ZT.txt`, `WR_19x15x29_r4687_Zhalf.txt`).
3. [`packets/codetables_qecc_162_unbeaten/`](packets/codetables_qecc_162_unbeaten/) — `DIFF_VS_LIVE_20261206.md`, `EMAIL_DRAFT_CODETABLES.md`, `verify_all_14_root_qecc.m`, `beaten_162_codetables.csv`, + 3 flagship `GF(4)` matrices (`H_189_131_10_GF4.txt`, `H_252_192_10_GF4.txt`, `H_189_137_9_GF4.txt`).
4. [`packets/ca_tools_15_pruned_unbeaten/`](packets/ca_tools_15_pruned_unbeaten/) — `DIFF_VS_LIVE_20261206.md`, `PR_DRAFT_CA_TOOLS.md`, freshly pruned 15-row `claims.csv`, + all 15 `CA_*.txt` arrays.
5. [`packets/labs_n235_w5_unbeaten/`](packets/labs_n235_w5_unbeaten/) — `DIFF_VS_LIVE_20261206.md`, `EMAIL_DRAFT_LABS.md`, `labs_n235_witness.txt`.
