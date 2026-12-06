#!/usr/bin/env python3
"""
Automated Wave Verification, Brouwer $BASE=16 Exporter, BCH Coset Analyzer,
Zero-Mathlib Lean 4.36.0 Codegen, and Pure-OM-2 OMSC01 Witness Generator
for the Brouwer d=12 Constant-Weight Code World-Record Campaign.

SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
"""

import argparse
import hashlib
import json
import math
import os
import subprocess
import sys
from collections import Counter

BCH_BASIS_MSB = [
    0x967C6EA0,
    0x2CF8DD42,
    0x59F1BA84,
    0xB3E37508,
    0x67C6EA12,
    0xFB8AD0C8,
    0x193EE2B4,
    0x56864FB8,
    0xF715A192,
    0x327DC568,
    0xFFFFFFFF,
]

BCH_BASIS_Z5 = [
    0x6B208368,
    0x25A4063A,
    0x11E3881A,
    0x08368D64,
    0x05E02785,
    0x03F6C26E,
    0x011086FD,
    0x009E142F,
    0x0075F3E5,
    0x002CAEA3,
    0xFFFFFFFF,
]

BCH_BASIS = BCH_BASIS_MSB
BCH_BASES = [("msb", BCH_BASIS_MSB), ("z5_cyclic", BCH_BASIS_Z5)]

FNV_OFF = 14695981039346656037
FNV_PRM = 1099511628211


def fnv64_words(words: list[int]) -> int:
    h = FNV_OFF
    for w in words:
        h = ((h ^ w) * FNV_PRM) & 0xFFFFFFFFFFFFFFFF
    return h


def load_binary_code(path: str) -> tuple[int, int, list[int], list[str], str]:
    raw = open(path, "rb").read()
    sha = hashlib.sha256(raw).hexdigest()
    lines = [
        ln.strip()
        for ln in raw.decode("utf-8").splitlines()
        if ln.strip() and not ln.strip().startswith("#")
    ]
    if not lines:
        raise ValueError(f"Empty code file: {path}")
    n = len(lines[0])
    w = lines[0].count("1")
    words: list[int] = []
    seen: set[int] = set()
    for idx, s in enumerate(lines):
        if len(s) != n:
            raise ValueError(f"{path}:{idx}: length {len(s)} != {n}")
        if any(ch not in ("0", "1") for ch in s):
            raise ValueError(f"{path}:{idx}: non-binary char")
        if s.count("1") != w:
            raise ValueError(f"{path}:{idx}: weight {s.count('1')} != {w}")
        v = int(s, 2)
        if v in seen:
            raise ValueError(f"{path}:{idx}: duplicate word {s}")
        seen.add(v)
        words.append(v)
    return n, w, words, lines, sha


def verify_code_exhaustive(n: int, d: int, w: int, words: list[int]) -> dict:
    m = len(words)
    min_d = n + 1
    max_ov = -1
    pairs = 0
    lim = 1 << n
    for idx, x in enumerate(words):
        if x < 0 or x >= lim or x.bit_count() != w:
            raise ValueError(f"Invalid word at index {idx}: 0x{x:x}")
    for i in range(m):
        xi = words[i]
        for j in range(i + 1, m):
            xj = words[j]
            pairs += 1
            dist = (xi ^ xj).bit_count()
            ov = (xi & xj).bit_count()
            if dist < min_d:
                min_d = dist
            if ov > max_ov:
                max_ov = ov
            if dist < d:
                raise ValueError(f"Distance violation pair ({i},{j}): dist={dist} < d={d}")
    return {
        "n": n,
        "d": d,
        "w": w,
        "M": m,
        "pairs": pairs,
        "min_d": min_d,
        "max_ov": max_ov,
        "fnv64": f"{fnv64_words(words):016x}",
    }


def gf2_affine_dim(words: list[int]) -> int:
    if len(words) <= 1:
        return 0
    x0 = words[0]
    basis: list[int] = []
    for x in words[1:]:
        v = x ^ x0
        for b in basis:
            if (v ^ b) < v:
                v ^= b
        if v:
            basis.append(v)
            basis.sort(reverse=True)
    return len(basis)


def build_bch_table(basis: list[int] | None = None) -> tuple[list[int], dict[int, int]]:
    if basis is None:
        basis = BCH_BASIS
    table = [0] * 2048
    for m in range(2048):
        v = 0
        for k in range(11):
            if (m >> k) & 1:
                v ^= basis[k]
        table[m] = v
    inv = {v: m for m, v in enumerate(table)}
    return table, inv


def build_bch_parity_check(basis: list[int] | None = None) -> list[int]:
    """Return 21 parity-check rows H_r (as 32-bit ints) such that H_r . x = 0 iff x in basis span."""
    if basis is None:
        basis = BCH_BASIS
    # Row-reduce the 11x32 generator matrix G
    rows = list(basis)
    pivots: list[int] = []
    r = 0
    for col in range(31, -1, -1):
        piv = None
        for i in range(r, len(rows)):
            if (rows[i] >> col) & 1:
                piv = i
                break
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and ((rows[i] >> col) & 1):
                rows[i] ^= rows[r]
        pivots.append(col)
        r += 1
    piv_set = set(pivots)
    free_cols = [c for c in range(31, -1, -1) if c not in piv_set]
    h_rows: list[int] = []
    for fc in free_cols:
        h = 1 << fc
        for idx, pc in enumerate(pivots):
            if (rows[idx] >> fc) & 1:
                h |= 1 << pc
        h_rows.append(h)
    # Sanity check: H * G^T = 0
    for hr in h_rows:
        for bv in basis:
            assert ((hr & bv).bit_count() & 1) == 0
    return h_rows


def bch_syndrome(x: int, h_rows: list[int]) -> int:
    s = 0
    for idx, hr in enumerate(h_rows):
        if (x & hr).bit_count() & 1:
            s |= 1 << idx
    return s


def detect_bch_coset(n: int, words: list[int]) -> dict | None:
    """Detect maximum-cardinality subset belonging to a single [32,11,12] BCH coset (for n=32)."""
    if n != 32:
        return None
    best_res: dict | None = None
    for bname, basis in BCH_BASES:
        bch_table, bch_inv = build_bch_table(basis)
        h_rows = build_bch_parity_check(basis)
        groups: dict[int, list[int]] = {}
        for x in words:
            s = bch_syndrome(x, h_rows)
            groups.setdefault(s, []).append(x)
        _, best_grp = max(groups.items(), key=lambda kv: len(kv[1]))
        if len(best_grp) < 64:
            continue
        if best_res is not None and len(best_grp) <= len(best_res["base_words"]):
            continue
        e = best_grp[0]
        base_set = set(best_grp)
        idxs = sorted(bch_inv[x ^ e] for x in best_grp)
        base_words = [e ^ bch_table[m] for m in idxs]
        ext_words = sorted(x for x in words if x not in base_set)
        assert len(base_words) + len(ext_words) == len(words)
        assert set(base_words) | set(ext_words) == set(words)
        best_res = {
            "basis_name": bname,
            "basis": basis,
            "e": e,
            "smask": 0,
            "svals": 0,
            "idxs": idxs,
            "base_words": base_words,
            "ext_words": ext_words,
        }
    return best_res


