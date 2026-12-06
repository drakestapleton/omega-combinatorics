# `omega-inspector` & SM121 Static SASS Hazard Pre-Flight Checks (`phys_sm121_1pflop_engine`)

- **Date (UTC):** `2026-12-04T04:00Z`
- **Live GPU Status:** `NOT_RUN` (this file records CPU-only static pre-flight + disassembly + host parity; see `receipts/phys_sm121_1pflop_receipt.md` for live GB10 silicon execution)
- **Sources:**
  - `src/omsci_phys_sm121_1pflop_engine.om` (`sha256: 42a0fa044b18a190d6900d77c2350ec63c8a061fe36e95d4607aabd1ea321572`)
  - `experiments/physics_1pflop_sm121/sm121_sass_audit.om` (`sha256: 991a104231fa16da22c0a3d92fe13223f0bc27fa27a2a9e502cf1f71e378952e`)
- **Compiled Static AArch64 ELF Binaries (DGX Spark `~/canon/omega-mv/seed/out/omc`, zero C/gcc/Python/libc):**
  - `~/work/phys_sm121_1pflop/phys_sm121_engine` (`sha256: 5950e7e96b4f483bea8559dc0cce55e3d9216e72f5807f1ac829084077ca544a`)
  - `~/work/phys_sm121_1pflop/sm121_sass_audit` (`sha256: d1a96f014846e9a953b6a375227ad3d40e553096b337312411109483935617b9`)

## 1. `omega-inspector scan --strict --json`

| File | `rc` | Verdict | Functions | Edges | `max_regs` | `reg_over` | `param_over6` | `nested_new` | `unbounded_while` | `call_cycles` | `zeon_retry_trap` |
|---|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `src/omsci_phys_sm121_1pflop_engine.om` | `0` | `CLEAN` | `90` | `176` | `10` | `0` | `0` | `0` | `0` | `0` | `0` |
| `experiments/physics_1pflop_sm121/sm121_sass_audit.om` | `0` | `CLEAN` | `30` | `57` | `11` | `0` | `0` | `0` | `0` | `0` | `0` |

## 2. SM121 Static SASS Hazard Auditor (`sm121_sass_audit`) & `nvdisasm -b SM121`

- **Auditor Built-In Negative Controls (`--selftest` on both MacBook `a64macos` and Spark `aarch64` ELF):** `VERIFIED neg_ctrls=7/7`
  - `neg_ctrl_1_stall2_alu`: `CAUGHT err=3` (dependent `MOV` `st=2` -> `IMAD`, exact `00:50:50Z` bug)
  - `neg_ctrl_2_uninit_reg`: `CAUGHT err=2` (uninitialized `R21` read)
  - `neg_ctrl_3_omma_short`: `CAUGHT err=4` (`OMMA.SF.SP.168128` RAW gap `4 < 29`)
  - `neg_ctrl_4_gpr_r62`: `CAUGHT err=1` (`R62 > R61` ceiling)
  - `neg_ctrl_5_ldg_war`: `CAUGHT err=9` (`LDG.E.128` address register overwritten before `rbar=1` wait)
  - `neg_ctrl_6_r6_clobber`: `CAUGHT err=7` (`scale_B` in `R6` overlapping `A` fragment `R4..R7`)
  - `neg_ctrl_7_opex_1f`: `CAUGHT err=14` (illegal SM121 `TABLES_opex_1 = 0x1f`, `stall=15 + yield=1`)
