# Upstream Registry Submission Kit: Holographic Entropy Cone (HEC)

- **Author:** M. Drake Stapleton (ORCID `0009-0002-6890-7111`, `drake@aienos.com`)
- **Date:** 2026-12-03
- **Targets:**
  1. `SergioHC95/Holographic-Entropy-Cone` (Sergio Hernández-Cuenca)
  2. `ahippelainen/unscaled-contraction-public` (A. Hippeläinen)
  3. Prof. Bartłomiej Czech (Tsinghua IAS — research reference note)
- **External Network Actions:** None taken (`0` emails sent, `0` external PRs opened; staged cleanly in-repo for human submission).

## What This Kit Contains (Complete Phase 1 + Phase 2 Catalog)

All **43 published brand-new HEC orbits** (**49,492,800** individual inequalities, **4,254,400** verified hypercube contraction edges) across $N = 6, 7, 8, 9, 10$, plus the **Universal All-$N$ Infinite Parametric Family $\mathcal{G}^k(C_5)$** ($N \ge 5$), from **7 live Zenodo-archived papers**:

| Paper | Live Zenodo DOI | $N$ (Parties) | Orbits | Total Inequalities | Contraction Edges | Verification Tier |
|---|---|---|---:|---:|---:|---|
| #69 | [`10.5281/zenodo.24732554`](https://zenodo.org/records/24732554) | $N=6$ ($7$) | `7` | `30,240` | `450,560` | `7/7` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| #74 | [`10.5281/zenodo.24734549`](https://zenodo.org/records/24734549) | $N=7$ ($8$) | `9` | `292,320` | `87,744` | `9/9` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| #86 | [`10.5281/zenodo.24736789`](https://zenodo.org/records/24736789) | $N=8$ ($9$) | `5` | `1,814,400` | `132,096` | `5/5` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| #110 | [`10.5281/zenodo.24738422`](https://zenodo.org/records/24738422) | $N=8$ ($9$) | `11` | `3,810,240` | `958,464` | **`7/11`** Lean 4.36.0 rank-254/254 facets (`2,358,720`); **`4/11`** pure-OM-2 contraction-proved partial-rank (`1,451,520`) |
| #288 | [`10.5281/zenodo.24803637`](https://zenodo.org/records/24803637) | $N=9$ ($10$) | `4` | `14,515,200` | `397,312` | `4/4` Lean 4.36.0 rank-510/510 asymmetric facet (`0 sorry`, `0 native_decide`) |
| #302 | [`10.5281/zenodo.24808654`](https://zenodo.org/records/24808654) | $N=9$ ($10$) + all $N \ge 5$ | `3` | `2,419,200` | `1,101,824` | `3/3` Lean 4.36.0 rank-510/510 symmetric (`S_3`/`Z_3`) facets (+ `53,248` $k=2$ scaled edges on `SYM9_1`) + All-$N$ $\mathcal{G}^k(C_5)$ infinite family |
| #304 | [`10.5281/zenodo.24811415`](https://zenodo.org/records/24811415) | $N=10$ ($11$) | `4` | `26,611,200` | `1,126,400` | `4/4` Lean 4.36.0 rank-1,022/1,022 $S_3$-symmetric facet (`0 sorry`, `0 native_decide`; incl. all-unit-coeff `NEW10_2`) |
| **Total** | **7 live DOIs** | **$N=6..10$ (+ all $N \ge 5$)** | **43** | **49,492,800** | **4,254,400** | **39 Lean full-rank facet orbits (`48,041,280`) + 4 contraction-proved partial-rank (`1,451,520`) + All-$N$ $\mathcal{G}^k(C_5)$** |