def export_brouwer_hex(n: int, d: int, w: int, words: list[int], out_dir: str) -> tuple[str, str]:
    os.makedirs(out_dir, exist_ok=True)
    hex_digits = (n + 3) // 4
    fname = f"a{n}.{d}.{w}.{len(words)}H"
    out_path = os.path.join(out_dir, fname)
    with open(out_path, "w", encoding="utf-8") as fh:
        fh.write("$BASE=16\n")
        for x in words:
            fh.write(f"{x:0{hex_digits}X}\n")
    # Round-trip verify the exported $BASE=16 file
    rt_lines = [ln.strip() for ln in open(out_path, encoding="utf-8") if ln.strip()]
    assert rt_lines[0] == "$BASE=16"
    rt_words = [int(h, 16) for h in rt_lines[1:]]
    assert rt_words == words, f"Round-trip mismatch in {out_path}"
    verify_code_exhaustive(n, d, w, rt_words)
    sha = hashlib.sha256(open(out_path, "rb").read()).hexdigest()
    return out_path, sha


def format_hex_list(vals: list[int], per_line: int = 8, hex_width: int = 8) -> str:
    rows = []
    for i in range(0, len(vals), per_line):
        chunk = vals[i : i + per_line]
        rows.append("  " + ", ".join(f"0x{v:0{hex_width}x}" for v in chunk))
    return "[\n" + ",\n".join(rows) + "\n]"


def format_nat_list(vals: list[int], per_line: int = 16) -> str:
    rows = []
    for i in range(0, len(vals), per_line):
        chunk = vals[i : i + per_line]
        rows.append("  " + ", ".join(str(v) for v in chunk))
    return "[\n" + ",\n".join(rows) + "\n]"


