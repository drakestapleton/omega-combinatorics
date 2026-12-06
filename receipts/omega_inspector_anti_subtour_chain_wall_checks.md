# `omega-inspector` Audit Receipt — `anti_subtour_chain_wall`

- **Witness Engine:** `src/omsci_anti_subtour_chain_wall.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_anti_subtour_chain_wall_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/anti_subtour_chain_wall.omp`
  - `omh08_x0`: `0x038df85ec362f65c`
  - `root_digest`: `0xbd0dfa272cb36183`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_anti_subtour_chain_wall_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `00f843fb888ae684f8a45efa1eaf4b836e7e763543fdae7259eea61436ef82f2`
- **Lean 4.36.0 Verification:** `proofs/AntiSubtourChainFixedPointLaw.lean` (`05f231d707c89c5244186c52d040c1ddd2176332238df85afe6c655b802cd66e`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/AntiSubtourChainFixedPointLaw.lean` (`rc=0`, `3.422s`, `76` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `42` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`: `3` zero-axiom constructive, `7` `[propext, Quot.sound]`, `32` `[propext, Classical.choice, Quot.sound]`)
  - `broken_model_controls`: `8/8` refuted (`neg_ctrl_chain_delete_full_cycle_unsound`, `neg_ctrl_unforced_chain_delete_unsound`, `neg_ctrl_tour_forbids_forced_subcycle`, `neg_ctrl_v9a_misses_v9sep1`, `neg_ctrl_v10c_dominated_by_v10b`, `neg_ctrl_budget_drop_v10b_unsound`, `neg_ctrl_memorizer_nonpositive`, `neg_ctrl_subtour_cut_on_tour`)
