# Verification Receipt: `hec_infinite_family_and_sym9`

## Scope & Claim-to-Proof Honesty
- **Target:** (1) Universal Contraction-Preserving Non-Lift MMI-Gluing Theorem & Closed-Form All-$N$ Parametric Holographic Entropy Inequality Family $\mathcal{G}^k(C_5)$ for every integer $N = 5 + k \ge 5$ (both even and odd $N$); and (2) Three brand-new, pairwise-$S_{10}$-distinct, non-trivially symmetric ($|\mathrm{Stab}_{S_{10}}| \in \{6, 6, 3\}$) full-rank $510/510$ extreme facet orbits of $\mathrm{HEC}_9$ (`SYM9_1`..`SYM9_3`, totaling `2,419,200` new symmetric facets across `1,101,824` `k=1` contraction edges + `53,248` `k=2` scaled contraction edges on `SYM9_1`).
- **Honesty Boundary:** For Track B ($\mathcal{G}^k(C_5)$), for $k \ge 1$ the inequality is a glued sum $C_5 + \sum_{t=1}^k \mathrm{MMI}_t$ with exact term cancellation and is explicitly **NOT** claimed to be an extreme facet for $k \ge 1$ (it is proved valid, superbalanced, all-pair-separated non-lift, and SA+SSA+MMI-separating for all $k \ge 0$). For Track A (`SYM9_1`..`SYM9_3`), all three orbits are proved full-rank $510/510$ extreme facets strictly $S_{10}$-disjoint from all 28 prior $N=9$/lifted inequalities, all 4 asymmetric `NEW9_1`..`NEW9_4` orbits (Paper #288), and each other (34 exclusions each); no claim of complete enumeration of $\mathrm{HEC}_9$ is made.
- **GPU Scope:** `NOT_RUN` (100% honest CPU-only: DGX Spark Grace, Apple Silicon, Raspberry Pi 5; zero C/GCC, zero CUDA, zero Wolfram MCP).

## Lean 4.36.0 Formal Proof Receipt
- **Files:** `proofs/HecInfiniteAndSym9/` (`20` `.lean` files: `ScaledContractionSoundness.lean`, `InfiniteHECFamily.lean`, `SymHEC9Facet_{1..3}_Common.lean`, `SymHEC9Facet_{1..3}_Part{1..4}.lean`, `SymHEC9Facet_{1..3}.lean` + `REPRODUCE.md`)
- **Compiler:** `Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)` (zero Mathlib, `0` errors, `0` warnings)
- **Public Theorems:** `8,707` theorems across the 20 standalone files proving universal scaled contraction soundness, universal all-$N$ $\mathcal{G}^k(C_5)$ soundness/all-pair-sep/superbalance/`v_sep(k)` SA+SSA+MMI clearance, kernel-verified $S_{10}$ stabilizer generator preservation (`stabGen_0_preserves_facet`, `stabGen_1_preserves_facet`), arbitrary weighted-graph validity, and exact realized facet rank `510/510` over $\mathbb{Q}$ (`465` star/double-star + `45` Bell rays via Base-$2^{20}$ Kronecker GMP modular rank)
- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- `broken_model_controls: 15/15 executed (3 in ScaledContractionSoundness, 3 in InfiniteHECFamily, 9 across SymHEC9Facet_{1..3}) — REFUTED_AS_EXPECTED (refuted: true)`
- **Log:** `experiments/hec_infinite_family_and_sym9/spark_lean436_axioms.txt`

## Pure-OM-2 Verifier, Static Scan & 3-Node Capsule Parity
- **Verifier:** `src/omsci_hec_infinite_family_and_sym9.om` (`omega-inspector scan --strict --json`: `rc=0, verdict="CLEAN", max_regs=15, reg_over=0`; live verification of `3` symmetric orbits = `2,419,200` facets, `45/45` pair separation, `0/45` superbalance, `1,101,824` `k=1` edges, `30/30` boundary checks, `135/135` boundary-pair weighted Hamming checks, live `12/12` `f_mmi` & `80/80` $C_5$ edges, live `3x3` `v_sep` cross-dot matrix, `6/6` runtime neg ctrls, `6/6` guards `rc=61..66`)
- **Publisher:** `src/omsci_hec_infinite_family_and_sym9_publish.om` (`omega-inspector scan --strict --json`: `rc=0, verdict="CLEAN", max_regs=14, reg_over=0`; 1-bit XOR tamper at byte 192 -> `rc=61`, `0` bytes emitted)
- **Discovery & Prover Engines (all `CLEAN`, `reg_over=0`):** `src/omsci_hec9_sym_hunter.om`, `src/omsci_hec9_scaled_prover.om`, `src/omsci_hec_inf_verify.om`
- **Capsule:** `paper/hec_infinite_family_and_sym9.omp` (`672` bytes)
- **`omega-inspector verify-capsule`:** `rc=0, verdict="PASS", omh08_x0=0x9372572c3ba68a73, root_digest=0xe99ffdb6cada6e23` (1-bit tamper -> `rc=61, verdict="FAIL"`)
- **3-Node Bit-Exact SHA-256 (MacBook `a64macos` / Spark `aarch64` / Pi 5 `hub` `aarch64`):** `f06d2069464f7cd7dc7884e627e3b08c5a14c974c7030a036a305c47d06d7c1c` (`x86linux` cross-compile `PASS`)
- **Log:** `experiments/hec_infinite_family_and_sym9/three_node_om2_parity.txt`

## Publication & Audit Gate
- **LaTeX / PDF:** `paper/hec_infinite_family_and_sym9.tex` -> `paper/hec_infinite_family_and_sym9.pdf` (`tectonic` `OVERFULL_HBOX: 0`, strict sole-author `I`/`my`/`me` voice, `0` plural pronouns, `Stapleton, M. Drake`, `ORCID 0009-0002-6890-7111`, transparent `AI Tooling Disclosure`).
- **Zenodo Metadata / CFF:** `paper/hec_infinite_family_and_sym9.zenodo.json` (canonical `{"metadata": {...}}` wrapper, JSON valid), `paper/hec_infinite_family_and_sym9.cff`.
