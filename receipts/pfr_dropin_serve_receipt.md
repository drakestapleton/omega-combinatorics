# Receipt: `pfr_dropin_serve` (Sub-Megabyte Drop-In Zero-CUDA OpenAI Inference Binary)

```yaml
audit_metadata:
  stem: pfr_dropin_serve
  author: "Stapleton, M. Drake"
  orcid: "0009-0002-6890-7111"
  lean4:
    file: "proofs/PfrDropinServe.lean"
    version: "4.36.0"
    theorem_count: 15
    sorry_count: 0
    native_decide_count: 0
    axioms: [propext, Classical.choice, Quot.sound]
    broken_model_controls: [neg_ctrl_1_over_1mib_refuted, neg_ctrl_2_ratio_under_900x_refuted, neg_ctrl_3_ratio_under_9000x_refuted, neg_ctrl_4_coherence_u4_low_refuted, neg_ctrl_5_xid_nonzero_refuted, neg_ctrl_6_dynamic_elf_refuted]
  gpu_silicon:
    verdict: "FULL_WORKLOAD_GPU_PASS"
    workload_kind: "transformer"
    layers: 40
    payload_bytes: 34700000000
    xid_delta: 0
```

## Summary
- **Static Binary (`q36-serve-linux-aarch64`):** `960,308 B` (`0.916 MiB` < 1 MiB), SHA-256 `c6bc96b9706390278454fd2990ccbe734816a738031ccec075052fa9b7797806`, zero CUDA toolkit/nvcc/cuBLAS/libc, speaks directly to `nvidia.ko 580.173.02` + signed GSP firmware via `/dev/nvidia*` `ioctl` ("No CUDA != no driver").
- **Live 4-Arm GB10 H2H (`Qwen/Qwen3.6-35B-A3B`):** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=transformer`, `layers=40`, `payload_bytes=34700000000`, `XID_DELTA=0` across all 4 sequential exclusive `spark-window` leases:
  - Arm A1 (`q36-serve --mtp4`, `0.916 MiB`): `58.55-66.64 tok/s` E2E (`60.10-68.68` decode, `71.75` peak, `5/5` `u4 >= 0.979`, `66.69s` load, `28.25 GiB` mem, `5,349 J` incremental energy).
  - Arm B (`llama.cpp` CUDA 13 SM121, `865.24 MiB`, `944.8x` larger): `55.24-68.29 tok/s` E2E, `25.28s` mmap GGUF load, `21.66 GiB` mem, `8,076 J`.
  - Arm C (`vLLM 0.34.0`, `8.73 GiB`, `9,762.1x` larger): `47.34-51.95 tok/s` E2E, `233.55s` load, `102.29 GiB` mem.
  - Arm A2 (`q36-serve --fp8`, `0.916 MiB`): `43.41-48.38 tok/s` decode (honest boundaries: 2K prefill `45.4s`, `short_prose u4=0.686 < 0.80`).
- **Capsule (`paper/pfr_dropin_serve.omp`):** `672 B`, `x0=0xa290380df58e6cb3`, `root=0x4c6efaee5307cedb`, SHA-256 `06dfd83c8955b0a4325d1f4ba895b9ef2f2be53826e1c70c01426a5cbe693d5d` (3-node bit-exact).
- **Live Zenodo DOI:** `10.5281/zenodo.24755672` (`https://zenodo.org/records/24755672`, HTTP 200 verified, concept `24755671`, 9 files incl. `verify_dropin_serve_skeptic.py`, `REPRODUCE.md`, `SHA256SUMS.txt`).
- **Independent Skeptic Verifier:** `experiments/pfr_audits/verify_dropin_serve_skeptic.py` (`SKEPTIC_PASS` in `2.66 ms`).
