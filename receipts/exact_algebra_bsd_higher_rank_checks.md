# Exact-Algebra & Open-Oracle Verification Receipt — `bsd_higher_rank_regulator_collider`

All Weierstrass invariants, integral point memberships, finite-field point counts $\#E_5(\mathbb{F}_p)$, Hasse–Weil bounds, Mestre–Nagao negative-trace sums, 2-torsion roots, and $5 \times 5$ $\mathbb{F}_2$ 2-descent rank certifications for $E_5 : y^2 + y = x^3 - 79x + 342$ are verified exclusively via open, zero-Wolfram oracles: standalone Lean 4.36.0 (`proofs/BsdHigherRankLaw.lean`), pure seeded `OM-2` (`src/omsci_bsd_higher_rank.om`), and `omega-inspector` (`scan --strict --json`, `verify-capsule`).

## Certified Exact Algebraic Checks

| Check | Exact Statement | Open Oracle | Verdict |
|---|---|---|---|
| **Weierstrass Discriminant** | $\Delta(E_5) = -8(-158)^3 - 27(1369)^2 = -19{,}047{,}851 \ne 0$ (non-singular) | Lean 4.36.0 + Pure-`OM-2` Stage 0 | **PASS** |
| **Integral Points** | $P_1=(-10,11)$, $P_2=(-8,21)$, $P_3=(-7,23)$, $P_4=(-6,24)$, $P_5=(-3,23)$ + 5 extra points $(0,18),(3,11),(4,9),(5,8),(7,11)$ satisfy $y^2+y=x^3-79x+342$ | Lean 4.36.0 + Pure-`OM-2` Stage 0 | **PASS** |
| **Trivial Torsion** | Good reduction at $p=2,3$ with $\#E_5(\mathbb{F}_2) = 5$, $\#E_5(\mathbb{F}_3) = 7$, $\gcd(5,7) = 1 \implies E_5(\mathbb{Q})_{\text{tors}} = \{O\}$ | Lean 4.36.0 + Pure-`OM-2` Stage 1 | **PASS** |
| **Hasse–Weil & Mestre–Nagao** | Across all 15 primes $p \le 47$: $p \nmid \Delta$, $a_p^2 \le 4p$, every $a_p < 0$, and $\sum_{p \le 47} (-a_p) = 92$ | Lean 4.36.0 + Pure-`OM-2` Stage 1 | **PASS** |
| **Finite-Field 2-Descent ($\mathbb{F}_2$-Rank 5)** | Split primes $(p,e) \in \{(11,9),(17,5),(19,4),(23,3),(37,0)\}$ satisfy $4e^3 - 316e + 1369 \equiv 0 \pmod p$; Legendre matrix $M \in \operatorname{GL}_5(\mathbb{F}_2)$ has $M v \ne 0$ for all 31 non-zero $v \in \mathbb{F}_2^5$ and explicit two-sided inverse $M M^{-1} = M^{-1} M = I_5$ | Lean 4.36.0 + Pure-`OM-2` Stage 2 | **PASS** |
| **`omega-inspector` Gate** | `scan --strict --json` `CLEAN` (`reg_over=0`) on all 3 `.om` files; `verify-capsule` `rc=0, PASS` (`x0=0x305ead58748fe8ff`, `root=0x8d64b0e4125877a4`) | `omega-inspector` | **PASS** |
