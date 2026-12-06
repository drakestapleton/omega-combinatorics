---
audit_metadata:
  stem: autocorr_sidon_sector_sdp
  date: "2026-12-01"
  author: "Stapleton, M. Drake"
  orcid: "0009-0002-6890-7111"
  scope: "CPU-only pure seeded OM-2 + standalone Lean 4.36.0 (zero Mathlib, zero Wolfram, zero GPU claimed)"
  lean4:
    toolchain: "leanprover/lean4:v4.36.0"
    files: 1
    public_theorems: 36
    private_theorems: 0
    sorry_count: 0
    native_decide_count: 0
    warnings: 0
    axioms:
      - propext
      - Classical.choice
      - Quot.sound
    broken_model_controls:
      - name: "AutocorrSidonSdp.neg_ctrl_1_signed_signal_breaks_nonneg"
        refuted: true
        status: "REFUTED_AS_EXPECTED"
      - name: "AutocorrSidonSdp.neg_ctrl_2_indefinite_toeplitz_fails_psd"
        refuted: true
        status: "REFUTED_AS_EXPECTED"
      - name: "AutocorrSidonSdp.neg_ctrl_3_broken_sdd_fails_dominance"
        refuted: true
        status: "REFUTED_AS_EXPECTED"
      - name: "AutocorrSidonSdp.neg_ctrl_4_missing_sector4_misses_Q1"
        refuted: true
        status: "REFUTED_AS_EXPECTED"
      - name: "AutocorrSidonSdp.neg_ctrl_5_missing_sector2_misses_Q1"
        refuted: true
        status: "REFUTED_AS_EXPECTED"
      - name: "AutocorrSidonSdp.neg_ctrl_6_opposite_sign_rlt_negative"
        refuted: true
        status: "REFUTED_AS_EXPECTED"
      - name: "AutocorrSidonSdp.neg_ctrl_7_non_skew_breaks_hermEmbed_symm"
        refuted: true
        status: "REFUTED_AS_EXPECTED"
  capsule:
    path: "paper/autocorr_sidon_sector_sdp.omp"
    bytes: 672
    omh08_x0: "0x811332fbfd2dae58"
    root_digest: "0x703201f5ecc8e67a"
    sha256: "e4e3dbd454da498625a0b642b8a13490c3f86899ca9303966dad65b6ecfe30b7"
    nodes_bit_exact:
      - "Apple Silicon MacBook (Darwin/arm64)"
      - "DGX Spark Grace (Linux/aarch64)"
      - "Raspberry Pi 5 hub (Linux/aarch64)"
    x86linux_cross_compile: "PASS"
---

# Verification Receipt — `autocorr_sidon_sector_sdp`

- **Lean 4.36.0:** `proofs/AutocorrSidonSdpLaw.lean` (`36` public `theorem`s, `0` private, `sorry_count: 0`, `native_decide_count: 0`, `axioms: [propext, Classical.choice, Quot.sound]`, `0` warnings).
- `broken_model_controls`: `7/7` executed Lean 4.36.0 negative controls (`neg_ctrl_1..7`) — `REFUTED_AS_EXPECTED` (`refuted: true`).
- **Pure-`OM-2` Engine & Publisher:** `src/omsci_autocorr_sidon_sdp.om` (`omega-inspector scan --strict --json`: `rc=0, CLEAN, reg_over=0`) + `src/omsci_autocorr_sidon_sdp_publish.om` (`rc=0, CLEAN`, `rc=61` on 1-bit tamper).
- **3-Node Bit-Exact Capsule:** `e4e3dbd454da498625a0b642b8a13490c3f86899ca9303966dad65b6ecfe30b7` (`omega-inspector verify-capsule`: `rc=0, PASS`) across MacBook (`Darwin/arm64`), Spark (`Linux/aarch64`), and Pi 5 `hub` (`Linux/aarch64`).
- **Typesetting:** `tectonic` `OVERFULL_HBOX: 0`, strict solo-author `I`/`my`/`me` voice.
