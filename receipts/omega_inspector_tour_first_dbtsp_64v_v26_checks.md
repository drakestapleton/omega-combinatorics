# `omega-inspector` Audit Receipt — `tour_first_dbtsp_64v_v26`

- **Witness Engine:** `src/omsci_tour_first_dbtsp_64v_v26.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=46`, `edges=77`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **Fail-Closed Publisher:** `src/omsci_tour_first_dbtsp_64v_v26_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=16`, `edges=23`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `decl_after_fn=0`, `nested_new=0`, `unbounded_while=0`, `witt_xor_guard=0`, `call_cycles=0`.
- **672-Byte `OMSC01` Capsule:** `paper/tour_first_dbtsp_64v_v26.omp`
  - `omh08_x0`: `0x23120e9fca13b9e6`
  - `root_digest`: `0x763af0ef499f6a62`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_tour_first_dbtsp_64v_v26_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `5296094ff040035cf83db4deb9fe207eb81bf7cf8ae3cc1807b4c5271536985e`
- **Lean 4.36.0 Verification:** `proofs/TourFirstDbtsp64Law.lean` (`f8e1c1e5e6ed9bdacced6a87a52327fa606d91c2ddc966ec02cdcf2b0bf102b0`)
  - Standalone zero-Mathlib build: `elan run leanprover/lean4:v4.36.0 lean proofs/TourFirstDbtsp64Law.lean` & `lake env lean` (Lean 4.32.2) (`rc=0`, `2,608` lines, `110` unique theorems incl. `18` negative controls, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all 110/110 audited declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`, zero custom axioms)
  - `broken_model_controls`: `18/18` refuted (`neg_ctrl_unverified_tour_first_breaks_soundness`, `neg_ctrl_dropping_fallthrough_causes_false_negative`, `neg_ctrl_expensive_tour_first_no_cost_savings`, `neg_ctrl_n64_naive_vertex_split_overflows_u64`, `neg_ctrl_arc_branching_missing_out_arc_causes_fn`, `neg_ctrl_symbreak_unsound_on_asymmetric_digraph`, `neg_ctrl_b5_strictly_slower_than_b6_both_suites`, `neg_ctrl_b6_dbtsp64_residual_slower_than_incomplete_b2_pooled`, `neg_ctrl_b6_twelve_dbtsp64_timeouts_not_160_complete`, `neg_ctrl_n64_meredith_three_timeouts_b2_solved_b6_tmo`, `neg_ctrl_b2_incomplete_both_suites`, `neg_ctrl_b3_regression_v24_overhead_not_eliminated_without_tf`, `neg_ctrl_d3_d4_b2_faster_than_b6_regression_v24`, `neg_ctrl_v20star_cal9_raw_turing_negative_at_n64`, `neg_ctrl_ref_v17_loses_6t_mdl_to_v20star_v26`, `neg_ctrl_lemma2_memorizer_nonpositive_v26`, `neg_ctrl_shuffled_null_world_nonpositive_v26`, `neg_ctrl_b4_snark_hypo64_zero_n64_instances`)
- **PDF Layout:** `tectonic` build of `paper/tour_first_dbtsp_64v_v26.tex` -> `paper/tour_first_dbtsp_64v_v26.pdf` (`OVERFULL_HBOX: 0`, `PRONOUN_CHECK_TEX: 0`, `PRONOUN_CHECK_ZND: 0`).
