# Ready-to-Send Email Draft — Andries E. Brouwer (`Andw.html` Constant-Weight Codes)

> **STATUS: DRAFT ONLY — DO NOT AUTO-SEND.** Review and send manually from `drake@aienos.com`.

- **To:** Andries E. Brouwer (`aeb@cwi.nl`)
- **Subject:** 13 new lower bounds for binary constant-weight codes `A(n,d,w)` (checked against `Andw.html`, Dec 6, 2026)
- **Attachments:** `codes/*.H` (all 13 `$BASE=16` hex code files in `experiments/impact_pack_2026/packets/brouwer_cwc_13_unbeaten/codes/`)

---

Dear Prof. Brouwer,

I am writing to submit 13 new binary constant-weight code lower bounds that strictly improve the current `Andw.html` table as checked today (`2026-12-06`). All 13 codes are attached in standard `$BASE=16` `.H` format (one hex codeword per line):

- `A(30, 10, 15) >= 1523` (current table: `1458`, `+65`; file `a30.10.15.1523H`)
- `A(28, 12, 11) >= 71` (current table: `65^Nu`, `+6`; file `a28.12.11.71H`)
- `A(28, 8, 14) >= 6398` (current table: `6392^Cha`, `+6`; file `a28.8.14.6398H`)
- `A(29, 12, 12) >= 129` (current table: `124^Mur`, `+5`; file `a29.12.12.129H`)
- `A(30, 12, 15) >= 309` (current table: `304^Sta`, `+5`; file `a30.12.15.309H`)
- `A(27, 12, 11) >= 58` (current table: `54^c`, `+4`; file `a27.12.11.58H`)
- `A(31, 10, 14) >= 1781` (current table: `1777^Mea`, `+4`; file `a31.10.14.1781H`)
- `A(27, 8, 12) >= 3396` (current table: `3393^Mea`, `+3`; file `a27.8.12.3396H`)
- `A(32, 12, 13) >= 441` (current table: `439^Al`, `+2`; file `a32.12.13.441H`)
- `A(32, 12, 11) >= 217` (current table: `215^Cha`, `+2`; file `a32.12.11.217H`)
- `A(29, 12, 14) >= 176` (current table: `174^E`, `+2`; file `a29.12.14.176H`)
- `A(30, 12, 14) >= 290` (current table: `289`, `+1`; file `a30.12.14.290H`)
- `A(29, 12, 13) >= 155` (current table: `154^Mea`, `+1`; file `a29.12.13.155H`)

(I intentionally omitted an earlier `A(32, 12, 15) >= 642` candidate because Curtis Doering's `646^Doe` from Dec 5 already supersedes it.)

Every attached code has been independently verified for exact codeword length `n`, constant Hamming weight `w`, uniqueness, and pairwise minimum Hamming distance `>= d` across all `M(M-1)/2` pairs using a deterministic standalone verifier (plus a Lean 4 formal proof for the flagship witnesses).

**Provenance note:** I am the sole human author; search orchestration and verification packaging used AI coding assistants alongside my deterministic pure-Omega (`OM-2`) solvers, with every witness verified mechanically against exact integer Hamming constraints.

Thank you for maintaining `Andw.html` for the community. Please let me know if any alternate formatting is preferred.

Best regards,  
M. Drake Stapleton  
`drake@aienos.com`  
ORCID: `0009-0002-6890-7111`
