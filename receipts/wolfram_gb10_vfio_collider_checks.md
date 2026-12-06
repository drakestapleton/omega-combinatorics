# Wolfram Symbolic & Numeric Verification Receipts — Zero-NVIDIA 48-SM Blackwell GB10 Silicon Collider (`gb10_vfio_silicon_collider`)

- **Date (UTC):** `2026-11-30`
- **Verification Engine:** Wolfram MCP (`WolframLanguageEvaluator`)
- **Silicon Scope:** `MICROKERNEL_SASS_PASS` (direct SM121 SASS 48-SM compute grids, `payload_bytes=770048`, `sm=48`, `ctas=48`, `bx=160`, `nth=7680`, `XID_DELTA=0`, `NVIDIA_MODS=0`)
- **Lean 4.36.0 Proof:** `proofs/Gb10VfioSiliconCollider.lean` (`14/14` theorems PASS, `0 sorry`, `0 native_decide`)
  - `#print axioms`: `'Gb10VfioSiliconCollider.cp_symmetric_window_invariance' depends on axioms: [propext, Classical.choice, Quot.sound]` (standard core axioms only; `neg_ctrl_even_width_breaks_cp` depends on `[]`)
  - `broken_model_controls`: `neg_ctrl_detuned_beam_misses_z0`, `neg_ctrl_even_width_breaks_cp`, `neg_ctrl_unmasked_zero_overflows_u32`, `neg_ctrl_oversized_grid_rejected` (4/4 refuted)

## 1. 48-SM Blackwell GB10 LHC Run 3 Collider (`WINDOW_ID=20261130T034527Z-b9e3a2`)
- `lhcHz = 40078960` Hz (`40.07896` MHz)
- Test 3 (`2,415,920,640` BX, `60.279 s` real LHC): `min=47.991 ms` (`50.341 GBX/s`), `med5=48.001 ms` (`50.331 GBX/s`, `201.32B` 4-channel evals/s, **`1,255.78×`** real-time LHC), `max=48.195 ms`, `fwd_eq_cp=1`
- Test 4 Mega Launch (`9,663,682,560` BX, `4.019 min` real LHC): `191.836 ms` (**`50.375 GBX/s`**, `201.50B` 4-channel evals/s, **`1,256.89×`** real-time LHC, **`48.44×`** vs 20-core Grace CPU at `1.040 GBX/s`)
- Test 1 GPU↔CPU Parity: `0 / 61,440` output-word mismatches; Test 2 Detuned-Beam (`+40 GeV`): `0` hits, `7,680 / 7,680` threads verified; `DMESG_BASE=1518 -> DMESG_AFTER=1518`, `XID_DELTA=0`, `NVIDIA_MODS=0`.

## 2. Real CERN CMS 100k Open Data + GB10 Background MC (`WINDOW_ID=20261130T041901Z-4fa82e`)
- Dataset: `https://opendata.cern.ch/record/545/files/Dimuon_DoubleMu.csv` (`HTTP 200`, `100,000` real collisions, SHA-256 `58caa45c580f8bcf4b457281c8525a56de0e0b8eb0e0b29e86a9b655a8e64d35`, parsed in `44.52 ms` pure `OM-2`)
- $Z^0 \to \mu^+\mu^-$ (`86–96 GeV`): `4,454` signal vs `507` sideband (`253.5` est. bg, excess `4,200.5`, naive $S/\sqrt{B} = 263.82\sigma$, `0` same-sign control)
- $J/\psi \to \mu^+\mu^-$ (`2.95–3.25 GeV`): `7,669` signal vs `2,304` sideband (`1,152.0` est. bg, $192.01\sigma$)
- $\Upsilon(1S,2S,3S) \to \mu^+\mu^-$ (`9.0–10.6 GeV`): `10,107` signal vs `5,393` sideband (`2,696.5` est. bg, $142.71\sigma$)
- 48-SM GB10 Null-Hypothesis MC: `1,207,959,552` draws in `7.512 ms` (**`160.80B` draws/s**), `exceed_real_z_trials=0`, `mismatches=0`, `XID_DELTA=0`.

## 3. 48-SM GB10 BSM New-Physics Scanner (`WINDOW_ID=20261130T041939Z-2bbe2b`)
- 25-point Heavy $Z'$ Dark-Matter Scan (`200–5,000 GeV`): `6,039,797,760` BX in `32.861 ms` (**`183.80 GBX/s`**), zero-coupling control `S=0`, `mismatches=0`.
- $S/\sqrt{B}$ across $Z'$ scan: `441.08` (`200 GeV`), `197.41` (`1,000 GeV`), `87.41` (`5,000 GeV`).
- 12-point Anomalous Di-Higgs $\kappa_\lambda \in \{-2, 0, 1, 2, 5, 10\}$ scan: destructive interference dip at $\kappa_\lambda = +2$ (`S=239` at `14 TeV`, `S=8,550` at `100 TeV` vs SM `6.31σ` / `79.15σ`).

## 4. 48-SM GB10 3-Domain Monte Carlo Port (`WINDOW_ID=20261130T041939Z-2bbe2b`)
- Total: `7,247,761,920` scenarios in `44.174 ms` (**`164.07B` scenarios/s**), `mismatches=0`, `XID_DELTA=0`, `NVIDIA_MODS=0`:
  - **Domain 1 (Actuarial Solvency II):** `2,415,920,640` paths in `14.702 ms` (`164.33B/s`), `VaR 99.5% = 0.50016%`, `VaR 99.9% = 0.10001%`, zero-vol control `0`.
  - **Domain 2 (Fusion 14.1 MeV D–T Neutron Transport):** `2,415,920,640` histories in `14.696 ms` (`164.39B/s`), `TBR = 1.0900` (`Li-6 = 1,642,808,133`, `Li-7 = 990,537,877`), zero-flux control `0`.
  - **Domain 3 (Aerospace TMR `DAL-A` Fault Injection):** `2,415,920,640` scenarios in `14.776 ms` (`163.50B/s`), `cat_fail = 0`, forced-triple-fault control `1,966,080 / 1,966,080` (`100%`).
