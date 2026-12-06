# Upstream HEC Registry Submission Receipt (Complete Phase 1 + Phase 2)

- **Author:** Stapleton, M. Drake (ORCID `0009-0002-6890-7111`, `drake@aienos.com`)
- **Date:** 2026-12-03
- **Bundle Root:** `experiments/upstream_submissions/hec_registry/`
- **Verifier Source:** `src/omsci_hec_kit_verify.om` (100% pure seeded `OM-2`, zero C/GCC, zero Python runtime, zero Wolfram, zero floats)
- **Compute Scope:** Honest CPU-only (`GPU Scope: NOT_RUN`)
- **External Network Actions:** None taken (`0` external emails sent, `0` third-party GitHub PRs opened; staged cleanly in-repo for human review)

## 1. Orbit & Inequality Accounting (7 Live Zenodo Papers)

| Paper | Live Zenodo DOI | $N$ (Parties) | Orbits | Inequalities | Contraction Edges | Verification Tier |
|---|---|---|---:|---:|---:|---|
| #69 | [`10.5281/zenodo.24732554`](https://zenodo.org/records/24732554) | $N=6$ ($7$) | `7` | `30,240` | `450,560` | `7/7` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| #74 | [`10.5281/zenodo.24734549`](https://zenodo.org/records/24734549) | $N=7$ ($8$) | `9` | `292,320` | `87,744` | `9/9` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| #86 | [`10.5281/zenodo.24736789`](https://zenodo.org/records/24736789) | $N=8$ ($9$) | `5` | `1,814,400` | `132,096` | `5/5` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| #110 | [`10.5281/zenodo.24738422`](https://zenodo.org/records/24738422) | $N=8$ ($9$) | `11` | `3,810,240` | `958,464` | `7/11` Lean 4.36.0 rank-254/254 facets (`2,358,720`); `4/11` pure-OM-2 contraction-proved partial-rank (`1,451,520`) |
| #288 | [`10.5281/zenodo.24803637`](https://zenodo.org/records/24803637) | $N=9$ ($10$) | `4` | `14,515,200` | `397,312` | `4/4` Lean 4.36.0 rank-510/510 asymmetric facet (`0 sorry`, `0 native_decide`) |
| #302 | [`10.5281/zenodo.24808654`](https://zenodo.org/records/24808654) | $N=9$ ($10$) + all $N \ge 5$ | `3` | `2,419,200` | `1,101,824` | `3/3` Lean 4.36.0 rank-510/510 symmetric (`S_3`/`Z_3`) facets (+ `53,248` $k=2$ edges on `SYM9_1`) + Universal All-$N$ $\mathcal{G}^k(C_5)$ family (non-facet for $k \ge 1$) |
| #304 | [`10.5281/zenodo.24811415`](https://zenodo.org/records/24811415) | $N=10$ ($11$) | `4` | `26,611,200` | `1,126,400` | `4/4` Lean 4.36.0 rank-1,022/1,022 $S_3$-symmetric facet (`0 sorry`, `0 native_decide`; incl. all-unit-coeff `NEW10_2`) |
| **Total** | **7 live DOIs (HTTP 200)** | **$N=6..10$ (+ all $N \ge 5$)** | **43** | **49,492,800** | **4,254,400** | **39 Lean full-rank facet orbits (`48,041,280`) + 4 contraction-proved partial-rank (`1,451,520`) + All-$N$ $\mathcal{G}^k(C_5)$** |

## 2. Deterministic Verification Receipts

1. **Static Hazard Scan (`omega-inspector scan --strict --json src/omsci_hec_kit_verify.om`):**
   - `verdict: "CLEAN"`, `rc: 0`, `functions: 20`, `edges: 28`, `max_regs: 10`, `reg_warn: 0`, `reg_over: 0`, `param_over6: 0`, `unbounded_while: 0`, `call_cycles: 0`.
2. **1-Command Pure Seeded OM-2 Verifier (`sh experiments/upstream_submissions/hec_registry/verify_hec_kit.sh`):**
   - `HEC_KIT_ALL: PASS orbits=43/43 total_contraction_edges=4254400`
   - `bell_err = 0` across all `43/43` orbits (exact superbalance across all $\binom{N+1}{2}$ party pairs).
   - `pair_sep`: `21/21` ($N=6$), `28/28` ($N=7$), `36/36` ($N=8$), `45/45` ($N=9$), `55/55` ($N=10$) across all `43/43` orbits (exact non-lift separation).
   - Boundary preservation (`f(0) = 0` and exact `f(x_p) = y_p` for every party $p$) and exact weighted Hamming contraction ($d_\beta(f(x), f(y)) \le d_\alpha(x, y)$) verified across all `4,254,400` hypercube edges.
   - Built-in runtime negative controls (`broken_model_controls`): `86/86` (`2/2` per orbit — `NC1` corrupted boundary `f(0) ^= 1` rejected with `rc=21`; `NC2` corrupted edge `f(1) = f(0) ^ all_rhs` rejected with `rc=1`) — `REFUTED_AS_EXPECTED (refuted: true)`.
3. **Archived Lean 4.36.0 Proof Hygiene (39/43 Full-Rank Facet Orbits + Infinite Family):**
   - `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, broken-model negative controls (`neg_ctrl_1..3`) refuted in every archived Lean module (`proofs/HecN6SevenFacets/`, `proofs/HecN7NineFacets/`, `proofs/HecN8FiveFacets/`, `proofs/HecN8DeepFrontier/`, `proofs/HecN9FirstOrbits/`, `proofs/HecInfiniteAndSym9/`, `proofs/HecN10FirstOrbits/`).
4. **Integrity Manifest (`SHA256SUMS.txt`):**
   - Verified `100% OK` via `shasum -a 256 -c SHA256SUMS.txt`.

## 3. Provenance & AI Tooling Disclosure

I am the sole human author of these mathematical results and this submission kit. AI coding and verification assistants were used strictly as non-author engineering tools to automate format export, verifier scripting, and packaging; every mathematical claim is independently verified by the deterministic pure-OM-2 verifier and archived standalone Lean 4.36.0 proofs recorded above.
