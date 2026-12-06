# Wolfram Symbolic & Numeric Verification Receipt (`su2_4d_lattice`)

- **Tool:** `wolfram / WolframLanguageEvaluator` (2026-11-30 UTC)
- **Symbolic Overrelaxation Trace Identity:**
  - `Simplify[Re((V^dag U^dag V^dag) V) - Re(U V), |U|^2 == 1 && |V|^2 == 1]` → **`0`** (exact $\Delta S = 0$)
- **Symbolic Padé Mass-Gap Lower Bound:**
  - `Reduce[ForAll[r, 0 < r <= 1, -Log[r] >= 2 (1 - r)/(1 + r)], Reals]` → **`True`**
- **Creutz (1980) $\beta = 2.50$ Plaquette Match:**
  - `Abs[0.652942 - 0.652] / 0.652 * 100` → **`0.144479%`**
- **APE $0^{++}$ Glueball Correlator Padé Lower Bounds vs Exact $-\ln(C(1)/C(0))$:**
  - `L=4, beta=2.20` (`c0=670013, c1=205443`): Padé floor **`1.061`** $\le 1.18213$
  - `L=4, beta=2.30` (`c0=397423, c1=49053`): Padé floor **`1.560`** $\le 2.09210$
  - `L=6, beta=2.30` (`c0=970227, c1=227962`): Padé floor **`1.238`** $\le 1.44835$
  - `L=8, beta=2.30` (`c0=6972433, c1=4639078`): Padé floor **`0.401`** $\le 0.40745$
  - `L=4, beta=2.50` (`c0=153133, c1=110846`): Padé floor **`0.320`** $\le 0.32316$
