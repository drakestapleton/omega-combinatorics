# Paper #30 Verification Receipts (`sp_cancellation_t3_quantum_sorting`)

- **DOI:** `10.5281/zenodo.24672071` (`https://zenodo.org/records/24672071`, HTTP 200)
- **Capsule:** `paper/sp_cancellation_t3_quantum_sorting.omp` (`672 B`, `x0=0xab7d5700d699aba4`, `root=0x3e0af2d78452e73c`)
- **Cross-Arch SHA-256 (Apple Silicon `a64macos` == DGX Spark `aarch64`):** `91b488c6ab39b9241ae4d96c4ee73f863ce07e321517c028e1fb97b26876410b`
- **Lean 4.36.0 (`proofs/SeriesParallelCancellationT3QuantumSorting.lean`):** `16/16` headline theorems PASS (`0 sorry`, `0 native_decide`, standard core axioms `[propext, Classical.choice, Quot.sound]`, `4/4` broken-model controls refuted).
- **Pillar I (Exhaustive Pure-`OM-2` $\Lambda_\Phi(P) \le 2$ Census Through $n=8$):**
  - `n=2`: `1` (`SP=1`, `nonSP=0`, `viol=0`, `max=1/1`)
  - `n=3`: `6` (`SP=6`, `nonSP=0`, `viol=0`, `max=2/1`)
  - `n=4`: `39` (`SP=34`, `nonSP=5`, `viol=0`, `max=2/1`, `max_nonSP=3/2`)
  - `n=5`: `356` (`SP=222`, `nonSP=134`, `viol=0`, `max=2/1`, `max_nonSP=7/4`)
  - `n=6`: `4,823` (`SP=1,708`, `nonSP=3,115`, `viol=0`, `max=2/1`, `max_nonSP=9/5`)
  - `n=7`: `96,427` (`SP=15,243`, `nonSP=81,184`, `viol=0`, `max=2/1`, `max_nonSP=9/5`)
  - `n=8`: `2,800,471` (`SP=154,930`, `nonSP=2,645,541`, `viol=0`, `max=2/1`, `max_nonSP=29/16 = 1.8125 < 2`)
  - Total: `2,902,123` non-chain posets (`172,144` SP, `2,729,979` non-SP), `0` violations.
- **Pillar II (Exact-Integer Gram+Gershgorin $T=3$ Certificates, Batch Insertion, & Adversary Equality):**
  - `T=3, N=32` ($C_{31}\oplus C_1$, $D=10^{12}$): `min(p0)=31,239,151,148 > 0`, `sum(p0)-D=0`, `max_e1=max_e2=max_ef=0`, `2,048/2,048` strictly diagonally dominant rows (`min_margin=107,450,271` at 450 iters / `167,616,219` at 600 iters) -> exact rational $c^* \le 3/5 = 0.6000$.
  - `T=3, N=40` ($C_{39}\oplus C_1$, $D=4\times 10^{12}$): `min(p0)=99,953,676,940 > 0`, `sum(p0)-D=0`, `max_e1=max_e2=max_ef=0`, `3,200/3,200` strictly diagonally dominant rows (`min_margin=55,247,964`) -> $c^* \le 3/\log_2 40 < 0.564$, monolithic $Q_E(A_{40}) \le 109 < 160 < \log_2(40!)$.
  - Batch 2-Element Insertion ($C_k\oplus A_2$ at $T=3$): `k=2 (e=12)`, `k=3 (e=20)`, `k=4 (e=30)` FEASIBLE (`e0=0, ef=1e-6`); `k=5 (e=42)` INFEASIBLE -> $Q_E(A_6) \le Q_E(A_4) + Q_E(C_4\oplus A_2) = 4 + 3 = 7 < \log_2 720 < 10$.
  - Exact Dual Adversary SDP: `0.5*ADV+ = 0.5*ADV+-` on $A_3$ (`1.1937`), $C_5\oplus C_1$ (`1.1180`), $A_4$ (`2.0031`), and $C_4\oplus A_2$ (`2.0960 > 2`, locking exact $Q_E(C_4\oplus A_2) = 3$).

```yaml
audit_metadata:
  lean_version: "4.36.0"
  sorry_count: 0
  native_decide_count: 0
  axioms: [propext, Classical.choice, Quot.sound]
  broken_model_controls:
    - { name: "broken_control_pointwise_fails_n5", refuted: true }
    - { name: "broken_control_classical_1q_fails_n3", refuted: true }
    - { name: "broken_control_nonsp_margin_n8", refuted: true }
    - { name: "broken_control_batch_a6_beats_sequential", refuted: true }
```
