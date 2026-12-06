# Receipt: `pfr_private_ai_zk` (Verifiable Private AI & Agent Cryptographic Flight Recorder)

```yaml
audit_metadata:
  stem: pfr_private_ai_zk
  author: "Stapleton, M. Drake"
  orcid: "0009-0002-6890-7111"
  rlwe_fhe:
    scheme: "BFV"
    ring_dim_N: 4096
    log2_Q: 108
    depth: 2
    secret_dist: "ternary"
    claims_crypto_security: true
    hes_v1_1_128bit_pass: true
  zk_stark:
    base_field: "Goldilocks"
    field_bits: 64
    extension_degree: 2
    challenge_field: "F_{p^2}"
    fri_queries: 44
    blowup_factor: 16
    pow_grinding_bits: 16
    conjectured_soundness_bits: 128
    proven_johnson_bits: 104
    claims_crypto_security: true
  lean4:
    file: "proofs/PfrPrivateAiZk.lean"
    version: "4.36.0"
    theorem_count: 12
    sorry_count: 0
    native_decide_count: 0
    axioms: [propext, Quot.sound]
    broken_model_controls: [neg_ctrl_1_n2048_depth2_refuted, neg_ctrl_2_log2q_110_refuted, neg_ctrl_3_base_field_stark_refuted, neg_ctrl_4_johnson_sub100_refuted, neg_ctrl_5_unblocked_nonzero_rule_refuted, neg_ctrl_6_tampered_decision_bit_refuted]
  gpu_silicon:
    verdict: "FULL_WORKLOAD_GPU_PASS"
    workload_kind: "gemm"
    payload_bytes: 524288
    gemm_shape: "8192x64B_NVFP4_E2M1_OMMA_SF_SP_168128"
    peak_tflops: 944.688
    xid_delta: 0
    fault: "0x00000000"
    nvidia_mods: 0
    gpu_vs_cpu_parity_diffs: 0
```

## Summary
- **Static binary (`omega-blackbox-zk-linux-arm64`):** `106,600 B` (`104.1 KiB`), zero C/libc/CUDA/OpenSSL/Python.
- **CPU Exact Crypto (3-Node Bit-Exact):** HES v1.1 128-bit RLWE BFV (`N=4096`, `log2(Q)=108 <= 109`, `Depth=2`, `t=257`, `0` mismatches, `51 b` noise budget) + Goldilocks `F_{p^2}` FRI ZK-STARK (`279,360 B` `OMFR01`, `conjectured_soundness_bits=128`, `proven_johnson_bits=104`, `97.5 ms` verify Spark / `112.5-114.7 ms` MacBook) + `5/5` 1-bit tamper controls rejected.
- **Live 48-SM Blackwell GB10 VFIO Silicon:** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=524288`, `gemm_shape=8192x64B_NVFP4_E2M1_OMMA_SF_SP_168128`, `944.688 TFLOPS`, `XID_DELTA=0`, `fault=0x0`, `nvidia_mods=0`, `gpu_vs_cpu_parity_diffs=0`.
- **Capsule (`paper/pfr_private_ai_zk.omp`):** `672 B`, `x0=0x48ce9189a553c78f`, `root=0xea4700f4193527cb`, SHA-256 `45979fc553bbcfcd2d50766c3c560bdd80583909ba239e8c2ddb78f2de9e891e` (3-node bit-exact: MacBook, DGX Spark, Pi 5 `hub`).
- **Live Zenodo DOI:** `10.5281/zenodo.24753714` (`https://zenodo.org/records/24753714`, HTTP 200 verified, concept `24753713`, 10 files incl. `verify_private_ai_zk_skeptic.py`, `REPRODUCE.md`, `SHA256SUMS.txt`).
- **Independent Skeptic Verifier:** `experiments/pfr_audits/verify_private_ai_zk_skeptic.py` (`SKEPTIC_PASS` in `2.28 ms`).
