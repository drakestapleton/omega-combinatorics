# `omega-inspector` & 3-Node Capsule Audit — Paper #332 (`separator_crossing_bnc_law`)

- **Date:** `2026-12-04`
- **Lean 4 Proof:** `proofs/SeparatorCrossingBncLaw.lean` (`SHA-256: 6a3efd8495852a98ab8b3a974a80254f7161d7d58c39749d7f5f8f0b5743a513`) — `10/10` theorems PASS (`0` errors, `0` warnings, `0 sorry`, `0 native_decide`, #print axioms: [propext, Classical.choice, Quot.sound], `broken_model_controls`: `4/4` refuted: `neg_ctrl_two_sep_double_count_ab`, `neg_ctrl_three_sep_single_crossing_unsound`, `neg_ctrl_one_sep_edge_leak_breaks_product`, `neg_ctrl_bnc_omit_branch_loses_tour`).
- **Static Pure-OM-2 Audit (`omega-inspector scan --strict --json`):**
  - `experiments/ham_tour_discovery/merge_quotient/sep_bnc_bench.om` (`SHA-256: ebbad180f1fd43091007e1ac91ad7d32c4667d9fbc3317c783592439b493ec08`): `rc=0 CLEAN` (`functions=80`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`).
  - `src/omsci_separator_crossing_bnc_law.om`: `rc=0 CLEAN` (`functions=40`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`).
  - `src/omsci_separator_crossing_bnc_law_publish.om`: `rc=0 CLEAN` (`functions=16`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`).
- **3-Node Bit-Exact `OMSC01` 672-Byte Capsule (`paper/separator_crossing_bnc_law.omp`):**
  - Apple Silicon MacBook (`a64macos`): `3bc0b660607f9977dde1defc5ce589def6017dea135d0a5a73115142dceae496`
  - DGX Spark Grace (`aarch64`): `3bc0b660607f9977dde1defc5ce589def6017dea135d0a5a73115142dceae496`
  - Raspberry Pi 5 `hub` (`aarch64`, `/usr/local/lib/omega/omc`): `3bc0b660607f9977dde1defc5ce589def6017dea135d0a5a73115142dceae496`
  - `omh08_x0`: `0xab72921a1c26427d` | `root_digest`: `0x875857dd7b4bc7e0`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper control (byte `192` flipped): publisher exits `rc=61` with `0` bytes emitted.
- **Dual-Platform Replay (`replay_merge.sh` Stages `[1]`–`[17]`):** `40/40` SHA-256 assertions PASS bit-identically on Apple Silicon MacBook and DGX Spark Grace.
- **Hardware PMU Counters:** `NOT_RUN (kernel.perf_event_paranoid = 4 on DGX Spark)`.
