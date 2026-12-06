# Wolfram Language `math-check` Receipt — Paper #20 (`causal_lightcone_entropy`)

**Date:** `2026-11-29`
**MCP Endpoint:** `WolframLanguageEvaluator` (`https://agenttools.wolfram.com/mcp`)
**Scope:** Independent symbolic and exact arithmetic verification of all three pillars of Paper #20 (*Causal Lightcones, Coherent Reference-Arm Interference, and the Structural-Entropy Defect Collider*).

---

## 1. Pillar I — Minkowski Spacetime Lightcones ($\mathbb{Z}^{1,1} \subsetneq \mathbb{Z}^{1,2} \subsetneq \mathbb{Z}^{1,3}$) & Causal Diamonds

### `math-check 1.1` — Order Dimensions & Integer Lightcone Realizations
- **Query:** Computed Dushnik–Miller order dimensions of $P_5^*$ (`{0,1,0,7,5}`), $G_5^*$ (`{0,1,0,5,4}`), Crown $S_3$ (`{0,0,0,6,5,3}`), explicit $\mathbb{Z}^{1,1}$ coordinates for $P_5^*$ (`{(1,1),(4,2),(2,-2),(8,0),(5,-1)}`) and $G_5^*$ (`{(2,2),(5,3),(2,-2),(6,0),(5,-3)}`), explicit $\mathbb{Z}^{1,2}$ coordinates for $S_3$ (`{(0,2,0),(0,-1,2),(0,-1,-2),(3,-2,0),(3,1,-2),(3,1,2)}`), and explicit $\mathbb{Z}^{1,3}$ regular-tetrahedron coordinates for $S_4$ (`{(0,1,1,1),(0,1,-1,-1),(0,-1,1,-1),(0,-1,-1,1),(3,-1,-1,-1),(3,-1,1,1),(3,1,-1,1),(3,1,1,-1)}`).
- **Verbatim Output:**
  - `dimP5star -> 2`, `dimG5star -> 2`, `dimCrownS3 -> 3`
  - `P5star_Z11_preds -> {0, 1, 0, 7, 5}` (`e = 8`)
  - `G5star_Z11_preds -> {0, 1, 0, 5, 4}` (`e = 16`)
  - `adjS3_in_2p1D_dt3 -> {{0,0,0,0,1,1},{0,0,0,1,0,1},{0,0,0,1,1,0},{0,0,0,0,0,0},{0,0,0,0,0,0},{0,0,0,0,0,0}}`, `S3_extCount -> 48`
  - `adjS4_in_3p1D_tetrahedron -> {{0,0,0,0,0,1,1,1},{0,0,0,0,1,0,1,1},{0,0,0,0,1,1,0,1},{0,0,0,0,1,1,1,0},...}`, `S4_extCount -> 720`

### `math-check 1.2` — Lattice Causal Diamonds $\Diamond_{d,1}(T)$ & Myrheim–Meyer Continuum Ordering Fraction
- **Query:** Enumerated $\Diamond_{d,1}(T) = \{p \in \mathbb{Z}^{1,d} : 0 \le t \le T,\ \|x\|^2 \le t^2,\ \|x\|^2 \le (T-t)^2\}$ for $T=2$ ($d=1\dots 4$) and $T=3$ ($d=1\dots 3$), plus $f_{\mathrm{MM}}(D) = \Gamma(D+1)\Gamma(D/2)/(4\Gamma(3D/2))$ for $D=2\dots 6$.
- **Verbatim Output:**
  - `Diamonds_T2_d1_to_4`:
    - $d=1$ ($(1+1)\text{D}$): `n=5, e=6, maxMinSplit=3, delta=1/2, ordFrac=7/10`
    - $d=2$ ($(2+1)\text{D}$): `n=7, e=120, maxMinSplit=60, delta=1/2, ordFrac=11/21`
    - $d=3$ ($(3+1)\text{D}$): `n=9, e=5040, maxMinSplit=2520, delta=1/2, ordFrac=5/12`
    - $d=4$ ($(4+1)\text{D}$): `n=11, e=362880, maxMinSplit=181440, delta=1/2, ordFrac=19/55`
  - `Diamonds_T3_d1_to_3`:
    - $\Diamond_{1,1}(3)$: `n=8, e=44, maxMin=22, delta=1/2, ordFrac=5/7`
    - $\Diamond_{2,1}(3)$: `n=12, e=35136, maxMin=17568, delta=1/2, ordFrac=17/33`
    - $\Diamond_{3,1}(3)$: `n=16, e=152375040, maxMin=76187520, delta=1/2, ordFrac=2/5` (`152375040 / 44 = 3463069.09x`)
  - `Diamond_1p1_T4`: `n=13, e=11602, maxMin=5801, delta=1/2, ordFrac=25/39`
  - `MyrheimMeyerOrderingFraction`: `{{2, 1/4}, {3, 4/35}, {4, 1/20}, {5, 64/3003}, {6, 1/112}}`

---

## 2. Pillar II — Coherent Reference-Arm Quantum Interference on $P_5^*$ ($Q_E(P_5^*) = 3 < C(P_5^*) = 4$)

