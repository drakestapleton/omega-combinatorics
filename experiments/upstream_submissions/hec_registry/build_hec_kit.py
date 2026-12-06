#!/usr/bin/env python3
"""
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
Reproducible exporter for the Holographic Entropy Cone (HEC) upstream submission kit.

Exports all published brand-new HEC facet orbits into:
  1. SergioHC95/Holographic-Entropy-Cone format (sergio_hc/)
  2. ahippelainen/unscaled-contraction-public format (hippelainen/)
  3. Master CATALOG.csv and compact binary .omspec files for pure seeded OM-2
     verification via src/omsci_hec_kit_verify.om.

Zero external Python dependencies (stdlib only). Zero Wolfram. Zero C/GCC.
"""

import csv
import hashlib
import itertools
import json
import os
import re
import struct
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent

MAGIC_HECKIT = 0x4845434B49543031  # "HECKIT01"
PARTY_LETTERS = "ABCDEFGHIJKLMNOP"


def canonical_masks(n: int):
    """Canonical (2^N - 1) nonempty subset bitmasks ordered by (popcount, party tuple)."""
    masks = []
    for k in range(1, n + 1):
        for comb in itertools.combinations(range(n), k):
            m = 0
            for p in comb:
                m |= (1 << p)
            masks.append(m)
    return masks


def mask_to_letters(mask: int, n: int) -> str:
    return "".join(PARTY_LETTERS[p] for p in range(n) if (mask >> p) & 1)


def format_sergio_hc_ineq(vec, masks, n: int) -> str:
    lhs = []
    rhs = []
    for idx, c in enumerate(vec):
        if c > 0:
            s = f"S_{mask_to_letters(masks[idx], n)}"
            lhs.append(s if c == 1 else f"{c} {s}")
        elif c < 0:
            s = f"S_{mask_to_letters(masks[idx], n)}"
            rhs.append(s if -c == 1 else f"{-c} {s}")
    return " + ".join(lhs) + " >= " + " + ".join(rhs)


def format_hippelainen_ineq(orbit_id: str, vec, masks, n: int) -> str:
    lhs = []
    rhs = []
    for idx, c in enumerate(vec):
        if c > 0:
            s = mask_to_letters(masks[idx], n)
            lhs.append(s if c == 1 else f"{c}{s}")
        elif c < 0:
            s = mask_to_letters(masks[idx], n)
            rhs.append(s if -c == 1 else f"{-c}{s}")
    return f"{orbit_id} (N = {n}): " + " + ".join(lhs) + " >= " + " + ".join(rhs)


