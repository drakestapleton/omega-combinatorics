# `omega-inspector` Audit Receipt — `ood_directed_tour_v12`

- **Witness Engine:** `src/omsci_ood_directed_tour_v12.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_ood_directed_tour_v12_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/ood_directed_tour_v12.omp`
  - `omh08_x0`: `0x1033eaeb442eb97b`
  - `root_digest`: `0xd57970af35c4cb76`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_ood_directed_tour_v12_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `26b86c9a2ef0e4c24f7a3c5b16afa6281b20c4db9e28cdcb2a0a14506c4872f5`
- **Lean 4.36.0 Verification:** `proofs/OodDirectedTourFastChainLaw.lean` (`417a6e580125d5bd7e4548a7afba37b1a91466d9ca35d6bb69c457b9c0df7cdd`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/OodDirectedTourFastChainLaw.lean` (`rc=0`, `1.45s`, `79` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `30` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`: `1` zero-axiom constructive, `7` `[propext, Quot.sound]`, `22` `[propext, Classical.choice, Quot.sound]`)
  - `broken_model_controls`: `9/9` refuted (`neg_ctrl_chvatal_3sep_4lobes_forbids_tour`, `neg_ctrl_chvatal_equal_lobes_allows_tour`, `neg_ctrl_softcap_drop_wide_unsound`, `neg_ctrl_bipartite_odd_n_no_tour`, `neg_ctrl_v12a_bit_penalty_vs_v11c`, `neg_ctrl_memorizer_nonpositive`, `neg_ctrl_ood_null_world_nonpositive`, `neg_ctrl_reordered_sound_preserves_tour`, `neg_ctrl_joint_twohub_parity_even_only_forbids_tour`)
