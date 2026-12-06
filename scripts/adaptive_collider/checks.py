"""Behavior checks. Each failing control must fail for its stated reason."""
import copy
import sys
from common import *


def replay_tests(folder, compiler, dest):
    env = manifest(folder, compiler)
    r = receipt(folder, env)
    assert (r["votes"][:2], r["label"], r["after"]) == ([1, 2], 2, 2)
    buf = packet(r)
    path = dest / (digest(buf)+".receipt")
    for _ in range(2):
        replay(folder, env, buf, ONE, 3, 0)
        if not path.exists():
            path.write_bytes(buf)
        assert path.read_bytes() == buf
    assert len(list(dest.glob("*.receipt"))) == 1
    for name in ("label", "manifest"):
        corrupt = copy.deepcopy(r)
        if name == "label":
            corrupt.update(label=1, after=1)
        else:
            corrupt["manifest"]["programs"]["floor_bits"][1] = "0"*64
        try:
            replay(folder, env, packet(corrupt), ONE, 3, 0)
        except ValueError as e:
            assert str(e) == f"receipt {name} mismatch"
        else:
            raise AssertionError("corrupt receipt accepted")
    fixture = EXP/"fixtures/one-edge.receipt"
    if fixture.exists() and platform.system() == "Linux":
        assert fixture.read_bytes() == buf
    return r


def parity_tests(folder):
    start = cpu()
    audit = {}
    for n, expected in ((3, 7), (4, 40), (5, 357)):
        raw = list(raw_cases(n))
        assert len(raw) == expected
        groups = {}
        for case in raw:
            key = canonical(case)
            depth = labels(folder, case)
            assert groups.setdefault(key, depth) == depth
        # Enumerate complete group actions and check every moved relation maps back.
        assigned = {}
        for key, depth in groups.items():
            assert key == min(orbit(key), key=adjacency)
            for moved in orbit(key):
                assert assigned.setdefault(moved, key) == key
            assert labels(folder, key) == depth
        assert all(assigned[w] == canonical(w) for w in raw)
        audit[n] = {"raw": len(raw), "classes": len(groups), "labeled_orientations": len(assigned)}
    assert labels(folder, FRED) == 4
    assert closure(3,[0,1,2]) == closure(3,[0,1,3])
    for pair, expected in [((0,2),4),((1,4),5)]:
        ds = []
        for u,v in (pair, pair[::-1]):
            rows = list(TRAP[1:])
            rows[v] |= 1 << u
            ds.append(labels(folder, closure(5,rows)))
        assert 1+max(ds) == expected
    for name in ("oracle","reference"):
        for bad in (b"",bytes([3,2,1,0,0,0]), bytes([3,0,8,0,0,0]),ONE+b"x"):
            try:
                value(folder,name,bad)
            except subprocess.CalledProcessError as err:
                assert err.returncode == 61 and not err.stdout
            else:
                raise AssertionError("bad input accepted")
        try:
            value(folder,name,ONE,timeout=0.000001)
        except subprocess.TimeoutExpired:
            pass
        else:
            raise AssertionError("expected unresolved timeout")
    dev, hidden = split()
    return {"audit":audit,"dev":len(dev),"hidden":len(hidden),"cpu_s":cpu()-start}


def proof_check(folder, dest):
    r = receipt(folder, manifest(folder, os.environ["OMC"]))
    source = (ROOT/"proofs/AdaptiveCollider.lean").read_text()
    assert "sorry" not in source and "native_decide" not in source
    votes = str(list(enumerate(r["votes"][:2])))
    after = str([(i,p) for i,p in enumerate(r["votes"][:2]) if r["after"] & 1 << i])
    source += f"\nexample : AdaptiveCollider.accepts {votes} {after} {r['label']} 2 := by decide\n"
    source += f"example : ¬ AdaptiveCollider.accepts {votes} [(0,1)] {r['label']} 1 := by decide\n"
    path = dest/"Projection.lean"
    path.write_text(source)
    result = call([os.environ.get("LEAN","lean"),str(path)],timeout=20)
    for line in result.decode().splitlines():
        if "depends on axioms:" in line:
            assert line.endswith("[propext, Classical.choice, Quot.sound]"), line
    return result.decode()


if __name__ == "__main__":
    command = sys.argv[1]
    with tempfile.TemporaryDirectory() as tmp:
        dest = Path(tmp)
        folder = dest/"bin"
        build(folder)
        if command == "replay":
            print(packet(replay_tests(folder, os.environ["OMC"], dest)).decode(),end="")
        elif command == "parity":
            print(json.dumps(parity_tests(folder),sort_keys=True))
        elif command == "proof":
            print(proof_check(folder,dest))
        elif command in ("council","study"):
            from study import controls
            controls(folder, command)
        elif command == "council-live":
            from council import proposals
            print(encode(proposals(0, dest)).decode())
        else:
            raise SystemExit("unknown check")
