---
title: "Verification Receipt — Bruhat-Tits CAT(0) Barriers, Sharp mu = 3 Negative-Type Collapse, and Constructive Ultrametric/Tree Contraction in VP != VNP Over Every Field"
paper_stem: "cat0_metric_frontier"
lean_version: "4.33.1 (Mathlib + Palomar comparator + Rust nanoda_bin + landrun) + 4.36.0 / 4.32.2 (standalone zero-Mathlib)"
theorem_count: 29
sorry_count: 0
native_decide_count: 0
axioms: [propext, Classical.choice, Quot.sound]
broken_model_controls: ["neg_ctrl_rank_mt3_violates_negType", "neg_ctrl_two_hub_tree_beats_3_2", "neg_ctrl_bt_rank_metric_escapes_contracting", "neg_ctrl_rank_metric_mat2_is_neg_type", "neg_ctrl_rank_metric_mat3_fails_neg_type", "neg_ctrl_two_hub_tree_escapes_hilbert_3_2", "neg_ctrl_flat_square_fails_zero_hyperbolic", "neg_ctrl_cat_neg_kappa_refutes_flat_square", "neg_ctrl_star_tree_cannot_exceed_3_2_mat2", "neg_ctrl_wrong_bt_sign_fails_diagonalization"]
gpu_scope: "FULL_WORKLOAD_GPU_PASS"
workload_kind: "gemm"
payload_bytes: 524288
gemm_shape: "8192x64B NVFP4 E2M1 OMMA.SF.SP.168128"
gpu_hardware: "NVIDIA Blackwell GB10 (SM121, 48 SMs, 384 warps, 12,288 threads, driverless ARM SMMUv3/VFIO PID 105072)"
nvidia_mods: 0
xid_delta: 0
dmesg_base: 2973
peak_tflops: 982.448
total_tflops_executed: 230.897
nanoda_replay: "PASS (Palomar comparator + lean4export + nanoda_bin + landrun: Your solution is okay!)"
---

# Verification Receipt — Bruhat–Tits `CAT(0)` Barriers, Sharp `μ = 3` Negative-Type Collapse, and Constructive Ultrametric/Tree Contraction in `VP ≠ VNP Over Every Field`

- **3-Node Bit-Exact `OMSC01` Capsule:** `paper/cat0_metric_frontier.omp` (`672`-byte capsule, `omh08_x0=0x3cc99e769e71cd44`, `root_digest=0x7d8f240f6cc19c48`, SHA-256 `2b371efd5637eb64811e9b77dca1850dbc68e8683d99eb58a6421f39ca0b7e4a` bit-identical across MacBook Apple Silicon, DGX Spark Grace ARM64, and Raspberry Pi 5 `hub` ARM64; `omega-inspector verify-capsule --json`: `rc=0, verdict=PASS`; evidence in `experiments/cat0_metric_frontier/three_node_om2_parity.txt`).
- **Palomar `comparator` + Rust `nanoda_bin` + `landrun` Replay:** `experiments/cat0_metric_frontier/Cat0Challenge.lean` / `Cat0Solution.lean` (`8/8` exported theorems built in Lean `4.33.1`, `9,027` jobs, accepted by both Lean default kernel and independent Rust `nanoda_bin` inside `landrun` with `Your solution is okay!`; evidence in `experiments/cat0_metric_frontier/spark_cat0_nanoda_comparator.txt`).
- **Standalone Lean 4 Dual-Version Proof:** `proofs/VpVnpCat0ContractionLaw.lean` (`21` theorems, `8` `neg_ctrl_*` broken-model negative controls, `0 sorry`, `0 native_decide`, zero warnings on both Lean `4.32.2` MacBook and Lean `4.36.0` Spark; evidence in `experiments/cat0_metric_frontier/mac_lean_check.txt` and `spark_lean_check.txt`).
- **Wolfram Symbolic Audit:** `receipts/wolfram_cat0_mat_contraction.md`.

## Four Machine-Checked Pillars & Verification Matrix

