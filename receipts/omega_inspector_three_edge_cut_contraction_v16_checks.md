# `omega-inspector` Audit Receipt — `three_edge_cut_contraction_v16`

- **Witness Engine:** `src/omsci_three_edge_cut_contraction_v16.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_three_edge_cut_contraction_v16_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/three_edge_cut_contraction_v16.omp`
  - `omh08_x0`: `0x5b55d61278790d4e`
  - `root_digest`: `0xc1f5695a4646c4c3`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_three_edge_cut_contraction_v16_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `ac25bd94e99a4e0d54b6531817c4b6b426bfb2890f962336d9f6e60f8a1a267b`
- **Lean 4.36.0 Verification:** `proofs/ThreeEdgeCutModuleContractionLaw.lean` (`4a8bf690d9a7b90660717b7af4b44923f219c33e392eeb08c086010d00f8fb4a`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/ThreeEdgeCutModuleContractionLaw.lean` (`rc=0`, `7.69s` real, `70` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `25` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`, with `op_3cut_contract_zero_transfer_refutes` depending on `[]` zero axioms)
  - `broken_model_controls`: `9/9` refuted (`neg_ctrl_four_cut_allows_two_segments`, `neg_ctrl_lossy_contraction_creates_spurious_tour`, `neg_ctrl_one_cut_forbids_tour`, `neg_ctrl_port_inside_3cut_unsound`, `neg_ctrl_overlapping_3cuts_unsound`, `neg_ctrl_k3_misses_triangle_free_k23`, `neg_ctrl_memorizer_76b_nonpositive`, `neg_ctrl_v16_null_world_nonpositive`, `neg_ctrl_e4_dense_regression_honest`)