LEAN_PREAMBLE = r"""/-
SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
{lean_rel_path}

Zero-Mathlib, purely kernel-reduced Lean 4.36.0 semantic proof certifying
live December 2026 Brouwer constant-weight code A(n, 12, w) world records
discovered by Pure Seeded OM-2 + live 48-SM Blackwell GB10 (SM121):
{header_summary}

Proof architecture (100% kernel-reduced, 0 sorry, 0 native_decide, standard core axioms only):
  * Canonical bitwise semantics: weightN, hammingDistN, overlapN, IsConstantWeightCode
  * Exact identity: hammingDistN n x y + 2 * overlapN n x y = weightN n x + weightN n y
  * Verified fast popcount32 soundness into weightN
  * Linearity & exhaustive minimum weight (>= 12) of the [32, 11, 12] extended dual BCH code
  * Chunked kernel-reduced soundness bridges:
      - bch_extension_sound (O(M) BCH coset base + chunked cross/ext verification)
      - direct_code_sound (chunked exhaustive C(M,2) verification for arbitrary non-BCH codes)
  * 5 broken-model negative controls (`neg_ctrl_*`)
-/

set_option maxRecDepth 32768

namespace {namespace}

-- ============================================================
-- 1. Canonical Bitwise Constant-Weight Code Semantics
-- ============================================================

def bitVal (x i : Nat) : Nat :=
  if x.testBit i then 1 else 0

def weightN : Nat → Nat → Nat
  | 0, _ => 0
  | n + 1, x => weightN n x + bitVal x n

def hammingDistN (n x y : Nat) : Nat :=
  weightN n (x ^^^ y)

def overlapN (n x y : Nat) : Nat :=
  weightN n (x &&& y)

/-- Canonical semantic predicate: C is an (n, d, w) constant-weight binary code. -/
def IsConstantWeightCode (n d w : Nat) (C : List Nat) : Prop :=
  (∀ x ∈ C, x < 2 ^ n ∧ weightN n x = w) ∧
  C.Pairwise (fun x y => x ≠ y ∧ d ≤ hammingDistN n x y)

theorem weightN_zero (n : Nat) : weightN n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ k ih => simp [weightN, bitVal, ih]

theorem hammingDistN_self (n x : Nat) : hammingDistN n x x = 0 := by
  unfold hammingDistN
  rw [Nat.xor_self]
  exact weightN_zero n

theorem bitVal_xor_add_two_and (x y i : Nat) :
    bitVal (x ^^^ y) i + 2 * bitVal (x &&& y) i = bitVal x i + bitVal y i := by
  simp only [bitVal, Nat.testBit_xor, Nat.testBit_and]
  cases x.testBit i <;> cases y.testBit i <;> rfl

theorem hammingDist_add_two_overlap (n x y : Nat) :
    hammingDistN n x y + 2 * overlapN n x y = weightN n x + weightN n y := by
  unfold hammingDistN overlapN
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [weightN]
    have hb := bitVal_xor_add_two_and x y k
    omega

theorem hammingDistN_comm (n x y : Nat) :
    hammingDistN n x y = hammingDistN n y x := by
  unfold hammingDistN
  rw [Nat.xor_comm]

theorem xor_coset_isometry (n e a b : Nat) :
    hammingDistN n (e ^^^ a) (e ^^^ b) = hammingDistN n a b := by
  unfold hammingDistN
  have h : (e ^^^ a) ^^^ (e ^^^ b) = a ^^^ b := by
    rw [Nat.xor_comm e a, Nat.xor_assoc, ← Nat.xor_assoc e e b, Nat.xor_self, Nat.zero_xor]
  rw [h]

theorem weightN_lt_pow2_of_eq (n x y : Nat)
    (h : ∀ i, i < n → x.testBit i = y.testBit i) :
    weightN n x = weightN n y := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [weightN, bitVal]
    rw [ih (fun i hi => h i (Nat.lt_succ_of_lt hi)), h k (Nat.lt_succ_self k)]

-- ============================================================
-- 2. Fast Kernel-Reduced Popcount32 & Soundness into weightN
-- ============================================================

def popcount8 (b : Nat) : Nat :=
  let b := b &&& 0xFF
  let b := (b &&& 0x55) + ((b >>> 1) &&& 0x55)
  let b := (b &&& 0x33) + ((b >>> 2) &&& 0x33)
  (b + (b >>> 4)) &&& 0x0F

def popcount32 (x : Nat) : Nat :=
  popcount8 (x &&& 0xFF) +
  popcount8 ((x >>> 8) &&& 0xFF) +
  popcount8 ((x >>> 16) &&& 0xFF) +
  popcount8 ((x >>> 24) &&& 0xFF)

def checkPop8 : Nat → Bool
  | 0 => true
  | k + 1 => if popcount8 k == weightN 8 k then checkPop8 k else false

theorem checkPop8_ok : checkPop8 256 = true := rfl

theorem checkPop8_sound (m : Nat) (h : checkPop8 m = true) :
    ∀ b < m, popcount8 b = weightN 8 b := by
  induction m with
  | zero => intro b hb; omega
  | succ k ih =>
    unfold checkPop8 at h
    split at h
    · next hEq =>
      intro b hb
      by_cases hbk : b = k
      · subst hbk; exact beq_iff_eq.mp hEq
      · exact ih h b (by omega)
    · cases h

theorem popcount8_eq_weightN8 (b : Nat) (hb : b < 256) :
    popcount8 b = weightN 8 b :=
  checkPop8_sound 256 checkPop8_ok b hb

theorem weightN_shift_add (a b x : Nat) :
    weightN (a + b) x = weightN a x + weightN b (x >>> a) := by
  induction b with
  | zero => simp [weightN]
  | succ k ih =>
    rw [← Nat.add_assoc, weightN, ih, weightN]
    have hbit : bitVal x (a + k) = bitVal (x >>> a) k := by
      unfold bitVal
      rw [Nat.testBit_shiftRight]
    rw [hbit]
    omega

theorem weightN_and_mask8 (x : Nat) :
    weightN 8 (x &&& 0xFF) = weightN 8 x := by
  apply weightN_lt_pow2_of_eq
  intro i hi
  rw [Nat.testBit_and]
  have hff : (0xFF : Nat).testBit i = true := by
    have : (0xFF : Nat) = 2 ^ 8 - 1 := rfl
    rw [this, Nat.testBit_two_pow_sub_one]
    simp [hi]
  simp [hff]

theorem and_0xFF_lt_256 (x : Nat) : (x &&& 0xFF) < 256 := by
  have : 256 = 2 ^ 8 := rfl
  rw [this]
  exact Nat.and_lt_two_pow x (by decide : 0xFF < 2 ^ 8)

theorem popcount32_eq_weightN32 (x : Nat) : popcount32 x = weightN 32 x := by
  unfold popcount32
  rw [popcount8_eq_weightN8 _ (and_0xFF_lt_256 _),
      popcount8_eq_weightN8 _ (and_0xFF_lt_256 _),
      popcount8_eq_weightN8 _ (and_0xFF_lt_256 _),
      popcount8_eq_weightN8 _ (and_0xFF_lt_256 _)]
  rw [weightN_and_mask8, weightN_and_mask8, weightN_and_mask8, weightN_and_mask8]
  have h1 : weightN 32 x = weightN 24 x + weightN 8 (x >>> 24) := weightN_shift_add 24 8 x
  have h2 : weightN 24 x = weightN 16 x + weightN 8 (x >>> 16) := weightN_shift_add 16 8 x
  have h3 : weightN 16 x = weightN 8 x + weightN 8 (x >>> 8) := weightN_shift_add 8 8 x
  omega

theorem weightN_eq_popcount32_of_lt (n x : Nat) (hn : n ≤ 32) (hx : x < 2 ^ n) :
    weightN n x = popcount32 x := by
  rw [popcount32_eq_weightN32]
  have hsub : 32 = n + (32 - n) := by omega
  rw [hsub, weightN_shift_add]
  have hz : x >>> n = 0 := by
    rw [Nat.shiftRight_eq_div_pow]
    exact Nat.div_eq_of_lt hx
  rw [hz, weightN_zero]
  omega

-- ============================================================
-- 3. Pure [32, 11, 12] Extended Dual BCH Code & Linearity Proof
-- ============================================================

def bchBasis : List Nat :=
  [{bch_basis_lean}]

def linComb : Nat → List Nat → Nat
  | _, [] => 0
  | m, v :: vs => (if m.testBit 0 then v else 0) ^^^ linComb (m >>> 1) vs

def bchWord (m : Nat) : Nat := linComb m bchBasis

theorem xor_interleave (a b c d : Nat) :
    (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  rw [Nat.xor_assoc, ← Nat.xor_assoc b c d, Nat.xor_comm b c, Nat.xor_assoc c b d, ← Nat.xor_assoc]

theorem linComb_xor : ∀ (vs : List Nat) (a b : Nat),
    linComb a vs ^^^ linComb b vs = linComb (a ^^^ b) vs := by
  intro vs
  induction vs with
  | nil => intro a b; simp [linComb]
  | cons v rest ih =>
    intro a b
    simp only [linComb]
    rw [xor_interleave, ih]
    have hbit : (if a.testBit 0 then v else 0) ^^^ (if b.testBit 0 then v else 0) =
                (if (a ^^^ b).testBit 0 then v else 0) := by
      rw [Nat.testBit_xor]
      cases a.testBit 0 <;> cases b.testBit 0 <;> simp
    have hshr : (a >>> 1) ^^^ (b >>> 1) = (a ^^^ b) >>> 1 := by
      apply Nat.eq_of_testBit_eq
      intro i
      simp [Nat.testBit_xor, Nat.testBit_shiftRight]
    rw [hbit, hshr]

theorem bchWord_xor (a b : Nat) :
    bchWord a ^^^ bchWord b = bchWord (a ^^^ b) :=
  linComb_xor bchBasis a b

def checkBchMinWeight : Nat → Bool
  | 0 => true
  | k + 1 =>
    if 12 ≤ popcount32 (bchWord (k + 1)) then checkBchMinWeight k else false

theorem checkBchMinWeight_ok : checkBchMinWeight 2047 = true := rfl

theorem checkBchMinWeight_sound (M : Nat) (h : checkBchMinWeight M = true) :
    ∀ m, 1 ≤ m → m ≤ M → 12 ≤ weightN 32 (bchWord m) := by
  induction M with
  | zero => intro m h1 h2; omega
  | succ k ih =>
    unfold checkBchMinWeight at h
    split at h
    · next hge =>
      intro m h1 h2
      by_cases hmk : m = k + 1
      · subst hmk
        rw [← popcount32_eq_weightN32]
        exact hge
      · exact ih h m h1 (by omega)
    · cases h

theorem bch32_min_weight (m : Nat) (h1 : 1 ≤ m) (h2 : m < 2048) :
    12 ≤ weightN 32 (bchWord m) :=
  checkBchMinWeight_sound 2047 checkBchMinWeight_ok m h1 (by omega)

-- ============================================================
-- 4. Generic Chunked Kernel Verifiers (BCH-Core & General Direct)
-- ============================================================

def checkWordValid (n w x : Nat) : Bool :=
  (x < 2 ^ n) && (popcount32 x == w)

def checkDistAgainst (d x : Nat) : List Nat → Bool
  | [] => true
  | y :: ys => if d ≤ popcount32 (x ^^^ y) then checkDistAgainst d x ys else false

def checkPairs (d : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkDistAgainst d x xs then checkPairs d xs else false

def checkCross (d : Nat) (rhs : List Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkDistAgainst d x rhs then checkCross d rhs xs else false

def checkValidList (n w : Nat) : List Nat → Bool
  | [] => true
  | x :: xs => if checkWordValid n w x then checkValidList n w xs else false

def checkBchBaseOne (e w m : Nat) : Bool :=
  let y := e ^^^ bchWord m
  (m < 2048) && (y < 2 ^ 32) && (popcount32 y == w)

def checkBchBaseIdxs (e w : Nat) : List Nat → Bool
  | [] => true
  | [m] => checkBchBaseOne e w m
  | m1 :: m2 :: rest =>
    if checkBchBaseOne e w m1 then
      if m1 < m2 then checkBchBaseIdxs e w (m2 :: rest) else false
    else false

theorem checkDistAgainst_sound (n d x : Nat) (hn : n ≤ 32) (hx : x < 2 ^ n)
    (hd : 1 ≤ d) :
    ∀ L, (∀ y ∈ L, y < 2 ^ n) → checkDistAgainst d x L = true →
      ∀ y ∈ L, x ≠ y ∧ d ≤ hammingDistN n x y := by
  intro L hL hchk
  induction L with
  | nil => intro _ h; cases h
  | cons y ys ih =>
    unfold checkDistAgainst at hchk
    split at hchk
    · next hge =>
      have hy : y < 2 ^ n := hL y (List.mem_cons_self ..)
      have hxy : (x ^^^ y) < 2 ^ n := Nat.xor_lt_two_pow hx hy
      have hdist : d ≤ hammingDistN n x y := by
        unfold hammingDistN
        rw [weightN_eq_popcount32_of_lt n (x ^^^ y) hn hxy]
        exact hge
      have hne : x ≠ y := by
        intro heq
        subst heq
        rw [hammingDistN_self] at hdist
        omega
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hys
      · exact ⟨hne, hdist⟩
      · exact ih (fun u hu => hL u (List.mem_cons_of_mem y hu)) hchk z hys
    · cases hchk

theorem checkValidList_sound (n w : Nat) (hn : n ≤ 32) :
    ∀ L, checkValidList n w L = true → ∀ x ∈ L, x < 2 ^ n ∧ weightN n x = w := by
  intro L h
  induction L with
  | nil => intro _ hm; cases hm
  | cons x xs ih =>
    unfold checkValidList at h
    split at h
    · next hxv =>
      simp only [checkWordValid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hxv
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hxs
      · exact ⟨hxv.1, by rw [weightN_eq_popcount32_of_lt n z hn hxv.1]; exact hxv.2⟩
      · exact ih h z hxs
    · cases h

theorem checkPairs_sound (n d : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) :
    ∀ L, (∀ x ∈ L, x < 2 ^ n) → checkPairs d L = true →
      L.Pairwise (fun x y => x ≠ y ∧ d ≤ hammingDistN n x y) := by
  intro L hL hchk
  induction L with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    unfold checkPairs at hchk
    split at hchk
    · next hda =>
      have hx : x < 2 ^ n := hL x (List.mem_cons_self ..)
      have hxs : ∀ y ∈ xs, y < 2 ^ n := fun y hy => hL y (List.mem_cons_of_mem x hy)
      exact List.pairwise_cons.mpr ⟨checkDistAgainst_sound n d x hn hx hd xs hxs hda, ih hxs hchk⟩
    · cases hchk

theorem checkCross_sound (n d : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) (rhs : List Nat)
    (hrhs : ∀ y ∈ rhs, y < 2 ^ n) :
    ∀ lhs, (∀ x ∈ lhs, x < 2 ^ n) → checkCross d rhs lhs = true →
      ∀ x ∈ lhs, ∀ y ∈ rhs, x ≠ y ∧ d ≤ hammingDistN n x y := by
  intro lhs hlhs hchk
  induction lhs with
  | nil => intro _ h; cases h
  | cons x xs ih =>
    unfold checkCross at hchk
    split at hchk
    · next hda =>
      have hx : x < 2 ^ n := hlhs x (List.mem_cons_self ..)
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hxs
      · exact checkDistAgainst_sound n d z hn hx hd rhs hrhs hda
      · exact ih (fun u hu => hlhs u (List.mem_cons_of_mem x hu)) hchk z hxs
    · cases hchk

theorem checkCross_append_left (d : Nat) (rhs L1 L2 : List Nat)
    (h1 : checkCross d rhs L1 = true) (h2 : checkCross d rhs L2 = true) :
    checkCross d rhs (L1 ++ L2) = true := by
  induction L1 with
  | nil => exact h2
  | cons x xs ih =>
    rw [List.cons_append]
    unfold checkCross at h1 ⊢
    split at h1
    · next hda =>
      simp only [hda, ↓reduceIte]
      exact ih h1
    · cases h1

theorem checkValidList_append (n w : Nat) (L1 L2 : List Nat)
    (h1 : checkValidList n w L1 = true) (h2 : checkValidList n w L2 = true) :
    checkValidList n w (L1 ++ L2) = true := by
  induction L1 with
  | nil => exact h2
  | cons x xs ih =>
    rw [List.cons_append]
    unfold checkValidList at h1 ⊢
    split at h1
    · next hv =>
      simp only [hv, ↓reduceIte]
      exact ih h1
    · cases h1

theorem code_append_sound (n d w : Nat) (C1 C2 : List Nat)
    (h1 : IsConstantWeightCode n d w C1)
    (h2 : IsConstantWeightCode n d w C2)
    (hc : ∀ x ∈ C1, ∀ y ∈ C2, x ≠ y ∧ d ≤ hammingDistN n x y) :
    IsConstantWeightCode n d w (C1 ++ C2) := by
  constructor
  · intro z hz
    rcases List.mem_append.mp hz with hz1 | hz2
    · exact h1.1 z hz1
    · exact h2.1 z hz2
  · rw [List.pairwise_append]
    exact ⟨h1.2, h2.2, hc⟩

theorem direct_chunk_sound (n d w : Nat) (hn : n ≤ 32) (hd : 1 ≤ d) (C : List Nat)
    (hv : checkValidList n w C = true) (hp : checkPairs d C = true) :
    IsConstantWeightCode n d w C := by
  have hval := checkValidList_sound n w hn C hv
  exact ⟨hval, checkPairs_sound n d hn hd C (fun x hx => (hval x hx).1) hp⟩

theorem checkBchBaseOne_sound (e w m : Nat) (h : checkBchBaseOne e w m = true) :
    m < 2048 ∧ (e ^^^ bchWord m) < 2 ^ 32 ∧ popcount32 (e ^^^ bchWord m) = w := by
  unfold checkBchBaseOne at h
  dsimp only at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem checkBchBaseIdxs_sound (e w : Nat) :
    ∀ L, checkBchBaseIdxs e w L = true →
      L.Pairwise (· < ·) ∧
      (∀ m ∈ L, m < 2048 ∧ (e ^^^ bchWord m) < 2 ^ 32 ∧ popcount32 (e ^^^ bchWord m) = w) := by
  intro L
  induction L with
  | nil => intro _; exact ⟨List.Pairwise.nil, by intro _ h; cases h⟩
  | cons a rest ih =>
    cases rest with
    | nil =>
      intro h
      unfold checkBchBaseIdxs at h
      have ha := checkBchBaseOne_sound e w a h
      refine ⟨List.pairwise_singleton .., ?_⟩
      intro m hm
      rcases List.mem_cons.mp hm with rfl | hnil
      · exact ha
      · cases hnil
    | cons c cs =>
      intro h
      unfold checkBchBaseIdxs at h
      split at h
      · next ha1 =>
        split at h
        · next hac =>
          have ha := checkBchBaseOne_sound e w a ha1
          rcases ih h with ⟨hpw, hmem⟩
          have hcpw : ∀ u ∈ cs, c < u := (List.pairwise_cons.mp hpw).1
          have hall : ∀ b ∈ c :: cs, a < b := by
            intro b hb
            rcases List.mem_cons.mp hb with rfl | hcs
            · exact hac
            · exact Nat.lt_trans hac (hcpw b hcs)
          refine ⟨List.pairwise_cons.mpr ⟨hall, hpw⟩, ?_⟩
          intro m hm
          rcases List.mem_cons.mp hm with rfl | hrest
          · exact ha
          · exact hmem m hrest
        · cases h
      · cases h

theorem bch_base_code_sound (w e : Nat) (idxs baseWords : List Nat)
    (hBaseEq : idxs.map (fun m => e ^^^ bchWord m) = baseWords)
    (hBaseOk : checkBchBaseIdxs e w idxs = true) :
    IsConstantWeightCode 32 12 w baseWords := by
  rcases checkBchBaseIdxs_sound e w idxs hBaseOk with ⟨hlt, hmem⟩
  rw [← hBaseEq]
  constructor
  · intro z hz
    rcases List.mem_map.mp hz with ⟨m, hm, rfl⟩
    rcases hmem m hm with ⟨_, hlt32, hpop⟩
    exact ⟨hlt32, by rw [← popcount32_eq_weightN32]; exact hpop⟩
  · rw [List.pairwise_map]
    have himp : idxs.Pairwise (fun m1 m2 => m1 < m2 ∧ m1 < 2048 ∧ m2 < 2048) := by
      clear hBaseEq hBaseOk
      induction idxs with
      | nil => exact List.Pairwise.nil
      | cons a t ih =>
        have hpw := List.pairwise_cons.mp hlt
        have ha := (hmem a (List.mem_cons_self ..)).1
        refine List.pairwise_cons.mpr ⟨?_, ih hpw.2 (fun u hu => hmem u (List.mem_cons_of_mem a hu))⟩
        intro b hb
        exact ⟨hpw.1 b hb, ha, (hmem b (List.mem_cons_of_mem a hb)).1⟩
    refine himp.imp ?_
    intro m1 m2 ⟨h12, hm1, hm2⟩
    have hxor_ne : m1 ^^^ m2 ≠ 0 := by
      intro h0
      have heq : m1 = m2 := by
        have := congrArg (· ^^^ m2) h0
        rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero, Nat.zero_xor] at this
        exact this
      omega
    have hxor_lt : m1 ^^^ m2 < 2048 := by
      have h2048 : 2048 = 2 ^ 11 := rfl
      rw [h2048] at hm1 hm2 ⊢
      exact Nat.xor_lt_two_pow hm1 hm2
    have hdist : 12 ≤ hammingDistN 32 (e ^^^ bchWord m1) (e ^^^ bchWord m2) := by
      rw [xor_coset_isometry]
      unfold hammingDistN
      rw [bchWord_xor]
      exact bch32_min_weight (m1 ^^^ m2) (by omega) hxor_lt
    have hne : (e ^^^ bchWord m1) ≠ (e ^^^ bchWord m2) := by
      intro heq
      rw [heq, hammingDistN_self] at hdist
      omega
    exact ⟨hne, hdist⟩

theorem bch_extension_sound (w e : Nat) (idxs baseWords ext : List Nat)
    (hBaseEq : idxs.map (fun m => e ^^^ bchWord m) = baseWords)
    (hBaseOk : checkBchBaseIdxs e w idxs = true)
    (hExtOk : IsConstantWeightCode 32 12 w ext)
    (hCross : checkCross 12 baseWords ext = true) :
    IsConstantWeightCode 32 12 w (baseWords ++ ext) := by
  have hBase := bch_base_code_sound w e idxs baseWords hBaseEq hBaseOk
  have hCrossRel := checkCross_sound 32 12 (by decide) (by decide) baseWords
    (fun b hb => (hBase.1 b hb).1) ext (fun u hu => (hExtOk.1 u hu).1) hCross
  refine code_append_sound 32 12 w baseWords ext hBase hExtOk ?_
  intro b hb u hu
  have hrel := hCrossRel u hu b hb
  exact ⟨Ne.symm hrel.1, by rw [hammingDistN_comm]; exact hrel.2⟩
"""


