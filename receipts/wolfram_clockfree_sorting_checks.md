# Wolfram Symbolic & Numeric Verification Receipts — `clockfree_sorting_collider` (Paper #14)

All mathematical constants, bijections, rational extremizers, algebraic limits, and active-probe witnesses for **Paper #14** (`src/omsci_poset_collider.om`, `src/omsci_poset_collider_20core.om`, `proofs/ClockFreeSorting.lean`) were independently cross-checked via Wolfram MCP (`WolframLanguageEvaluator`).

## 1. `math-check` — Baseline Constants & Brightwell–Felsner–Trotter (1995) Bound
- **Query:** `{Integrate[x^2, {x, 0, 1}], N[(5 - Sqrt[5])/10, 20]}`
- **Result:** `{1/3, 0.27639320225002103036}`

## 2. `math-check` — 2-Process Clock-Free Narayana Bijection & Catalan Sum ($C_{m+1} - 2$)
- **Query:** Count all acyclic monotone horizon pairs $(f, g) \in \{1,\dots,b+1\}^a \times \{1,\dots,a+1\}^b$ satisfying $\neg(f_i \le j \land g_j \le i)$ for $1 \le a, b \le 5$.
- **Result:**
  - Grid $|\mathcal{P}_2(a, b)|$:
    - $a=1$: `{3, 6, 10, 15, 21}`
    - $a=2$: `{6, 20, 50, 105, 196}`
    - $a=3$: `{10, 50, 175, 490, 1176}`
    - $a=4$: `{15, 105, 490, 1764, 5292}`
    - $a=5$: `{21, 196, 1176, 5292, 19404}`
  - Exact closed form: $|\mathcal{P}_2(a, b)| = N(a+b+1, a+1) = \frac{1}{a+b+1}\binom{a+b+1}{a}\binom{a+b+1}{b}$, and $\sum_{a=1}^{m-1} N(m+1, a+1) = C_{m+1} - 2$.
  - Zero non-transitively-closed pairs (`0` leaks) across all checked $(a, b)$.

## 3. `math-check` — 2-Chain Indecomposable Minimum-Balance Frontier ($m = 3 \dots 14$) & Fibonacci Convergent Limit
- **Query (m = 3..11 exhaustive + m = 10..14 witness check + limit):**
  - Exhaustive $m=3..11$ indecomposable counts & minimum balances:
    - `m=3`: `indec=1`, `min=1/3` (`a=1, b=2, e=3, f={3}, g={2,2}`)
    - `m=4`: `indec=4`, `min=2/5` (`a=2, b=2, e=5, f={2,3}, g={3,3}`)
    - `m=5`: `indec=7`, `min=3/8` (`a=2, b=3, e=8, f={3,4}, g={2,3,3}`)
    - `m=6`: `indec=31`, `min=5/14` (`a=3, b=3, e=14, f={2,3,4}, g={4,4,4}`)
    - `m=7`: `indec=66`, `min=9/25` (`a=3, b=4, e=25, f={4,4,5}, g={2,4,4,4}`) — **non-monotone bump: `5/14 < 9/25`**
    - `m=8`: `indec=302`, `min=16/45` (`a=4, b=4, e=45, f={2,4,4,5}, g={4,5,5,5}`)
    - `m=9`: `indec=715`, `min=6/17` (`a=4, b=5, e=85, f={5,5,5,6}, g={2,5,5,5,5}`)
    - `m=10`: `indec=3313`, `min=37/106` (`a=5, b=5, e=106, f={2,3,4,5,6}, g={4,4,6,6,6}`)
    - `m=11`: `indec=8398`, `min=20/57 = 60/171` (`a=5, b=6, e=171, f={4,4,5,6,7}, g={2,3,4,6,6,6}`) — **non-monotone bump: `37/106 < 20/57`**
  - Independent verification of 20-core Grace `m=12..14` extremal witnesses:
    - `m=12`: `a=6, b=6, f={2,3,4,5,6,7}, g={4,4,5,7,7,7}` $\to$ `e=277`, `delta=97/277` (`0.3501805054`)
    - `m=13`: `a=6, b=7, f={4,4,5,6,7,8}, g={2,3,4,5,7,7,7}` $\to$ `e=448`, `delta=157/448` (`0.3504464286`)
    - `m=14`: `a=7, b=7, f={2,3,4,5,6,7,8}, g={4,4,5,6,8,8,8}` $\to$ `e=725`, `delta=254/725` (`0.3503448276`)
  - **Exact Algebraic Limit (`FullSimplify[(60*GoldenRatio + 37)/(171*GoldenRatio + 106)]`):**
    $$\lim_{k\to\infty} \frac{p_k}{q_k} = \frac{1 + 3\sqrt{5}}{22} \approx 0.350372906022699$$
    (Even $m \ge 10$ approach from below, odd $m \ge 11$ approach from above!)