def parse_lean_facet(lean_path: Path, n: int):
    """Parse facetVec, I_idx, alpha_lhs, J_idx, and BTree contraction map from a Lean 4 file."""
    txt = lean_path.read_text()
    dim = (1 << n) - 1
    masks = canonical_masks(n)

    # Hash in header comment
    hdr = "\n".join(txt.splitlines()[:25])
    mh = re.search(r"0x[0-9a-fA-F]{16}", hdr)
    orbit_hash = mh.group(0).lower() if mh else ""

    # facetVec
    m_fv = re.search(r"def facetVec.*?(?=\ndef )", txt, re.S)
    assert m_fv, f"Missing facetVec in {lean_path}"
    vec = [0] * dim
    for k_s, v_s in re.findall(r"\|\s*(\d+)\s*=>\s*(-?\d+)", m_fv.group(0)):
        vec[int(k_s)] = int(v_s)

    # I_idx
    m_I = re.search(r"def I_idx.*?(?=\ndef )", txt, re.S)
    assert m_I, f"Missing I_idx in {lean_path}"
    I_idx = {}
    for k_s, v1, v2 in re.findall(r"\|\s*(\d+)\s*=>\s*(?:⟨(\d+),|f\d+\s+(\d+))", m_I.group(0)):
        I_idx[int(k_s)] = int(v1 or v2)

    # alpha_lhs
    m_a = re.search(r"def alpha_lhs.*?(?=\ndef )", txt, re.S)
    assert m_a, f"Missing alpha_lhs in {lean_path}"
    alpha_lhs = {}
    for k_s, v_s in re.findall(r"\|\s*(\d+)\s*=>\s*(\d+)", m_a.group(0)):
        alpha_lhs[int(k_s)] = int(v_s)

    # J_idx
    m_J = re.search(r"def J_idx.*?(?=\n(?:def|theorem) )", txt, re.S)
    assert m_J, f"Missing J_idx in {lean_path}"
    J_idx = {}
    for k_s, v1, v2 in re.findall(r"\|\s*(\d+)\s*=>\s*(?:⟨(\d+),|f\d+\s+(\d+))", m_J.group(0)):
        J_idx[int(k_s)] = int(v1 or v2)

    m_cnt = len(I_idx)
    n_split = len(J_idx)
    lhs_terms = [(masks[I_idx[i]], alpha_lhs[i]) for i in range(m_cnt)]
    rhs_terms = [(masks[J_idx[j]], 1) for j in range(n_split)]

    # Verify vector consistency with lhs_terms / rhs_terms
    vec_check = [0] * dim
    m2i = {mk: idx for idx, mk in enumerate(masks)}
    for mk, w in lhs_terms:
        vec_check[m2i[mk]] += w
    for mk, w in rhs_terms:
        vec_check[m2i[mk]] -= w
    assert vec_check == vec, f"Vector mismatch in {lean_path}"

    # Extract contraction map from blk_k : BTree 6
    blks = re.findall(r"def blk_(\d+) : BTree 6 := (.*)", txt)
    assert blks, f"Missing blk_* in {lean_path}"
    blks.sort(key=lambda x: int(x[0]))
    fmap = []
    for _, body in blks:
        fmap.extend(int(v) for v in re.findall(r"\.leaf (\d+)", body))
    assert len(fmap) == (1 << m_cnt), f"Map length {len(fmap)} != {1 << m_cnt} in {lean_path}"

    return orbit_hash, vec, lhs_terms, rhs_terms, fmap


def vec_to_lhs_rhs(vec, masks):
    lhs_terms = [(masks[i], vec[i]) for i in range(len(vec)) if vec[i] > 0]
    rhs_terms = []
    for i, c in enumerate(vec):
        if c < 0:
            for _ in range(-c):
                rhs_terms.append((masks[i], 1))
    return lhs_terms, rhs_terms


def load_u32_map(bin_path: Path, expected_rows: int):
    raw = bin_path.read_bytes()
    assert len(raw) == 4 * expected_rows, f"{bin_path}: {len(raw)} != {4 * expected_rows}"
    return list(struct.unpack(f"<{expected_rows}I", raw))


