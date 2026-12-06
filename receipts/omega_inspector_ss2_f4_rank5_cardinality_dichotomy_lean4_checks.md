# omega-inspector Audit Receipt: Paper #276 (`ss2_f4_rank5_cardinality_dichotomy_lean4`)

- **Date:** 2026-12-03
- **Static Scan (`src/omsci_ss2_f4_rank5_cardinality_dichotomy_lean4.om`):** `rc=0` `CLEAN` (`functions=83`, `edges=134`, `max_regs=12`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Static Scan (`src/omsci_ss2_f4_rank5_cardinality_dichotomy_lean4_publish.om`):** `rc=0` `CLEAN` (`functions=1`, `edges=0`, `max_regs=1`, `reg_over=0`, `param_over6=0`, `zeon_retry_trap=0`)
- **Capsule Verification (`paper/ss2_f4_rank5_cardinality_dichotomy_lean4.omp`):** `rc=0` `PASS`, `omh08_x0=0xa3c6e0636c3e433c`, `root_digest=0xa5d7e0bdfd35c51d`, 1-bit tamper at byte 192 rejected (`rc=61` `FAIL`).
- **3-Node Bit-Exact `.omp` Parity:** DGX Spark `aarch64` ≡ MacBook `a64macos` ≡ Raspberry Pi 5 `aarch64` SHA-256 `20fece8b05fea123fa48475edf7eb6d54391e8300c42426b8ca179e2c257986d` (Spark Grace runtime `0.261 s`; `F4_RANK5_SCHEMES_DISCOVERED=30`, `TOTAL_DISTINCT_PAIRS=266304` = `4,096` $\mathbb{F}_4$ + `262,144` $\mathbb{F}_8$ + `64` $\mathbb{F}_2$, `TOTAL_SCHEME_PAIR_EVALS=536640`, `WITNESS_HASH=0xb826c8805cc9afd6`, `GATES=6/6 PASS`).
- **Live Zenodo DOI:** `10.5281/zenodo.24788424` (https://zenodo.org/records/24788424, HTTP 200 OK; concept `10.5281/zenodo.24788423`).
- **GPU Scope:** `NOT_RUN` (Pure formal proof & Spark Grace CPU exhaustive finite-field discovery/audit; `0.261 s` full-space exact search).

## Lean 4.36.0 Verification (`proofs/SS2F4Rank5CardinalityDichotomy.lean`)

- `sorry_count: 0`
- `native_decide_count: 0`
- `broken_model_controls: 6` (`neg_ctrl_F4_no_rank4`, `neg_ctrl_F2_no_rank5`, `neg_ctrl_F4_char2`, `neg_ctrl_F8_no_cube_root`, `neg_ctrl_F4_drop_term_fails`, `neg_ctrl_F4_tamper_W_fails`)
- `negative_controls: 6` (all 6 broken-model negative controls refuted/verified in Lean 4.36.0 kernel, proving non-vacuity)
- `non_vacuity: Proves exact rank R_{F_4}(ss_2) = 5, R_{F_8}(ss_2) = 5 (char 2 with zero cube roots of unity), universal 1-parameter rank-5 scheme for every field with |F| >= 3, universal lower bound R_F(ss_2) >= 5, complete field-cardinality dichotomy (|F| >= 3 => 5, |F| = 2 => 6), and 6 broken-model controls.`

```text
'SS2F4Rank5CardinalityDichotomy.ss2_rank5_of_ne_zero_one' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.brent_eqs_implies_correct' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_rank5_F4_explicit' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_rank5_F4' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_rank5_F8' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.F4_char2' depends on axioms: [propext]
'SS2F4Rank5CardinalityDichotomy.F8_char2' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.F8_no_cube_root' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_no_rank_4' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_rank_ge_5' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_rank_ge_6_of_card2' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_exact_rank_of_ne_zero_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_exact_rank_F4' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_exact_rank_F8' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_char2_cardinality_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.ss2_complete_field_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.neg_ctrl_F4_no_rank4' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.neg_ctrl_F2_no_rank5' depends on axioms: [propext, Classical.choice, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.neg_ctrl_F4_char2' depends on axioms: [propext]
'SS2F4Rank5CardinalityDichotomy.neg_ctrl_F8_no_cube_root' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.neg_ctrl_F4_drop_term_fails' depends on axioms: [propext, Quot.sound]
'SS2F4Rank5CardinalityDichotomy.neg_ctrl_F4_tamper_W_fails' depends on axioms: [propext, Quot.sound]
```