| Pillar / Engine | Theorem / Metric | Verifier Stack | Verdict |
|---|---|---|---|
| **Pillar 1 (Universal Bruhat–Tits `CAT(0)` No-Go)** | Unimodular block diagonalization over any local field (`bruhat_tits_unimodular_block`, `bruhat_tits_cartan_norm_sq`), realizing $d_{\mathrm{BT}} = \sqrt{2\operatorname{rk}_{\mathbb{F}_2}(A-B)}$ in $\mathcal{B}(\mathrm{SL}_{2\mu}(\mathbb{F}_2((t))))$ for all $\mu \ge 1$; `24` maximal $K_4$ cliques and `1,820` Berg–Nikolaev quadruples at $\mu=2$ | Lean `4.36.0` + `4.32.2` + Wolfram + pure-`OM-2` | **PASS** |
| **Pillar 2 (Sharp `μ = 3` Negative-Type, `R`-Tree, and `CAT(-κ)` Collapse)** | Explicit balanced rank-2 character $\chi_2(A) = (-1)^{A_{00}+A_{11}}$ on $\mathrm{Mat}_3(\mathbb{F}_2)$ gives $512(1 - 10\sqrt{2} + 8\sqrt{3}) > 0$ ($49 < 768$); proves `negType3_forces_contracting_and_upgrade`, `tree3_forces_contracting_and_upgrade`, `catNegKappa3_forces_contracting_and_upgrade`, and `neg_ctrl_rank_mt3_violates_negType` | Lean `4.33.1` + Palomar `comparator` + Rust `nanoda_bin` + `landrun` (`9,027` jobs) | **PASS (`Your solution is okay!`)** |
| **Pillar 3 (Constructive `μ = 2` Ultrametric & Star-Tree Contraction)** | Constructive Timan–Vestfrid/Lemin finite ultrametric Euclidean embedding (`finite_ultrametric_embeds_euclidean`), `ultrametric2_contracts_and_upgrades`, `starTree2_contracts_and_upgrades` ($P+N$ SOS over all `256` pairs) | Lean `4.33.1` + `nanoda_bin` + standalone Lean `4.36.0` | **PASS (`Your solution is okay!`)** |
| **Pillar 4 (Sharp 2-Hub `R`-Tree Counterexample)** | Explicit 5-edge 2-hub `R`-tree on $\mathrm{Mat}_2(\mathbb{F}_2)$ satisfies exact Buneman $0$-hyperbolicity across all `1,820` quadruples with $D(2)^2/D(1)^2 = 124/77 > 3/2$ (`neg_ctrl_two_hub_tree_beats_3_2`, `two_hub_rtree_mat2_exact_124_over_77`) | Lean `4.33.1` + `nanoda_bin` + standalone Lean `4.36.0` | **PASS (`Your solution is okay!`)** |
| **Pure-`OM-2` 3-Node Verifier & Fail-Closed Publisher** | `src/omsci_cat0_mat_contraction.om` (`omega-inspector` `CLEAN`, `max_regs=12`, `reg_over=0`, `rc=61`/`rc=64` controls) and `src/omsci_cat0_mat_contraction_publish.om` (`CLEAN`, `max_regs=11`, `reg_over=0`, 1-bit tamper `rc=61`, solo-author `I`/`my`/`me`, `tectonic` `OVERFULL_HBOX: 0`) | MacBook `a64macos` + DGX Spark `aarch64` + Pi 5 `hub` `aarch64` | **3-NODE BIT-EXACT** |
| **Live GB10 SM121 1-PFLOP Silicon** | `src/omsci_cat0_mat_contraction_sm121_1pflop.om` (`omega-inspector` `CLEAN`, `max_regs=12`, `reg_over=0`): Stage B 3-arm controls (`pos_f32_hex=0x45800000`, `neg_f32_hex=0xc5800000`, `zero_f32_hex=0x00000000`, `sentinel=0x04f4f403`, `fault=0x00000000`), Stage C `48` SMs / `384` warps / `12,288` threads: **`982.448 TFLOP/s` (`0.982 PFLOP/s`) peak**, `230.897 TFLOPs` executed, `nvidia_mods=0`, `XID_DELTA=0` (`DMESG_BASE=2973`) | DGX Spark GB10 VFIO v3 (`PID 105072`, `experiments/cat0_metric_frontier/spark_1pflop_receipt.txt`) | **FULL_WORKLOAD_GPU_PASS** |

## Lean 4 Axiom, GPU Workload Metadata & Broken-Model Negative Controls
- **GPU Full-Workload Metadata:** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=524288`, `gemm_shape=8192x64B NVFP4 E2M1 OMMA.SF.SP.168128`, `48` SMs / `384` warps / `12,288` threads, `peak_tflops=982.448`, `total_tflops_executed=230.897`, `nvidia_mods=0`, `XID_DELTA=0`, `DMESG_BASE=2973`.
- **Lean `4.33.1` + `nanoda` (`Cat0Challenge.lean` / `Cat0Solution.lean`):** `8/8` exported theorems accepted by both Lean `4.33.1` (`9,027` jobs) and independent Rust `nanoda_bin` inside `landrun` with strictly standard core axioms `[propext, Classical.choice, Quot.sound]`, `0 sorry`, `0 native_decide`.
- **Standalone Lean `4.36.0` / `4.32.2` (`proofs/VpVnpCat0ContractionLaw.lean`):** `21` theorems (`8` `neg_ctrl_*`), `0 sorry`, `0 native_decide`, strictly standard core axioms `[propext, Classical.choice, Quot.sound]`.
- **Broken-Model Negative Controls (`10/10` refuted as expected in Lean 4):** `neg_ctrl_rank_mt3_violates_negType`, `neg_ctrl_two_hub_tree_beats_3_2`, `neg_ctrl_bt_rank_metric_escapes_contracting`, `neg_ctrl_rank_metric_mat2_is_neg_type`, `neg_ctrl_rank_metric_mat3_fails_neg_type`, `neg_ctrl_two_hub_tree_escapes_hilbert_3_2`, `neg_ctrl_flat_square_fails_zero_hyperbolic`, `neg_ctrl_cat_neg_kappa_refutes_flat_square`, `neg_ctrl_star_tree_cannot_exceed_3_2_mat2`, `neg_ctrl_wrong_bt_sign_fails_diagonalization`.