## 4. `math-check` — General Upper-Triangular Posets (`OEIS A006455`, $n=1\dots 8$), Tight Recurrence & Width-3 Gap
- **Query:** `U[0]=U[1]=U[2]=1; U[n_]:=U[n-1]+3*U[n-3]; Table[{n, U[n]-1}, {n,1,10}]` + `evalPacked` on Sweep B witnesses.
- **Result:**
  - Tight $\delta(P)=1/3$ recurrence $T_n = U_n - 1$: `{0, 0, 3, 6, 9, 21, 42, 72, 138, 267}` — exact match with 20-core exhaustive Sweep B (`tight13 = 3, 6, 9, 21, 42, 72` and `tight13_indec = 0` for $4 \le n \le 8$ across all `2,902,131` posets).
  - General-poset second-minimum witnesses (`evalPacked`):
    - `n=4` (`0x0103`): `preds={0,0,1,3}`, `e=5`, `delta=2/5`
    - `n=5` (`0x0101000d`): `preds={0,1,1,0,13}`, `e=11`, `delta=4/11` (width 3 beats width 2: `4/11 < 3/8`)
    - `n=6` (`0x0203060f`): `preds={0,0,2,3,6,15}`, `e=14`, `delta=5/14`
    - `n=7` (`0x0203060f3f`): `preds={0,0,2,3,6,15,63}`, `e=14`, `delta=5/14`
    - `n=8` (`0x0203060b173f`): `preds={0,0,2,3,6,11,23,63}`, `e=45`, `delta=16/45`

## 5. `math-check` — Fredman Active-Probe Obstruction ($P_5^*$) & 1-Bit Shannon Entropy Trap ($G_5^*$)
- **Query:** Exhaustive minimax active-probe depth $C(P)$ on $n=3, 4, 5$ and full pair breakdown of $G_5^* = \{\{1,2\},\{1,4\},\{3,4\},\{3,5\}\}$.
- **Result:**
  - `n=3` (`6` posets) & `n=4` (`39` posets): `0` information-bound gaps, `0` greedy-balance traps.
  - `n=5` (`356` posets): `8` realizations of unique minimal Fredman obstruction $P_5^* = \{\{1,2\},\{1,4\},\{1,5\},\{2,4\},\{3,4\},\{3,5\}\}$ ($e=8=2^3$, $\delta=3/8 < 1/2$, $\lceil \log_2 8 \rceil = 3$, $C(P_5^*) = 4 > 3$).
  - `n=5` (`16` realizations of 1-Bit Shannon Entropy Trap $G_5^*$, $e=16=2^4$):
    - Pair `{1, 3}`: splits `8 + 8` (`1.000 bit`), child minimax depths `(3, 3)` $\to$ **total `4`** (`= log2(16)`, optimal).
    - Pair `{2, 5}`: splits `8 + 8` (`1.000 bit`), child minimax depths `(4, 4)` (both isomorphic to $P_5^*$) $\to$ **total `5`** (strictly suboptimal despite maximal 1-step entropy!).
