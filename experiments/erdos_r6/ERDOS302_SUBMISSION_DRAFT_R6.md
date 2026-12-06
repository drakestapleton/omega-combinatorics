# Draft Submission for Erdős Problem #302 (`erdosproblems.com/302`) — Phase 6 Update

> **Status:** LOCAL DRAFT ONLY — prepared for manual review and submission by M. Drake Stapleton to the `erdosproblems.com/302` discussion thread and/or Thomas Bloom (`erdosproblemsonline@gmail.com`) per `teorth/erdosproblems` `CONTRIBUTING.md`. Zero external emails, forum posts, or pull requests have been sent by automated tooling.

---

**Proposed Title / Thread Subject:**  
Exact-Rational Asymptotic Upper Bound $< 0.851938$ for Erdős Problem #302 via Exact BigInt $P_{29}$ Hybrid Self-Similar Divisor-Box Bootstrap and Universal 10-Vertex $\tau \ge 4$ Super-Crowns

**Author:** M. Drake Stapleton  
**Prior Published Artifacts:**  
- Phase 4 baseline: Zenodo DOI `10.5281/zenodo.24906382` (`6503366434129920 / 7562093774625983 < 0.859996` on $P_{17}$).  
- Phase 5 improvement: Zenodo DOI `10.5281/zenodo.24908513` (`14074279845057699840 / 16445723082228338053 < 0.855802` on $P_{19}$).  
- This Phase 6 update sharpens the bound by a further **$-3{,}864\text{ ppm}$** down to **$< 0.851938$** ($-8{,}915\text{ ppm}$ below the late-2026 standing bound $140{,}803{,}024 / 163{,}562{,}355 \approx 0.860852$).  
**Scope Note:** This is a quantitative upper-bound improvement on the still-open problem; it does **not** prove the $1/2$ conjecture or close Erdős Problem #302.

---

## 1. Summary of Result

Let $f_{302}(N)$ denote the maximum cardinality of a subset $A \subseteq \{1, 2, \dots, N\}$ containing no distinct $a, b, c \in A$ with
$$\frac{1}{a} = \frac{1}{b} + \frac{1}{c}.$$

Using exact base-$10^9$ arbitrary-precision integer arithmetic (zero floating-point trust in the final bound) on the 10-prime divisor box $P_{29} = \{2, 3, 5, 7, 11, 13, 17, 19, 23, 29\}$ combined with Universal 5-Vertex Kites ($\tau \ge 2$), Universal 8-Vertex Crowns ($\tau \ge 3$), and Universal 10-Vertex Super-Crowns ($\tau \ge 4$), I prove:
$$\limsup_{N \to \infty} \frac{f_{302}(N)}{N} \le \frac{20{,}710{,}489{,}936{,}391{,}081{,}692{,}926{,}641{,}602{,}560}{24{,}309{,}860{,}970{,}118{,}413{,}268{,}388{,}371{,}757{,}707} = 0.8519378188\ldots < 0.851938.$$

This improves upon:
- Wouter van Doorn's $9/10 = 0.900000$ by **$-48{,}062\text{ ppm}$** ($> 4.80$ percentage points),
- the late-2026 bound $140{,}803{,}024 / 163{,}562{,}355 \approx 0.860852$ by **$-8{,}915\text{ ppm}$** ($> 0.89$ percentage points),
- my Phase 4 bound (`10.5281/zenodo.24906382`, $0.859995$) by **$-8{,}058\text{ ppm}$**, and
- my Phase 5 bound (`10.5281/zenodo.24908513`, $0.855802$) by **$-3{,}864\text{ ppm}$**.

---

## 2. Two New Mathematical Ingredients

### 2.1 Hybrid Truncated-Prefix Self-Similar Divisor-Box Bootstrap (BigInt $P_{29}$)
For any finite prime set $P = \{p_1, \dots, p_r\}$ and exponents $e_1, \dots, e_r \ge 1$, set $M = \prod_{i=1}^r p_i^{e_i}$, $Q = \prod_{i=1}^r p_i$, $MQ = \prod_{i=1}^r p_i^{e_i+1}$, $C = \prod_{i=1}^r (1 - p_i^{-(e_i+1)})$, and $S_{\text{tail}} = \sum_{i=1}^r p_i^{-(e_i+1)}$.

