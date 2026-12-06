# `omega-inspector` Audit Receipt — `omega_genesis_v1`

- **Witness Engine:** `src/omsci_omega_genesis_v1.om` — `omega-inspector scan --strict`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_omega_genesis_v1_publish.om` — `omega-inspector scan --strict`: `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-Byte `OMSC01` Capsule:** `paper/omega_genesis_v1.omp`
  - `omh08_x0`: `0x8bd5151f69435c60`
  - `root_digest`: `0xed86f578636267c5`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 20: `rc=61 FAIL`
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook == DGX Spark Grace == Raspberry Pi 5 `hub`):
    `0886f90e21ba3223057c49caa6f8ff5a060a2d3d60faadc214d7d3c3151da4c9`
- **Lean 4.36.0 Verification:** `proofs/OmegaGenesisCapstoneLaw.lean` (`a19aec0e86bac27f98e1abd60edbdf0227ffe957af4b1b1a2a03166ebf96493d`) — `lean -DwarningAsError=true` on both MacBook and Spark: `rc=0`, `22` theorems (`12` broken-model negative controls `neg_ctrl_1..12`), `0 sorry`, `0 native_decide`, standard core axioms only (`[]` / `[propext]` / `[propext, Quot.sound]`).
