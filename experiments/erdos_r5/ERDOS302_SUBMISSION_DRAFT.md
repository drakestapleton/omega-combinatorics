# Draft Submission for Erdős Problem #302 (`erdosproblems.com/302`)

> **Status:** LOCAL DRAFT ONLY — prepared for manual review and submission by M. Drake Stapleton to the `erdosproblems.com/302` discussion thread and/or Thomas Bloom (`erdosproblemsonline@gmail.com`) per `teorth/erdosproblems` `CONTRIBUTING.md`. Zero external emails, forum posts, or pull requests have been sent by automated tooling.

---

**Proposed Title / Thread Subject:**  
Exact-Rational Asymptotic Upper Bound $14{,}074{,}279{,}845{,}057{,}699{,}840 / 16{,}445{,}723{,}082{,}228{,}338{,}053 < 0.855802$ for Erdős Problem #302 via Self-Similar Divisor-Box Bootstrap and Universal 8-Vertex $\tau \ge 3$ Crowns

**Author:** M. Drake Stapleton  
**Related Published Artifact (Phase 4 Baseline):** Zenodo DOI `10.5281/zenodo.24906382` (proved `6503366434129920 / 7562093774625983 < 0.859996` on $P_{17}$; this Phase 5 follow-up sharpens that bound by a further $-4{,}194\text{ ppm}$ to $< 0.855802$).  
**Scope Note:** This is a quantitative upper-bound improvement on the still-open problem; it does **not** prove the $1/2$ conjecture or close Erdős Problem #302.

---

## 1. Summary of Result

Let $f_{302}(N)$ denote the maximum cardinality of a subset $A \subseteq \{1, 2, \dots, N\}$ containing no distinct $a, b, c \in A$ with
$$\frac{1}{a} = \frac{1}{b} + \frac{1}{c}.$$

Previous published upper bounds on $\limsup_{N\to\infty} f_{302}(N)/N$ include Wouter van Doorn's $9/10 = 0.900000$, the late-2026 fractional-packing bound $140{,}803{,}024 / 163{,}562{,}355 \approx 0.860852$, and my Phase 4 published bound $6{,}503{,}366{,}434{,}129{,}920 / 7{,}562{,}093{,}774{,}625{,}983 \approx 0.859995$ (Zenodo `10.5281/zenodo.24906382`).

I prove the sharper exact-rational asymptotic upper bound:
$$\limsup_{N \to \infty} \frac{f_{302}(N)}{N} \le \frac{14{,}074{,}279{,}845{,}057{,}699{,}840}{16{,}445{,}723{,}082{,}228{,}338{,}053} = 0.8558018257\ldots < 0.855802.$$

This improves upon:
- van Doorn's $9/10$ by **$-44{,}198\text{ ppm}$** ($> 4.42$ percentage points),
- the late-2026 $140{,}803{,}024 / 163{,}562{,}355$ bound by **$-5{,}051\text{ ppm}$** ($> 0.505$ percentage points), and
- my Phase 4 Zenodo `10.5281/zenodo.24906382` bound by **$-4{,}194\text{ ppm}$**.

---

## 2. Proof Method

The proof combines three elementary, machine-checkable ingredients with zero floating-point trust in the final bound:

### 2.1 Self-Similar Divisor-Box Bootstrap Theorem
Fix a finite prime set $P = \{p_1, \dots, p_r\}$ and exponents $e_1, \dots, e_r \ge 1$. Let
$$M = \prod_{i=1}^{r} p_i^{e_i}, \qquad Q = \prod_{i=1}^{r} p_i, \qquad MQ = \prod_{i=1}^{r} p_i^{e_i+1}.$$
Partition $\{1, \dots, N\}$ into:
1. The **in-box set** $\mathcal{I} = \{m \cdot d : \gcd(m, Q) = 1,\; d \mid M\}$, which has exact asymptotic density $C = \prod_{i=1}^r (1 - p_i^{-(e_i+1)})$ and decomposes into disjoint scaled copies $m \cdot D(M)$ of the finite divisor graph $D(M)$, where $1/(ma) = 1/(mb) + 1/(mc) \iff 1/a = 1/b + 1/c$.
2. The **tail set** $\mathcal{T} = \bigcup_{i=1}^{r} p_i^{e_i+1}\mathbb{N}$. For each $i$, the rescaled map $n \mapsto p_i^{e_i+1} n$ preserves unit-fraction triples, so any valid subset $A$ satisfies $|A \cap p_i^{e_i+1}\mathbb{N} \cap [1, N]| \le f_{302}(\lfloor N / p_i^{e_i+1} \rfloor)$.

