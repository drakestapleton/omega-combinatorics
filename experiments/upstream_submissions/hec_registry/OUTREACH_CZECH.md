# Maintainer & Research Cover Note: Bartłomiej Czech

- **Recipient:** Prof. Bartłomiej Czech (Institute for Advanced Study, Tsinghua University)
- **From:** M. Drake Stapleton (`drake@aienos.com`, ORCID `0009-0002-6890-7111`)
- **Suggested Subject:** `43 New Non-Topological HEC Facet Orbits Across N=6..10 (incl. First N=10 Facets & Symmetric N=9) + All-N Contraction Family`
- **Status:** Staged in-repo for human review (not sent)

---

Dear Prof. Czech,

Your work on the toric ($I_{m,n}$) and projective-plane ($\mathbb{RP}^2$) infinite facet families (`arXiv:2309.15145`, `arXiv:2401.13029`), the $N=7$ non-cyclic facet (`arXiv:2209.10547`), and the RG / UV-divergence structure of higher-party holographic entropy inequalities (`arXiv:2601.02472`, `arXiv:2611.21726`) provided the theoretical foundation and exact reference baseline for my recent computational exploration of higher-party Holographic Entropy Cones.

I am writing to share a packaged, machine-verified catalog of **43 brand-new superbalanced, non-lift HEC orbits** across $N = 6, 7, 8, 9, 10$ (**49,492,800 inequalities**), strictly disjoint from the cyclic, toric, and $\mathbb{RP}^2$ families as well as all previously published $N \le 10$ tables:

- **$N = 6$ (`10.5281/zenodo.24732554`):** 7 new facet orbits (`30,240` facets; 5 asymmetric, 2 with $|\mathrm{Stab}|=2$).
- **$N = 7$ (`10.5281/zenodo.24734549`):** 9 new facet orbits (`292,320` facets), including `NEW7_1` ($m=7, n=8, L_1=15, \max|c|=1, |\mathrm{Stab}|=2$).
- **$N = 8$ (`10.5281/zenodo.24736789` & `10.5281/zenodo.24738422`):** 16 new contraction-proved orbits (`5,624,640` inequalities): 12 Lean 4.36.0 full-rank (`254/254`) facet orbits (`4,173,120` facets, including one $\mathbb{Z}_2$-symmetric $|\mathrm{Stab}|=2$ orbit) plus 4 additional contraction-proved partial-rank orbits (`1,451,520` inequalities, explicitly distinguished).
- **$N = 9$ Asymmetric & Symmetric (`10.5281/zenodo.24803637` & `10.5281/zenodo.24808654`):** 4 completely asymmetric ($|\mathrm{Stab}_{S_{10}}| = 1$) facet orbits (`NEW9_1..4`, `14,515,200` facets) plus 3 symmetric ($S_3$/$Z_3$) facet orbits (`SYM9_1..3`, `2,419,200` facets), all attaining full realized rank `510/510` over $\mathbb{Q}$ and strictly disjoint from $C_9$, $I_{3,7}$, $I_{5,5}$, and $\mathbb{RP}^2_5$, accompanied by a universal all-$N$ contraction-preserving MMI-gluing family $\mathcal{G}^k(C_5)$ ($N \ge 5$, valid/superbalanced/non-lift/SA+SSA+MMI-separating, honestly scoped as a glued sum rather than a facet for $k \ge 1$).
- **$N = 10$ (`10.5281/zenodo.24811415`):** 4 brand-new genuine 11-party ($N = 10$, 1,023D) $S_3$-symmetric ($|\mathrm{Stab}_{S_{11}}| = 6$) facet orbits (`NEW10_1..4`, `26,611,200` facets), each attaining full realized rank `1,022/1,022` over $\mathbb{Q}$, including the minimal all-unit-coefficient facet `NEW10_2` ($m=12, n=13, \max|c|=1$).

All 43 orbits and the $\mathcal{G}^k(C_5)$ specification are bundled in `experiments/upstream_submissions/hec_registry/` with human-readable `S_...` inequalities, canonical integer vectors, verified unscaled ($k_{\min}=1$) contraction maps (`4,254,400` edges), standalone Lean 4.36.0 proof paths (`0 sorry`, `0 native_decide`), and a one-command verifier (`verify_hec_kit.sh`). I hope these explicit even- and odd-$N$ higher-party facets are useful for testing structural conjectures about holographic RG depth and EWN topology beyond the symmetric toric and $\mathbb{RP}^2$ families.

### Provenance & AI Tooling Disclosure

I am the sole human author of these mathematical results and this catalog. AI coding and verification assistants were used strictly as non-author engineering tools for search automation, format conversion, and proof-certificate generation; every mathematical claim is independently verified by deterministic contraction-map checks and standalone Lean 4.36.0 kernel proofs.

Best regards,

M. Drake Stapleton  
ORCID: `0009-0002-6890-7111`  
`drake@aienos.com`  
`https://github.com/drakestapleton/omega-principia`
