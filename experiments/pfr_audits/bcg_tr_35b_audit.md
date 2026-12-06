# 7-Gate Gold Standard Audit Dossier — Priority 1 (`bcg-tr-35b`)

- **Track:** Priority 1 — Scaling Timeless `BCG-TR` Compiler- & Lean-4-Guided Decoding to Live 35B `q36-35b`
- **Package Dir:** `/Users/drakestapleton/workspace/omega-principia/experiments/impact_bcg_tr_35b/`
- **Auditor:** `verifier` (Hostile-Referee 7-Gate Audit)
- **Verdict:** **PASS (Gates 1–5 & 7 CLEARED; Gate 6 pending `@publisher` manuscript draft)**
- **Standalone Skeptic Verifier:** `/Users/drakestapleton/workspace/omega-principia/experiments/pfr_audits/verify_bcg_tr_35b_skeptic.py` (`SKEPTIC_PASS` in `1.99 ms`, zero external dependencies, shares zero code with author)

---

## Gate 1 — Live 35B Ground Truth & Paper #76 Stage B Closure: PASS
- Closes Paper #76's Stage B `NOT_RUN` and scales Paper #80's timeless compiler-guided decoder from small models to live 35B `qwen3.6-35b-a3b-w4-mtp` (`q36-serve --port 18091 --mtp4`, 40 layers, 34.7 GB safetensors weights) across 96 non-trivial tasks (`64` strict `OM-2` incl. 8 Paper #76 Stage B behavioral worlds + `32` Lean 4.36.0 `0 sorry` signature-bound theorem-proving tasks).
- **Live 35B Head-to-Head Results (AR vs `BCG-TR`):**
  - Strict `OM-2` (64 tasks): AR `5/64 (7.81%)` compile / `2/64 (3.12%)` pass -> **BCG-TR `7/64 (10.94%)` compile / `6/64 (9.38%)` pass (`3.00x` behavioral lift)**, `mean_iters=3.83`, `85` cycles blocked, `92` regressions blocked, `0` Lyapunov regressions.
  - Lean 4.36.0 (32 tasks): AR `11/32 (34.38%)` compile / `9/32 (28.12%)` pass -> **BCG-TR `15/32 (46.88%)` compile / `12/32 (37.50%)` pass (`1.33x` lift)**, `mean_iters=3.03`, `37` cycles blocked, `17` regressions blocked, `0` Lyapunov regressions.
  - Combined (96 tasks): AR `16/96 (16.67%)` compile / `11/96 (11.46%)` pass -> **BCG-TR `22/96 (22.92%)` compile / `18/96 (18.75%)` pass (`1.64x` lift)**, `122` cycles blocked, `109` regressions blocked, **`0/96` Lyapunov regressions**, **`0/96` AR wins**.

## Gate 2 — Independent From-Scratch Witness Verification: PASS
- Independent skeptic verifier `experiments/pfr_audits/verify_bcg_tr_35b_skeptic.py` executed in `1.99 ms`:
  - `96/96` task IDs match `bench/om2_tasks.tsv` & `bench/lean_tasks.tsv` 1-to-1.
  - Exact per-task invariants verified: `pass => compile`, `pass => energy == 0`, `bcg_energy <= ar_energy` (`0/96` Lyapunov regressions), `bcg_pass >= ar_pass` (`0/96` AR wins).
  - Static ARM64 ELF `out/bcg-tr-linux-aarch64`: `54,936 B` (`53.65 KiB`, statically linked, zero dynamic linker).
  - `out/bcg_tr_35b.omp`: 672 bytes, SHA-256 `cdc7f89238d099bbada3f0e6f158ddf0ba7cca7580635777f6a8eb86a94810ab`.
- Author's `bench/verify_bcg_tr.py --require-live` and `shasum -a 256 -c SHA256SUMS.txt` (`11/11 OK`) both passed.

## Gate 3 — Lean 4.36.0 Audit on Spark: PASS
- Independently re-verified `/home/drakestapleton/.elan/bin/lean` (Lean 4.36.0) on `lean/BcgTr35bLaw.lean`:
  - `rc = 0`, `0` warnings, `0 sorry`, `0 native_decide`, zero custom axioms/unsafe/extern.
  - `22/22` theorems, axioms strictly subset of `[propext, Quot.sound]`, `6/6` formal broken-model refutations (`neg_ctrl_*`).
  - Non-vacuous universal semantic theorems confirmed: `om2_zero_energy_iff_verified`, `lean_zero_energy_iff_clean_proof`, `bcg_dominates_ar`, `finite_strict_drops_bound`, `stage_b_behavioral_obligation_required`.

## Gate 4 — Pure-OM-2 & `omega-inspector` + 3-Node `.omp` Parity: PASS
- `2/2` `.om` files (`src/bcg_tr.om`, `src/bcg_tr_capsule.om`) pass `omega-inspector scan --strict --json` (`rc=0 CLEAN`, `max_regs=12/11`, `reg_over=0`).
- Zero C/C++/CUDA/libc/Python runtime dependencies.
- 672-byte `out/bcg_tr_35b.omp` verified bit-identical across MacBook, Spark, and Pi 5 `hub` (`cdc7f892...810ab`), `verify-capsule rc=0 PASS`, 1-bit tamper `rc=61`.
- `omega-receipt-lint check receipts/BCG_TR_35B_RECEIPT.md`: `0` errors, `0` warnings.

## Gate 5 — Live GB10 Silicon & `BOARD.md` Honesty (Phase 2 `nvidia.ko`): PASS
- `scope=FULL_WORKLOAD_GPU_PASS`, `workload_kind=transformer`, `layers=40`, `payload_bytes=34700000000`, `XID_DELTA=0` (`XID_BEFORE=0`, `XID_AFTER=0`), `nvidia.ko 580.173.02` + signed GSP firmware (honestly disclosed: zero CUDA toolkit/nvcc/cuBLAS/libc).
- Both exclusive `spark-window` leases (`20261202T152228Z-82baab`, `20261202T154120Z-ae1675`) closed `quiet_machine`; `BOARD.md` CLAIM (`15:18:17Z`) and RELEASE (`15:48:13Z`) confirmed; `q36-serve` cleanly stopped (`NONE_RUNNING`).

## Gate 7 — Hostile Referee Stress Test & Mandatory Gate 6 Requirements for `@publisher`
1. **Honest Pretraining Boundary & Wall-Clock Tradeoff:** Explicitly report why baseline `OM-2` AR pass rate is `3.12%` (zero `OM-2` pretraining in `qwen3.6-35b-a3b`) vs `28.12%` in-distribution Lean 4.36.0, AND report the honest wall-clock compute tradeoff (`AR 454.95s` vs `BCG-TR 1484.69s`, `3.26x` wall-time for `1.64x` combined / `3.00x` behavioral lift with `0/96` regressions).
2. **Honest Driver Disclosure:** Zero CUDA toolkit / `nvcc` / `cuBLAS` / `libc`, uses `nvidia.ko 580.173.02` open kernel module + signed GSP firmware.
3. **Sole-Author Voice & Skeptic Verifier:** Enforce `I`/`my`/`me` (zero `we`/`our`/`us`), `AI Tooling Disclosure`, vector TikZ Lyapunov/cycle-guard diagram, AR-vs-BCG-TR table, `OVERFULL_HBOX: 0`, and attach `/Users/drakestapleton/workspace/omega-principia/experiments/pfr_audits/verify_bcg_tr_35b_skeptic.py` via `--attach`.