### `math-check 2.1` — Promise Polynomial Ranks, Hamming-1 Spectral Adversary, & Reference-Free Blindspot
- **Query:** Evaluated multilinear monomial ranks on `Dset` of $P_5^*$ (`{{1,1,1,1},{1,1,1,0},{1,0,1,1},{1,0,1,0},{1,0,0,0},{0,0,1,1},{0,0,1,0},{0,0,0,0}}`), Hamming-1 graph $\Gamma_{H_1}$, Barnum–Saks–Szegedy SDPs for $T=2$ and $T=3$ (both 4-wire reference-free and 5-wire with reference arm $|0\rangle$), and Reichardt General Adversary $\mathrm{ADV}^{\pm}$.
- **Verbatim Output:**
  - `numExts -> 8`, `HammingMin -> 1`, `rankDeg0_1_2_3 -> {1, 5, 8, 8}`
  - `starSensitivityNeighbors -> {2, 3, 5, 7}` (row 4 `x* = {1,0,1,0}`, $\pi^* = (0,2,1,4,3)$ has sensitivity `4`)
  - `Hamming1_MaxNormDelta -> 1`, `Hamming1_CharPoly -> -12*x^2 + 22*x^4 - 10*x^6 + x^8`
  - `Hamming1_SpectralRadius_Exact -> Root[6 - 8*#1^2 + #1^4 &, 4, 0]` (`= Sqrt[4 + Sqrt[10]] = 2.676243198995 > 2`)
  - `ADVpm_uniform -> 2.8155174485665118 > 2`
  - `T2_status -> "INFEASIBLE"`, `T3_status -> "FEASIBLE"`
  - `FourWire_NoRefArm_T3 -> "INFEASIBLE"`, `Check_Row1_vs_Row8_Complementary -> {1, 1, 1, 1}`
  - `FiveWire_WithRefArm_UniformFifth_T3 -> "FEASIBLE"`, `strictInterior_tOpt -> 0.03569733288833439`

### `math-check 2.2` — Exact Integer Scale-160 Barnum–Saks–Szegedy Certificate (`A_0..A_4`, `N_0..N_4`)
- **Query:** Constructed exact integer symmetric matrices `aInt2` ($5 \times 5$) and `nInt` ($8 \times 8$) at scale `160` (`c = {32, 32, 32, 32, 32}`) and verified all leading principal minors via `Det`.
- **Verbatim Output:**
  - `ok1_G1 -> True` ($\sum_{j=0}^4 A_j = 32 I_5$)
  - `ok2_G2 -> True` ($\sum_{k=0}^4 N_k = G^{(2)} = \sum_{j=0}^4 (S_5 A_j S_5^T) \circ (s_j s_j^T)$)
  - `ok3_G3_160_I8 -> True` ($\sum_{k=0}^4 N_k \circ (s_k s_k^T) = 160 I_8$)
  - `allMinorsA_Positive -> True` (`25/25`), `allMinorsN_Positive -> True` (`40/40`), `maxMinorN -> 64832672617`

---

## 3. Pillar III — Exhaustive Structural-Entropy Defect & Strict Unavoidable Entropy Trap $H_7^*$

### `math-check 3.1` — Exhaustive $n=4, 5, 6$ Census
- **Query:** Exhaustively solved exact minimax depth $C(P)$, Fredman defects $C(P) > \lceil\log_2 e(P)\rceil$, tie-break entropy traps $g_{\text{pes}}(P) > C(P)$, and strict unavoidable entropy traps $g_{\text{opt}}(P) > C(P)$ across all upper-triangular posets on $n=4, 5, 6$.
- **Verbatim Output:**
  - `n=4`: `total -> 40, fredmanDefects -> 0, defectGe2 -> 0, tieEntropyTraps -> 0, strictUnavoidableTraps -> 0`
  - `n=5`: `total -> 357, fredmanDefects -> 8, defectGe2 -> 0, tieEntropyTraps -> 16, strictUnavoidableTraps -> 0`
  - `n=6`: `total -> 4824` (`318` unlabeled), `fredmanDefects -> 799` (`36` unlabeled), `defectGe2 -> 0`, `tieEntropyTraps -> 222` (`14` unlabeled), `strictUnavoidableTraps -> 0`

### `math-check 3.2` — First Strict Unavoidable Shannon Entropy Trap $H_7^*$ (`0x79eda`) & $H_8^*$ (`0x3e7eecf`)
- **Query:** Unpacked `0x79eda` ($n=7$) and `0x3e7eecf` ($n=8$) discovered by the 20-core Grace collider and solved every incomparable probe's exact split, Shannon entropy, and optimal child depths in Wolfram.
- **Verbatim Output (`H_7*`):**
  - `H7star_preds -> {0, 0, 1, 3, 11, 7, 15}`, `e -> 40`, `ceilLog2_e -> 6`, `optimalMinimax_C -> 6`
  - Unique maximum-entropy probe `{4, 5}`: `split -> {19, 21}`, `shannonBits -> 0.998196`, `childDepths -> {5, 6}`, **`totalDepth -> 7`** (suboptimal!)
  - Strictly lower-entropy optimal probes:
    - `{4, 6}`: `split -> {22, 18}`, `shannonBits -> 0.992774`, `childDepths -> {5, 5}`, **`totalDepth -> 6`**
    - `{0, 1}` & `{2, 3}`: `split -> {24, 16}`, `shannonBits -> 0.970951`, `childDepths -> {5, 4}`, **`totalDepth -> 6`**
    - `{1, 2}`: `split -> {32, 8}`, `shannonBits -> 0.721928`, `childDepths -> {5, 3}`, **`totalDepth -> 6`**
  - Other suboptimal probes: `{5, 6}` (`23+17`, `7`), `{3, 5}` (`34+6`, `7`), `{2, 4}` (`36+4`, `7`)
- **Verbatim Output (`H_8*`):**
  - `H8star_preds -> {0, 1, 3, 1, 11, 27, 15, 31}`, `H8star_e -> 40`, `H8star_ceilLog2 -> 6`
