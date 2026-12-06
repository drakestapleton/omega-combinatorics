/-
  Wave 14: Exact Cubic Non-Bipartite Circulant Ceiling R_circ^nb(3) = 28
  (Universal Pure-Integer Parabolic-Wave Wall m >= 8 / n = 4m >= 32) and
  Zero-Abelianization Non-Abelian Simple-Group Ramanujan Cayley Graphs on
  A_5 ~= PSL_2(F_5) (n = 60) and Klein Quartic PSL_2(F_7) (n = 168, 6.00x
  above R_circ^nb(3) = 28) via Exact Z[G] Group-Ring SOS Certificates.

  Author: M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
  Zero Mathlib, zero sorry, zero native_decide, standard/zero axioms only.
-/

namespace Wave14SimpleGroupRamanujan

-- ============================================================================
-- SECTION 1: UNIVERSAL PARABOLIC-WAVE CUBIC CIRCULANT CEILING R_circ^nb(3) = 28
-- ============================================================================

/-- Parabolic wave half-norm sum: 30 * sum_{j=0}^{m-1} (j*(m-j))^2 = m*(m^4 - 1). -/
def parabNormSum (m : Nat) : Nat -> Int
  | 0 => 0
  | j + 1 => parabNormSum m j + (Int.ofNat j * (Int.ofNat m - Int.ofNat j)) ^ 2

/-- Parabolic wave half-Dirichlet energy: 3 * sum_{j=0}^{m-1} (m - 1 - 2j)^2 = m*(m^2 - 1). -/
def parabDirSum (m : Nat) : Nat -> Int
  | 0 => 0
  | j + 1 => parabDirSum m j + (Int.ofNat m - 1 - 2 * Int.ofNat j) ^ 2

/-- Helper closed form for sum_{j=0}^{k-1} j^p (p = 0..4) via direct polynomial induction. -/
def powSum (p : Nat) : Nat -> Int
  | 0 => 0
  | k + 1 => powSum p k + (Int.ofNat k) ^ p

theorem powSum1_closed (k : Nat) : 2 * powSum 1 k = (k : Int) * ((k : Int) - 1) := by
  induction k with
  | zero => decide
  | succ k' ih =>
    simp only [powSum, Int.ofNat_eq_natCast, Int.natCast_add]
    have hmul : 2 * (powSum 1 k' + (k' : Int) ^ 1) = 2 * powSum 1 k' + 2 * (k' : Int) ^ 1 := by omega
    rw [hmul, ih]; clear ih hmul; grind

theorem powSum2_closed (k : Nat) :
    6 * powSum 2 k = (k : Int) * ((k : Int) - 1) * (2 * (k : Int) - 1) := by
  induction k with
  | zero => decide
  | succ k' ih =>
    simp only [powSum, Int.ofNat_eq_natCast, Int.natCast_add]
    have hmul : 6 * (powSum 2 k' + (k' : Int) ^ 2) = 6 * powSum 2 k' + 6 * (k' : Int) ^ 2 := by omega
    rw [hmul, ih]; clear ih hmul; grind

theorem powSum3_closed (k : Nat) :
    4 * powSum 3 k = (k : Int) ^ 2 * ((k : Int) - 1) ^ 2 := by
  induction k with
  | zero => decide
  | succ k' ih =>
    simp only [powSum, Int.ofNat_eq_natCast, Int.natCast_add]
    have hmul : 4 * (powSum 3 k' + (k' : Int) ^ 3) = 4 * powSum 3 k' + 4 * (k' : Int) ^ 3 := by omega
    rw [hmul, ih]; clear ih hmul; grind

theorem powSum4_closed (k : Nat) :
    30 * powSum 4 k =
      (k : Int) * ((k : Int) - 1) * (2 * (k : Int) - 1) * (3 * (k : Int) ^ 2 - 3 * (k : Int) - 1) := by
  induction k with
  | zero => decide
  | succ k' ih =>
    simp only [powSum, Int.ofNat_eq_natCast, Int.natCast_add]
    have hmul : 30 * (powSum 4 k' + (k' : Int) ^ 4) = 30 * powSum 4 k' + 30 * (k' : Int) ^ 4 := by omega
    rw [hmul, ih]; clear ih hmul; grind

theorem parabNormSum_decomp (m : Nat) :
    forall k, parabNormSum m k =
      (m : Int) ^ 2 * powSum 2 k - 2 * (m : Int) * powSum 3 k + powSum 4 k := by
  intro k
  induction k with
  | zero => simp [parabNormSum, powSum]
  | succ k' ih =>
    simp only [parabNormSum, powSum, Int.ofNat_eq_natCast]
    rw [ih]; clear ih; grind

theorem parabDirSum_decomp (m : Nat) :
    forall k, parabDirSum m k =
      ((m : Int) - 1) ^ 2 * (k : Int) - 4 * ((m : Int) - 1) * powSum 1 k + 4 * powSum 2 k := by
  intro k
  induction k with
  | zero => simp [parabDirSum, powSum]
  | succ k' ih =>
    simp only [parabDirSum, powSum, Int.ofNat_eq_natCast, Int.natCast_add]
    rw [ih]; clear ih; grind

/-- Exact closed form for the parabolic wave norm: 30 * parabNormSum m m = m*(m^4 - 1). -/
theorem parab_norm_closed (m : Nat) :
    30 * parabNormSum m m = (m : Int) * ((m : Int) ^ 4 - 1) := by
  rw [parabNormSum_decomp]
  have h2 := powSum2_closed m
  have h3 := powSum3_closed m
  have h4 := powSum4_closed m
  have hlhs : 30 * ((m : Int) ^ 2 * powSum 2 m - 2 * (m : Int) * powSum 3 m + powSum 4 m) =
      5 * (m : Int) ^ 2 * (6 * powSum 2 m) - 15 * (m : Int) * (4 * powSum 3 m) + 30 * powSum 4 m := by
    clear h2 h3 h4; grind
  rw [hlhs, h2, h3, h4]
  clear hlhs h2 h3 h4
  grind

/-- Exact closed form for the parabolic wave Dirichlet energy: 3 * parabDirSum m m = m*(m^2 - 1). -/
theorem parab_dirichlet_closed (m : Nat) :
    3 * parabDirSum m m = (m : Int) * ((m : Int) ^ 2 - 1) := by
  rw [parabDirSum_decomp]
  have h1 := powSum1_closed m
  have h2 := powSum2_closed m
  have hlhs : 3 * (((m : Int) - 1) ^ 2 * (m : Int) - 4 * ((m : Int) - 1) * powSum 1 m + 4 * powSum 2 m) =
      3 * ((m : Int) - 1) ^ 2 * (m : Int) - 6 * ((m : Int) - 1) * (2 * powSum 1 m) + 2 * (6 * powSum 2 m) := by
    clear h1 h2; grind
  rw [hlhs, h1, h2]
  clear hlhs h1 h2
  grind

