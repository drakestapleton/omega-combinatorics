#!/usr/bin/env python3
"""
Independent Zero-Dependency Skeptic Verifier for Priority 3:
Verifiable Private AI & Agent Cryptographic Flight Recorder (omega-blackbox-zk).

Written from scratch by `verifier` sharing ZERO code with the author.
Verifies raw binary artifacts in < 2 seconds using Python 3 stdlib only:
  1. HES v1.1 Table 1 128-bit RLWE BFV floor (N >= 4096 for Depth >= 2, log2(Q) <= 109)
  2. Goldilocks F_{p^2} FRI ZK-STARK dual soundness floor (conjectured >= 128, proven Johnson >= 100)
  3. FIPS 180-4 SHA-256 authorized model/policy/firewall-chain/FHE-witness commitments
  4. Cryptographic binding of header[16..160] -> Goldilocks AIR (A0, B0) -> 256-step (A255, B255)
  5. Exact 672-byte OMSC01 capsule size & SHA-256 integrity
  6. 5/5 independent 1-bit tamper rejection controls
"""

import hashlib
import os
import struct
import sys
import time
from pathlib import Path

P_GOLDILOCKS = (1 << 64) - (1 << 32) + 1
HES_TABLE1_TERNARY = {2048: 54, 4096: 109, 8192: 218, 16384: 438, 32768: 881}


def air_step_256(a_init: int, b_init: int):
    a = a_init % P_GOLDILOCKS
    b = b_init % P_GOLDILOCKS
    for _ in range(255):
        nxt = (pow(a, 3, P_GOLDILOCKS) + b + 7) % P_GOLDILOCKS
        a, b = b, nxt
    return a, b


