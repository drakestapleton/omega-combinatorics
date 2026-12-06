# Wolfram Verification Receipt: Non-Euclidean `CAT(0)`, Bruhat–Tits Buildings, Negative-Type Collapse, and `R`-Tree Contraction on $\mathrm{Mat}_\mu(\mathbb{F}_2)$

- **Tool:** hosted Wolfram MCP (`https://agenttools.wolfram.com/mcp`, `WolframLanguageEvaluator`, Wolfram `2026.09.15`)
- **Date:** 2026-12-01
- **Scope:** Independent symbolic, exact rational, and exhaustive finite-group verification of all four pillars of Paper #75 (`vpvnp_cat0_contraction`), dissecting the exact boundary between `Flat` ($2^{c(\log_2 m)^{4/3}}$) and `Contracting` ($2^{c(\log_2 m)^2 / \log_2 \log_2 m}$) in Anthropic's `VP ≠ VNP Over Every Field` (`commit db8472ee`) and extending Paper #74 (`vpvnp_borda_hilbert_frontier`).

---

## 1. Pillar 1 — Universal Bruhat–Tits `CAT(0)` No-Go Barrier for Every $\mu \ge 1$

### 1.1 Exact Algebraic Cartan / Smith Normal Form in $\mathrm{SL}_{2\mu}(\mathbb{F}_2((t)))$
- **Query (`math-check`):** Over $\mathbb{F}_2((t))$ (and over any local field $L$ with uniformizer $t$, including $\mathbb{Q}_2$ and $\mathbb{F}_2((t))$), verify unimodular diagonalization of the unipotent block $B_2 = \begin{pmatrix} 1 & t^{-1} \\ 0 & 1 \end{pmatrix}$ by $U = \begin{pmatrix} 1 & 0 \\ -t & 1 \end{pmatrix}, V = \begin{pmatrix} 0 & -1 \\ 1 & t \end{pmatrix} \in \mathrm{SL}_2(\mathcal{O}_L)$:
  - `Simplify[U . B2 . V] -> {{t^(-1), 0}, {0, t}}`, `Det[U] -> 1`, `Det[V] -> 1` (`btGeneral_anyField`).
  - Modulo 2 (`F_2[[t]]`): `U2 = {{1, 0}, {t, 1}}, V2 = {{0, 1}, {1, t}}` gives `{{{t^(-1), 0}, {0, t}}, 1, 1}` (`bt2x2_F2`).
- **Exhaustive `Mat_2(F_2)` Smith Normal Form Verification (`256 / 256` pairs):**
  - For every $(A, B) \in \mathrm{Mat}_2(\mathbb{F}_2)^2$, $t \cdot g(A)^{-1} g(B) = \begin{pmatrix} t I_2 & A + B \\ 0 & t I_2 \end{pmatrix} \in \mathrm{Mat}_4(\mathbb{F}_2[t])$ has invariant factor degrees $(0^r, 1^{4 - 2r}, 2^r)$ where $r = \operatorname{rk}_{\mathbb{F}_2}(A - B)$, verified via exact minor GCD degrees over $\mathbb{F}_2[t]$: `snfCheckMat2_all256 -> True`.
- **Exact `Mat_3(F_2)` Rank-Orbit Smith Normal Form Verification (`r = 0, 1, 2, 3`):**
  - For every rank $r \in \{0, 1, 2, 3\}$, $\begin{pmatrix} t I_3 & D_r \\ 0 & t I_3 \end{pmatrix} \in \mathrm{Mat}_6(\mathbb{F}_2[t])$ has invariant factor degrees $(0^r, 1^{6 - 2r}, 2^r)$, verified across all $k = 1..6$ minor GCDs: `btMat3Check_allRanks -> True`.
