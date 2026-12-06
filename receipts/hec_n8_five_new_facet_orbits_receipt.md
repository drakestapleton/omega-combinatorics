---
audit_metadata:
  stem: hec_n8_five_new_facet_orbits
  date: "2026-12-01"
  author: "Stapleton, M. Drake"
  orcid: "0009-0002-6890-7111"
  scope: "CPU-only pure seeded OM-2 + standalone Lean 4.36.0 (zero Mathlib, zero GPU claimed)"
  lean4:
    toolchain: "leanprover/lean4:v4.36.0"
    files: 7
    public_theorems: 6557
    private_theorems: 0
    sorry_count: 0
    native_decide_count: 0
    warnings: 0
    axioms:
      - propext
      - Classical.choice
      - Quot.sound
    broken_model_controls:
      - name: "NewHEC8Facet_1..5.neg_ctrl_1_tampered_contraction_fails"
        count: 5
        refuted: true
        status: "REFUTED_AS_EXPECTED"
      - name: "NewHEC8Facet_1..5.neg_ctrl_2_tightened_facet_violated_by_realized_graph"
        count: 5
        refuted: true
        status: "REFUTED_AS_EXPECTED"
      - name: "NewHEC8Facet_1..5.neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_Q8_violates_facet"
        count: 5
        refuted: true
        status: "REFUTED_AS_EXPECTED"
  capsule:
    path: "paper/hec_n8_five_new_facet_orbits.omp"
    bytes: 672
    omh08_x0: "0x390d17db334d9dcc"
    root_digest: "0xcca457e8ca6a8d45"
    sha256: "bc3078e4d30d8b4ad7b15aa79cd30f93190f423ac471e44059e23596c5c2bb02"
    nodes_bit_exact:
      - "Apple Silicon MacBook (Darwin/arm64)"
      - "DGX Spark Grace (Linux/aarch64)"
      - "Raspberry Pi 5 hub (Linux/aarch64)"
    x86linux_cross_compile: "PASS"
---

# Verification Receipt — `hec_n8_five_new_facet_orbits`

- **Result:** Five brand-new, pairwise-`S_9`-distinct, completely asymmetric (`|Stab| = 1`, `|S_9 · F| = 362,880`) genuine 9-party (`N = 8`, `255`-dimensional) Holographic Entropy Cone (`HEC_8`) facet orbits, totaling **`1,814,400`** new individual facet inequalities (`NEW8_1..NEW8_5`).
- **Lean 4.36.0:** `7/7` standalone zero-Mathlib files (`5,213,796` B), `6,557` public `theorem`s (`0` private, `0` lemma), `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, `0` warnings.
- `broken_model_controls`: `15/15` executed Lean 4.36.0 negative controls (`neg_ctrl_1_tampered_contraction_fails`, `neg_ctrl_2_tightened_facet_violated_by_realized_graph`, `neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_Q8_violates_facet` across `NewHEC8Facet_1..5`) — all `REFUTED_AS_EXPECTED` (`refuted: true`).
- **Pure-`OM-2` Verifier & Publisher:** `src/omsci_hec_n8_five_new_facet_orbits.om` (`omega-inspector scan --strict --json`: `rc=0, CLEAN`) + `src/omsci_hec_n8_five_new_facet_orbits_publish.om` (`rc=61` on 1-bit tamper).
- **3-Node Bit-Exact Capsule:** `bc3078e4d30d8b4ad7b15aa79cd30f93190f423ac471e44059e23596c5c2bb02` across MacBook (`Darwin/arm64`), Spark (`Linux/aarch64`), and Pi 5 `hub` (`Linux/aarch64`).
- **Typesetting:** `tectonic` `OVERFULL_HBOX: 0`, strict solo-author `I`/`my`/`me` voice.