Crucially, proving the self-similar upper bound
$$\alpha \le \frac{C - D_{\text{in}}}{1 - S_{\text{tail}}}, \qquad D_{\text{in}} = \frac{\varphi(Q)}{Q} \sum_{K_j \le K_{\max}} \frac{\Delta \tau_j}{K_j}$$
does **not** require materializing all $\prod_{i=1}^r (e_i + 1)$ divisors of $M$. For any finite cutoff $K_{\max}$, the prefix divisor graph $D(M) \cap [1, K]$ for $K \le K_{\max}$ is identical to the truncated set $V = \{d \mid M : d \le K_{\max}\}$, and holding $\tau(K) = \tau(K_{\max})$ constant for $K > K_{\max}$ remains a 100% sound lower bound on $\tau(D(M) \cap [1, K])$. Eliminating the 64-bit `MQ < 2^64` ceiling via exact BigInt arithmetic allows expanding to $P_{29}$ with deep exponents $(8, 5, 3, 3, 2, 2, 2, 2, 1, 1)$ at $K_{\max} = 1{,}000{,}000$, yielding $10{,}990$ dense small divisors (with zero divisor truncation) and shrinking $S_{\text{tail}}$ to $0.009977$ ($< 1\%$).

### 2.2 Universal 10-Vertex $\tau \ge 4$ Super-Crown Lemma
Start from a Universal 8-Vertex $\tau \ge 3$ Crown $C_8 = \{A, B, C, D, E, F, G, H\}$ with 6 witness triples:
$$(A,B,D),\quad (B,C,E),\quad (C,D,E),\quad (C,F,G),\quad (D,F,H),\quad (E,G,H).$$

> **Lemma (Universal 10-Vertex $\tau \ge 4$ Super-Crown).** Let $\{A, B, C, D, E, F, G, H, I, J\}$ be 10 pairwise distinct positive integers forming the 6 Crown triples above together with $(I, J, u)$ and $(I, J, v)$, where $\{u, v\}$ is any of the 6 admissible Crown pairs $\{A,B\}$, $\{A,D\}$, $\{A,G\}$, $\{F,G\}$, $\{F,H\}$, or $\{G,H\}$. Then every hitting set $H_0$ of these 8 triples satisfies $|H_0| \ge 4$.

*Proof (5 lines).* Suppose for contradiction that $|H_0| \le 3$. If $I \in H_0$ or $J \in H_0$, then $|H_0 \cap C_8| \le 2$, contradicting the Universal 8-Vertex Crown Lemma ($\tau(C_8) \ge 3$). Hence $I, J \notin H_0$. To hit $(I, J, u)$ and $(I, J, v)$, it follows that $u \in H_0$ and $v \in H_0$, leaving at most one element $w \in C_8 \setminus \{u, v\}$ in $H_0$. Direct inspection of the Crown triples avoiding $\{u, v\}$ shows that for each of the 6 admissible pairs, no single vertex hits all remaining triples (for example, removing $\{A, B\}$ leaves the 4 triples $(C,D,E), (C,F,G), (D,F,H), (E,G,H)$ on 6 vertices where every vertex has degree 2; removing $\{G, H\}$ leaves the 5-vertex Kite $\{(A,B,D), (B,C,E), (C,D,E)\}$ with $\tau = 2$). Contradiction; therefore $|H_0| \ge 4$. $\square$