- **Bruhat–Tits `CAT(0)` Metric Identity:**
  - Dividing by $t$ yields Cartan cocharacter $\lambda = (+1^r, 0^{2\mu - 2r}, -1^r) \in \mathbb{Z}^{2\mu}$, so the squared Bruhat–Tits building distance in the complete `CAT(0)` affine building $\mathcal{B}(\mathrm{SL}_{2\mu}(\mathbb{F}_2((t))))$ is:
    $$d_{\text{BT}}\bigl(g(A)\Lambda_0, g(B)\Lambda_0\bigr)^2 = \sum_{i=1}^{2\mu} \lambda_i^2 = 2 r = 2 \operatorname{rk}_{\mathbb{F}_2}(A - B) \implies \frac{1}{\sqrt{2}} d_{\text{BT}} = \sqrt{\operatorname{rk}_{\mathbb{F}_2}(A - B)}.$$
  - Consequently, $D(\mu)^2 = \mu \cdot D(1)^2$ is realized by a genuine complete `CAT(0)` space for **every** $\mu \ge 1$, proving that `CAT(0)` metric geometry alone (`Paper.prop_space`) cannot establish `Paper.Contracting K` at any $\mu \ge 2$.

### 1.2 Finite 4-Dimensional `CAT(0)` Cube Complex $X_2$ at $\mu = 2$ & Quadruple Invisibility
- **Exact `Mat_2(F_2)` Orbit & 4-Point Audit (`16` matrices, `560` triangles, `1,820` quadruples):**
  - Triangle rank-multiset counts: `{{1, 1, 1} -> 96, {1, 2, 2} -> 144, {1, 1, 2} -> 288, {2, 2, 2} -> 32}` (sum `560`).
  - Quadruple opposite-pair rank-multiset counts (`9` orbits, sum `1,820`): `{{{1,1},{1,1},{1,1}} -> 24, {{1,1},{1,1},{1,2}} -> 288, {{1,1},{1,2},{1,2}} -> 576, {{1,1},{2,2},{2,2}} -> 36, {{1,2},{1,2},{2,2}} -> 288, {{1,1},{1,2},{2,2}} -> 288, {{1,1},{1,1},{2,2}} -> 216, {{1,2},{1,2},{1,2}} -> 96, {{2,2},{2,2},{2,2}} -> 8}`.
  - Linear Reshetnyak 4-point ceiling on rank-only $d^2 \in \{0, 1, R\}$: `1/2 <= R <= 2`.
  - Berg–Nikolaev 4-point `CAT(0)` ceiling: `1/2 <= R <= 2`.
  - Ptolemy 4-point `CAT(0)` ceiling: `1/2 <= R <= 2`.
  - Connected components of the `48` rank-2 pairs under flat-square midpoint sharing (`216` flat squares): `numMidComponents -> 1`, `compSizes -> {{48, 1}}`, forcing every rank-2 pair to share one unique center $m$ with $d(m, A)^2 = 1/2$ for all `16` matrices.
  - Maximal cliques of the rank-1 Cayley graph $G_1(\mathrm{Mat}_2(\mathbb{F}_2))$: `g1Mat2_maxCliqueSizes -> {{4, 24}}` (`24` maximal $K_4$'s, yielding a 24-hypercube finite 4D `CAT(0)` cube complex $X_2$ whose vertex link $\Delta(G_1)$ is a flag complex by construction).
- **Sampled `Mat_3(F_2)` 4-Point Audit (`50,000` random quadruples):**
  - `linViols3_50k -> 0`, `bnViols3_50k -> 0`, `ptViols3_50k -> 0`, `b1ViolsCount -> 0`.

---

## 2. Pillar 2 — Exact Sharp $\mu = 3$ Negative-Type Collapse (`AllPricesNegativeType3 K -> Paper.Contracting K`)

### 2.1 Exact Gram Eigenvalues of $d(A, B) = \sqrt{\operatorname{rk}(A - B)}$ on $\mathrm{Mat}_2(\mathbb{F}_2)$ vs $\mathrm{Mat}_3(\mathbb{F}_2)$
- **`Mat_2(F_2)` (`μ = 2`) — Negative Type HOLDS:**
  - `gramEigs_M(R) -> {{0, 1}, {(3 - 2 R)/2, 6}, {(-1 + 2 R)/2, 9}}`.
  - At $R = \sqrt{2}$: $(3 - 2\sqrt{2})/2 \approx +0.085786 > 0$ and $(2\sqrt{2} - 1)/2 \approx +0.914214 > 0$, so $\sqrt{\operatorname{rk}(A - B)}$ **is** of negative type on $\mathrm{Mat}_2(\mathbb{F}_2)$.
  - At $R = 2$ (for Euclidean / Hilbert $d^2 = \operatorname{rk}$): $(3 - 4)/2 = -1/2 < 0$ (fails Euclidean already at $\mu = 2$).
- **`Mat_3(F_2)` (`μ = 3`) — Negative Type FAILS (Exact Sharp Threshold!):**
  - Rank counts: `rankCounts3 -> {{0, 1}, {1, 49}, {2, 294}, {3, 168}}` (sum `512`).
  - Exact Walsh–Fourier character table `charTable3[k, r] = sum_{rk(A)=r} (-1)^Tr(M_k^T A)`:
    - $k = 0$: `{1, 49, 294, 168}`
    - $k = 1$: `{1, 17, 6, -24}`
    - $k = 2$: `{1, 1, -10, 8}`
    - $k = 3$: `{1, -7, 14, -8}`
  - Exact Gram eigenvalues of $-\frac{1}{2} J M(\sqrt{\operatorname{rk}}) J$ on $\mathrm{Mat}_3(\mathbb{F}_2)$ (`eigsSqrtMat3_exact`):
    - $k = 1$ (mult `49`): $\frac{-17 - 6\sqrt{2} + 24\sqrt{3}}{2} \approx +8.0419690037 > 0$
    - **$k = 2$ (mult `294`): $\frac{-1 + 10\sqrt{2} - 8\sqrt{3}}{2} \approx -0.3571354184 < 0$!!**
    - $k = 3$ (mult `168`): $\frac{7 - 14\sqrt{2} + 8\sqrt{3}}{2} \approx +0.5287082937 > 0$
  - **Explicit Balanced Rank-2 Witness $\chi_2(A) = (-1)^{A_{00} + A_{11}}$ (`M = diag(1, 1, 0)`):**
    - Exact signed counts by rank (`chi2PosNeg_Mat3`): rank 0 `(1, 0)`, rank 1 `(25, 24)`, rank 2 `(142, 152)`, rank 3 `(88, 80)`.
    - Signed totals by rank (`chi2ByRank_Mat3`): `{1, 1, -10, 8}` (total `+1`: `256`, total `-1`: `256`, balanced $\sum \chi_2 = 0$).
    - Exact quadratic form:
      $$\sum_{A, B \in \mathrm{Mat}_3(\mathbb{F}_2)} \chi_2(A)\chi_2(B)\sqrt{\operatorname{rk}(A - B)} = 512\bigl(1 - 10\sqrt{2} + 8\sqrt{3}\bigr) > 0,$$
      certified by integer squaring: $10\sqrt{2} < 1 + 8\sqrt{3} \iff 200 < 193 + 16\sqrt{3} \iff 7 < 16\sqrt{3} \iff 49 < 768$.

### 2.2 Strictly Negatively Curved `CAT(-κ)` ($\kappa > 0$) Flat-Square Defect
- For every $\kappa > 0$, the exact hyperbolic comparison defect on a flat unit square $(1, 1, 1, 1; \sqrt{2}, \sqrt{2})$ is:
  $$\Delta(\kappa) = \cosh^2\left(\sqrt{\frac{\kappa}{2}}\right) - \cosh(\sqrt{\kappa}) = \frac{1 + \cosh(\sqrt{2\kappa})}{2} - \cosh(\sqrt{\kappa}) = \frac{\kappa^2}{24} + \frac{\kappa^3}{240} + \frac{\kappa^4}{5760} + \frac{\kappa^5}{241920} + \cdots > 0$$
  (`catNegSeries`, strictly positive term-by-term for all $\kappa > 0$; at $\kappa = 1$: `catNegAt1 -> 0.046011143489`).
- Therefore NO `CAT(-κ)` space (for any per-price $\kappa > 0$, including all hyperbolic spaces $\mathbb{H}^n$) embeds $(\mathrm{Mat}_3(\mathbb{F}_2), \sqrt{\operatorname{rk}})$, forcing `Paper.Contracting K`.

---

## 3. Pillar 3 — Universal Closed-Form $\mathrm{GL}_\mu(\mathbb{F}_2)$ Spectrum & Hilbert/Ultrametric/Negative-Type Contraction ($\forall \mu \ge 2$)

- **Exact Closed-Form Character Ratios (`specTable`, `hilbertAllMuOk -> True`):**
  $$p(k, 1) = \frac{2^{\mu - 1}(2^\mu - 2^{\mu - k})}{(2^\mu - 1)^2}, \qquad q(k, \mu) = \frac{(-1)^k}{\prod_{j=0}^{k-1}(2^{\mu - j} - 1)}, \qquad p(k, \mu) = \frac{1 - q(k, \mu)}{2}.$$
  Exact mode ratios $p(k, \mu) / p(k, 1)$ verified for $\mu = 2..6$:
  - $\mu = 2$: `k=1 -> 3/2`, `k=2 -> 1/2` (max `3/2`)
  - $\mu = 3$: `k=1 -> 7/4`, `k=2 -> 35/36`, `k=3 -> 11/12` (max `7/4`)
  - $\mu = 4$: `k=1 -> 15/8`, `k=2 -> 65/56`, `k=3 -> 395/392`, `k=4 -> 157/168` (max `15/8`)
  - $\mu = 5$: `k=1 -> 31/16`, `k=2 -> 899/720`, `k=3 -> 12617/11760`, `k=4 -> 75671/75600`, `k=5 -> 4883/5040` (max `31/16`)
  - $\mu = 6$: `k=1 -> 63/32`, `k=2 -> 1281/992`, `k=3 -> 5493/4960`, `k=4 -> 25633/24800`, `k=5 -> 153799/153760`, `k=6 -> 307597/312480` (max `63/32`)
- **Universal Hilbert & Ultrametric Ceiling:** $D(\mu)^2 \le (2 - 2^{1-\mu}) D(1)^2$ for all $\mu \ge 2$ (tight on rank-1 hyperplane 2-block ultrametrics and row-coset ultrametrics: `ultrametricRow2_D1sq_D2sq_ratio -> {2/3, 1, 3/2}`).
- **Universal Negative-Type $L^1$-Average Ceiling:** $D_1(\mu) \le (2 - 2^{1-\mu}) D_1(1)$ for all $\mu \ge 2$; at $\mu = 4$ (`n4 -> {1, 225, 7350, 37800, 20160}`, `c4rk1 -> {1, 97, 1078, 168, -1344}`), $D_1(4)/D_1(1) = \sqrt{4} = 2 > 15/8$, providing an independent rank-1 negative-type obstruction at $\mu = 4$.
- **$L^p$ Rank-1 Character Thresholds (`lpRank1Thresholds`):** $(2 - 2^{1-\mu})^{2/p} < \mu \iff p > 2\log(2 - 2^{1-\mu}) / \log \mu$:
  - $\mu = 2$: $p > 1.16992500$ (`rL1all9 = 9/4 > 2` at $p = 1$)
  - $\mu = 3$: $p > 1.01876848$ (`49/16 > 3` at $p = 1$)
  - $\mu = 4$: $p > 0.90689060$ (`225/64 < 4` for all $p \ge 1$)
  - $\mu = 5$: $p > 0.82189997$.

---

## 4. Pillar 4 — Exact `P + N` Copositive Star-Tree Laws & Non-Euclidean `R`-Tree Escape Above `3/2` on $\mathrm{Mat}_2(\mathbb{F}_2)$

### 4.1 Exact `PSD + Nonneg` (`P + N`) Star-Tree Contraction Laws
- **`Mat_2(F_2)` (`3/2` exact ceiling for all 16-leaf weighted star trees):**
  - Integer form: $9 I + 3 A_1 - 3 A_2 = (9 I + A_1 - 3 A_2) + 2 A_1$, where $P_2 = 9 I + A_1 - 3 A_2 = \sum_{\operatorname{rk}(M)=1} \chi_M \chi_M^T \succeq 0$ has eigenvalues `eigsP2Int_9_1_m3 -> {0, 16, 0}` (`0` mult 1, `16` mult 9, `0` mult 6).
  - Sharpness: achieved on all `8` rank-2 $K_4$ tetrahedra (`maxSubsetStar -> 3/2`, `numBestSubsets -> 8`, `k4Star_D1sq_D2sq_ratio -> {1/2, 3/4, 3/2}`).
- **`Mat_3(F_2)` (`13/12` ceiling for all 512-leaf weighted star trees):**
  - Integer form: $98 I + 26 A_1 - 7 A_3 = (98 I + 22 A_1 - 7 A_3) + 4 A_1$, where $P_3 = 98 I + 22 A_1 - 7 A_3 = \frac{5}{4}\sum_{\operatorname{rk}(M)=1} \chi_M \chi_M^T + \frac{1}{8}\sum_{\operatorname{rk}(M)=2} \chi_M \chi_M^T \succeq 0$ has eigenvalues `eigsP3Int_98_22_m7 -> {0, 640, 64, 0}` (`starMat3_PN_bound -> {13/12, {R -> 13/12, c1 -> 1/294, c2 -> 0}}`).
  - Concrete lower bound from $\mathbb{F}_8 \subset \mathrm{Mat}_3(\mathbb{F}_2)$ ($K_8$ rank-3 clique): `gf8StarRatio -> 25/24`.

### 4.2 Exact Non-Euclidean 2-Hub `R`-Tree Separating Trees from Hilbert Space on $\mathrm{Mat}_2(\mathbb{F}_2)$
- **Explicit 5-edge weighted `R`-tree on `0..15` (`Mat_2(F_2)` in 4-bit row-major):**
  - Laminar cut family: $S_1 = \{0, 2, 4, 8, 10, 11, 12, 13, 14\}$ separating the rank-2 $K_4$ leaves $\{8, 14\} \subset S_1$ from $\{3, 5\} \subset S_1^c$.
  - With integer edge weights $(w_{S_1}, w_8, w_{14}, w_3, w_5) = (1, 2, 2, 2, 2)$:
    - `sum1 = 462` ($D(1)^2 = 462/144 = 77/24$), `sum2 = 496` ($D(2)^2 = 496/96 = 124/24$).
    - **Exact ratio:** $D(2)^2 / D(1)^2 = \mathbf{124/77} \approx 1.6103896104 > 3/2 = 1.5$ ($248 > 231$).
    - Exhaustive 4-point checks across all `1,820` quadruples: `tree12222_zeroHypAll1820 -> True` (exact 0-hyperbolicity) and `tree12222_reshAll1820 -> True` (exact Reshetnyak 4-point `CAT(0)`).
  - With integer weights $(12, 26, 21, 21, 21)$: **`16062/9941 ≈ 1.6157328237 > 3/2`** (`symMaxS1_N -> 1.6124410208`, general optimal `1.6158390382`).
- **Hyperbolic $\mathbb{H}^n$ Comparison Sweeps (`hypRank1Sweep`, `hypK4Sweep`):**
  - Rank-1 symmetric sphere of radius $R \in [0.01, 50]$ in $\mathbb{H}^9$: smoothly decreases from `1.49998889` ($R = 0.01 \to 3/2$) to `1.00819231` ($R = 50 \to 1$).
  - Rank-2 $K_4$ in $\mathbb{H}^3$ (other 12 at origin): smoothly increases from `1.16667407` ($R = 0.01 \to 7/6$) to `1.49190714` ($R = 50 \to 3/2$).
