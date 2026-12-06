# Verification Receipt: `hec_n8_deep_frontier_and_n9_first_orbit`

## Scope & Claim-to-Proof Honesty
- **Target:** Deep Frontier of the 9-Party ($N=8$, 255D) Holographic Entropy Cone ($\mathrm{HEC}_8$): Eleven Brand-New Pairwise-$S_9$-Distinct Contraction-Proved Orbits ($3{,}810{,}240$ Inequalities) and Seven Standalone Lean 4.36.0 Kernel-Proved Full-Rank-$254/254$ Facet Orbits ($2{,}358{,}720$ Facets, including the first $\mathbb{Z}_2$-symmetric non-lift orbit $|\mathrm{Stab}_{S_9}|=2$).
- **Honesty Boundary:** All 11 brand-new certified orbits are strictly $N=8$ (9-party, 255D), pairwise $S_9$-distinct from Paper #86 (`NEW8_1..5`) and all 5 published Hippeläinen $N=8$ entries (`Q8A, R8, Q8, Q8', Q8''`). Four of the 11 orbits (`IDs 1,9,10,11`, $m \in \{11,14,15,15\}$) are contraction-proved in pure `OM-2` for all weighted graphs and attain rank `248–253/254` on the 6-star subset; seven (`IDs 2..8`, $m \in \{11..14\}$) attain full rank `254/254` on the 6-star witness bank and are fully proved in standalone Lean 4.36.0. No $N=9$ (10-party, 511D) non-lift orbit is claimed in this work.
- **Honest CPU-Only & Zero-Wolfram Policy:** 100% honest CPU-only (DGX Spark Grace, Apple Silicon, Raspberry Pi 5; zero decoupled GPU GEMM claims). Zero Wolfram MCP used; verified exclusively with open standalone oracles (Lean 4.36.0, `omega-inspector`, pure seeded `OM-2`).

## Lean 4.36.0 Formal Proof Receipt
- **Files:** `proofs/HecN8DeepFrontier/NewHEC8DeepFacet_{2,3,4,5,6,7,8}.lean` (importing `HECArbitraryGraph` and `HEC8WitnessGraphs` from Paper #86)
- **Compiler:** `Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)` (zero Mathlib, `0` errors, `0` warnings)
- **Public Theorems:** `9,002` (`7 × 1,286` theorems across the 7 full-rank-$254/254$ facet orbit modules, proving arbitrary-graph validity, exact rank `254/254`, and non-lift separation)
- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- `broken_model_controls: 21/21 executed (3 per facet module: neg_ctrl_1_tampered_contraction_fails, neg_ctrl_2_tightened_facet_violated_by_realized_graph, neg_ctrl_3_separating_vector_passes_SA_SSA_MMI_C7_Q8_violates_facet) — REFUTED_AS_EXPECTED (refuted: true)`
- **Log:** `experiments/hec_n8_deep_frontier_and_n9_first_orbit/spark_lean436_axioms.txt`

## Pure-OM-2 Verifier, Static Scan & 3-Node Capsule Parity
- **Verifier:** `src/omsci_hec_n8_deep_frontier.om` (`omega-inspector scan --strict --json`: `rc=0, verdict="CLEAN", max_regs=14, reg_over=0`; live verification of 11 orbits = `3,810,240` facets, `958,464` contraction edges, `5/5` runtime neg ctrls, `6/6` guards `rc=61..66`)
- **Publisher:** `src/omsci_hec_n8_deep_frontier_publish.om` (`omega-inspector scan --strict --json`: `rc=0, verdict="CLEAN", max_regs=14, reg_over=0`; 1-bit XOR tamper at byte 192 -> `rc=61`, `0` bytes emitted)
- **Capsule:** `paper/hec_n8_deep_frontier_and_n9_first_orbit.omp` (`672` bytes)
- **`omega-inspector verify-capsule`:** `rc=0, verdict="PASS", omh08_x0=0xf647535f1399aaf2, root_digest=0x50fea918966c4c0d`
- **3-Node Bit-Exact SHA-256 (MacBook `a64macos` / Spark `aarch64` / Pi 5 `hub` `aarch64`):** `1a01558da6a98b4e69b663d1e984ccc5595f9862fb4d88f9496c2448931feeb1` (`x86linux` cross-compile PASS)
- **Log:** `experiments/hec_n8_deep_frontier_and_n9_first_orbit/three_node_om2_parity.txt`

## Publication & Audit Gate
- **LaTeX / PDF:** `paper/hec_n8_deep_frontier_and_n9_first_orbit.tex` -> `paper/hec_n8_deep_frontier_and_n9_first_orbit.pdf` (`tectonic` `OVERFULL_HBOX: 0`, strict sole-author `I`/`my`/`me` voice, `0` plural pronouns, `Stapleton, M. Drake`, `ORCID 0009-0002-6890-7111`, transparent `AI Tooling Disclosure`).
- **Zenodo Metadata / CFF:** `paper/hec_n8_deep_frontier_and_n9_first_orbit.zenodo.json` (canonical `{"metadata": {...}}` wrapper, JSON valid), `paper/hec_n8_deep_frontier_and_n9_first_orbit.CITATION.cff`.
