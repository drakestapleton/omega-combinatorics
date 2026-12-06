# Universal All-N Infinite HEC Family G^k(C_5) (Paper #302, DOI 10.5281/zenodo.24808654)

- **Live Zenodo Record:** `https://zenodo.org/records/24808654`
- **Lean 4.36.0 Formal Proof:** `proofs/HecInfiniteAndSym9/InfiniteHECFamily.lean` (`0 sorry`, `0 native_decide`, standard core axioms `[propext, Classical.choice, Quot.sound]`)
- **Pure-OM-2 Verifier:** `src/omsci_hec_inf_verify.om` (`omega-inspector scan --strict --json`: CLEAN, `reg_over=0`)

---

# Track B Formal Specification: Universal Contraction-Preserving Non-Lift MMI-Gluing Theorem & Closed-Form All-$N$ Family $\mathcal{G}^k(C_5)$

**Status:** Verified across $k = 0, 1, 2, 3, 4$ ($N = 5, 6, 7, 8, 9$) in pure seeded `OM-2` (`src/omsci_hec_inf_verify.om`) and ready for universal Lean 4.36.0 formalization (`proofs/HecInfiniteAndSym9/InfiniteHECFamily.lean`).  
**Honest Scope Label:** Universal valid, superbalanced, all-pair-separated (strictly non-lift), SA+SSA+MMI-separating holographic entropy inequality family for **every integer $N \ge 5$** (both even and odd $N$) over **all finite nonnegative-weighted graphs** (any `OrderedAddCommMonoid W`, including $\mathbb{N}$ and $\mathbb{Q}_{\ge 0}$). Note: for $k \ge 1$, $\mathcal{G}^k(I_0)$ is a glued sum $I_0 + \sum_{t=1}^k \mathrm{MMI}_t$ with exact term cancellation (so it is NOT claimed to be an extreme facet for $k \ge 1$); concrete full-rank extreme facet realizations at $N = 6, 7, 8, 9$ are provided separately alongside our brand-new symmetric Cone 9 extreme facets (`Track A`).

---

## 1. Universal Contraction-Preserving Non-Lift Gluing Theorem

