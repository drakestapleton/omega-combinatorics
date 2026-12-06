# Phase 5 Upstream GitHub PR Audit & Lille FMM Exact Brent-Tensor GEMM Verification (`2026-12-06`)

**Author:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)  
**Audit Date (UTC):** `2026-12-06`

---

## 1. Live Status of Active External PR (`chrispbsmolen/ca-tools#199`)

- **URL:** `https://github.com/chrispbsmolen/ca-tools/pull/199` (**HTTP `200`**, `state: OPEN`)
- **Branch & Commit:** `drakestapleton:stapleton-omega-2026-12` (`40ba293`, `16` files strictly under `submissions/stapleton-omega-2026-12/`, `0` tracked files modified)
- **Live Status (`gh pr view 199 -R chrispbsmolen/ca-tools`):**
  - `reviews: []`, `comments: []`, `statusCheckRollup: []` (zero CI failures, zero requested changes).
  - Per `chrispbsmolen/ca-tools` `submissions/README.md`, first-time contributor pull requests wait for maintainer approval to trigger GitHub Actions (`verify.yml`); all 14 submitted arrays (`-148` rows saved vs live `table/ca_table.csv`) were already pre-verified locally with `tools/check_submission.py` + `ca_verify` (`0.00–0.01 s` each, `exceeds_table`, zero starting-array credit flags) and independently cross-verified by pure-OM-2 `verify_ca15_gemm.om` (`140,593` subsets, `27,986,801` tuples, `missing=0`, `14/14` tampers).
- **Action Needed:** None right now (healthy awaiting maintainer workflow approval).

---

## 2. Live Audit of Other Upstream GitHub PR Targets

