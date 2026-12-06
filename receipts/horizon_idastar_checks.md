# Paper #25 Verification Receipt: Horizon-Exact Lookahead Cascade (L1-L5) and Admissible IDA*

- **Paper:** `horizon_lookahead_admissible_idastar` (Omega Principia Paper #25)
- **Sole Human Author:** M. Drake Stapleton (ORCID: `0009-0002-6890-7111`)
- **Pure-Omega Runtime:** 100% seeded `OM-2` (`src/omsci_horizon_idastar.om`, `src/omsci_horizon_idastar_n8.om`, `src/omsci_horizon_idastar_publish.om`) — zero C, zero `libc`, zero Python on runtime path.
- **Wolfram Status:** Skipped by explicit author instruction (`Skip wolf`); all arithmetic, recursion, and exhaustive sweeps verified natively in pure seeded `OM-2` and formally proved in Lean 4.36.0.

## 1. Cross-Architecture Bit-Identical Capsule Seal
- **Capsule:** `paper/horizon_lookahead_admissible_idastar.omp` (`672` bytes)
- **Apple Silicon (`a64macos`) SHA-256:** `dd4fa62368844966d4446ef2375bc3debd4634f28109c18b9569d04386ca5932`
- **DGX Spark (`a64linux`) SHA-256:** `dd4fa62368844966d4446ef2375bc3debd4634f28109c18b9569d04386ca5932`
- **OMH08 Digest:** `x0=0x32f3b7f90841154f`, `root=0x035c7ed908ff98bf`
- **Negative Controls:** 4/4 `OMSC01` tamper/hygiene checks PASS (`ERR_TAMPER`, `ERR_NO_NEG_CTRL`, `ERR_LEAN_HYGIENE`, `ERR_UNSEALED_PUB`).

## 2. Lean 4.36.0 Formal Proof Gate
- **File:** `proofs/HorizonLookaheadAdmissibleIdaStar.lean`
- **Theorems:** `14/14` PASS (`10` positive + `4` broken-model negative controls), `0 sorry`, `0 native_decide`, `0` warnings, standard core axioms only.

## 3. Exhaustive Pure-OM-2 Benchmark Summary (`2,902,128` Posets, `n = 3..8`)
- **`L2+F == L2` Equivalence:** `6,936` strict traps and `21,989` tie traps at `n = 7` (identical to `L2`).
- **`n = 3..6` (`5,228` posets):** `L4` and `L5` hit `0` strict / `0` tie (`100.00%` perfect); Exact `IDA*` verified `5,228 / 5,228` (`0` errors, `327,524` total nodes).
- **`n = 7` (`96,428` posets):** `L1: 11,496 -> L2: 6,936 -> L3: 2,886 -> L4: 224 (-98.05%) -> L5: 0 (-100.00% strict traps)`, `tie1: 26,486 -> 1,252 (-95.27%)`; `H7*` (`0x79eda`, `C = 6`) solved by Exact `IDA*` in `51` nodes.
- **`n = 8` (`2,800,472` posets):** `L1: 718,410 (tie2=192) -> L2: 477,916 (tie2=0) -> L3: 283,894 -> L4: 135,659 -> L5: 71,629 (-90.03% vs L1, -85.01% vs L2)`; `0x1afbfea` (`C = 6`) solved by Exact `IDA*` in `57` nodes; `0x1ebfd98` (`C = 7`) solved by Exact `IDA*` in `127` nodes.
