# LABS N=324 World Record Receipt (`E=6794 < 6830`)

- **Repository:** `omega-combinatorics` (Interplane-first -> GitHub mirror)
- **Zenodo DOI:** `10.5281/zenodo.25075113` (`https://zenodo.org/record/25075113`, Concept DOI `10.5281/zenodo.25075112`)
- **Hardware Scope:** `CPU_ONLY` (DGX Spark AArch64 Grace CPU exact deterministic verification; zero GPU required for verification)
- **Witness:** `experiments/labs_n324/wr_N324_E6794.wit` (`325 B`, SHA-256 `6112311ec3bf0ad53f90541a7793b21cf7adabef268b5a2895218f3c29c5bace`)
- **Result:** `N = 324` (even), `E = 6794 < 6830` (Dimitrov 2022, `arXiv:2206.12070`), `delta_E = -36`, merit factor `F = 7.725640 > 7.684919`.

## Independent Verification Gates

| Oracle | Command / Artifact | Result |
|---|---|---|
| **Axiom-Free Lean 4.36.0** | `lean -DwarningAsError=true proofs/LabsRecordN324.lean` | `6/6` theorems (`sorry_count: 0`, `native_decide_count: 0`, `#print axioms: []`, `4/4` broken-model negative controls refuted: `neg_ctrl_1_all_ones_324`, `neg_ctrl_2_alternating_324`, `neg_ctrl_3_wrong_energy_324`, `neg_ctrl_4_bit0_flip_not_6794`) |
| **Pure Seeded OM-2 Verifier** | `src/ver_2001_labs.om` (`omega-inspector --strict CLEAN`, `omc`) | `SCORE_Q32=77256` (`> 76849` Dimitrov baseline) |
| **OMSC01 672-Byte Capsule** | `paper/labs_n324_world_record.omp` (`src/omsci_labs_n324_world_record.om`) | `verify-capsule PASS`, `x0=0x13c2c8fb974a43fc`, `root=0xbc9409be58e3a419`, SHA-256 `0cde15eb8bf839b90bc3d91cf43e612db2b41ae51366b0d81d00fa1880356053`, `6/6` red-team tamper guards (`rc=61..66`) |
| **1-Command Portable Check** | `sh scripts/verify_labs_n324.sh` | `LABS_N324_PORTABLE_EXACT: 324 6794 7430`, `LABS_N324_VERIFY_ALL_PASS` |