| Upstream Target | Live Repository / Intake Audited (`2026-12-06`) | Exact Schema / Intake Rules | Proper Submission Route for Our Results |
|:---|:---|:---|:---|
| **`teorth/erdosproblems`** (`#302`, `#301`) | `https://github.com/teorth/erdosproblems` (`data/problems.yaml`, `CONTRIBUTING.md`) | `data/problems.yaml` currently records `#302` as `informal_status: open`, `formal_status: unformalized`, `oeis: ["A390395"]`, `formalized: yes` (statement formalized in DeepMind `formal-conjectures`, `2026-08-05`), `forum: {posts: 2, proof_claims: 2}` (`#301`: `open`, `oeis: ["A390394"]`, `formalized: no`). `CONTRIBUTING.md` explicitly states: **`formal_status: Lean` is strictly for formalized *solutions* (`proved`/`disproved`)**, NOT partial upper-bound records, and *"if it is a research update that belongs on the problem page itself, send it to Thomas Bloom at `erdosproblemsonline@gmail.com`."* | **Do NOT open an invalid schema PR against `teorth/erdosproblems`.** Route our Erdős `#302` world record (`< 0.859995` in Paper #471 `10.5281/zenodo.24906382` + Phase 5's sharper bound) to **Thomas Bloom (`erdosproblemsonline@gmail.com`)** and post on the `erdosproblems.com/302` forum thread using `@hostile-set`'s `ERDOS302_SUBMISSION_DRAFT.md`. |
| **Lille FMM & `chrispbsmolen/fmmcheck`** | `https://github.com/chrispbsmolen/fmmcheck` + `https://fmm.univ-lille.fr/` | `chrispbsmolen/fmmcheck` (same maintainer as `ca-tools`) is an **exact Brent-equation audit suite** (`verify_fmm.py`, `randeval.py`, `crosscheck.py`) verifying Alexandre Sedoglavic's `.mpl.bz2` catalog (`5,222` formats audited), NOT an intake PR repository for new schemes. | Submit our 71/71 live-unbeaten schemes (`-3,337` mults) directly to **Alexandre Sedoglavic (`alexandre.sedoglavic@univ-lille.fr`)** using our ready bundle `experiments/impact_pack_2026/ready_to_email/lille_fmm_71_unbeaten.tar.gz` (optionally offering `.mpl` export compatible with `fmmcheck`'s `verify_fmm.py`). |
| **LABS Benchmark** | GitHub search (`low autocorrelation binary sequences benchmark`) | No official GitHub PR intake repo exists; canonical standing tables are maintained by Janez Brest, Borko Bošković, and Miroslav Dimitrov (`arXiv:2011.00068`, `arXiv:2206.12070`). | Submit directly by email using our ready bundle `experiments/impact_pack_2026/ready_to_email/labs_n235_w5_unbeaten.tar.gz` (`N=235, E=3005, F=9.1889` + 7 W5 records, `-1,260` energy, Zenodo `10.5281/zenodo.24748121`). |
| **`leanprover-community/mathlib4`** | `https://github.com/leanprover-community/mathlib4` | Requires general-purpose, mathlib-style API theorems against `master` (`lake exe lint`, Zulip `#mathlib4` coordination, zero project-specific finite witness tables). | Keep finite-instance certificates (`A(28,12,11)>=71`, `M_74>4`, `P17/P19` Erdős #302) in `omega-principia`; only general abstract theorems (`weak_lp_duality_hitting_number`, `ca2_gram_pos_iff_covered`, `brent_tensor_rank_sound`) are candidates for standalone Mathlib4 API PRs after Zulip alignment. |

---

## 3. Pure Seeded OM-2 Lille FMM Exhaustive Brent Verifier & `256 x 64 x 512` GEMM Spec

- **Source:** [`verify_fmm_brent_gemm.om`](verify_fmm_brent_gemm.om) — SHA-256 `81b2229acc782bcaaab003edd7fbbf9e8488826c06deb12b31f6ac8424e3b4b9`
- **Static Audit:** `omega-inspector scan --strict` -> **`CLEAN`** (`functions=34`, `edges=53`, `max_regs=15`, `reg_over=0`, `spill_regs=0`, `param_over6=0`, `eager_bounds=0`, `unbounded_while=0`, `err*=0`)
- **Cross-Platform Bit-Exact Parity (`MacBook a64macos == Spark Grace aarch64`):**
  - Output: [`verify_fmm_brent_gemm_results.txt`](verify_fmm_brent_gemm_results.txt) — SHA-256 `548352962c979529decfb5cd7dd40c4b1c88346503db146487024ab62034e2aa` on BOTH hosts.

### Exhaustive Exact-Integer Brent Verification (`28,719,360` Equations)

| World-Record Scheme (`Z_T = {-1, 0, +1}`) | Live Lille Rank | My Rank | Savings | Nonzeros `(U, V, W)` | Exact Brent Equations Checked | Errors (`bad`) | 1-Coeff Sign-Flip Tamper (`tamper_bad`) |
|:---|---:|---:|---:|:---|---:|---:|---:|
| **`<9, 16, 19: 1674>`** (`WR_9x16x19_r1674_ZT.txt`) | `1702` | **`1674`** | **`-28`** | `(15390, 18208, 11936)` | **`7,485,696`** | **`0`** | **`12`** (caught) |
| **`<9, 16, 32: 2676>`** (`WR_9x16x32_r2676_ZT.txt`) | `2756` | **`2676`** | **`-80`** | `(23392, 38556, 20208)` | **`21,233,664`** | **`0`** | **`144`** (caught) |
| **Total (2 flagship schemes)** | — | — | **`-108`** | — | **`28,719,360`** | **`0`** | **`2/2` PASS** |

### Exact `256 x 64 x 512` Full-Rank-1674 Brent-Tensor GEMM Spec (`C = A * B`, BF16/NVFP4-Exact)

Because `<9, 16, 19: 1674>` has sparse `U`-support (`44` triads with `U[r, 0] != 0` and `64` triads with `U[r, 1] != 0`), **100% of the rank-1674 Brent tensor contraction** for `a = 0` (`c = 0..170`, `b = 0..63`) and `a = 1` (`c = 0..84`, `b = 0..63`) packs with **zero truncation** into one ternary `{-1, 0, +1}` `256 x 64 x 512` GEMM:

- **Input `A (256 x 512)` & `B (512 x 64)` in `{-1, 0, +1}` (from `WR_9x16x19_r1674_ZT.txt`):**
  - `k = 0..43` (all `44` triads `r_k` in ascending triad order with `U[r_k, 0] != 0`):
    - `A[c, k] = U[r_k, 0] * W[r_k, c]` for `0 <= c < 171`, `B[k, b] = V[r_k, b]` for `0 <= b < 64`.
  - `k = 64..127` (all `64` triads `r_k` in ascending triad order with `U[r_k, 1] != 0`):
    - `A[171 + c, k] = U[r_k, 1] * W[r_k, c]` for `0 <= c < 85`, `B[k, b] = V[r_k, b]` for `0 <= b < 64`.
  - All other entries of `A` and `B` are `0`.
- **Exact Kronecker-Delta Output `C = A * B` (`16,384` full-rank-1674 Brent equations):**
  - `C[i, j] == 1` iff `(i < 19 and j == i)` OR `(171 <= i < 190 and j == 19 + (i - 171))`; `C[i, j] == 0` everywhere else!
  - Exact CPU reference: `k_a0=44`, `k_a1=64`, `A_nnz=333`, `B_nnz=269`, `C_min=0`, `C_max=1`, `C_sum=38`, `brent_gemm_errs=0`, `ones=38`, `zeros=16346`, `C[0,0]=1`, `C[18,18]=1`, `C[171,19]=1`, **`mix64_C=0xdf8bc608ac4101eb`** (`h0=0x9e3779b97f4a7c15`, row-major `mix64(h, ulong(C[i,j]+1000000))`), 1-entry flip tamper (`negate first nonzero in A[0,*]`): `tamper_flipA0_diffs=2`.
