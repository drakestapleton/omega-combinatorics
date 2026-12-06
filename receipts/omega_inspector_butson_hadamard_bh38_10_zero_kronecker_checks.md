# Omega Inspector & OMSC01 Verification Receipt — Paper #176 (`butson_hadamard_bh38_10_zero_kronecker`)

- **Author:** `Stapleton, M. Drake` (ORCID `0009-0002-6890-7111`)
- **Date (UTC):** `2026-12-03`
- **Paper:** `paper/butson_hadamard_bh38_10_zero_kronecker.pdf` (`OVERFULL_HBOX: 0`, sole-author voice `0` hits for `we`/`our`/`us`/`ourselves`)
- **Pure OM-2 Capsule Engine:** `src/omsci_butson_hadamard_bh38_10_zero_kronecker.om` (`omega-inspector scan --strict --json` -> `rc=0, verdict=CLEAN, max_regs=11, reg_warn=0, reg_over=0, param_over6=0, decl_after_fn=0`)
- **Pure OM-2 Publisher:** `src/omsci_butson_hadamard_bh38_10_zero_kronecker_publish.om` (`omega-inspector scan --strict --json` -> `rc=0, verdict=CLEAN, max_regs=5, reg_warn=0`)
- **OMSC01 Capsule (672 B):** `X0=0xd962204705040a7f`, `ROOT=0x404a7ac7ff9bc864`, `GATES=6/6 PASS`, `SHA-256 = 2a14e81ac009e4ff1f7398c30c0016f6fc05ae733214d4fe653d87d19951ed8e` (bit-exact across MacBook `a64macos` and Pi 5 `aarch64`; `verify-capsule rc=0 PASS`; 1-bit tamper at byte 192 -> `rc=61 FAIL`)
- **Lean 4.36.0 Proof:** `proofs/ButsonBH38Q10W8.lean` (`EXIT=0`, `12` declarations, `0 sorry`, `0 native_decide`, zero-axiom `bh38_q10_exact_hadamard`, `4` literal `neg_ctrl_*`)
- **AI Tooling Disclosure:** I am the sole human author; I used an AI research assistant for pure seeded OM-2 authoring, Lean 4.36.0 scripting, and verification automation, and independently machine-verified every mathematical claim.
