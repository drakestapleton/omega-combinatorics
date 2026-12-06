# `omega-inspector` Audit Receipt — `sieve_erdos_1pflop`

- **Witness Engine:** `src/omsci_sieve_erdos_1pflop.om` (`4db979097342675509e487257372fb532e084b4c066f7d9e99d47ce87e536f3d`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=35`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_sieve_erdos_1pflop_publish.om` (`fbcdcb4c13bc1a70cb2c7e0066a737a002c7f98b431ef4bc413f38988d7bab1b`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=16`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `eager_bounds=0`, `call_cycles=0`, `unbounded_while=0`; `tectonic` PDF compile `OVERFULL_HBOX: 0`, solo-author first-person singular voice clean (`0` hits for `we`/`our`/`us`/`ourselves`).
- **Live 48-SM GB10 Engine:** `src/omsci_sieve_erdos_sm121_1pflop.om` (`e04a7a10e3d684910a958f6fb2bab7a1d7adda498e25093db2642895a3aef302`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=121`, `max_regs=18`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **Phase 1 Live External World-Record Audit & Verifier:** `experiments/impact_pack_2026/verify_top_records.om` (`78783ff9486def643fd9eb8609c74a72eb1a2298d68d145d2574128152d0b524`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=51`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `eager_bounds=0`, `call_cycles=0`, `unbounded_while=0`; MacBook == Spark bit-exact output SHA-256 `cfbf1e32ef979cb1bbf7774710a996bc1e91d231aeec11f27beac4c5fccb1456` (`experiments/impact_pack_2026/verify_top_records_results.txt`); live `2026-12-06` audit report `experiments/impact_pack_2026/record_audit_report.md` (`7f6b15a8dff4890a32a7d62763a5f3c0799d4ddefda01a942bda1003200e4cd5`): `13/14` Brouwer CWC unbeaten (`A(32,12,15)` honestly retired), `71/71` Lille FMM unbeaten, `8/8` (`162` derived) `codetables.de` QECC unbeaten, `15/31` pruned `ca-tools` covering arrays unbeaten (`16` stale rows pruned), `8/8` LABS unbeaten (`N=235, E=3005`), Gordon LJCR honestly excluded; 5/5 families + 5/5 tamper controls PASS.
- **Phase 2 Open Erdős Problem #302 Finite-Witness Collider:** `experiments/erdos_collider/erdos_collider.om` (`9ad9f8615b66f6d21956f1217f7b9e29186128c4cf3c6a2fb9932d039dafea95`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=66`, `max_regs=20`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`; MacBook == Spark bit-exact stdout SHA-256 `afa325b0f1f846a8c16544d393e19f304191ed3dc63e8374e8d231f5da5705f0` (`experiments/erdos_collider/erdos_results.txt`, `81a8d37d0f0a99e945fd55585f5e3e0d00dd84ee46349105e3bf511a7e1bafc2`); survey `experiments/erdos_collider/erdos_target_survey.md` (`91094b5731820a5119ba7bdc24906e16bfb4bd59b1f3ee0055b809f2f777265d`); exact gadgets `G5->tau=2, G8->tau=3, G12->tau=4`, exact smooth-coset bounds beating van Doorn `9/10` (`2423/2700`, `5953261/6718464`, `238191109/273375000`, `130263418589/150028200000`, `P11=0.867783`).
- **Phase 3 Zero-Float 144-Digit Exact-Rational Maynard–Tao & Goldbach–Linnik Optimizer:** `experiments/sieve_opt_1pflop/sieve_poly_opt.om` (`d046df5c5baa1daf1c029f37e2952b47d28d9518aaeaa02f064fea32b2a52c45`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=124`, `max_regs=31`, `reg_over=0`, `eager_bounds=0`, `call_cycles=0`, `unbounded_while=0`; MacBook == Spark bit-exact stdout SHA-256 `cd24fd768d6cb7e0fece49920e80ed8316c33b2cff348f052bce83abc0bfb5cd` (`experiments/sieve_opt_1pflop/sieve_poly_results.txt`), paired with pre-committed `omega-turing-swarm` MDL receipt `experiments/sieve_opt_1pflop/turing_sieve_receipt.txt` (`536c5205161789c0c13f0212b4bf80bc7af61f7ab3c246c84597731aa1ab0a28`, `SEAL_COMMITMENT_SHA256_PRE_DISCOVERY=14d488884daad15e8561fe2f51ec4eda6328c41b8f1b8e6d83adc65e5fcdc033`, `ACTIVE_FROZEN_SIEVE=+196.325472 T_ideal` beats `RANDOM_FROZEN_SIEVE=-533.388600 T_ideal` by `+729.714072 T_ideal`, `CTRL_LEMMA2_MEM=-256.000000 <= 0`, `CTRL_SHUFFLED_NULL=-901.724278 <= 0`).
- **672-byte `OMSC01` Capsule:** `paper/sieve_erdos_1pflop.omp`
  - `omh08_x0`: `0xa5df248d5b37dfce`
  - `root_digest`: `0x62545318f6de18dc`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 64: `rc=61 FAIL` (`omsci_sieve_erdos_1pflop_publish` emits zero bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `a55471eb505fc7f053d6231b12e2568c82f342372afc11d51c52e5b6abc475f5`
- **Lean 4.36.0 & Warm Mathlib4 Cache Verification:** `proofs/OmegaSieveErdosExactLaw.lean` (`3868fa1a90f048fd7bf44bab0d9be4190de7bfac55130d6a573b3f26403113c2`, log `experiments/sieve_opt_1pflop/lean_sieve_erdos_check.log` `d924fa68a9a15efef6e463895200c9dc59af6a4afa6147f44e30f6801c3db753`; warm Mathlib4 log `experiments/sieve_opt_1pflop/mathlib4_cache_verify.log` `45eb76dbf792b094fd16357300efc8c2dedd9b9ed5813b0407f6c2fc652d49a1`)
  - Shared Spark Mathlib4 cache: `/home/drakestapleton/work/mathlib4-shared` (`leanprover/lean4:v4.36.0`, Mathlib4 `v4.36.0` `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, `7.4G`, `8,731` `.olean`s, warm smoke compile `5,172 ms < 15,000 ms`, `0` warnings, `0` sorry).
  - Spark Lean 4.36.0 & MacBook Lean 4.32.2 standalone zero-Mathlib build: `lean -DwarningAsError=true proofs/OmegaSieveErdosExactLaw.lean` (`rc=0`, `52` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` warnings, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `48` axiom audits strictly subsets of `[propext, Classical.choice, Quot.sound]`, `11` zero-axiom constructive)
  - `broken_model_controls`: `18/18` refuted (`neg_ctrl_1_simplex_volume_missing_factorial_fails`, `neg_ctrl_2_simplex_missing_dim_offset_fails`, `neg_ctrl_3_maynard_bv_boundary_eq_4_fails`, `neg_ctrl_4_maynard_m3_passes_eh_fails_bv`, `neg_ctrl_5_maynard_k2_linear_fails_eh`, `neg_ctrl_6_zero_scale_collapses_rayleigh`, `neg_ctrl_7_negative_denominator_breaks_ratStrictGt`, `neg_ctrl_8_maynard_m5_passes_2primes_fails_3primes`, `neg_ctrl_9_maynard_j_missing_ab_factor_wrong`, `neg_ctrl_10_non_sidon_rejected`, `neg_ctrl_11_non_sumfree_rejected`, `neg_ctrl_12_wrong_weight_code_rejected`, `neg_ctrl_13_small_distance_code_rejected`, `neg_ctrl_14_duplicate_codeword_rejected`, `neg_ctrl_15_sm121_r5_overlaps_a_frag`, `neg_ctrl_16_sm121_r62_exceeds_ceiling`, `neg_ctrl_17_erdos302_g5_false_tau3_refuted`, `neg_ctrl_18_erdos302_non_triple_rejected`)
- **Live 48-SM Blackwell GB10 (SM121) GPU Verification:** `experiments/sieve_opt_1pflop/live_gb10_sieve_erdos.log` (`a086c9e7b7ed1332e9fa762c224f23927103782921f785c0dc576646d7397ab9`)
  - `scope`: `FULL_WORKLOAD_GPU_PASS`
  - `workload_kind`: `gemm`
  - `payload_bytes`: `524288`
  - `gemm_shape`: `3x256x64x512_HMMA+8192x64B_NVFP4_OMMA_SF_SP_168128`
  - `PID_PRE=66424 == PID_POST=66424`, `NVIDIA_MODS=0`, `XID_DELTA=0`, `pre_tv=0`, `post_tv=0`, `DMESG_BASE=1543 == DMESG_AFTER=1543`
  - Mode 1 `HMMA.16816.F32.BF16`: `0/49,152` diffs (`496/216/209 us`), exact bit-for-bit match on all 3 Phase 1–3 CPU `mix64_C` digests (`0xaa83732159761caf`, `0x09f30528c08a1854`, `0xba63bb4983461c3f`), tamper controls `235/235`, `3/3`, `171/171`
  - Mode 2 `OMMA.SF.SP.168128`: 4-family 3-arm sign-inversion `4/4` (`0xc650/0x4600/0x4500/0x45a0`, `sentinel=0x04f4f403`, `fault=0x0`) + 125 timed runs totaling **`2,210.018 TFLOP`** (`2.210 PFLOP-seconds`), peaking at **`988.775 TFLOP/s`** (`0.988 PFLOP/s`, `iters=8192`, `best_dt=6671 us`).
- **Scope Honesty:** Open conjectures (Erdős #302 exact asymptotic limit, twin primes, binary Goldbach) remain open; Phase-1 external submission drafts remain local until operator approval.

```yaml
audit_metadata:
  stem: sieve_erdos_1pflop
  lean4:
    file: proofs/OmegaSieveErdosExactLaw.lean
    version: "4.36.0"
    theorems: 52
    sorry_count: 0
    native_decide_count: 0
    axioms: [propext, Classical.choice, Quot.sound]
    broken_model_controls:
      - neg_ctrl_1_simplex_volume_missing_factorial_fails
      - neg_ctrl_2_simplex_missing_dim_offset_fails
      - neg_ctrl_3_maynard_bv_boundary_eq_4_fails
      - neg_ctrl_4_maynard_m3_passes_eh_fails_bv
      - neg_ctrl_5_maynard_k2_linear_fails_eh
      - neg_ctrl_6_zero_scale_collapses_rayleigh
      - neg_ctrl_7_negative_denominator_breaks_ratStrictGt
      - neg_ctrl_8_maynard_m5_passes_2primes_fails_3primes
      - neg_ctrl_9_maynard_j_missing_ab_factor_wrong
      - neg_ctrl_10_non_sidon_rejected
      - neg_ctrl_11_non_sumfree_rejected
      - neg_ctrl_12_wrong_weight_code_rejected
      - neg_ctrl_13_small_distance_code_rejected
      - neg_ctrl_14_duplicate_codeword_rejected
      - neg_ctrl_15_sm121_r5_overlaps_a_frag
      - neg_ctrl_16_sm121_r62_exceeds_ceiling
      - neg_ctrl_17_erdos302_g5_false_tau3_refuted
      - neg_ctrl_18_erdos302_non_triple_rejected
  gpu_silicon:
    verdict: PASS
    scope: FULL_WORKLOAD_GPU_PASS
    workload_kind: gemm
    payload_bytes: 524288
    gemm_shape: "3x256x64x512_HMMA+8192x64B_NVFP4_OMMA_SF_SP_168128"
    xid_delta: 0
    nvidia_mods: 0
    peak_tflops: 988.775
    total_tflops_executed: 2210.018
```
