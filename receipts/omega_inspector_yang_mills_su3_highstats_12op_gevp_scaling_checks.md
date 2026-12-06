# Omega Inspector & Independent Audit Receipt — `yang_mills_su3_highstats_12op_gevp_scaling`

- **Date:** 2026-12-05
- **Author:** M. Drake Stapleton (`ORCID 0009-0002-6890-7111`, sole human author; AI tooling disclosed via provenance notes)
- **GPU Verification Scope:** `FULL_WORKLOAD_GPU_PASS` `workload_kind=gemm` `payload_bytes=39124992` `gemm_shape=3072x3072x112` on live 48-SM NVIDIA Blackwell GB10 (`SM121`, `HMMA.16816.F32.BF16`, zero CUDA, zero C, zero `nvidia.ko`, VFIO v5 uncached `0x780000000`, `PID_PRE=137194 == PID_POST=137194`, `NVIDIA_MODS=0`, `XID_DELTA=0`, `fault=0x00000000`). Full hardware telemetry in `receipts/yang_mills_su3_wave2_highstats_12op_gevp_receipt.md`.

## 1. Static `omega-inspector scan --strict` Checks (`7/7` Pure-`OM-2` Files CLEAN)
- `src/su3_balaban_12op_highstats.om` (`8980e23cf1ab2ae1e731edde45de5103b3bd4d5c24073005c80824c6d3b22a21`): `rc=0`, `scan=CLEAN` (`PASS`), `max_regs=15`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_wave2_gb10_12op_gpu.om` (`2187e7fe2b95775acc47f16458b796f9548670609c321e8e207f05138bd99be9`): `rc=0`, `scan=CLEAN` (`PASS`), `max_regs=12`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_wave2_pack_grad12.om` (`194be29c21096ba15f9c7f49ec0cee197453c2fb59c775aa5e45cd0022d37c92`): `rc=0`, `scan=CLEAN` (`PASS`), `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_wave2_gevp_scaling_16.om` (`c6505f41db832baa970b7047792fec1d2743ca8227669942e1b0c8c570991fc2`): `rc=0`, `scan=CLEAN` (`PASS`), `max_regs=13`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/su3_wave2_gevp_agg.om` (`ce6cce46f04f2e611b8b77cc61f9966564a2f2c10617111458577f373dffb87f`): `rc=0`, `scan=CLEAN` (`PASS`), `max_regs=12`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_highstats_12op_gevp_scaling.om` (`654ebb71c5fc91d9839f30f591074101136c67524072599e70498c4d8f820e01`): `rc=0`, `scan=CLEAN` (`PASS`), `max_regs=11`, `reg_over=0`, `param_over6=0`, `call_cycles=0`
- `src/omsci_yang_mills_su3_highstats_12op_gevp_scaling_publish.om`: `rc=0`, `scan=CLEAN` (`PASS`), `reg_over=0`, `param_over6=0`, `call_cycles=0`

## 2. 3-Node Bit-Exact `OMSC01` Capsule & Fail-Closed Publisher Verification
- **672-Byte Capsule (`paper/yang_mills_su3_highstats_12op_gevp_scaling.omp`):**
  - MacBook `a64macos` == Spark Grace `aarch64` == Pi 5 `hub` `aarch64`:
  - SHA-256: `24d98b416fc64f39ae72d48757922249c9ac2e01e069bcd58879ff5b1f00f639`
  - `omh08_x0 = 0x228b5c869bf1631f`, `root_digest = 0x6e5b8a8a6023f050`, `MAGIC = b'OMSC01\x01\x00'`
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`
  - External 1-bit tamper on fail-closed publisher `_publish`: `FAIL (rc=61, 0 bytes emitted)`
  - `PLURAL_HITS=0`, `OVERFULL_HBOX=0` (`tectonic`)
- **3-Node Bit-Exact Deterministic Stdout Parity:**
  - `omsci_yang_mills_su3_highstats_12op_gevp_scaling.om` `.out`: `cdc6263ded332511d7683125be79312c39c2b18f646948f8f69a5343dc2454f2` (`3/3` identical)

## 3. Verbatim Dual-Node Lean 4 `#print axioms` Log (`24/24` Declarations, `0 sorry`, `0 native_decide`)

