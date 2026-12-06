# Verification Receipt: `hec_n10_first_orbits`

## Scope & Claim-to-Proof Honesty
- **Target:** First Four Certified Non-Lift Facet Orbits of the 11-Party ($N=10$, 1,023D) Holographic Entropy Cone ($\mathrm{HEC}_{10}$): `NEW10_1`..`NEW10_4` (`4` pairwise-$S_{11}$-distinct, $S_3$-symmetric $|\mathrm{Stab}_{S_{11}}|=6$ orbits = `26,611,200` new genuine 11-party facet inequalities, `1,126,400` verified hypercube contraction edges, exact realized facet rank `1,022/1,022` over $\mathbb{Q}$, including all-unit-coefficient `NEW10_2`).
- **Honesty Boundary:** Strictly proves four brand-new, pairwise-$S_{11}$-distinct genuine 11-party ($N=10$) non-lift extreme facet orbits strictly disjoint under all $11! = 39{,}916{,}800$ permutations from all 32 cataloged lifted $N \le 9$ reference inequalities and from each other. Makes no claim of complete enumeration of $\mathrm{HEC}_{10}$.
- **GPU Scope:** `NOT_RUN` (100% honest CPU-only: DGX Spark Grace, Apple Silicon, Raspberry Pi 5; zero C/GCC, zero CUDA, zero Wolfram MCP).

## Lean 4.36.0 Formal Proof Receipt
- **Files:** `proofs/HecN10FirstOrbits/` (`41` `.lean` files: `HEC10WitnessGraphs.lean`, `NewHEC10Facet_{1..4}_Common.lean`, `NewHEC10Facet_{1..4}_Part{1..8}.lean`, `NewHEC10Facet_{1..4}.lean` + `REPRODUCE.md`)
- **Compiler:** `Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)` (zero Mathlib, `0` errors, `0` warnings)
- **Public Theorems:** `21,521` theorems across the 41 standalone files proving arbitrary weighted-graph validity (`valid_all_finite_graphs_general`, `valid_all_finite_graphs_QNonneg`), exact realized facet rank `1,022/1,022` (`967` star/double-star + `55` Bell rays via Base-$2^{21}$ Kronecker GMP modular rank), and strict non-lift separation (567 SA/SSA/MMI/lifted checks inside the Lean 4 kernel)
- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- `broken_model_controls: 12/12 executed (3 per facet module: neg_ctrl_1_tampered_contraction_fails, neg_ctrl_2_tightened_facet_violated_by_realized_graph, neg_ctrl_3_separating_vector_passes_known_violates_facet) — REFUTED_AS_EXPECTED (refuted: true)`
- **Log:** `experiments/hec_n10_first_orbits/spark_lean436_axioms.txt`

## Pure-OM-2 Verifier, Static Scan & 3-Node Capsule Parity
- **Verifier:** `src/omsci_hec_n10_first_orbits.om` (`omega-inspector scan --strict --json`: `rc=0, verdict="CLEAN", max_regs=14, reg_over=0`; live verification of `4` orbits = `26,611,200` facets, `55/55` pair separation, `0/55` superbalance, `1,126,400` contraction edges, `44/44` boundary checks, `220/220` boundary-pair weighted Hamming contractions, live `4x4` `v_sep` cross-dot matrix, `6/6` runtime neg ctrls, `6/6` guards `rc=61..66`)
- **Publisher:** `src/omsci_hec_n10_first_orbits_publish.om` (`omega-inspector scan --strict --json`: `rc=0, verdict="CLEAN", max_regs=14, reg_over=0`; 1-bit XOR tamper at byte 192 -> `rc=61`, `0` bytes emitted)
- **Discovery & Prover Engines (all `CLEAN`, `reg_over=0`):** `src/omsci_hec10_ridge_hunter.om`, `src/omsci_hec10_ridge_walker.om`, `src/omsci_hec10_contraction_prover.om`, `src/omsci_hec10_orbit_sep.om`
- **Capsule:** `paper/hec_n10_first_orbits.omp` (`672` bytes)
- **`omega-inspector verify-capsule`:** `rc=0, verdict="PASS", omh08_x0=0x0eee04ec0ece9987, root_digest=0x2c62b3c37985866e` (1-bit tamper -> `rc=61, verdict="FAIL"`)
- **3-Node Bit-Exact SHA-256 (MacBook `a64macos` / Spark `aarch64` / Pi 5 `hub` `aarch64`):** `af0a8ceb6ef87d156f1a96935e46ea2a6c5ca372a9c2188dbbbc8fdca2899017` (`x86linux` cross-compile `PASS`)
- **Log:** `experiments/hec_n10_first_orbits/three_node_om2_parity.txt`

## Publication & Audit Gate
- **LaTeX / PDF:** `paper/hec_n10_first_orbits.tex` -> `paper/hec_n10_first_orbits.pdf` (`tectonic` `OVERFULL_HBOX: 0`, strict sole-author `I`/`my`/`me` voice, `0` plural pronouns, `Stapleton, M. Drake`, `ORCID 0009-0002-6890-7111`, transparent `AI Tooling Disclosure`).
- **Zenodo Metadata / CFF:** `paper/hec_n10_first_orbits.zenodo.json` (canonical `{"metadata": {...}}` wrapper, JSON valid), `paper/hec_n10_first_orbits.cff`.
