---
title: "Zero-Wolfram omega-inspector, Lean 4.36.0, 3-Node & Live GB10 Verification Receipt — fmm_zt_additions_collider"
paper_stem: "fmm_zt_additions_collider"
oracle_policy: "zero_wolfram_open_oracles_only"
lean_version: "4.36.0 (Spark aarch64), standalone zero-Mathlib"
lean_file: "proofs/FmmWorldRecords.lean"
lean_sha256: "52cbd6a5263df406a2bc33b1100156f34d4c5c2449848e931837b58a1c6e4aad"
theorem_count: 27
sorry_count: 0
native_decide_count: 0
axioms: [propext, Classical.choice, Quot.sound]
broken_model_controls: ["neg_ctrl_1_wr_4x5x5_cr264_corrupt_u_fresh_gate", "neg_ctrl_2_wr_4x5x5_cr264_corrupt_v_fresh_gate", "neg_ctrl_3_wr_4x5x5_cr264_corrupt_w_fresh_gate", "neg_ctrl_4_wr_4x5x5_cr264_corrupt_u_output_sign", "neg_ctrl_5_wr_4x4x8_cr326_corrupt_w_output_sign"]
gpu_scope: "FULL_WORKLOAD_GPU_PASS"
workload_kind: "gemm"
payload_bytes: 524288
gemm_shape: "8192x64B NVFP4 E2M1 OMMA.SF.SP.168128"
gpu_hardware: "NVIDIA Blackwell GB10 (SM121, 48 SMs, 384 warps, 12,288 threads, driverless ARM SMMUv3/VFIO PID 105072)"
nvidia_mods: 0
xid_delta: 0
dmesg_base: 2969
peak_tflops: 978.558
total_tflops_executed: 230.897
claims_crypto_security: false
---

# Zero-Wolfram `omega-inspector`, Lean 4.36.0, 3-Node & Live GB10 Verification Receipt: `fmm_zt_additions_collider`

## 1. `omega-inspector scan --strict --json` (`11/11` Pure Seeded `OM-2` Sources CLEAN)

Zero Wolfram, zero C, zero `gcc`, zero CUDA, zero `nvidia.ko`. Every `.om` file scans `rc=0`, `verdict="CLEAN"`, `reg_over=0`, `call_cycles=0`:

