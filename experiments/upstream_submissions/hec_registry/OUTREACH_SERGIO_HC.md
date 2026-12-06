# Maintainer Cover Note: `SergioHC95/Holographic-Entropy-Cone`

- **Recipient:** Sergio Hernández-Cuenca (`SergioHC95/Holographic-Entropy-Cone`)
- **From:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)
- **Suggested Subject / PR Title:** `43 New HEC Facet Orbits Across N=6..10 (49,492,800 Inequalities) + All-N Family with Contraction Maps & Lean 4 Proofs`
- **Status:** Staged in-repo for human review (not sent; no external PR opened)

---

Dear Dr. Hernández-Cuenca,

I am writing to share a reproducible dataset of **43 brand-new Holographic Entropy Cone (HEC) orbits** totaling **49,492,800 individual inequalities** across $N = 6, 7, 8, 9, 10$ — including the **first four genuine 11-party ($N = 10$, 1,023D) facet orbits** (`NEW10_1..4`) and **three new symmetric $N = 9$ facet orbits** (`SYM9_1..3`) — together with a closed-form all-$N$ valid non-lift family $\mathcal{G}^k(C_5)$ ($N \ge 5$). All 43 orbits are strictly disjoint from all $88{,}058$ $N = 6$ orbits in `SergioHC95/Holographic-Entropy-Cone@f0a56ab`, all $N \le 9$ lifts, cyclic/toric/projective-plane families, and all published entries in `ahippelainen/unscaled-contraction-public`.

### Summary by Party Count (7 Live Zenodo Papers)

| $N$ (Parties) | Paper & Live Zenodo DOI | Orbits | Total Inequalities | Certification Tier |
|---|---|---:|---:|---|
| $N = 6$ ($7$) | Paper #69 (`10.5281/zenodo.24732554`) | `7` | `30,240` | `7/7` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| $N = 7$ ($8$) | Paper #74 (`10.5281/zenodo.24734549`) | `9` | `292,320` | `9/9` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| $N = 8$ ($9$) | Paper #86 (`10.5281/zenodo.24736789`) | `5` | `1,814,400` | `5/5` Lean 4.36.0 full-rank facet (`0 sorry`, `0 native_decide`) |
| $N = 8$ ($9$) | Paper #110 (`10.5281/zenodo.24738422`) | `11` | `3,810,240` | **`7/11`** Lean 4.36.0 rank-254/254 facets (`2,358,720`); **`4/11`** contraction-proved partial-rank (`1,451,520`, labeled explicitly) |
| $N = 9$ ($10$) | Paper #288 (`10.5281/zenodo.24803637`) | `4` | `14,515,200` | `4/4` Lean 4.36.0 rank-510/510 asymmetric facet (`0 sorry`, `0 native_decide`) |
| $N = 9$ ($10$) + all $N \ge 5$ | Paper #302 (`10.5281/zenodo.24808654`) | `3` | `2,419,200` | `3/3` Lean 4.36.0 rank-510/510 symmetric (`S_3`/`Z_3`) facets + All-$N$ $\mathcal{G}^k(C_5)$ valid non-lift family (non-facet for $k \ge 1$) |
| $N = 10$ ($11$) | Paper #304 (`10.5281/zenodo.24811415`) | `4` | `26,611,200` | `4/4` Lean 4.36.0 rank-1,022/1,022 $S_3$-symmetric facet (incl. all-unit-coeff `NEW10_2`) |
| **Total** | **7 live Zenodo records** | **43** | **49,492,800** | **39 Lean full-rank facet orbits (`48,041,280`) + 4 contraction-proved partial-rank (`1,451,520`)** |

### What Is Included in the Kit

1. **`sergio_hc/`**: `hec_n{6,7,8,9,10}_orbits.json`, `hec_all_orbits.json`, and `hec_n{6,7,8,9,10}_facets.txt` with human-readable `S_...` strings, canonical $(2^N - 1)$ integer vectors, exact $|\mathrm{Stab}_{S_{N+1}}|$ and orbit sizes, `verification_tier`, Lean 4 paths, and live Zenodo DOIs.
2. **`hippelainen/`**: unscaled ($k_{\min} = 1$) contraction maps (`.bin` and `.hex`) and bitmask specs for all 43 orbits (`4,254,400` edges total).
3. **`INFINITE_FAMILY_GK_C5.md`**: closed-form specification for the universal all-$N$ $\mathcal{G}^k(C_5)$ family.
4. **`verify_hec_kit.sh` + `src/omsci_hec_kit_verify.om`**: one-command zero-dependency verifier checking superbalance, non-lift separation, exact boundary conditions, and every contraction edge across all 43 maps.
5. **`CATALOG.csv` & `SHA256SUMS.txt`**: full machine-readable index and integrity manifest.

I would be happy to format a pull request directly against `SergioHC95/Holographic-Entropy-Cone` (e.g., under `data/n=6/` through `data/n=10/`) in whichever schema you prefer.

### Provenance & AI Tooling Disclosure

I am the sole human author of these results and this submission package. AI coding and verification assistants were used strictly as non-author engineering tools during search orchestration, format conversion, and packaging; every mathematical claim is independently verified by deterministic contraction-map checks and standalone Lean 4.36.0 kernel proofs (zero `sorry`, zero `native_decide`, standard axioms `[propext, Classical.choice, Quot.sound]`).

Best regards,

M. Drake Stapleton  
ORCID: `0009-0002-6890-7111`  
`drake@aienos.com`  
`https://github.com/drakestapleton/omega-principia`
