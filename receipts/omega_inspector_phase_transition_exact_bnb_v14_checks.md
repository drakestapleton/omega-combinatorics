# `omega-inspector` Audit Receipt — `phase_transition_exact_bnb_v14`

- **Witness Engine:** `src/omsci_phase_transition_exact_bnb_v14.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_phase_transition_exact_bnb_v14_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/phase_transition_exact_bnb_v14.omp`
  - `omh08_x0`: `0xb5bac31035cd6939`
  - `root_digest`: `0xb21c1be309543f09`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_phase_transition_exact_bnb_v14_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `938507fda34731058a681c2b173e4f5463088ca17399107092fb6e0ce78a7f36`
- **Lean 4.36.0 Verification:** `proofs/PhaseTransitionExactBnbLaw.lean` (`ec8c47079d4ff89f9bb6fb005ec38d770d7956b6265b8333d2da3e07bf3b5bc7`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/PhaseTransitionExactBnbLaw.lean` (`rc=0`, `2.76s`, `111` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `23` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`, with `bnb_branch_partition_complete` and `bnb_sound_pruner_exact` depending on zero axioms)
  - `broken_model_controls`: `10/10` refuted (`neg_ctrl_unsound_pruner_breaks_bnb`, `neg_ctrl_unverified_probe_unsound`, `neg_ctrl_missing_branch_child_unsound`, `neg_ctrl_dfj_lp_feasible_does_not_imply_tour`, `neg_ctrl_v5_parity_negative_on_phase1050`, `neg_ctrl_ra9_fails_at_phase_peak`, `neg_ctrl_memorizer_76b_nonpositive`, `neg_ctrl_phase1050_null_world_nonpositive`, `neg_ctrl_e3_fast_tour_probe_cannot_certify_trap`, `neg_ctrl_v14_unified_rejects_tour_absurd`)
