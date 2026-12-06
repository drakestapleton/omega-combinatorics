# Open Erdős Problem Target Survey (Phase 2 — Finite-Witness Collider)

**Audit Date:** 2026-12-06  
**Status Verification:** Live web check against `erdosproblems.com`, arXiv, and formal-conjecture repositories to ensure every candidate target is **currently OPEN** and to record the true late-2026 published bounds (never claiming a resolved problem or stale bound as a world record).

---

## 1. Survey of 7 Currently OPEN Erdős Problems

| # | Problem Statement (Short) | Status (Dec 2026) | Published Lower / Upper Bounds | Finite-Witness & Lean-4 Tractability | Collider Priority |
|---|---|---|---|---|---|
| **#302** | Max size $f_{302}(N)$ of $A \subseteq \{1,\dots,N\}$ with no distinct $a,b,c \in A$ satisfying $\frac{1}{a} = \frac{1}{b} + \frac{1}{c}$. | **OPEN** | $\left(\frac{5}{8} + \delta\right) N \le f_{302}(N) \le \frac{9}{10} N$ (Cambie `0.625`; van Doorn `0.900`); recent computer-assisted bound $\le \frac{140803024}{163562355} \approx 0.860852$. | **HIGHEST:** Homogeneous equation $1/a = 1/b + 1/c$ factors into disjoint $P$-smooth cosets $C_u = u \cdot S(P)$ AND exact integer-weighted weak-duality hypergraph packing. Every prefix hitting-set jump $\tau_P(K) \ge r$ and every weak-duality packing witness is finite, exact integer/rational, and directly verifiable in Lean 4 (`0 sorry`, `0 native_decide`). | **PRIMARY TARGET** |
| **#301** | Max size $f_{301}(N)$ of $A \subseteq \{1,\dots,N\}$ with no distinct $a, b_1,\dots,b_k \in A$ ($k \ge 2$) satisfying $\frac{1}{a} = \sum_{i=1}^k \frac{1}{b_i}$. | **OPEN** | $\left(\frac{1}{2} + \varepsilon\right)N \le f_{301}(N) \le 0.787738 N$ (Della Pietra mid-2026 lower bound $\varepsilon \approx e^{-9\cdot 10^8}$; divisor-block upper bounds beyond Nguyen Trong Nhan's $\frac{61487}{77376} \approx 0.794652$ at $M=720720$). | **HIGH:** Same smooth-coset / divisor-block packing family as #302, with multi-term Egyptian hyperedges ($k \ge 2$). Larger hyperedge arity makes exact B&B heavier per prefix, making #302 the cleaner primary witness while #301 is a natural extension. | Secondary |
| **#757** | Every $(4,5)$-set $A \subset \mathbb{R}$ of size $n$ (every 4-element subset spans $\ge 5$ distinct pairwise differences) contains a Sidon subset of size $\ge c n$; determine optimal $c^*$. | **OPEN** | $\frac{8}{15} = 0.5333 \le c^* \le \frac{5}{9} = 0.5556$ (Ouahchi Dec 2026 lower bound; Oct 2026 11-point self-similar upper bound). | **MEDIUM:** Upper-bound improvement requires finding a finite $(4,5)$-set $A_0$ of size $m$ with Sidon number $\alpha_{\text{Sidon}}(A_0) / m < 5/9$ (e.g. $m \ge 11$, $\alpha \le 6$ gives $6/11 = 0.5454$, or $m=13, \alpha=7$ gives $7/13 = 0.5385$). High-dimensional continuous/integer Sidon geometry search. | Secondary |
| **#287** | If $1 = \sum_{i=1}^k \frac{1}{n_i}$ with $1 < n_1 < \dots < n_k$, must $\max_i (n_{i+1} - n_i) \ge 3$? (Equivalently, does any gap-$\le 2$ Egyptian decomposition of $1$ exist?) | **OPEN** | Falsifiable by a single finite witness; partial finite reductions via Kim–Sarnak + linear forms in logarithms restrict small denominators. | **MEDIUM (Falsifiable):** Any single counterexample immediately resolves #287 in Lean 4, but negative search up to finite $n_1$ only extends verified lower bounds without closing the problem. | Tertiary |
| **#23** | Can every triangle-free graph on $5n$ vertices be made bipartite by deleting at most $n^2$ edges? (Blow-up of $C_5$ achieves $n^2$.) | **OPEN** | General upper bound $\le 1.064\,n^2$ (Balogh–Clemen–Lidický flag algebras); exact $n^2$ conjectured. | **MEDIUM:** Counterexample search on small $5n$-vertex triangle-free graphs ($n \le 6$) is finite and Lean-checkable, while improving $1.064$ requires large semidefinite flag-algebra certificates. | Tertiary |
| **#155** | Let $F(N)$ be the max size of a Sidon subset of $\{1,\dots,N\}$. Is $F(N+k) \le F(N) + 1$ for every $k \ge 1$ and all sufficiently large $N$? | **OPEN** | $F(N) = N^{1/2} + O(N^{1/4})$ (Erdős–Turán / Singer); exact jump spacing remains open. | **LOW:** Asymptotic quantifier over all sufficiently large $N$ resists pure finite-witness proof. | Excluded (asymptotic) |
| **#792** | Let $f(n)$ be the largest integer such that every $n$-element set of integers contains a sum-free subset of size $\ge f(n)$. Determine the error term above $n/3$. | **OPEN** | $n/3 + c \log\log n \le f(n) \le n/3 + o(n)$ (Bedert; Eberhard–Green–Manners). | **LOW:** Asymptotic second-order growth rate above $n/3$; finite sets only test small-$n$ constants. | Excluded (asymptotic) |

