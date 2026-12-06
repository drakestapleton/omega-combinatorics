# `omega-inspector` & 3-Node Capsule Audit — Paper #334 (`width3_crossing_crt192_law`)

- **Date:** `2026-12-04`
- **Lean 4 Proof:** `proofs/WidthThreeCrossingCrtLaw.lean` (`SHA-256: 7f327c0534f88ee358225171dd1513f67b57fbad719811eb0de8cd27c1d65054`) — `12/12` theorems PASS (`0` errors, `0` warnings, `0 sorry`, `0 native_decide`, #print axioms: [propext, Classical.choice, Quot.sound], `broken_model_controls`: `4/4` refuted: `neg_ctrl_width3_omit_k2_loses_tour`, `neg_ctrl_width3_chord_in_both_double_counts`, `neg_ctrl_virtual_bridge_keep_old_out_unsound`, `neg_ctrl_u64_wrap_corrupts_count`).
- **Static Pure-OM-2 Audit (`omega-inspector scan --strict --json`):**
  - `experiments/ham_tour_discovery/merge_quotient/sep3_crt_bench.om` (`SHA-256: 5d2232fea47bef72b1d302f20e508f52ba6bdf8af6bb3b0db610f8e1130af92d`): `rc=0 CLEAN` (`functions=125`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`).
  - `src/omsci_width3_crossing_crt192_law.om`: `rc=0 CLEAN` (`functions=38`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`).
  - `src/omsci_width3_crossing_crt192_law_publish.om`: `rc=0 CLEAN` (`functions=16`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`).
- **3-Node Bit-Exact `OMSC01` 672-Byte Capsule (`paper/width3_crossing_crt192_law.omp`):**
  - Apple Silicon MacBook (`a64macos`): `6617ede77c66749b4c8d373c27ab87630a394f344b7eb5dd9e1389d6b1e5840f`
  - DGX Spark Grace (`aarch64`): `6617ede77c66749b4c8d373c27ab87630a394f344b7eb5dd9e1389d6b1e5840f`
  - Raspberry Pi 5 `hub` (`aarch64`, `/usr/local/lib/omega/omc`): `6617ede77c66749b4c8d373c27ab87630a394f344b7eb5dd9e1389d6b1e5840f`
  - `omh08_x0`: `0xd2adb2c2e277a02a` | `root_digest`: `0x9853b7cd3a32d9f2`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper control (byte `192` flipped): publisher exits `rc=61` with `0` bytes emitted.
- **Dual-Platform Replay (`replay_merge.sh` Stages `[1]`–`[18]`):** `45/45` SHA-256 assertions PASS bit-identically on Apple Silicon MacBook and DGX Spark Grace.
- **Hardware PMU Counters:** `NOT_RUN (kernel.perf_event_paranoid = 4 on DGX Spark)`.
