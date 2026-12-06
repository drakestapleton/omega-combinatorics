# Wolfram Verification Receipts — `qec_stabilizer_world_records`

Date: `2026-12-01`
Tool: `WolframLanguageEvaluator` (`https://agenttools.wolfram.com/mcp`)
Scope: First-principles exact symbolic, matrix-rank, and combinatorial verification (`math-check`) for the three `BREAKTHROUGH_VERIFIED` pure binary quantum stabilizer world records (`[[101, 68, 7]]`, `[[104, 71, 7]]`, `[[244, 218, 5]]`) packaged in `proofs/QecStabilizerRecords/` and verified in `src/omsci_qec_stabilizer_world_records.om`:
1. Exact symplectic commutativity (`X · Z^T + Z · X^T == 0 mod 2`, `0` violations across all `92` generator rows).
2. Exact binary linear independence (`MatrixRank[Join[X, Z, 2], Modulus -> 2] == n - k`: `33`, `33`, `26`).
3. Exact counts of non-identity weight-`<= t` Pauli errors (`Sum[Binomial[n, w] * 3^w, {w, 1, t}]`: `4,545,303`, `4,965,324`, `267,546`; total `9,778,173`), Quantum Hamming bound (`1 + N(n, t) <= 2^r`), Quantum Singleton bound (`k <= n - 2(d - 1)`), code rates, and syndrome packing densities.

### Lean 4.36.0 Verification Summary (`proofs/QecStabilizerRecords/`, v1.0.1 Exact Distance)
- **Compiler:** Official standalone **Lean 4.36.0** (`leanprover/lean4` commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, zero Mathlib required), fresh from-scratch compilation across all **9** core files (`QECSoundness.lean`, `QECSoundnessD5.lean`, `QECExactDist.lean`, `QEC101_68_7_{Def,Cert}.lean`, `QEC104_71_7_{Def,Cert}.lean`, `QEC244_218_5_{Def,Cert}.lean`) plus **72** sorted-syndrome BTree chunk files (`32 + 32 + 8`, archived in Zenodo chunk tarballs) = **81** unique `.lean` files: **`5,010` public `theorem` declarations** (`194` core + `4,816` chunk) + **`8` `private theorem` declarations** (in `QECExactDist.lean`) = **`5,018` total `theorem` declarations** (`0` `lemma`), `0` errors, `0` warnings.
- `sorry_count: 0`
- `native_decide_count: 0`
- `#print axioms: [propext, Classical.choice, Quot.sound]` across all three exact-distance headline theorems (`QECExactDist.world_record_qec_101_68_7_exact`, `QECExactDist.world_record_qec_104_71_7_exact`, `QECExactDist.world_record_qec_244_218_5_exact`, certifying exact pure minimum distances `d = 7`, `d = 7`, and `d = 5` via dual-Pauli non-membership witnesses `D ∈ C(S)` anticommuting with weight-`d` logical witnesses `L`), `[propext]` across `logical_wt{7,7,5}_*`, and `[propext, Quot.sound]` / `[propext]` across all `9/9` broken-model controls.
- `broken_model_controls` / `negative_controls` (`9/9` kernel-proved): `QECSoundness.neg_ctrl_{comm,rank,dist}`, `QECSoundnessD5.neg_ctrl_{comm,rank,dist}`, and `QECExactDist.neg_ctrl_exact_{in_span,anticomm,wrong_dist}`.
- **Priority Scope Note (v1.0.1):** `[[101, 68, 7]]` and `[[104, 71, 7]]` are 100% clear of all Grassl `codetables.de`, Girard (`arXiv:2611.08744`), Dzoba (`arXiv:2610.24025`), and Quantavane closures (including 1-qubit gauge-fix + linear solve) and realize open predictions in Girard's `predicted_gains.csv`. `[[244, 218, 5]]` raises Grassl's published table (`4 -> 5`) and exceeds Girard's `raised_entries.csv`, while deterministic 1-qubit $Z_0$-gauge-fix + $\mathbb{F}_2$ linear solve on Girard's Nov. 2026 `[[245, 220, 5]]` matrix (`n245_k220_d05.txt`) yields `[[244, 219, 5]]`.

---

## 1. Verbatim Wolfram Output (Zero Warnings)

```
Out[1]= <|"records" -> {<|"code" -> "QEC_101_68_7", "n" -> 101, "k" -> 68, "r" -> 33, "d" -> 7, "t" -> 3, "commutativity_errors" -> 0, "gf2_rank" -> 33, "full_rank" -> True, "non_id_weight_le_t_paulis" -> 4545303, "syndrome_space" -> 8589934592, "quantum_hamming_ok" -> True, "quantum_singleton_ok" -> True, "rate_pct" -> 67.3267326732673267327`6., "packing_density_pct" -> 0.052914302796125412`6.|>, <|"code" -> "QEC_104_71_7", "n" -> 104, "k" -> 71, "r" -> 33, "d" -> 7, "t" -> 3, "commutativity_errors" -> 0, "gf2_rank" -> 33, "full_rank" -> True, "non_id_weight_le_t_paulis" -> 4965324, "syndrome_space" -> 8589934592, "quantum_hamming_ok" -> True, "quantum_singleton_ok" -> True, "rate_pct" -> 68.2692307692307692308`6., "packing_density_pct" -> 0.0578039907850325108`6.|>, <|"code" -> "QEC_244_218_5", "n" -> 244, "k" -> 218, "r" -> 26, "d" -> 5, "t" -> 2, "commutativity_errors" -> 0, "gf2_rank" -> 26, "full_rank" -> True, "non_id_weight_le_t_paulis" -> 267546, "syndrome_space" -> 67108864, "quantum_hamming_ok" -> True, "quantum_singleton_ok" -> True, "rate_pct" -> 89.3442622950819672131`6., "packing_density_pct" -> 0.3986760973930358887`6.|>}, "total_records" -> 3, "all_commute" -> True, "all_full_rank" -> True, "all_hamming_ok" -> True, "all_singleton_ok" -> True, "total_non_id_paulis" -> 9778173, "total_stabilizer_rows" -> 92|>
```
