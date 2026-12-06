# Wolfram Symbolic & Numeric Verification Receipts: `subtour_elimination_lfp`

Date: 2026-11-30
Engine: Wolfram MCP (`WolframLanguageEvaluator`)

## 1. Exact $K_4$ Subtour-Elimination Collapse (`144` `SC ∧ CC ∧ ¬HC` Counterexamples)

- Total $K_4$ digraphs: `4096`
- `SC_4 ∧ CC_4 ∧ ¬HC_4`: `144`
- Exact minimum subtour-elimination rule count histogram $k^*(G)$:
  - `k* = 1`: `144` (`100.00%`)
  - `k* = 2`: `0`
  - `k* = 3`: `0`
- Fractional `LP-DFJ` survivors on $K_4$: `0` (every $K_4$ counterexample has only 1 digon-pair cover because any 2 distinct digon-pair covers force a 4-cycle).

## 2. Exact $K_5$ Birkhoff–von Neumann DFJ Out-Flow Theorem (200/200 Exact)

- For all `10` size-2 subsets $S \in \binom{[5]}{2}$ and all `20` $(2+3)$ cycle covers $C$ with digon $S'$:
  - $\mathrm{out\_flow}_C(S) = 0$ if $S' = S$, $2$ if $|S' \cap S| = 1$, $1$ if $S' \cap S = \emptyset$ (`200/200` exact match).
  - Size-3 cuts equal complementary size-2 cuts (`200/200` exact match).
  - Size-1 cuts always have out-flow `1` (`100/100` exact match).
- Consequence: By Birkhoff–von Neumann, a non-Hamiltonian 5-vertex digraph $G$ survives all `30` fractional DFJ subtour-elimination cuts **iff** its active digon set $D(G)$ contains at least two intersecting digons ($|S_1 \cap S_2| = 1$).

## 3. Exact $K_5$ Subtour-Elimination & `LP-DFJ` Census (`62,835` `SC ∧ CC ∧ ¬HC` Counterexamples)

- Total `SC_5 ∧ CC_5 ∧ ¬HC_5`: `62,835` (from `1,048,576` total $K_5$ digraphs)
- Minimum integer subtour-elimination rules $k^*(G) = |D(G)|$:
  - `k* = 1`: `53,940` (`85.844%`)
  - `k* = 2`: `8,715` (`13.870%`) — split into `8,655` disjoint-digon pairs (killed by `LP-DFJ`) and `60` intersecting-digon pairs (survive `LP-DFJ`)
  - `k* = 3`: `180` (`0.28646%`) — all `180` survive `LP-DFJ` (pigeonhole forces intersecting digons)
  - `k* >= 4`: `0` (`max_k = 3`)
- Fractional `LP-DFJ` (all `30` subtour cuts simultaneously):
  - Killed by `LP-DFJ`: `62,595` (`99.618%`)
  - **Survive all 30 fractional DFJ cuts:** `240` (`0.38195%`) = **`3` isomorphism classes** (`60 + 120 + 60 = 240`, verified via involution $\sigma=(1\,2)(3\,4)$ mapping $G_{10}^*+(2\to 1)\cong G_{10}^*+(1\to 2)$):
    1. $G_{10}^*$ (`10` edges, `|Aut| = 2`, `60` labeled copies, `perm = 2`, `k* = 2`, `2SC = True`, `30/30` DFJ cuts $\ge 1$ at $x = \frac{1}{2}$, `HC = False`)
    2. $G_{10}^* + (2 \to 1) \cong G_{10}^* + (1 \to 2)$ (`11` edges, `|Aut| = 1`, `120` labeled copies, `perm = 3`, `k* = 3`, `HC = False`)
    3. $G_{10}^* + (1 \leftrightarrow 2)$ (`12` edges, `|Aut| = 2`, `60` labeled copies, `perm = 4`, `k* = 3`, `HC = False`)

## 4. Petersen $P_{10}$ Full 1,022-Cut `LP-DFJ` Integrality Gap

- $P_{10}$: `n = 10`, `30` directed edges (`3`-regular, `3`-vertex-connected).
- Uniform fractional tour $x_{uv} = \frac{1}{3}$: `min_cut_edges = 3`, `min_fractional_outflow = 1`, `violated_DFJ_cuts = 0` across all `1,022` ($2^{10}-2$) non-trivial subsets, while `HC(P10) = False`.
