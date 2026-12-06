# Receipt: `pfr_qldpc_hw` (Hardware-Aware 2D Quantum LDPC Codes)

```yaml
audit_metadata:
  stem: pfr_qldpc_hw
  author: "Stapleton, M. Drake"
  orcid: "0009-0002-6890-7111"
  lean4:
    file: "proofs/PfrQldpcHw.lean"
    version: "4.36.0"
    theorem_count: 16
    sorry_count: 0
    native_decide_count: 0
    axioms: [propext, Quot.sound]
    broken_model_controls: [neg_ctrl_1_noncommuting_css_refuted, neg_ctrl_2_weight7_exceeds_hw_refuted, neg_ctrl_3_thickness1_impossible_refuted, neg_ctrl_4_zero_logical_witness_refuted, neg_ctrl_5_aod_depth6_insufficient_refuted, neg_ctrl_6_surface_overhead_reversed_refuted]
  gpu_silicon:
    verdict: "FULL_WORKLOAD_GPU_PASS"
    workload_kind: "gemm"
    payload_bytes: 663552
    gemm_shape: "512x192x192_HMMA_16816_F32_BF16"
    xid_delta: 0
    fault: "0x00000000"
    nvidia_mods: 0
    gpu_vs_cpu_parity_diffs: 0
```

## Summary
- **Hardware-Aware 8-Code Catalog:** 5 Bravyi et al. (*Nature* 2024) benchmarks + 3 novel weight-6, degree-6, Thickness-2 biplanar, constant depth-7 AOD codes (`BB(15x6) [[180,8,16]]` 11.38x, `BB(18x6) [[216,12,12]]` 8.00x, `BB(12x9) [[216,8,14]]` 7.26x; distance $d \le d_{\text{wit}}$ certified via 2,000-round `QDistRnd` + verified non-trivial logical witnesses; exhaustive $\binom{180}{15}$ branch-and-bound not executed).
- **Live 48-SM Blackwell GB10 VFIO Silicon:** 9/9 live `HMMA.16816.F32.BF16` launches PASS across `[[180,8,16]]` (`payload_bytes=663552`, `workload_kind=gemm`, `gemm_shape=512x192x192`), `[[144,12,12]]` (`payload_bytes=521216`), and `[[288,12,18]]` (`payload_bytes=1050624`); `POS`/`NEG_1BIT`/`ZERO` controls `diffs=0`, `FULL_WORKLOAD_GPU_PASS`, `XID_DELTA=0`, `fault=0x0`, `nvidia_mods=0`.
- **Capsule (`paper/pfr_qldpc_hw.omp`):** `672 B`, `x0=0x4a7d4e5c70cc21b2`, `root=0x8ff618d54b1d9649`, SHA-256 `9918dc39e5c3a9c61fda151fdf2a20c99167f0f65168360326cc680c2ed187ae` (3-node bit-exact: MacBook, DGX Spark, Pi 5 `hub`).
- **Live Zenodo DOI:** `10.5281/zenodo.24754077` (`https://zenodo.org/records/24754077`, HTTP 200 verified, concept `24754076`, 12 files incl. `verify_qldpc_hw_skeptic.py`, `REPRODUCE.md`, `SHA256SUMS.txt`).
- **Independent Skeptic Verifier:** `experiments/pfr_audits/verify_qldpc_hw_skeptic.py` (`SKEPTIC_PASS` in `14.47 ms`).