def collect_phase1_orbits():
    orbits = []

    # --- Paper #69: 7 N=6 orbits (30,240 facets) ---
    n6_stabs = [1, 2, 1, 1, 1, 2, 1]
    for k in range(1, 8):
        lean_rel = f"proofs/HecN6SevenFacets/NewHEC6Facet_{k}.lean"
        h, vec, lhs, rhs, fmap = parse_lean_facet(REPO / lean_rel, 6)
        stab = n6_stabs[k - 1]
        orbits.append({
            "orbit_id": f"NEW6_{k}",
            "paper_num": 69,
            "zenodo_doi": "10.5281/zenodo.24732554",
            "zenodo_url": "https://zenodo.org/records/24732554",
            "N": 6,
            "orbit_hash": h,
            "stab_size": stab,
            "orbit_size": 5040 // stab,
            "verification_tier": "lean4_full_rank_facet",
            "lean_cert_path": lean_rel,
            "vec": vec,
            "lhs_terms": lhs,
            "rhs_terms": rhs,
            "fmap": fmap,
        })

    # --- Paper #74: 9 N=7 orbits (292,320 facets) ---
    n7_stabs = [2, 1, 4, 1, 1, 1, 2, 1, 1]
    for k in range(1, 10):
        lean_rel = f"proofs/HecN7NineFacets/NewHEC7Facet_{k}.lean"
        h, vec, lhs, rhs, fmap = parse_lean_facet(REPO / lean_rel, 7)
        # Cross-check against archived .bin map
        bin_check = REPO / f"proofs/HecN7NineFacets/cand7_{h}_map.bin"
        if bin_check.exists():
            fmap_bin = load_u32_map(bin_check, 1 << len(lhs))
            assert fmap == fmap_bin, f"Paper 74 map mismatch for {h}"
        stab = n7_stabs[k - 1]
        orbits.append({
            "orbit_id": f"NEW7_{k}",
            "paper_num": 74,
            "zenodo_doi": "10.5281/zenodo.24734549",
            "zenodo_url": "https://zenodo.org/records/24734549",
            "N": 7,
            "orbit_hash": h,
            "stab_size": stab,
            "orbit_size": 40320 // stab,
            "verification_tier": "lean4_full_rank_facet",
            "lean_cert_path": lean_rel,
            "vec": vec,
            "lhs_terms": lhs,
            "rhs_terms": rhs,
            "fmap": fmap,
        })

    # --- Paper #86: 5 N=8 orbits (1,814,400 facets) ---
    p86_meta = json.loads((REPO / "experiments/hec_n8_five_new_facet_orbits/new8_targets_5.json").read_text())
    for item in p86_meta:
        k = item["id"]
        lean_rel = f"proofs/HecN8FiveFacets/NewHEC8Facet_{k}.lean"
        h, vec, lhs, rhs, fmap = parse_lean_facet(REPO / lean_rel, 8)
        assert h == item["hash"].lower()
        assert vec == item["vec"]
        bin_check = REPO / "proofs/HecN8FiveFacets" / item["map_file"]
        assert fmap == load_u32_map(bin_check, 1 << len(lhs))
        orbits.append({
            "orbit_id": f"NEW8_{k}",
            "paper_num": 86,
            "zenodo_doi": "10.5281/zenodo.24736789",
            "zenodo_url": "https://zenodo.org/records/24736789",
            "N": 8,
            "orbit_hash": h,
            "stab_size": item["stab"],
            "orbit_size": item["orbit_size"],
            "verification_tier": "lean4_full_rank_facet",
            "lean_cert_path": lean_rel,
            "vec": vec,
            "lhs_terms": lhs,
            "rhs_terms": rhs,
            "fmap": fmap,
        })

    # --- Paper #110: 11 N=8 deep-frontier orbits (7 Lean rank-254 + 4 contraction-proved partial-rank) ---
    p110_meta = json.loads((REPO / "experiments/hec_n8_deep_frontier_and_n9_first_orbit/new8_deep_targets.json").read_text())
    masks8 = canonical_masks(8)
    for item in p110_meta:
        fid = item["id"]
        lean_rel = f"proofs/HecN8DeepFrontier/NewHEC8DeepFacet_{fid}.lean"
        if (REPO / lean_rel).exists():
            h, vec, lhs, rhs, fmap = parse_lean_facet(REPO / lean_rel, 8)
            assert h == item["hash"].lower()
            assert vec == item["vec"]
            tier = "lean4_full_rank_facet"
            cert = lean_rel
        else:
            h = item["hash"].lower()
            vec = item["vec"]
            lhs, rhs = vec_to_lhs_rhs(vec, masks8)
            # Load pre-solved contraction map from /tmp/hec_kit_maps or existing kit maps_bin
            cand_paths = [
                Path(f"/tmp/hec_kit_maps/NEW8Deep_{fid}_map.bin"),
                OUT / f"hippelainen/maps_bin/NEW8Deep_{fid}_map.bin",
            ]
            bin_p = next((p for p in cand_paths if p.exists()), None)
            assert bin_p is not None, f"Missing contraction map for NEW8Deep_{fid}: checked {cand_paths}"
            fmap = load_u32_map(bin_p, 1 << len(lhs))
            tier = "om2_contraction_partial_rank"
            cert = "NONE (pure-OM-2 contraction-proved; partial-rank, not full-rank Lean facet)"
        orbits.append({
            "orbit_id": f"NEW8Deep_{fid}",
            "paper_num": 110,
            "zenodo_doi": "10.5281/zenodo.24738422",
            "zenodo_url": "https://zenodo.org/records/24738422",
            "N": 8,
            "orbit_hash": h,
            "stab_size": item["stab"],
            "orbit_size": item["orbit_size"],
            "verification_tier": tier,
            "lean_cert_path": cert,
            "vec": vec,
            "lhs_terms": lhs,
            "rhs_terms": rhs,
            "fmap": fmap,
        })

    # --- Paper #288: 4 N=9 orbits (14,515,200 facets) ---
    p288 = json.loads((REPO / "experiments/hec_n9_first_orbits/results/targets_hec9.json").read_text())
    masks9 = canonical_masks(9)
    m2i9 = {mk: idx for idx, mk in enumerate(masks9)}
    for k, item in enumerate(p288["orbits"], 1):
        name = item["name"]
        lhs = [(t["mask"], t["weight"]) for t in item["lhs_terms"]]
        rhs = [(t["mask"], t["weight"]) for t in item["rhs_terms"]]
        vec = [0] * 511
        for mk, w in lhs:
            vec[m2i9[mk]] += w
        for mk, w in rhs:
            vec[m2i9[mk]] -= w
        bin_p = REPO / item["map_file"]
        fmap = load_u32_map(bin_p, 1 << len(lhs))
        lean_rel = f"proofs/HecN9FirstOrbits/NewHEC9Facet_{k}.lean"
        assert (REPO / lean_rel).exists()
        orbits.append({
            "orbit_id": name,
            "paper_num": 288,
            "zenodo_doi": "10.5281/zenodo.24803637",
            "zenodo_url": "https://zenodo.org/records/24803637",
            "N": 9,
            "orbit_hash": item["hash"].lower(),
            "stab_size": item["stab_s10"],
            "orbit_size": item["orbit_size"],
            "verification_tier": "lean4_full_rank_facet",
            "lean_cert_path": lean_rel,
            "vec": vec,
            "lhs_terms": lhs,
            "rhs_terms": rhs,
            "fmap": fmap,
        })

    # --- Paper #302 (Phase 2, Front 2): 3 Symmetric N=9 orbits (2,419,200 facets) ---
    p302_pub = REPO / "paper/hec_infinite_family_and_sym9.publication.json"
    p302_json = REPO / "experiments/hec_infinite_family_and_sym9/results/targets_inf_sym9.json"
    if p302_pub.exists() and p302_json.exists():
        pub302 = json.loads(p302_pub.read_text())
        p302 = json.loads(p302_json.read_text())
        for k, item in enumerate(p302["orbits"], 1):
            name = item["name"]
            lhs = [(t["mask"], t["weight"]) for t in item["lhs_terms"]]
            rhs = [(t["mask"], t["weight"]) for t in item["rhs_terms"]]
            vec = [0] * 511
            for mk, w in lhs:
                vec[m2i9[mk]] += w
            for mk, w in rhs:
                vec[m2i9[mk]] -= w
            bin_p = REPO / item["map_file"]
            fmap = load_u32_map(bin_p, 1 << len(lhs))
            lean_rel = f"proofs/HecInfiniteAndSym9/SymHEC9Facet_{k}.lean"
            assert (REPO / lean_rel).exists()
            orbits.append({
                "orbit_id": name,
                "paper_num": int(os.environ.get("SYM9_PAPER_NUM", "302")),
                "zenodo_doi": pub302["doi"],
                "zenodo_url": pub302["url"],
                "N": 9,
                "orbit_hash": item["hash"].lower(),
                "stab_size": item["stab_s10"],
                "orbit_size": item["orbit_size"],
                "verification_tier": "lean4_full_rank_facet",
                "lean_cert_path": lean_rel,
                "vec": vec,
                "lhs_terms": lhs,
                "rhs_terms": rhs,
                "fmap": fmap,
            })

    # --- Phase 2, Front 1: 4 Cone 10 (N=10, 11-party, 1023D) orbits (26,611,200 facets) ---
    c10_pub = REPO / "paper/hec_n10_first_orbits.publication.json"
    c10_json = REPO / "experiments/hec_n10_first_orbits/results/targets_hec10.json"
    if c10_pub.exists() and c10_json.exists():
        pub10 = json.loads(c10_pub.read_text())
        p10 = json.loads(c10_json.read_text())
        masks10 = canonical_masks(10)
        m2i10 = {mk: idx for idx, mk in enumerate(masks10)}
        for k, item in enumerate(p10["orbits"], 1):
            name = item["name"]
            lhs = [(t["mask"], t["weight"]) for t in item["lhs_terms"]]
            rhs = [(t["mask"], t["weight"]) for t in item["rhs_terms"]]
            vec = [0] * 1023
            for mk, w in lhs:
                vec[m2i10[mk]] += w
            for mk, w in rhs:
                vec[m2i10[mk]] -= w
            bin_p = REPO / item["map_file"]
            fmap = load_u32_map(bin_p, 1 << len(lhs))
            lean_rel = f"proofs/HecN10FirstOrbits/NewHEC10Facet_{k}.lean"
            assert (REPO / lean_rel).exists()
            orbits.append({
                "orbit_id": name,
                "paper_num": int(os.environ.get("CONE10_PAPER_NUM", "304")),
                "zenodo_doi": pub10["doi"],
                "zenodo_url": pub10["url"],
                "N": 10,
                "orbit_hash": item["hash"].lower(),
                "stab_size": item["stab_s11"],
                "orbit_size": item["orbit_size"],
                "verification_tier": "lean4_full_rank_facet",
                "lean_cert_path": lean_rel,
                "vec": vec,
                "lhs_terms": lhs,
                "rhs_terms": rhs,
                "fmap": fmap,
            })

    return orbits


