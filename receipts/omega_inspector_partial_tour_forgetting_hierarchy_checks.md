# `omega-inspector` Audit Receipt — `partial_tour_forgetting_hierarchy`

- **Witness Engine:** `src/omsci_partial_tour_forgetting_hierarchy.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=39`, `max_regs=14`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_partial_tour_forgetting_hierarchy_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=16`, `max_regs=14`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/partial_tour_forgetting_hierarchy.omp`
  - `omh08_x0`: `0xdfb51acfb867c28d`
  - `root_digest`: `0x124705816c3df000`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `rc=61 FAIL` (`omsci_partial_tour_forgetting_hierarchy_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `771863d0ac1f1d602a54d6913853f28696ebb9ba32b2cdfed49b472364335aeb`
- **Lean 4 Verification:** `proofs/PartialTourForgettingHierarchy.lean` (`30f6f97a367cb8e74e62fd901e96bb3d1db3256249546364978dd45e62fe0cf2`)
  - DGX Spark build (`~/workspace/lean-verify`, `lake env lean`): `rc=0`, `46` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` custom axioms, `0` warnings.
  - `#print axioms`: `[propext, Classical.choice, Quot.sound]` (all `46` axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`).
  - `broken_model_controls`: `4/4` refuted (`r_deg_counterexample_refuted`, `neg_ctrl_r_deg_end_counterexample_refuted`, `r_orbit_count_counterexample_refuted`, `neg_ctrl_ie_parity_even_nonzero`).
- **Dual-Platform Replay Parity:** `experiments/ham_tour_discovery/merge_quotient/replay_merge.sh` — `15/15` pure-`OM-2` `.om` files `omega-inspector --strict` CLEAN, `27/27` pinned SHA-256 streams bit-identical between DGX Spark (`aarch64`) and Apple Silicon MacBook (`a64macos`), `verify_merge` `fail=0`, `unk=0`.
