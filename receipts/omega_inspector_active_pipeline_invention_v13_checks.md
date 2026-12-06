# `omega-inspector` Audit Receipt — `active_pipeline_invention_v13`

- **Witness Engine:** `src/omsci_active_pipeline_invention_v13.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_active_pipeline_invention_v13_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/active_pipeline_invention_v13.omp`
  - `omh08_x0`: `0x1014e976d1815b01`
  - `root_digest`: `0x64b48abda61230d8`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_active_pipeline_invention_v13_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `8fb72f72d6909dc2330ee839ddd052ccb6a1f0276e8a15d3576038c656e483e3`
- **Lean 4.36.0 Verification:** `proofs/ActivePipelineInventionLaw.lean` (`8423dc7453376a49cd4e1e586fae77ec9040f72df7c8de33d6140f2e9bfc52a6`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/ActivePipelineInventionLaw.lean` (`rc=0`, `1.57s`, `86` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `24` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`: `pipe_composition_sound` and `neg_ctrl_kraft_violation_invalid` use zero axioms; `wide_lp_gating_sound`, `turing_diff_baseline_invariant`, `v13ce1_wide_hub_diagnosis`, and `neg_ctrl_no_universal_dominant_pipeline` use only `[propext, Quot.sound]`)
  - `broken_model_controls`: `10/10` refuted (`neg_ctrl_kraft_violation_invalid`, `neg_ctrl_unsound_op_breaks_pipe`, `neg_ctrl_no_universal_dominant_pipeline`, `neg_ctrl_wide_lp_drop_unsound`, `neg_ctrl_memorizer_80b_nonpositive`, `neg_ctrl_ood600_null_world_nonpositive`, `neg_ctrl_random_zero_perfect_seeds`, `neg_ctrl_v12c_misses_tough50`, `neg_ctrl_dfj_subtour_cut_violated_forbids_tour`, `neg_ctrl_sound_pipe_rejects_tour_absurd`)
