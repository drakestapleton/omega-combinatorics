# `omega-inspector` Audit Receipt — `goldbach_r3_deep_1pflop`

- **Witness Engine:** `src/omsci_goldbach_r3_deep_1pflop.om` (`658e06077d9185505cbb9d896c9548ddab6bc98f2ce3fc247392f1112d1f3e7c`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=36`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_goldbach_r3_deep_1pflop_publish.om` (`b23ea06508e1d80e8c601c5d2fc379e2776fab6551e7d027d1f52e4014db3d20`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=16`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `eager_bounds=0`, `call_cycles=0`, `unbounded_while=0`; `tectonic` PDF compile `OVERFULL_HBOX: 0`, solo-author first-person singular voice clean (`0` hits for `we`/`our`/`us`/`ourselves`).
- **Live 48-SM GB10 Engine:** `src/omsci_goldbach_r3_sm121_1pflop.om` (`d73d3349750a5d292b39731f30b0942616d3916a8fe84cf3a863631b5742405d`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=124`, `max_regs=18`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **R3 Attack 1 Heath-Brown `k=3` Trilinear Cancellation & Short-Interval Crossover `H*(N)`:** `experiments/goldbach_r3/goldbach_hb3_shortint.om` (`b81a2a6845c0efba866b0f5ccbfc6af313fa907cc1a9be7aed3b07f582c8e530`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=91`, `max_regs=18`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`; MacBook == Spark bit-exact output SHA-256 `47c6d52b65f3ec040bcbc3bd8efd6853493dd8ab5524713c8929c76689adbca2` (`experiments/goldbach_r3/hb3_shortint_results.txt`); `441.44x` sup / `637.67x` RMS trilinear cancellation (`corr=-1.0000`), `H*_Fejer(N)=[4,5,6,7,8]` (`alpha=0.125->0.113 < 7/36`), `H*_box(N)=[6,9,10,13,15]`.
- **R3 Attack 2 4-Step Buchstab, BFI Well-Factorable Dispersion & Sealed-Turing MDL:** `experiments/goldbach_r3/goldbach_bfi_buchstab4.om` (`91840ea0928f6f361c2be42b977ce87ad5a7ae2f3b6888367e64d00d5e81a6b1`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=85`, `max_regs=16`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`; MacBook == Spark bit-exact output SHA-256 `0bd13955af82ec77a05a3dfc006c769858cd65e8e0ff3a988b111e02658410d9` (`experiments/goldbach_r3/bfi_buchstab4_results.txt`), paired with pre-committed Round-3 sealed-Turing MDL receipt `experiments/goldbach_r3/turing_bfi_receipt.txt` (`f4a7d41adafad5880e638d8e8f61f276f2a3c64f134b5509640a385d630e8cbf`, `SEAL_COMMITMENT_SHA256=f232b2c65f48f6408aa2861eca0cc8389c4889d1b5b57d1ac8411ee0f1a2b6c1`, `ACTIVE_FROZEN_R3 == RANDOM_FROZEN_R3 = +7,221.261418 T_ideal`, `BFI_BAND_B181 = +6,344.030328 > BFI_BAND_B251 = +6,163.263385`, `MAYNARD_TAO_R120 = +723.978396`, `PARITY_BLIND_MOD4 = -8.249049`, `CTRL_LEMMA2_MEM = -256.000000 <= 0`, `CTRL_SHUFFLED_NULL = -5,515.103468 <= 0`).
- **R3 Attack 3 Exact $2^{23}=8,388,608$ NTT & Out-of-Sample 10-Zero Explicit-Formula Variance Collapse:** `experiments/goldbach_r3/goldbach_8m_zero_subtract.om` (`60d8071f097a16be6f7801ead233a13501169b1d7bf25cf84928d7cbbc616b92`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=97`, `max_regs=12`, `reg_over=0`, `spill_regs=0`, `call_cycles=0`, `unbounded_while=0`; MacBook == Spark bit-exact stdout SHA-256 `d9d5e958e2e1ef6eceb58689db8f277aa66e5dd7d8ab345b085a78d662ddfdba` (`experiments/goldbach_r3/zero_subtract_8m_results.txt`, `332076686f5c2d6963346502aafae511fabc822558cc50f8e0c7de43bd5166d2`).
- **672-byte `OMSC01` Capsule:** `paper/goldbach_r3_deep_1pflop.omp`
  - `omh08_x0`: `0x3cf1d64d082b83aa`
  - `root_digest`: `0xf1696b7e6cc990d7`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 64: `rc=61 FAIL` (`omsci_goldbach_r3_deep_1pflop_publish` emits zero bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `e131a38a12c757e3f035fab23652a6444fc33e5f23a94e9155b28d380d7104f2`
- **Lean 4.36.0 Verification:** `proofs/GoldbachR3ExplicitShortIntervalLaw.lean` (`ebe71bc61da0be21a833adab4b478065e220992647c7d873eee708ffd37f2f01`, log `experiments/goldbach_r3/lean_r3_check.log` `73b4373e7f7517ca4970293c3cc59f1788c181fbd9f3ee8a3abfc474bc0a3ac0`)
  - Spark Lean 4.36.0 & MacBook Lean 4.32.2 standalone zero-Mathlib build: `lean -DwarningAsError=true proofs/GoldbachR3ExplicitShortIntervalLaw.lean` (`rc=0`, `64` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` warnings, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `52` axiom audits strictly subsets of `[propext, Classical.choice, Quot.sound]`, `16` zero-axiom constructive)
  - `broken_model_controls`: `16/16` refuted (`neg_ctrl_1_empty_short_interval_H0_zero`, `neg_ctrl_2_short_interval_H2_allows_one_gap`, `neg_ctrl_3_zero_kernel_misses_goldbach`, `neg_ctrl_4_hb3_dropping_pairwise_cross_fails`, `neg_ctrl_5_hb3_constructive_cross_worsens_error`, `neg_ctrl_6_hb3_overshoot_cross_fails_reduction`, `neg_ctrl_7_odd_step_buchstab_not_lower_bound`, `neg_ctrl_8_even_step_buchstab_not_upper_bound`, `neg_ctrl_9_wrong_buchstab_sign_breaks_identity`, `neg_ctrl_10_subcritical_bfi_gap_remains_open`, `neg_ctrl_11_zero_wave_at_floor_collapses_margin`, `neg_ctrl_12_unbounded_zero_wave_hides_exception`, `neg_ctrl_13_raw_l2_fails_where_zero_subtracted_certifies`, `neg_ctrl_14_phase_inverted_zero_wave_blows_up_l2`, `neg_ctrl_15_zero_subtracted_boundary_allows_exception`, `neg_ctrl_16_sm121_r20_overlaps_accum_frag`)
- **Live 48-SM Blackwell GB10 (SM121) GPU Verification:** `experiments/goldbach_r3/live_gb10_r3.log` (`0a9e8fe56a624d380f0e8216a351e386af0534688494207d570dc5f965110538`)
  - `scope`: `FULL_WORKLOAD_GPU_PASS`
  - `workload_kind`: `gemm`
  - `payload_bytes`: `524288`
  - `gemm_shape`: `3x256x64x512_HMMA+8192x64B_NVFP4_OMMA_SF_SP_168128`
  - `PID_PRE=66424 == PID_POST=66424`, `NVIDIA_MODS=0`, `XID_DELTA=0`, `pre_tv=0`, `post_tv=0`, `DMESG_BASE=1518 == DMESG_AFTER=1518`
  - Mode 1 `HMMA.16816.F32.BF16`: `0/49,152` diffs (`537/496/215 us`), exact bit-for-bit match on all 3 Round-3 CPU `mix64_C` digests (`0x4107ad35a89b7c83`, `0x6e89e59dd1a7a2b5`, `0x4cc925d390554e9e`), tamper controls `64/64`, `59/59`, `27/27`
  - Mode 2 `OMMA.SF.SP.168128`: 4-family 3-arm sign-inversion `4/4` (`0xc650/0x4600/0x4500/0x4580`, `sentinel=0x04f4f403`, `fault=0x0`) + 125 timed runs totaling **`2,210.018 TFLOP`** (`2.210 PFLOP-seconds`), peaking at **`996.179 TFLOP/s`** (`0.996 PFLOP/s`, `iters=8192`, `best_dt=6622 us`).
- **Scope Honesty:** Binary Goldbach remains an open conjecture; this record certifies finite-scale mechanism measurements, formal Lean 4.36.0 reduction laws, and live GB10 silicon execution.

```yaml
audit_metadata:
  stem: goldbach_r3_deep_1pflop
  lean4:
    file: proofs/GoldbachR3ExplicitShortIntervalLaw.lean
    version: "4.36.0"
    theorems: 64
    sorry_count: 0
    native_decide_count: 0
    axioms: [propext, Classical.choice, Quot.sound]
    broken_model_controls:
      - neg_ctrl_1_empty_short_interval_H0_zero
      - neg_ctrl_2_short_interval_H2_allows_one_gap
      - neg_ctrl_3_zero_kernel_misses_goldbach
      - neg_ctrl_4_hb3_dropping_pairwise_cross_fails
      - neg_ctrl_5_hb3_constructive_cross_worsens_error
      - neg_ctrl_6_hb3_overshoot_cross_fails_reduction
      - neg_ctrl_7_odd_step_buchstab_not_lower_bound
      - neg_ctrl_8_even_step_buchstab_not_upper_bound
      - neg_ctrl_9_wrong_buchstab_sign_breaks_identity
      - neg_ctrl_10_subcritical_bfi_gap_remains_open
      - neg_ctrl_11_zero_wave_at_floor_collapses_margin
      - neg_ctrl_12_unbounded_zero_wave_hides_exception
      - neg_ctrl_13_raw_l2_fails_where_zero_subtracted_certifies
      - neg_ctrl_14_phase_inverted_zero_wave_blows_up_l2
      - neg_ctrl_15_zero_subtracted_boundary_allows_exception
      - neg_ctrl_16_sm121_r20_overlaps_accum_frag
  gpu_silicon:
    verdict: PASS
    scope: FULL_WORKLOAD_GPU_PASS
    workload_kind: gemm
    payload_bytes: 524288
    gemm_shape: "3x256x64x512_HMMA+8192x64B_NVFP4_OMMA_SF_SP_168128"
    xid_delta: 0
    nvidia_mods: 0
    peak_tflops: 996.179
    total_tflops_executed: 2210.018
```
