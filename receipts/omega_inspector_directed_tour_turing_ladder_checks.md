# `omega-inspector` Audit Receipt — `directed_tour_turing_ladder`

- **Witness Engine:** `src/omsci_directed_tour_turing_ladder.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_directed_tour_turing_ladder_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/directed_tour_turing_ladder.omp`
  - `omh08_x0`: `0x8c56ad37f7457ec6`
  - `root_digest`: `0xac8ee6fd9b16438f`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_directed_tour_turing_ladder_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `fff9748158335669eb1e61a4457c13de10dd448a338035ff66d495b84015f170`
- **Lean 4.36.0 Verification:** `proofs/DirectedTourTuringLadderLaw.lean` (`98a663af133299c642f9f8fe3d7d37901226ad7622b2a1d6b141e208c303eb5a`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/DirectedTourTuringLadderLaw.lean` (`rc=0`, `1.407s`, `71` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `31` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`)
  - `broken_model_controls`: `7/7` refuted (`neg_ctrl_hall_on_tour`, `neg_ctrl_dm_split_on_tour`, `neg_ctrl_even_parity_on_tour`, `neg_ctrl_unsound_budget_drop`, `neg_ctrl_v8a_misses_v7ce1`, `neg_ctrl_v8a_misses_v7ce2`, `neg_ctrl_memorizer_nonpositive`)