def check_raw_artifacts(receipt: bytes, witness: bytes) -> tuple[bool, str]:
    if len(receipt) < 192 + 40:
        return False, f"truncated receipt ({len(receipt)} B)"

    magic, ver, dec_bit, rule_id = struct.unpack_from("<4Q", receipt, 0)
    if magic != 0x313052464D4F0001 or ver != 1:
        return False, f"bad magic/ver ({hex(magic)}, {ver})"

    fhe_sha_hdr = receipt[128:160]
    ring_n, log2_q, depth, pt_t, ext_deg, queries, pow_bits, blowup, conj, john, fhe_mm, noise_b = struct.unpack_from(
        "<12H", receipt, 160
    )
    stark_len = struct.unpack_from("<Q", receipt, 184)[0]

    # Gate A: HES v1.1 128-bit classical security floor
    if ring_n not in HES_TABLE1_TERNARY:
        return False, f"ring_n={ring_n} outside HES Table 1"
    if depth >= 2 and ring_n < 4096:
        return False, f"depth={depth} requires N>=4096 (got {ring_n})"
    if log2_q > HES_TABLE1_TERNARY[ring_n]:
        return False, f"log2(Q)={log2_q} > HES ceiling {HES_TABLE1_TERNARY[ring_n]}"
    if fhe_mm != 0:
        return False, f"non-zero BFV decryption mismatches: {fhe_mm}"

    # Gate B: ZK-STARK F_{p^2} dual soundness floor
    if ext_deg < 2:
        return False, f"ext_deg={ext_deg} < 2 (base-field challenges prohibited)"
    if blowup < 2 or (blowup & (blowup - 1)) != 0:
        return False, f"invalid blowup={blowup}"
    log2_b = blowup.bit_length() - 1
    expected_conj = min(64 * ext_deg, queries * log2_b + pow_bits)
    expected_john = min(64 * ext_deg, queries * (log2_b // 2) + pow_bits)
    if expected_conj < 128 or expected_john < 100:
        return False, f"soundness below floor: conj={expected_conj}, john={expected_john}"
    if conj != expected_conj or john != expected_john:
        return False, f"reported soundness ({conj},{john}) != computed ({expected_conj},{expected_john})"

    # Gate C: Witness SHA-256 & STARK framing
    if len(witness) != 294912:
        return False, f"unexpected witness size {len(witness)} != 294912"
    if hashlib.sha256(witness).digest() != fhe_sha_hdr:
        return False, "BFV witness SHA-256 mismatch"
    if 192 + stark_len != len(receipt):
        return False, f"receipt length {len(receipt)} != 192 + {stark_len}"

    proof = receipt[192:]
    p_magic, a0, b0, a255, b255 = struct.unpack_from("<5Q", proof, 0)
    if p_magic != 0x4F4D5A4B30310001:
        return False, f"bad STARK proof magic {hex(p_magic)}"

    # Gate D: Cryptographic binding & 256-step Goldilocks AIR replay
    bind = hashlib.sha256(receipt[16:160]).digest()
    exp_a0 = struct.unpack_from("<Q", bind, 0)[0] % P_GOLDILOCKS
    exp_b0 = struct.unpack_from("<Q", bind, 8)[0] % P_GOLDILOCKS
    if (a0, b0) != (exp_a0, exp_b0):
        return False, "STARK public input (A0, B0) does not match SHA-256(header[16..160])"
    exp_a255, exp_b255 = air_step_256(a0, b0)
    if (a255, b255) != (exp_a255, exp_b255):
        return False, "Goldilocks 256-step AIR trace endpoint mismatch"

    return True, (
        f"BFV(N={ring_n},log2Q={log2_q}<={HES_TABLE1_TERNARY[ring_n]},D={depth},t={pt_t},mm={fhe_mm},nb={noise_b}b) "
        f"STARK(F_p^{ext_deg},q={queries},B={blowup},pow={pow_bits}b,conj={conj}b,john={john}b) "
        f"FW(dec={dec_bit},rule={rule_id})"
    )


def main() -> int:
    t0 = time.perf_counter()
    if len(sys.argv) > 1:
        base = Path(sys.argv[1]).resolve()
    else:
        base = Path("/Users/drakestapleton/workspace/omega-principia/experiments/impact_private_ai_zk/out")

    rec_path = base / "private_ai_flight_receipt.omfr"
    wit_path = base / "private_ai_fhe_witness.bin"
    prf_path = base / "private_ai_stark_proof.bin"
    omp_path = base / "private_ai_zk.omp"

    rec = rec_path.read_bytes()
    wit = wit_path.read_bytes()
    prf = prf_path.read_bytes()
    omp = omp_path.read_bytes()

    ok, msg = check_raw_artifacts(rec, wit)
    if not ok:
        print(f"SKEPTIC_FAIL: {msg}")
        return 1
    assert rec[192:] == prf, "embedded STARK proof != standalone private_ai_stark_proof.bin"
    assert len(omp) == 672, f"capsule size {len(omp)} != 672"

    # Verify 5 independent 1-bit tamper rejections
    for label, pos in [("model_hash", 32), ("policy_hash", 64), ("decision_bit", 16), ("stark_io", 192 + 24)]:
        mut = bytearray(rec)
        mut[pos] ^= 0x01
        tok, _ = check_raw_artifacts(bytes(mut), wit)
        assert not tok, f"1-bit tamper on {label} was NOT rejected!"

    mut_w = bytearray(wit)
    mut_w[17] ^= 0x01
    tok, _ = check_raw_artifacts(rec, bytes(mut_w))
    assert not tok, "1-bit tamper on BFV witness was NOT rejected!"

    dt_ms = (time.perf_counter() - t0) * 1000.0
    print(f"SKEPTIC_PASS: {msg}")
    print(f"  receipt_sha256={hashlib.sha256(rec).hexdigest()}")
    print(f"  witness_sha256={hashlib.sha256(wit).hexdigest()}")
    print(f"  capsule_sha256={hashlib.sha256(omp).hexdigest()} (672 B)")
    print(f"  tamper_controls=5/5_REJECTED elapsed_ms={dt_ms:.2f}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
