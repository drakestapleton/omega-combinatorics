#!/usr/bin/env python3
"""
Standalone zero-dependency brute-force verifier for Brouwer A(n, d, w) constant-weight
world-record codes discovered by Pure Seeded OM-2 + Blackwell GB10 SM121.

SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
"""

import argparse
import glob
import hashlib
import json
import os
import sys


def verify_codewords(n: int, d: int, w: int, lines: list[str]) -> tuple[bool, str, dict]:
    """Brute-force verify all codewords and all C(M, 2) pairs."""
    if not lines:
        return False, "empty code", {}
    masks: list[int] = []
    seen: set[int] = set()
    for idx, raw in enumerate(lines):
        s = raw.strip()
        if len(s) != n:
            return False, f"line {idx}: length {len(s)} != n={n}", {}
        if any(ch not in ("0", "1") for ch in s):
            return False, f"line {idx}: non-binary character", {}
        wt = s.count("1")
        if wt != w:
            return False, f"line {idx}: weight {wt} != w={w}", {}
        mask = int(s, 2)
        if mask in seen:
            return False, f"line {idx}: duplicate codeword {s}", {}
        seen.add(mask)
        masks.append(mask)

    m = len(masks)
    min_dist = n + 1
    max_ov = -1
    allowed_ov = w - (d // 2) if (d % 2 == 0) else w - ((d + 1) // 2)
    pairs_checked = 0
    for i in range(m):
        xi = masks[i]
        for j in range(i + 1, m):
            xj = masks[j]
            pairs_checked += 1
            dist = (xi ^ xj).bit_count()
            ov = (xi & xj).bit_count()
            if dist < min_dist:
                min_dist = dist
            if ov > max_ov:
                max_ov = ov
            if dist < d:
                return (
                    False,
                    f"pair ({i},{j}): Hamming distance {dist} < d={d} (overlap={ov} > {allowed_ov})",
                    {"min_dist": min_dist, "max_ov": max_ov},
                )
    return (
        True,
        "OK",
        {
            "M": m,
            "pairs_checked": pairs_checked,
            "min_dist": min_dist,
            "max_ov": max_ov,
        },
    )


def expand_quasi_cyclic_orbit(
    n: int, q: int, num_blocks: int, mord: int, gen: int, banded: bool, reps: list[int]
) -> list[str]:
    """Deterministically expand (C_q rtimes C_mord) on B blocks + optional complement doubling."""
    perms: list[list[int]] = []
    mult = 1
    for _ in range(mord):
        for s in range(q):
            perm = list(range(n))
            for blk in range(num_blocks):
                boff = blk * q
                for j in range(q):
                    perm[boff + j] = boff + ((mult * j + s) % q)
            perms.append(perm)
        mult = (mult * gen) % q

    words: list[int] = []
    for r in reps:
        for perm in perms:
            y = 0
            for b in range(n):
                if (r >> b) & 1:
                    y |= 1 << perm[b]
            words.append(y)
    if banded:
        full = (1 << n) - 1
        words = words + [x ^ full for x in words]
    # Standard Brouwer bitstring order: bit 0..n-1 left-to-right (or MSB..LSB — permutation isometry either way;
    # we fix bit 0 leftmost: s[b] = '1' iff (x >> b) & 1).
    return ["".join("1" if ((x >> b) & 1) else "0" for b in range(n)) for x in words]


def run_negative_controls() -> bool:
    """Verify the brute-force checker rejects all 4 deliberate failure modes."""
    base_good = ["1100", "1010", "0110"]  # valid A(4, 2, 2) = 3
    ok_base, msg_base, _ = verify_codewords(4, 2, 2, base_good)
    if not ok_base:
        print(f"NEG_CTRL_SETUP_FAIL: valid base code rejected: {msg_base}")
        return False

    controls = [
        ("dup_codeword", 4, 2, 2, ["1100", "1100", "0110"]),
        ("wrong_weight", 4, 2, 2, ["1100", "1110", "0110"]),
        ("distance_violation", 4, 4, 2, ["1100", "1010"]),  # dist 2 < 4
        ("wrong_length", 4, 2, 2, ["1100", "101", "0110"]),
    ]
    passed = 0
    for name, n, d, w, cw in controls:
        ok, msg, _ = verify_codewords(n, d, w, cw)
        if ok:
            print(f"NEG_CTRL_FAIL {name}: broken code was accepted!")
            return False
        print(f"NEG_CTRL_PASS {name}: rejected ({msg})")
        passed += 1
    print(f"NEGATIVE_CONTROLS_SUMMARY: PASS {passed}/{len(controls)}")
    return True


def verify_record_json(rec_path: str, base_dir: str) -> bool:
    with open(rec_path, "r", encoding="utf-8") as fh:
        rec = json.load(fh)
    n = int(rec["n"])
    d = int(rec["d"])
    w = int(rec["w"])
    m_new = int(rec["M_new"])
    m_old = int(rec["M_brouwer"])
    code_rel = rec["code_file"]
    code_path = code_rel if os.path.isabs(code_rel) else os.path.join(base_dir, code_rel)
    if not os.path.exists(code_path):
        print(f"FAIL {rec_path}: missing code file {code_path}")
        return False
    raw_bytes = open(code_path, "rb").read()
    sha = hashlib.sha256(raw_bytes).hexdigest()
    if "code_sha256" in rec and rec["code_sha256"] != sha:
        print(f"FAIL {rec_path}: sha256 mismatch {sha} != {rec['code_sha256']}")
        return False
    lines = [ln.strip() for ln in raw_bytes.decode("utf-8").splitlines() if ln.strip()]
    ok, msg, stats = verify_codewords(n, d, w, lines)
    if not ok:
        print(f"FAIL A({n},{d},{w}): {msg}")
        return False
    if stats["M"] != m_new:
        print(f"FAIL A({n},{d},{w}): M={stats['M']} != metadata M_new={m_new}")
        return False
    if not (m_new > m_old):
        print(f"FAIL A({n},{d},{w}): M_new={m_new} does not strictly exceed M_brouwer={m_old}")
        return False
    if "orbit" in rec and rec["orbit"] is not None:
        orb = rec["orbit"]
        reps = [int(x, 16) if isinstance(x, str) else int(x) for x in orb["generators_hex"]]
        exp_lines = expand_quasi_cyclic_orbit(
            n,
            int(orb["q"]),
            int(orb["B"]),
            int(orb["mord"]),
            int(orb["gen"]),
            bool(orb["banded"]),
            reps,
        )
        if exp_lines != lines:
            print(f"FAIL A({n},{d},{w}): orbit expansion does not match {code_path} bit-for-bit")
            return False
    delta = m_new - m_old
    print(
        f"PASS A({n},{d},{w}): M={m_new} > Brouwer({m_old}) [+{delta}] "
        f"pairs={stats['pairs_checked']} min_d={stats['min_dist']} max_ov={stats['max_ov']} sha256={sha[:16]}"
    )
    return True


def main() -> int:
    ap = argparse.ArgumentParser(description="Brute-force Brouwer CWC record verifier")
    ap.add_argument("--negative-control", action="store_true", help="Run 4 broken-code negative controls")
    ap.add_argument("--records-dir", default=None, help="Directory of record JSON files")
    ap.add_argument("--file", default=None, help="Verify a single codeword file")
    ap.add_argument("--n", type=int, default=0)
    ap.add_argument("--d", type=int, default=0)
    ap.add_argument("--w", type=int, default=0)
    args = ap.parse_args()

    all_ok = True
    if args.negative_control:
        if not run_negative_controls():
            return 1

    if args.file:
        lines = [ln.strip() for ln in open(args.file, "r", encoding="utf-8") if ln.strip()]
        ok, msg, stats = verify_codewords(args.n, args.d, args.w, lines)
        print(f"{'PASS' if ok else 'FAIL'} {args.file}: {msg} {stats}")
        return 0 if ok else 1

    here = os.path.dirname(os.path.abspath(__file__))
    rec_dir = args.records_dir or os.path.join(here, "records")
    rec_files = sorted(glob.glob(os.path.join(rec_dir, "*.json")))
    if not rec_files:
        if args.negative_control:
            return 0
        print(f"No record JSON files found in {rec_dir}")
        return 1
    for rf in rec_files:
        if not verify_record_json(rf, here):
            all_ok = False
    print(f"VERIFY_ALL_RECORDS: {'PASS' if all_ok else 'FAIL'} count={len(rec_files)}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    sys.exit(main())
