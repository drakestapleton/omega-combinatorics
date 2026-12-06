# `omega-inspector` & 3-Node Verification Receipt — Paper #159 (`pte10_zsqrt2_final_gap_world_record`)

- **Date (UTC):** `2026-12-03`
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Witness Engine:** `src/omsci_pte10_zsqrt2_final_gap_world_record.om` (`omega-inspector scan --strict --json`: `rc=0`, `CLEAN`, `max_regs=11`, `reg_over=0`)
- **Manuscript Emitter:** `src/omsci_pte10_zsqrt2_final_gap_world_record_publish.om` (`omega-inspector scan --strict --json`: `rc=0`, `CLEAN`; `tectonic` `OVERFULL_HBOX: 0`; `VOICE=[]`)
- **Capsule (`paper/pte10_zsqrt2_final_gap_world_record.omp`, 672 B):**
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`, `omh08_x0=0x8c4177b1db27529e`, `root_digest=0xe69ed08b64bba614`
  - 1-bit tamper control (byte 192 XOR 1): `rc=61` (`ERR_TAMPER`)
  - 3-node bit-exact SHA-256 (MacBook, Spark, Pi 5): `d1c54889c17cd526851f45c924e5cf803d33515caa87a7304dc1121e9694b567`
- **Lean 4.36.0 (`proofs/Wave3Pte10ZSqrt2.lean`):** `EXIT=0`, `39` decls, `4` zero-axiom `neg_ctrl_*`, `0 sorry`, `0 native_decide`, `0` Mathlib imports.
