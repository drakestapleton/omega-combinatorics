# Paper #295 Verification Receipt: Zero-CUDA Pure-Omega SM121 Fused Structured FMM Kernel Suite (Offline Disassembly, 512-Thread ISA/Hazard Verifier & Zero-Choice Lean 4.36.0)

- **Paper ID:** `#295` (`gb10_sm121_ozaki_rns_fused_fmm_lean4`)
- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`)
- **Live Zenodo DOI:** `10.5281/zenodo.24805125` (`https://zenodo.org/records/24805125`, HTTP `200 OK`; Concept DOI `10.5281/zenodo.24805124`)
- **GPU Scope:** `NOT_RUN` (`BLOCKED_HARDWARE`: offline `nvdisasm 13.0.85` disassembly, 512-thread binary ISA/hazard verification, Lean 4.36.0 proofs, and 3-node `OMSC01` capsules all PASS on CPU targets; live 48-SM VFIO execution of the fixed kernels was not run due to channel `0xcec0` `post_tv=2`, zero `grub-reboot` issued, `nvidia_mods=0`, `XID_DELTA=0`; see companion Papers #277 `https://zenodo.org/records/24793763` and #283 `https://zenodo.org/records/24802118` for live tensor-core benchmarks of companion ring-valid FMM schemes).

## 1. Zero-Choice Lean 4.36.0 Formalization Audit (`proofs/GB10SM121FusedFmmVerify.lean`)
- **File SHA-256:** `6191c7dcec010c9c43496e7de6e79002d4a13a1fb97302d2280953fffab75879` (`245` lines, standalone zero-Mathlib, zero `Classical.choice`)
- **Verification:** DGX Spark Lean 4.36.0 (`SPARK_LEAN_RC=0`) and MacBook Lean 4.32.2 (`MAC_LEAN_RC=0`), `0` errors, `0` warnings
- `public_theorems: 28`
- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 11` (`neg_ctrl_old_cw_stb1_invalid`, `neg_ctrl_old_isetp_opex_invalid`, `neg_ctrl_old_isetp_st2_hazard`, `neg_ctrl_partial_wait_missing_b0`, `neg_ctrl_old_hmma_st14_invalid`, `neg_ctrl_unpadded_159_invalid`, `neg_ctrl_smem_overrun`, `neg_ctrl_old_64m_arena_overlaps_q36`, `neg_ctrl_st2_breaks_nonsymmetric`, `neg_ctrl_ut2_drop_m2_breaks_offdiag`, `neg_ctrl_rns_k2048_fp32_overflow`)
- `negative_controls: 11` (all 11 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves 28 public theorems in zero-Mathlib, zero-Classical.choice Lean 4.36.0: SM121 control-word/barrier/padding/shared-memory encodings, disjoint top-128 MiB VFIO arena non-interference with q36-serve, exact st_2=4, ss_2=5, ut_2=4 identities, OM-Ozaki-FMM 6-of-9 upper-triangle saving, OM-RNS-HMMA exact FP32 envelope, plus 11 broken-model negative controls.`

### `#print axioms` Output (Strictly Standard Core Axioms — Zero `Classical.choice`)
```text
'GB10SM121FusedFmm.cw_stb1_fixed_valid' depends on axioms: [propext]
'GB10SM121FusedFmm.cw_isetp_safe_valid' depends on axioms: [propext]
'GB10SM121FusedFmm.cw_wall_all_valid' depends on axioms: [propext]
'GB10SM121FusedFmm.pad8_159_valid' does not depend on any axioms
'GB10SM121FusedFmm.neg_ctrl_old_isetp_st2_hazard' depends on axioms: [propext]
'GB10SM121FusedFmm.neg_ctrl_partial_wait_missing_b0' depends on axioms: [propext]
'GB10SM121FusedFmm.neg_ctrl_unpadded_159_invalid' does not depend on any axioms
'GB10SM121FusedFmm.top_arena_disjoint_q36' does not depend on any axioms
'GB10SM121FusedFmm.st2_rank4_exact' depends on axioms: [propext, Quot.sound]
'GB10SM121FusedFmm.ss2_rank5_dyadic_scaled_exact' depends on axioms: [propext, Quot.sound]
'GB10SM121FusedFmm.ut2_rank4_exact' does not depend on any axioms
'GB10SM121FusedFmm.neg_ctrl_st2_breaks_nonsymmetric' does not depend on any axioms
'GB10SM121FusedFmm.neg_ctrl_ut2_drop_m2_breaks_offdiag' does not depend on any axioms
'GB10SM121FusedFmm.ozaki3_upper_triangle_save_6_of_9' does not depend on any axioms
'GB10SM121FusedFmm.hmma_rns251_k128_exact_envelope' does not depend on any axioms
'GB10SM121FusedFmm.hmma_rns_4p_modulus_bounds' does not depend on any axioms
'GB10SM121FusedFmm.neg_ctrl_rns_k2048_fp32_overflow' does not depend on any axioms
```

## 2. Pure Seeded `OM-2` Static Scans, 10 `nvdisasm 13.0.85`-Verified Binaries & 3-Node `.omp` Parity
- `src/omsci_gb10_sm121_ozaki_rns_fused_fmm_lean4.om`: `omega-inspector scan --strict` `rc=0 CLEAN` (`functions=44`, `max_regs=11`, `reg_warn=0`, `eager_bounds=0`)
- `src/omsci_gb10_sm121_ozaki_rns_fused_fmm_lean4_publish.om`: `CLEAN` (`max_regs=1`)
- All 6 staged `.om` engines (`om_fmm_gb10_sim.om`, `om_fmm_sm121_enc.om`, `om_fmm_gb10_kernels.om`, `om_fmm_gb10_sass_verify.om`, `om_fmm_gb10_wave4_sim.om`, `om_fmm_gb10_vfio_run.om`): `6/6 CLEAN`.
- **10 `nvdisasm 13.0.85`-verified SM121 binary SHA-256s (`err_lines=0`, `unknown=0`, `5,432` insns, `10/10` 512-thread ISA PASS, `tamper_rc=1`):**
  - `k0_dense_bf16.bin`: `8b7905e26baa1be57378c766a285f39ff08c696fb95e0f66cb4bbc5b6a0f48a7` (`168` insns)
  - `k1_st2_bf16.bin`: `9b56df0895c2e78866d136a66aa285dfadf5ff3563deda4ff7000d1fdb5e45b1` (`600` insns)
  - `k2_ss2_bf16.bin`: `92de64a9b70267b4f516c79d5bbd2c317fb95818e1bf70892bf85c8091a08724` (`824` insns)
  - `k3_ut2_bf16.bin`: `90b98be5d8422746613aaab9ac2796c32c082c17adde0b285d5fac29b93b59db` (`472` insns)
  - `k4_dense_fp32.bin`: `7805f5dfd5259764ee35f4411265ebf96567780bb98d5b4c7e6681c8e108da5e` (`288` insns)
  - `k5_st2_fp32.bin`: `eeaf965d8f59e868a46df4efaed444a6128062a4a8a71db789f165cdcdde5e89` (`984` insns)
  - `k6_ozaki2_st2.bin`: `e2823b5649a09f93edbf2679b48e467bd6d16197ca27d7ca20b7c1fa953a55bb` (`752` insns)
  - `k7_ozaki3_st2.bin`: `e4fea98a75e3895f1faccbdf78521f1a7fde4182bc6218d44252dff640b994e2` (`936` insns)
  - `k8_ozaki3_dense.bin`: `00596b7c4de2674bab2a46f6d22cec0749efba3a4dd0b5cdc83180b497d75068` (`240` insns)
  - `k9_rns251_hmma.bin`: `8b7905e26baa1be57378c766a285f39ff08c696fb95e0f66cb4bbc5b6a0f48a7` (`168` insns)
- **3-Node `.omp` Capsule (`paper/gb10_sm121_ozaki_rns_fused_fmm_lean4.omp`, 672 B):**
  - MacBook `a64macos` ≡ DGX Spark Grace ≡ Pi 5 `hub`: `6936a436fb137e3973bd2e5aac691e884e3de12df038cb0e5fba0e109221e6f0`
  - `TOTAL_SM121_CHECKS=269 MATH_NEG_CTRLS=11 WITNESS_HASH=0x331d76ffed785afc X0=0x9d111b862bb2adb4 ROOT=0xcf34625a9296294d GATES=6/6 PASS`
- **Capsule Integrity & Tamper Check:** `omega-inspector verify-capsule` `rc=0 PASS`; byte-192 tamper `rc=61 FAIL`.