def gen_chunked_direct_code_lean(
    tag: str, n: int, d: int, w: int, words: list[int], chunk_size: int = 32
) -> tuple[str, str]:
    """Generate chunked pure-rfl Lean proof of IsConstantWeightCode n d w code_<tag>."""
    chunks = [words[i : i + chunk_size] for i in range(0, len(words), chunk_size)]
    nc = len(chunks)
    hex_w = (n + 3) // 4
    lines: list[str] = []
    for ci, ch in enumerate(chunks):
        lines.append(f"def {tag}_c{ci} : List Nat :=")
        lines.append(format_hex_list(ch, 8, hex_w))
        lines.append("")
        lines.append(f"theorem {tag}_v{ci} : checkValidList {n} {w} {tag}_c{ci} = true := rfl")
        lines.append(f"theorem {tag}_p{ci} : checkPairs {d} {tag}_c{ci} = true := rfl")
        lines.append(f"theorem {tag}_ok{ci} : IsConstantWeightCode {n} {d} {w} {tag}_c{ci} :=")
        lines.append(
            f"  direct_chunk_sound {n} {d} {w} (by decide) (by decide) {tag}_c{ci} {tag}_v{ci} {tag}_p{ci}"
        )
        lines.append("")
    for i in range(nc):
        for j in range(i + 1, nc):
            lines.append(
                f"theorem {tag}_x_{i}_{j} : checkCross {d} {tag}_c{j} {tag}_c{i} = true := rfl"
            )
    lines.append("")

    # Build suffix lists suff_k = c_k ++ c_{k+1} ++ ... ++ c_{nc-1}
    lines.append(f"def {tag}_s{nc - 1} : List Nat := {tag}_c{nc - 1}")
    lines.append(
        f"theorem {tag}_sok{nc - 1} : IsConstantWeightCode {n} {d} {w} {tag}_s{nc - 1} := {tag}_ok{nc - 1}"
    )
    for k in range(nc - 2, -1, -1):
        lines.append(f"def {tag}_s{k} : List Nat := {tag}_c{k} ++ {tag}_s{k + 1}")
        # Prove cross(c_k, s_{k+1}) by induction on right-nested appends
        lines.append(
            f"theorem {tag}_xs_{k} : ∀ x ∈ {tag}_c{k}, ∀ y ∈ {tag}_s{k + 1}, x ≠ y ∧ {d} ≤ hammingDistN {n} x y := by"
        )
        lines.append("  intro x hx y hy")
        # Unpack y in c_{k+1} ++ c_{k+2} ++ ...
        cur = "hy"
        for j in range(k + 1, nc - 1):
            lines.append(f"  rcases List.mem_append.mp {cur} with h{j} | hrest{j}")
            lines.append(
                f"  · exact checkCross_sound {n} {d} (by decide) (by decide) {tag}_c{j} (fun u hu => ({tag}_ok{j}.1 u hu).1) {tag}_c{k} (fun u hu => ({tag}_ok{k}.1 u hu).1) {tag}_x_{k}_{j} x hx y h{j}"
            )
            cur = f"hrest{j}"
        last_j = nc - 1
        lines.append(
            f"  exact checkCross_sound {n} {d} (by decide) (by decide) {tag}_c{last_j} (fun u hu => ({tag}_ok{last_j}.1 u hu).1) {tag}_c{k} (fun u hu => ({tag}_ok{k}.1 u hu).1) {tag}_x_{k}_{last_j} x hx y {cur}"
        )
        lines.append(
            f"theorem {tag}_sok{k} : IsConstantWeightCode {n} {d} {w} {tag}_s{k} :="
        )
        lines.append(
            f"  code_append_sound {n} {d} {w} {tag}_c{k} {tag}_s{k + 1} {tag}_ok{k} {tag}_sok{k + 1} {tag}_xs_{k}"
        )
        lines.append("")

    code_name = f"{tag}_s0"
    proof_name = f"{tag}_sok0"
    return "\n".join(lines), f"{code_name} {proof_name}"


