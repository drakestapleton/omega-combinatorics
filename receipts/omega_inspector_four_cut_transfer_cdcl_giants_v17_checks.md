# `omega-inspector` Audit Receipt — `four_cut_transfer_cdcl_giants_v17`

- **Witness Engine:** `src/omsci_four_cut_transfer_cdcl_giants_v17.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_four_cut_transfer_cdcl_giants_v17_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/four_cut_transfer_cdcl_giants_v17.omp`
  - `omh08_x0`: `0xed4f861395359263`
  - `root_digest`: `0x5fffe241d7b0a6e2`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_four_cut_transfer_cdcl_giants_v17_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `1e91b765aab293a5ce06eb15a3890e7f48a651f4870cb1113c9fed08b196b403`
- **Lean 4.36.0 Verification:** `proofs/FourCutTransferCdclGiantsLaw.lean` (`f5f5b3974cfcad1f3a31cb8d6f06d6a80d340632956fe39ff008479a96a8da09`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/FourCutTransferCdclGiantsLaw.lean` (`rc=0`, `17.29s` real on Spark / `10.37s` on MacBook, `80` theorems [`17` headline + `9` negative controls + `54` lemmas], `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `26/26` audited declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`, with `cdcl_binary_nogood_sound` and `cdcl_learn_from_forced_pair_refute` depending on `[]` zero axioms)
  - `broken_model_controls`: `9/9` refuted (`neg_ctrl_five_cut_allows_three_segments`, `neg_ctrl_false_nogood_breaks_cdcl`, `neg_ctrl_4cut_assuming_r1_only_unsound`, `neg_ctrl_4cut_prune_used_arc_unsound`, `neg_ctrl_tutte_euler_wrong_faces`, `neg_ctrl_coxeter_not_girth6`, `neg_ctrl_gp15_2_is_hamiltonian`, `neg_ctrl_memorizer_76b_nonpositive`, `neg_ctrl_v17_null_world_nonpositive`)
