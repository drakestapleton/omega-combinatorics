# Ready-to-Send Email Draft — Markus Grassl (`codetables.de` QECC)

> **STATUS: DRAFT ONLY — DO NOT AUTO-SEND.** Review and send manually from `drake@aienos.com`.

- **To:** Markus Grassl (`markus.grassl@ug.edu.pl`)
- **Subject:** New binary QECC lower bounds (`[[189,131,10]]_2`, `[[252,192,10]]_2`, `[[189,137,9]]_2`, + 5 roots spanning 162 entries; checked live Dec 6, 2026)
- **Attachments:** `verify_all_14_root_qecc.m`, `H_189_131_10_GF4.txt`, `H_252_192_10_GF4.txt`, `H_189_137_9_GF4.txt`, `beaten_162_codetables.csv`

---

Dear Dr. Grassl,

I am writing to submit new binary stabilizer quantum error-correcting code lower bounds constructed as Hermitian self-orthogonal additive/linear codes over `GF(4)`. All 8 headline root codes were checked against live `codetables.de` today (`2026-12-06`) and strictly improve the standing lower bound by `+1` distance (propagating to `162` improved `(n, k)` entries via standard subcode and extension rules, listed in `beaten_162_codetables.csv`):

- `[[189, 131, 10]]_2` (live table: `d >= 9`, UB `17`; `[189, 29]_4` generator in `H_189_131_10_GF4.txt`, DOI `10.5281/zenodo.24773141`)
- `[[252, 192, 10]]_2` (live table: `d >= 9`, UB `16`; `[252, 30]_4` generator in `H_252_192_10_GF4.txt`)
- `[[189, 137, 9]]_2` (live table: `d >= 8`, UB `15`; `[189, 26]_4` generator in `H_189_137_9_GF4.txt`)
- `[[210, 158, 9]]_2` (live table: `d >= 8`)
- `[[231, 177, 9]]_2` (live table: `d >= 8`)
- `[[101, 68, 7]]_2` (live table: `d >= 6`)
- `[[104, 71, 7]]_2` (live table: `d >= 6`)
- `[[244, 218, 5]]_2` (live table: `d >= 4`)

I have attached a standalone Magma verification script (`verify_all_14_root_qecc.m`) that constructs the codes directly over `GF(4)`, verifies Hermitian self-orthogonality (`C subseteq C^{\perp_H}`), confirms exact dimension `k = n - 2 * dim(C)`, and checks exact dual minimum distance `MinimumWeight(Dual(C))`, along with the plain-ASCII `GF(4)` parity-check matrices for the three flagship `d=9,10` codes.

**Provenance note:** I am the sole human author; algebraic search orchestration and verification packaging used AI coding assistants alongside my deterministic pure-Omega (`OM-2`) solvers, with every matrix mechanically verified for rank and Hermitian self-orthogonality.

Thank you for maintaining `codetables.de`. Please let me know if any additional Magma or GAP output is helpful.

Best regards,  
M. Drake Stapleton  
`drake@aienos.com`  
ORCID: `0009-0002-6890-7111`
