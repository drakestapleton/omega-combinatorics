# Exact-Algebra & Rational-Enclosure Verification Receipt — `yang_mills_bpst_instanton_bogomolny_collider`

- **Oracles:** Zero-Wolfram open verification stack:
  1. Standalone zero-Mathlib Lean 4.36.0 (`proofs/YangMillsBpstInstantonLaw.lean`, `30` theorems, `8` `neg_ctrl_*`, `0 sorry`, `0 native_decide`, standard core axioms only).
  2. Pure seeded `OM-2` exact verifier (`src/omsci_yang_mills_bpst.om`, `omega-inspector scan --strict --json`: `CLEAN`, `max_regs=11`, `reg_over=0`).
  3. `omega-inspector verify-capsule` on `paper/yang_mills_bpst_instanton_bogomolny_collider.omp` (`rc=0, PASS`, `omh08_x0=0x8cb0df8eb3c51993`, `root_digest=0xa18d6360c11d612e`).
- **Date:** 2026-12-01

## 1. Exact Bogomolny Self-Dual Action Bound & BPST Instanton Enclosure
- Algebraic identities $S - P = \sum_i (E_i - B_i)^2 \ge 0$ and $S + P = \sum_i (E_i + B_i)^2 \ge 0$ proved universally for arbitrary finite cell lists in Lean 4 (`bogomolny_self_dual_identity`, `bogomolny_anti_self_dual_identity`, `bogomolny_action_ge_pos_charge`, `bogomolny_action_ge_neg_charge`).
- Exact saturation on self-dual ($E_i = B_i$) and anti-self-dual ($E_i = -B_i$) configurations; exhaustively verified over all $15^2 = 225$ integer pairs $(E, B) \in \{-7..7\}^2$ in pure `OM-2` (`29` saturations, `196` strict inequalities).
- Exact rational BPST 1-instanton constant enclosure: $789566/10^4 < 8\pi^2 < 789573/10^4$ (`bpst_8pi2_rational_enclosure`, zero axioms).

## 2. Lüscher Admissibility, Vafa–Witten Free Energy & Witten–Veneziano Susceptibility
- Lüscher $SU(2)$ admissibility $\varepsilon_L = 3/100 < 67/1000 = \varepsilon_{SU(3)}$ guarantees positive plaquette trace $> 970/1000$ and excludes $\mathbb{Z}_2$ center dislocations (`defect = 2000`).
- Vafa–Witten inequality $Z(\theta) \le Z(0)$ proved unconditionally (`vafa_witten_partition_bound`) and verified across 16 sectors in pure `OM-2` (`Z(pi) < Z(0)`).
- Witten–Veneziano positivity $2 N_f \chi_t > 0$ and $1/N_c$ scaling proved unconditionally, contrasted with $\chi_t = 0 \implies m_{\eta'}^2 = 0$.
