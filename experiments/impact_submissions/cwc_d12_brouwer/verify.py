#!/usr/bin/env python3
"""Zero-dependency standalone verifier for Brouwer d=12 constant-weight code records."""
import pathlib, time

TARGETS = [
    ("A_30_12_15_M304.txt", 30, 12, 15, 304, 302),
    ("A_32_12_13_M435.txt", 32, 12, 13, 435, 434),
    ("A_32_12_15_M630.txt", 32, 12, 15, 630, 629),
]

def check_code(path: pathlib.Path, n: int, d: int, w: int, expected_m: int) -> tuple[int, int]:
    lines = [ln.strip() for ln in path.read_text().splitlines() if ln.strip() and not ln.startswith("#")]
    assert len(lines) == expected_m, f"{path.name}: expected {expected_m} codewords, got {len(lines)}"
    words = []
    for idx, s in enumerate(lines):
        assert len(s) == n and set(s) <= {"0", "1"}, f"{path.name} line {idx}: invalid length/alphabet"
        v = int(s, 2)
        assert v.bit_count() == w, f"{path.name} line {idx}: weight {v.bit_count()} != {w}"
        words.append(v)
    assert len(set(words)) == expected_m, f"{path.name}: duplicate codewords"
    min_d = n + 1
    pairs = 0
    for i, a in enumerate(words):
        for j in range(i + 1, expected_m):
            hd = (a ^ words[j]).bit_count()
            if hd < min_d:
                min_d = hd
            assert hd >= d, f"{path.name}: pair ({i},{j}) distance {hd} < {d}"
            pairs += 1
    return min_d, pairs

def main() -> None:
    t0 = time.perf_counter()
    base = pathlib.Path(__file__).parent
    tot_cw = tot_pairs = 0
    for fname, n, d, w, m, prev in TARGETS:
        min_d, pairs = check_code(base / fname, n, d, w, m)
        tot_cw += m
        tot_pairs += pairs
        print(f"PASS A({n},{d},{w}) >= {m} (prev {prev}, +{m-prev}): min_dist={min_d}, pairs={pairs}")
    dt = time.perf_counter() - t0
    print(f"ALL 3 RECORDS PASS: {tot_cw} codewords, {tot_pairs} pairs verified in {dt:.3f}s")

if __name__ == "__main__":
    main()
