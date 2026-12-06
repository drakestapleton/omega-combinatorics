# Exact-Algebra & Zero-Wolfram Open Verification Checks: `collatz_syracuse_steiner_cycle_collider`

- **Policy:** Zero Wolfram MCP (`wolfram-math` unused per standing open-oracle policy). All identities, exclusions, and negative controls are mechanically verified by open standalone oracles:
  1. **Lean 4.36.0** (zero Mathlib, `proofs/CollatzSyracuseSteinerLaw.lean`, `32` public theorems, `8` broken-model `neg_ctrl_*`, `0 sorry`, `0 native_decide`, `0` warnings, standard core axioms `[propext, Quot.sound]`).
  2. **Pure Seeded `OM-2` Verifier** (`src/omsci_collatz_syracuse_steiner.om`, `omega-inspector scan --strict --json`: `CLEAN`, `max_regs=14`, `reg_over=0`), reproducing bit-exact 672-byte `OMSC01` capsule across MacBook (`a64macos`), Spark (`aarch64`), and Pi 5 `hub` (`aarch64`).
  3. **`omega-inspector verify-capsule`** (`rc=0, PASS`, `omh08_x0=0x72c180f7464d3a23`, `root_digest=0x3efcd1c7b410d846`).

## Exact Algebraic Checks Verified

1. **Mod-4 Contracting Syracuse Branch (`collatz_mod4_1_strict_drop`):**
   - For all $n \ge 2$ with $n \equiv 1 \pmod{4}$, $3n+1 \equiv 4 \pmod{12}$ so $T^3(n) = (3n+1)/4 < n$.
   - Verified in Lean 4.36.0 over all $n \in \mathbb{N}$ and live in pure `OM-2`.
2. **Higher-Order 2-Adic Residue Drops (`collatz_mod16_3_four_step_drop`, `collatz_mod32_11_seven_step_drop`):**
   - $n \equiv 3 \pmod{16} \implies T_{\mathrm{comp}}^4(n) < n$ for all $n$.
   - $n \equiv 11 \pmod{32} \implies T_{\mathrm{comp}}^7(n) < n$ for all $n$.
3. **Exact 2-Adic Valuation Censuses (`mod16_odd_v2_census` + pure-`OM-2` mod-64):**
   - Mod 16 (8 odd residues $\{1,3,5,7,9,11,13,15\}$): $\sum v_2(3r+1) = 2+1+4+1+2+1+3+1 = 15$, and $3^8 = 6{,}561 < 2^{15} = 32{,}768$.
   - Mod 64 (32 odd residues): $\sum v_2(3r+1) = 63 = 2^6 - 1$, and $3^{32} = 1{,}853{,}020{,}188{,}851{,}841 < 2^{63} = 9{,}223{,}372{,}036{,}854{,}775{,}808$.
4. **Steiner 1-Circuit Cycle Equation & Exhaustive Exclusion (`steiner_rise_chain`, `steiner_circuit_eq`, `steiner_no_nontrivial_circuit_12x20`):**
   - Exact rise chain: $k$ consecutive rising steps from $n_0 = 2^k m - 1$ land at $3^k m - 1$.
   - Circuit closure after $h$ halvings: $(2^{k+h} - 3^k) m = 2^h - 1$.
   - Exhaustive check over $1 \le k \le 12, 1 \le h \le 20$: all $239/239$ non-trivial pairs $(k,h) \ne (1,1)$ excluded; unique trivial solution $(k,h,m)=(1,1,1)$.
5. **Bounded Trajectory Certification ($1 \le n \le 10{,}000$):**
   - Lean 4.36.0 (`collatz_verified_1_to_64`): exhaustive kernel check for $1 \le n \le 64$.
   - Pure `OM-2` live verifier (`verify_pillar1_bounded`): all $10{,}000$ integers reach $1$; $n=27$ takes $111$ steps (peak $9{,}232$); maximum stopping time $261$ at $n=6{,}171$; maximum peak $27{,}114{,}424$ at $n=9{,}663$.
6. **Broken-Model Negative Controls (`8/8` Lean 4.36.0 + `5/5` Pure-`OM-2`):**
   - `neg_ctrl_1_three_n_minus_1_cycle_5`: $3n-1$ cycle at $n=5$ (period 5) — REFUTED_AS_EXPECTED.
   - `neg_ctrl_2_three_n_minus_1_cycle_17`: $3n-1$ cycle at $n=17$ (period 18) — REFUTED_AS_EXPECTED.
   - `neg_ctrl_3_five_n_plus_1_cycle_13`: $5n+1$ cycle at $n=13$ (period 10) — REFUTED_AS_EXPECTED.
   - `neg_ctrl_4_five_n_plus_1_drift_expands`: $5^k > 4^k$ for all $k \ge 1$ — REFUTED_AS_EXPECTED.
   - `neg_ctrl_5_zero_fixed_point_not_1`: $T(0) = 0 \ne 1$ — REFUTED_AS_EXPECTED.
   - `neg_ctrl_6_steiner_trivial_solution_exists`: $(2^2 - 3^1) \cdot 1 = 2^1 - 1$ — REFUTED_AS_EXPECTED.
   - `neg_ctrl_7_mod4_3_syracuse_rises`: $n=3 \equiv 3 \pmod{4}$ rises to $5 > 3$ — REFUTED_AS_EXPECTED.
   - `neg_ctrl_8_insufficient_halvings_fails`: $3^k > 2^k$ for $L=k \ge 1$ — REFUTED_AS_EXPECTED.