- **Kernel SASS Verification (`sm121_ctrl16.bin` & `sm121_sweep4096.bin`):**
  - `sm121_ctrl16.bin` (`sha256: d40a2fd4e8c6e9c11f76863e84011d470e3af9cf0d2e2b408e62b698b7d07365`): `VERIFIED insns=144 max_gpr=R58 omma=128 min_omma_gap=32 min_alu_gap=6 backedge_checked=1`
  - `sm121_sweep4096.bin` (`sha256: 876f2cd103edcde4e143ea02f0e333f9399575640619efd0c1949fd1dd5fa495`): `VERIFIED insns=144 max_gpr=R58 omma=128 min_omma_gap=32 min_alu_gap=6 backedge_checked=1`
  - `/usr/local/cuda-13.0/bin/nvdisasm -b SM121 -hex`: `0` errors, `0` invalid/unknown opcodes on both binaries; `64` unrolled `OMMA.SF.SP.168128.F32.E2M1.E2M1.UE4M3.4X Rd, R4, R12, Rd, R2, R58, URZ, 0x0`, `C_CMP = 0x03ffdc00` (`st=14`) on `ISETP.GE.U32 -> BRA 0x370`, disjoint `R58=scale_B` register map.

## 3. CPU-Only Bit-Exact Physics Parity (`--host-verify`, 5 Workloads × 3 Arms = 15/15 VERIFIED)

| Workload | Arm | `fnv64` (524,288 B) | `ref_sum` | `tile0_val` | Status |
|---|---|---|---:|---:|---|
| `WORKLOAD_0_GRAVITY_CAUSAL_BD4` | `0` (pos) | `0xd34341eacf1c9325` | `+245760` | `+22` | `VERIFIED` |
| `WORKLOAD_0_GRAVITY_CAUSAL_BD4` | `1` (sign-inv) | `0xc76016fa75cfb325` | `-245760` | `-22` | `VERIFIED` |
| `WORKLOAD_0_GRAVITY_CAUSAL_BD4` | `2` (zero) | `0x9386ef1d4bb22325` | `0` | `0` | `VERIFIED` |
| `WORKLOAD_1_GAUGE_E8_ROOT_GRAM` | `0` (pos) | `0x41432f97e8e7e065` | `+262144` | `+32` | `VERIFIED` |
| `WORKLOAD_1_GAUGE_E8_ROOT_GRAM` | `1` (sign-inv) | `0xba3ddcc8cd175e25` | `-262144` | `-32` | `VERIFIED` |
| `WORKLOAD_1_GAUGE_E8_ROOT_GRAM` | `2` (zero) | `0x9386ef1d4bb22325` | `0` | `0` | `VERIFIED` |
| `WORKLOAD_2_QUANTUM_YB_SYK_SG` | `0` (pos) | `0xcdb2a2052832f925` | `+130710` | `+22` | `VERIFIED` |
| `WORKLOAD_2_QUANTUM_YB_SYK_SG` | `1` (sign-inv) | `0x7950c1e7684fd7e5` | `-130710` | `-22` | `VERIFIED` |
| `WORKLOAD_2_QUANTUM_YB_SYK_SG` | `2` (zero) | `0x9386ef1d4bb22325` | `0` | `0` | `VERIFIED` |
| `WORKLOAD_3_FUSION_MHD_TOKAMAK` | `0` (pos) | `0x1115b8d884038325` | `+178176` | `+24` | `VERIFIED` |
| `WORKLOAD_3_FUSION_MHD_TOKAMAK` | `1` (sign-inv) | `0xe92fcc937fbf0325` | `-178176` | `-24` | `VERIFIED` |
| `WORKLOAD_3_FUSION_MHD_TOKAMAK` | `2` (zero) | `0x9386ef1d4bb22325` | `0` | `0` | `VERIFIED` |
| `WORKLOAD_4_SUPERCOND_ETA_FB` | `0` (pos) | `0x23fa92491e14af25` | `+393216` | `+32` | `VERIFIED` |
| `WORKLOAD_4_SUPERCOND_ETA_FB` | `1` (sign-inv) | `0x3f8d9aa787eead25` | `-393216` | `-32` | `VERIFIED` |
| `WORKLOAD_4_SUPERCOND_ETA_FB` | `2` (zero) | `0x9386ef1d4bb22325` | `0` | `0` | `VERIFIED` |