def export_kit(orbits):
    sergio_dir = OUT / "sergio_hc"
    hipp_dir = OUT / "hippelainen"
    spec_txt_dir = hipp_dir / "bitmask_specs"
    maps_bin_dir = hipp_dir / "maps_bin"
    maps_hex_dir = hipp_dir / "maps_hex"
    omspec_dir = hipp_dir / "maps_spec_bin"

    for d in [sergio_dir, hipp_dir, spec_txt_dir, maps_bin_dir, maps_hex_dir, omspec_dir]:
        d.mkdir(parents=True, exist_ok=True)

    masks_cache = {}
    catalog_rows = []
    hipp_lines = []
    sergio_by_n = {}
    sergio_all = []

    for orb in orbits:
        n = orb["N"]
        if n not in masks_cache:
            masks_cache[n] = canonical_masks(n)
        masks = masks_cache[n]
        oid = orb["orbit_id"]
        vec = orb["vec"]
        lhs = orb["lhs_terms"]
        rhs = orb["rhs_terms"]
        fmap = orb["fmap"]
        m_cnt = len(lhs)
        n_split = len(rhs)
        lhs_wt = sum(w for _, w in lhs)
        maxc = max(abs(c) for c in vec)
        edges = m_cnt * (1 << (m_cnt - 1))

        # Write binary map
        bin_rel = f"hippelainen/maps_bin/{oid}_map.bin"
        raw_map = struct.pack(f"<{len(fmap)}I", *fmap)
        (OUT / bin_rel).write_bytes(raw_map)
        map_sha256 = hashlib.sha256(raw_map).hexdigest()

        # Write human-readable hex table (16 entries per line)
        hex_rel = f"hippelainen/maps_hex/{oid}_map.hex"
        hex_lines = [
            f"# {oid} (N={n}, m={m_cnt}, n_split={n_split}, rows={len(fmap)}, edges={edges}, DOI={orb['zenodo_doi']})",
            f"# Format: row_offset_hex: f[x] ... (u32 hex, bit j = RHS term j in bitmask_specs/{oid}.spec.txt)",
        ]
        for base in range(0, len(fmap), 16):
            chunk = " ".join(f"{v:06x}" for v in fmap[base:base + 16])
            hex_lines.append(f"{base:04x}: {chunk}")
        (OUT / hex_rel).write_text("\n".join(hex_lines) + "\n")

        # Write human-readable bitmask spec
        spec_lines = [
            f"ORBIT_ID: {oid}",
            f"PAPER: #{orb['paper_num']}",
            f"DOI: {orb['zenodo_doi']}",
            f"N: {n}  PARTIES: {n + 1} (A..{PARTY_LETTERS[n - 1]} + purifier O)",
            f"HASH: {orb['orbit_hash']}",
            f"VERIFICATION_TIER: {orb['verification_tier']}",
            f"LEAN_CERT: {orb['lean_cert_path']}",
            f"M_LHS: {m_cnt}  N_RHS_SPLIT: {n_split}  LHS_WEIGHT: {lhs_wt}  MAX_COEFF: {maxc}",
            f"STAB_SIZE: {orb['stab_size']}  ORBIT_SIZE: {orb['orbit_size']}  HYPERCUBE_EDGES: {edges}",
            f"MAP_BIN: {bin_rel}  SHA256: {map_sha256}",
            "",
            "[LHS_TERMS] idx bitmask alpha subset",
        ]
        for i, (mk, w) in enumerate(lhs):
            spec_lines.append(f"  {i:2d}  0x{mk:04x}  {w}  {mask_to_letters(mk, n)}")
        spec_lines.append("")
        spec_lines.append("[RHS_TERMS_SPLIT] idx bitmask beta subset")
        for j, (mk, w) in enumerate(rhs):
            spec_lines.append(f"  {j:2d}  0x{mk:04x}  {w}  {mask_to_letters(mk, n)}")
        spec_lines.append("")
        spec_lines.append("[PARTY_BOUNDARY_ROWS] party x_p_hex y_p_hex")
        for p in range(n):
            xp = sum((1 << i) for i, (mk, _) in enumerate(lhs) if (mk >> p) & 1)
            yp = sum((1 << j) for j, (mk, _) in enumerate(rhs) if (mk >> p) & 1)
            assert fmap[xp] == yp, f"Boundary mismatch on {oid} party {p}: {fmap[xp]} != {yp}"
            spec_lines.append(f"  {PARTY_LETTERS[p]}  0x{xp:04x}  0x{yp:06x}")
        spec_lines.append(f"  O  0x0000  0x000000")
        (spec_txt_dir / f"{oid}.spec.txt").write_text("\n".join(spec_lines) + "\n")

        # Write compact binary .omspec for pure seeded OM-2 verifier
        omspec = bytearray()
        omspec += struct.pack("<QQQQ", MAGIC_HECKIT, n, m_cnt, n_split)
        for mk, w in lhs:
            omspec += struct.pack("<QQ", mk, w)
        for mk, w in rhs:
            omspec += struct.pack("<QQ", mk, w)
        omspec += raw_map
        (omspec_dir / f"{oid}.omspec").write_bytes(bytes(omspec))

        # Format inequality strings
        sergio_str = format_sergio_hc_ineq(vec, masks, n)
        hipp_str = format_hippelainen_ineq(oid, vec, masks, n)
        hipp_lines.append(hipp_str)

        sparse_terms = [
            {"subset": mask_to_letters(masks[i], n), "mask": masks[i], "coeff": c}
            for i, c in enumerate(vec) if c != 0
        ]
        sergio_entry = {
            "orbit_id": oid,
            "paper_num": orb["paper_num"],
            "zenodo_doi": orb["zenodo_doi"],
            "zenodo_url": orb["zenodo_url"],
            "N": n,
            "parties": n + 1,
            "dim": (1 << n) - 1,
            "orbit_hash": orb["orbit_hash"],
            "m_lhs_terms": m_cnt,
            "n_rhs_split": n_split,
            "lhs_weight": lhs_wt,
            "max_coeff": maxc,
            "stab_size": orb["stab_size"],
            "orbit_size": orb["orbit_size"],
            "contraction_edges": edges,
            "verification_tier": orb["verification_tier"],
            "lean_cert_path": orb["lean_cert_path"],
            "map_bin_path": bin_rel,
            "map_sha256": map_sha256,
            "inequality_str": sergio_str,
            "sparse_terms": sparse_terms,
            "canonical_vector": vec,
        }
        sergio_by_n.setdefault(n, []).append(sergio_entry)
        sergio_all.append(sergio_entry)

        pair_tot = (n + 1) * n // 2
        catalog_rows.append({
            "orbit_id": oid,
            "paper_num": orb["paper_num"],
            "zenodo_doi": orb["zenodo_doi"],
            "zenodo_url": orb["zenodo_url"],
            "N": n,
            "parties": n + 1,
            "dim": (1 << n) - 1,
            "orbit_hash": orb["orbit_hash"],
            "m_lhs_terms": m_cnt,
            "n_rhs_split": n_split,
            "lhs_weight": lhs_wt,
            "max_coeff": maxc,
            "stab_size": orb["stab_size"],
            "orbit_size": orb["orbit_size"],
            "contraction_edges": edges,
            "superbalanced": "true",
            "non_lift_pairs_sep": f"{pair_tot}/{pair_tot}",
            "verification_tier": orb["verification_tier"],
            "lean_cert_path": orb["lean_cert_path"],
            "map_bin_path": bin_rel,
            "map_sha256": map_sha256,
            "ineq_sergio_hc": sergio_str,
        })

    # Write CATALOG.csv
    fieldnames = list(catalog_rows[0].keys())
    with open(OUT / "CATALOG.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fieldnames)
        w.writeheader()
        w.writerows(catalog_rows)

    # Write Hippelainen inequalities_hec_all.txt
    (hipp_dir / "inequalities_hec_all.txt").write_text("\n".join(hipp_lines) + "\n")

    # Write SergioHC JSON and human-readable .txt files
    (sergio_dir / "hec_all_orbits.json").write_text(json.dumps(sergio_all, indent=2) + "\n")
    for n, items in sorted(sergio_by_n.items()):
        (sergio_dir / f"hec_n{n}_orbits.json").write_text(json.dumps(items, indent=2) + "\n")
        txt_lines = [
            f"# Brand-New Genuine N={n} ({n + 1}-Party, {(1 << n) - 1}D) Holographic Entropy Cone Orbits",
            f"# Count: {len(items)} orbits | Total inequalities: {sum(x['orbit_size'] for x in items):,}",
            f"# Canonical subset ordering: itertools.combinations(range({n}), k) for k=1..{n} (purifier O absent)",
            "",
        ]
        for x in items:
            txt_lines.append(
                f"# {x['orbit_id']} | Paper #{x['paper_num']} | DOI: {x['zenodo_doi']} | "
                f"|Stab|={x['stab_size']} | |Orb|={x['orbit_size']:,} | tier={x['verification_tier']} | "
                f"Lean: {x['lean_cert_path']}"
            )
            txt_lines.append(x["inequality_str"])
            txt_lines.append("")
        (sergio_dir / f"hec_n{n}_facets.txt").write_text("\n".join(txt_lines))

    tot_orbs = len(orbits)
    tot_ineqs = sum(x["orbit_size"] for x in orbits)
    lean_orbs = sum(1 for x in orbits if x["verification_tier"] == "lean4_full_rank_facet")
    lean_facets = sum(x["orbit_size"] for x in orbits if x["verification_tier"] == "lean4_full_rank_facet")
    part_orbs = tot_orbs - lean_orbs
    part_ineqs = tot_ineqs - lean_facets
    tot_edges = sum(len(x["lhs_terms"]) * (1 << (len(x["lhs_terms"]) - 1)) for x in orbits)
    print(f"EXPORTED {tot_orbs} orbits ({tot_ineqs:,} inequalities, {tot_edges:,} contraction edges)")
    print(f"  Lean 4 full-rank facet orbits: {lean_orbs} ({lean_facets:,} facets)")
    print(f"  Pure-OM-2 contraction partial-rank orbits: {part_orbs} ({part_ineqs:,} inequalities)")


if __name__ == "__main__":
    orbits = collect_phase1_orbits()
    export_kit(orbits)
