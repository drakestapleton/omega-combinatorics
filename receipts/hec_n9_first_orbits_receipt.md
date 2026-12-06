# Verification Receipt: `hec_n9_first_orbits`

## Scope & Claim-to-Proof Honesty
- **Target:** First Four Certified Non-Lift Facet Orbits of the 10-Party ($N=9$, 511D) Holographic Entropy Cone ($\mathrm{HEC}_9$): `NEW9_1`..`NEW9_4` (`4` pairwise-$S_{10}$-distinct, completely asymmetric $|\mathrm{Stab}_{S_{10}}|=1$ orbits = `14,515,200` new facet inequalities, `397,312` verified hypercube contraction edges, exact realized facet rank `510/510` over $\mathbb{Q}$).
- **Honesty Boundary:** Strictly proves four brand-new, pairwise-$S_{10}$-distinct genuine $N=9$ facet orbits strictly disjoint under all $10! = 3{,}628{,}800$ permutations from all four previously published genuine $N=9$ topological facet orbits (`C_9`, `I_3_7`, `I_5_5`, `RP2_5`), both non-facet non-superbalanced Hippeläinen $N=9$ star inequalities (`G9`, `H9`), and all 22 lifted $N=7,8$ inequalities (`LIFT_NEW8_1..5`, `LIFT_NEW8Deep_1..11`, `LIFT_Q8A/R8/Q8/Q8'/Q8''`, `LIFT_C_7`). Makes no claim of complete enumeration of $\mathrm{HEC}_9$.
- **Honest CPU-Only & Zero-Wolfram Policy:** 100% honest CPU-only (DGX Spark Grace, Apple Silicon, Raspberry Pi 5; zero decoupled GPU claims, zero C/GCC, zero CUDA). Zero Wolfram MCP used; verified exclusively with open standalone oracles (Lean 4.36.0, `omega-inspector`, pure seeded `OM-2`).

## Lean 4.36.0 Formal Proof Receipt
- **Files:** `proofs/HecN9FirstOrbits/` (`25` `.lean` files: `HEC9WitnessGraphs.lean`, `NewHEC9Facet_{1..4}_Common.lean`, `NewHEC9Facet_{1..4}_Part{1..4}.lean`, `NewHEC9Facet_{1..4}.lean` + `REPRODUCE.md`)
- **Compiler:** `Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)` (zero Mathlib, `0` errors)
- **Public Theorems:** `10,599` theorems across the 25 standalone files proving arbitrary weighted-graph validity (`valid_all_finite_graphs_general`, `valid_all_finite_graphs_QNonneg`), exact realized facet rank `510/510` (`465` star/double-star + `45` Bell rays via Base-$2^{20}$ Kronecker GMP modular rank), and strict non-lift separation
- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- `broken_model_controls: 12/12 executed (3 per facet module: neg_ctrl_1_tampered_contraction_fails, neg_ctrl_2_tightened_facet_violated_by_realized_graph, neg_ctrl_3_separating_vector_passes_known_violates_facet) — REFUTED_AS_EXPECTED (refuted: true)`
- **Log:** `experiments/hec_n9_first_orbits/spark_lean436_axioms.txt`

## Pure-OM-2 Verifier, Static Scan & 3-Node Capsule Parity
- **Verifier:** `src/omsci_hec_n9_first_orbits.om` (`omega-inspector scan --strict --json`: `rc=0, verdict="CLEAN", max_regs=14, reg_over=0`; live verification of `4` orbits = `14,515,200` facets, `45/45` pair separation, `0/45` superbalance, `397,312` contraction edges, `40/40` boundary checks, `180/180` boundary-pair weighted Hamming contractions, live `4x4` `v_sep` cross-dot matrix, `6/6` runtime neg ctrls, `6/6` guards `rc=61..66`)
- **Publisher:** `src/omsci_hec_n9_first_orbits_publish.om` (`omega-inspector scan --strict --json`: `rc=0, verdict="CLEAN", max_regs=14, reg_over=0`; 1-bit XOR tamper at byte 192 -> `rc=61`, `0` bytes emitted)
- **Discovery & Prover Engines (all `CLEAN`, `reg_over=0`):** `src/omsci_hec9_ridge_hunter.om`, `src/omsci_hec9_ridge_walker.om`, `src/omsci_hec9_contraction_prover.om`, `src/omsci_hec9_orbit_sep.om`
- **Capsule:** `paper/hec_n9_first_orbits.omp` (`672` bytes)
- **`omega-inspector verify-capsule`:** `rc=0, verdict="PASS", omh08_x0=0x480e3632f86629bb, root_digest=0xeab05574e30fb355` (1-bit tamper -> `rc=61, verdict="FAIL"`)
- **3-Node Bit-Exact SHA-256 (MacBook `a64macos` / Spark `aarch64` / Pi 5 `hub` `aarch64`):** `1b1abf6ae0e7eb2ea9ce30d545524df5232249b8943e629bc22eeb22dca8afec` (`x86linux` cross-compile `PASS`)
- **Log:** `experiments/hec_n9_first_orbits/three_node_om2_parity.txt`

## Publication & Audit Gate
- **LaTeX / PDF:** `paper/hec_n9_first_orbits.tex` -> `paper/hec_n9_first_orbits.pdf` (`tectonic` `OVERFULL_HBOX: 0`, strict sole-author `I`/`my`/`me` voice, `0` plural pronouns, `Stapleton, M. Drake`, `ORCID 0009-0002-6890-7111`, transparent `AI Tooling Disclosure`).
- **Zenodo Metadata / CFF:** `paper/hec_n9_first_orbits.zenodo.json` (canonical `{"metadata": {...}}` wrapper, JSON valid), `paper/hec_n9_first_orbits.cff`.
