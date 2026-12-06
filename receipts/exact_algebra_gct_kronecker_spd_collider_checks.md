---
title: "Open Exact-Algebra Verification Receipt — GCT Kronecker/Plethysm Obstructions, Shifted Partial Derivatives, and Mignon-Ressayre / Grenet Bounds"
paper_stem: "gct_kronecker_spd_collider"
oracle_stack: "100% open zero-Wolfram: Lean 4.36.0 / 4.32.2 + pure-OM-2 (omsci_gct_kronecker_spd.om) + omega-inspector"
status: "PASS"
---

# Open Exact-Algebra Verification Receipt (`gct_kronecker_spd_collider`)

All integer character tables, Kronecker multiplicities, binomial dimensions, and determinantal complexity bounds below are verified with 100% open, zero-Wolfram oracles (`proofs/GctKroneckerSpdLaw.lean` in Lean `4.36.0` & `4.32.2`, plus 3-node bit-exact pure-`OM-2` `src/omsci_gct_kronecker_spd.om`).

## 1. Exact $S_3$ and $S_4$ Kronecker Tensors & Rectangular Plethysm Separation
- **$S_3$ (`27` triples, $|S_3| = 6$):** Exact Frobenius character inner product $g(\lambda, \mu, \nu) \in \mathbb{Z}_{\ge 0}$, total multiplicity sum $= 11$, exact $S_3$-symmetry, conjugate invariance, trivial/sign deltas, and $g((2,1),(2,1),(2,1)) = 1$.
- **$S_4$ (`125` triples, $|S_4| = 24$):** Exact Frobenius character inner product $g(\lambda, \mu, \nu) \in \mathbb{Z}_{\ge 0}$, total multiplicity sum $= 43$, exact $S_3$-symmetry, conjugate invariance.
- **Rectangular Kronecker vs. Plethysm Separation at $(2,2) \vdash 4$:**
  - $g(\lambda, (2,2), (2,2)) = (1, 0, 1, 0, 1)$ for $\lambda \in \{(4),(3,1),(2,2),(2,1,1),(1^4)\}$.
  - Symmetric plethysm $S^2(S^2) = (4) \oplus (2,2)$ has multiplicity $(1, 0, 1, 0, 0)$, strictly separating at $(1^4)$.

## 2. Exact SPD & Unshifted PD Dimension Checks
- Unshifted partial-derivative dimension for both $\mathrm{det}_n$ and $\mathrm{perm}_n$: $\binom{n}{k}^2$ (for $k=1, n=1..8$: $\sum_{n=1}^8 n^2 = 204$; for $k=2$: $n=3 \implies 9$, $n=4 \implies 36$).
- Exact $n=2$ SPD separation: $\binom{4+1}{2} = 10 > 8 = 2 \cdot 4$ (single product term ceiling).

## 3. Exact Mignon–Ressayre vs. Grenet Determinantal Complexity Table
- Verified $n^2 \le 2(2^n - 1)$ universally for all $n \ge 1$ in Lean 4 and explicitly for $n=1..12$ in pure-`OM-2` (at $n=12$: $144 \le 8190$).
- Verified strict separation $2n < n^2$ universally for all $n \ge 3$ in Lean 4 and explicitly for $n=3..20$ in pure-`OM-2`.
- Concrete values: $(n=2: \mathrm{MR}=2, \mathrm{Grenet}=3)$, $(n=3: \mathrm{MR}=5, \mathrm{Grenet}=7)$, $(n=4: \mathrm{MR}=8, \mathrm{Grenet}=15)$, $(n=5: \mathrm{MR}=13, \mathrm{Grenet}=31)$.
