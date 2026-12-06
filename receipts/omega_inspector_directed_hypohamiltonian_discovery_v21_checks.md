# `omega-inspector` Audit Receipt — `directed_hypohamiltonian_discovery_v21`

- **Witness Engine:** `src/omsci_directed_hypohamiltonian_discovery_v21.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_directed_hypohamiltonian_discovery_v21_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `max_regs=14`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/directed_hypohamiltonian_discovery_v21.omp`
  - `omh08_x0`: `0xa8b3874b573c40eb`
  - `root_digest`: `0x75ab1fe2873b5e4f`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_directed_hypohamiltonian_discovery_v21_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `fe6b074fa92da7f5be483b6539d432e7c7217710c376925f7c2173f055a0c7b2`
- **Lean 4.36.0 Verification:** `proofs/DirectedHypohamiltonianDiscoveryLaw.lean` (`40df0035b15464f78c5cb26a9a2107c2202c70e7bf92c5e5f7ca02542c69296a`)
  - Standalone zero-Mathlib build: `elan run leanprover/lean4:v4.36.0 lean proofs/DirectedHypohamiltonianDiscoveryLaw.lean` & `lake env lean` (`rc=0`, `2,772` lines, `116` unique theorems incl. `16` negative controls, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all audited declarations strictly subsets of `[propext, Classical.choice, Quot.sound]`, zero custom axioms)
  - `broken_model_controls`: `16/16` refuted (`neg_ctrl_min_outdeg_one_not_hypohamiltonian`, `neg_ctrl_min_indeg_one_not_hypohamiltonian`, `neg_ctrl_too_few_arcs_not_hypohamiltonian`, `neg_ctrl_non_hypo_dfj_cut_violation`, `neg_ctrl_y3_plus_repair_arc_breaks_non_hamiltonicity`, `neg_ctrl_y3_delete_arc_breaks_hypohamiltonicity`, `neg_ctrl_w7_plus_repair_arc_breaks_non_hamiltonicity`, `neg_ctrl_o9_plus_repair_arc_breaks_non_hamiltonicity`, `neg_ctrl_y3_not_strictly_oriented`, `neg_ctrl_unsound_ppl6_omitting_pair_fn_pos`, `neg_ctrl_sound_v21_cand_rejects_tour_absurd`, `neg_ctrl_relabeling_mismatch_impossible`, `neg_ctrl_punitive_8b_mdl_loses_to_v20_star`, `neg_ctrl_memorizer_84b_positive_turing_impossible`, `neg_ctrl_shuffled_null_world_positive_turing_impossible`, `neg_ctrl_zero_tour_overhead_claim_false`)