/-- HEADLINE UNIVERSAL CUBIC NON-BIPARTITE CIRCULANT WALL (R_circ^nb(3) = 28):
    For every m >= 8 (n = 4m >= 32), the period-2m parabolic wave on Cay(Z_(4m), {+-1, 2m})
    has exact Rayleigh quotient R(m) = (3*m^2 - 7) / (m^2 + 1), whose square strictly beats
    8 = (2*sqrt(2))^2 via the exact polynomial identity
      (3*m^2 - 7)^2 - 8*(m^2 + 1)^2 = (m^2 - 58) * m^2 + 41 > 0! -/
theorem cubic_circulant_nb_ge32_wall (m : Nat) (hm : m >= 8) :
    (3 * (m : Int) ^ 2 - 7) ^ 2 > 8 * ((m : Int) ^ 2 + 1) ^ 2 := by
  let s : Int := (m : Int) ^ 2
  have hid : (3 * s - 7) ^ 2 - 8 * (s + 1) ^ 2 = (s - 58) * s + 41 := by
    dsimp [s]; grind
  have hm8 : (m : Int) >= 8 := by omega
  have hs64 : s >= 64 := by
    dsimp [s]
    have hsq : (m : Int) ^ 2 = (m : Int) * (m : Int) := by grind
    rw [hsq]
    have h1 : (m : Int) * (m : Int) >= 8 * (m : Int) :=
      Int.mul_le_mul_of_nonneg_right hm8 (by omega)
    omega
  have hprod : (s - 58) * s >= 6 * 64 := by
    have h1 : (s - 58) * s >= 6 * s := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega
  change (3 * s - 7) ^ 2 > 8 * (s + 1) ^ 2
  omega

-- ============================================================================
-- SECTION 2: EXACT NON-ABELIAN SIMPLE-GROUP PSL_2(F_p) GROUP-RING ARITHMETIC
-- ============================================================================

inductive ITree where
  | leaf (v : Int)
  | node (l r : ITree)

def ITree.get (t : ITree) (lo hi idx : Nat) : Int :=
  match t with
  | ITree.leaf v => v
  | ITree.node l r =>
    let mid := (lo + hi) / 2
    if idx < mid then l.get lo mid idx else r.get mid hi idx

inductive NTree where
  | leaf (v : Nat)
  | node (l r : NTree)

def NTree.get (t : NTree) (lo hi idx : Nat) : Nat :=
  match t with
  | NTree.leaf v => v
  | NTree.node l r =>
    let mid := (lo + hi) / 2
    if idx < mid then l.get lo mid idx else r.get mid hi idx

inductive BST where
  | empty
  | node (k v : Nat) (l r : BST)

def BST.find (t : BST) (key : Nat) : Nat :=
  match t with
  | BST.empty => 0
  | BST.node k v l r =>
    if key == k then v
    else if key < k then l.find key
    else r.find key

/-- Canonicalize (a, b, c, d) mod p up to {+-I} and pack as ((a*p + b)*p + c)*p + d. -/
def psl2CanonPack (p a b c d : Nat) : Nat :=
  let a := a % p
  let b := b % p
  let c := c % p
  let d := d % p
  let half := p / 2
  let flip :=
    if a != 0 then a > half
    else if b != 0 then b > half
    else if c != 0 then c > half
    else d > half
  let a' := if flip && a != 0 then p - a else a
  let b' := if flip && b != 0 then p - b else b
  let c' := if flip && c != 0 then p - c else c
  let d' := if flip && d != 0 then p - d else d
  ((a' * p + b') * p + c') * p + d'

/-- Exact group multiplication in PSL_2(F_p) via packed canonical 2x2 matrices. -/
def psl2Mul (p n : Nat) (elems : NTree) (keyMap : BST) (i j : Nat) : Nat :=
  let k1 := elems.get 0 n i
  let d1 := k1 % p; let k1 := k1 / p
  let c1 := k1 % p; let k1 := k1 / p
  let b1 := k1 % p; let a1 := k1 / p
  let k2 := elems.get 0 n j
  let d2 := k2 % p; let k2 := k2 / p
  let c2 := k2 % p; let k2 := k2 / p
  let b2 := k2 % p; let a2 := k2 / p
  let key := psl2CanonPack p
    (a1 * a2 + b1 * c2) (a1 * b2 + b1 * d2)
    (c1 * a2 + d1 * c2) (c1 * b2 + d1 * d2)
  keyMap.find key

def psl2Gram (p n : Nat) (elems : NTree) (keyMap : BST) (B : ITree) (g : Nat) : Int :=
  let rec go (h : Nat) (acc : Int) : Int :=
    match h with
    | 0 => acc + B.get 0 n 0 * B.get 0 n (psl2Mul p n elems keyMap 0 g)
    | h' + 1 => go h' (acc + B.get 0 n (h' + 1) * B.get 0 n (psl2Mul p n elems keyMap (h' + 1) g))
  go (n - 1) 0

def psl2Residual (p n : Nat) (elems : NTree) (keyMap : BST) (thresh Q gamma : Int)
    (A2 B : ITree) (g : Nat) : Int :=
  let t : Int := (if g == 0 then thresh else 0) - A2.get 0 n g + gamma
  Q * Q * t - psl2Gram p n elems keyMap B g

