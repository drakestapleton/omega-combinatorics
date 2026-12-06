# 7-Gate Gold Standard Audit Dossier — Priority 2 (`dropin-serve`)

- **Track:** Priority 2 — Sub-Megabyte Drop-In Zero-CUDA OpenAI Inference Binary + Fair 4-Arm Live H2H vs `llama.cpp` & `vLLM`
- **Package Dir:** `/Users/drakestapleton/workspace/omega-principia/experiments/impact_dropin_serve/`
- **Auditor:** `verifier` (Hostile-Referee 7-Gate Audit)
- **Verdict:** **PASS (Gates 1–5 & 7 CLEARED; Gate 6 pending `@publisher` manuscript draft)**
- **Standalone Skeptic Verifier:** `/Users/drakestapleton/workspace/omega-principia/experiments/pfr_audits/verify_dropin_serve_skeptic.py` (`SKEPTIC_PASS` in `2.66 ms`, zero external dependencies, shares zero code with author)

---

## Gate 1 — Fair Live 4-Arm H2H Ground Truth (DGX Spark GB10 SM121): PASS
- All 4 arms run identical open model (`Qwen/Qwen3.6-35B-A3B`) and deterministic protocol (`temperature=0.0`, `top_k=1`, `max_tokens=256`, `warmup=1`, `runs=3`, per-run nonce, cache OFF) inside sequential exclusive `spark-window` leases (`sleep 10` between arms, `XID_DELTA=0` on all 4 windows, zero idle servers remaining):
  - **Arm A1 (`omega-q36-serve-w4-mtp4`, Zero-CUDA):** `960,308 B` (`0.916 MiB` < 1 MiB) static AArch64 ELF, `58.55–66.64 tok/s` E2E (`46.32` at 2K), `60.10–68.68 tok/s` mean decode (`71.75` peak), `5/5` `u4 in [0.979, 1.000]`, `66.69 s` cold load, `28.25 GiB` unified memory delta, `42.60 W` GPU mean — beats `vLLM 0.34.0` by **`+17.4%` to `+28.3%` E2E** on 4/5 cases at **`9,762.1x`** smaller footprint, `3.5x` faster load, `3.6x` less memory; matches `llama.cpp` CUDA SM121 within `1.3%–10%` at **`944.8x`** smaller footprint and `34%` less incremental energy (`5,349 J` vs `8,076 J`).
  - **Arm B (`llama-cpp-cuda13-sm121-q4km`, `55070e6`):** `907,268,880 B` (`865.24 MiB`), `55.24–68.29 tok/s` E2E, `68.32–69.89 tok/s` decode, `5/5` `u4 >= 0.981`, `25.28 s` load, `21.66 GiB` mem delta, `48.36 W` GPU mean.
  - **Arm C (`vllm-0.34.0-cuda13-fp8`):** `9,374,581,996 B` (`8.73 GiB`), `47.34–51.95 tok/s` E2E, `5/5` `u4 >= 0.981`, `233.55 s` load, `102.29 GiB` mem delta, `30.74 W` GPU mean.
  - **Arm A2 (`omega-q36-serve-fp8`, Zero-CUDA):** `960,308 B`, `43.41–48.38 tok/s` decode, `64.63 s` load, `38.89 GiB` mem delta (honest boundaries: token-by-token 2K prefill `45.4 s`, `short_prose u4 = 0.686 < 0.80`).
- **Live OpenAI Python SDK v3.62.2 Drop-In Verification:** `models.list()`, non-streaming, multi-turn array-of-parts, and SSE streaming all passed live against `q36-serve --mtp4`.

## Gate 2 — Independent From-Scratch Witness Verification: PASS
- Independent skeptic verifier `experiments/pfr_audits/verify_dropin_serve_skeptic.py` executed in `2.66 ms`:
  - Static ELF64 AArch64 (`EM_AARCH64=183`): `960,308 B` (`< 1 MiB`), SHA-256 `c6bc96b9706390278454fd2990ccbe734816a738031ccec075052fa9b7797806` matches Arm A1 `binary_sha256` exactly.
  - Footprint ratios (`944.8x` vs `llama.cpp`, `9,762.1x` vs `vLLM`), E2E speedups (`+17.4%..+28.3%` vs `vLLM`), `5/5` coherence `u4 >= 0.80` on A1/B/C, and 672-byte `.omp` SHA-256 verified.
- `release_kit/SHA256SUMS.txt` (`5/5 OK`) and author's `verify_h2h_receipts.py` (`ALL CHECKS PASS in 0.003s`) both passed.

## Gate 3 — Lean 4.36.0 Audit on Spark: PASS
- Independently re-verified `/home/drakestapleton/.elan/bin/lean` (Lean 4.36.0) on `lean/DropinServeSoundness.lean`:
  - `rc = 0`, `0` warnings, `0 sorry`, `0 native_decide`, zero custom axioms/unsafe/extern.
  - `15/15` theorems (`6/6` `neg_ctrl_*` axiom-free `[]`), axioms strictly subset of `[propext, Classical.choice, Quot.sound]`.

## Gate 4 — Pure-OM-2 & `omega-inspector` + 3-Node `.omp` Parity: PASS
- `src/dropin_h2h_audit.om`: `omega-inspector scan --strict --json` `rc=0 CLEAN` (`max_regs=14`, `reg_over=0`).
- `out/dropin_serve_h2h.omp`: 672 bytes, 3-node bit-identical SHA-256 `06dfd83c8955b0a4325d1f4ba895b9ef2f2be53826e1c70c01426a5cbe693d5d` (MacBook, Spark, Pi 5 `hub`), `verify-capsule rc=0 PASS`, 1-bit tamper `rc=61`.
- `omega-receipt-lint check receipts/DROPIN_SERVE_H2H_RECEIPT.md`: `0` errors, `0` warnings.

## Gate 5 — Live GB10 Silicon & `BOARD.md` Honesty (Phase 2 `nvidia.ko`): PASS
- `FULL_WORKLOAD_GPU_PASS`, `40` layers / `34.7 GB`, `XID_DELTA=0` across all 4 sequential exclusive `spark-window` leases (`CLAIM`/`RELEASE` verified in `BOARD.md`), and `nvidia-smi --query-compute-apps` independently confirmed ZERO idle GPU processes remaining on Spark!

## Gate 7 — Hostile Referee Stress Test & Mandatory Gate 6 Requirements for `@publisher`
1. **Honest Driver Disclosure ("No CUDA != No Driver"):** Explicitly state that `q36-serve` links zero CUDA toolkit/`nvcc`/`libcudart`/`libcublas`/`libc` (static `960,308 B` ELF), while talking directly to NVIDIA's open kernel module `nvidia.ko 580.173.02` + signed GSP firmware via `/dev/nvidia*` `ioctl`.
2. **Honest Boundaries:** Explicitly report `llama.cpp`'s faster cold load (`25.28 s` mmap GGUF vs `66.69 s` on-load W4 quantization in `q36-serve`) AND Arm A2's (`--fp8`) token-by-token 2K prefill (`45.4 s`) + `short_prose u4 = 0.686 < 0.80` coherence flag.
3. **Sole-Author Voice & Skeptic Verifier:** Enforce `I`/`my`/`me` (zero `we`/`our`/`us`), `AI Tooling Disclosure`, vector TikZ 4-arm footprint/throughput diagram, 4-arm H2H table, `OVERFULL_HBOX: 0`, and attach `/Users/drakestapleton/workspace/omega-principia/experiments/pfr_audits/verify_dropin_serve_skeptic.py` via `--attach`.
