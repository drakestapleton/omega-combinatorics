# Maintainer Cover Note: `ahippelainen/unscaled-contraction-public`

- **Recipient:** A. Hippeläinen (`ahippelainen/unscaled-contraction-public`)
- **From:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)
- **Suggested Subject / PR Title:** `43 New Unscaled (k_min = 1) Contraction-Map Certificates Across N=6..10 (4,254,400 Verified Edges)`
- **Status:** Staged in-repo for human review (not sent; no external PR opened)

---

Dear Dr. Hippeläinen,

Thank you for maintaining `ahippelainen/unscaled-contraction-public` and publishing your contraction-scaling certificates (`hexagon:2611.00252v1`, `hexagon:2611.00946v1`). Your `certificates/inequalities.txt` catalog was an essential baseline for my novelty audits across $N = 7, 8, 9, 10$.

I am writing to share **43 brand-new superbalanced, non-lift HEC orbits** ($N = 6, 7, 8, 9, 10$; **49,492,800 inequalities**, **4,254,400 verified hypercube contraction edges**) that all admit **unscaled ($k_{\min} = 1$) contraction maps** and are strictly disjoint from all $23$ $N = 7$ entries (including $F_7$), all $5$ $N = 8$ entries (`Q8A`, `R8`, `Q8`, `Q8'`, `Q8''`), and both $N = 9$ star entries (`G9`, `H9`) in your repository:

- **$N = 6$ (Paper #69, `10.5281/zenodo.24732554`):** 7 orbits (`NEW6_1..7`, `30,240` facets, `450,560` edges), all Lean 4.36.0 full-rank certified.
- **$N = 7$ (Paper #74, `10.5281/zenodo.24734549`):** 9 orbits (`NEW7_1..9`, `292,320` facets, `87,744` edges), including `NEW7_1` ($m=7, n=8, |\mathrm{Stab}|=2$), all Lean 4.36.0 full-rank certified.
- **$N = 8$ (Paper #86, `10.5281/zenodo.24736789`):** 5 orbits (`NEW8_1..5`, `1,814,400` facets, `132,096` edges), all Lean 4.36.0 full-rank certified.
- **$N = 8$ (Paper #110, `10.5281/zenodo.24738422`):** 11 contraction-proved orbits (`NEW8Deep_1..11`, `3,810,240` inequalities, `958,464` edges): `7/11` (`NEW8Deep_2..8`, `2,358,720` facets, including a $\mathbb{Z}_2$-symmetric $|\mathrm{Stab}|=2$ orbit) are Lean 4.36.0 rank-254/254 certified, while `4/11` (`NEW8Deep_1, 9, 10, 11`, `1,451,520` inequalities) are contraction-proved valid inequalities with partial realized rank (explicitly distinguished in `CATALOG.csv`).
- **$N = 9$ (Paper #288, `10.5281/zenodo.24803637`):** 4 asymmetric orbits (`NEW9_1..4`, `14,515,200` facets, `397,312` edges), all Lean 4.36.0 rank-510/510 certified.
- **$N = 9$ Symmetric + All-$N$ Family (Paper #302, `10.5281/zenodo.24808654`):** 3 symmetric orbits (`SYM9_1..3`, $S_3$/$Z_3$, `2,419,200` facets, `1,101,824` $k=1$ edges, plus a $k=2$ scaled contraction soundness proof in `ScaledContractionSoundness.lean` with `53,248` $k=2$ edges on `SYM9_1`), plus the universal all-$N$ contraction-preserving MMI-gluing family $\mathcal{G}^k(C_5)$.
- **$N = 10$ (Paper #304, `10.5281/zenodo.24811415`):** 4 genuine 11-party $S_3$-symmetric orbits (`NEW10_1..4`, `26,611,200` facets, `1,126,400` edges, including all-unit-coefficient `NEW10_2` with $m=12, n=13, \max|c|=1$), all Lean 4.36.0 rank-1,022/1,022 certified.

### Ready-to-Ingest Files (`hippelainen/`)

1. `hippelainen/inequalities_hec_all.txt`: formatted directly in your `NAME (N = K): LHS >= RHS` convention across all 43 orbits (`A..I` for $N \le 9$, `A..J` for $N = 10$).
2. `hippelainen/bitmask_specs/<orbit_id>.spec.txt`: explicit LHS/RHS bitmask tables, weights, and exact party boundary pairs $(x^{(p)}, y^{(p)})$.
3. `hippelainen/maps_bin/<orbit_id>_map.bin` and `hippelainen/maps_hex/<orbit_id>_map.hex`: verified raw little-endian `u32[2^m]` and human-readable hex contraction map tables for all 43 orbits.
4. `verify_hec_kit.sh`: one-command verifier checking every superbalance equation, party boundary, and weighted Hamming contraction edge across all 43 maps (`4,254,400` edges).

### Provenance & AI Tooling Disclosure

I am the sole human author of these results and certificates. AI coding assistants were used strictly as non-author engineering tools for solver orchestration, format export, and packaging; every inequality and contraction map is independently checked by deterministic verifiers and (for 39/43 full-rank facet orbits) standalone zero-Mathlib Lean 4.36.0 proofs (`0 sorry`, `0 native_decide`).

Best regards,

M. Drake Stapleton  
ORCID: `0009-0002-6890-7111`  
`drake@aienos.com`  
`https://github.com/drakestapleton/omega-principia`
