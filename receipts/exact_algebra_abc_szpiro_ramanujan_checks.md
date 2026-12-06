# Exact-Algebra & Open-Oracle Verification Receipt — `abc_szpiro_ramanujan_satotate_collider`

All ABC-triple radical/quality inequalities, Mason–Stothers Wronskian & polynomial FLT bounds, Frey–Hellegouarch Szpiro discriminant identities, and first-principles Ramanujan $\tau(1\dots 16)$ / Hecke / mod-691 / Deligne / Sato–Tate checks are verified exclusively via open, zero-Wolfram oracles: standalone Lean 4.36.0 (`proofs/AbcSzpiroRamanujanLaw.lean`), pure seeded `OM-2` (`src/omsci_abc_szpiro_ramanujan.om`), and `omega-inspector` (`scan --strict --json`, `verify-capsule`).

## Certified Exact Algebraic Checks

| Check | Exact Statement | Open Oracle | Verdict |
|---|---|---|---|
| **ABC Triples & Quality** | Reyssat $2+3^{10}\cdot 109=23^5$ ($\operatorname{rad}=15{,}042$, $c^{50}>15042^{81} \implies q>1.62$), de Weger ($q>1.50$), $3+5^3=2^7$ ($q>1.40$), $1+2^3=3^2$ ($q>1.20$), infinite family $4^k \equiv 1 \pmod 3$ | Lean 4.36.0 + Pure-`OM-2` Stage 0 | **PASS** |
| **Mason–Stothers & Frey–Szpiro** | Wronskian invariance $A'B-AB'=C'B-CB'$; polynomial FLT $n \le 2$; universal $\Delta(E_{a,b}) = 16a^2b^2(a+b)^2$; Reyssat Szpiro $|\Delta| > \operatorname{rad}^6$ | Lean 4.36.0 + Pure-`OM-2` Stage 1 | **PASS** |
| **First-Principles $\tau(1\dots 16)$ & Hecke** | 3 squarings of Jacobi's cube series $(\prod(1-q^k)^3)^8 \implies \tau(1)=1,\dots,\tau(16)=987{,}136$; Hecke multiplicativity on $(2,3),(2,5),(2,7),(3,5),(3,4)$; prime-power recurrences for $4,8,9,16$ | Lean 4.36.0 + Pure-`OM-2` Stage 2 | **PASS** |
| **Mod-691 & Deligne / Sato–Tate** | $\tau(n) \equiv \sigma_{11}(n) \pmod{691}$ for all $n=1\dots 16$; strict Deligne bound $\tau(p)^2 < 4p^{11}$ for $p\in\{2,3,5,7,11,13\}$; 3-/3+ sign balance | Lean 4.36.0 + Pure-`OM-2` Stage 3 | **PASS** |
| **`omega-inspector` Gate** | `scan --strict --json` `CLEAN` (`reg_over=0`) on all 3 `.om` files; `verify-capsule` `rc=0, PASS` (`x0=0x1a7ea2980d2874d1`, `root=0x8ef300980312b35a`) | `omega-inspector` | **PASS** |
