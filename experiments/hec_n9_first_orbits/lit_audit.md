# N=9 (10-Party, 511D) Holographic Entropy Cone Literature Audit & Realized Ray Bank

**Date:** December 3, 2026  
**Scope:** Canonical 511-subset algebra (`sub9_mask_u16.bin`, `T511_i8.bin`), exhaustive audit of published $N=9$ (10-party pure-state) Holographic Entropy Cone ($\mathrm{HEC}_9$) inequalities and $N=7,8$ lift references (`known_hec9_ineqs.json`), and an $S_{10}$-closed realized 10-party holographic graph ray bank (`rays511_u8.bin`, `rays466_i16.bin`, `ray_meta.json`, `seed_facets466_i16.bin`) for pure-`OM-2` ridge hunting and Lean 4 facet certification.

---

## 1. Canonical 511D / 466D Subset Ordering & Möbius Involution

- **Subset ordering (`sub9_mask_u16.bin`, 1,022 bytes):** 511 nonempty 9-bit masks $m \in \{1, \dots, 511\}$ ordered lexicographically by `(popcount(m), party_tuple)` via `itertools.combinations(range(9), k)` for $k = 1 \dots 9$. Party $9$ is the purifier $O$ (bit absent). Verified bit-for-bit consistent with the $N=8$ ordering `subset8Mask_pack` in `proofs/HecN8FiveFacets/HEC8WitnessGraphs.lean`.
  - Indices `0..8`: $\binom{9}{1} = 9$ singletons.
  - Indices `9..44`: $\binom{9}{2} = 36$ pairs.
  - Indices `45..510`: $511 - 45 = 466$ higher-cardinality subsets ($|M| \ge 3$).
- **Lean 4 packed constant (`data/lean_constants.txt`):** `subset9Mask_pack` (9-bit stride: `(subset9Mask_pack >>> (9 * s.val)) % 512`) and `subset9Mask_pack10` (10-bit stride).
- **Exact Möbius involution (`T511_i8.bin`, 261,121 bytes):** $T_{i,j} = (-1)^{|M_j|-1}$ if $M_j \subseteq M_i$, else $0$.
  - Verified $T_{511}^2 = I_{511}$ in exact integer arithmetic.
  - Verified rows `45..510` of $T_{511}$ are strictly orthogonal to all $\binom{10}{2} = 45$ 10-party Bell-pair rays (`T511[45:] @ BELL45^T == 0`).
  - For any superbalanced 511-vector $f_{511}$, its lossless 466D $I$-basis projection $f_{466} = (T_{511}^T f_{511})[45:511]$ satisfies $f_{511} = T_{511}[45:]^T f_{466}$ and $f_{511} \cdot r_{511} = f_{466} \cdot r_{466}$ identically.

---

## 2. Known $N=9$ (10-Party) HEC Inequalities (as of Dec 3, 2026)

### 2.1 Genuine $N=9$ Published Facet Orbits (4 Orbits)

All four known genuine $N=9$ facet orbits come from the cyclic family (Bao et al. 2015) and the two infinite topological EWN families — Toric $I_{m,n}$ ($m, n$ odd, $m+n=10$) and Projective-Plane $\mathbb{RP}^2$ ($m=n=5$) — proven valid in Czech–Shuai–Wang–Zhang (arXiv:2309.15145, PRD 2024) and proven to be facets in Czech–Liu–Yu (arXiv:2401.13029, SciPost Phys. 2024).

| Name | Family | Reference | Symmetry ($|\mathrm{Stab}_{S_{10}}|$) | Superbalanced | LHS / RHS terms | LHS wt | $\max|c_{511}|$ | $\max|c_{466}|$ | Tight rays (of 16,563) | 466D Sat. Rank |
|---|---|---|---|---|---:|---:|---:|---:|---:|---:|
| `C_9` | Cyclic / Toric $(9,1)$ | Bao et al. arXiv:1505.07839; arXiv:2401.13029 | $D_9$ (18) | Yes | 9 / 10 | 9 | 1 | 1 | 8,070 | **465/465** |
| `I_3_7` | Toric $(7,3)$ | Czech–Shuai–Wang–Zhang arXiv:2309.15145; arXiv:2401.13029 | $D_7 \times D_3$ (84) | Yes | 21 / 22 | 21 | 1 | 1 | 4,259 | **465/465** |
| `I_5_5` | Toric $(5,5)$ | Czech–Shuai–Wang–Zhang arXiv:2309.15145; arXiv:2401.13029 | $(D_5 \times D_5)\rtimes \mathbb{Z}_2$ (200) | Yes | 25 / 26 | 25 | 1 | 1 | 3,825 | **465/465** |
| `RP2_5` | Projective plane $\mathbb{RP}^2$ ($m=n=5$) | Czech–Shuai–Wang–Zhang arXiv:2309.15145; arXiv:2401.13029 | $D_{10}$ (20) | Yes | 21 / 25 | 24 | 4 | 1 | 4,795 | **465/465** |

Every one of the four published genuine $N=9$ facets attains **full facet saturation rank 465/465** (510/510 with the 45 Bell rays) on our 16,563-ray realized bank!

### 2.2 Non-Facet, Non-Superbalanced $N=9$ Valid Inequalities (Hippeläinen Repository)

Fetched directly from `https://raw.githubusercontent.com/ahippelainen/unscaled-contraction-public/main/certificates/inequalities.txt`:

