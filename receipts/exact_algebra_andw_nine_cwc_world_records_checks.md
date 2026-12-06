# Exact Integer Algebraic & Full-Codeword Shadow Verification Receipt — `andw_nine_cwc_world_records`

**Author:** M. Drake Stapleton (`ORCID: 0009-0002-6890-7111`)  
**Date:** `2026-12-01`  
**Scope & Engine Honesty:** This receipt records independent exact integer arithmetic, distance-2 graph verification, full explicit `5,808,102`-codeword `(w-1)`-shadow collision checking (`69,432,623` unique shadows), pure seeded `OM-2` live replay, and standalone Lean `4.36.0` kernel audit. **Wolfram Engine was not invoked** (local `wolframscript` is unactivated; all checks below are exact arbitrary-precision integers in Python 3, pure seeded `OM-2`, and Lean 4.36.0 kernel `rfl`).

---

## 1. Exact Component Partition Verification (`31/31` Partitions, `0` Collisions)

All `28` non-trivial component partitions (`7` newly discovered pure-`OM-2` `om_phi_sa` partitions + `2` explicit cyclic large sets `LS13`/`LS15m1` + `19` public 2010 Brouwer–Etzion archive partitions) plus `3` weight-2 edge-coloring partitions (`K_even_12`, `K_odd_13`, `K_even_14`) were independently verified for exact colex length $\binom{n}{k}$, zero Hamming-distance-2 monochromatic edges (`bad = 0`), and zero $(k-1)$-shadow collisions:

| Component | Graph $J(n,k)$ | Origin | Active $K$ | Packed / $\binom{n}{k}$ | Exact Class Sizes (Non-Increasing) | Dist-2 Bad |
|---|---|---|---:|---:|---|---:|
| `OUR_K7` | $J(13,6)$ | Pure-`OM-2` `om_phi_sa` | `9` | `1,367 / 1,716` | `[166, 166, 166, 159, 150, 149, 142, 137, 132]` | `0` |
| `OUR_K4` | $J(14,6)$ | Pure-`OM-2` `om_phi_sa` | `12` | `2,771 / 3,003` | `[278, 276, 272, 257, 249, 229, 227, 222, 213, 209, 186, 153]` | `0` |
| `OUR_K5` | $J(14,6)$ | Pure-`OM-2` `om_phi_sa` | `9` | `2,234 / 3,003` | `[278, 276, 272, 258, 249, 231, 229, 224, 217]` | `0` |
| `OUR_S4` | $J(14,6)$ | Pure-`OM-2` `om_phi_sa` | `13` | `2,922 / 3,003` | `[278, 276, 272, 257, 249, 229, 225, 221, 210, 207, 189, 184, 125]` | `0` |
| `OUR_S3` | $J(14,6)$ | Pure-`OM-2` `om_phi_sa` | `13` | `2,930 / 3,003` | `[278, 276, 272, 259, 248, 229, 225, 220, 210, 207, 187, 181, 138]` | `0` |
| `OUR_M1` | $J(14,5)$ | Pure-`OM-2` `om_phi_sa` | `13` | `1,937 / 2,002` | `[169, 169, 169, 169, 157, 156, 150, 149, 145, 144, 133, 123, 104]` | `0` |
| `OUR_K1` | $J(14,6)$ | Pure-`OM-2` `om_phi_sa` | `13` | `2,931 / 3,003` | `[278, 276, 272, 259, 248, 229, 226, 219, 210, 208, 186, 180, 140]` | `0` |
| `LS13` | $J(13,3)$ | Explicit cyclic $\mathrm{STS}(13)$ | `11` | `286 / 286` | `[26 × 11]` | `0` |
| `LS15m1` | $J(14,3)$ | Shortened $\mathrm{LS}(15)$ | `13` | `364 / 364` | `[28 × 13]` | `0` |
| `B12..B14` (`19` files) | $J(12..14, 4..7)$ | Brouwer–Etzion 2010 archive | `9..15` | `100%` packed | Exact match to `components/manifest.json` | `0` |
| `K_even_12/K_odd_13/K_even_14` | $J(12..14, 2)$ | 1-factorization of $K_n$ | `11/13/13` | `66 / 78 / 91` | `[6×11]`, `[6×13]`, `[7×13]` | `0` |

- Pure seeded `OM-2` verifier (`src/omsci_andw_nine_cwc_world_records.om`, `70,557 B` source / `75,124 B` Linux AArch64 ELF / `116,832 B` macOS ARM64 Mach-O / `268,492 B` Linux x86-64 ELF): `1,055,508` live Hamming-distance-2 edge checks across all `31` components (`0` collisions), plus `130,168` checks across `4` runtime negative controls = `1,185,676` total edge checks, `fnv64 = 0xdfbfcfd61a738b0b`, `status = PASS`.

---

## 2. Exact Product-Partition Sums & Full `5,808,102`-Codeword `(w-1)`-Shadow Audit

Running `python3 proofs/AndwNineCwcRecords/verify_independent.py --all-explicit` materialized every single one of the `5,808,102` binary codewords across all `9` codes, checked exact Hamming weight $w$ for every codeword, and verified `100%` uniqueness of all $M \cdot w$ weight-$(w-1)$ shadows (necessary and sufficient for injectivity and pairwise Hamming distance $\ge 4$ among constant-weight-$w$ binary words):