def generate_lean_file(
    records: list[dict],
    lean_out_path: str,
    namespace: str = "BrouwerCwcD12Wave2WorldRecords",
) -> dict:
    """Generate complete zero-Mathlib Lean 4.36.0 proof for all wave records."""
    header_lines = []
    for i, r in enumerate(records, 1):
        extra = f", beats Dot {r['external_best']}" if r["external_best"] > r["brouwer_lb"] else ""
        header_lines.append(
            f"  {i}. A({r['n']}, {r['d']}, {r['w']}) >= {r['M']} "
            f"(beats live Brouwer {r['brouwer_lb']} by +{r['M'] - r['brouwer_lb']}{extra})"
        )
    # Pick dominant BCH basis among records
    chosen_bname = "msb"
    chosen_basis = BCH_BASIS_MSB
    bcounts: dict[str, int] = {}
    for r in records:
        b = r.get("bch")
        if b is not None:
            bn = b["basis_name"]
            bcounts[bn] = bcounts.get(bn, 0) + len(b["base_words"])
    if bcounts:
        chosen_bname = max(bcounts.items(), key=lambda kv: kv[1])[0]
        chosen_basis = dict(BCH_BASES)[chosen_bname]
    bch_basis_lean = ", ".join(f"0x{v:08x}" for v in chosen_basis)

    parts = [
        LEAN_PREAMBLE.format(
            lean_rel_path=lean_out_path,
            header_summary="\n".join(header_lines),
            namespace=namespace,
            bch_basis_lean=bch_basis_lean,
        )
    ]

    record_theorems: list[str] = []
    for r in records:
        n, d, w, M = r["n"], r["d"], r["w"], r["M"]
        beat_target = max(r["brouwer_lb"], r["external_best"])
        tag = f"A_{n}_{d}_{w}"
        parts.append(
            f"\n-- ============================================================\n"
            f"-- Record: A({n}, {d}, {w}) >= {M} (beats {beat_target}, Brouwer={r['brouwer_lb']})\n"
            f"-- ============================================================\n"
        )
        bch = r.get("bch")
        if bch is not None and bch.get("basis_name") == chosen_bname and n == 32 and d == 12:
            e = bch["e"]
            idxs = bch["idxs"]
            base_words = bch["base_words"]
            ext_words = bch["ext_words"]
            parts.append(f"def idxs_{tag} : List Nat :=\n{format_nat_list(idxs)}\n")
            parts.append(f"def baseWords_{tag} : List Nat :=\n{format_hex_list(base_words, 8, 8)}\n")
            parts.append(
                f"theorem baseWords_eq_{tag} :\n"
                f"    idxs_{tag}.map (fun m => 0x{e:08x} ^^^ bchWord m) = baseWords_{tag} := rfl\n"
            )
            parts.append(
                f"theorem checkBase_{tag} :\n"
                f"    checkBchBaseIdxs 0x{e:08x} {w} idxs_{tag} = true := rfl\n"
            )
            # Chunked ext validity + pairs + cross
            ext_lean, ext_pair = gen_chunked_direct_code_lean(
                f"ext_{tag}", n, d, w, ext_words, chunk_size=24
            )
            ext_code_name, ext_proof_name = ext_pair.split()
            parts.append(ext_lean)

            # Chunked checkCross against baseWords (slices of 16 ext words)
            ext_chunks = [ext_words[i : i + 16] for i in range(0, len(ext_words), 16)]
            cross_chunk_names = []
            # Wait: checkCross against baseWords on ext_s0:
            # Instead of rebuilding a separate list, checkCross 12 baseWords ext_c_k for each chunk of ext_tag!
            ext_c_count = math.ceil(len(ext_words) / 24)
            for ci in range(ext_c_count):
                parts.append(
                    f"set_option maxHeartbeats 800000 in\n"
                    f"theorem checkCross_{tag}_c{ci} :\n"
                    f"    checkCross 12 baseWords_{tag} ext_{tag}_c{ci} = true := rfl\n"
                )
            # Combine into checkCross on ext_tag_s0 matching exact right-nested append structure
            parts.append(
                f"theorem checkCross_{tag}_s{ext_c_count - 1} :\n"
                f"    checkCross 12 baseWords_{tag} ext_{tag}_s{ext_c_count - 1} = true := checkCross_{tag}_c{ext_c_count - 1}\n"
            )
            for k in range(ext_c_count - 2, -1, -1):
                parts.append(
                    f"theorem checkCross_{tag}_s{k} :\n"
                    f"    checkCross 12 baseWords_{tag} ext_{tag}_s{k} = true :=\n"
                    f"  checkCross_append_left 12 baseWords_{tag} ext_{tag}_c{k} ext_{tag}_s{k + 1} checkCross_{tag}_c{k} checkCross_{tag}_s{k + 1}\n"
                )
            parts.append(f"def code_{tag} : List Nat := baseWords_{tag} ++ {ext_code_name}\n")
            parts.append(
                f"theorem world_record_{tag} :\n"
                f"    ∃ C : List Nat, IsConstantWeightCode {n} {d} {w} C ∧ C.length = {M} ∧ {M} > {beat_target} := by\n"
                f"  refine ⟨code_{tag}, ?_, ?_, by decide⟩\n"
                f"  · exact bch_extension_sound {w} 0x{e:08x} idxs_{tag} baseWords_{tag} {ext_code_name}\n"
                f"      baseWords_eq_{tag} checkBase_{tag} {ext_proof_name} checkCross_{tag}_s0\n"
                f"  · rfl\n"
            )
        else:
            direct_lean, direct_pair = gen_chunked_direct_code_lean(
                f"dir_{tag}", n, d, w, r["words"], chunk_size=32
            )
            code_name, proof_name = direct_pair.split()
            parts.append(direct_lean)
            parts.append(f"def code_{tag} : List Nat := {code_name}\n")
            parts.append(
                f"theorem world_record_{tag} :\n"
                f"    ∃ C : List Nat, IsConstantWeightCode {n} {d} {w} C ∧ C.length = {M} ∧ {M} > {beat_target} := by\n"
                f"  refine ⟨code_{tag}, {proof_name}, rfl, by decide⟩\n"
            )
        record_theorems.append(f"world_record_{tag}")

    # 5 Broken-Model Negative Controls using actual words from record 0
    r0 = records[0]
    w0 = r0["words"][0]
    w0_flip1 = w0 ^ 1
    w0_oob = w0 | (1 << r0["n"])
    # Create a weight-w word at Hamming distance 2 from w0 (flip one 1-bit and one 0-bit)
    b_one = next(b for b in range(r0["n"]) if (w0 >> b) & 1)
    b_zero = next(b for b in range(r0["n"]) if not ((w0 >> b) & 1))
    w0_dist2 = w0 ^ (1 << b_one) ^ (1 << b_zero)
    r0_tag = f"A_{r0['n']}_{r0['d']}_{r0['w']}"

    parts.append(
        f"""
-- ============================================================
-- Broken-Model Negative Controls (5 Independent Failure Modes)
-- ============================================================

theorem neg_ctrl_duplicate_word :
    ¬ IsConstantWeightCode {r0['n']} {r0['d']} {r0['w']} [0x{w0:x}, 0x{w0:x}] := by
  intro ⟨_, hpw⟩
  have hne : (0x{w0:x} : Nat) ≠ 0x{w0:x} :=
    ((List.pairwise_cons.mp hpw).1 0x{w0:x} (List.mem_cons_self ..)).1
  exact hne rfl

theorem neg_ctrl_wrong_weight :
    ¬ IsConstantWeightCode {r0['n']} {r0['d']} {r0['w']} [0x{w0_flip1:x}] := by
  intro ⟨hv, _⟩
  have hw := (hv 0x{w0_flip1:x} (List.mem_cons_self ..)).2
  have hbad : weightN {r0['n']} 0x{w0_flip1:x} = {w0_flip1.bit_count()} := by
    rw [weightN_eq_popcount32_of_lt {r0['n']} 0x{w0_flip1:x} (by decide) (by decide)]
    rfl
  omega

theorem neg_ctrl_distance_violation :
    ¬ IsConstantWeightCode {r0['n']} {r0['d']} {r0['w']} [0x{w0:x}, 0x{w0_dist2:x}] := by
  intro ⟨_, hpw⟩
  have hd : {r0['d']} ≤ hammingDistN {r0['n']} 0x{w0:x} 0x{w0_dist2:x} :=
    ((List.pairwise_cons.mp hpw).1 0x{w0_dist2:x} (List.mem_cons_self ..)).2
  have h2 : hammingDistN {r0['n']} 0x{w0:x} 0x{w0_dist2:x} = 2 := by
    unfold hammingDistN
    rw [weightN_eq_popcount32_of_lt {r0['n']} (0x{w0:x} ^^^ 0x{w0_dist2:x}) (by decide) (by decide)]
    rfl
  omega

theorem neg_ctrl_out_of_range_bit :
    ¬ IsConstantWeightCode {r0['n']} {r0['d']} {r0['w']} [0x{w0_oob:x}] := by
  intro ⟨hv, _⟩
  have hlt := (hv 0x{w0_oob:x} (List.mem_cons_self ..)).1
  have hge : 2 ^ {r0['n']} ≤ 0x{w0_oob:x} := by decide
  omega

theorem neg_ctrl_corrupted_champion_word :
    ¬ IsConstantWeightCode {r0['n']} {r0['d']} {r0['w']} (0x{w0_flip1:x} :: code_{r0_tag}) := by
  intro ⟨hv, _⟩
  have hw := (hv 0x{w0_flip1:x} (List.mem_cons_self ..)).2
  have hbad : weightN {r0['n']} 0x{w0_flip1:x} = {w0_flip1.bit_count()} := by
    rw [weightN_eq_popcount32_of_lt {r0['n']} 0x{w0_flip1:x} (by decide) (by decide)]
    rfl
  omega

end {namespace}

#print axioms {namespace}.hammingDist_add_two_overlap
#print axioms {namespace}.xor_coset_isometry
#print axioms {namespace}.bch32_min_weight
#print axioms {namespace}.bch_extension_sound
#print axioms {namespace}.direct_chunk_sound
"""
    )
    for rt in record_theorems:
        parts.append(f"#print axioms {namespace}.{rt}\n")
    for nc in [
        "neg_ctrl_duplicate_word",
        "neg_ctrl_wrong_weight",
        "neg_ctrl_distance_violation",
        "neg_ctrl_out_of_range_bit",
        "neg_ctrl_corrupted_champion_word",
    ]:
        parts.append(f"#print axioms {namespace}.{nc}\n")

    full_src = "\n".join(parts)
    os.makedirs(os.path.dirname(os.path.abspath(lean_out_path)), exist_ok=True)
    with open(lean_out_path, "w", encoding="utf-8") as fh:
        fh.write(full_src)
    thm_count = sum(1 for ln in full_src.splitlines() if ln.startswith("theorem "))
    sha = hashlib.sha256(full_src.encode("utf-8")).hexdigest()
    return {"lean_path": lean_out_path, "theorem_count": thm_count, "sha256": sha}


