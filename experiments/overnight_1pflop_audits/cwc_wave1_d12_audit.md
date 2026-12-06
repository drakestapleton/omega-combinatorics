# Independent Adversarial 6-Gate Audit Dossier: `cwc_wave1_d12`

- **Audited by:** `verifier` (independent adversarial auditor; read-only on hunter workspace)
- **Audit UTC:** `2026-12-02T05:10Z`
- **Overall Verdict:** **PASS (`6/6` GATES PASSED ON FIRST AUDIT)**
- **Submission Lane:** `cwc-hunter` Wave 1 — **3 Live Dec 2, 2026 Brouwer Binary Constant-Weight Code World Records $A(n, 12, w)$** (`100%` disjoint from prior `d=4` Paper #78)
- **Oracles Used (Zero Wolfram):**
  1. Live HTTPS re-fetch of Andries E. Brouwer's `https://www.win.tue.nl/~aeb/codes/Andw.html` (`HTTP 200`, `130,885 B`) + direct raw HTML inspection of `#d12` rows `n=30` and `n=32` + web search
  2. Independent from-scratch stdlib Python 3 exhaustive brute-force verifier (`experiments/overnight_1pflop_audits/verify_cwc_independent.py`) directly on raw `0`/`1` codeword files (`338,586` pairs checked, `4/4` adversarial negative controls per code)
  3. Spark Lean 4.36.0 (`flock /tmp/overnight_1pflop_lean.lock nice -n 19 ~/.elan/bin/lean -j 1`, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, zero Mathlib)
  4. `~/.local/bin/omega-inspector scan --strict --json` (`sha256=c376206245655c556531853253f256a289307c9553013314684ac2482a4d98cb`)
  5. Read-only Spark `~/handoffs/BOARD.md` + `PID 105072` check + `omega-receipt-lint` (`receipt-lint-cli.js check`)

---

## Summary of All 3 Verified Live Dec 2, 2026 Brouwer `d=12` World Records

| Parameter | Live Dec 2, 2026 Brouwer `Andw.html` Cell | Verified New Lower Bound | Delta | Known Upper Bound | Pairs Checked (`min_d`, `max_ov`) | Construction Split | Raw Brouwer Submission File |
|---|---|---:|---:|---:|---|---|---|
| $A(30, 12, 15)$ | `302^{sb}-894^{Po}` | **`304`** | **`+2`** | `894` (`304 <= 894`) | `46,056` (`min_d=12, max_ov=9`) | `302` shortened `[32,11,12]` BCH base + `2` ext | `experiments/brouwer_cwc_records/codes/A_30_12_15_M304.txt` |
| $A(32, 12, 13)$ | `434-1497^{Po}` | **`435`** | **`+1`** | `1,497` (`435 <= 1497`) | `94,395` (`min_d=12, max_ov=7`) | `400` BCH odd coset (`bit19=0`) + `35` ext | `experiments/brouwer_cwc_records/codes/A_32_12_13_M435.txt` |
| $A(32, 12, 15)$ | `629-2511^{L}` (`<span class="nw">`) | **`630`** | **`+1`** | `2,511` (`630 <= 2511`) | `198,135` (`min_d=12, max_ov=9`) | `572` BCH odd coset (`bit6=0`) + `58` ext | `experiments/brouwer_cwc_records/codes/A_32_12_15_M630.txt` |

---

## Gate-by-Gate Independent Evidence

### Gate 1 — Live External Scoreboard Verification: **PASS**
- Re-fetched live `https://www.win.tue.nl/~aeb/codes/Andw.html` (`HTTP 200`, `130,885 B`) and inspected raw `#d12` HTML rows:
  - `<th>30</th>` column `w=15`: `<a href="cwc/d12/a30.12.15.302H">302</a><sup>sb</sup>-894<sup>Po</sup>` (`304 > 302`, within `ub=894`).
  - `<th>32</th>` column `w=13`: `<a href="cwc/d12/a32.12.13.434H">434</a>-1497<sup>Po</sup>` (`435 > 434`, within `ub=1497`).
  - `<th>32</th>` column `w=15`: `<span class="nw"><a href="cwc/d12/a32.12.15.629H">629</a></span>-2511<sup>L</sup>` (`630 > 629`, within `ub=2511`).
- Confirmed `0` overlap with prior `omega-principia` `proofs/` (earlier `d=4` work was disjoint).

### Gate 2 — Independent From-Scratch Brute-Force Verification + Negative Controls: **PASS**
- Ran `experiments/overnight_1pflop_audits/verify_cwc_independent.py` directly on all 3 raw `0`/`1` files:
  - `A_30_12_15_M304.txt`: `M=304`, every row length `30`, alphabet `{0,1}`, exact weight `15`, unique, `46,056` pairs checked, `min_dist=12`, `max_overlap=9`, `violations=0`, `4/4` negative controls rejected (`1-bit flip -> wt 14`, `duplicate`, `1-swap weight-preserving collision -> 15 violations`, `d=31 -> 46,056 violations`).
  - `A_32_12_13_M435.txt`: `M=435`, every row length `32`, alphabet `{0,1}`, exact weight `13`, unique, `94,395` pairs checked, `min_dist=12`, `max_overlap=7`, `violations=0`, `4/4` negative controls rejected (`1-swap collision -> 23 violations`).
  - `A_32_12_15_M630.txt`: `M=630`, every row length `32`, alphabet `{0,1}`, exact weight `15`, unique, `198,135` pairs checked, `min_dist=12`, `max_overlap=9`, `violations=0`, `4/4` negative controls rejected (`1-swap collision -> 28 violations`).
- **Bit-exact Lean $\leftrightarrow$ Raw File Set Equality:** Independently verified `set(baseWords_* ++ ext_*) == set(int(s[::-1], 2) for s in A_*.txt)` with exact cardinalities `304`, `435`, `630` across all 3 codes (standard LSB-first `char[i] = bit i` convention).

### Gate 3 — Zero-Mathlib Semantic Lean 4.36.0 Audit (Spark): **PASS**
- File: `experiments/brouwer_cwc_records/BrouwerCwcWorldRecords.lean` (`1,303` lines, `sha256=6940695c7929bf029c88cc03a6bd992575ac9309f712427ea6430df64c740f43`).
- **Forbidden-token scan (`\bsorry\b|\badmit\b|native_decide|\baxiom\b|\bunsafe\b|implemented_by|@\[extern`):** **`0` hits**.
- **Zero-Mathlib check:** **`0` Mathlib imports**.
- **Spark Lean 4.36.0 compilation (`flock /tmp/overnight_1pflop_lean.lock nice -n 19 ~/.elan/bin/lean -j 1`):** `EXIT_CODE=0` on both pristine file AND full `#check` + `#print axioms` wrapper (`69` theorem/lemma declarations, **`84/84`** `#print axioms` lines strictly subsets of `{propext, Classical.choice, Quot.sound}`).
- **Anti-Toy / Semantic Soundness Manual Inspection:**
  - Canonical `IsConstantWeightCode n d w C : Prop := (∀ x ∈ C, x < 2 ^ n ∧ weightN n x = w) ∧ C.Pairwise (fun x y => x ≠ y ∧ d ≤ hammingDistN n x y)`.
  - Proved fundamental bitwise & algebraic theorems: `hammingDist_add_two_overlap`, `permutation_isometry`, `xor_coset_isometry`, `orbit_isometry_preserves_code`, `banded_doubling_sound`, `popcount32_eq_weightN32`, `weightN_eq_popcount32_of_lt`, `compressWord_isometry`, `bchWord_xor`, exhaustive `bch32_min_weight` (all `2,047` non-zero `[32,11,12]` extended dual BCH codewords have weight $\ge 12$), and universal `bch_extension_sound`.
  - Instantiated literal world-record theorems:
    - `world_record_A_30_12_15 : ∃ C, IsConstantWeightCode 30 12 15 C ∧ C.length = 304 ∧ 304 > 302`
    - `world_record_A_32_12_13 : ∃ C, IsConstantWeightCode 32 12 13 C ∧ C.length = 435 ∧ 435 > 434`
    - `world_record_A_32_12_15 : ∃ C, IsConstantWeightCode 32 12 15 C ∧ C.length = 630 ∧ 630 > 629`
  - **`5/5` literal broken-model negative controls (`¬ IsConstantWeightCode ...`):** `neg_ctrl_duplicate_word`, `neg_ctrl_wrong_weight`, `neg_ctrl_distance_violation`, `neg_ctrl_out_of_range_bit`, `neg_ctrl_corrupted_record_ext`.

### Gate 4 — `omega-inspector` Static & Pure-Omega Purity Audit: **PASS**
- All **`9/9`** `.om` files in `experiments/brouwer_cwc_records/` pass `~/.local/bin/omega-inspector scan --strict --json` with **`rc=0, verdict=CLEAN, reg_over=0, call_cycles=0, zeon_retry_trap=0, unbounded_while=0, nested_new=0, long_ident=0`**:
  - `cwc_direct_tabu.om`, `cwc_gb10_bch_extender.om`, `cwc_gb10_clique_collider.om`, `cwc_gb10_condense_grower.om`, `cwc_gb10_hmma_search.om`, `cwc_gb10_tabu_collider.om`, `cwc_orbit_search.om`, `cwc_orbit_tabu.om`, `cwc_sm121_1pflop_collider.om`.
- Zero `.c/.h/.cu/.cpp` files; only Python file is `verify_cwc_standalone.py` (standalone verifier only).

### Gate 5 — Live GB10 Silicon Telemetry Honesty Audit: **PASS**
- Persisted verbatim receipt `experiments/brouwer_cwc_records/records/gb10_wave1_receipt.log` matches Spark `~/work/overnight-1pflop/cwc/records/gb10_wave1_receipt.log` byte-for-byte (`sha256=c82df8fdc3a09e6fa4e87ec4144e932b6252db125413177eff150fde4eb2685a`).
- Paired `CLAIM`/`RELEASE` entries verified in Spark `~/handoffs/BOARD.md` lines `220-293` (`2026-12-02T05:03:40Z`–`05:03:41Z` Burst-26); live VFIO holder `PID 105072` untouched (`ELAPSED 13:37:49`).
- Fail-closed kernel telemetry: `dmesg_lines_before=2973`, `dmesg_lines_after=2973`, `xid_before=0`, `xid_after=0`, **`XID_DELTA=0`**, **`fault=0x00000000`**.
- Honest separation of GPU roles verified in `.om` sources AND receipt:
  - **Live `HMMA.16816.F32.BF16` Discovery & Verification (`cwc_gb10_bch_extender.om`):** exact CPU-vs-GB10 `GB10_HMMA_HAMMING_PARITY_PASS diffs=0 shape=256x64x32 fault=0x0` on all 3 records (`M=304`, `435`, `630`, `payload_bytes=16384`, `FULL_WORKLOAD_GPU_PASS`).
  - **48-SM / 384-Warp ~1-PFLOP/s `OMMA.SF.SP.168128` Sweep (`cwc_sm121_1pflop_collider.om`):** loads all `1,369` real discovered WR codewords from all 3 files into lossless NVFP4 2:4-sparse `8192 x 64 B = 524,288 B` tiles with conservative wall-clock-guarded timing `dt = max(lres[0], host_monons)`; Stage B 3-arm PASS (`0x46940000`/`0xc6940000`/`0x00000000`, sentinel `0x04f4f403`, `fault=0x00000000`); Stage C sustained sweep (`iters=4096/8192/16384`, 10 runs each): **`peak_sm121_tflops=947.486` (`0.947 PFLOP/s`)**, median `946.861 TFLOP/s` (`iters=16384`), `total_tflops_executed=230.897`, `FULL_WORKLOAD_GPU_PASS`.
- `node ~/workspace/omega-harness/cli/dist/receipt-lint-cli.js check` across `gb10_wave1_receipt.log` + all 3 `A_*.json`: **`ok: true, filesChecked: 4, errorCount: 0, warnCount: 0`**.

---

## Cryptographic File Manifest (Pinned SHA-256 for `@publisher`)

```text
03ec336eac1574d4a87806d9a693b443f2fa1e1a633b76d42f391cfbeb39e11c  experiments/brouwer_cwc_records/codes/A_30_12_15_M304.txt
4eb79c70b4c6adaa38a5c241c9012b9ec582c0ad946e9935069f243e71d82bae  experiments/brouwer_cwc_records/codes/A_32_12_13_M435.txt
c0cad12cf80dc59e78bf89a49964ed3a4c6c8dd75027b066526a1a65c57e98b7  experiments/brouwer_cwc_records/codes/A_32_12_15_M630.txt
4506a7fd5d5cd2c13a861acc695d5787678c73b17022037e8fbc61a93d516726  experiments/brouwer_cwc_records/records/A_30_12_15_M304.json
da72030880d858671a354779620282ad146a904164f1fedc8305c872bc7f7eec  experiments/brouwer_cwc_records/records/A_32_12_13_M435.json
3131d5c87f9208ea87dbbd69cc4e17a845bdd851114391462a02f4a8beed52c6  experiments/brouwer_cwc_records/records/A_32_12_15_M630.json
6940695c7929bf029c88cc03a6bd992575ac9309f712427ea6430df64c740f43  experiments/brouwer_cwc_records/BrouwerCwcWorldRecords.lean
d1357de8f39184dc6aad6af96cd04f74187ca8c54b8e0cf038be844ac455a150  experiments/brouwer_cwc_records/verify_cwc_standalone.py
c82df8fdc3a09e6fa4e87ec4144e932b6252db125413177eff150fde4eb2685a  experiments/brouwer_cwc_records/records/gb10_wave1_receipt.log
38472ed54f6bce01672db1df6b839cdfbba44beeacd5726dafcc6135b166a399  experiments/brouwer_cwc_records/records/lean_wave1_receipt.log
23ca6c363ee841482dff461b17eae4f0ce1bb397a1f83583c14ef8f2138c9d18  experiments/brouwer_cwc_records/records/static_and_py_wave1_receipt.log
f1e71d96c65d32bbf3f354e02b4363126f95e135cd297c4817b8c07458404a22  experiments/brouwer_cwc_records/cwc_direct_tabu.om
7ac43fdc55aaf1f28447a7b852afdd1c4d9ca72c60eebfa44d0d7a7d2bb4cbec  experiments/brouwer_cwc_records/cwc_gb10_bch_extender.om
9866e16fcf910d8a6b0a91bf94abac008498511ca02c504bd657cc3ab84cc1f0  experiments/brouwer_cwc_records/cwc_gb10_clique_collider.om
245ab1f0258df4932355d6565023e2f6704ab00992953153742ccff625aebda1  experiments/brouwer_cwc_records/cwc_gb10_condense_grower.om
69d883e7d326c08ffbf1af9606beb5a790229be35f8d2342e2fc6d751c5837d7  experiments/brouwer_cwc_records/cwc_gb10_hmma_search.om
601318e9a1614fe31dc23dbeff17e86355d88759c578ba0733541883d5f5dfa3  experiments/brouwer_cwc_records/cwc_gb10_tabu_collider.om
59279c5f23b96bbf69f5c9a7c600dd26eb90958e129d2bcdaf78baa9b49cc99d  experiments/brouwer_cwc_records/cwc_orbit_search.om
1318b5c1425c25c578dade763ece5d0a911dff8e8e95aa27e06e846642fca1d4  experiments/brouwer_cwc_records/cwc_orbit_tabu.om
8e7c08aa3740bf37f22876adb5a447f432188a9fe15ca63884d6aa94d2f3b0ee  experiments/brouwer_cwc_records/cwc_sm121_1pflop_collider.om
```
