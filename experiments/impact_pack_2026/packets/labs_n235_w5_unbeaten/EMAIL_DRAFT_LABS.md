# Ready-to-Send Email Draft — LABS Benchmark Maintainers (Brest, Bošković, Dimitrov)

> **STATUS: DRAFT ONLY — DO NOT AUTO-SEND.** Review and send manually from `drake@aienos.com`.

- **To:** Janez Brest (`janez.brest@um.si`), Borko Bošković (`borko.boskovic@um.si`), Miroslav Dimitrov (`miroslav.dimitrov@math.bas.bg`)
- **Subject:** New LABS world records: skew-symmetric `N=235` (`E=3005`, `F=9.1889`, `-96`) + 7 records `N in [376, 442]` (`-1,260` total)
- **Attachments:** `labs_n235_witness.txt` (plus full 8-witness JSON in `experiments/impact_submissions/labs_n235_benchmark/labs_w5_all8_witnesses.json`)

---

Dear Prof. Brest, Dr. Bošković, and Dr. Dimitrov,

I am writing to share 8 new best-known binary sequences for the Low Autocorrelation Binary Sequences (LABS) benchmark, archived at Zenodo DOI `10.5281/zenodo.24748121`:

- **`N = 235` (skew-symmetric):** `E = 3005`, merit factor **`F = 9.1889`** (prior best `E = 3101`, **`ΔE = -96`**; attached in `labs_n235_witness.txt`)
- `N = 376`: `E = 9524`, `F = 7.4221` (prior `9708`, `ΔE = -184`)
- `N = 377` (skew-symmetric): `E = 9388`, `F = 7.5697` (prior `9668`, `ΔE = -280`)
- `N = 378`: `E = 9621`, `F = 7.4256` (prior `10037`, `ΔE = -416`)
- `N = 380`: `E = 10118`, `F = 7.1358` (prior `10286`, `ΔE = -168`)
- `N = 404`: `E = 11590`, `F = 7.0412` (prior `11610`, `ΔE = -20`)
- `N = 416`: `E = 12196`, `F = 7.0948` (prior `12276`, `ΔE = -80`)
- `N = 442`: `E = 13781`, `F = 7.0882` (prior `13797`, `ΔE = -16`)

Every sequence has been verified in exact integer arithmetic for sidelobe energy `E(S) = sum_{k=1}^{N-1} C_k^2` and skew-symmetry (for `N = 235, 377`), and formally certified in an axiom-free Lean 4.36.0 proof (`proofs/LabsWorldRecordsW5.lean`, `0 sorry`, `0 native_decide`, zero extra axioms).

**Provenance note:** I am the sole human author; search orchestration and submission packaging used AI coding assistants alongside my deterministic pure-Omega (`OM-2`) solvers, with every witness verified mechanically by exact integer autocorrelation and Lean 4 kernel checking.

Please let me know if run-length hexadecimal format is preferred for your LABS catalog.

Best regards,  
M. Drake Stapleton  
`drake@aienos.com`  
ORCID: `0009-0002-6890-7111`