def main() -> int:
    ap = argparse.ArgumentParser(description="Wave Verification, Export & Lean 4 Codegen Harness")
    ap.add_argument(
        "--baseline",
        default="experiments/brouwer_cwc_records/brouwer_d12_live_20261205.json",
    )
    ap.add_argument(
        "--pure-verifier",
        default="experiments/brouwer_cwc_records/bin/cwc_verify_pure",
    )
    ap.add_argument("--export-dir", default="experiments/brouwer_cwc_records/brouwer_export")
    ap.add_argument("--lean-out", default=None, help="Output path for generated Lean 4 proof")
    ap.add_argument("--namespace", default="BrouwerCwcD12Wave2WorldRecords")
    ap.add_argument("--summary-out", default=None, help="Write JSON summary of all verified records")
    ap.add_argument("codes", nargs="+", help="Binary 0/1 codeword files to verify")
    args = ap.parse_args()

    baseline = json.load(open(args.baseline, encoding="utf-8"))
    entries = baseline["entries"]

    records = []
    for path in args.codes:
        n, w, words, lines, sha = load_binary_code(path)
        d = 12
        stats = verify_code_exhaustive(n, d, w, words)
        key = f"{n}_{d}_{w}"
        if key not in entries:
            raise SystemExit(f"FAIL: {key} not found in live Brouwer d=12 baseline")
        be = entries[key]
        m = stats["M"]
        if m <= be["brouwer_lb"]:
            raise SystemExit(
                f"FAIL: A({n},{d},{w}) M={m} does NOT strictly beat live Brouwer {be['brouwer_lb']}"
            )
        if m <= be["external_best"]:
            raise SystemExit(
                f"FAIL: A({n},{d},{w}) M={m} does NOT strictly beat external best {be['external_best']} ({be['external_note']})"
            )

        # Cross-check with Pure Seeded OM-2 verifier
        if os.path.exists(args.pure_verifier):
            proc = subprocess.run(
                [args.pure_verifier],
                input=open(path, "rb").read(),
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                check=False,
            )
            out_s = proc.stdout.decode("utf-8", errors="replace").strip()
            if proc.returncode != 0 or "PURE_OM2_CWC_VERIFY: PASS" not in out_s:
                raise SystemExit(f"FAIL pure-OM-2 verifier on {path}: rc={proc.returncode} {out_s}")
            assert f"fnv64=0x{stats['fnv64']}" in out_s, f"FNV mismatch: {out_s} vs {stats['fnv64']}"
            pure_om2_line = out_s
        else:
            pure_om2_line = "SKIPPED"

        aff_dim = gf2_affine_dim(words)
        bch = detect_bch_coset(n, words)
        hex_path, hex_sha = export_brouwer_hex(n, d, w, words, args.export_dir)

        rec = {
            "n": n,
            "d": d,
            "w": w,
            "M": m,
            "brouwer_lb": be["brouwer_lb"],
            "brouwer_ub": be["brouwer_ub"],
            "brouwer_label": be["brouwer_label"],
            "external_best": be["external_best"],
            "delta_brouwer": m - be["brouwer_lb"],
            "delta_external": m - be["external_best"],
            "pairs": stats["pairs"],
            "min_d": stats["min_d"],
            "max_ov": stats["max_ov"],
            "fnv64": stats["fnv64"],
            "affine_dim": aff_dim,
            "code_path": path,
            "code_sha256": sha,
            "brouwer_hex_path": hex_path,
            "brouwer_hex_sha256": hex_sha,
            "pure_om2_verify": pure_om2_line,
            "bch_summary": (
                {
                    "coset_e_hex": f"0x{bch['e']:08x}",
                    "base_count": len(bch["base_words"]),
                    "ext_count": len(bch["ext_words"]),
                }
                if bch
                else None
            ),
            "bch": bch,
            "words": words,
        }
        records.append(rec)
        bch_str = (
            f"bch={len(bch['base_words'])}+{len(bch['ext_words'])}(e=0x{bch['e']:08x})"
            if bch
            else "direct/non-bch"
        )
        print(
            f"WAVE_VERIFY_PASS A({n},{d},{w}): M={m} > Brouwer({be['brouwer_lb']}) [+{m - be['brouwer_lb']}]"
            f" > Ext({be['external_best']}) [+{m - be['external_best']}]"
            f" pairs={stats['pairs']} min_d={stats['min_d']} max_ov={stats['max_ov']}"
            f" aff_dim={aff_dim} {bch_str} hex={os.path.basename(hex_path)}"
        )

    lean_info = None
    if args.lean_out:
        lean_info = generate_lean_file(records, args.lean_out, args.namespace)
        print(
            f"LEAN_CODEGEN_PASS: {lean_info['lean_path']} thms={lean_info['theorem_count']} sha256={lean_info['sha256'][:16]}"
        )

    if args.summary_out:
        slim = [{k: v for k, v in r.items() if k not in ("bch", "words")} for r in records]
        with open(args.summary_out, "w", encoding="utf-8") as fh:
            json.dump({"records": slim, "lean": lean_info}, fh, indent=2)

    return 0


if __name__ == "__main__":
    sys.exit(main())
