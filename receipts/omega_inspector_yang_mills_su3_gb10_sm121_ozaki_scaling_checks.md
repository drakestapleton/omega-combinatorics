# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_gb10_sm121_ozaki_scaling`

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **Execution Scope:** Pure seeded `OM-2` (`omc`, zero C/gcc/CUDA/nvidia.ko/Python/Wolfram) on Apple Silicon MacBook (`a64macos`), DGX Spark Grace ARM64 CPU + 48-SM Blackwell GB10 (`SM121`, `HMMA.16816.F32.BF16`, `FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=39124992`, `gemm_shape=3072x3072x112`, `XID_DELTA=0`, `NVIDIA_MODS=0`, `fault=0x00000000`, `PID_PRE=137194 == PID_POST=137194`), and Raspberry Pi 5 `hub` (`aarch64`).

## 1. Static `omega-inspector scan --strict` Checks (`5/5` Pure-`OM-2` Files CLEAN)
- `src/omsci_yang_mills_su3_gb10_sm121_ozaki_scaling.om` (`db99615c466890d4b4748721bcf2d4aa7f159fdb7779ec5a39c6c76917d392b0`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=34`, `edges=57`, `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_gb10_sm121_ozaki_scaling_publish.om` (`657cb8cf85eaa88fbaf505e441b0312f838dca974c0b6f343ccf6b8e78ade606`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_gb10_sm121_gpu_engine.om` (`04c49d99dd2b5fe9b1963ba71ec0c2dd2e30bf4ef25112eb85c9110b0e777384`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=120`, `edges=230`, `max_regs=12`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_gb10_rg_peierls.om` (`9340e7dd245ce04f2782d77963151320ac489633cb5921516f89b53b9e931248`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=138`, `edges=254`, `max_regs=15`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_gb10_scaling_16.om` (`5a3dd6390915b70ec5b158b835b18f48d50f89ff0109c5ea7f361be0295192bd`): `rc=0`, `scan=CLEAN` (`PASS`), `functions=116`, `edges=226`, `max_regs=13`, `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_gb10_sm121_ozaki_scaling.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `906fabf14c06bab59eb5b2ff0302b1f606ad738d1f3fda8703c14a8aca17529a`
  - `omh08_x0 = 0x1f6a88909fe54993`, `root_digest = 0x13b0013a8ef52346`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, zero bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_gb10_sm121_ozaki_scaling.om` `.out`: `75c51a250f808d3d823f1ca0c9b6e3aba85e671e1f4d073fd192bc00cb20e705` (`3/3` identical)
- **Live 48-SM GB10 Silicon Hardware Receipt:**
  - `receipts/yang_mills_su3_gb10_sm121_track4_receipt.md` (`a3958e689c1654e932490752332ac4b2a622c3d012f131c197392e3b911e5a80`, `12/12` `FULL_WORKLOAD_GPU_PASS`, `XID_DELTA=0`, `omega-receipt-lint`: `0` errors)

## 3. Verbatim Lean 4 `#print axioms` Log (`19/19` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 10/10 PASS`, `negative_controls: 10`, proving non-vacuity): `neg_ctrl_01_ozaki_missing_cross_term`, `neg_ctrl_02_nonunitary_trace_violates_bound`, `neg_ctrl_03_cached_slice_below_30gib`, `neg_ctrl_04_vram_overlap_collision`, `neg_ctrl_05_microkernel_512b_fails_full_workload`, `neg_ctrl_06_raw_bf16_fails_fp32_parity_gate`, `neg_ctrl_07_anti_contraction_rg_fails`, `neg_ctrl_08_nonlocal_blowup_fails_ceiling`, `neg_ctrl_09_anti_peierls_tail_fails`, and `neg_ctrl_10_zero_gap_scaling_fails`.

Verified on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/YangMillsSu3Gb10Sm121ScalingLaw.lean`, SHA-256 `5a2df33d68bbbc3ae256ed3c026f60a43350b179d1fc7d655fa1998623a63ee8`, `387` lines, `19/19` = `9` pos + `10` `neg_ctrl_*`, `8/19` strictly zero-axiom `[]`, `5/19` `[propext]`, `5/19` `[propext, Quot.sound]`, `1/19` `[propext, Classical.choice, Quot.sound]`, `0` errors, `0` warnings):

```text
'YangMillsSu3Gb10Sm121ScalingLaw.ozaki3_exact_algebraic_decomposition' depends on axioms: [propext, Quot.sound]
'YangMillsSu3Gb10Sm121ScalingLaw.ozaki3_list_dot_exact' depends on axioms: [propext, Quot.sound]
'YangMillsSu3Gb10Sm121ScalingLaw.su3_trace_isometry_and_defect_nonneg' depends on axioms: [propext, Quot.sound]
'YangMillsSu3Gb10Sm121ScalingLaw.su3_peierls_defect_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3Gb10Sm121ScalingLaw.gb10_sm121_v5_geometry_and_scope_safe' does not depend on any axioms
'YangMillsSu3Gb10Sm121ScalingLaw.live_sm121_ozaki3_parity_beats_raw_bf16' does not depend on any axioms
'YangMillsSu3Gb10Sm121ScalingLaw.live_32_balaban_rg_contraction_and_nonlocal_bound' depends on axioms: [propext]
'YangMillsSu3Gb10Sm121ScalingLaw.live_50m_peierls_defect_tail_suppression' depends on axioms: [propext]
'YangMillsSu3Gb10Sm121ScalingLaw.live_16_continuum_scaling_and_thermodynamic_limit' depends on axioms: [propext]
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_01_ozaki_missing_cross_term' depends on axioms: [propext, Quot.sound]
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_02_nonunitary_trace_violates_bound' depends on axioms: [propext, Quot.sound]
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_03_cached_slice_below_30gib' does not depend on any axioms
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_04_vram_overlap_collision' does not depend on any axioms
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_05_microkernel_512b_fails_full_workload' does not depend on any axioms
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_06_raw_bf16_fails_fp32_parity_gate' does not depend on any axioms
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_07_anti_contraction_rg_fails' depends on axioms: [propext]
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_08_nonlocal_blowup_fails_ceiling' does not depend on any axioms
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_09_anti_peierls_tail_fails' depends on axioms: [propext]
'YangMillsSu3Gb10Sm121ScalingLaw.neg_ctrl_10_zero_gap_scaling_fails' does not depend on any axioms
```
