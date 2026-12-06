# `omega-inspector` Audit Receipt — `exact_directed_bottleneck_atsp_v24`

- **Witness Engine:** `src/omsci_exact_directed_bottleneck_atsp_v24.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=45`, `edges=77`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **Fail-Closed Publisher:** `src/omsci_exact_directed_bottleneck_atsp_v24_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **672-Byte `OMSC01` Capsule:** `paper/exact_directed_bottleneck_atsp_v24.omp`
  - `omh08_x0`: `0x8fce345d05292d6f`
  - `root_digest`: `0x53c7bf089e8f7750`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 200: `rc=61 FAIL` (`omsci_exact_directed_bottleneck_atsp_v24_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `e46cac6ecfb3d09510078dad930ab341162e4fd99e05267f030d79f2bd3eaeb1`
- **Lean 4.36.0 Verification:** `proofs/ExactDirectedBottleneckAtspLaw.lean` (`d4e81eb901f7a18648abfcf1f499f7397e1ce7e6d200f03c39c38cc9471bc329`)
  - Standalone zero-Mathlib build: `elan run leanprover/lean4:v4.36.0 lean proofs/ExactDirectedBottleneckAtspLaw.lean` & `lake env lean` (Lean 4.32.2) (`rc=0`, `2,367` lines, `127` unique theorems incl. `18` negative controls, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all 91 audited core/audit/NC declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`, zero custom axioms)
  - `broken_model_controls`: `18/18` refuted (`neg_ctrl_bap_sc_gap_not_exact`, `neg_ctrl_unsound_refuter_overshoots_optimum`, `neg_ctrl_non_monotone_predicate_breaks_binary_search`, `neg_ctrl_wrong_predecessor_not_exact_cert`, `neg_ctrl_non_bijective_map_fails_relabeling_invariance`, `neg_ctrl_b4_slower_than_b3_even_on_poly130`, `neg_ctrl_b4_two_timeouts_d2_witnesses`, `neg_ctrl_b3_feasible_probe_overhead_vs_b2`, `neg_ctrl_b0_b1_b2_b4_incomplete_on_dbtsp160`, `neg_ctrl_b4_perm160_poly_mm_nonzero`, `neg_ctrl_d4_upper_bound_n30_not_32`, `neg_ctrl_v20star_30_irreducible_boundary_misses`, `neg_ctrl_ref_v17_loses_6t_mdl_to_v20star`, `neg_ctrl_older_rules_negative_turing_unif`, `neg_ctrl_lemma2_memorizer_nonpositive`, `neg_ctrl_shuffled_null_world_nonpositive`, `neg_ctrl_b4_node_count_illusion_not_wallclock_win`, `neg_ctrl_prefreeze_lindgren16_not_poly_cert`)
- **PDF Layout:** `tectonic` build of `paper/exact_directed_bottleneck_atsp_v24.tex` -> `paper/exact_directed_bottleneck_atsp_v24.pdf` (`OVERFULL_HBOX: 0`, `PRONOUN_CHECK_TEX: 0`, `PRONOUN_CHECK_ZND: 0`).