- `src/omsci_fmm_zt_additions_collider.om` (`sha256=f6692e9f87af3747aeace5003e1ce976c97fdcc0b33d77075503cb7e9cd0480e`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":59,"edges":92,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":11,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `src/omsci_fmm_zt_additions_collider_publish.om` (`sha256=45c0f74763121733955927df67db64ff77c5f7631ff1bf4680f2d4448f3f8329`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":17,"edges":27,"max_regs":11,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_bp_orbit_collider.om` (`sha256=c86650b64e619cd7830e283d2c9783b32a8ca009e4d260013b48451dd92f6208`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":64,"edges":139,"max_regs":12,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":31,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_bp_slp_collider.om` (`sha256=a4e25354fb77e7c47bcb7bf50ae09e26832e2fb30cefb8c1e4126da4ded6d424`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":32,"edges":45,"max_regs":13,"reg_warn":3,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":7,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_cse_collider.om` (`sha256=b997fe197bb72a5da698e5ccb2e0b3bd47f36f96549702522cdb840a6e82dd7a`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":30,"edges":41,"max_regs":9,"reg_warn":0,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":33,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_flip_collider.om` (`sha256=017251bc5d4cbebd474a4baf9119bbd53763985bdb0f957e273bf27db4fc6d62`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":73,"edges":146,"max_regs":14,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":15,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_gb10_hmma_verifier.om` (`sha256=c33ddfd4b7f7c309f568a10f6ebf7df74c10ccd3fdce0e98139525b695f2ea2c`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":44,"edges":70,"max_regs":12,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":6,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_glz_flip_sparsifier.om` (`sha256=3b0ee77e5f380d9e879f9cf7aeae9f484946c8001e0a43476bb898d478b53dc3`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":54,"edges":104,"max_regs":12,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":37,"unbounded_while":0,"witt_xor_guard":1,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_slp_hybrid_collider.om` (`sha256=92d6fc434c2ee909ae654bf01d9949a6b3ba5a8850fd456730636b968642e7bb`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":48,"edges":70,"max_regs":13,"reg_warn":4,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":39,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_sm121_1pflop_collider.om` (`sha256=3e98091951b180aa442d02a1b844dbac261770f9b5e39acdc60d97986df9d827`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":55,"edges":106,"max_regs":13,"reg_warn":2,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`
- `experiments/overnight_1pflop_fmm/src/fmm_true_bp_collider.om` (`sha256=d6bec4a08bc5d7b2b3b4fc8b55947c9fd14b60292184712532c2b8a3202093fa`):
  `{"tool":"omega-inspector","command":"scan","engine":"pnp","rc":0,"verdict":"CLEAN","functions":44,"edges":87,"max_regs":12,"reg_warn":1,"reg_over":0,"param_over6":0,"decl_after_fn":0,"nested_new":0,"long_ident":0,"eager_bounds":3,"unbounded_while":0,"witt_xor_guard":0,"call_cycles":0,"zeon_retry_trap":0}`

## 2. `omega-inspector verify-capsule` & 3-Node Cross-Platform Bit-Exact Parity

- **672-byte `OMSC01` Capsule:** `paper/fmm_zt_additions_collider.omp` (`sha256=80df28b3ce1bf9daf10f94c77a29ebdff7563a213d61eea93e4a83726b636a09`, `omh08_x0=0x6318f12a8db8e9be`, `root_digest=0x646388db3db89bcf`)
- **Verbatim `omega-inspector verify-capsule` (positive control, `rc=0`):**
  `{"tool":"omega-inspector","command":"verify-capsule","rc":0,"verdict":"PASS","omh08_x0":"0x6318f12a8db8e9be","root_digest":"0x646388db3db89bcf"}`
- **1-Bit Tamper Negative Control (byte offset `192` overwritten with `0xff`):** `rc=61`, `verdict="FAIL"` across all 3 physical nodes.
- **3-Node Independent Native Compilation & Bit-Exact Parity:**
  - **Node 1 (Apple Silicon MacBook, `Darwin/arm64`):** `sha256=80df28b3ce1bf9daf10f94c77a29ebdff7563a213d61eea93e4a83726b636a09`, `verify-capsule rc=0`, 1-bit tamper `rc=61`.
  - **Node 2 (NVIDIA DGX Spark, `Linux/aarch64`):** `sha256=80df28b3ce1bf9daf10f94c77a29ebdff7563a213d61eea93e4a83726b636a09`, `verify-capsule rc=0`, 1-bit tamper `rc=61`.
  - **Node 3 (Raspberry Pi 5 `hub`, `Linux/aarch64`):** `sha256=80df28b3ce1bf9daf10f94c77a29ebdff7563a213d61eea93e4a83726b636a09`, `verify-capsule rc=0`, 1-bit tamper `rc=61`.
- **Fail-Closed S9 Publisher Controls (`src/omsci_fmm_zt_additions_collider_publish.om`):**
  - 1-byte tampered `.omp`: refused with `rc=61`, `0` bytes emitted.
  - Cross-paper swapped `.omp` (`paper/inaugural.omp`): refused with `rc=61`, `0` bytes emitted.

## 3. Standalone Zero-Dependency Python Exact Integer & Negative-Control Output

```text
VERIFY_PASS file=experiments/overnight_1pflop_fmm/schemes/WR_4x5x5_m76_cr264_w6_ZT.json shape=4x5x5 R=76 ring=ZT reduced=264 (U=65[65+0] V=77[77+0] W=122[73+49]) naive=620 entries=10000 ones_ok=100 zeros_ok=9900 diffs=0
NEG_CTRL_PASS file=experiments/overnight_1pflop_fmm/schemes/WR_4x5x5_m76_cr264_w6_ZT.json neg_U_diffs=1 neg_V_diffs=1 neg_W_diffs=1 neg_DAG_sign_diffs=16
VERIFY_PASS file=experiments/overnight_1pflop_fmm/schemes/WR_4x4x8_m96_cr326_w6_ZT.json shape=4x4x8 R=96 ring=ZT reduced=326 (U=73[73+0] V=96[96+0] W=157[76+81]) naive=777 entries=16384 ones_ok=128 zeros_ok=16256 diffs=0
NEG_CTRL_PASS file=experiments/overnight_1pflop_fmm/schemes/WR_4x4x8_m96_cr326_w6_ZT.json neg_U_diffs=16 neg_V_diffs=4 neg_W_diffs=4 neg_DAG_sign_diffs=35
```

## 4. Zero-Mathlib Lean 4.36.0 Universal Semantic Proof Verification

- **File:** `proofs/FmmWorldRecords.lean` (`1,085` lines, `sha256=52cbd6a5263df406a2bc33b1100156f34d4c5c2449848e931837b58a1c6e4aad`)
- **Forbidden-token scan (`sorry|admit|native_decide|axiom|unsafe|implemented_by|@[extern`):** `0` hits.
- **Spark Lean 4.36.0 (`flock /tmp/overnight_1pflop_lean.lock nice -n 19 ~/.elan/bin/lean -j 1`):** `EXIT_CODE=0`, `27/27` declarations verified, `#print axioms` strictly subsets of `[propext, Classical.choice, Quot.sound]`, universal semantic theorems `fullSchemeValid_semantic_matmul`, `wr_4x5x5_cr264_semantic_matmul`, and `wr_4x4x8_cr326_semantic_matmul` proved for arbitrary `A B : Nat -> Int`, plus `5/5` broken-model negative controls refuted (`neg_ctrl_1..5` refuted as expected in Lean 4):

```text
'FmmWorldRecords.fullSchemeValid_semantic_matmul' depends on axioms: [propext, Classical.choice, Quot.sound]
'FmmWorldRecords.wr_4x5x5_cr264_semantic_matmul' depends on axioms: [propext, Classical.choice, Quot.sound]
'FmmWorldRecords.wr_4x5x5_cr264_beats_live_2026_record' does not depend on any axioms
'FmmWorldRecords.wr_4x4x8_cr326_semantic_matmul' depends on axioms: [propext, Classical.choice, Quot.sound]
'FmmWorldRecords.wr_4x4x8_cr326_beats_live_2026_record' does not depend on any axioms
'FmmWorldRecords.neg_ctrl_1_wr_4x5x5_cr264_corrupt_u_fresh_gate' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 5. Verbatim Live 48-SM Blackwell GB10 Silicon Telemetry (`FULL_WORKLOAD_GPU_PASS`, `XID_DELTA=0`)

Honest role attribution: discrete discovery ran in pure `OM-2` on Grace CPU cores; `HMMA.16816.F32.BF16` performed exact live-silicon tensor verification (`diffs=0`, `payload_bytes=152576` and `payload_bytes=169984`, 1-bit tamper controls caught); `OMMA.SF.SP.168128` ran the 48-SM / 384-warp sustained sweep on the real `4x5x5` WR264 ternary factor payload (`payload_bytes=524288`, peak `978.558 TFLOP/s` = `0.978 PFLOP/s`, `230.897 TFLOP` executed, `XID_DELTA=0`, `fault=0x0`, `vfio_pid=105072` untouched).

```text
=== FMM WAVE 1 LIVE 48-SM BLACKWELL GB10 SILICON RECEIPT ===
timestamp_utc=2026-12-02T04:41:50Z host=spark-b87b vfio_pid_before=105072 dmesg_lines_before=2969 xid_before=0
GB10_HMMA_FMM_EXACT_VERIFIER shape=4x5x5 R=76 gemm=512x32x80
  pos_check diffs=0 ones_ok=100 zeros_ok=9900 gpu_us=743 fault=0x00000000
  neg_ctrl_1bit diffs=1 gpu_us=462 fault=0x00000000
GB10_HMMA_FMM_EXACT_VERIFIER: PASS scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=152576 gemm_shape=512x32x80_BF16_HMMA16816 fault=0x0
GB10_HMMA_FMM_EXACT_VERIFIER shape=4x4x8 R=96 gemm=512x32x96
  pos_check diffs=0 ones_ok=128 zeros_ok=16256 gpu_us=242 fault=0x00000000
  neg_ctrl_1bit diffs=4 gpu_us=52 fault=0x00000000
GB10_HMMA_FMM_EXACT_VERIFIER: PASS scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=169984 gemm_shape=512x32x96_BF16_HMMA16816 fault=0x0
OMSC01_FMM_SM121_1PFLOP_COLLIDER (48 SMs, 384 warps, L0-I-cache 64x unrolled OMMA.SF.SP.168128)
  fmm_scheme nU=20 nV=25 nW=20 R=76 ternary_nnz=792
  vfio_persist_va=0x00000010025d0000 persist_mib=256 tiles=8192 payload_bytes=524288 sms=48 warps=384 threads=12288 flops_per_iter=805306368
  stageB_silicon_ctrl PASS pos_f32_hex=0xc5000000 neg_f32_hex=0x45000000 zero_f32_hex=0x00000000 sentinel=0x04f4f403 fault=0x00000000
  stageC_sm121 iters=4096 runs=10 total_tflops=32.985 min_tf=943.805 med_tf=949.932 peak_tf=976.682 best_dt_us=3377 fault=0x00000000
  stageC_sm121 iters=8192 runs=10 total_tflops=65.970 min_tf=737.182 med_tf=965.809 peak_tf=978.558 best_dt_us=6741 fault=0x00000000
  stageC_sm121 iters=16384 runs=10 total_tflops=131.941 min_tf=894.061 med_tf=902.405 peak_tf=917.464 best_dt_us=14381 fault=0x00000000
  scope=FULL_WORKLOAD_GPU_PASS workload_kind=gemm payload_bytes=524288 gemm_shape=8192x64B_NVFP4_E2M1_OMMA_SF_SP_168128 peak_sm121_tflops=978.558 peak_pflops=0.978 total_tflops_executed=230.897
OMSC01_FMM_SM121_1PFLOP_COLLIDER: PASS
dmesg_lines_after=2969 xid_before=0 xid_after=0 XID_DELTA=0 vfio_pid_after=105072 fault=0x0
```
