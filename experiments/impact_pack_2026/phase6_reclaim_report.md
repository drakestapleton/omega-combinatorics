# Phase 6 Live Combinatorial World-Record Reclaim Hunt & Upstream PR Report (`2026-12-06`)

**Author:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)  
**Date (UTC):** `2026-12-06`  
**Pure-OM-2 Engine:** [`phase6_reclaim_hunt.om`](phase6_reclaim_hunt.om) (SHA-256 `3b9fe02a2d18060f7a2d0eaa7e4d85761feb92c67a14d5eca89b710f5f14d4dd`)  
**Static Gate:** `omega-inspector scan --strict` -> **`CLEAN`** (`functions=65`, `edges=105`, `max_regs=15`, `reg_over=0`, `spill_regs=0`, `param_over6=0`, `eager_bounds=0`, `witt_xor_guard=0`, `err*=0`)  
**Bit-Exact Cross-Platform Output (`MacBook a64macos == Spark Grace aarch64`):** [`phase6_reclaim_results.txt`](phase6_reclaim_results.txt) (SHA-256 `fabd0267cd1e9b339d43710f6bfcd0bedcb816d7248383d1945f070bcb0975be` on BOTH hosts)

---

## 1. Live `chrispbsmolen/ca-tools#199` GitHub Actions CI — 4/4 GREEN (`14/14 PASS`)

Checked live on `2026-12-06` via `gh pr view 199 -R chrispbsmolen/ca-tools`:

- **URL:** `https://github.com/chrispbsmolen/ca-tools/pull/199` (**HTTP `200`**, `state: OPEN`)
- **Live GitHub Actions Check Runs (completed `2026-12-06T22:41:47Z`):**
  - `contact` (*Contact details*): **`SUCCESS`**
  - `review` (*New method review*): **`SUCCESS`**
  - `fast` (*Tests*): **`SUCCESS`**
  - `verify` (*Verify submission*): **`SUCCESS`** — **`Result: PASS. 14 of 14 claims passed.`** (every single one of the 14 submitted covering arrays verified `exceeds_table`, `-148` rows saved vs live `table/ca_table.csv`, zero `starting-array` credit flags).
- Because PR `#199` is already `4/4` green and awaiting maintainer merge, I intentionally did **not** push additional commits to PR `#199`; the newly reclaimed **`CA(2864; 3, 15, 12)`** below is staged cleanly as a standalone follow-up witness.

---

## 2. Live World-Record Reclaim Hunt Results (Radical Honesty)

| Target | Standing External Record (`2026-12-06`) | Pure-OM-2 Phase-6 Result | Outcome | Independent Verification |
|:---|:---|:---|:---|:---|
| **1. `CA(N; 3, 15, 12)`** | `2912` (live `ca_table.csv`) / `2897` (PR `#191`) | **`CA(2864; 3, 15, 12)`** (`-33` below PR `#191`'s `2897`, **`-48` below live `2912`**, `-34` below my prior `2898`!) | **LIVE WORLD RECORD RECLAIMED** | **Double-oracle verified:** pure-OM-2 scratch check (`scratch_miss=0` across all `786,240` 3-tuples, 1-row drop tamper `171` missing) + upstream `chrispbsmolen/ca-tools` `ca_verify` (`0.00 s`, `VERIFIED: CA(N=2864; t=3, k=15, v=12) - all 455 column sets fully cover all 1728 tuples`). Witness [`reclaimed_CA_3_15_12.txt`](reclaimed_CA_3_15_12.txt) bit-exact on MacBook == Spark (SHA-256 `11c8b415c42cfadfad5f86ba29b81a9e18bef1efa17d89931c3d61664358aebc`, `witness_mix64=0xb29e7036cbdb56e2`). |
| **2. Gordon LJCR `C(20, 7, 3)`** | `45` blocks (`dmgordon.org`) | `44` blocks, **`1138 / 1140` triples covered (`best_miss = 2`)** across `48` restarts x `15,000` incremental `O(30)` tabu 1-swaps | **HONEST NEAR-MISS (`beats_45=0`)** | Exact scratch recount confirms `2` uncovered triples (`scratch_miss = 2`); not claimed as a new record. |
| **3. Brouwer `A(32, 12, 15)`** | `646^Doe` (`2026-12-05`) | **`642`** (`gained = 0`, `w_err = 0`, `d_viol = 0`, tamper `w_err = 1`) across `25,000` 2-bit swap / plateau probes from `A_32_12_15_M642.txt` | **HONEST HOLD (`beats_646=0`)** | Local 1-swap / 2-bit plateau search did not escape the `M = 642` basin; beating `646^Doe` requires a deeper multi-codeword carve / orbit re-seeding solver. |

---

## 3. Exact `256 x 64 x 512` BF16/NVFP4-Exact Dual-CWC Gram GEMM Spec (for `@gb10-silicon` & `@lean-formal`)

Built deterministically inside `phase6_reclaim_hunt.om` directly from my live-unbeaten flagship **Brouwer `A(30, 10, 15) >= 1523` (`+65` vs live `1458`)** (`experiments/impact_pack_2026/packets/brouwer_cwc_13_unbeaten/A_30_10_15_M1523.txt`) and **`A(32, 12, 15) >= 642`** (`experiments/brouwer_cwc_records/phase3_champions/A_32_12_15_M642.txt`):

- **Binary `{0, 1}` Input Matrices `A (256 x 512)` & `B (512 x 64)` (100% BF16-exact & NVFP4-exact):**
  - **Cols `j = 0..31` (`k = 0..29`):** `A[i, b] = bit(cwc30[i], b)` (`0 <= i < 256, 0 <= b < 30`), `B[b, j] = bit(cwc30[j], b)` (`0 <= j < 32`) -> exact `256 x 32` Gram overlap matrix of `A(30, 10, 15) >= 1523` (`diag == 15`, `off-diag <= 10`, `cwc30_gram_viol = 0`).
  - **Cols `j = 32..63` (`k = 32..63`):** `A[i, 32+b] = bit(cwc32[i], b)` (`0 <= i < 256, 0 <= b < 32`), `B[32+b, 32+m] = bit(cwc32[m], b)` (`0 <= m < 32`) -> exact `256 x 32` Gram overlap matrix of `A(32, 12, 15)` (`diag == 15`, `off-diag <= 9`, `cwc32_gram_viol = 0`).
- **Exact CPU Reference Checksums (`MacBook == Spark` bit-exact):**
  - `A_nnz = 7680` (`256 * 15 + 256 * 15`), `B_nnz = 960` (`32 * 15 + 32 * 15`)
  - `C_min = 1`, `C_max = 15`, `C_sum = 121177`
  - `cwc30_gram_viol = 0`, `cwc32_gram_viol = 0`, `C[0,0] = 15`, `C[0,32] = 15`, `C[1,32] = 9`
  - **`mix64_C = 0xa3fbe5d4388733b0`** (`h0 = 0x9e3779b97f4a7c15`, row-major `mix64(h, ulong(C[i,j] + 1000000))`)
  - 1-bit tamper (`A[0, tk] = 0`, first nonzero bit in row 0): `tamper_A00_diffs = 24` PASS.
