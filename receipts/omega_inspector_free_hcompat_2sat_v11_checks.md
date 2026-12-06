# `omega-inspector` Audit Receipt — `free_hcompat_2sat_v11`

- **Witness Engine:** `src/omsci_free_hcompat_2sat_v11.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_free_hcompat_2sat_v11_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/free_hcompat_2sat_v11.omp`
  - `omh08_x0`: `0x1c71578e2277ff78`
  - `root_digest`: `0x88564476725b84c4`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_free_hcompat_2sat_v11_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `ad52d9a58853f5d42e70a18a511944ed0cb06cba35b7b5720471a904d2b96af2`
- **Lean 4.36.0 Verification:** `proofs/FreeHCompatTwoSatLaw.lean` (`fd66edfb8733c3989a661da584a05e4e83dabb7a01bbf8fdb4a972d77a0814fa`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/FreeHCompatTwoSatLaw.lean` (`rc=0`, `1.34s`, `77` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `33` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`: `12` zero-axiom constructive, `5` `[propext, Quot.sound]`, `16` `[propext, Classical.choice, Quot.sound]`)
  - `broken_model_controls`: `9/9` refuted (`neg_ctrl_two_sat_beats_ac3`, `neg_ctrl_ac3_empty_forbids_tour`, `neg_ctrl_two_sat_unsat_forbids_tour`, `neg_ctrl_wide_hub_drop_unsound`, `neg_ctrl_v11b_trails_v11a_equal_bit`, `neg_ctrl_joint_2hub_forbids_tour_when_empty`, `neg_ctrl_forced_literal_cannot_hold_on_tour`, `neg_ctrl_memorizer_nonpositive`, `neg_ctrl_free_hcompat_missing_edge_forbids_tour`)
