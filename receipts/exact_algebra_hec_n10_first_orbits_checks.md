# Exact Algebra & Novelty Verification Receipt: `hec_n10_first_orbits`

- **Policy:** Zero Wolfram MCP; exact integer arithmetic in pure seeded `OM-2` and standalone Lean 4.36.0.
- **GPU Scope:** `NOT_RUN` (honest CPU-only execution).

## First Four Certified 11-Party (`N=10`, 1,023D) `HEC_10` Extreme Facet Orbits

| Orbit | Hash | $(m, n_{\mathrm{split}})$ | Wt | $\max|c|$ | $|\mathrm{Stab}_{S_{11}}|$ | Group | $|\mathrm{Orb}|$ | Tight Rays | Exact Rank | Contraction Edges | $v_{\mathrm{sep}}$ Cross-Dot Row |
|---|---|---|---:|---:|---:|---|---:|---:|---|---:|---|
| `NEW10_1` | `0x18fd53d9c82b02ef` | `(16, 18)` | 16 | 2 | 6 | `S_3 (D_3)` | 6,652,800 | 8,879 | `1,022/1,022` | 524,288 | `[-1, 196, 633, 233]` |
| `NEW10_2` | `0x0aba6d433f05c2e4` | `(12, 13)` | 12 | 1 | 6 | `S_3 (D_3)` | 6,652,800 | 11,166 | `1,022/1,022` | 24,576 | `[565, -1, 934, 847]` |
| `NEW10_3` | `0x0ce9412edc668d7f` | `(13, 15)` | 13 | 2 | 6 | `S_3 (D_3)` | 6,652,800 | 7,565 | `1,022/1,022` | 53,248 | `[361, 306, -1, 325]` |
| `NEW10_4` | `0xa8d169f30bdbe072` | `(16, 21)` | 19 | 2 | 6 | `S_3 (D_3)` | 6,652,800 | 7,850 | `1,022/1,022` | 524,288 | `[159, 308, 507, -1]` |
| **Total** | **4 orbits** | — | — | `<= 2` | 6 | `S_3` | **26,611,200** | — | **4/4 Full** | **1,126,400** | diag `-1 < 0`, off-diag `>= 159` |

- **Superbalance & Pair Separation:** `55/55` pair separation and `0/55` Bell-pair errors on all 4 orbits (strictly non-lift from all $N \le 9$ inequalities).
- **$S_{11}$ Disjointness:** Strictly $S_{11}$-disjoint from all 32 cataloged lifted $N \le 9$ inequalities and from each other.
- **Artifact SHA-256 Hashes:**
  - `experiments/hec_n10_first_orbits/results/targets_hec10.json`: `f65a7d0bc1bcd584ecd4ebf3fa5a95fbc81c664308e46fe033827b250e2f5fdd`
  - `experiments/hec_n10_first_orbits/results/maps/NEW10_1_map.bin`: `bfdeb99bdef6338d99207dba95ebc35fc6a8280b10263ef1f283bc67f47c7fe8`
  - `experiments/hec_n10_first_orbits/results/maps/NEW10_2_map.bin`: `eee8a9ec96c864ef9c5f67126515a7f636b285a2599f828d379487444d8d67f9`
  - `experiments/hec_n10_first_orbits/results/maps/NEW10_3_map.bin`: `4a4e30e8f49de524b4291455d0c9aa54d040d19df649f2614e3fe913dfb56da9`
  - `experiments/hec_n10_first_orbits/results/maps/NEW10_4_map.bin`: `95c9c0920cb9fd3432cf75fbad147c77f57658dee03738bd866d588304adc0d3`

## Lean 4.36.0 Cross-Check Hygiene
- `sorry_count: 0`
- `native_decide_count: 0`
- `axioms: [propext, Classical.choice, Quot.sound]`
- `broken_model_controls: 12/12 executed across proofs/HecN10FirstOrbits/ (3 per facet module NewHEC10Facet_{1..4}) — REFUTED_AS_EXPECTED (refuted: true)`
