# `omega-inspector` Audit Receipt — `gap_gated_closed_atsp_v19`

- **Witness Engine:** `src/omsci_gap_gated_closed_atsp_v19.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=15`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_gap_gated_closed_atsp_v19_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/gap_gated_closed_atsp_v19.omp`
  - `omh08_x0`: `0xf4c643bacf3d37e1`
  - `root_digest`: `0x0692e1c72afe060a`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_gap_gated_closed_atsp_v19_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `e4cbf8ce88481f638c26bed8a4b49da1813ac4f5ad752674a75b9220c7921a0e`
- **Lean 4.36.0 Verification:** `proofs/GapGatedClosedAtspLaw.lean` (`fff147c362dea867f94a16c0e8efd372b18eab551c7a44e6b2617a7a81cb5256`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/GapGatedClosedAtspLaw.lean` (`rc=0`, `2.25s` real on Spark, `67` theorems [`28` audited headline/concrete theorems + `10` negative controls + `39` supporting lemmas], `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `28/28` audited declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`)
  - `broken_model_controls`: `10/10` refuted (`neg_ctrl_overlapping_3cut_double_count_unsound`, `neg_ctrl_bc_lift_without_subtract_double_counts`, `neg_ctrl_repair_disj_when_tour_exists_below_tau`, `neg_ctrl_scratch_alias_corrupts_survivor_mask`, `neg_ctrl_tarjan_comp0_collision_unsound`, `neg_ctrl_bc_empty_cut_unsound`, `neg_ctrl_a3_adaptive_preserves_tour_relabeling`, `neg_ctrl_memorizer_64b_nonpositive`, `neg_ctrl_v19_null_world_nonpositive`, `neg_ctrl_repair_disj_incomplete_branch_misses_opt`)
