# Wolfram Verification Receipts — `matmul_dyadic_world_records`

Date: `2026-12-01`
Tool: `WolframLanguageEvaluator` (`https://agenttools.wolfram.com/mcp`)
Scope: First-principles exact algebraic and numerical verification (`math-check`) for the two `BREAKTHROUGH_VERIFIED` global world-record dyadic $\mathbb{Z}[1/2]$ bilinear matrix multiplication decompositions (`⟨9×21×23 : 2486⟩` and `⟨6×15×17 : 978⟩`) in `proofs/MatmulDyadicRecords/` and `src/omsci_matmul_dyadic_world_records.om`:
1. Exact Kronecker parent identities: `(3×3×6 : 40) ⊗ (3×7×4 : 63) = ⟨9×21×24 : 2520⟩` minus `34` eliminated terms `= 2486` (`-4` below live Dec 1, 2026 global SOTA `2490`), and `(2×5×3 : 25) ⊗ (3×3×6 : 40) = ⟨6×15×18 : 1000⟩` minus `22` eliminated terms `= 978` (`-1` below live Dec 1, 2026 global SOTA `979`).
2. Exact dyadic denominator factorizations (`D = 2^10 = 1024 = 2 * 32 * 16` for `9×21×23:2486`, `D = 2^5 = 32 = 1 * 16 * 2` for `6×15×17:978`) and exact Brent equation counts (`18,896,409 + 2,340,900 = 21,237,309`).
3. Exact effective Strassen exponents (`ω = log(r) / log((nlm)^(1/3))`): `2.7998824636` vs `2.8004582083` (`Δω = -0.0005757`, crossing below `2.800`) on `9×21×23`, and `2.8169186118` vs `2.8173367092` (`Δω = -0.0004181`) on `6×15×17`.

### Lean 4.36.0 Verification Summary (`proofs/MatmulDyadicRecords/`)
- **Compiler:** Official standalone **Lean 4.36.0** (`leanprover/lean4` commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, zero Mathlib required), fresh from-scratch compilation across all **5/5** files (`MatMulUBSoundness.lean`, `MatMulUBSparse.lean`, `MatMulUBGMP.lean`, `MatMul_6_15_17_R978.lean`, `MatMul_9_21_23_R2486.lean`), **`228/228`** total `theorem` declarations (**`89` public `theorem`** + **`139` `private theorem`**, `0` `lemma`, `9` broken-model negative controls `neg_ctrl`), `0` errors, `0` warnings.
- `sorry_count: 0`
- `native_decide_count: 0`
- `#print axioms: [propext, Classical.choice, Quot.sound]` across both world-record theorems (`MatMul_6_15_17_R978.world_record_matmul_6_15_17_rank_le_978`, `MatMul_9_21_23_R2486.world_record_matmul_9_21_23_rank_le_2486` and their `world_record_brentZ_*` companions) and `[]` / `[propext, Quot.sound]` across all `9/9` broken-model negative controls.
- `broken_model_controls` / `negative_controls` (`9/9` kernel-proved): `MatMulUB.neg_ctrl_1_dropped_term_fails`, `MatMulUB.neg_ctrl_2_corrupted_entry_fails`, `MatMulUB.neg_ctrl_3_singular_oblique_fails`, `MatMul_6_15_17_R978.neg_ctrl_{1_corrupted_atom,2_corrupted_nullspace,3_incomplete_elim}_6_15_17_rank_le_978`, `MatMul_9_21_23_R2486.neg_ctrl_{1_corrupted_atom,2_corrupted_nullspace,3_incomplete_elim}_9_21_23_rank_le_2486`.

---

## 1. Verbatim Wolfram Output (Zero Warnings)

```
Out[1]= <|"rec_9_21_23" -> <|"format" -> "9x21x23", "parent_left" -> {3, 3, 6, 40}, "parent_right" -> {3, 7, 4, 63}, "kron_dims" -> {9, 21, 24}, "kron_rank" -> 2520, "eliminated_terms" -> 34, "new_rank" -> 2486, "prior_sota" -> 2490, "gain" -> -4, "dyadic_D" -> 1024, "brent_eqs" -> 18896409, "omega_new" -> 2.79988246362621072090611645810653840272`10., "omega_prior" -> 2.80045820831724922152054790824848851116`10., "omega_delta" -> -0.0005757446910385006`6.0120154958176295, "blaser_lb_check" -> 680|>, "rec_6_15_17" -> <|"format" -> "6x15x17", "parent_left" -> {2, 5, 3, 25}, "parent_right" -> {3, 3, 6, 40}, "kron_dims" -> {6, 15, 18}, "kron_rank" -> 1000, "eliminated_terms" -> 22, "new_rank" -> 978, "prior_sota" -> 979, "gain" -> -1, "dyadic_D" -> 32, "brent_eqs" -> 2340900, "omega_new" -> 2.81691861181656018938822966246604551088`10., "omega_prior" -> 2.8173367091661886022846764121574381079`10., "omega_delta" -> -0.0004180973496284129`5.870440890999261, "blaser_lb_check" -> 350|>, "total_brent_eqs" -> 21237309, "total_rank_saved" -> 5, "kron_identities_exact" -> True, "dyadic_powers_exact" -> True|>
```
