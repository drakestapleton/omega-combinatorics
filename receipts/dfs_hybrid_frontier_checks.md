# Paper #26 Verification Receipt: DFS Noise Immunity, Givens Compilation, A_5 Frontier, L_5 Trap Anatomy & Table-Free Hybrid Sorting

- **Paper:** `super_shannon_dfs_hybrid_frontier` (Omega Principia Paper #26)
- **Sole Human Author:** M. Drake Stapleton (ORCID: `0009-0002-6890-7111`)
- **Pure-Omega Runtime:** 100% seeded `OM-2` (`src/omsci_dfs_hybrid_frontier.om`, `src/omsci_a5_bss_probe.om`, `src/omsci_l5_trap_anatomy.om`, `src/omsci_dfs_hybrid_frontier_publish.om`) — zero C, zero `libc`, zero Python on runtime path.
- **Wolfram Status:** Skipped by explicit author instruction (`Skip wolf`); all calculations verified in pure seeded `OM-2` and formally proved in Lean 4.36.0.

## 1. Pillar I — Breaking the Reference-Arm Decoherence Cliff (`code=8185`, 6-Qubit Circuit)
- **2-Qubit DFS (`|01>, |10>`):** `1.000000` minimum timeline fidelity at ALL collective dephasing $\eta \in \{0.00, 0.05, 0.10, 0.20, 0.50, 1.00\}$ (vs. `0.293805` bare at $\eta = 1.00$).
- **Non-DFS Negative Control (`|00>, |11>`):** `0.910545` ($\eta=0.05$), `0.830000` ($\eta=0.10$), `0.692716` ($\eta=0.20$), `0.428252` ($\eta=0.50$) — strictly worse than bare.
- **3-Qubit Phase-Flip Code (Independent Noise):** `0.996531` ($\eta=0.05$, `13.4x` error suppression), `0.986397` ($\eta=0.10$, `6.74x`), `0.948044` ($\eta=0.20$, `3.43x`), `0.729692` ($\eta=0.50$).

## 2. Pillar II — Elementary Givens (`R_y + CNOT`) Compilation & `A_5` (`e = 120`) Frontier
- **Givens Compilation of $U_1, U_2 \in O(45)$:** $U_1$: `252` gates (`diag_neg1=4`), $U_2$: `563` gates (`diag_neg1=3`), total `815` elementary 2-level rotations (`58.8%` sparser than `1,980` dense bound), `max_recon_err < 1e-12` (`26,080` CNOTs or `13,040` with 1 clean ancilla).
- **`A_5` (`e = 120, d = 10, C = 7`) Pure-`OM-2` BSS SDP Probe (`src/omsci_a5_bss_probe.om`, 166.8 s on Spark):** At Super-Shannon `T = 6 < log2(120) < 7`, 80 DR iterations converge geometrically (`0.280120 -> 0.008462`) to `e0 = 3.0e-5`, `e1 = 2.8e-5`, `e2 = 7.0e-6` across all `120 x 120` Gram entries (honestly reported as numerical SDP evidence, pending exact integer certification).

## 3. Pillar III & IV — `L_5` Trap Anatomy & Table-Free Hybrid Quantum-Classical Sorter (`n = 10..20`)
- **`n = 8` `L_5` Trap Anatomy (`2,800,472` posets):** `71,629 / 71,629` (`100.000%`) surviving `L_5` traps have `def0 = 71,629, def1 = 0` (ZERO Fredman defects!), `0` exist at `C <= 8` (`C5=C6=C7=C8=0`, `C9=5,720`, `C>=10=65,909`), `min_e = 341`, `min_code = 0x27fc86`, `min_C = 9`.
- **Table-Free Online Hybrid Sorter (zero poset table, `<= 6` qubits):** `P_5*^2` (`n=10`, `e=64`): `8 -> 6` (`36` nodes); `3945^2` (`n=12`, `e=256`): `10 -> 6` (`-40%`, `94` nodes); `8185^2+C_2` (`n=14`, `e=81`): `8 -> 6` (`27` nodes); `P_5*^3+C_2` (`n=17`, `e=512`): `12 -> 9` (`55` nodes); `3945^3` (`n=18`, `e=4096`): `15 -> 9` (`-40%` Super-Shannon, `141` nodes); `P_5*^4` (`n=20`, `e=4096`): `16 -> 12` (`-25%`, `72` nodes).

## 4. Lean 4.36.0 Formal Proof Gate
- **File:** `proofs/SuperShannonDfsHybridFrontier.lean` — `14/14` PASS (`10` positive + `4` broken-model controls), `0 sorry`, `0 native_decide`, `0` warnings, standard core axioms only.
