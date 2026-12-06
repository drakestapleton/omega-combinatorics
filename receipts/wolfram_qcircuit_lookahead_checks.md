# Verification Receipts — Paper #24 (`quantum_circuit_decoherence_lookahead`)

Date: `2026-11-29`
Engine: 100% Pure Seeded `OM-2` (`src/omsci_qcircuit_lookahead.om` + `src/omsci_qcircuit_lookahead_20core.om`) + Lean 4.36.0 (`proofs/QuantumCircuitDecoherenceLookahead.lean`)

## 1. Pillar I — Explicit 6-Qubit Super-Shannon Quantum Circuit & Exact $A_4$ Sorting
- **Unitary Circuit Synthesis (`code = 8185`, $e = 9, d = 4, T = 3$, Hilbert dim $5 \times 9 = 45 \le 2^6$):**
  - Synthesized $U_1, U_2 \in O(45)$ directly in pure `OM-2` (Cholesky + Gram–Schmidt) from the exact integer `scale = 400` BSS certificate:
    - `||U_1^T U_1 - I_45||_inf < 1e-11` (`1.73e-15` in IEEE-754)
    - `||U_2^T U_2 - I_45||_inf < 1e-11` (`5.33e-15` in IEEE-754)
    - Exact 3-query simulation $|\psi_x^{(3)}\rangle = O_x U_2 O_x U_1 O_x |\psi_{\text{init}}\rangle$ across all 9 timelines: `||sim^T sim - I_9||_inf < 1e-11` (`4.22e-15`, `min_prob = 0.9999999999999966`).
- **Exact $A_4$ Sorting & Super-Shannon Floor (Pure-`OM-2` Douglas–Rachford BSS SDP):**
  - $A_4$ (`n=4, code=0, e=24=4!, d=6, C=5`): `T=3` INFEASIBLE (`e0=0.002237, ef=0.001423` after 3000 iters); **`T=4` FEASIBLE (`e0=0, ef=0`)** $\implies Q_E(A_4) = 4 < \log_2 24 = 4.585 < 5 = C(A_4)$.
  - $C_2 + C_2$ (`n=4, code=33, e=6, d=4, C=3`): `T=2` INFEASIBLE (`e0=0.000815` after 4000 iters) $\implies Q_E = 3$.
  - $C_2 + A_2$ (`n=4, code=1, e=12, d=5, C=4`): `T=2` INFEASIBLE, **`T=3` FEASIBLE (`e0=0, ef=0`)** $\implies Q_E = 3 < \log_2 12 = 3.585 < 4 = C$.
  - $C_3 + C_2$ (`n=5, code=519, e=10, d=6, C=4`): `T=2` INFEASIBLE, **`T=3` FEASIBLE (`e0=0, ef=0`)** $\implies Q_E = 3 < \log_2 10 = 3.322 < 4 = C$.

## 2. Pillar II — Reference-Arm Dephasing Decoherence Cliff
- **Exact 8-Trajectory Kraus Dephasing on `code = 8185` 6-Qubit Circuit (channel `k=0` only):**
  - `eta = 0.00`: `min_fid = 1.000000`, `mean_fid = 1.000000`
  - `eta = 0.05`: `min_fid = 0.953536`, `mean_fid = 0.953757`
  - `eta = 0.10`: `min_fid = 0.908313`, `mean_fid = 0.908902`
  - `eta = 0.20`: `min_fid = 0.821542`, `mean_fid = 0.823270`
  - `eta = 0.50`: `min_fid = 0.589849`, `mean_fid = 0.597343`
  - `eta = 1.00`: `min_fid = 0.293805`, `mean_fid = 0.313136` (catastrophic collapse)
- **Exact Closed-Form Law on $P_5^*$ ($w_{\mathrm{ref}} = \{0, 0, 1/8\}$):** $G_\eta^{(3)}[1,8] = 2(1-\eta)\cdot\frac{1}{2} - 1 = -\eta$, proving any $\eta > 0$ breaks zero-error orthogonality and $\eta = 1$ yields total blindness $|G_1^{(3)}[1,8]| = 1$.

## 3. Pillar III — 20-Core 2-Step Anti-Greedy Lookahead (`L2`) vs. 1-Step Greedy (`L1`) Across 2.90M Posets (`n=3..8`)
- Pass 1 (standard) == Pass 2 (chiral dual) `PASS` (`2,370 ms` at $n=8$ on 20 Grace cores):
  - $n = 3, 4$: `strict1 = 0, tie1 = 0`
  - $n = 5$ (`357`): `tie1: 16 -> 0` (`100%` eliminated!)
  - $n = 6$ (`4,824`): `strict1 = 0, tie1 = 1,066, tie2 = 0`
  - $n = 7$ (`96,428`): `strict1: 11,496 -> 6,936` (`-4,560 = -39.67%`, `ws1 = 0x3ecd6`), `tie1: 26,486 -> 21,989`
  - $n = 8$ (`2,800,472`): `strict1: 718,410 -> 477,916` (`-240,494 = -33.48%`, `ws1 = 0x1afbfea`), `tie1: 1,180,705 -> 1,070,355`, **`tie2 (+2-query failure): 192 -> 0` (`100%` eliminated!)**
