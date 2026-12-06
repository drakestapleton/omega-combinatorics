# 7-Gate Gold Standard Audit Dossier — Priority 4 (`qldpc-hw`)

- **Track:** Priority 4 — Hardware-Aware 2D Quantum LDPC Codes for Superconducting Biplanar & Neutral-Atom AOD Layouts
- **Package Dir:** `/Users/drakestapleton/workspace/omega-principia/experiments/impact_qldpc_hw/`
- **Auditor:** `verifier` (Hostile-Referee 7-Gate Audit)
- **Verdict:** **PASS (Gates 1–5 & 7 CLEARED; Gate 6 pending `@publisher` manuscript draft)**
- **Standalone Skeptic Verifier:** `/Users/drakestapleton/workspace/omega-principia/experiments/pfr_audits/verify_qldpc_hw_skeptic.py` (`SKEPTIC_PASS` in `14.47 ms`, zero external dependencies, shares zero code with author)

---

## Gate 1 — 2026 Hardware-Aware qLDPC Ground Truth: PASS
- Reproduces all 5 Bravyi et al. (*Nature* 2024) Bivariate Bicycle benchmarks identically: `[[72,12,6]]` (6.00x), `[[90,8,10]]` (8.89x), `[[108,8,10]]` (7.41x), Gross `[[144,12,12]]` (12.00x), Two-Gross `[[288,12,18]]` (13.50x).
- Adds 3 novel hardware-constrained weight-6 / degree-6 / Thickness-2 biplanar / constant depth-7 AOD codes:
  - `BB(15x6) [[180,8,16]]` (**11.38x** surface-code data-qubit reduction, `aod_span=6`)
  - `BB(18x6) [[216,12,12]]` (**8.00x**, `aod_span=3`)
  - `BB(12x9) [[216,8,14]]` (**7.26x**, `aod_span=3`)

## Gate 2 — Independent From-Scratch Witness Verification: PASS
- Independent skeptic verifier `experiments/pfr_audits/verify_qldpc_hw_skeptic.py` executed in `14.47 ms`:
  - `8/8` codes pass exact CSS commutation $H_X H_Z^T = 0 \pmod 2$.
  - `8/8` codes pass exact GF(2) rank identity $k = n - \operatorname{rank}(H_X) - \operatorname{rank}(H_Z)$.
  - `8/8` logical witnesses $v$ pass $\operatorname{wt}(v) = d$, $H_X v = 0 \pmod 2$, AND **$v \notin \operatorname{rowsp}(H_Z)$** (genuinely non-trivial logical operators).
  - `8/8` codes pass check weight $\le 6$ and qubit degree $\le 6$ ($\le 3$ per biplanar layer).
  - `5/5` Matrix Market (`.mtx`) parity-check pairs match JSON exactly; `5/5` Stim (`.stim`) circuits contain `QUBIT_COORDS`, `CX`, and `DETECTOR`.
- Author's `exports/verify_qldpc_hw.py` also passed (`ALL 8/8 VERIFIED in 0.028s`).

## Gate 3 — Lean 4.36.0 Audit on Spark: PASS
- Independently re-verified `/home/drakestapleton/.elan/bin/lean` (Lean 4.36.0) on `lean/QLDPCHardwareCodes.lean`:
  - `rc = 0`, `0` warnings, `0 sorry`, `0 native_decide`, `0` Mathlib, zero custom axioms/unsafe/extern.
  - `16/16` theorems: `13/16` axiom-free `[]`, `3/16` strictly `[propext, Quot.sound]`.
  - `6` universal semantic theorems (`univ_bb_css_commutation`, `univ_bb_weight_bound`, `univ_bb_biplanar_partition`, `univ_circular_ladder_face_closure`, `univ_surface_code_overhead_ratio`, `univ_aod_cnot_depth_seven`), `4` concrete witnesses, and `6/6` formal broken-model refutations (`neg_ctrl_1_*` .. `neg_ctrl_6_*`).

## Gate 4 — Pure-OM-2 & `omega-inspector` + 3-Node `.omp` Parity: PASS
- `4/4` `.om` sources (`qldpc_hw_hunter.om`, `qldpc_exact_dist.om`, `qldpc_gb10_hmma_collider.om`, `qldpc_hw_capsule.om`) pass `omega-inspector scan --strict --json` (`rc=0 CLEAN`, `max_regs <= 12`, `reg_over=0`).
- Zero C/C++/CUDA/Python structural dependencies.
- `out/qldpc_hw.omp`: 672 bytes, SHA-256 `9918dc39e5c3a9c61fda151fdf2a20c99167f0f65168360326cc680c2ed187ae` (3-node bit-identical across MacBook, Spark, Pi 5 `hub`), `verify-capsule rc=0 PASS`, 1-bit tamper `rc=61`.
- `omega-receipt-lint check receipts/QLDPC_HW_RECEIPT.md`: `0` errors, `0` warnings.

## Gate 5 — Live 48-SM Blackwell GB10 Silicon & `BOARD.md` Honesty: PASS
- Genuine domain-coupled `HMMA.16816.F32.BF16` GEMM kernel evaluating 512 simultaneous binary candidate vectors against the actual parity-check matrices $[H_X; H_Z]^T$ of `[[180,8,16]]` (`663,552 B`), `[[144,12,12]]` (`521,216 B`), and `[[288,12,18]]` (`1,050,624 B`) on live GB10 VFIO slice `0x0C000000` (inside PID 105072's 256 MiB persistent pool).
- `9/9` live GPU launches PASS: `POS`, `NEG_1BIT` (`syn_wt=3`), and `ZERO` controls all yield `diffs=0` vs CPU; `scope=FULL_WORKLOAD_GPU_PASS`, `fault=0x00000000`, `nvidia_mods=0`, `XID_DELTA=0`; `BOARD.md` CLAIM/RELEASE logged (`2026-12-02T15:03:53Z`), PID 105072 untouched.

## Gate 7 — Hostile Referee Stress Test & Mandatory Gate 6 Requirements for `@publisher`
1. **Mandatory Distance Epistemic Honesty:** Explicitly state (matching `QLDPC_HW_RECEIPT.md` line 22) that $d$ for the 3 novel codes (`[[180,8,16]]`, `[[216,12,12]]`, `[[216,8,14]]`) is certified as a tight upper bound $d \le d_{\text{wit}}$ via 2,000-round randomized information-set `QDistRnd` with explicit non-trivial logical witnesses ($v \in \ker(H_X) \setminus \operatorname{rowsp}(H_Z)$) verified in Lean 4 and Python, and that exhaustive branch-and-bound enumeration over all $\binom{180}{15}$ subsets was not executed.
2. **Sole-Author Voice & Skeptic Verifier:** Enforce `I`/`my`/`me` (zero `we`/`our`/`us`), `AI Tooling Disclosure`, vector TikZ biplanar/AOD diagram, Standing-vs-Ours table, `OVERFULL_HBOX: 0`, and attach `/Users/drakestapleton/workspace/omega-principia/experiments/pfr_audits/verify_qldpc_hw_skeptic.py` via `--attach`.
