# `omega-inspector` Audit Receipt — `blossom_snark_exact_bnb_v15`

- **Witness Engine:** `src/omsci_blossom_snark_exact_bnb_v15.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_blossom_snark_exact_bnb_v15_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/blossom_snark_exact_bnb_v15.omp`
  - `omh08_x0`: `0x2756f59d1dcb822e`
  - `root_digest`: `0x4d4a93bb97aa5d81`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_blossom_snark_exact_bnb_v15_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `5a43e40f3a8865b855db2dda62cd99b00daf8311d4c862c0c2f898a728583db4`
- **Lean 4.36.0 Verification:** `proofs/BlossomSnarkExactBnbLaw.lean` (`ca401b51ef2b5aea8c6c7bd9005a3e613245aaf54e4d050608d40aef089749e5`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/BlossomSnarkExactBnbLaw.lean` (`rc=0`, `5.53s` real, `107` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `25` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`, with `e4_hub_pair_branch_partition_complete` and `e4_exact_bnb_sound_complete` depending on `[propext]` only, and `cubic_3ec_blossom_immune` and `v15_ce_edge_profiles` on `[propext, Quot.sound]` only)
  - `broken_model_controls`: `10/10` refuted (`neg_ctrl_blossom_fails_on_cubic_snark`, `neg_ctrl_even_tooth_blossom_unsound`, `neg_ctrl_two_cycle_on_n2_fails`, `neg_ctrl_v15a_negative_marginal_turings`, `neg_ctrl_e4_missing_pair_unsound`, `neg_ctrl_e0_timeouts_on_large_tough`, `neg_ctrl_memorizer_76b_nonpositive`, `neg_ctrl_snark120_null_world_nonpositive`, `neg_ctrl_blossom_violated_forbids_tour`, `neg_ctrl_unsound_pruner_breaks_e4_bnb`)
