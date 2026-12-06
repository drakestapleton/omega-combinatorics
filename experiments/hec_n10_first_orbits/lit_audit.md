# N=10 (11-Party, 1,023D) Holographic Entropy Cone Literature Audit & Realized Ray Bank

**Date:** December 4, 2026  
**Scope:** Canonical 1,023-subset algebra (`sub10_mask_u16.bin`, `T1023_i8.bin`), exhaustive audit of published $N=10$ (11-party pure-state) Holographic Entropy Cone ($\mathrm{HEC}_{10}$) inequalities and $N=7,8,9$ lift references (`known_hec10_ineqs.json`), and an $S_{11}$-closed realized 11-party holographic graph ray bank (`rays1023_u8.bin`, `rays968_i16.bin`, `ray_meta.json`, `seed_facets968_i16.bin`) for pure-`OM-2` ridge hunting and Lean 4 facet certification.

---

## 1. Canonical 1,023D / 968D Subset Ordering & Möbius Involution

- **Subset ordering (`sub10_mask_u16.bin`, 2,046 bytes):** 1,023 nonempty 10-bit masks $m \in \{1, \dots, 1023\}$ ordered lexicographically by `(popcount(m), party_tuple)` via `itertools.combinations(range(10), k)` for $k = 1 \dots 10$. Party $10$ is the purifier $O$ (bit absent).
  - Indices `0..9`: $\binom{10}{1} = 10$ singletons.
  - Indices `10..54`: $\binom{10}{2} = 45$ pairs.
  - Indices `55..1022`: $1023 - 55 = 968$ higher-cardinality subsets ($|M| \ge 3$).
- **Lean 4 packed constant (`data/lean_constants.txt`):** `subset10Mask_pack` (10-bit stride: `(subset10Mask_pack >>> (10 * s.val)) % 1024`), verified bit-exact with `proofs/HecN10FirstOrbits/HEC10WitnessGraphs.lean`.
- **Exact Möbius involution (`T1023_i8.bin`, 1,046,529 bytes):** $T_{i,j} = (-1)^{|M_j|-1}$ if $M_j \subseteq M_i$, else $0$.
  - Verified $T_{1023}^2 = I_{1023}$ in exact integer arithmetic.
  - Verified rows `55..1022` of $T_{1023}$ are strictly orthogonal to all $\binom{11}{2} = 55$ 11-party Bell-pair rays (`T1023[55:] @ BELL55^T == 0`).
  - For any superbalanced 1,023-vector $f_{1023}$, its lossless 968D $I$-basis projection $f_{968} = (T_{1023}^T f_{1023})[55:1023]$ satisfies $f_{1023} = T_{1023}[55:]^T f_{968}$ and $f_{1023} \cdot r_{1023} = f_{968} \cdot r_{968}$ identically.

---

## 2. Known $N=10$ (11-Party) HEC Inequalities (as of Dec 4, 2026)

### 2.1 Zero Published Genuine $N=10$ Facet Orbits

Every previously published infinite topological family of HEC facets requires $N+1$ to be **even** ($N$ odd):
- **Cyclic family $C_N$** (Bao et al., arXiv:1505.07839): requires odd $N$ ($N=5, 7, 9, 11, \dots$).
- **Toric family $I_{m,n}$** (Czech–Shuai–Wang–Zhang, arXiv:2309.15145; Czech–Liu–Yu, arXiv:2401.13029): requires $m, n$ odd, hence $N+1 = m+n$ even ($N$ odd).
- **Projective-plane family $\mathbb{RP}^2$** (arXiv:2309.15145; arXiv:2401.13029): requires $N+1 = 2m$ even ($N$ odd).
- **Hippeläinen contraction-map catalog** (`https://raw.githubusercontent.com/ahippelainen/unscaled-contraction-public/main/certificates/inequalities.txt`, fetched 2026-12-04): contains 36 inequalities total; **0 entries for $N=10$** (jumps from $N=9$ `G9, H9` directly to $N=11$ `D1, H11`).

Consequently, **zero genuine 11-party ($N=10$, 1,023D) HEC facet orbits** exist in the published literature prior to this work.

### 2.2 Lifted $N=9$, $N=8$, and $N=7$ References (32 Entries)

Embedded into 1,023D with party 9 (bit 9) inactive in `experiments/hec_n10_first_orbits/data/known_hec10_ineqs.json`:
- **Lifted genuine $N=9$ published facets (4):** `LIFT_C_9`, `LIFT_I_3_7`, `LIFT_I_5_5`, `LIFT_RP2_5` — all 4 superbalanced and all 4 attain **exact saturation rank 967/967** on our 37,290-ray bank.
- **Lifted genuine $N=9$ First Orbits (4):** `LIFT_NEW9_1` .. `LIFT_NEW9_4` — all 4 superbalanced and all 4 attain **exact saturation rank 967/967** on our 37,290-ray bank.
- **Lifted Hippeläinen $N=9$ non-facet star inequalities (2):** `LIFT_G9`, `LIFT_H9` (non-superbalanced, excluded from 968D seeds).
- **Lifted Hippeläinen $N=8$ (5):** `LIFT_Q8A` (non-superbalanced), `LIFT_R8`, `LIFT_Q8`, `LIFT_Q8'`, `LIFT_Q8''` (4 superbalanced).
- **Lifted Paper #86 $N=8$ (5):** `LIFT_NEW8_1` .. `LIFT_NEW8_5` (all superbalanced).
- **Lifted Deep Frontier $N=8$ (11):** `LIFT_NEW8Deep_1` .. `LIFT_NEW8Deep_11` (all superbalanced).
- **Lifted Bao et al. $N=7$ (1):** `LIFT_C_7` (superbalanced).