| Name | Source | Superbalanced | Facet? | LHS / RHS terms | LHS wt | $\max|c_{511}|$ | Tight rays (of 16,563) | Notes |
|---|---|---|---|---:|---:|---:|---:|---|
| `G9` | Hippeläinen (`stars.py`, Appendix C.2) | No | No | 10 / 9 | 45 | 6 | 3 | Valid star inequality (nonnegative combination of SA + positivity) constructed for contraction-map scaling $k_{\min}$ |
| `H9` | Hippeläinen (`stars.py`, Appendix C.2) | No | No | 10 / 8 | 40 | 7 | 42 | Valid star inequality (weighing construction, Theorem 6.14); NOT superbalanced, NOT a facet |

Both `G9` and `H9` are included in `known_hec9_ineqs.json` as exclusion/reference records (`is_superbalanced: false`, `is_facet: false`) and excluded from the superbalanced 466D ridge-walk seeds.

### 2.3 Lifted $N=8$ and $N=7$ References (22 Entries)

Embedded into 511D with party 8 (bit 8) inactive, included in `known_hec9_ineqs.json` (and the 21 superbalanced lifts in `seed_facets466_i16.bin` alongside $S_{10}$-permuted copies):
- **Paper #86 ($N=8$):** `LIFT_NEW8_1` .. `LIFT_NEW8_5` (all superbalanced, 2,334–3,580 tight rays).
- **Paper Deep Frontier ($N=8$):** `LIFT_NEW8Deep_1` .. `LIFT_NEW8Deep_11` (all superbalanced, 2,075–3,611 tight rays).
- **Hippeläinen ($N=8$):** `LIFT_Q8A` (non-superbalanced, excluded from 466D seeds), `LIFT_R8`, `LIFT_Q8`, `LIFT_Q8'`, `LIFT_Q8''` (all 4 superbalanced).
- **Bao et al. ($N=7$):** `LIFT_C_7` (superbalanced, 4,420 tight rays).

Total entries in `experiments/hec_n9_first_orbits/data/known_hec9_ineqs.json`: **28** (4 genuine $N=9$ facets, 2 genuine $N=9$ non-facet star inequalities, 22 lifts).

---

## 3. Realized 10-Party Holographic Graph Ray Bank (`rays511_u8.bin` / `rays466_i16.bin`)

Built from 20 $S_{10}$-closed base graph families with closed-form Lean 4 min-cut proofs (13 one-bulk stars $K=11$ + 7 two-bulk double-stars $K=12$), plus the 45 `bell10` rays ($K=10$) for 511D rank & superbalance verification:

| Kind | Base Family | $K$ | Orbit / Ray Count |
|---|---|---:|---:|
| 0-bulk Bell (511D rank check only) | `bell10` | 10 | 45 |
| 1-bulk star (`star10_certified`) | `star4_1111` | 11 | 210 |
| 1-bulk star (`star10_certified`) | `star5_11112` | 11 | 1,260 |
| 1-bulk star (`star10_certified`) | `star6_111111` | 11 | 210 |
| 1-bulk star (`star10_certified`) | `star6_111113` | 11 | 1,260 |
| 1-bulk star (`star10_certified`) | `star7_1111112` | 11 | 840 |
| 1-bulk star (`star10_certified`) | `star8_11111111` | 11 | 45 |
| 1-bulk star (`star10_certified`) | `star8_11111113` | 11 | 360 |
| 1-bulk star (`star10_certified`) | `star8_11111122` | 11 | 1,260 |
| 1-bulk star (`star10_certified`) | `star9_111111112` | 11 | 90 |
| 1-bulk star (`star10_certified`) | `star10_1111111111` | 11 | 1 |
| 1-bulk star (`star10_certified`) | `star10_1111111113` | 11 | 10 |
| 1-bulk star (`star10_certified`) | `star10_1111111122` | 11 | 45 |
| 1-bulk star (`star10_certified`) | `star10_1111111115` | 11 | 10 |
| 2-bulk double-star (`doubleStar10_certified`) | `dstar_3_3_w1` | 12 | 2,100 |
| 2-bulk double-star (`doubleStar10_certified`) | `dstar_3_4_w1` | 12 | 4,200 |
| 2-bulk double-star (`doubleStar10_certified`) | `dstar_4_4_w1` | 12 | 1,575 |
| 2-bulk double-star (`doubleStar10_certified`) | `dstar_4_5_w1` | 12 | 1,260 |
| 2-bulk double-star (`doubleStar10_certified`) | `dstar_5_5_w1` | 12 | 126 |
| 2-bulk double-star (`doubleStar10_certified`) | `dstar_4_4_w2` | 12 | 1,575 |
| 2-bulk double-star (`doubleStar10_certified`) | `dstar_5_5_w2` | 12 | 126 |
| **Total realized non-Bell rays** | **20 base families (13 stars + 7 double-stars)** | **11–12** | **16,563** |

### Verification Receipts
- **Exact 466D rank (`rays466_i16.bin`):** **466/466** verified mod $10^9+7$ and mod $998244353$ ($\implies$ provably full rank 466 over $\mathbb{Q}$).
- **Exact 511D rank (`BELL45` + `rays511_u8.bin`):** **511/511** verified mod $10^9+7$.
- **Value ranges:** `rays511_u8.bin` $\in [0, 7]$, `rays466_i16.bin` $\in [-70, 70]$ (zero overflow).
- **Inequality checks:** Every single one of the 16,563 rays satisfies all SA, SSA, MMI instances and all 28 inequalities in `known_hec9_ineqs.json` (`dot >= 0`).
- **Seed facets (`seed_facets466_i16.bin`):** 247 distinct superbalanced 466D seeds (`max |c| = 14`, 230,204 bytes), all verified `dot >= 0` across all 16,563 rays.
- **Metadata (`ray_meta.json`):** Records base family ID (`f`) and exact $S_{10}$ permutation `pi` (`bdry' i = bdry (pi i)`, matching `realized8_permute` convention) for every ray.
