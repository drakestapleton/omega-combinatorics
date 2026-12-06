# Verification Receipts — Paper #23 (`super_shannon_quantum_sorting`)

Date: `2026-11-29`
Engine: 100% Pure Seeded `OM-2` (`src/omsci_quantum_sorting.om`) + Lean 4.36.0 (`proofs/SuperShannonQuantumSorting.lean`)

## 1. Exact Integer Scale-400 Super-Shannon BSS Certificate (`code = 8185`)
- Poset: $(C_2 + C_1) \oplus (C_2 + C_1)$ (`n = 6`, `preds = [0, 1, 0, 7, 15, 7]`, `e = 9`, `d = 4`, classical `C = 4`, Shannon `ceil(log2 9) = 4`, quantum `Q_E = 3`).
- Exact integer certificate at `scale = 400`, `c_int = [78, 81, 81, 81, 79]`:
  - `25 / 25` strictly positive Bareiss leading principal minors on `A_0..A_4` (`max = 441,949`).
  - `45 / 45` strictly positive Bareiss leading principal minors on `N_0..N_4` (`max = 21,055,632,368,332,800`).
  - Exact integer identities: `sum(A_k) == diag(c_int)`, `sum(N_k) == G^(2)`, `sum(N_k o (s_k s_k^T)) == 400 * I_9`.
  - Proved inside both `src/omsci_quantum_sorting.om` and Lean 4.36.0 (`proofs/SuperShannonQuantumSorting.lean`, `0 sorry`, `0 native_decide`).

## 2. Live Pure-`OM-2` Douglas–Rachford BSS SDP Solver & Independent Verifier
- **Negative Controls (All INFEASIBLE):**
  - `ID_3` (`m = 8, d = 3, T = 2`): `res = 0.204124`, `max_err = 0.062500` (`INFEASIBLE`).
  - `ID_4` (`m = 16, d = 4, T = 3`): `res = 0.119522`, `max_err = 0.017860` (`INFEASIBLE`, matches Beals–Buhrman–Cleve–Mosca–de Wolf $Q_E(\mathrm{ID}_4) = 4$).
  - `P_5*` (`m = 8, d = 4, T = 2`): `res = 0.043145`, `max_err = 0.030096` (`INFEASIBLE`).
  - `8185` (`m = 9, d = 4, T = 2`): `res = 0.077033`, `max_err = 0.049445` (`INFEASIBLE`).
  - `4073` (`m = 14, d = 6, T = 2`): `res = 0.249505`, `max_err = 0.104212` (`INFEASIBLE`).
  - `3945` (`m = 16, d = 7, T = 2`): `res = 0.282084`, `max_err = 0.116487` (`INFEASIBLE`).
- **Positive Super-Shannon Witnesses (`max_e1 = max_et = max_ef = 0`, `min_lam >= -1e-6`):**
  - `8185` (`m = 9, d = 4, T = 3`): `FEASIBLE` (`250` iters) $\implies Q_E = 3 < \log_2 9 = 3.1699 < 4 = C$.
  - `4073` (`m = 14, d = 6, T = 3`): `FEASIBLE` (`465` iters) $\implies Q_E = 3 < \lceil\log_2 14\rceil = 4 < 5 = C$.
  - `3945` (`m = 16 = 2^4, d = 7, T = 3`): `FEASIBLE` (`492` iters) $\implies Q_E = 3 < 4.0000 = \log_2 16 < 5 = C$.
  - `4065` (`m = 16 = 2^4, d = 7, T = 3`): `FEASIBLE` (`492` iters) $\implies Q_E = 3 < 4.0000 = \log_2 16 < 5 = C$.
  - Shared `e = 18` grandchild of `1272` (`e = 57`) and `1264` (`e = 61`) (`m = 18, d = 6, T = 4`): `FEASIBLE` (`474` iters) $\implies Q_E(33) \le 5 \implies Q_E(1272), Q_E(1264) \le 6 = \lceil\log_2 e\rceil$.

## 3. Exhaustive $n = 3 \dots 6$ Quantum Fredman Elimination Census (`5,228` Posets)
- Classical Fredman defects: `0` ($n=3$), `0` ($n=4$), `8` ($n=5$), `799` ($n=6$, `34` unlabeled indecomposable) — **`807` total**.
- Quantum Fredman defects ($Q_E(P) > \lceil\log_2 e(P)\rceil$): **`0 / 5,228`** (`34 -> 29` via $P_5^*$, `29 -> 2` via `e <= 16`, `2 -> 0` via shared `e = 33 -> (15, 18)`).
