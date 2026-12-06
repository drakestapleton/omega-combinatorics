# `omega-inspector` Audit Receipt — `single_portal_triangle_contraction_ce15`

- **Witness Engine:** `src/omsci_single_portal_triangle_contraction_ce15.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_single_portal_triangle_contraction_ce15_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `param_over6=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/single_portal_triangle_contraction_ce15.omp`
  - `omh08_x0`: `0x784708bbd7c992a5`
  - `root_digest`: `0x9a4a3340405c66cf`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_single_portal_triangle_contraction_ce15_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `9686e014e180ccc0af26dc8eadedbd2e522511b8430c70cad5240c24d7a2eba0`
- **Lean 4.36.0 Verification:** `proofs/SinglePortalTriangleContractionLaw.lean` (`18bfc43ff0f9cccddddca7afe19e37b93898b84648466ac81735786406d96fa9`)
  - Spark standalone zero-Mathlib build: `~/.elan/bin/lean proofs/SinglePortalTriangleContractionLaw.lean` (`rc=0`, `2.862s` real, `60` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `22` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`, with `cross_cluster_liftback_sound` depending on `[]` zero axioms)
  - `broken_model_controls`: `9/9` refuted (`neg_ctrl_two_portal_triangle_unsound`, `neg_ctrl_overlapping_triangles_unsound`, `neg_ctrl_port_in_triangle_unsound`, `neg_ctrl_k3_n4_edge_case`, `neg_ctrl_forbid_tour_on_dead_triangle`, `neg_ctrl_memorizer_76b_nonpositive`, `neg_ctrl_ce15_null_world_nonpositive`, `neg_ctrl_v14ce1_four_tours_distinct`, `neg_ctrl_v14ce1_missing_repair_arc_no_tour`)