| # | Parameter | Checked `2026-12-01` Best (`Andw.html` + Closure) | Brouwer–Etzion 2010 | Certified Lower Bound $M$ | Gain vs Live | Gain vs 2010 | Split (`n1+n2, p`) | Materialized Unique $(w-1)$-Shadows ($M \cdot w$) |
|---:|---|---:|---:|---:|---:|---:|---|---:|
| 1 | `A(25, 4, 12)` | `231,554` (`Ra`) | `231,530` | **`231,654`** | **`+100`** | `+124` | `12+13, p=0` | `2,779,848` (`0` collisions) |
| 2 | `A(26, 4, 12)` | `402,141` (`Ra`) | `401,937` | **`402,372`** | **`+231`** | `+435` | `12+14, p=0` | `4,828,464` (`0` collisions) |
| 3 | `A(27, 4, 10)` | `334,868` (`Ra`) | `334,859` | **`334,992`** | **`+124`** | `+133` | `13+14, p=0` | `3,349,920` (`0` collisions) |
| 4 | `A(27, 4, 12)` | `686,227` (`Ra`) | `686,164` | **`686,332`** | **`+105`** | `+168` | `13+14, p=0` | `8,235,984` (`0` collisions) |
| 5 | `A(27, 4, 13)` | `791,536` (`Ra`) | `791,461` | **`791,677`** | **`+141`** | `+216` | `13+14, p=1` | `10,291,801` (`0` collisions) |
| 6 | `A(28, 4, 9)` | `263,008` (`p`) | `263,008` | **`263,089`** | **`+81`** | `+81` | `14+14, p=0` | `2,367,801` (`0` collisions) |
| 7 | `A(28, 4, 10)` | `508,998` (`Ra`) | `508,952` | **`509,014`** | **`+16`** | `+62` | `14+14, p=0` | `5,090,140` (`0` collisions) |
| 8 | `A(28, 4, 12)` | `1,167,955` (`Ra`) | `1,167,909` | **`1,167,971`** | **`+16`** | `+62` | `14+14, p=0` | `14,015,652` (`0` collisions) |
| 9 | `A(28, 4, 13)` | `1,420,920` (`p`) | `1,420,920` | **`1,421,001`** | **`+81`** | `+81` | `14+14, p=0` | `18,473,013` (`0` collisions) |
| **Sum** | **9 records** | — | — | **`5,808,102`** | **`+895`** | **`+1,362`** | — | **`69,432,623` (`0` collisions)** |

Checked `2026-12-01` novelty closure covered Brouwer `https://aeb.win.tue.nl/codes/Andw.html` (`333` $d=4$ cells), Casey Lee Race's `36` records (`https://zenodo.org/records/24544651`, DOI `10.5281/zenodo.24544651`), Quantavane (`https://quantavane.com/results/records.json`, `39` CWC records, `15` at $d=4$), and the recent `200`-entry feed `https://data.palomar-registry.org/recent.json` (`0` matching CWC parameter records; not an exhaustive registry), closed under complement symmetry $A(n,4,w)=A(n,4,n-w)$, shortening-on-1, shortening-on-0, and padding.

---

## 3. Broken-Model Negative Controls & 3-Node `OMSC01` Capsule Parity

- **Runtime negative controls (`4/4` PASS in both pure-`OM-2` and Python 3):** Injecting a single monochromatic distance-2 collision into `OUR_K7`, `OUR_K5`, `OUR_M1`, and `LS13` yields `detected_bad = 5, 6, 3, 3` (`total = 17`), failing shadow uniqueness and raising error counts in both verifiers.
- **Lean 4.36.0 broken-model negative controls (`4/4` PASS):** `neg_ctrl_1_dist2_collision_rejected`, `neg_ctrl_2_wrong_weight_rejected`, `neg_ctrl_3_overstated_count_rejected`, and `neg_ctrl_4_impossible_A442_ge_3` (`¬ HasConstantWeightCode 4 4 2 3`).
- **Lean 4.36.0 inventory (`proofs/AndwNineCwcRecords/`):** `33` `.lean` files (`976,971` exact bytes), `148` public `theorem` declarations (`46` in `ProductPartitionCore.lean`, `93` across `31` `Comp_*.lean`, `9` in `AndwWorldRecords.lean`), `0` `private` theorems, `0` `lemma`s, `0` `sorry`, `0` `native_decide`, `0` warnings, `#print axioms ⊆ [propext, Classical.choice, Quot.sound]`.
- **3-Node Bit-Exact `672`-Byte `OMSC01` Capsule (`paper/andw_nine_cwc_world_records.omp`):**
  - `SHA-256`: `24db2eb47ee16ae80b6cd4c0de066a383f847573b2cbce4d5adc9cd25e70220f`
  - `omh08_x0`: `0xef3dfe97a406b645`, `root_digest`: `0x10fb7030f7aced56`
  - Bit-identical across Apple Silicon macOS (`Darwin/arm64`), DGX Spark Grace (`Linux/aarch64`), and Raspberry Pi 5 `hub` (`Linux/aarch64`).