def psl2OffL1 (p n : Nat) (elems : NTree) (keyMap : BST) (thresh Q gamma : Int)
    (A2 B : ITree) : Int :=
  let rec go (g : Nat) (acc : Int) : Int :=
    match g with
    | 0 => acc
    | g' + 1 => go g' (acc + Int.ofNat (psl2Residual p n elems keyMap thresh Q gamma A2 B (g' + 1)).natAbs)
  go (n - 1) 0

-- ============================================================================
-- SECTION 3: EXACT ZERO-AXIOM SIMPLE-GROUP Z[PSL_2(F_5)] & Z[PSL_2(F_7)] CERTS
-- ============================================================================

def elems5  : NTree := NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 126) (NTree.node (NTree.leaf 45) (NTree.leaf 46))) (NTree.node (NTree.node (NTree.leaf 47) (NTree.leaf 48)) (NTree.node (NTree.leaf 49) (NTree.leaf 60)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 61) (NTree.leaf 62)) (NTree.node (NTree.leaf 63) (NTree.leaf 64))) (NTree.node (NTree.node (NTree.leaf 131) (NTree.leaf 136)) (NTree.node (NTree.leaf 141) (NTree.leaf 146))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 151) (NTree.node (NTree.leaf 157) (NTree.leaf 163))) (NTree.node (NTree.node (NTree.leaf 169) (NTree.leaf 170)) (NTree.node (NTree.leaf 176) (NTree.leaf 183)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 185) (NTree.leaf 192)) (NTree.node (NTree.leaf 199) (NTree.leaf 201))) (NTree.node (NTree.node (NTree.leaf 209) (NTree.leaf 212)) (NTree.node (NTree.leaf 215) (NTree.leaf 223)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 226) (NTree.node (NTree.leaf 230) (NTree.leaf 239))) (NTree.node (NTree.node (NTree.leaf 243) (NTree.leaf 247)) (NTree.node (NTree.leaf 253) (NTree.leaf 258)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 263) (NTree.leaf 268)) (NTree.node (NTree.leaf 273) (NTree.leaf 278))) (NTree.node (NTree.node (NTree.leaf 281) (NTree.leaf 289)) (NTree.node (NTree.leaf 292) (NTree.leaf 295))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 303) (NTree.node (NTree.leaf 309) (NTree.leaf 310))) (NTree.node (NTree.node (NTree.leaf 316) (NTree.leaf 322)) (NTree.node (NTree.leaf 328) (NTree.leaf 332)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 336) (NTree.leaf 340)) (NTree.node (NTree.leaf 349) (NTree.leaf 353))) (NTree.node (NTree.node (NTree.leaf 355) (NTree.leaf 362)) (NTree.node (NTree.leaf 369) (NTree.leaf 371))))))
def keyMap5 : BST   := BST.node 226 30 (BST.node 151 15 (BST.node 62 8 (BST.node 48 4 (BST.node 46 2 (BST.node 45 1 (BST.empty) (BST.empty)) (BST.node 47 3 (BST.empty) (BST.empty))) (BST.node 60 6 (BST.node 49 5 (BST.empty) (BST.empty)) (BST.node 61 7 (BST.empty) (BST.empty)))) (BST.node 131 11 (BST.node 64 10 (BST.node 63 9 (BST.empty) (BST.empty)) (BST.node 126 0 (BST.empty) (BST.empty))) (BST.node 141 13 (BST.node 136 12 (BST.empty) (BST.empty)) (BST.node 146 14 (BST.empty) (BST.empty))))) (BST.node 192 23 (BST.node 170 19 (BST.node 163 17 (BST.node 157 16 (BST.empty) (BST.empty)) (BST.node 169 18 (BST.empty) (BST.empty))) (BST.node 183 21 (BST.node 176 20 (BST.empty) (BST.empty)) (BST.node 185 22 (BST.empty) (BST.empty)))) (BST.node 212 27 (BST.node 201 25 (BST.node 199 24 (BST.empty) (BST.empty)) (BST.node 209 26 (BST.empty) (BST.empty))) (BST.node 223 29 (BST.node 215 28 (BST.empty) (BST.empty)) (BST.empty))))) (BST.node 303 45 (BST.node 268 38 (BST.node 247 34 (BST.node 239 32 (BST.node 230 31 (BST.empty) (BST.empty)) (BST.node 243 33 (BST.empty) (BST.empty))) (BST.node 258 36 (BST.node 253 35 (BST.empty) (BST.empty)) (BST.node 263 37 (BST.empty) (BST.empty)))) (BST.node 289 42 (BST.node 278 40 (BST.node 273 39 (BST.empty) (BST.empty)) (BST.node 281 41 (BST.empty) (BST.empty))) (BST.node 295 44 (BST.node 292 43 (BST.empty) (BST.empty)) (BST.empty)))) (BST.node 340 53 (BST.node 322 49 (BST.node 310 47 (BST.node 309 46 (BST.empty) (BST.empty)) (BST.node 316 48 (BST.empty) (BST.empty))) (BST.node 332 51 (BST.node 328 50 (BST.empty) (BST.empty)) (BST.node 336 52 (BST.empty) (BST.empty)))) (BST.node 362 57 (BST.node 353 55 (BST.node 349 54 (BST.empty) (BST.empty)) (BST.node 355 56 (BST.empty) (BST.empty))) (BST.node 371 59 (BST.node 369 58 (BST.empty) (BST.empty)) (BST.empty)))))
def A2_5_3  : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (3)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))
def B_5_3   : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1029)) (ITree.node (ITree.leaf (64)) (ITree.leaf (54)))) (ITree.node (ITree.node (ITree.leaf (-79)) (ITree.leaf (-79))) (ITree.node (ITree.leaf (54)) (ITree.leaf (74))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (54)) (ITree.leaf (70))) (ITree.node (ITree.leaf (70)) (ITree.leaf (54)))) (ITree.node (ITree.node (ITree.leaf (-79)) (ITree.leaf (55))) (ITree.node (ITree.leaf (55)) (ITree.leaf (-79)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (50)) (ITree.node (ITree.leaf (50)) (ITree.leaf (54)))) (ITree.node (ITree.node (ITree.leaf (63)) (ITree.leaf (54))) (ITree.node (ITree.leaf (70)) (ITree.leaf (66))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (54)) (ITree.leaf (55))) (ITree.node (ITree.leaf (68)) (ITree.leaf (70)))) (ITree.node (ITree.node (ITree.leaf (68)) (ITree.leaf (55))) (ITree.node (ITree.leaf (54)) (ITree.leaf (66))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (50)) (ITree.node (ITree.leaf (54)) (ITree.leaf (63)))) (ITree.node (ITree.node (ITree.leaf (54)) (ITree.leaf (50))) (ITree.node (ITree.leaf (63)) (ITree.leaf (74))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (68)) (ITree.leaf (68))) (ITree.node (ITree.leaf (74)) (ITree.leaf (68)))) (ITree.node (ITree.node (ITree.leaf (50)) (ITree.leaf (54))) (ITree.node (ITree.leaf (66)) (ITree.leaf (-79)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (64)) (ITree.node (ITree.leaf (66)) (ITree.leaf (70)))) (ITree.node (ITree.node (ITree.leaf (55)) (ITree.leaf (71))) (ITree.node (ITree.leaf (64)) (ITree.leaf (71))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (55)) (ITree.leaf (70))) (ITree.node (ITree.leaf (66)) (ITree.leaf (68)))) (ITree.node (ITree.node (ITree.leaf (-79)) (ITree.leaf (66))) (ITree.node (ITree.leaf (54)) (ITree.leaf (50)))))))
def A2_5_4  : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (4)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))
def B_5_4   : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (1327)) (ITree.node (ITree.leaf (63)) (ITree.leaf (71)))) (ITree.node (ITree.node (ITree.leaf (-48)) (ITree.leaf (56))) (ITree.node (ITree.leaf (57)) (ITree.leaf (63))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (57)) (ITree.leaf (56))) (ITree.node (ITree.leaf (-48)) (ITree.leaf (71)))) (ITree.node (ITree.node (ITree.leaf (-48)) (ITree.leaf (66))) (ITree.node (ITree.leaf (66)) (ITree.leaf (-48)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (66)) (ITree.node (ITree.leaf (56)) (ITree.leaf (71)))) (ITree.node (ITree.node (ITree.leaf (80)) (ITree.leaf (57))) (ITree.node (ITree.leaf (-48)) (ITree.leaf (57))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (71)) (ITree.leaf (56))) (ITree.node (ITree.leaf (63)) (ITree.leaf (-48)))) (ITree.node (ITree.node (ITree.leaf (63)) (ITree.leaf (66))) (ITree.node (ITree.leaf (57)) (ITree.leaf (-71))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (66)) (ITree.node (ITree.leaf (71)) (ITree.leaf (84)))) (ITree.node (ITree.node (ITree.leaf (71)) (ITree.leaf (66))) (ITree.node (ITree.leaf (80)) (ITree.leaf (63))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (63)) (ITree.leaf (80))) (ITree.node (ITree.leaf (70)) (ITree.leaf (80)))) (ITree.node (ITree.node (ITree.leaf (66)) (ITree.leaf (71))) (ITree.node (ITree.leaf (57)) (ITree.leaf (56)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (63)) (ITree.node (ITree.leaf (57)) (ITree.leaf (-48)))) (ITree.node (ITree.node (ITree.leaf (66)) (ITree.leaf (-71))) (ITree.node (ITree.leaf (70)) (ITree.leaf (-71))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (56)) (ITree.leaf (56))) (ITree.node (ITree.leaf (-71)) (ITree.leaf (63)))) (ITree.node (ITree.node (ITree.leaf (-48)) (ITree.leaf (57))) (ITree.node (ITree.leaf (71)) (ITree.leaf (56)))))))

