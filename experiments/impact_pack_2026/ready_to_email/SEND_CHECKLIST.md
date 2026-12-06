# Ready-to-Email External World-Record Bundles — 1-Page Send Checklist

**Sender:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)  
**Audited Live Against External Tables:** `2026-12-06`  
**Status:** **4 email bundles packaged and checksummed below — ZERO emails sent automatically.** Open each draft, attach the corresponding `.tar.gz`, and send manually from `drake@aienos.com`.

| # | Maintainer & `To:` | `Subject:` | Attachment Path (`.tar.gz`) | Size | SHA-256 | Ready Email Draft |
|---:|:---|:---|:---|---:|:---|:---|
| 1 | **Andries E. Brouwer** (`aeb@cwi.nl`) | `13 new lower bounds for binary constant-weight codes A(n,d,w) (checked against Andw.html, Dec 6, 2026)` | `experiments/impact_pack_2026/ready_to_email/brouwer_cwc_13_unbeaten.tar.gz` | `82 KB` | `f6d45ec791f4d4f793eca318ab2613eec476f5a9f5e0e937e5929729a3275215` | `experiments/impact_pack_2026/packets/brouwer_cwc_13_unbeaten/EMAIL_DRAFT_BROUWER.md` |
| 2 | **Alexandre Sedoglavic** (`alexandre.sedoglavic@univ-lille.fr`) | `71 new exact matrix multiplication schemes over Z_T = {-1,0,+1} and Z[1/2] (verified vs live fmm.univ-lille.fr, Dec 6, 2026)` | `experiments/impact_pack_2026/ready_to_email/lille_fmm_71_unbeaten.tar.gz` | `752 KB` | `c837f87219bc371e3dec3d00d5424ce9eddcea0e85b5033ecefb9f0fbfcd0d7c` | `experiments/impact_pack_2026/packets/lille_fmm_71_unbeaten/EMAIL_DRAFT_LILLE.md` |
| 3 | **Markus Grassl** (`markus.grassl@ug.edu.pl`) | `New binary QECC lower bounds ([[189,131,10]]_2, [[252,192,10]]_2, [[189,137,9]]_2, + 5 roots spanning 162 entries; checked live Dec 6, 2026)` | `experiments/impact_pack_2026/ready_to_email/codetables_qecc_162_unbeaten.tar.gz` | `15 KB` | `38d04d4818dc70ae498590ee5d41bb321677a8554663a033d35758c96e74965a` | `experiments/impact_pack_2026/packets/codetables_qecc_162_unbeaten/EMAIL_DRAFT_CODETABLES.md` |
| 4 | **Janez Brest, Borko Bošković, Miroslav Dimitrov** (`janez.brest@um.si`, `borko.boskovic@um.si`, `miroslav.dimitrov@math.bas.bg`) | `New LABS world records: skew-symmetric N=235 (E=3005, F=9.1889, -96) + 7 records N in [376, 442] (-1,260 total)` | `experiments/impact_pack_2026/ready_to_email/labs_n235_w5_unbeaten.tar.gz` | `2.2 KB` | `4e77fba241c5348bd9d8f1826ae3e4f5e9f4b868a6ee813f351bfea180cb82e4` | `experiments/impact_pack_2026/packets/labs_n235_w5_unbeaten/EMAIL_DRAFT_LABS.md` |

## Pre-Send Verification Summary
- **Bundle 1 (Brouwer CWC):** 13/13 `.H` files strictly beat live `Andw.html` (`+104` codewords); beaten `A(32,12,15)=642 < 646^Doe` excluded.
- **Bundle 2 (Lille FMM):** 71/71 schemes strictly beat live `fmm.univ-lille.fr` (`-3,337` multiplications saved; `<9,16,19:1674>` verified over all `7,485,696` Brent equations).
- **Bundle 3 (`codetables.de` QECC):** 8/8 headline roots (`162` derived `(n,k)` entries) strictly beat live `codetables.de` by `+1` distance, with standalone Magma script `verify_all_14_root_qecc.m`.
- **Bundle 4 (LABS):** `N=235` (`E=3005`, `F=9.1889`, skew-symmetric) + 7 W5 records (`-1,260` energy), axiom-free Lean 4.36.0 proof (`proofs/LabsWorldRecordsW5.lean`), Zenodo DOI `10.5281/zenodo.24748121`.
- **Covering Arrays (`chrispbsmolen/ca-tools`):** Handled via live fork PR rather than email (see `../phase4_submission_log.md`).