Total entries in `experiments/hec_n10_first_orbits/data/known_hec10_ineqs.json`: **32** (0 genuine $N=10$, 32 lifts; 29 superbalanced, 3 non-superbalanced).

---

## 3. Realized 11-Party Holographic Graph Ray Bank (`rays1023_u8.bin` / `rays968_i16.bin`)

Built from 25 $S_{11}$-closed base graph families with closed-form Lean 4 min-cut proofs (17 one-bulk stars $K=12$ + 8 two-bulk double-stars $K=13$), plus the 55 `bell11` rays ($K=11$) for 1,023D rank & superbalance verification:

| Kind | Base Family | $K$ | Orbit / Ray Count |
|---|---|---:|---:|
| 0-bulk Bell (1,023D rank check only) | `bell11` | 11 | 55 |
| 1-bulk star (`star11_certified`) | `star4_1111` | 12 | 330 |
| 1-bulk star (`star11_certified`) | `star5_11112` | 12 | 2,310 |
| 1-bulk star (`star11_certified`) | `star6_111111` | 12 | 462 |
| 1-bulk star (`star11_certified`) | `star6_111113` | 12 | 2,772 |
| 1-bulk star (`star11_certified`) | `star7_1111112` | 12 | 2,310 |
| 1-bulk star (`star11_certified`) | `star8_11111111` | 12 | 165 |
| 1-bulk star (`star11_certified`) | `star8_11111113` | 12 | 1,320 |
| 1-bulk star (`star11_certified`) | `star8_11111122` | 12 | 4,620 |
| 1-bulk star (`star11_certified`) | `star9_111111112` | 12 | 495 |
| 1-bulk star (`star11_certified`) | `star10_1111111111` | 12 | 11 |
| 1-bulk star (`star11_certified`) | `star10_1111111113` | 12 | 110 |
| 1-bulk star (`star11_certified`) | `star10_1111111122` | 12 | 495 |
| 1-bulk star (`star11_certified`) | `star10_1111111115` | 12 | 110 |
| 1-bulk star (`star11_certified`) | `star11_11111111112` | 12 | 11 |
| 1-bulk star (`star11_certified`) | `star11_11111111123` | 12 | 110 |
| 1-bulk star (`star11_certified`) | `star11_11111111222` | 12 | 165 |
| 1-bulk star (`star11_certified`) | `star11_11111111114` | 12 | 11 |
| 2-bulk double-star (`doubleStar11_certified`) | `dstar_3_3_w1` | 13 | 4,620 |
| 2-bulk double-star (`doubleStar11_certified`) | `dstar_4_4_w1` | 13 | 5,775 |
| 2-bulk double-star (`doubleStar11_certified`) | `dstar_4_5_w1` | 13 | 6,930 |
| 2-bulk double-star (`doubleStar11_certified`) | `dstar_5_5_w1` | 13 | 1,386 |
| 2-bulk double-star (`doubleStar11_certified`) | `dstar_5_6_w1` | 13 | 462 |
| 2-bulk double-star (`doubleStar11_certified`) | `dstar_5_5_w2` | 13 | 1,386 |
| 2-bulk double-star (`doubleStar11_certified`) | `dstar_5_6_w2` | 13 | 462 |
| 2-bulk double-star (`doubleStar11_certified`) | `dstar_5_6_w3` | 13 | 462 |
| **Total realized non-Bell rays** | **25 base families (17 stars + 8 double-stars)** | **12–13** | **37,290** |

### Verification Receipts
- **Exact 968D rank (`rays968_i16.bin`):** **968/968** verified mod $10^9+7$ and mod $998244353$ ($\implies$ provably full rank 968 over $\mathbb{Q}$).
- **Exact 1,023D rank (`BELL55` + `rays1023_u8.bin`):** **1,023/1,023** verified mod $10^9+7$.
- **Value ranges:** `rays1023_u8.bin` $\in [0, 7]$, `rays968_i16.bin` $\in [-140, 140]$ (zero overflow).
- **Inequality checks:** Every single one of the 37,290 rays satisfies all SA, SSA, MMI instances and all 32 inequalities in `known_hec10_ineqs.json` (`dot >= 0`). All 8 lifted $N=9$ facets achieve full **967/967** saturation rank.
- **Seed facets (`seed_facets968_i16.bin`):** 347 distinct superbalanced 968D seeds (`max |c| = 14`, 671,792 bytes), all verified `dot >= 0` across all 37,290 rays.
- **Metadata (`ray_meta.json`):** Records base family ID (`f`) and exact $S_{11}$ permutation `pi` (`bdry' i = bdry (pi i)`) for every ray.
