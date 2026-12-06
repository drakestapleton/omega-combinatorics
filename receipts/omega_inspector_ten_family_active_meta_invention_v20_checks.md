# `omega-inspector` Audit Receipt — `ten_family_active_meta_invention_v20`

- **Witness Engine:** `src/omsci_ten_family_active_meta_invention_v20.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_ten_family_active_meta_invention_v20_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/ten_family_active_meta_invention_v20.omp`
  - `omh08_x0`: `0xc715dfb55bfe1845`
  - `root_digest`: `0x6ce0048719492d98`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_ten_family_active_meta_invention_v20_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `5fe96d483fb1a1c9878f00e3c86ba018ebc6d355f10fc12b6ad2b63c570622af`
- **Lean 4.36.0 Verification:** `proofs/TenFamilyActiveMetaInventionLaw.lean` (`6b2cb82042dc4faaa29597e71e703efe7b7e1d00faaf750eebee424d5b177e69`)
  - Standalone zero-Mathlib build: `elan run leanprover/lean4:v4.36.0 lean proofs/TenFamilyActiveMetaInventionLaw.lean` & `lake env lean` (`rc=0`, `2,284` lines, `120` unique theorems incl. `12` negative controls, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `30/30` audited declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`; `pipe_composition_sound` depends on `[]` zero axioms)
  - `broken_model_controls`: `12/12` refuted (`neg_ctrl_kraft_sum_exceeds_one`, `neg_ctrl_unsound_pipeline_fn_pos`, `neg_ctrl_appending_distractor_loses_mdl`, `neg_ctrl_subsumed_op_dm_strictly_weaker`, `neg_ctrl_ref_v17_cannot_beat_v20_star_equal_catches`, `neg_ctrl_memorizer_84b_positive_turing_impossible`, `neg_ctrl_shuffled_null_world_positive_turing_impossible`, `neg_ctrl_random_never_beats_active_any_seed`, `neg_ctrl_blossom_lp_edmonds_wall_loses_mdl`, `neg_ctrl_wide_lp_drop_unsound`, `neg_ctrl_relabeling_mismatch_impossible`, `neg_ctrl_sound_v20_star_rejects_tour_absurd`)