> [!IMPORTANT]
> **Honest Claim-to-Proof Separation:**
> - **Paper #110:** In `CATALOG.csv` and all exported JSON/text files, the `7` Lean 4.36.0 rank-254/254 facet orbits (`NEW8Deep_2..8`, `2,358,720` facets) are labeled `lean4_full_rank_facet`, while the `4` contraction-proved partial-rank orbits (`NEW8Deep_1, 9, 10, 11`, `1,451,520` valid inequalities) are explicitly labeled `om2_contraction_partial_rank`.
> - **Paper #302 Infinite Family $\mathcal{G}^k(C_5)$:** Proven valid, superbalanced, all-pair-separated non-lift, and SA+SSA+MMI-separating for all $N = 5 + k \ge 5$ (both even and odd $N$) over all finite weighted graphs (`proofs/HecInfiniteAndSym9/InfiniteHECFamily.lean`). Because $\mathcal{G}^k(C_5)$ is a glued sum for $k \ge 1$, it is **not** claimed to be a facet for $k \ge 1$; concrete full-rank extreme facets are provided separately across $N = 6, 7, 8, 9, 10$.

## Directory Layout

- `CATALOG.csv` — Master machine-readable index of every orbit (DOI, $N$, hash, $(m, n_{\text{split}})$, weights, $|\mathrm{Stab}|$, orbit size, contraction edges, verification tier, Lean certificate path, map SHA-256, and `S_...` inequality string).
- `INFINITE_FAMILY_GK_C5.md` — Closed-form specification and proof summary for the universal all-$N$ $\mathcal{G}^k(C_5)$ family (Paper #302, `10.5281/zenodo.24808654`).
- `sergio_hc/` — Format for `SergioHC95/Holographic-Entropy-Cone`:
  - `hec_n{6,7,8,9,10}_orbits.json` and `hec_all_orbits.json` (human-readable `S_...` string + canonical $(2^N-1)$ integer vector + sparse terms + stabilizer/orbit size + Lean path + Zenodo DOI)
  - `hec_n{6,7,8,9,10}_facets.txt` (plain-text `S_...` listings with metadata headers)
- `hippelainen/` — Format for `ahippelainen/unscaled-contraction-public`:
  - `inequalities_hec_all.txt` (`NAME (N = K): LHS >= RHS` format across all 43 orbits)
  - `bitmask_specs/<orbit_id>.spec.txt` (LHS/RHS bitmasks, weights, and exact party boundaries $(x^{(p)}, y^{(p)})$)
  - `maps_bin/<orbit_id>_map.bin` (raw little-endian `u32[2^m]` contraction maps)
  - `maps_hex/<orbit_id>_map.hex` (human-readable hex contraction tables)
  - `maps_spec_bin/<orbit_id>.omspec` (compact binary specs for the pure-OM-2 verifier)
- `verify_hec_kit.sh` — 1-command zero-dependency verifier powered by `src/omsci_hec_kit_verify.om` (100% pure seeded OM-2, zero C/GCC, zero Python, zero Wolfram, zero floats).
- `OUTREACH_SERGIO_HC.md`, `OUTREACH_HIPPELAINEN.md`, `OUTREACH_CZECH.md` — Maintainer cover notes.
- `RECEIPT.md` & `SHA256SUMS.txt` — Verification transcript and SHA-256 integrity manifest.

## One-Command Verification

```bash
sh experiments/upstream_submissions/hec_registry/verify_hec_kit.sh
```

This compiles `src/omsci_hec_kit_verify.om` (if needed), runs `omega-inspector scan --strict --json`, verifies superbalance (`bell_err=0`), non-lift pair separation (`(N+1)*N/2`), boundary preservation (`f(0)=0` and all $N$ party rows), every weighted Hamming contraction edge ($d_\beta(f(x), f(y)) \le d_\alpha(x, y)$), `2/2` built-in runtime `broken_model_controls` per orbit (`86/86`, `REFUTED_AS_EXPECTED`), and checks `SHA256SUMS.txt`. All `39/43` archived Lean 4.36.0 full-rank facet modules pass with `sorry_count: 0`, `native_decide_count: 0`, `#print axioms: [propext, Classical.choice, Quot.sound]`, and Lean `broken_model_controls` (`neg_ctrl_1..3` refuted).

## Provenance & AI Tooling Disclosure

I am the sole human author of these results and this submission kit. AI coding and verification assistants were used strictly as non-author engineering tools for format conversion, verifier scripting, and packaging; every mathematical claim is independently verified by the deterministic pure-OM-2 verifier and archived standalone Lean 4.36.0 proofs.
