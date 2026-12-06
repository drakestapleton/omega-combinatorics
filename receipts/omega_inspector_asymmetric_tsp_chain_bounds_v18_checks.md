# `omega-inspector` Audit Receipt — `asymmetric_tsp_chain_bounds_v18`

- **Witness Engine:** `src/omsci_asymmetric_tsp_chain_bounds_v18.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_asymmetric_tsp_chain_bounds_v18_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/asymmetric_tsp_chain_bounds_v18.omp`
  - `omh08_x0`: `0x6400d869637fca6e`
  - `root_digest`: `0xfebaaa19425af354`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_asymmetric_tsp_chain_bounds_v18_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `db995348bedb59d4b48626c61194066030b06286e571e9d5c0cf1f1e466af20b`
- **Lean 4.36.0 Verification:** `proofs/AsymmetricTspChainBoundsLaw.lean` (`1d0ca322e1068627ff6121abca25886bd90f9bcdf0ec1ee344211cf255ef4edc`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/AsymmetricTspChainBoundsLaw.lean` (`rc=0`, `2.11s` real on Spark, `55` theorems [`13` headline/concrete + `10` negative controls + `32` supporting lemmas], `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `23/23` audited declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`, with `10` depending only on `[propext, Quot.sound]`)
  - `broken_model_controls`: `10/10` refuted (`neg_ctrl_non_strict_threshold_misses_equal_opt`, `neg_ctrl_infeasible_dual_breaks_lb`, `neg_ctrl_closed_digraph_open_port_exemption_unsound`, `neg_ctrl_incomplete_ct_branch_misses_opt`, `neg_ctrl_unverified_incumbent_unsound`, `neg_ctrl_t_dm_chain_length_n_chord_is_tour`, `neg_ctrl_a3_relabeling_mismatch_disqualifies`, `neg_ctrl_a3_wallclock_slower_than_a0`, `neg_ctrl_memorizer_64b_nonpositive`, `neg_ctrl_v18_null_world_nonpositive`)