---

## 2. Recently Resolved / Disproved Erdős Problems (Explicitly Excluded)

To avoid duplicating solved results, the following prominent problems were checked and **excluded** because they were solved/disproved prior to this run:

| # | Problem | Resolution Status (2025–2026) | Reason Excluded |
|---|---|---|---|
| **#1** | Distinct subset sums $a_1 < \dots < a_n \le N$ ($N \gg 2^n$) | Disproved / resolved in 2026 (Lean-verified) | No longer open |
| **#488** | Density of multiples of finite set $A$ in $[1, N]$ | Refuted 2025/2026 (Lean-verified) | No longer open |
| **#304** | Minimal $k$ for $a/b = \sum_{i=1}^k 1/n_i$ | Proved 2026 (Lean-verified) | No longer open |
| **#46** | Monochromatic $1 = \sum 1/n_i$ in finite colorings | Proved (Lean-verified) | No longer open |

---

## 3. Primary Target Selection & Mathematical Strategy: Erdős Problem #302

**Problem Statement (Erdős #302):**  
Let $f_{302}(N)$ be the maximum cardinality of a subset $A \subseteq \{1, \dots, N\}$ containing no three distinct integers $a < b < c$ with
$$\frac{1}{a} = \frac{1}{b} + \frac{1}{c} \iff a(b + c) = bc.$$
Every primitive solution ($\gcd(a,b,c)=1$) is parameterized by coprime integers $1 \le x < y$ as
$$(a, b, c) = (xy,\ x(x+y),\ y(x+y)).$$

**Why #302 Is Ideal for Pure-OM + Lean 4 + GB10 Tensor Core Verification:**
1. **Exact Disjoint Smooth-Coset Decomposition:** Fix any finite set of primes $P$ with $Q = \prod_{p \in P} p$ and rough-integer density $\rho_P = \frac{\varphi(Q)}{Q} = \prod_{p \in P}\left(1 - \frac{1}{p}\right)$. Every positive integer $n \in \{1,\dots,N\}$ factors uniquely as $n = u \cdot s$ where $\gcd(u, Q) = 1$ and $s \in S(P)$ ($P$-smooth). Hence $\{1,\dots,N\}$ partitions disjointly into cosets $C_u(N) = \{u \cdot s : s \in S_{\le \lfloor N/u \rfloor}\}$.
2. **Exact Telescoping Upper Bound:** Since $1/a = 1/b + 1/c$ is homogeneous under multiplication by $u$, any 302-free set $A \subseteq \{1,\dots,N\}$ omits at least $\tau_P(\lfloor N/u \rfloor)$ elements from $C_u(N)$, where $\tau_P(K) = |S_{\le K}| - \alpha_{302}(S_{\le K})$ is the minimum hitting set of the 3-uniform hypergraph of 302-triples in $S_{\le K}$. For ANY non-decreasing lower bound $b(K) \le \tau_P(K)$ ($b(0) = 0$) up to $K_{\max}$:
   $$\limsup_{N \to \infty} \frac{f_{302}(N)}{N} \le 1 - \frac{\varphi(Q)}{Q} \sum_{k=1}^{K_{\max}} \frac{b(k) - b(k-1)}{k}.$$
3. **Zero-Floating-Point Exact Certificates for Lean 4:**
   - For small/medium prefixes $S_{\le K}$, exact Branch-and-Bound with unit propagation proves exact hitting numbers $\tau_P(K) = r$ (and each minimal core $C_j \subseteq S_{\le K_j}$ with $\tau(C_j) = r_j$ is a tiny finite hypergraph).
   - For larger prefixes $S_{\le K}$, **integer-weighted weak-duality packing** of triples ($\text{RHS} = 1$) and dilated exact cores ($\text{RHS} = r_j$) produces an explicit integer weight vector $\{w_e\}$ and maximum vertex load $W = \max_v \sum_{e \ni v} w_e$, proving unconditionally that $\tau_P(K) \ge \left\lceil \frac{\sum_e w_e r_e}{W} \right\rceil$ by one line of integer double-counting.
4. **Exact Rational Comparison Against Both Baselines:**
   - **Classical published record (Wouter van Doorn):** $\frac{9}{10} = 0.900000$.
   - **Recent computer-assisted record:** $\frac{140803024}{163562355} \approx 0.860852266$.
   - Our collider targets breaking $\frac{9}{10}$ by a wide margin with a compact Lean-4-verifiable certificate AND pushing aggressively toward/below the `0.860852` frontier, while reporting the exact rational certificate $P_{\text{num}} / P_{\text{den}}$ honestly against both baselines.
5. **Exact `256 x 64 x 512` BF16-Exact Incidence/Packing Matrix for GB10:**
   - The 302-triple vertex-hyperedge incidence and dual-packing load verification maps directly onto an exact integer matrix multiplication $C = A \cdot B$ (`A: 256x64`, `B: 64x512`, BF16-exact entries) verifying exact vertex loads and core hitting constraints on live GB10 Tensor Cores (`@gb10-silicon`).