Deliberately broken-model negative controls refuted by the Lean 4 kernel (`broken_model_controls: 14/14 PASS`, `negative_controls: 14`): `neg_ctrl_01_wrong_epp_weights_nonzero_vev`, `neg_ctrl_02_non_psd_correlator_violates_cs`, `neg_ctrl_03_single_wilson_loop_retains_perimeter`, `neg_ctrl_04_single_channel_exceeds_gevp_impossible`, `neg_ctrl_05_inverted_mass_ordering_fails`, `neg_ctrl_06_L32_b570_k3_160cfg_raw12op_outside_604x`, `neg_ctrl_07_L32_b585_k3_160cfg_raw12op_outside_604x`, `neg_ctrl_08_L32_b570_k3_9op_lambda_1_fails`, `neg_ctrl_09_noncontractive_r_eq_1_fails`, `neg_ctrl_10_raw_bf16_fails_12op_parity_gate`, `neg_ctrl_11_microkernel_512b_fails_full_workload`, `neg_ctrl_12_cached_vram_slice_fails_guard`, `neg_ctrl_13_non_monotone_creutz_scaling_fails`, and `neg_ctrl_14_inverted_beta600_ordering_false`.

Verified identically on Spark Grace Lean `4.36.0` and MacBook Lean `4.32.2` (`proofs/YangMillsSu3HighStats12OpGeVpScalingLaw.lean`, SHA-256 `7654d552a52139e795b6fe9a1f5fffaadd2a19498d7df504b836b1f48ce9cc28`, `673` lines, `24/24` = `10` pos + `14` `neg_ctrl_*`, `5/24` zero-axiom `[]`, standard core axioms only, `0` errors, `0` warnings):

```text
'YangMillsSu3HighStats12OpGeVpScalingLaw.gevp_variational_dominates_single_channels' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.cauchy_schwarz_2x2_gram_nonneg' depends on axioms: [propext, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.e_pp_tensor_orthogonality_and_zero_vev' depends on axioms: [propext, Classical.choice, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.creutz_ratio_area_law_exact' depends on axioms: [propext, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.mass_ordering_preserves_continuum_ratios' depends on axioms: [propext, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.live_L32_b570_k3_160cfg_5op_9op_sub604x_and_12op' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.live_L32_b585_k3_160cfg_5op_9op_sub604x_and_12op' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.live_gb10_sm121_4x_160cfg_12op_gram_parity' does not depend on any axioms
'YangMillsSu3HighStats12OpGeVpScalingLaw.live_16_gevp_monotone_scaling_and_variational_dominance' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.live_16_strict_0pp_lt_2pp_ordering_and_continuum_brackets' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_01_wrong_epp_weights_nonzero_vev' depends on axioms: [propext, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_02_non_psd_correlator_violates_cs' depends on axioms: [propext, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_03_single_wilson_loop_retains_perimeter' depends on axioms: [propext, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_04_single_channel_exceeds_gevp_impossible' depends on axioms: [propext, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_05_inverted_mass_ordering_fails' depends on axioms: [propext, Quot.sound]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_06_L32_b570_k3_160cfg_raw12op_outside_604x' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_07_L32_b585_k3_160cfg_raw12op_outside_604x' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_08_L32_b570_k3_9op_lambda_1_fails' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_09_noncontractive_r_eq_1_fails' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_10_raw_bf16_fails_12op_parity_gate' does not depend on any axioms
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_11_microkernel_512b_fails_full_workload' does not depend on any axioms
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_12_cached_vram_slice_fails_guard' does not depend on any axioms
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_13_non_monotone_creutz_scaling_fails' depends on axioms: [propext]
'YangMillsSu3HighStats12OpGeVpScalingLaw.neg_ctrl_14_inverted_beta600_ordering_false' does not depend on any axioms
```
