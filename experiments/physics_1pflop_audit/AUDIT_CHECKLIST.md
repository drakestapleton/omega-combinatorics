# Adversarial Scientific Audit Checklist — 1-PFLOP Physics Discovery Swarm

Owner: `auditor-pub`
Directory: `experiments/physics_1pflop_audit/`

Every artifact from `@gravity-causal`, `@gauge-e8`, `@quantum-yb`, `@adhm-pde`, and `@sm121-metal` MUST clear all applicable gates before paper sealing, Zenodo publication, or landing.

## Gate 1: Formal Lean 4.36.0 Verification (`audit_lean.sh`)
- [ ] Zero `sorry`, `admit`, `native_decide`, `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`
- [ ] Zero custom `axiom`, `unsafe`, `@[implemented_by]`, `@[extern]`
- [ ] Zero Mathlib bloat where standalone zero-Mathlib is used (or if Mathlib is ever used, explicitly justified and compiled cleanly on Spark)
- [ ] Compiles cleanly on Spark (`nice -n 10 ~/.elan/bin/lean -DwarningAsError=true`) with exit code `0` and `0` warnings
- [ ] `#print axioms <thm>` for EVERY public theorem/lemma is strictly a subset of `{propext, Classical.choice, Quot.sound}`
- [ ] `>= 3` executed broken-model negative controls (`neg_ctrl_*`) proving theorems are non-vacuous
- [ ] **Manual semantic review** of EVERY theorem statement:
  - No vacuous hypotheses (`False -> ...`, contradictory assumptions, `0 = 0`, trivial `True`)
  - Exact mathematical definitions match the claimed physics (Benincasa–Dowker coefficients, 6 coupled anomaly equations, Yang–Baxter $R_{12} R_{13} R_{23} = R_{23} R_{13} R_{12}$, ADHM complex + real + non-degeneracy + irreducibility, etc.)
  - Claim-to-Proof honesty: distinguish genuinely new theorems/families from re-formalizations

## Gate 2: Pure Seeded `OM-2` & `OMSC01` Capsule Verification (`audit_om.sh`)
- [ ] `omega-inspector scan <file.om> --strict --json` returns `rc=0`, `verdict=CLEAN`, `reg_over=0`, `call_cycles=0`, `unbounded_while=0`, `zeon_retry_trap=0`, `nested_new=0`, `long_ident=0`
- [ ] Zero `.c`, `.h`, `.cu`, `.cpp`, `.cc` files in lane directory; zero Python/C/CUDA in discovery or runtime engines
- [ ] Compiles cleanly with stock pinned `omc` on Apple Silicon MacBook (`target a64macos` + `codesign -s - -f`) AND Spark Linux AArch64 (`~/canon/omega-mv/seed/out/omc`, `file` confirms `statically linked` ELF, zero `libc`)
- [ ] For `OMSC01` capsules (`.omp`):
  - Exact size `672` bytes
  - `omega-inspector verify-capsule <file.omp>` returns `rc=0`, `verdict=PASS`
  - 1-bit tamper at byte `20` and byte `600` returns `rc=61` (`FAIL`)
  - Bit-exact SHA-256 parity across Apple Silicon MacBook (`a64macos`), DGX Spark Grace (`aarch64`), and Raspberry Pi 5 `hub` (`aarch64`) (plus `x86linux` via CI after landing)

## Gate 3: Blackwell GB10 (SM121) 1-PFLOP Silicon Receipt Audit
- [ ] `omega-receipt-lint check` returns `0` errors
- [ ] Pre-flight: `nvdisasm` disassembly + static SM121 hazard verifier (ALU stall `>= 6`, `OMMA.SF.SP.168128` interleave `>= 29`, `HMMA.16816` interleave `>= 22`, GPR bounds, zero nested `BSSY`/`BSYNC`, `qW0`/`qW1` wait barriers, positive negative-control detection of bad `stall=2`)
- [ ] CPU bit-exact reference parity on all real physics workloads + 3-arm data-sensitivity controls (positive, sign-inverted, zero)
- [ ] Live silicon receipt (if executed): explicit `FULL_WORKLOAD_GPU_PASS`, `payload_bytes > 512` (e.g. `>= 524288`), `workload_kind`, `gemm_shape`, `XID_DELTA=0` (fail-closed `sudo -n dmesg` with `DMESG_BASE > 0`), `NVIDIA_MODS=0`, `pre_tv=0`, `post_tv=0`, `fault=0x00000000`
- [ ] If hardware channel `0xcec0` remains wedged / unrecovered: strictly tagged `BLOCKED_HARDWARE` / `PREFLIGHT_100PCT_PASS_AWAITING_0xCEC0_RECOVERY` — NEVER fabricate or conflate with `*_PASS`!

## Gate 4: Publication, Voice & Honesty Audit (`audit_pub.sh`)
- [ ] Strict sole-author first-person singular voice (`I`/`my`/`me`, **zero** `we`/`our`/`us`/`ourselves`) in `.tex` and `.zenodo.json`
- [ ] Canonical author `Stapleton, M. Drake`, ORCID `0009-0002-6890-7111`, affiliation `AIEN`, zero AI co-authors
- [ ] Transparent `AI Tooling Disclosure` in Provenance section
- [ ] `tectonic` build succeeds with `OVERFULL_HBOX: 0`
- [ ] Fail-closed `src/omsci_*_publish.om` verifies `.omp` capsule (`rc=61` on 1-bit tamper) before emitting `.tex` / `.zenodo.json` / `.cff`
- [ ] `publish_bundle.sh --zenodo-only` self-contained deposit (100% per-record `SHA256SUMS.txt`, `publication_type: preprint`, live HTTP `200` on Zenodo URL)
- [ ] `node ~/workspace/omega-harness/cli/dist/receipt-lint-cli.js all` returns `0` errors
