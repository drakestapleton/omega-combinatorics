# Wolfram Symbolic & Numeric Verification Receipts: `clockfree_lfp_hc`

Date: 2026-11-30
Engine: Wolfram MCP (`WolframLanguageEvaluator`)

## 1. Exact $K_4$ Digraph $\mathrm{FO}(\mathrm{LFP})$ Relaxation Ladder ($2^{12} = 4{,}096$ digraphs)

- Total directed graphs on 4 labeled vertices: `4096`
- Strongly Connected (`SC_4`, 1-ary/2-ary LFP): `1606`
- Cycle Cover (`CC_4`, permanent > 0, bipartite matching $\in \mathrm{P} = \mathrm{FO}(\mathrm{LFP}, <)$): `1431`
- `SC_4 ∧ CC_4` (sharpest natural $\mathrm{P}$ necessary condition): `1338`
- 2-Strongly-Connected (`2SC_4`, 3-variable FO(LFP)): `108`
- `2SC_4 ∧ CC_4`: `108`
- Hamiltonian Cycle (`HC_4`, $\exists\mathrm{SO}$ / Held–Karp second-order LFP): `1194`
- False positives `SC_4 ∧ ¬HC_4`: `1606 - 1194 = 412`
- False positives `SC_4 ∧ CC_4 ∧ ¬HC_4`: `1338 - 1194 = 144`
- False negatives `HC_4 ∧ ¬2SC_4`: `1194 - 108 = 1086` (`2SC_4` is too strong: a 4-cycle is not 2-strongly-connected)
- Minimal-edge `SC_4 ∧ CC_4 ∧ ¬HC_4` witness: `mask = 669`, `edges = 6` ($0 \leftrightarrow 3 \leftrightarrow 2 \leftrightarrow 1$), `SC = True`, `CC = True` (`perm = 1`), `HC = False`.

## 2. Minimal 7-Edge $K_5$ Witness (`SC_5 ∧ CC_5 ∧ ¬HC_5`)

- Graph $G_7$ on 5 vertices: digon $0 \leftrightarrow 1$, 3-cycle $2 \to 3 \to 4 \to 2$, bridge $1 \leftrightarrow 2$ (`edges = 7`).
- Verified: `SC = True`, `CC = True` (`perm = 1`), `HC = False`.

## 3. Exact Continuation-Equivalence Blowup ($M_{\mathrm{HC}}(n) = (n-1)\cdot 2^{n-2}$ vs.\ $M_{\mathrm{Reach}}(n) = n$)

| $n$ | $M_{\mathrm{Reach}}(n) = n$ | $M_{\mathrm{HC}}(n) = (n-1)2^{n-2}$ | Ratio |
|---:|---:|---:|---:|
| 3 | 3 | 4 | 1.33333 |
| 4 | 4 | 12 | 3.00000 |
| 5 | 5 | 32 | 6.40000 |
| 6 | 6 | 80 | 13.3333 |
| 7 | 7 | 192 | 27.4286 |
| 8 | 8 | 448 | 56.0000 |
| 9 | 9 | 1024 | 113.778 |
| 10 | 10 | 2304 | 230.400 |
| 11 | 11 | 5120 | 465.455 |
| 12 | 12 | 11264 | 938.667 |

## 4. Complete Bipartite $k$-Pebble Obstruction ($K_{m,m}$ vs.\ $K_{m,m+1}$)

- `m = 2`: $K_{2,2}$ (`n=4`, `HC = True`) vs.\ $K_{2,3}$ (`n=5`, `HC = False`)
- `m = 3`: $K_{3,3}$ (`n=6`, `HC = True`) vs.\ $K_{3,4}$ (`n=7`, `HC = False`)
- `m = 4`: $K_{4,4}$ (`n=8`, `HC = True`) vs.\ $K_{4,5}$ (`n=9`, `HC = False`)
- `m = 5`: $K_{5,5}$ (`n=10`, `HC = True`) vs.\ $K_{5,6}$ (`n=11`, `HC = False`)

## 5. Counting LFP Obstructions (1-WL & 2-WL)

- **1-WL (2-variable $\mathrm{FO}(\mathrm{LFP}+\mathrm{C})$):** Petersen $P_{10}$ vs.\ Pentagonal Prism $Y_5 = C_5 \square K_2$:
  - $P_{10}$: `n = 10`, `m = 15`, 3-regular, `vconn = 3` (`3SC`), `perm = 60` (`CC = True`), `wl1_classes = 1`, `wl2_classes = 3`, `HC = False`.
  - $Y_5$: `n = 10`, `m = 15`, 3-regular, `vconn = 3` (`3SC`), `perm = 125` (`CC = True`), `wl1_classes = 1`, `wl2_classes = 6`, `HC = True`.
- **2-WL (3-variable $\mathrm{FO}(\mathrm{LFP}+\mathrm{C})$):**
  - 16-vertex unsubdivided $\mathrm{CFI}(K_4)$: $4\times 4$ Rook's graph (`twist=0`) vs.\ Shrikhande graph (`twist=1`): `iso = False`, both 6-regular, both `wl2 = {16, 96, 144}` (identical 2-WL stable partition).
  - 28-vertex subdivided $\mathrm{CFI}(K_4)$: `iso = False`, both `wl2 = {12, 16, 36, 48, 48, 96, 96, 144, 144, 144}` (identical 2-WL stable partition).