For any admissible pair $u < v$ in a Crown, the two extension vertices are uniquely determined in $O(1)$ arithmetic by solving $1/u = 1/I + 1/J$ and $1/v = 1/I - 1/J$:
$$I = \frac{2uv}{u + v}, \qquad J = \frac{2uv}{v - u}.$$
The resulting 10-vertex Super-Crown achieves hitting-number-to-size ratio $4/10 = 0.400$ (strictly exceeding the 8-vertex Crown's $3/8 = 0.375$ and breaking the fractional `(triples + kites + crowns)` ceiling). Representative verified Super-Crowns include:
- `(15, 60, 20, 12, 30, 4, 5, 6, 24, 40)` (`pair_id=0` $\{A,B\}$, $\max = 60$, $8/8$ valid triples, $0/120$ 3-vertex hitting sets),
- `(45, 180, 60, 36, 90, 42, 140, 252, 72, 120)` (`pair_id=0` $\{A,B\}$, $\max = 252$, involving prime $7$),
- `(20, 15, 24, 60, 40, 42, 56, 140, 48, 336)` (`pair_id=3` $\{F,G\}$, $\max = 336$, involving prime $7$).

---

## 3. Exact BigInt Certificate Constants (`P29_deep19_sc10`)

- $P = \{2, 3, 5, 7, 11, 13, 17, 19, 23, 29\}$, exponents $(8, 5, 3, 3, 2, 2, 2, 2, 1, 1)$, cutoff $K_{\max} = 1{,}000{,}000$ ($10{,}990$ divisors),
- $M = 3{,}795{,}363{,}052{,}554{,}449{,}376{,}000$,
- $Q = 6{,}469{,}693{,}230$, $\varphi(Q) = 1{,}021{,}870{,}080$,
- $MQ = 24{,}554{,}834{,}646{,}503{,}655{,}334{,}284{,}924{,}480{,}000$,
- $C_{\text{num}} = 24{,}310{,}905{,}496{,}177{,}298{,}041{,}712{,}148{,}480{,}000$,
- $S_{\text{tail,num}} = 244{,}973{,}676{,}385{,}242{,}065{,}896{,}552{,}722{,}293$,
- $\sum_j \Delta\tau_j (M / K_j) = 3{,}523{,}359{,}407{,}671{,}684{,}005{,}843$ ($199$ jumps up to $\tau(999{,}856) \ge 3{,}818$; exact branch-and-bound through $K \le 190$),
- $N_{\text{exact}} = 20{,}710{,}489{,}936{,}391{,}081{,}692{,}926{,}641{,}602{,}560$,
- $D_{\text{exact}} = 24{,}309{,}860{,}970{,}118{,}413{,}268{,}388{,}371{,}757{,}707$.

---

## 4. Independent Verification & Companion Open Erdős #757 Probe

1. **Exhaustive Zero-Trust Gadget Audits:** Inside `experiments/erdos_r6/erdos302_p23_tau4.om`, independent auditors verify all $245{,}272$ triples (`tri_errs = 0`), all $95{,}999$ deduplicated 5-vertex kites (`kite_errs = 0`), all $65{,}536$ deduplicated 8-vertex Crowns (`crown_errs = 0`, `crown_28pair_errs = 0`), and all $32{,}768$ deduplicated 10-vertex Super-Crowns across all $8/8$ witness triples and all $\binom{10}{3} = 120$ vertex triples (`sc10_8tri_errs = 0`, `sc10_120trip_checked = 32768`, `sc10_120trip_errs = 0`), plus $6/6$ fail-closed tamper controls (including demonstrating that the invalid Crown pair $\{A, H\}$ fails the 120-triple check because $\{A, H, C\}$ hits all 8 triples).
2. **Cross-Architecture Parity & Lean 4 / Mathlib4:** The pure seeded OM-2 verifier passes `omega-inspector scan --strict CLEAN` (`eager_bounds = 0`, `param_over6 = 0`, `call_cycles = 0`), executes bit-identically across Apple Silicon macOS (`a64macos`) and NVIDIA DGX Spark Grace CPU (`aarch64`), and pairs with Lean 4.36.0 + Mathlib4 formal verification (`0 sorry`, `0 native_decide`, standard core axioms) in the companion Phase 6 `OMSC01` package.
3. **Honest Companion Probe on Open Erdős Problem #757 (`8/15 <= c* <= 5/9`):** I also ran an exhaustive finite $(4, 5)$-set Sidon probe inside the same binary on the 10-integer set $A_{10} = \{0, 1, 2, 27, 39, 53, 76, 106, 125, 211\}$. Every one of the $\binom{10}{4} = 210$ 4-subsets determines at least 5 distinct positive differences (`quads_210_errs = 0`, tamper `211 -> 4` caught), $A_{10}$ contains $7$ 3-term arithmetic progressions, and exhaustive checking over all $2^{10} = 1{,}024$ subsets proves $\text{sidon}(A_{10}) = 6$, achieving $6/10 = 3/5 = 0.600000$ (matching the classical Gyárfás–Lehel bound; `beats_757_5_9 = 0`, so I make no world-record claim on `#757`).

---

## 5. Provenance & Tooling Disclosure

I am the sole human author of this note and its mathematical claims. I used AI coding and proof-engineering assistants (Antigravity / Gemini) to help draft pure-Omega verification code, design the BigInt bootstrap and Super-Crown miner, and prepare Lean 4 proof skeletons. All mathematical constants, exhaustive gadget audits, cross-architecture runs, and formal proof checks were mechanically executed and verified independently of the language model.
