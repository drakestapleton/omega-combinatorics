#!/usr/bin/env python3
"""Zero-dependency standalone exact-integer verifier for LABS N=235 (E=3005, F=9.1889) + W5 records."""
import json, pathlib, time

EXPECTED = {
    "w235": (235, 3005, 3101, True),
    "w376": (376, 9524, 9708, False),
    "w377": (377, 9388, 9668, True),
    "w378": (378, 9621, 10037, False),
    "w380": (380, 10118, 10286, False),
    "w404": (404, 11590, 11610, False),
    "w416": (416, 12196, 12276, False),
    "w442": (442, 13781, 13797, False),
}

def labs_energy(spins: list[int]) -> int:
    n = len(spins)
    e = 0
    for k in range(1, n):
        ck = sum(spins[i] * spins[i + k] for i in range(n - k))
        e += ck * ck
    return e

def is_skew_symmetric(spins: list[int]) -> bool:
    n = len(spins)
    if n % 2 == 0:
        return False
    mid = n // 2
    return all(spins[mid + d] == ((-1) ** d) * spins[mid - d] for d in range(1, mid + 1))

def main() -> None:
    t0 = time.perf_counter()
    base = pathlib.Path(__file__).parent
    raw235 = (base / "labs_n235_witness.txt").read_text().strip()
    s235 = [1 if c == "1" else -1 for c in raw235]
    assert len(s235) == 235 and set(raw235) <= {"0", "1"}
    e235 = labs_energy(s235)
    f235 = (235 * 235) / (2 * e235)
    assert e235 == 3005 and is_skew_symmetric(s235)
    print(f"PASS HEADLINE LABS N=235 (skew=True): E={e235} < 3101 (-96), F={f235:.4f}")

    recs = json.loads((base / "labs_w5_all8_witnesses.json").read_text())
    tot_drop = 0
    for key, (n, exp_e, prev_e, exp_skew) in EXPECTED.items():
        bits = recs[key]["bits_01"]
        assert len(bits) == n
        sp = [1 if c == "1" else -1 for c in bits]
        e = labs_energy(sp)
        assert e == exp_e and e < prev_e, f"{key}: E={e} != {exp_e}"
        if exp_skew:
            assert is_skew_symmetric(sp), f"{key}: expected skew-symmetric"
        tot_drop += prev_e - e
        print(f"  PASS {key}: N={n}, E={e} < {prev_e} ({e-prev_e:+d}), F={n*n/(2*e):.4f}, skew={is_skew_symmetric(sp)}")
    dt = time.perf_counter() - t0
    print(f"ALL 8 LABS W5 RECORDS PASS (total dE=-{tot_drop}) in {dt:.3f}s")

if __name__ == "__main__":
    main()