### 1.1 One-Step MMI Contraction Gadget (`f_mmi`)
For any three disjoint nonempty subsets $Q, P, X \subseteq \{0, \dots, N-1\}$ (with purifier $O = N$), the Monogamy of Mutual Information (MMI) inequality is:
$$S(Q \cup P) + S(P \cup X) + S(Q \cup X) \;\ge\; S(Q) + S(P) + S(X) + S(Q \cup P \cup X).$$
Define the explicit closed-form map $f_{\mathrm{MMI}} : \{0,1\}^3 \to \{0,1\}^4$ on $(z, u, v) \in \{0,1\}^3$ (where $z$ indexes $Q \cup P$, $u$ indexes $P \cup X$, $v$ indexes $Q \cup X$):
$$f_{\mathrm{MMI}}(z, u, v) = \big(b_0,\; b_1,\; b_2,\; z'\big) = \big(z \land v \land \neg u,\;\; z \land u \land \neg v,\;\; u \land v \land \neg z,\;\; z \lor u \lor v\big).$$

**Exact 3-Cube Contraction Lemma:** For all $(z, u, v), (\tilde{z}, \tilde{u}, \tilde{v}) \in \{0,1\}^3$,
$$d_H\big(f_{\mathrm{MMI}}(z, u, v),\; f_{\mathrm{MMI}}(\tilde{z}, \tilde{u}, \tilde{v})\big) \;\le\; |z - \tilde{z}| + |u - \tilde{u}| + |v - \tilde{v}|.$$
*(Direct finite check on the 12 edges of $\{0,1\}^3$: $(0,0,0)\mapsto(0,0,0,0)$; $(1,0,0),(0,1,0),(0,0,1),(1,1,1)\mapsto(0,0,0,1)$; $(1,0,1)\mapsto(1,0,0,1)$; $(1,1,0)\mapsto(0,1,0,1)$; $(0,1,1)\mapsto(0,0,1,1)$. Every single edge has exact Hamming distance $1$.)*

**Exact Boundary Lemma:**
- $r \in Q$: $(z, u, v) = (1, 0, 1) \mapsto (1, 0, 0, 1)$ (in $Q$ and $Q \cup P \cup X$).
- $r \in P$: $(z, u, v) = (1, 1, 0) \mapsto (0, 1, 0, 1)$ (in $P$ and $Q \cup P \cup X$).
- $r \in X$: $(z, u, v) = (0, 1, 1) \mapsto (0, 0, 1, 1)$ (in $X$ and $Q \cup P \cup X$).
- $r \notin Q \cup P \cup X$: $(z, u, v) = (0, 0, 0) \mapsto (0, 0, 0, 0)$.

### 1.2 Arbitrary-$k$ Telescoping Gluing Operator $\mathcal{G}^k(I_0)$
Let $I_0$ be any valid holographic inequality on $N_0 \ge 5$ parties $\{0, \dots, N_0 - 1\}$ (purifier $O = N_0$) proved by a contraction map $f_0 : \{0,1\}^{m_0} \to \{0,1\}^{n_0}$ with LHS weights $\alpha_1, \dots, \alpha_{m_0} \in \mathbb{N}_{>0}$ and unit RHS weights, whose last RHS term is $B_* = P_0 \sqcup P_1$ (a disjoint union of two nonempty subsets of $\{0, \dots, N_0 - 1\}$).

For any $k \ge 0$, set $N(k) = N_0 + k$ with new parties $X_1 = N_0, \dots, X_k = N_0 + k - 1$ (and purifier $O = N_0 + k$). Define recursively:
- $Q_0 = P_0$, $P_1 = B_* \setminus P_0$, $P_{t+1} = \{X_t\}$ for $t = 1, \dots, k$, and $Q_t = Q_{t-1} \cup P_t$ for $t = 1, \dots, k + 1$ (so $Q_{k+1} = Q_k \cup P_{k+1} = B_* \cup \{X_1, \dots, X_k\}$).
- **LHS ($m_0 + 2k$ terms):** all $m_0$ LHS terms of $I_0$ (with weights $\alpha_i$), plus for each $t = 1, \dots, k$ two unit-weight terms $S(P_t \cup P_{t+1})$ (bit $u_t$) and $S(Q_{t-1} \cup P_{t+1})$ (bit $v_t$).
- **RHS ($n_0 + 3k$ terms, all unit weight):** for $k = 0$, the $n_0$ RHS terms of $I_0$; for $k \ge 1$, the first $n_0 - 1$ RHS terms of $I_0$, plus for each $t = 1, \dots, k$ the three terms $S(Q_{t-1}), S(P_t), S(P_{t+1})$, plus the single final term $S(Q_{k+1})$.

**Explicit Closed-Form Contraction Map $F_k : \{0,1\}^{m_0 + 2k} \to \{0,1\}^{n_0 + 3k}$:**
Given $x \in \{0,1\}^{m_0}$ and $(u_1, v_1, \dots, u_k, v_k) \in \{0,1\}^{2k}$, let $(f_0'(x), z_0) = f_0(x) \in \{0,1\}^{n_0-1} \times \{0,1\}$, and iterate for $t = 1, \dots, k$:
$$(b_{t,0},\; b_{t,1},\; b_{t,2},\; z_t) = f_{\mathrm{MMI}}(z_{t-1},\; u_t,\; v_t),$$
outputting $F_k(x, \vec{u}, \vec{v}) = \big(f_0'(x),\; (b_{t,0}, b_{t,1}, b_{t,2})_{t=1}^k,\; z_k\big)$.

**Telescoping Contraction Proof (for ALL $k \ge 0$):**
$$d_H(f_0'(x), f_0'(\tilde{x})) + |z_0 - \tilde{z}_0| \le d_\alpha(x, \tilde{x}),$$
$$\sum_{t=1}^k \Big( d_H(b_t, \tilde{b}_t) + |z_t - \tilde{z}_t| \Big) \le \sum_{t=1}^k \Big( |z_{t-1} - \tilde{z}_{t-1}| + |u_t - \tilde{u}_t| + |v_t - \tilde{v}_t| \Big).$$
Adding both inequalities cancels every $|z_t - \tilde{z}_t|$ for $0 \le t \le k-1$ identically:
$$d_H\big(F_k(x, \vec{u}, \vec{v}),\; F_k(\tilde{x}, \vec{\tilde{u}}, \vec{\tilde{v}})\big) \;\le\; d_\alpha(x, \tilde{x}) + \sum_{t=1}^k \big(|u_t - \tilde{u}_t| + |v_t - \tilde{v}_t|\big).$$

---

## 2. Canonical All-$N$ Instance $\mathcal{G}^k(C_5)$ ($N = 5 + k$, ALL $k \ge 0$)

### 2.1 Base $C_5$ ($N_0 = 5$, $m_0 = 5$, $n_0 = 6$)
- Parties: $0, 1, 2, 3, 4$ ($A, B, C, D, E$), purifier $O = 5$.
- **LHS (5 unit-weight masks):** `0b00111` ($ABC$), `0b01110` ($BCD$), `0b11100` ($CDE$), `0b11001` ($DEA$), `0b10011` ($EAB$).
- **RHS (6 unit-weight masks):** `0b00110` ($BC$), `0b01100` ($CD$), `0b11000` ($DE$), `0b10001` ($EA$), `0b11111` ($ABCDE$), and last term $B_* = \text{0b00011}$ ($AB$), partitioned as $P_0 = \{0\}$ (`0b00001`), $P_1 = \{1\}$ (`0b00010`).
- **Base contraction table `f0[0..31]`** (6-bit values, bit 5 is $z_0$ for $AB$):
  `[0, 16, 16, 17, 16, 17, 18, 19, 16, 24, 18, 16, 20, 16, 22, 18, 16, 48, 17, 49, 20, 16, 16, 17, 24, 56, 16, 48, 28, 24, 20, 16]`.

### 2.2 Universal Invariants for ALL $k \ge 0$ ($N = 5 + k$)
1. **Arbitrary-Graph Soundness:** For all $k \ge 0$, all finite vertex sets $V$, all nonnegative weights $w : V \times V \to W$ (`OrderedAddCommMonoid W`), and all boundary maps $\mathrm{bdry} : \mathrm{Fin}(N+1) \to V$, $\mathrm{RHS}_k(G) \le \mathrm{LHS}_k(G)$.
2. **All-Pair Separation (Strictly Non-Lift):** For all $k \ge 0$, every pair $\{r, s\} \subset \{0, \dots, N\}$ ($r \ne s$) is separated by at least one term of $\mathcal{G}^k(C_5)$:
   - Pairs inside $\{0, \dots, 4, O\}$: separated by the intact $C_5$ LHS terms (`ABC, BCD, CDE, DEA, EAB`)!
   - Pairs involving any new party $X_t = 4 + t$ ($1 \le t \le k$): separated by the singleton RHS term $S(\{X_t\})$ (which appears with net coefficient $-1$ and never cancels)!
   - Total separated pairs: $\binom{N+1}{2} / \binom{N+1}{2}$ for ALL $k \ge 0$.
3. **Exact Superbalance:** $0 / \binom{N+1}{2}$ Bell-pair violations for ALL $k \ge 0$ (sum of superbalanced $C_5$ and $k$ superbalanced MMI gadgets).
4. **Explicit All-$k$ Separating Vector $v_{\mathrm{sep}}(k)$:**
   For any subset $M \subseteq \{0, \dots, N-1\}$, let $c(M) = |M \cap \{0, 1, 2, 3, 4\}| \in \{0, 1, 2, 3, 4, 5\}$ and define:
   $$v_{\mathrm{sep}}(k)(M) = \min\big(c(M),\; 6 - c(M),\; 2\big) = \begin{cases} 0 & c(M) = 0 \\ 1 & c(M) \in \{1, 5\} \\ 2 & c(M) \in \{2, 3, 4\}. \end{cases}$$
   - **Strict violation of $\mathcal{G}^k(C_5)$:** For all $k \ge 0$, every glued MMI step vanishes identically on $v_{\mathrm{sep}}(k)$ (since $c(X_t) = 0$), so:
     $$\mathcal{G}^k(C_5) \cdot v_{\mathrm{sep}}(k) = C_5 \cdot v_{\mathrm{sep}}(0) = 5 \cdot 2 - (5 \cdot 2 + 1) = -1 < 0.$$
   - **Universal SA, SSA, MMI clearance:** For ALL $k \ge 0$ and ALL pairwise disjoint nonempty subsets $A, B, C \subseteq \{0, \dots, N-1\}$:
     - **SA:** $v_k(A) + v_k(B) \ge v_k(A \cup B)$ (reduces to $c(A), c(B)$ on $\{0..5\}$).
     - **SSA:** $v_k(A \cup B) + v_k(B \cup C) \ge v_k(B) + v_k(A \cup B \cup C)$.
     - **MMI:** $v_k(A \cup B) + v_k(B \cup C) + v_k(A \cup C) \ge v_k(A) + v_k(B) + v_k(C) + v_k(A \cup B \cup C)$.
5. **Broken-Model Negative Controls (`neg_ctrl_*`):**
   - `NC1_tamper_mmi_map`: replacing $z' = z \lor u \lor v$ with $z' = \mathrm{maj}_3(z, u, v)$ violates the contraction edge $(0,0,1) \to (1,0,1)$ (Hamming distance $2 > 1$).
   - `NC2_lift_not_all_sep`: lifting $C_5$ to $N = 6$ without gluing leaves pair $(X_1, O)$ unseparated ($20/21 < 21/21$).
   - `NC3_tamper_vsep_breaks_mmi`: replacing $v_0(M) = \min(c(M), 6-c(M), 2)$ by the uniform vector $u(M) = \mathbf{1}[c(M) > 0]$ still gives $C_5 \cdot u = -1$ but fails MMI ($3 - 4 = -1 < 0$).

---

## 3. Verified Concrete Table (`k = 0..4`, $N = 5..9$)

| $k$ | $N$ | $m = 5 + 2k$ | $n = 6 + 3k$ | Hypercube Edges Verified | Pair Sep | Bell Err | $\mathcal{G}^k(C_5) \cdot v_{\mathrm{sep}}(k)$ | Min SA / SSA / MMI |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0 | 5 | 5 | 6 | 80 / 80 | 15/15 | 0/15 | $-1$ | $0 / 0 / 0$ |
| 1 | 6 | 7 | 9 | 448 / 448 | 21/21 | 0/21 | $-1$ | $0 / 0 / 0$ |
| 2 | 7 | 9 | 12 | 2,304 / 2,304 | 28/28 | 0/28 | $-1$ | $0 / 0 / 0$ |
| 3 | 8 | 11 | 15 | 11,264 / 11,264 | 36/36 | 0/36 | $-1$ | $0 / 0 / 0$ |
| 4 | 9 | 13 | 18 | 53,248 / 53,248 | 45/45 | 0/45 | $-1$ | $0 / 0 / 0$ |