Let $\tau(K)$ be any certified lower bound on the minimum hitting number of all unit-fraction triples inside $D(M) \cap [1, K]$, with strictly increasing jumps $\Delta\tau_j = \tau(K_j) - \tau(K_{j-1}) > 0$. By Abel summation over all $m \le N/K_j$ with $\gcd(m, Q) = 1$, every valid subset $A$ must omit at least asymptotic density
$$D_{\text{in}} = \frac{\varphi(Q)}{Q} \sum_{j} \frac{\Delta\tau_j}{K_j}$$
from the in-box region $\mathcal{I}$. Applying the union bound on $\mathcal{T}$ with $S_{\text{tail}} = \sum_{i=1}^r p_i^{-(e_i+1)}$ yields the self-similar recursion
$$\alpha \le (C - D_{\text{in}}) + S_{\text{tail}}\,\alpha \implies \alpha \le \frac{C - D_{\text{in}}}{1 - S_{\text{tail}}} = \frac{N_{\text{exact}}}{D_{\text{exact}}},$$
where both numerator and denominator reduce to exact integers:
$$N_{\text{raw}} = \prod_{i=1}^{r}(p_i^{e_i+1} - 1) - \varphi(Q)\sum_{j} \Delta\tau_j \frac{M}{K_j}, \qquad D_{\text{raw}} = MQ - \sum_{i=1}^{r} \frac{MQ}{p_i^{e_i+1}}.$$

### 2.2 Universal $\tau \ge 2$ Kites and Universal 8-Vertex $\tau \ge 3$ Crowns
To strengthen the LP-dual packing lower bounds $\tau(K)$ beyond 3-uniform triples (which suffer a $1/3$ integrality ceiling) and 5-vertex kites ($\tau \ge 2$), I introduce the **Universal 8-Vertex $\tau \ge 3$ Crown Lemma**:

> **Lemma (Universal 8-Vertex $\tau \ge 3$ Crown).** Let $\{A, B, C, D, E, F, G, H\}$ be 8 pairwise distinct positive integers forming 6 valid unit-fraction triples:
> $$(A,B,D),\quad (B,C,E),\quad (C,D,E),\quad (C,F,G),\quad (D,F,H),\quad (E,G,H).$$
> Then every hitting set $H_0$ of these 6 triples satisfies $|H_0| \ge 3$.

*Proof (4 lines).* Suppose for contradiction that $|H_0| \le 2$, say $H_0 = \{x, y\}$. Because $(A,B,D)$ and $(E,G,H)$ are vertex-disjoint, one element lies in $\{A,B,D\}$ (say $x$) and the other in $\{E,G,H\}$ (say $y$). Consequently $C, F \notin H_0$. To hit $(C,F,G)$ it follows that $y = G$, so $E, H \notin H_0$. To hit $(B,C,E)$ one must have $x = B$, and to hit $(D,F,H)$ one must have $x = D$, contradicting $B \neq D$. $\square$

Notably, on an 8-vertex Crown the optimal fractional packing using triples ($\text{rhs}=1$) and 5-vertex kites ($\text{rhs}=2$) alone is bounded above by $8/3 \approx 2.667$, whereas the Crown inequality certifies $\tau \ge 3$ directly ($+12.5\%$ integrality-gap gain). Representative multi-prime Crowns verified in $D(M)$ include:
- $\{2, 3, 4, 6, 12, 5, 20, 30\}$ ($\max = 30$),
- $\{14, 21, 28, 42, 84, 24, 168, 56\}$ ($\max = 168$, involving prime $7$),
- $\{105, 140, 84, 60, 210, 132, 231, 110\}$ ($\max = 231$, involving primes $7, 11$).

