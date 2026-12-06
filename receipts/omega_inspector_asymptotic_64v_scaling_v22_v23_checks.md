# `omega-inspector` Audit Receipt — `asymptotic_64v_scaling_v22_v23`

- **Witness Engine:** `src/omsci_asymptotic_64v_scaling_v22_v23.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=47`, `edges=78`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **Fail-Closed Publisher:** `src/omsci_asymptotic_64v_scaling_v22_v23_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **672-Byte `OMSC01` Capsule:** `paper/asymptotic_64v_scaling_v22_v23.omp`
  - `omh08_x0`: `0x00b462fa21c0d714`
  - `root_digest`: `0x3c59b11c66ed9381`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 200: `rc=61 FAIL` (`omsci_asymptotic_64v_scaling_v22_v23_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `7c6f8a7c8eef0780c074612d1fc999f293a87468814f1eefe435637bcfe9fdf4`
- **Lean 4.36.0 Verification:** `proofs/Asymptotic64VertexScalingLaw.lean` (`af103d118691ab706d543906203bc70523a5b879df771b15a15c750463664b78`)
  - Standalone zero-Mathlib build: `elan run leanprover/lean4:v4.36.0 lean proofs/Asymptotic64VertexScalingLaw.lean` & `lake env lean` (Lean 4.32.2) (`rc=0`, `2,289` lines, `104` unique theorems incl. `17` negative controls, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all 72 audited core/audit/NC declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`, zero custom axioms)
  - `broken_model_controls`: `17/17` refuted (`neg_ctrl_stale_m0_valid_sentinel_oob`, `neg_ctrl_v22_idx37_idx124_oob_witnesses`, `neg_ctrl_unrestored_k3_early_bex_false_negative`, `neg_ctrl_broken_fano_bitmask_73_overlaps_25`, `neg_ctrl_chvatal_barrier_refutes_non_tough_graph`, `neg_ctrl_budget_starved_v21_cand_loses_at_n64`, `neg_ctrl_zero_gain_v22_iter_star_loses_mdl`, `neg_ctrl_ref_v17_loses_6t_both_rounds`, `neg_ctrl_v22_lemma2_memorizer_nonpositive`, `neg_ctrl_v22_shuffled_null_nonpositive`, `neg_ctrl_v23_lemma2_memorizer_nonpositive`, `neg_ctrl_v23_shuffled_null_all_pipelines_nonpositive`, `neg_ctrl_v22_e6_unpatched_not_promotable`, `neg_ctrl_v22_e5_unpatched_not_sound`, `neg_ctrl_e6_v23_not_100_percent_solved_honest_boundary`, `neg_ctrl_v22_perm_idx9_bex_boundary_not_zero`, `neg_ctrl_e6_v23_superlinear_not_linear_exact_hc`)
- **PDF Layout:** `tectonic` build of `paper/asymptotic_64v_scaling_v22_v23.tex` -> `paper/asymptotic_64v_scaling_v22_v23.pdf` (`OVERFULL_HBOX: 0`, `PRONOUN_CHECK_TEX: 0`, `PRONOUN_CHECK_ZND: 0`).
