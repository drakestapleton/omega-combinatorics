# Open Exact-Algebra Verification Receipt — 4D $SU(2)$ Closed-Surface Polymer Contraction (`yang_mills_4d_closed_surface_canyon_breakthrough`)

**Oracle Policy:** 100% open zero-Wolfram verification via standalone zero-Mathlib Lean 4.36.0 (`proofs/YangMillsClosedSurfaceCanyonLaw.lean`), `omega-inspector` (`scan --strict`, `verify-capsule`), and 3-node bit-exact CPU-only pure seeded `OM-2` (`src/omsci_yang_mills_closed_surface.om`).

1. **Exact 4D Hypercubic Closed-Surface Topology:**
   - Open-link conservation: $4 + 2 n_1 = 2 n_3 + 4 n_4 \implies n_1 + 2 = n_3 + 2 n_4$, $n_3 + 2 n_4 \ge 2$, and $3 n_1 + 4 \le 2 A$ (proved unconditionally in Lean 4 + exhaustively verified in `OM-2` across $(n_1,n_3,n_4) \in \{0..12\}^3$).
   - Area gap & exact counts containing root plaquette $p_0$: $c_4(1..5) = 0$, $c_4(6) = 4$, $c_4(7..9) = 0$, $c_4(10) = 60$, $c_4(11) = 66$, $c_4(12) = 180 + 240 = 420$.
   - Overcount removal vs Paper #85 (`4 * 5^A`): $15{,}625\times$ at $A = 6$ ($4$ vs $62{,}500$) and $> 651{,}041\times$ at $A = 10$ ($60$ vs $39{,}062{,}500$).
2. **Outward-Rounded Exact Rational $SU(2)$ Modified Bessel Ratios (`K = 6` + geometric tail):**
   - $u_{1/2}(67/100) < 16446/100000 < 67/400$
   - $u_{1/2}(72/100) < 17624/100000 < 72/400$
   - $u_{1/2}(79/100) < 19256/100000 < 79/400$
3. **3-Tier Closed-Surface Kotecký–Preiss Closure & Mass-Gap Lower Bounds:**
   - **Tier A (`5^{A-2}` tail):** $\beta_{\mathrm{DS}} = 0.67$, $a = 35/1000$, $r = 0.85166 < 1$, $S_{\mathrm{KP}} = 0.033935 < 0.0350$, $\Delta_G(0.67) > 7.00$ (`1.91x` #85, `3.72x` T4).
   - **Tier B (`5^{A-3}` tail):** $\beta_{\mathrm{DS}} = 0.72$, $a = 23/1000$, $r = 0.90173 < 1$, $S_{\mathrm{KP}} = 0.021923 < 0.0230$, $\Delta_G(0.72) > 6.80$ (`2.06x` #85, `4.00x` T4).
   - **Tier C (`4 * 5^{A-6}` tail):** $\beta_{\mathrm{DS}} = 0.79$, $a = 7/1000$, $r = 0.96964 < 1$, $S_{\mathrm{KP}} = 0.006749 < 0.0070$, $\Delta_G(0.79) > 6.50$ (`2.26x` #85, `4.39x` T4, `14.22x` T1).
4. **Sharpness Negative Controls (Verified in Lean 4 + Pure-`OM-2`):**
   - Paper #85 naive `4 * r^6 / (1 - r)` FAILS at $\beta = 0.67$.
   - Crude linear Bessel bound $\beta/4$ FAILS Tier C at $\beta = 0.79$.
   - Super-unit ratio at $\beta = 0.85$: $5 \cdot u_{1/2}(0.85) > 1$ diverges.
