# `omega-inspector` & 3-Node Verification Receipt — Paper #158 (`pte10_zsqrt6_class_number2_pair`)

- **Date (UTC):** `2026-12-03`
- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`)
- **Witness Engine:** `src/omsci_pte10_zsqrt6_class_number2_pair.om` (`omega-inspector scan --strict --json`: `rc=0`, `CLEAN`, `max_regs=11`, `reg_over=0`)
- **Manuscript Emitter:** `src/omsci_pte10_zsqrt6_class_number2_pair_publish.om` (`omega-inspector scan --strict --json`: `rc=0`, `CLEAN`; `tectonic` `OVERFULL_HBOX: 0`; `VOICE=[]`)
- **Capsule (`paper/pte10_zsqrt6_class_number2_pair.omp`, 672 B):**
  - `omega-inspector verify-capsule`: `rc=0`, `PASS`, `omh08_x0=0x7558d7629580493d`, `root_digest=0x544099bc0b3dfe8d`
  - 1-bit tamper control (byte 192 XOR 1): `rc=61` (`ERR_TAMPER`)
  - 3-node bit-exact SHA-256 (MacBook, Spark, Pi 5): `7d046f2f928f0e7eac1127b608245c243efb6bfa4facb2f65e9c0b5f9e0a88f5`
- **Lean 4.36.0 (`proofs/Wave2Pte10ZSqrt6.lean`):** `EXIT=0`, `47` decls, `4` zero-axiom `neg_ctrl_*`, `0 sorry`, `0 native_decide`, `0` Mathlib imports.
