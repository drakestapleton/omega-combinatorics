# Exact-Algebra & Outward-Rounded Interval Verification Receipt — `yang_mills_multi_scale_rg_transfer_collider`

- **Oracles:** Zero-Wolfram open verification stack:
  1. Standalone zero-Mathlib Lean 4.36.0 (`proofs/YangMillsMultiScaleRgTransferLaw.lean`, `30` theorems, `8` `neg_ctrl_*`, `0 sorry`, `0 native_decide`, standard core axioms only).
  2. Pure seeded `OM-2` outward-rounded verifier (`src/omsci_yang_mills_rg_transfer.om`, `omega-inspector scan --strict --json`: `CLEAN`, `max_regs=11`, `reg_over=0`).
  3. `omega-inspector verify-capsule` on `paper/yang_mills_multi_scale_rg_transfer_collider.omp` (`rc=0, PASS`, `omh08_x0=0x0b9f297daae3f15a`, `root_digest=0x47eaec5e8ca457d9`).
- **Date:** 2026-12-01

## 1. Iterated $2^4$-Blocking Reflection-Positive Decimation Trajectories
- Exact identity `rgDecimate k u = u^(4^k)` (`rg_decimate_eq_pow_four_pow`), area scaling `(2^k)^2 = 4^k` (`rg_area_scaling_exact`), strict contraction `rgDecimate (k+1) u < rgDecimate k u` for all $0 < u < 1$.
- Finite-step entry into optimal-weight ($a^* = 1/6$, $e^{1/6} < 1182/1000$) Kotecký–Preiss basin (zero-axiom Lean `decide` + outward-rounded `OM-2`):
  - $SU(2)$ $\beta = 2.30$ ($u_0 \le 48/100$): $k = 1 \implies 48^4 / 100^4 < 54/1000$ closes `kpSumLt`.
  - $SU(3)$ crossover ($u_0 \le 65/100$): $k = 2 \implies 65^{16} / 100^{16} < 11/10000$ closes `kpSumLt`.
  - Deep weak-side ($u_0 = 9/10$): $k = 3 \implies 9^{64} / 10^{64} < 12/10000$ closes `kpSumLt`.

## 2. Scale-Invariant Transfer-Matrix Spectral-Gap Persistence & Center-Vortex Area Law
- Exact blocked 2-point identity `transferCorr (blockSpectrum b spec) t = transferCorr spec (b * t)` (`blocked_transfer_corr_eq`) and spectral-gap persistence $\lambda_k^b \le q^b$ (`blocked_transfer_spectral_gap_persists`).
- Center-vortex free-energy lower bound $F_{\text{vortex}}(A) = A \delta > 0$ (`center_vortex_free_energy_area_law_pos`, monotone in $A$, $4^k$ blocking scaling).

## 3. 5-Operator IR Open-Ball Contraction Stability & Broken-Model Controls
- `alphaML1000 60 2 2 2 2 = 906 < 1000` (`ir_5op_open_ball_contraction`, `ir_5op_open_ball_corner_exact`).
- Crossover negative control (`neg_ctrl_large_nonplaquette_breaks_5op_ball`): Check #10 couplings `(1635, 28, 128, 16, 87)` yield `alphaML1000 > 27000 > 1000`.