def elems7  : NTree := NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 344) (NTree.leaf 91)) (NTree.node (NTree.leaf 92) (NTree.node (NTree.leaf 93) (NTree.leaf 94)))) (NTree.node (NTree.node (NTree.leaf 95) (NTree.leaf 96)) (NTree.node (NTree.leaf 97) (NTree.node (NTree.leaf 119) (NTree.leaf 120))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 121) (NTree.leaf 122)) (NTree.node (NTree.leaf 123) (NTree.node (NTree.leaf 124) (NTree.leaf 125)))) (NTree.node (NTree.node (NTree.leaf 161) (NTree.node (NTree.leaf 162) (NTree.leaf 163))) (NTree.node (NTree.leaf 164) (NTree.node (NTree.leaf 165) (NTree.leaf 166)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 167) (NTree.leaf 351)) (NTree.node (NTree.leaf 358) (NTree.node (NTree.leaf 365) (NTree.leaf 372)))) (NTree.node (NTree.node (NTree.leaf 379) (NTree.leaf 386)) (NTree.node (NTree.leaf 393) (NTree.node (NTree.leaf 401) (NTree.leaf 409))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 417) (NTree.leaf 425)) (NTree.node (NTree.leaf 433) (NTree.node (NTree.leaf 434) (NTree.leaf 442)))) (NTree.node (NTree.node (NTree.leaf 451) (NTree.node (NTree.leaf 460) (NTree.leaf 462))) (NTree.node (NTree.leaf 471) (NTree.node (NTree.leaf 480) (NTree.leaf 489))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 491) (NTree.leaf 501)) (NTree.node (NTree.leaf 504) (NTree.node (NTree.leaf 514) (NTree.leaf 524)))) (NTree.node (NTree.node (NTree.leaf 527) (NTree.leaf 537)) (NTree.node (NTree.leaf 540) (NTree.node (NTree.leaf 551) (NTree.leaf 555))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 566) (NTree.leaf 570)) (NTree.node (NTree.leaf 574) (NTree.node (NTree.leaf 585) (NTree.leaf 589)))) (NTree.node (NTree.node (NTree.leaf 601) (NTree.node (NTree.leaf 606) (NTree.leaf 611))) (NTree.node (NTree.leaf 616) (NTree.node (NTree.leaf 628) (NTree.leaf 633)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 638) (NTree.leaf 644)) (NTree.node (NTree.leaf 657) (NTree.node (NTree.leaf 663) (NTree.leaf 669)))) (NTree.node (NTree.node (NTree.leaf 675) (NTree.leaf 681)) (NTree.node (NTree.leaf 690) (NTree.node (NTree.leaf 697) (NTree.leaf 704))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 711) (NTree.leaf 718)) (NTree.node (NTree.leaf 725) (NTree.node (NTree.leaf 732) (NTree.leaf 739)))) (NTree.node (NTree.node (NTree.leaf 743) (NTree.node (NTree.leaf 754) (NTree.leaf 758))) (NTree.node (NTree.leaf 769) (NTree.node (NTree.leaf 773) (NTree.leaf 777)))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 788) (NTree.leaf 796)) (NTree.node (NTree.leaf 804) (NTree.node (NTree.leaf 805) (NTree.leaf 813)))) (NTree.node (NTree.node (NTree.leaf 821) (NTree.leaf 829)) (NTree.node (NTree.leaf 837) (NTree.node (NTree.leaf 842) (NTree.leaf 847))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 859) (NTree.leaf 864)) (NTree.node (NTree.leaf 869) (NTree.node (NTree.leaf 881) (NTree.leaf 886)))) (NTree.node (NTree.node (NTree.leaf 895) (NTree.node (NTree.leaf 897) (NTree.leaf 906))) (NTree.node (NTree.leaf 915) (NTree.node (NTree.leaf 917) (NTree.leaf 926)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 935) (NTree.leaf 941)) (NTree.node (NTree.leaf 947) (NTree.node (NTree.leaf 953) (NTree.leaf 959)))) (NTree.node (NTree.node (NTree.leaf 972) (NTree.leaf 978)) (NTree.node (NTree.leaf 984) (NTree.node (NTree.leaf 987) (NTree.leaf 997))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1007) (NTree.leaf 1010)) (NTree.node (NTree.leaf 1020) (NTree.node (NTree.leaf 1023) (NTree.leaf 1034)))) (NTree.node (NTree.node (NTree.leaf 1041) (NTree.node (NTree.leaf 1048) (NTree.leaf 1055))) (NTree.node (NTree.leaf 1062) (NTree.node (NTree.leaf 1069) (NTree.leaf 1076))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 1083) (NTree.leaf 1088)) (NTree.node (NTree.leaf 1093) (NTree.node (NTree.leaf 1105) (NTree.leaf 1110)))) (NTree.node (NTree.node (NTree.leaf 1115) (NTree.leaf 1120)) (NTree.node (NTree.leaf 1132) (NTree.node (NTree.leaf 1135) (NTree.leaf 1145))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1148) (NTree.leaf 1158)) (NTree.node (NTree.leaf 1168) (NTree.node (NTree.leaf 1171) (NTree.leaf 1181)))) (NTree.node (NTree.node (NTree.leaf 1189) (NTree.node (NTree.leaf 1190) (NTree.leaf 1198))) (NTree.node (NTree.leaf 1206) (NTree.node (NTree.leaf 1214) (NTree.leaf 1222)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 1230) (NTree.leaf 1236)) (NTree.node (NTree.leaf 1242) (NTree.node (NTree.leaf 1248) (NTree.leaf 1254)))) (NTree.node (NTree.node (NTree.leaf 1260) (NTree.leaf 1273)) (NTree.node (NTree.leaf 1279) (NTree.node (NTree.leaf 1283) (NTree.leaf 1294))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1298) (NTree.leaf 1302)) (NTree.node (NTree.leaf 1313) (NTree.node (NTree.leaf 1317) (NTree.leaf 1328)))) (NTree.node (NTree.node (NTree.leaf 1330) (NTree.node (NTree.leaf 1339) (NTree.leaf 1348))) (NTree.node (NTree.leaf 1357) (NTree.node (NTree.leaf 1359) (NTree.leaf 1368))))))))
def keyMap7 : BST   := BST.node 788 84 (BST.node 491 42 (BST.node 344 0 (BST.node 122 11 (BST.node 96 6 (BST.node 93 3 (BST.node 92 2 (BST.node 91 1 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 95 5 (BST.node 94 4 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 120 9 (BST.node 119 8 (BST.node 97 7 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 121 10 (BST.empty) (BST.empty)))) (BST.node 163 17 (BST.node 125 14 (BST.node 124 13 (BST.node 123 12 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 162 16 (BST.node 161 15 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 166 20 (BST.node 165 19 (BST.node 164 18 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 167 21 (BST.empty) (BST.empty))))) (BST.node 425 32 (BST.node 386 27 (BST.node 365 24 (BST.node 358 23 (BST.node 351 22 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 379 26 (BST.node 372 25 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 409 30 (BST.node 401 29 (BST.node 393 28 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 417 31 (BST.empty) (BST.empty)))) (BST.node 460 37 (BST.node 442 35 (BST.node 434 34 (BST.node 433 33 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 451 36 (BST.empty) (BST.empty))) (BST.node 480 40 (BST.node 471 39 (BST.node 462 38 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 489 41 (BST.empty) (BST.empty)))))) (BST.node 638 63 (BST.node 570 53 (BST.node 537 48 (BST.node 514 45 (BST.node 504 44 (BST.node 501 43 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 527 47 (BST.node 524 46 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 555 51 (BST.node 551 50 (BST.node 540 49 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 566 52 (BST.empty) (BST.empty)))) (BST.node 606 58 (BST.node 589 56 (BST.node 585 55 (BST.node 574 54 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 601 57 (BST.empty) (BST.empty))) (BST.node 628 61 (BST.node 616 60 (BST.node 611 59 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 633 62 (BST.empty) (BST.empty))))) (BST.node 718 74 (BST.node 681 69 (BST.node 663 66 (BST.node 657 65 (BST.node 644 64 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 675 68 (BST.node 669 67 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 704 72 (BST.node 697 71 (BST.node 690 70 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 711 73 (BST.empty) (BST.empty)))) (BST.node 754 79 (BST.node 739 77 (BST.node 732 76 (BST.node 725 75 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 743 78 (BST.empty) (BST.empty))) (BST.node 773 82 (BST.node 769 81 (BST.node 758 80 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 777 83 (BST.empty) (BST.empty))))))) (BST.node 1083 126 (BST.node 935 105 (BST.node 864 95 (BST.node 829 90 (BST.node 805 87 (BST.node 804 86 (BST.node 796 85 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 821 89 (BST.node 813 88 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 847 93 (BST.node 842 92 (BST.node 837 91 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 859 94 (BST.empty) (BST.empty)))) (BST.node 897 100 (BST.node 886 98 (BST.node 881 97 (BST.node 869 96 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 895 99 (BST.empty) (BST.empty))) (BST.node 917 103 (BST.node 915 102 (BST.node 906 101 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 926 104 (BST.empty) (BST.empty))))) (BST.node 1010 116 (BST.node 978 111 (BST.node 953 108 (BST.node 947 107 (BST.node 941 106 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 972 110 (BST.node 959 109 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 997 114 (BST.node 987 113 (BST.node 984 112 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1007 115 (BST.empty) (BST.empty)))) (BST.node 1048 121 (BST.node 1034 119 (BST.node 1023 118 (BST.node 1020 117 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1041 120 (BST.empty) (BST.empty))) (BST.node 1069 124 (BST.node 1062 123 (BST.node 1055 122 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1076 125 (BST.empty) (BST.empty)))))) (BST.node 1230 147 (BST.node 1158 137 (BST.node 1120 132 (BST.node 1105 129 (BST.node 1093 128 (BST.node 1088 127 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1115 131 (BST.node 1110 130 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 1145 135 (BST.node 1135 134 (BST.node 1132 133 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1148 136 (BST.empty) (BST.empty)))) (BST.node 1190 142 (BST.node 1181 140 (BST.node 1171 139 (BST.node 1168 138 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1189 141 (BST.empty) (BST.empty))) (BST.node 1214 145 (BST.node 1206 144 (BST.node 1198 143 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1222 146 (BST.empty) (BST.empty))))) (BST.node 1302 158 (BST.node 1273 153 (BST.node 1248 150 (BST.node 1242 149 (BST.node 1236 148 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1260 152 (BST.node 1254 151 (BST.empty) (BST.empty)) (BST.empty))) (BST.node 1294 156 (BST.node 1283 155 (BST.node 1279 154 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1298 157 (BST.empty) (BST.empty)))) (BST.node 1339 163 (BST.node 1328 161 (BST.node 1317 160 (BST.node 1313 159 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1330 162 (BST.empty) (BST.empty))) (BST.node 1359 166 (BST.node 1357 165 (BST.node 1348 164 (BST.empty) (BST.empty)) (BST.empty)) (BST.node 1368 167 (BST.empty) (BST.empty)))))))
def A2_7_3  : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (3)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))))
def B_7_3   : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (2054)) (ITree.leaf (81))) (ITree.node (ITree.leaf (84)) (ITree.node (ITree.leaf (80)) (ITree.leaf (82))))) (ITree.node (ITree.node (ITree.leaf (80)) (ITree.leaf (78))) (ITree.node (ITree.leaf (84)) (ITree.node (ITree.leaf (72)) (ITree.leaf (78)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (77)) (ITree.leaf (72))) (ITree.node (ITree.leaf (75)) (ITree.node (ITree.leaf (77)) (ITree.leaf (54))))) (ITree.node (ITree.node (ITree.leaf (72)) (ITree.node (ITree.leaf (54)) (ITree.leaf (77)))) (ITree.node (ITree.leaf (75)) (ITree.node (ITree.leaf (72)) (ITree.leaf (77))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (78)) (ITree.leaf (78))) (ITree.node (ITree.leaf (-208)) (ITree.node (ITree.leaf (56)) (ITree.leaf (56))))) (ITree.node (ITree.node (ITree.leaf (-208)) (ITree.leaf (78))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (80)) (ITree.leaf (82)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (80)) (ITree.leaf (84))) (ITree.node (ITree.leaf (81)) (ITree.node (ITree.leaf (84)) (ITree.leaf (-208))))) (ITree.node (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (54)) (ITree.leaf (54)))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (-208)) (ITree.leaf (81)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (56)) (ITree.leaf (77))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (75)) (ITree.leaf (83))))) (ITree.node (ITree.node (ITree.leaf (78)) (ITree.leaf (84))) (ITree.node (ITree.leaf (56)) (ITree.node (ITree.leaf (82)) (ITree.leaf (75)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (74)) (ITree.leaf (75))) (ITree.node (ITree.leaf (54)) (ITree.node (ITree.leaf (80)) (ITree.leaf (-208))))) (ITree.node (ITree.node (ITree.leaf (79)) (ITree.node (ITree.leaf (55)) (ITree.leaf (75)))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (54)) (ITree.leaf (82))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (78)) (ITree.leaf (84))) (ITree.node (ITree.leaf (79)) (ITree.node (ITree.leaf (82)) (ITree.leaf (77))))) (ITree.node (ITree.node (ITree.leaf (78)) (ITree.leaf (80))) (ITree.node (ITree.leaf (82)) (ITree.node (ITree.leaf (83)) (ITree.leaf (82)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (82)) (ITree.leaf (78))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (82)) (ITree.leaf (82))))) (ITree.node (ITree.node (ITree.leaf (80)) (ITree.node (ITree.leaf (79)) (ITree.leaf (78)))) (ITree.node (ITree.leaf (84)) (ITree.node (ITree.leaf (77)) (ITree.leaf (78))))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (78)) (ITree.leaf (72))) (ITree.node (ITree.leaf (54)) (ITree.node (ITree.leaf (77)) (ITree.leaf (75))))) (ITree.node (ITree.node (ITree.leaf (72)) (ITree.leaf (77))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (78)) (ITree.leaf (77)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (83)) (ITree.leaf (56))) (ITree.node (ITree.leaf (75)) (ITree.node (ITree.leaf (84)) (ITree.leaf (82))))) (ITree.node (ITree.node (ITree.leaf (82)) (ITree.node (ITree.leaf (78)) (ITree.leaf (77)))) (ITree.node (ITree.leaf (83)) (ITree.node (ITree.leaf (77)) (ITree.leaf (78))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (82)) (ITree.leaf (55))) (ITree.node (ITree.leaf (72)) (ITree.node (ITree.leaf (78)) (ITree.leaf (77))))) (ITree.node (ITree.node (ITree.leaf (54)) (ITree.leaf (79))) (ITree.node (ITree.leaf (83)) (ITree.node (ITree.leaf (80)) (ITree.leaf (55)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (82)) (ITree.leaf (78))) (ITree.node (ITree.leaf (72)) (ITree.node (ITree.leaf (80)) (ITree.leaf (82))))) (ITree.node (ITree.node (ITree.leaf (83)) (ITree.node (ITree.leaf (82)) (ITree.leaf (82)))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (78)) (ITree.leaf (82)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (82)) (ITree.leaf (83))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (80)) (ITree.leaf (72))))) (ITree.node (ITree.node (ITree.leaf (55)) (ITree.leaf (80))) (ITree.node (ITree.leaf (78)) (ITree.node (ITree.leaf (82)) (ITree.leaf (79)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (75)) (ITree.leaf (54))) (ITree.node (ITree.leaf (-208)) (ITree.node (ITree.leaf (55)) (ITree.leaf (78))))) (ITree.node (ITree.node (ITree.leaf (77)) (ITree.node (ITree.leaf (72)) (ITree.leaf (75)))) (ITree.node (ITree.leaf (77)) (ITree.node (ITree.leaf (54)) (ITree.leaf (72))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (82)) (ITree.leaf (74))) (ITree.node (ITree.leaf (54)) (ITree.node (ITree.leaf (56)) (ITree.leaf (75))))) (ITree.node (ITree.node (ITree.leaf (75)) (ITree.leaf (80))) (ITree.node (ITree.leaf (82)) (ITree.node (ITree.leaf (77)) (ITree.leaf (55)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (54)) (ITree.leaf (72))) (ITree.node (ITree.leaf (79)) (ITree.node (ITree.leaf (78)) (ITree.leaf (83))))) (ITree.node (ITree.node (ITree.leaf (82)) (ITree.node (ITree.leaf (77)) (ITree.leaf (74)))) (ITree.node (ITree.leaf (77)) (ITree.node (ITree.leaf (82)) (ITree.leaf (83)))))))))
def A2_7_4  : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (4)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (2)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))))
def B_7_4   : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (2625)) (ITree.leaf (58))) (ITree.node (ITree.leaf (71)) (ITree.node (ITree.leaf (75)) (ITree.leaf (62))))) (ITree.node (ITree.node (ITree.leaf (73)) (ITree.leaf (-153))) (ITree.node (ITree.leaf (69)) (ITree.node (ITree.leaf (56)) (ITree.leaf (82)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (58)) (ITree.leaf (88))) (ITree.node (ITree.leaf (87)) (ITree.node (ITree.leaf (82)) (ITree.leaf (74))))) (ITree.node (ITree.node (ITree.leaf (76)) (ITree.node (ITree.leaf (85)) (ITree.leaf (91)))) (ITree.node (ITree.leaf (62)) (ITree.node (ITree.leaf (83)) (ITree.leaf (92))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (83)) (ITree.leaf (-153))) (ITree.node (ITree.leaf (73)) (ITree.node (ITree.leaf (93)) (ITree.leaf (93))))) (ITree.node (ITree.node (ITree.leaf (73)) (ITree.leaf (-153))) (ITree.node (ITree.leaf (89)) (ITree.node (ITree.leaf (92)) (ITree.leaf (84)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (78)) (ITree.leaf (58))) (ITree.node (ITree.leaf (74)) (ITree.node (ITree.leaf (69)) (ITree.leaf (-147))))) (ITree.node (ITree.node (ITree.leaf (-154)) (ITree.node (ITree.leaf (73)) (ITree.leaf (74)))) (ITree.node (ITree.leaf (91)) (ITree.node (ITree.leaf (73)) (ITree.leaf (58)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (70)) (ITree.leaf (86))) (ITree.node (ITree.leaf (83)) (ITree.node (ITree.leaf (87)) (ITree.leaf (65))))) (ITree.node (ITree.node (ITree.leaf (82)) (ITree.leaf (71))) (ITree.node (ITree.leaf (70)) (ITree.node (ITree.leaf (55)) (ITree.leaf (62)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (84)) (ITree.leaf (85))) (ITree.node (ITree.leaf (85)) (ITree.node (ITree.leaf (75)) (ITree.leaf (-147))))) (ITree.node (ITree.node (ITree.leaf (58)) (ITree.node (ITree.leaf (71)) (ITree.leaf (85)))) (ITree.node (ITree.leaf (82)) (ITree.node (ITree.leaf (85)) (ITree.leaf (62))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (89)) (ITree.leaf (71))) (ITree.node (ITree.leaf (77)) (ITree.node (ITree.leaf (59)) (ITree.leaf (58))))) (ITree.node (ITree.node (ITree.leaf (82)) (ITree.leaf (73))) (ITree.node (ITree.leaf (83)) (ITree.node (ITree.leaf (71)) (ITree.leaf (73)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (59)) (ITree.leaf (82))) (ITree.node (ITree.leaf (83)) (ITree.node (ITree.leaf (55)) (ITree.leaf (87))))) (ITree.node (ITree.node (ITree.leaf (73)) (ITree.node (ITree.leaf (85)) (ITree.leaf (91)))) (ITree.node (ITree.leaf (58)) (ITree.node (ITree.leaf (92)) (ITree.leaf (-153))))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (88)) (ITree.leaf (87))) (ITree.node (ITree.leaf (73)) (ITree.node (ITree.leaf (82)) (ITree.leaf (85))))) (ITree.node (ITree.node (ITree.leaf (83)) (ITree.leaf (86))) (ITree.node (ITree.leaf (88)) (ITree.node (ITree.leaf (-154)) (ITree.leaf (92)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (-363)) (ITree.leaf (93))) (ITree.node (ITree.leaf (62)) (ITree.node (ITree.leaf (71)) (ITree.leaf (87))))) (ITree.node (ITree.node (ITree.leaf (55)) (ITree.node (ITree.leaf (82)) (ITree.leaf (82)))) (ITree.node (ITree.leaf (65)) (ITree.node (ITree.leaf (91)) (ITree.leaf (-154))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (83)) (ITree.leaf (89))) (ITree.node (ITree.leaf (83)) (ITree.node (ITree.leaf (91)) (ITree.leaf (58))))) (ITree.node (ITree.node (ITree.leaf (85)) (ITree.leaf (58))) (ITree.node (ITree.leaf (80)) (ITree.node (ITree.leaf (75)) (ITree.leaf (71)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (59)) (ITree.leaf (91))) (ITree.node (ITree.leaf (76)) (ITree.node (ITree.leaf (92)) (ITree.leaf (83))))) (ITree.node (ITree.node (ITree.leaf (71)) (ITree.node (ITree.leaf (73)) (ITree.leaf (59)))) (ITree.node (ITree.leaf (82)) (ITree.node (ITree.leaf (83)) (ITree.leaf (55)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (87)) (ITree.leaf (71))) (ITree.node (ITree.leaf (82)) (ITree.node (ITree.leaf (78)) (ITree.leaf (56))))) (ITree.node (ITree.node (ITree.leaf (71)) (ITree.leaf (73))) (ITree.node (ITree.leaf (88)) (ITree.node (ITree.leaf (62)) (ITree.leaf (85)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (87)) (ITree.leaf (74))) (ITree.node (ITree.leaf (73)) (ITree.node (ITree.leaf (89)) (ITree.leaf (88))))) (ITree.node (ITree.node (ITree.leaf (86)) (ITree.node (ITree.leaf (83)) (ITree.leaf (85)))) (ITree.node (ITree.leaf (82)) (ITree.node (ITree.leaf (73)) (ITree.leaf (87))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (87)) (ITree.leaf (84))) (ITree.node (ITree.leaf (73)) (ITree.node (ITree.leaf (93)) (ITree.leaf (87))))) (ITree.node (ITree.node (ITree.leaf (62)) (ITree.leaf (75))) (ITree.node (ITree.leaf (83)) (ITree.node (ITree.leaf (86)) (ITree.leaf (71)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (74)) (ITree.leaf (88))) (ITree.node (ITree.leaf (77)) (ITree.node (ITree.leaf (-154)) (ITree.leaf (80))))) (ITree.node (ITree.node (ITree.leaf (62)) (ITree.node (ITree.leaf (92)) (ITree.leaf (84)))) (ITree.node (ITree.leaf (58)) (ITree.node (ITree.leaf (84)) (ITree.leaf (71)))))))))

set_option maxRecDepth 4096 in
/-- CERT 1: Cubic (d = 3) Non-Bipartite Ramanujan Cayley Graph on Simple Group A_5 ~= PSL_2(F_5)
    (n = 60, Q = 500, diag = 201586 > 93210 = off_l1, 2.16x margin, 2.14x above R_circ^nb(3) = 28). -/
theorem cert_PSL2_F5_d3 :
    psl2Residual 5 60 elems5 keyMap5 8 500 1 A2_5_3 B_5_3 0 = 201586 /\
    psl2OffL1 5 60 elems5 keyMap5 8 500 1 A2_5_3 B_5_3 = 93210 /\
    psl2Residual 5 60 elems5 keyMap5 8 500 1 A2_5_3 B_5_3 0 >
      psl2OffL1 5 60 elems5 keyMap5 8 500 1 A2_5_3 B_5_3 := by
  decide

set_option maxRecDepth 4096 in
/-- CERT 2: Quartic (d = 4) Non-Bipartite Ramanujan Cayley Graph on Simple Group A_5 ~= PSL_2(F_5)
    (n = 60, Q = 500, diag = 250011 > 31836 = off_l1, 7.85x margin). -/
theorem cert_PSL2_F5_d4 :
    psl2Residual 5 60 elems5 keyMap5 12 500 1 A2_5_4 B_5_4 0 = 250011 /\
    psl2OffL1 5 60 elems5 keyMap5 12 500 1 A2_5_4 B_5_4 = 31836 /\
    psl2Residual 5 60 elems5 keyMap5 12 500 1 A2_5_4 B_5_4 0 >
      psl2OffL1 5 60 elems5 keyMap5 12 500 1 A2_5_4 B_5_4 := by
  decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
/-- CERT 3 (HEADLINE KLEIN QUARTIC SIMPLE GROUP, 6.00x ABOVE R_circ^nb(3) = 28!):
    Cubic (d = 3) Non-Bipartite Ramanujan Cayley Graph on PSL_2(F_7)
    (n = 168, Q = 1000, diag = 600410 > 155858 = off_l1, 3.85x margin). -/
theorem cert_PSL2_F7_d3 :
    psl2Residual 7 168 elems7 keyMap7 8 1000 1 A2_7_3 B_7_3 0 = 600410 /\
    psl2OffL1 7 168 elems7 keyMap7 8 1000 1 A2_7_3 B_7_3 = 155858 /\
    psl2Residual 7 168 elems7 keyMap7 8 1000 1 A2_7_3 B_7_3 0 >
      psl2OffL1 7 168 elems7 keyMap7 8 1000 1 A2_7_3 B_7_3 := by
  decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
/-- CERT 4: Quartic (d = 4) Non-Bipartite Ramanujan Cayley Graph on Klein Quartic PSL_2(F_7)
    (n = 168, Q = 1000, diag = 798698 > 228134 = off_l1, 3.50x margin, 4.80x above R_circ^nb(4) = 35). -/
theorem cert_PSL2_F7_d4 :
    psl2Residual 7 168 elems7 keyMap7 12 1000 1 A2_7_4 B_7_4 0 = 798698 /\
    psl2OffL1 7 168 elems7 keyMap7 12 1000 1 A2_7_4 B_7_4 = 228134 /\
    psl2Residual 7 168 elems7 keyMap7 12 1000 1 A2_7_4 B_7_4 0 >
      psl2OffL1 7 168 elems7 keyMap7 12 1000 1 A2_7_4 B_7_4 := by
  decide

-- ============================================================================
-- SECTION 4: ADVERSARIAL BROKEN-MODEL NEGATIVE CONTROLS (4 LITERAL neg_ctrl_*)
-- ============================================================================

/-- NEG CTRL 1: At m = 7 (n = 28), the cubic circulant parabolic wall does NOT fire
    ((3*49 - 7)^2 = 19600 < 20000 = 8*50^2), proving n = 32 (m = 8) is SHARP! -/
theorem neg_ctrl_m7_n28_wall_does_not_fire :
    ¬ ((3 * (7 : Int) ^ 2 - 7) ^ 2 > 8 * ((7 : Int) ^ 2 + 1) ^ 2) := by
  decide

set_option maxRecDepth 4096 in
/-- NEG CTRL 2: Tightening d=3 threshold from 8 to 6 (< phi^4 = 6.854) on A_5 fails! -/
theorem neg_ctrl_PSL2_F5_d3_thresh6_fails :
    ¬ (psl2Residual 5 60 elems5 keyMap5 6 500 1 A2_5_3 B_5_3 0 >
       psl2OffL1 5 60 elems5 keyMap5 6 500 1 A2_5_3 B_5_3) := by
  decide

set_option maxRecDepth 4096 in
/-- NEG CTRL 3: Tightening d=4 threshold from 12 to 10 (< (1+sqrt(5))^2) on A_5 fails! -/
theorem neg_ctrl_PSL2_F5_d4_thresh10_fails :
    ¬ (psl2Residual 5 60 elems5 keyMap5 10 500 1 A2_5_4 B_5_4 0 >
       psl2OffL1 5 60 elems5 keyMap5 10 500 1 A2_5_4 B_5_4) := by
  decide

set_option maxRecDepth 8192 in
/-- NEG CTRL 4: Tightening d=3 threshold from 8 to 7 on PSL_2(F_7) makes diagonal residual < 0! -/
theorem neg_ctrl_PSL2_F7_d3_thresh7_neg_diag :
    psl2Residual 7 168 elems7 keyMap7 7 1000 1 A2_7_3 B_7_3 0 < 0 := by
  decide

-- ============================================================================
-- AXIOM AUDIT
-- ============================================================================
#print axioms parab_norm_closed
#print axioms parab_dirichlet_closed
#print axioms cubic_circulant_nb_ge32_wall
#print axioms cert_PSL2_F5_d3
#print axioms cert_PSL2_F5_d4
#print axioms cert_PSL2_F7_d3
#print axioms cert_PSL2_F7_d4
#print axioms neg_ctrl_m7_n28_wall_does_not_fire
#print axioms neg_ctrl_PSL2_F5_d3_thresh6_fails
#print axioms neg_ctrl_PSL2_F5_d4_thresh10_fails
#print axioms neg_ctrl_PSL2_F7_d3_thresh7_neg_diag

end Wave14SimpleGroupRamanujan
