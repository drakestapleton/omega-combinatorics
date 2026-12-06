# `omega-inspector` Audit Receipt — `guided_tour_first_atsp_48v_v27`

- **Witness Engine:** `src/omsci_guided_tour_first_atsp_48v_v27.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=48`, `edges=80`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **Fail-Closed Publisher:** `src/omsci_guided_tour_first_atsp_48v_v27_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **672-Byte `OMSC01` Capsule:** `paper/guided_tour_first_atsp_48v_v27.omp`
  - `omh08_x0`: `0x76500a3b6984d9ec`
  - `root_digest`: `0xe560a5a336e6ba34`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_guided_tour_first_atsp_48v_v27_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `cd46db18be30bdadc446b5cd8a76421e9ce4113ff6c6f078f1d23c6ce302a9b1`
- **Lean 4.36.0 Verification:** `proofs/GuidedTourFirstAtsp48Law.lean` (`fd92860c53e42b765980e2861a27c3989c77790c4d5c8cf832b9926fea6f5749`)
  - Standalone zero-Mathlib build: `elan run leanprover/lean4:v4.36.0 lean proofs/GuidedTourFirstAtsp48Law.lean` & `lake env lean` (Lean 4.32.2) (`rc=0`, `3,012` lines, `128` unique theorems incl. `18` negative controls, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all 128/128 audited declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`, `57` axiom-free, zero custom axioms)
  - `broken_model_controls`: `18/18` refuted (`neg_ctrl_undirected_2opt_breaks_directed_tour_validity`, `neg_ctrl_primal_gap_blocks_every_sound_root_certifier`, `neg_ctrl_unverified_incumbent_breaks_upper_bound_soundness`, `neg_ctrl_infeasible_dual_breaks_reduced_cost_upper_bound`, `neg_ctrl_unsound_refuter_prunes_optimal_tour`, `neg_ctrl_inclusive_boundary_never_refutable_by_sound_refuter`, `neg_ctrl_skipping_v20star_without_tour_witness_loses_prunes`, `neg_ctrl_a5_adaptive_slower_than_a5_root_on_t4_snarks_and_t1`, `neg_ctrl_a5_adaptive_perm120_regression_idx87`, `neg_ctrl_a5_root_upfront_primal_overhead_on_easy_t1_t4_s1_s4`, `neg_ctrl_a5_root_misses_n48_giant_idx72_and_s3_idx76_idx80`, `neg_ctrl_coxeter28_irreducible_classical_snark_boundary`, `neg_ctrl_v27_three_common_timeouts_and_single_nonzero_ub0_gap`, `neg_ctrl_v20star_49_boundary_misses_and_71_vs_90_reconciliation`, `neg_ctrl_ref_v17_loses_6t_mdl_penalty_to_v20star`, `neg_ctrl_lemma2_memorizer_nonpositive`, `neg_ctrl_shuffled_null_world_nonpositive`, `neg_ctrl_a4_adaptive_still_regresses_on_v27_blind`)
- **PDF Layout:** `tectonic` build of `paper/guided_tour_first_atsp_48v_v27.tex` -> `paper/guided_tour_first_atsp_48v_v27.pdf` (`OVERFULL_HBOX: 0`, `PRONOUN_CHECK_TEX: 0`, `PRONOUN_CHECK_ZND: 0`).