### 2.3 Exact Instantiation on $P_{19,27,35}$
Taking $P = \{2, 3, 5, 7, 11, 13, 17, 19\}$ with exponents $(7, 5, 2, 2, 1, 1, 1, 1)$ gives:
- $M = 2^7 \cdot 3^5 \cdot 5^2 \cdot 7^2 \cdot 11 \cdot 13 \cdot 17 \cdot 19 = 1{,}759{,}911{,}753{,}600$ ($6{,}912$ divisors),
- $Q = 9{,}699{,}690$, $\varphi(Q) = 1{,}658{,}880$,
- $MQ = 17{,}070{,}598{,}437{,}276{,}384{,}000 < 2^{64}$ (every constant fits exactly in a single unsigned 64-bit integer with zero overflow),
- $438{,}538$ unit-fraction triples, $131{,}072$ deduplicated 5-vertex kites ($\tau \ge 2$), and $65{,}536$ deduplicated Universal 8-Vertex Crowns ($\tau \ge 3$),
- Exact branch-and-bound hitting numbers through $K \le 189$ combined with integer-load multi-gadget LP-dual packing through $K = M$ yielding $196$ certified prefix jumps up to $\tau(M) \ge 2{,}451$ and $\sum_j \Delta\tau_j (M/K_j) = 1{,}435{,}296{,}493{,}182$:
  - $C_{\text{num}} = 16{,}455{,}264{,}491{,}667{,}456{,}000$,
  - $S_{\text{tail,num}} = 624{,}875{,}355{,}048{,}045{,}947$,
  - $N_{\text{exact}} = 14{,}074{,}279{,}845{,}057{,}699{,}840$,
  - $D_{\text{exact}} = 16{,}445{,}723{,}082{,}228{,}338{,}053$ ($\gcd = 1$).

*(Even on the smaller Phase 4 box $P_{17}$ with $2{,}520$ divisors, adding Universal 8-Vertex Crowns and the sharpened multi-gadget dual schedule immediately improves the bound from $0.859995$ to $6{,}490{,}008{,}349{,}194{,}240 / 7{,}562{,}093{,}774{,}625{,}983 = 0.858229$, a $-1{,}766\text{ ppm}$ improvement on identical divisor support.)*

---

## 3. Independent Verification & Reproducibility

1. **Zero-Trust Exhaustive Gadget Audits:** An independent auditor inside `experiments/erdos_r5/erdos302_p19_tau3.om` verifies every single one of the $438{,}538$ triples (`tri_audit_errs = 0`), every single one of the $131{,}072$ kites by exhaustive single-vertex removal (`kite_audit_errs = 0`), and every single one of the $65{,}536$ Crowns by checking all $6/6$ witness triples and exhaustively testing all $\binom{8}{2} = 28$ vertex pairs (`crown_audit_errs = 0`, `crown_tau3_28pair_errs = 0`), plus $5/5$ fail-closed tamper negative controls (including collapsing $F \to A$ in a Crown so $\{A, E\}$ hits all 6 triples).
2. **Cross-Architecture Bit-Exact Parity:** The self-contained pure seeded OM-2 verifier (`experiments/erdos_r5/erdos302_p19_tau3.om`, `omega-inspector scan --strict CLEAN`) compiles and executes bit-identically across Apple Silicon macOS (`a64macos`) and NVIDIA DGX Spark Grace CPU (`aarch64`).
3. **Lean 4 / Mathlib4 Formalization:** The Self-Similar Divisor-Box Bootstrap Theorem, the Universal 5-Vertex Kite Lemma, the Universal 8-Vertex $\tau \ge 3$ Crown Lemma, and the exact rational arithmetic inequality $14{,}074{,}279{,}845{,}057{,}699{,}840 / 16{,}445{,}723{,}082{,}228{,}338{,}053 < 140{,}803{,}024 / 163{,}562{,}355$ are formalized in Lean 4 / Mathlib4 (`0 sorry`, `0 native_decide`, standard core axioms) in the companion Phase 5 `OMSC01` proof package.

---

## 4. Honest Note on Erdős Problem #301

I also tested whether the same Self-Similar Divisor-Box Bootstrap with $k \in \{2, 3\}$ unit-fraction hyperedges ($1/a = 1/b + 1/c$ and $1/a = 1/b + 1/c + 1/d$) beats the standing upper bound $0.787738$ on Erdős Problem #301 (which forbids arbitrary-length sums $1/a = \sum_{i=1}^k 1/b_i$ for all $k \ge 2$). On $M = 720{,}720$ ($240$ divisors, $2{,}147$ triples, $45{,}061$ quads), $k \in \{2, 3\}$ packing yields $16{,}391{,}744{,}640 / 18{,}550{,}906{,}861 \approx 0.883608$, which does **not** beat $0.787738$ (`beats_301 = 0`). Beating `#301`'s standing bound requires arbitrary-$k$ subset-sum cuts rather than fixed-$k \le 3$ gadgets; I therefore make no claim on `#301`.

---

## 5. Provenance & Tooling Disclosure

I am the sole human author of this note and its mathematical claims. I used AI coding and proof-engineering assistants (Antigravity / Gemini) to help draft pure-Omega verification code, optimize multi-gadget LP-dual packing schedules, and prepare Lean 4 proof skeletons. All mathematical constants, gadget audits, cross-architecture runs, and formal proof checks were mechanically executed and verified independently of the language model.
