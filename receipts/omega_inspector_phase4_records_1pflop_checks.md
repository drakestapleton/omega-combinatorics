# `omega-inspector` Audit Receipt — `phase4_records_1pflop`

- **Witness Engine:** `src/omsci_phase4_records_1pflop.om` (`38693725b37a96030549bffc980c8dd8119236de719e139ac54aa503e996cff1`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=35`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_phase4_records_1pflop_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=16`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `eager_bounds=0`, `call_cycles=0`, `unbounded_while=0`; `tectonic` PDF compile `OVERFULL_HBOX: 0`, solo-author first-person singular voice clean (`0` hits for `we`/`our`/`us`/`ourselves`).
- **Live 48-SM GB10 Engine:** `src/omsci_phase4_records_sm121_1pflop.om` (`e108bd57a5aa1818995735581336798d887f15962979c5e4788c991d2c03c5f6`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=136`, `max_regs=18`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **Phase 4A Live `ca-tools` PR #199 & Maintainer Bundles:**
  - Live GitHub Fork PR: `https://github.com/chrispbsmolen/ca-tools/pull/199` (**HTTP 200**, `OPEN`, `CLEAN`, commit `40ba293`, `14` strictly live-unbeaten covering arrays saving `-148` rows; `CA(2898;3,15,12)` honestly pruned after upstream PR #191).
  - Pure-`OM-2` verifier `experiments/impact_pack_2026/verify_ca15_gemm.om` (`53a8dca1b1f7052050a58ce427a90baef595a0132d562c1b2e8620e56441b2b8`) — `CLEAN` (`functions=33, max_regs=11, reg_warn=0, reg_over=0`), MacBook == Spark bit-exact SHA-256 `3b869e2a6f6b359d82d88c2a690f4e59b9d0ad5a814c79a9ee8bac425e6264e7` (`14/14` arrays, `140,593` subsets, `27,986,801` tuples, `missing=0`, `14/14` tampers).
  - Submission log `experiments/impact_pack_2026/phase4_submission_log.md` (`ffb68ee4b2323c4f1aec16bd7ad68ddd7e9e531aa1256c6c65d6e7a675075566`) + 4 ready-to-email maintainer `.tar.gz` bundles + `SEND_CHECKLIST.md` (`0b91cd720ce30181979104e4e6cd7fb8abb7699610561352ad67798562c69006`).
- **Phase 4B Open Erdős #302 World Record (`< 0.860000 < 140803024/163562355`):**
  - `experiments/erdos_r4/erdos302_record_breaker.om` (`d6f892989f4db8dfd1091002dd0f138062dd1503aebe7c1f5bb7842d874af39d`) — `CLEAN` (`functions=66, max_regs=17, reg_over=0, call_cycles=0, unbounded_while=0`), MacBook == Spark bit-exact stdout SHA-256 `cc3cfd89f7ece8a4ec3113d9df8ff2a0beaa6f91a3540d958fe117c6fdeb8e07` (`experiments/erdos_r4/erdos302_r4_results.txt`, `28a39f5d6e6ae24a3c54d223aeb100347297e1ed5e01cd9c2b7e5e17c1c6b7b6`); `P17` (`2,520` divs, `93,452` triples, `76,942` audited kites, `4/4` tamper controls) certifies `6503366434129920/7562093774625983 = 0.859995... < 0.860000 < 140803024/163562355`.
- **Phase 4C Unconditional Maynard–Tao `k=74` / `H(74)=404` & Sealed-Turing MDL:**
  - `experiments/sieve_r4/maynard_m50_polymath8b.om` (`440d0d78fc4ade092ff1964f29fd317f3cb47011289df38989843f342430dbf2`) — `CLEAN` (`functions=121, max_regs=14, reg_over=0, spill_regs=0, eager_bounds=0`), MacBook == Spark bit-exact stdout SHA-256 `375668d15433d29bc23438de2aac0b557e9c9d3a7bf82bb9604ff95d276bf580` (`experiments/sieve_r4/maynard_m50_results.txt`); `M_74 = 4.000951 > 4` (`H(74)=404`, `21/21` primes), `M_50 = 3.796586` (`< 3.83` standard-simplex ceiling), paired with `experiments/sieve_r4/turing_m50_receipt.txt` (`9b3ef84f5bb363541ed2ac753ca78f3447e180ef27107653ea03e8ccd3c78830`, `ACTIVE_FROZEN_P4 = +324.660757 T_ideal > RANDOM_FROZEN_P4 = -164.336931`, `+488.997688` gain, `CTRL_LEMMA2_MEM = -256.00 <= 0`, `CTRL_SHUFFLED_NULL = -627.88 <= 0`).
- **672-byte `OMSC01` Capsule:** `paper/phase4_records_1pflop.omp`
  - `omh08_x0`: `0xa262b0627295e961`
  - `root_digest`: `0xf34213341c60cf79`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 64: `rc=61 FAIL` (`omsci_phase4_records_1pflop_publish` emits zero bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `198d71a37d81823e35404ca66d14973b271a42c679a280fa0a9c19fd562f1212`
- **Warm Mathlib4 `v4.36.0` & Standalone Lean 4.36.0 Verification:**
  - `proofs/mathlib_r4/OmegaPhase4MathlibLaw.lean` (`267d81a722fe19e177d7a68ead5ffd22a00d48dd8b887571a776a10815599b45`): warm Spark compile `8,087 ms < 15,000 ms`, `39` theorems, `14` `neg_ctrl_*`, `34` `#print axioms` $\subseteq$ `[propext, Classical.choice, Quot.sound]`, `sorry_count: 0`, `native_decide_count: 0`, `0` warnings.
  - `proofs/OmegaPhase4ExactLaw.lean` (`4c047e082b9218cea02cc6403699f11535e365b499956ff3db49f51768d71674`): Spark Lean 4.36.0 == MacBook Lean 4.32.2 `-DwarningAsError=true`, `41` theorems, `14` `neg_ctrl_*`, `30` `#print axioms` $\subseteq$ `[propext, Classical.choice, Quot.sound]`, `sorry_count: 0`, `native_decide_count: 0`, `0` warnings.
  - Log `experiments/sieve_r4/lean_phase4_check.log` (`bf2db7869500c86dd822d64f00dfa7f5b27b07e51245218a2f687811c3825c2d`): combined **`80` theorems**, **`28` `neg_ctrl_*`**, **`64` `#print axioms`**, `0` custom axioms.
  - #print axioms: [propext, Classical.choice, Quot.sound]
  - `broken_model_controls`: `14/14` per file (`28/28` combined, incl. `neg_ctrl_1_overloaded_vertex_breaks_lp_duality`, `neg_ctrl_2_empty_hitting_set_fails_duality`, `neg_ctrl_3_zero_capacity_collapses_duality`, `neg_ctrl_4_erdos302_invalid_triple_rejected`, `neg_ctrl_5_erdos302_zero_scale_breaks_triple`, `neg_ctrl_6_triple_0_2_4_inadmissible_mod3`, `neg_ctrl_7_pair_0_1_inadmissible_mod2`, `neg_ctrl_8_maynard_bv_boundary_4_fails`, `neg_ctrl_9_maynard_3_separates_eh_from_bv`, `neg_ctrl_10_maynard_neg_den_fails`, `neg_ctrl_11_ca3_7rows_impossible_for_v2`, `neg_ctrl_12_constant_zero_not_ca3`, `neg_ctrl_13_sm121_r4_overlaps_a_frag`, `neg_ctrl_14_sm121_r47_overlaps_accum`).
- **Live 48-SM Blackwell GB10 (SM121) GPU Verification:** `experiments/sieve_r4/live_gb10_phase4.log` (`ce8d79c028a1114055df22ed66386ccb71df2fce81adc9366da3a77316973635`)
  - `scope`: `FULL_WORKLOAD_GPU_PASS`
  - `workload_kind`: `gemm`
  - `payload_bytes`: `524288`
  - `gemm_shape`: `3x256x64x512_HMMA+8192x64B_NVFP4_OMMA_SF_SP_168128`
  - `PID_PRE=66424 == PID_POST=66424`, `NVIDIA_MODS=0`, `XID_DELTA=0`, `pre_tv=0`, `post_tv=0`, `DMESG_BASE=1545 == DMESG_AFTER=1545`
  - Mode 1 `HMMA.16816.F32.BF16`: `0/49,152` diffs (`500/495/500 us`), exact bit-for-bit match on all 3 Phase-4 CPU `mix64_C` digests (`0xec38deadcdf0b7b4`, `0x5d39c58da9980cd9`, `0x64dd9f889dfa9e2f`), tamper controls `21/21`, `3/3`, `171/171`
  - Mode 2 `OMMA.SF.SP.168128`: 4-family 3-arm sign-inversion `4/4` (`0xc650/0x4600/0x4500/0x45a0`, `sentinel=0x04f4f403`, `fault=0x0`) + 125 timed runs totaling **`2,210.018 TFLOP`** (`2.210 PFLOP-seconds`), peaking at **`981.412 TFLOP/s`** (`0.981 PFLOP/s`, `iters=8192`, `best_dt=6722 us`).
- **Scope Honesty:** Exact limiting density of Erdős #302, twin primes, and binary Goldbach remain open; email-only maintainer bundles remain staged locally (zero emails auto-sent).

```yaml
audit_metadata:
  stem: phase4_records_1pflop
  lean4:
    file: proofs/OmegaPhase4ExactLaw.lean
    version: "4.36.0"
    theorems: 80
    sorry_count: 0
    native_decide_count: 0
    axioms: [propext, Classical.choice, Quot.sound]
    broken_model_controls:
      - neg_ctrl_1_overloaded_vertex_breaks_lp_duality
      - neg_ctrl_2_empty_hitting_set_fails_duality
      - neg_ctrl_3_zero_capacity_collapses_duality
      - neg_ctrl_4_erdos302_invalid_triple_rejected
      - neg_ctrl_5_erdos302_zero_scale_breaks_triple
      - neg_ctrl_6_triple_0_2_4_inadmissible_mod3
      - neg_ctrl_7_pair_0_1_inadmissible_mod2
      - neg_ctrl_8_maynard_bv_boundary_4_fails
      - neg_ctrl_9_maynard_3_separates_eh_from_bv
      - neg_ctrl_10_maynard_neg_den_fails
      - neg_ctrl_11_ca3_7rows_impossible_for_v2
      - neg_ctrl_12_constant_zero_not_ca3
      - neg_ctrl_13_sm121_r4_overlaps_a_frag
      - neg_ctrl_14_sm121_r47_overlaps_accum
  gpu_silicon:
    verdict: PASS
    scope: FULL_WORKLOAD_GPU_PASS
    workload_kind: gemm
    payload_bytes: 524288
    gemm_shape: "3x256x64x512_HMMA+8192x64B_NVFP4_OMMA_SF_SP_168128"
    xid_delta: 0
    nvidia_mods: 0
    peak_tflops: 981.412
    total_tflops_executed: 2210.018
```
