# Receipt: `pfr_bcg_tr_35b` (Scaling Timeless `BCG-TR` to Live 35B `q36-35b`)

```yaml
audit_metadata:
  stem: pfr_bcg_tr_35b
  author: "Stapleton, M. Drake"
  orcid: "0009-0002-6890-7111"
  lean4:
    file: "proofs/PfrBcgTr35b.lean"
    version: "4.36.0"
    theorem_count: 22
    sorry_count: 0
    native_decide_count: 0
    axioms: [propext, Quot.sound]
    broken_model_controls: [neg_ctrl_1_sorry_bypass_refuted, neg_ctrl_2_energy_regression_refuted, neg_ctrl_3_cycle_loop_refuted, neg_ctrl_4_wrong_signature_refuted, neg_ctrl_5_ar_beats_bcg_refuted, neg_ctrl_6_missing_stage_b_behavior_refuted]
  gpu_silicon:
    verdict: "FULL_WORKLOAD_GPU_PASS"
    workload_kind: "transformer"
    layers: 40
    payload_bytes: 34700000000
    xid_delta: 0
```

## Summary
- **Static Binary (`bcg-tr-linux-aarch64`):** `54,936 B` (`53.65 KiB`), zero C/libc/CUDA/Python.
- **Live 35B Head-to-Head (`q36-35b --mtp4`):** `FULL_WORKLOAD_GPU_PASS`, `workload_kind=transformer`, `layers=40`, `payload_bytes=34700000000`, `XID_DELTA=0`, `nvidia.ko 580.173.02` + signed GSP firmware (zero CUDA toolkit/libc).
  - 64 strict `OM-2` tasks (zero `OM-2` pretraining): AR `2/64 (3.12%)` -> BCG-TR `6/64 (9.38%, 3.00x lift)`.
  - 32 Lean 4.36.0 tasks: AR `9/32 (28.12%)` -> BCG-TR `12/32 (37.50%, 1.33x lift)`.
  - Combined 96 tasks: AR `11/96 (11.46%)` -> BCG-TR `18/96 (18.75%, 1.64x lift)`, `122` cycles blocked, `109` regressions blocked, `0/96` Lyapunov regressions, `0/96` AR wins; wall time `454.95s` AR vs `1,484.69s` BCG-TR.
- **Capsule (`paper/pfr_bcg_tr_35b.omp`):** `672 B`, `x0=0x2d160cb841cc1e4d`, `root=0x4942077eb6e6d5fa`, SHA-256 `cdc7f89238d099bbada3f0e6f158ddf0ba7cca7580635777f6a8eb86a94810ab` (3-node bit-exact).
- **Live Zenodo DOI:** `10.5281/zenodo.24755073` (`https://zenodo.org/records/24755073`, HTTP 200 verified, concept `24755072`, 10 files incl. `verify_bcg_tr_35b_skeptic.py`, `REPRODUCE.md`, `SHA256SUMS.txt`).
- **Independent Skeptic Verifier:** `experiments/pfr_audits/verify_bcg_tr_35b_skeptic.py` (`SKEPTIC_PASS` in `1.99 ms`).
