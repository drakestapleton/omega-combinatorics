# `omega-inspector` & `OMSC01` Verification Receipt — `forced_chain_contraction_phase_diagram` (Paper #330)

- **Date:** 2026-12-04
- **Witness Engine:** `src/omsci_forced_chain_contraction_phase_diagram.om`
  - `omega-inspector scan --strict --json`: `rc=0`, `verdict: CLEAN`, `functions: 36`, `max_regs: 14`, `reg_over: 0`, `param_over6: 0`, `call_cycles: 0`, `zeon_retry_trap: 0`.
- **Fail-Closed Publisher:** `src/omsci_forced_chain_contraction_phase_diagram_publish.om`
  - `omega-inspector scan --strict --json`: `rc=0`, `verdict: CLEAN`, `functions: 16`, `max_regs: 14`, `reg_over: 0`, `param_over6: 0`, `call_cycles: 0`, `zeon_retry_trap: 0`.
- **Experiment Engines:** `experiments/ham_tour_discovery/merge_quotient/contract_bench.om` (`rc=0 CLEAN`, `96` fns, `max_regs=14`, `reg_over=0`) & `ie_bench.om` (`rc=0 CLEAN`, `70` fns, `max_regs=15`, `reg_over=0`).
- **3-Node Bit-Exact 672-Byte `OMSC01` Capsule (`paper/forced_chain_contraction_phase_diagram.omp`):**
  - Apple Silicon MacBook (`a64macos`): `d94aef62fd9fad67051251d640b73a8d7329679562fa7953003aba31b69efc45`
  - DGX Spark Grace (`aarch64`): `d94aef62fd9fad67051251d640b73a8d7329679562fa7953003aba31b69efc45`
  - Raspberry Pi 5 `hub` (`aarch64`): `d94aef62fd9fad67051251d640b73a8d7329679562fa7953003aba31b69efc45`
  - `omh08_x0`: `0x1422e02c2ff6a3a1`
  - `root_digest`: `0x9c6912aabb3381e8`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 192: `omega-inspector verify-capsule` `rc=61 FAIL`, publisher `rc=61` with `0` bytes emitted.
- **Lean 4 Kernel Gate (`proofs/ForcedChainContractionPhaseLaw.lean`):**
  - SHA-256: `d298590319fad89ba6f189d2da6372d26d959f64ff15c118635274c46e6480b7`
  - `lake env lean` on DGX Spark: `rc=0`, `0` errors, `0` warnings, `12/12` theorems PASS, `4/4` broken-model negative controls (`neg_ctrl_nonforced_contract_unsound`, `neg_ctrl_premature_2cycle_creates_bogus_loop`, `neg_ctrl_premature_sf_shortcut_breaks_k2`, `neg_ctrl_even_mod_bit0_bias`), `0 sorry`, `0 native_decide`, `#print axioms`: `[propext, Classical.choice, Quot.sound]` only.
- **PDF & Metadata Gate:** `OVERFULL_HBOX=0`, `PLURAL_HITS=0`, `JSON_OK=1`, `33/33` dual-platform `replay_merge.sh` SHA-256 parity (`DGX Spark == MacBook`), `receipt-lint-cli.js check REPORT.md`: `PASS (0 errors, 0 warnings)`.
