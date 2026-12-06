# `omega-inspector` Audit Receipt — `goldbach_sm121_nvfp4`

- **Witness Engine:** `src/omsci_goldbach_sm121_nvfp4.om` — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=45`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `call_cycles=0`, `unbounded_while=0`.
- **Fail-Closed Publisher:** `src/omsci_goldbach_sm121_nvfp4_publish.om` — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=16`, `max_regs=14`, `reg_over=0`, `spill_regs=0`, `call_cycles=0`, `unbounded_while=0`.
- **Live 48-SM GB10 Engine:** `src/omsci_goldbach_sm121_1pflop.om` (`bb95acbf9e46d071e9af6d021a2c908d5d0678b574bfd5e362deb4e5a253a46d`) — `omega-inspector scan --strict --json`: `rc=0`, `scan_status=CLEAN`, `functions=84`, `max_regs=18`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`.
- **672-byte `OMSC01` Capsule:** `paper/goldbach_sm121_nvfp4.omp`
  - `omh08_x0`: `0xeeb04d7bed1cfcb8`
  - `root_digest`: `0xdc4ac03f29fd4e79`
  - `omega-inspector verify-capsule`: `rc=0 PASS`
  - 1-bit tamper at byte 64: `rc=61 FAIL` (`omsci_goldbach_sm121_nvfp4_publish` emits `0` bytes, `rc=61`)
  - 3-Node Bit-Exact SHA-256 (Apple Silicon MacBook `a64macos` == DGX Spark Grace `aarch64` == Raspberry Pi 5 `hub` `aarch64`):
    `cd5f0105bd2f13ff4aaf7c59abbfe9d1628d1a18714feced93075c67d593caef`
- **Lean 4.36.0 Verification:** `proofs/GoldbachSm121Nvfp4ExactLaw.lean` (`4125004192904bdf628ddb264593afbd335a48bbe6dc9e0a118dcd2c8e5c3300`)
  - Spark standalone zero-Mathlib build: `lean -DwarningAsError=true proofs/GoldbachSm121Nvfp4ExactLaw.lean` (`rc=0`, `60` theorems, `sorry_count: 0`, `native_decide_count: 0`, `0` warnings, `0` custom axioms)
  - #print axioms: [propext, Classical.choice, Quot.sound] (all `27` headline axiom checks are strictly subsets of `[propext, Classical.choice, Quot.sound]`: `7` zero-axiom constructive, `9` `[propext, Quot.sound]`, `2` `[propext]`, `9` `[propext, Classical.choice, Quot.sound]`)
  - `broken_model_controls`: `8/8` refuted (`neg_ctrl_1_odd_only_breaks_2_4`, `neg_ctrl_2_wrong_meta_k0_drops_prime2`, `neg_ctrl_3_fp32_overflow_beyond_2p24`, `neg_ctrl_4_prime5_flip_corrupts_r2`, `neg_ctrl_5_odd_integer_goldbach_false`, `neg_ctrl_6_two_needed_at_four`, `neg_ctrl_7_prime3_exception_at_fourteen`, `neg_ctrl_8_sm121_r6_overlaps_a_frag`)
- **Live 48-SM Blackwell GB10 Silicon Verification:**
  - `scope=FULL_WORKLOAD_GPU_PASS`, `workload_kind=gemm`, `payload_bytes=524288`, `gemm_shape=256x64x512_HMMA+8192x64B_NVFP4_OMMA_SF_SP_168128`, `XID_DELTA=0`, `NVIDIA_MODS=0`, `pre_tv=0`, `post_tv=0`, `PID_PRE=112534 == PID_POST=112534`, `DMESG_BASE=1517 == DMESG_AFTER=1517`
  - Mode 1 (`HMMA.16816.F32.BF16`): `entries=16384`, `exact_diffs=0`, `max_err_u=0`, `gpu_us=175`, `neg_ctrl_prime5_diffs=96 == expected_prime5_diffs=96`, `fault=0x00000000`
  - Mode 2 Stage B (`OMMA.SF.SP.168128` 2:4-Sparse NVFP4 3-Arm): `pos_f32_hex=0x46000000`, `neg_f32_hex=0xc6000000`, `zero_f32_hex=0x00000000`, `exact_sign_inv=1`, `sentinel=0x04f4f403`, `fault=0x00000000`
  - Mode 2 Stage C (`OMMA.SF.SP.168128` 48-SM Sustained Sweep): `iters=4096` peak `991.398 TFLOP/s` (`3327 us`), `iters=8192` peak **`994.763 TFLOP/s` (`0.994 PFLOP/s`, `6631 us`)**, `iters=16384` peak `988.468 TFLOP/s` (`13348 us`), `total_tflops_executed=230.897`
- **Exact Goldbach Comet & $>4 \times 10^{18}$ Probe (`experiments/goldbach_1pflop/goldbach_comet_frontier.om`, `MacBook == Spark`):**
  - Prime 2:4 audit (`0..1,048,575`): `262,144` blocks, `max_primes_per_4=2`, `viol=0`, `decomp_err=0`, `odd_only_broken_blocks=705`, `primes_le_1M=82,025`
  - Odd-only Goldilocks NTT Comet (`4..1,048,576`): `524,287` evens, `zero_r2=0`, `parity_viol=0`, `ntt_vs_bruteforce diffs=0`, `sum_r2=3,648,002,472`, Wheel-6 ratio `2.004x`, Hardy-Littlewood lower-tail dip `0.9192` at `2n=144,128`
  - Exhaustive $p_{\min}$ champion ladder (`4..20,000,000`): `9,999,999` evens, `0` fails, `25` champions up to `10,759,922 = 829 + 10,759,093`
  - Contiguous $>4 \times 10^{18}$ frontier probe (`[4e18, 4e18+2e6]`): `1,000,001` consecutive evens, `fail=0`, champion `4,000,000,000,001,564,252 = 2,221 + 4,000,000,000,001,562,031` (`14,352 ms` on Spark)
