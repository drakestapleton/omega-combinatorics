---
title: "Zero-Wolfram omega-inspector, Lean 4.36.0 & 3-Node Verification Receipt — brouwer_cwc_d4_world_records (v1.0.0)"
paper_stem: "brouwer_cwc_d4_world_records"
version: "1.0.0"
oracle_policy: "zero_wolfram_open_oracles_only"
lean_version: "4.36.0 (Spark aarch64), standalone zero-Mathlib"
lean_file: "proofs/BrouwerCwcD4WorldRecords.lean"
lean_sha256: "4bdfc749fb0767b77d829fd4d45a6c083ab79de5f2eaaeed4e046556a80bb6a0"
theorem_count: 167
sorry_count: 0
native_decide_count: 0
axioms: [propext, Classical.choice, Quot.sound]
broken_model_controls: ["neg_ctrl_d4_duplicate_word", "neg_ctrl_d4_wrong_weight", "neg_ctrl_d4_distance_two", "neg_ctrl_d4_out_of_range", "neg_ctrl_d4_overlapping_partition", "neg_ctrl_d4_mixed_parity_layers"]
gpu_scope: "CPU_PURE_OM2_VERIFIED"
claims_crypto_security: false
---

# Zero-Wolfram Verification Receipt: `brouwer_cwc_d4_world_records` (Version 1.0.0)

- **World Records Established (vs. Live Dec 6, 2026 Brouwer `https://aeb.win.tue.nl/codes/Andw.html` `#d4` effective closure):**
  - $17$ strictly improved $A(n,4,w)$ lower bounds ($25 \le n \le 28$, $7 \le w \le 13$), totaling `7,149,269` certified constant-weight codewords and `+1,823` cumulative gain over effective lower bounds.
  - Constructed via Brouwer--Etzion partitioning using $11$ new Pure Seeded `OM-2` Johnson-graph `.pk` partitions + $29$ Brouwer 2010 `.pk` partitions + $8$ builtin partitions (`triv0`, `triv1`, `K2`).
- **Execution Scope (`CPU_PURE_OM2_VERIFIED`):** All $40$ `.pk` partitions, shadow-owner checks, and $17$ Brouwer--Etzion product sums are verified deterministically on CPU in Pure Seeded `OM-2` and Lean 4.36.0; no GPU execution is claimed for $d=4$.
- **Static Purity (`omega-inspector scan --strict --json`):** `2/2` `.om` files (`src/omsci_brouwer_cwc_d4_world_records.om`, `src/omsci_brouwer_cwc_d4_world_records_publish.om`) passed (`rc=0`, `reg_over=0`, `call_cycles=0`).
- **Three-Node Bit-Exact `OMSC01` Capsule Parity (`paper/brouwer_cwc_d4_world_records.omp`, 672-byte capsule):**
  - `SHA-256`: `f2d4f9a2ba3711936ed51b26aaeab8f2ff0ce92d70096cb066cc97245c087895`
  - `x0 = 0x64b98cac68f9a33d`, `root = 0x186108088fcb832e`
  - Apple Silicon MacBook (`a64macos`), NVIDIA DGX Spark (`a64linux`), Raspberry Pi 5 `hub` (`a64linux`): bit-exact parity, `omega-inspector verify-capsule` `rc=0` (`PASS`), 1-bit tamper `rc=61` (`REJECT`), S9 publisher tamper/swap `rc=61` (`0` bytes emitted).
- **Lean 4.36.0 (`proofs/BrouwerCwcD4WorldRecords.lean` + 13 sibling modules, zero Mathlib):** `EXIT_CODE=0`, `167` verified theorems, `0 sorry`, `0 native_decide`; `#print axioms` strictly subsets of `[propext, Classical.choice, Quot.sound]`; `6/6` broken-model negative controls refuted.
