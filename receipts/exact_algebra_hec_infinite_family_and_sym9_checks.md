# Exact Algebra & Novelty Verification Receipt: `hec_infinite_family_and_sym9`

- **Policy:** Zero Wolfram MCP; exact integer arithmetic in pure seeded `OM-2` and standalone Lean 4.36.0.
- **GPU Scope:** `NOT_RUN` (honest CPU-only execution).

## Track A — Three Symmetric Full-Rank `510/510` `HEC_9` Extreme Facet Orbits

| Orbit | Hash | $(m, n_{\mathrm{split}})$ | Wt | $\max|c|$ | $|\mathrm{Stab}_{S_{10}}|$ | Group | $|\mathrm{Orb}|$ | Tight Rays | Exact Rank | Contraction Edges ($k=1$) | $v_{\mathrm{sep}}$ Cross-Dot Row |
|---|---|---|---:|---:|---:|---|---:|---:|---|---:|---|
| `SYM9_1` | `0xc96292c113dd18b5` | `(13, 16)` | 14 | 2 | 6 | `S_3 (D_3)` | 604,800 | 6,293 | `510/510` | 53,248 (+53,248 `k=2`) | `[-2, 244, 193]` |
| `SYM9_2` | `0xd7664db8bd6c3123` | `(16, 18)` | 17 | 2 | 6 | `S_3 (D_3)` | 604,800 | 4,851 | `510/510` | 524,288 | `[263, -1, 257]` |
| `SYM9_3` | `0x7610acd95b240733` | `(16, 18)` | 16 | 2 | 3 | `Z_3` | 1,209,600 | 6,496 | `510/510` | 524,288 | `[178, 274, -1]` |
| **Total** | **3 orbits** | — | — | 2 | `>= 3` | — | **2,419,200** | — | **3/3 Full** | **1,101,824** | diag `< 0`, off-diag `>= 178` |

- **Superbalance & Pair Separation:** `45/45` pair separation and `0/45` Bell-pair errors on all 3 orbits.
- **$S_{10}$ Disjointness:** Strictly $S_{10}$-disjoint from all 28 prior $N=9$/lifted reference inequalities, all 4 asymmetric `NEW9_1..NEW9_4` orbits (Paper #288), and each other (`34/34` exclusions per orbit).
- **Artifact SHA-256 Hashes:**
  - `experiments/hec_infinite_family_and_sym9/results/targets_inf_sym9.json`: `9da55385e7e2152711a4985db4035d0b1222a145ab4279354080567ad1782bed`
  - `experiments/hec_infinite_family_and_sym9/results/maps/SYM9_1_map.bin`: `24793eb5b271e33d45f43e3615ab6fa47aebc6031ebb144270d2b8d7a8549fc8`
  - `experiments/hec_infinite_family_and_sym9/results/maps/SYM9_2_map.bin`: `c8416196b2d5114df0791f36e027b537c19d76a5ab4e17039afa78af4030c50c`
  - `experiments/hec_infinite_family_and_sym9/results/maps/SYM9_3_map.bin`: `6758fff4b6a61a8f7d1eb49ee42e613794c8cc4054b4e0bd12375dc962a3c4b0`

## Track B — Universal All-$N$ MMI-Gluing Family $\mathcal{G}^k(C_5)$ (All $N = 5 + k \ge 5$)

| $k$ | $N$ | $m = 5+2k$ | $n = 6+3k$ | Hypercube Edges Verified (`src/omsci_hec_inf_verify.om`) | Pair Sep | Bell Err | $\mathcal{G}^k(C_5) \cdot v_{\mathrm{sep}}(k)$ | Min SA / SSA / MMI |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0 | 5 | 5 | 6 | 80 / 80 | 15/15 | 0/15 | `-1` | `0 / 0 / 0` |
| 1 | 6 | 7 | 9 | 448 / 448 | 21/21 | 0/21 | `-1` | `0 / 0 / 0` |
| 2 | 7 | 9 | 12 | 2,304 / 2,304 | 28/28 | 0/28 | `-1` | `0 / 0 / 0` |
| 3 | 8 | 11 | 15 | 11,264 / 11,264 | 36/36 | 0/36 | `-1` | `0 / 0 / 0` |
| 4 | 9 | 13 | 18 | 53,248 / 53,248 | 45/45 | 0/45 | `-1` | `0 / 0 / 0` |
| **$\forall k \in \mathbb{N}$** | **$5+k$** | **$5+2k$** | **$6+3k$** | **Universal Lean 4.36.0 (`InfiniteHECFamily.lean`)** | **$\binom{N+1}{2}/\binom{N+1}{2}$** | **0** | **`-1`** | **$\ge 0 / \ge 0 / \ge 0$** |

- **Honest Scope:** For $k \ge 1$, $\mathcal{G}^k(C_5)$ is a glued sum $C_5 + \sum_{t=1}^k \mathrm{MMI}_t$ with exact term cancellation and is NOT claimed to be an extreme facet for $k \ge 1$.

## Lean 4.36.0 Cross-Check Hygiene
- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- `broken_model_controls: 15/15 executed across proofs/HecInfiniteAndSym9/ (3 ScaledContractionSoundness, 3 InfiniteHECFamily, 9 SymHEC9Facet_{1..3}) — REFUTED_AS_EXPECTED (refuted: true)`
