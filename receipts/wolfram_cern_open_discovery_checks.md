# Wolfram & Live 48-SM Blackwell GB10 Verification Receipt — Paper #29 (`cern_open_discovery`)

- **Date (UTC):** `2026-11-30T05:35:06Z`
- **Window:** `WINDOW_ID=20261130T053506Z-482f0e` (`spark-window open cern-open5-gb10-final --lease 10 --gb10 exclusive --quiet exclusive`)
- **Audit Scope Verdict:** `MICROKERNEL_SASS_PASS` *(direct SM121 SASS 48-SM compute grids; non-LLM physics workloads)*
  - `sm=48`, `ctas=48`, `bx=160`, `nth=7680`, `in_bytes=524288`, `out_bytes=245760`, `payload_bytes=770048`
- **Kernel Fault Telemetry (fail-closed `sudo -n dmesg`):** `DMESG_BASE=1508 -> DMESG_AFTER=1508`, `XID0=0`, `XID1=0`, `XID_DELTA=0`, `NVIDIA_MODS=0`, `fault=0x00000000`
- **Lean 4.36.0 Verification:** `proofs/CernOpenDiscovery.lean` (`15/15` theorems PASS, `0 sorry`, `0 native_decide`)
  - `#print axioms`: `'CernOpenDiscovery.cern_real_corpus_total' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `broken_model_controls`: `neg_ctrl_unaligned_root_record_rejected`, `neg_ctrl_zero_fsr_cannot_produce_shift`, `neg_ctrl_nuisance_cannot_inflate_q0`, `neg_ctrl_cls_exceeds_5pct_not_excluded` (4/4 refuted)

## 1. Live Hardware Execution Telemetry (`WINDOW_ID=20261130T053506Z-482f0e`)
- **Hardware Scope:** `MICROKERNEL_SASS_PASS` (`payload_bytes=770048`, `sm=48`, `ctas=48`, `bx=160`, `nth=7680`, `240` warps)
- **Zero-NVIDIA Driver Proof:** `NVIDIA_MODS=0`, `DMESG_BASE=1508`, `DMESG_AFTER=1508`, `XID0=0`, `XID1=0`, `XID_DELTA=0`, `fault=0x00000000`
- **Exit Codes & Parity:** `RC2=0`, `RC3=0`, `RC4=0`, `RC5=0`; `0` GPU-vs-CPU bit mismatches across all 4 GPU engines (`ME_SHOWER_PARITY=0`, `DET_PROP_PARITY=0`, `ANOMALY_GB10_PARITY=0`, `CLS_GB10_PARITY=0`)
- **Total Live GB10 Trials:** `53,566,571,520` (`53.57B` live trials across Pieces #2–#5; `72.89B` individual hypothesis draws including dual-hypothesis `CLs` toys)

## 2. Real Live CERN Open Data Corpus (`1,609,254` Events, `1,883 ms` Pure `OM-2`, Zero ROOT C++, Zero Python)

| Dataset | Experiment / Run | CERN Record | Real Events | SHA-256 |
| :--- | :--- | :--- | ---: | :--- |
| `data_A.4lep.root` | ATLAS 13 TeV Run 2 | [record/15005](https://opendata.cern.ch/record/15005) | 832 (A–D combined) | `bd50fbd4551ca446f5d53fd50a9749a81a899ea43d35c4899ebf887fb07ebe17` |
| `data_B.4lep.root` | ATLAS 13 TeV Run 2 | [record/15005](https://opendata.cern.ch/record/15005) | (included above) | `57e651a89f7911205d6163d3904e17b5df72e253559372128381ce041ac8b476` |
| `data_C.4lep.root` | ATLAS 13 TeV Run 2 | [record/15005](https://opendata.cern.ch/record/15005) | (included above) | `f0da7764a92d7f258596b621355a6d883610f46f605878ac992222fe846a39af` |
| `data_D.4lep.root` | ATLAS 13 TeV Run 2 | [record/15005](https://opendata.cern.ch/record/15005) | (included above) | `fa4f0f1ce7dd5ef7dfc9d1edcef82cc7da63418b124155842c7a84af909efc81` |
| `data_A.GamGam.root` | ATLAS 13 TeV Run 2 | [record/15006](https://opendata.cern.ch/record/15006) | 430,344 | `eee8e9074a76bee9fa54619cb4024b9cf228b04c6c0d2e6c65dc0d068e611004` |
| `data_A.2lep.root` | ATLAS 13 TeV Run 2 | [record/15003](https://opendata.cern.ch/record/15003) | 668,152 | `d7ebf88f8b8610bf72ad05c244584cc8ceb53a8aef0abe5a59258fa8e4b72e6a` |
| `cms_dimuon_100k.csv` | CMS Run 1 DoubleMu | [record/545](https://opendata.cern.ch/record/545) | 100,000 | `58caa45c580f8bcf4b457281c8525a56de0e0b8eb0e0b29e86a9b655a8e64d35` |
| `MuRun2010B.csv` | CMS Run 1 2010B Mu | [record/700](https://opendata.cern.ch/record/700) | 100,000 | `47d09d16c01db9a45ce349c9730f032fdd22bf27980ecf524e7fb1fd84572cdb` |
| `dielectron.csv` | CMS Run 1 Dielectron | [record/304](https://opendata.cern.ch/record/304) | 110,000 (+`Zee.csv`) | `2c7c423f2cd164f15a14da99b083b632b8b98dd1dfcc16f62fb778ba36c817d0` |
| `Wmunu.csv` | CMS Run 1 $W\to\mu\nu$ | [record/545](https://opendata.cern.ch/record/545) | 99,960 | `8031d7f62935b75e02f066caf8d20e7661f98effe18dcc25b63c604bd158b04d` |
| `Wenu.csv` | CMS Run 1 $W\to e\nu$ | [record/545](https://opendata.cern.ch/record/545) | 99,966 | `03d32eaf82fc6821b9f45caec4394ce8de6007a38cf1b09c9eb57f87f8fcaf92` |

## 3. Verbatim Wolfram MCP Verification (`WolframLanguageEvaluator`)

- `total_real_events = 1,609,254` (`854,622.4` real events/s end-to-end pure `OM-2` `.root` DEFLATE + CSV ingestion)
- **Piece #2 (GB10 Matrix-Element + Sudakov ISR/FSR Parton Shower):**
  - `14,495,523,840` hard-scatter trials in `335.171 ms` = **`43.2481B` full ME+Shower events/s**
  - `CTRL_GAMMA_CONT` (`BW=0, FSR=0`): `lo/hi = 1.00058`
  - `CTRL_Z0_BORN_NOFSR` (`BW=1, FSR=0`): `lo/hi = 0.999890` (exact 1:1 Born Breit-Wigner symmetry)
  - `DY_Z0_MUMU_FSR_ISR`: `+18.5305%` radiative left-tail asymmetry
  - `DY_Z0_EE_FSR_ISR`: `+54.8218%` strong electron FSR radiative tail
  - `GGF_H125_ISR_FSR` vs `DY_Z0_MUMU_FSR_ISR` ISR jet ratio: `2.24642` (matching exact QCD $C_A/C_F = 9/4 = 2.25$)
- **Piece #3 (GB10 3D Solenoidal Detector + Exact 4D Nuisance Profiler):**
  - `9,663,682,560` 3D tracks in `128.613 ms` = **`75.1379B` tracks/s**
  - Core/Wing fractions: Truth `99.946%` > CMS 3.8T `96.991%` > ATLAS 2.0T `93.800%` > ECAL Electron `79.693%`
  - Real ATLAS 13 TeV $Z^0$ widths: $\mu\mu$ core/wing `52.493%` (`126,296/240,595`) > $ee$ core/wing `47.365%` (`109,218/230,587`)
  - Real ATLAS 13 TeV $H\to 4\ell$ (`obs=36, bg=16.0`): Wolfram exact `q0_stat = 18.3870` (`Z = 4.2880σ`), pure-`OM-2` `q0_stat = 18.386` → 4D profiled `q0_prof = 16.404` (`Z_prof = 4.0502σ`)
  - Real CMS $W\to\mu\nu$ `+70 MeV` scale test (`29,979` vs `29,643`): Wolfram exact `q0_stat = 3.7942` (`1.9479σ`) → 4D profiled `q0_prof = 1.000` (`1.00σ`); Null control (`160` vs `160`) = `0.000`
- **Piece #4 (Model-Independent 2-Fold CWoLa + Autoencoder + 10.08B GB10 Global LEE):**
  - Real uninjected ATLAS 13 TeV (`65,536` events): Autoencoder max `310 GeV` (`3.00σ`), 2-Fold CWoLa max `290 GeV` (`2.33σ`)
  - Positive injection control (`+180` events @ `250 GeV` = `0.27%`): Autoencoder recovers `250 GeV` (`54.50σ`), 2-Fold CWoLa recovers `250 GeV` (`60.66σ`)
  - `10,080,000,000` GB10 LEE trials in `19.222 ms` = **`524.392B` trials/s**, `p_local = 0.0249939`, 16-window `p_global = 0.333013` (0 false discovery)
- **Piece #5 (Real ATLAS+CMS Multi-Channel Combiner + 19.33B Dual-Toy GB10 `CLs` Limits):**
  - Real ATLAS 13 TeV `H -> 4l` (`q0 = 18.386`) + `H -> gamgam` (`obs=1160`, exp-interp `bg=1121.5`, Wolfram exact `q0 = 1.3068`, `1.143σ`) → joint lumi-profiled `q0_comb_prof = 18.498` (`Z_comb_prof = 4.3009σ`)
  - Real Multi-Experiment LFU: ATLAS $Z$ $R_{\mu/e} = 1.03275$ (`249,531 / 241,619`), CMS $Z$ $R_{\mu/e} = 0.970161$ (`4,747 / 4,893`)
  - `19,327,365,120` dual-hypothesis (`38.65B` individual) `CLs` toys across 8 masses (`150..900 GeV`) at **`218.812B` dual toys/s (`437.62B` individual toys/s)**, all 8 `CLs` ratios verified in `[0.049978, 0.049999]` (`S_95 = 650, 212, 112, 41, 13, 11, 5, 4`)
