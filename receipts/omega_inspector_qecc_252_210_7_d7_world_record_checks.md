# `omega-inspector` & 3-Node Verification Receipt — Paper #157 (`qecc_252_210_7_d7_world_record`)

- **Date (UTC):** `2026-12-03`
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Paper:** Live Dec 2026 `codetables.de` `d = 7` QECC World Record `[[252, 210, 7]]_2` (+3 induced records)
- **Witness Engine:** `src/omsci_qecc_252_210_7_d7_world_record.om`
  - `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=56`, `max_regs=11`, `reg_over=0`, `decl_after_fn=0`, `unbounded_while=0`, `call_cycles=0`
- **Manuscript Emitter:** `src/omsci_qecc_252_210_7_d7_world_record_publish.om`
  - `omega-inspector scan --strict --json`: `rc=0`, `verdict=CLEAN`, `functions=4`, `max_regs=4`, `reg_over=0`, `decl_after_fn=0`
  - `tectonic` build: `OVERFULL_HBOX: 0`
  - Sole-author voice check (`\b(we|our|us|ourselves)\b`): `0` hits
- **Capsule Verification (`paper/qecc_252_210_7_d7_world_record.omp`, 672 B):**
  - `omega-inspector verify-capsule`: `rc=0`, `verdict=PASS`, `omh08_x0=0x5c47ddb2b1dc05ad`, `root_digest=0x415f64cff9a96d86`
  - 1-bit tamper control (byte 192 XOR 1): `rc=61` (`ERR_TAMPER`)
  - 3-node bit-exact SHA-256 parity (MacBook `a64macos`, Spark Grace `aarch64`, Pi 5 `hub` `aarch64`):
    `10eabb3c3870d923248075407b79b74196fc942560a1854082224073bc7969e8` (`3NODE_PARITY_P157=PASS`)
- **Lean 4.36.0 Kernel Audit (`proofs/QuantumQECC252D7W2.lean`):**
  - `EXIT_CODE=0`, `11` theorems, `4` `neg_ctrl_*`, `0 sorry`, `0 native_decide`, `0` Mathlib imports, all axioms `<= {propext, Quot.sound}`
