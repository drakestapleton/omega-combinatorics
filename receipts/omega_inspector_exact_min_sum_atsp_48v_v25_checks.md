# `omega-inspector` Audit Receipt — `exact_min_sum_atsp_48v_v25`

- **Witness Engine:** `src/omsci_exact_min_sum_atsp_48v_v25.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=46`, `edges=78`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **Fail-Closed Publisher:** `src/omsci_exact_min_sum_atsp_48v_v25_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **672-Byte `OMSC01` Capsule:** `paper/exact_min_sum_atsp_48v_v25.omp`
  - `omh08_x0`: `0xb4814b1f6d1c4777`
  - `root_digest`: `0x06db4bf3aab9641a`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_exact_min_sum_atsp_48v_v25_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `975722ffd5a45f78afa2076319128e0f6d7b074024f2fce2042211f322ff7d90`
- **Lean 4.36.0 Verification:** `proofs/ExactMinSumAtsp48Law.lean` (`7489e079e424303ac41df27337ab75d852bb5e67d8270eed6f012bf69546db1a`)
  - Standalone zero-Mathlib build: `elan run leanprover/lean4:v4.36.0 lean proofs/ExactMinSumAtsp48Law.lean` & `lake env lean` (Lean 4.32.2) (`rc=0`, `2,304` lines, `116` unique theorems incl. `18` negative controls, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all 116/116 audited declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`: 62 axiom-free, 8 `[propext]`, 43 `[propext, Quot.sound]`, 3 `[propext, Classical.choice, Quot.sound]`, zero custom axioms)
  - `broken_model_controls`: `18/18` refuted (`neg_ctrl_infeasible_dual_breaks_ap_lower_bound`, `neg_ctrl_non_hamiltonian_cycle_cover_not_tour`, `neg_ctrl_primal_gap_blocks_every_sound_root_certifier`, `neg_ctrl_unsound_refuter_prunes_optimal_tour`, `neg_ctrl_inclusive_boundary_never_refutable_by_sound_refuter`, `neg_ctrl_non_bijective_map_breaks_atsp_relabeling`, `neg_ctrl_a4_adaptive_slower_despite_fewer_nodes`, `neg_ctrl_a4_adaptive_slower_every_family_spark_cpu9`, `neg_ctrl_a4_adaptive_three_timeout_regressions_vs_a4_root`, `neg_ctrl_root_cert_gap_66_instances`, `neg_ctrl_a4_root_loses_two_s2_n48_giants_to_a4_adaptive`, `neg_ctrl_a4_root_slower_on_s1_vs_a3_and_s4_vs_a2_a3`, `neg_ctrl_v20star_44_irreducible_boundary_misses`, `neg_ctrl_ref_v17_loses_6t_mdl_to_v20star`, `neg_ctrl_cal9_absolute_turing_negative_honesty`, `neg_ctrl_lemma2_memorizer_nonpositive`, `neg_ctrl_shuffled_null_world_nonpositive`, `neg_ctrl_incomplete_solvers_16_common_timeouts`)
- **PDF Layout:** `tectonic` build of `paper/exact_min_sum_atsp_48v_v25.tex` -> `paper/exact_min_sum_atsp_48v_v25.pdf` (`OVERFULL_HBOX: 0`, `PRONOUN_CHECK_TEX: 0`, `PRONOUN_CHECK_ZND: 0`).
