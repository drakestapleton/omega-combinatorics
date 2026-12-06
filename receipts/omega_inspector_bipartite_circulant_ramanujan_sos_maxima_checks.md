# Omega Inspector & OMSC01 Verification Receipt — Paper #177 (`bipartite_circulant_ramanujan_sos_maxima`)

- **Author:** `Stapleton, M. Drake` (ORCID `0009-0002-6890-7111`)
- **Date (UTC):** `2026-12-03`
- **Paper:** `paper/bipartite_circulant_ramanujan_sos_maxima.pdf` (`OVERFULL_HBOX: 0`, sole-author voice `0` hits for `we`/`our`/`us`/`ourselves`)
- **Pure OM-2 Capsule Engine:** `src/omsci_bipartite_circulant_ramanujan_sos_maxima.om` (`omega-inspector scan --strict --json` -> `rc=0, verdict=CLEAN, max_regs=11, reg_warn=0, reg_over=0, param_over6=0, decl_after_fn=0`)
- **Pure OM-2 Publisher:** `src/omsci_bipartite_circulant_ramanujan_sos_maxima_publish.om` (`omega-inspector scan --strict --json` -> `rc=0, verdict=CLEAN, max_regs=5, reg_warn=0`)
- **OMSC01 Capsule (672 B):** `X0=0xcc533af4a1df1669`, `ROOT=0xef3086e5c42fa7af`, `GATES=6/6 PASS`, `SHA-256 = 12ef2f40b13b658ef8f8ed44af3dd2f6d302826d2e5bcad122dc511321409b4c` (bit-exact across MacBook `a64macos` and Pi 5 `aarch64`; `verify-capsule rc=0 PASS`; 1-bit tamper at byte 192 -> `rc=61 FAIL`)
- **Lean 4 Proof:** `proofs/Wave6BipartiteRamanujan.lean` (`EXIT=0`, `13` declarations, `0 sorry`, `0 native_decide`, `4` literal `neg_ctrl_*`)
- **AI Tooling Disclosure:** I am the sole human author; I used an AI research assistant for pure seeded OM-2 authoring, Lean 4 scripting, and verification automation, and independently machine-verified every mathematical claim.
