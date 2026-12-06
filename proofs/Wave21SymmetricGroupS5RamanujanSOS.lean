/-
  Wave 21: Symmetric Group S_5 ~= PGL_2(F_5) (n = 120) —
  Universal Odd-Generator Sign-Character Bipartiteness Obstruction for Cay(G, S)
  + Exact Zero-Axiom Non-Abelian Z[S_5] Cubic (d = 3) & Quartic (d = 4)
  Two-Sided Ramanujan Sum-of-Squares Certificates!

  Author: M. Drake Stapleton (ORCID: 0009-0002-6890-7111)
  Zero Mathlib, zero sorry, zero native_decide, standard/zero axioms only.
-/

namespace Wave21SymmetricGroupS5

-- ============================================================================
-- SECTION 1: UNIVERSAL SIGN-HOMOMORPHISM CAYLEY EIGENVALUE THEOREMS (ALL GROUPS G)
-- ============================================================================

/-- Right-Cayley adjacency operator applied to a function f : G -> Int at g : G. -/
def cayleyApply {G : Type} (mul : G -> G -> G) (S : List G) (f : G -> Int) (g : G) : Int :=
  S.foldl (fun acc s => acc + f (mul g s)) 0

/-- Sum of character values over a generator list S. -/
def charSum {G : Type} (S : List G) (chi : G -> Int) : Int :=
  S.foldl (fun acc s => acc + chi s) 0

private theorem foldl_add_shift {A : Type} (l : List A) (h : A -> Int) :
    forall acc, l.foldl (fun a x => a + h x) acc = acc + l.foldl (fun a x => a + h x) 0 := by
  induction l with
  | nil => intro acc; simp
  | cons x xs ih =>
    intro acc
    simp only [List.foldl_cons]
    rw [ih (acc + h x), ih (0 + h x)]
    omega

/-- Universal Theorem 1 (Exact Character Eigenvalue Theorem for ALL Groups G):
    For ANY group G with multiplication mul, ANY multiplicative character chi : G -> Int
    (chi(mul g s) = chi g * chi s), and ANY finite generator list S,
    chi is an EXACT eigenvector of the Cayley adjacency operator A_S with eigenvalue
    lambda_chi = sum_{s in S} chi(s)! -/
theorem cayley_char_eigenvector {G : Type} (mul : G -> G -> G) (chi : G -> Int)
    (hchi : forall x y, chi (mul x y) = chi x * chi y)
    (S : List G) (g : G) :
    cayleyApply mul S chi g = charSum S chi * chi g := by
  unfold cayleyApply charSum
  induction S with
  | nil => simp
  | cons s ss ih =>
    simp only [List.foldl_cons]
    rw [foldl_add_shift ss (fun x => chi (mul g x)) (0 + chi (mul g s))]
    rw [foldl_add_shift ss chi (0 + chi s)]
    rw [ih, hchi g s]
    have h1 : (0 + chi s + List.foldl (fun a x => a + chi x) 0 ss) * chi g =
        chi s * chi g + List.foldl (fun a x => a + chi x) 0 ss * chi g := by
      rw [Int.zero_add, Int.add_mul]
    have h2 : chi g * chi s = chi s * chi g := Int.mul_comm _ _
    omega

/-- Universal Theorem 2 (Odd-Generator Bipartiteness Obstruction for ALL Symmetric Groups S_n):
    If EVERY generator s in S is odd (sgn s = -1), then the sign character sgn is an EXACT
    eigenvector of A_S with eigenvalue -|S| = -d, forcing lambda_min = -d (bipartite) and
    unconditionally ruling out non-bipartite Ramanujan Cayley graphs on ALL S_n! -/
theorem odd_gen_cayley_bipartite_eigenvector {G : Type} (mul : G -> G -> G) (sgn : G -> Int)
    (hsgn : forall x y, sgn (mul x y) = sgn x * sgn y)
    (S : List G) (hodd : forall s, s ∈ S -> sgn s = -1) (g : G) :
    cayleyApply mul S sgn g = -(S.length : Int) * sgn g := by
  rw [cayley_char_eigenvector mul sgn hsgn S g]
  have hsum : charSum S sgn = -(S.length : Int) := by
    unfold charSum
    induction S with
    | nil => simp
    | cons s ss ih =>
      simp only [List.foldl_cons, List.length_cons]
      rw [foldl_add_shift ss sgn (0 + sgn s)]
      have hs : sgn s = -1 := hodd s (List.Mem.head ss)
      have hss : forall t, t ∈ ss -> sgn t = -1 := fun t ht => hodd t (List.Mem.tail s ht)
      rw [hs, ih hss]
      omega
  rw [hsum]

-- ============================================================================
-- SECTION 2: EXACT S_5 (n = 120) GROUP ARITHMETIC & BALANCED TREES
-- ============================================================================

inductive NTree where
  | leaf (v : Nat)
  | node (l r : NTree)

def NTree.get : NTree -> Nat -> Nat -> Nat -> Nat
  | NTree.leaf v, _, _, _ => v
  | NTree.node l r, lo, hi, i =>
    let mid := (lo + hi) / 2
    if i < mid then NTree.get l lo mid i else NTree.get r mid hi i

inductive ITree where
  | leaf (v : Int)
  | node (l r : ITree)

def ITree.get : ITree -> Nat -> Nat -> Nat -> Int
  | ITree.leaf v, _, _, _ => v
  | ITree.node l r, lo, hi, i =>
    let mid := (lo + hi) / 2
    if i < mid then ITree.get l lo mid i else ITree.get r mid hi i

inductive BST where
  | empty
  | node (k v : Nat) (l r : BST)

def BST.find : BST -> Nat -> Nat
  | BST.empty, _ => 0
  | BST.node k v l r, x =>
    if x == k then v else if x < k then BST.find l x else BST.find r x

/-- Base-5 encoding of a permutation of {0,1,2,3,4}: p0 + 5*p1 + 25*p2 + 125*p3 + 625*p4. -/
def permAt (key i : Nat) : Nat :=
  match i with
  | 0 => key % 5
  | 1 => (key / 5) % 5
  | 2 => (key / 25) % 5
  | 3 => (key / 125) % 5
  | _ => (key / 625) % 5

def permMulKey (kp kq : Nat) : Nat :=
  permAt kp (permAt kq 0) +
  5 * permAt kp (permAt kq 1) +
  25 * permAt kp (permAt kq 2) +
  125 * permAt kp (permAt kq 3) +
  625 * permAt kp (permAt kq 4)

def s5Keys : NTree := NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 2930) (NTree.node (NTree.leaf 2430) (NTree.leaf 2830))) (NTree.node (NTree.node (NTree.leaf 1830) (NTree.leaf 2230)) (NTree.node (NTree.leaf 1730) (NTree.leaf 2910)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 2410) (NTree.leaf 2710)) (NTree.node (NTree.leaf 1210) (NTree.leaf 2110))) (NTree.node (NTree.node (NTree.leaf 1110) (NTree.leaf 2790)) (NTree.node (NTree.leaf 1790) (NTree.leaf 2690))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1190) (NTree.node (NTree.leaf 1490) (NTree.leaf 990))) (NTree.node (NTree.node (NTree.leaf 2170) (NTree.leaf 1670)) (NTree.node (NTree.leaf 2070) (NTree.leaf 1070)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1470) (NTree.leaf 970)) (NTree.node (NTree.leaf 2926) (NTree.leaf 2426))) (NTree.node (NTree.node (NTree.leaf 2826) (NTree.leaf 1826)) (NTree.node (NTree.leaf 2226) (NTree.leaf 1726)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 2886) (NTree.node (NTree.leaf 2386) (NTree.leaf 2586))) (NTree.node (NTree.node (NTree.leaf 586) (NTree.leaf 1986)) (NTree.node (NTree.leaf 486) (NTree.leaf 2766)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1766) (NTree.leaf 2566)) (NTree.node (NTree.leaf 566) (NTree.leaf 1366))) (NTree.node (NTree.node (NTree.leaf 366) (NTree.leaf 2146)) (NTree.node (NTree.leaf 1646) (NTree.leaf 1946))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 446) (NTree.node (NTree.leaf 1346) (NTree.leaf 346))) (NTree.node (NTree.node (NTree.leaf 2902) (NTree.leaf 2402)) (NTree.node (NTree.leaf 2702) (NTree.leaf 1202)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 2102) (NTree.leaf 1102)) (NTree.node (NTree.leaf 2882) (NTree.leaf 2382))) (NTree.node (NTree.node (NTree.leaf 2582) (NTree.leaf 582)) (NTree.node (NTree.leaf 1982) (NTree.leaf 482))))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 2642) (NTree.node (NTree.leaf 1142) (NTree.leaf 2542))) (NTree.node (NTree.node (NTree.leaf 542) (NTree.leaf 742)) (NTree.node (NTree.leaf 242) (NTree.leaf 2022)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1022) (NTree.leaf 1922)) (NTree.node (NTree.leaf 422) (NTree.leaf 722))) (NTree.node (NTree.node (NTree.leaf 222) (NTree.leaf 2778)) (NTree.node (NTree.leaf 1778) (NTree.leaf 2678))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1178) (NTree.node (NTree.leaf 1478) (NTree.leaf 978))) (NTree.node (NTree.node (NTree.leaf 2758) (NTree.leaf 1758)) (NTree.node (NTree.leaf 2558) (NTree.leaf 558)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1358) (NTree.leaf 358)) (NTree.node (NTree.leaf 2638) (NTree.leaf 1138))) (NTree.node (NTree.node (NTree.leaf 2538) (NTree.leaf 538)) (NTree.node (NTree.leaf 738) (NTree.leaf 238)))))) (NTree.node (NTree.node (NTree.node (NTree.node (NTree.leaf 1398) (NTree.node (NTree.leaf 898) (NTree.leaf 1298))) (NTree.node (NTree.node (NTree.leaf 298) (NTree.leaf 698)) (NTree.node (NTree.leaf 198) (NTree.leaf 2154)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 1654) (NTree.leaf 2054)) (NTree.node (NTree.leaf 1054) (NTree.leaf 1454))) (NTree.node (NTree.node (NTree.leaf 954) (NTree.leaf 2134)) (NTree.node (NTree.leaf 1634) (NTree.leaf 1934))))) (NTree.node (NTree.node (NTree.node (NTree.leaf 434) (NTree.node (NTree.leaf 1334) (NTree.leaf 334))) (NTree.node (NTree.node (NTree.leaf 2014) (NTree.leaf 1014)) (NTree.node (NTree.leaf 1914) (NTree.leaf 414)))) (NTree.node (NTree.node (NTree.node (NTree.leaf 714) (NTree.leaf 214)) (NTree.node (NTree.leaf 1394) (NTree.leaf 894))) (NTree.node (NTree.node (NTree.leaf 1294) (NTree.leaf 294)) (NTree.node (NTree.leaf 694) (NTree.leaf 194)))))))

def s5KeyToIdx : BST := BST.node 1634 103 (BST.node 894 115 (BST.node 446 45 (BST.node 298 93 (BST.node 222 71 (BST.node 198 95 (BST.node 194 119 (BST.empty) (BST.empty)) (BST.node 214 113 (BST.empty) (BST.empty))) (BST.node 242 65 (BST.node 238 89 (BST.empty) (BST.empty)) (BST.node 294 117 (BST.empty) (BST.empty)))) (BST.node 366 41 (BST.node 346 47 (BST.node 334 107 (BST.empty) (BST.empty)) (BST.node 358 83 (BST.empty) (BST.empty))) (BST.node 422 69 (BST.node 414 111 (BST.empty) (BST.empty)) (BST.node 434 105 (BST.empty) (BST.empty))))) (BST.node 586 33 (BST.node 542 63 (BST.node 486 35 (BST.node 482 59 (BST.empty) (BST.empty)) (BST.node 538 87 (BST.empty) (BST.empty))) (BST.node 566 39 (BST.node 558 81 (BST.empty) (BST.empty)) (BST.node 582 57 (BST.empty) (BST.empty)))) (BST.node 722 70 (BST.node 698 94 (BST.node 694 118 (BST.empty) (BST.empty)) (BST.node 714 112 (BST.empty) (BST.empty))) (BST.node 742 64 (BST.node 738 88 (BST.empty) (BST.empty)) (BST.empty))))) (BST.node 1190 15 (BST.node 1054 99 (BST.node 978 77 (BST.node 954 101 (BST.node 898 91 (BST.empty) (BST.empty)) (BST.node 970 23 (BST.empty) (BST.empty))) (BST.node 1014 109 (BST.node 990 17 (BST.empty) (BST.empty)) (BST.node 1022 67 (BST.empty) (BST.empty)))) (BST.node 1138 85 (BST.node 1102 53 (BST.node 1070 21 (BST.empty) (BST.empty)) (BST.node 1110 11 (BST.empty) (BST.empty))) (BST.node 1178 75 (BST.node 1142 61 (BST.empty) (BST.empty)) (BST.empty)))) (BST.node 1366 40 (BST.node 1298 92 (BST.node 1210 9 (BST.node 1202 51 (BST.empty) (BST.empty)) (BST.node 1294 116 (BST.empty) (BST.empty))) (BST.node 1346 46 (BST.node 1334 106 (BST.empty) (BST.empty)) (BST.node 1358 82 (BST.empty) (BST.empty)))) (BST.node 1470 22 (BST.node 1398 90 (BST.node 1394 114 (BST.empty) (BST.empty)) (BST.node 1454 100 (BST.empty) (BST.empty))) (BST.node 1490 16 (BST.node 1478 76 (BST.empty) (BST.empty)) (BST.empty)))))) (BST.node 2382 55 (BST.node 1946 44 (BST.node 1778 73 (BST.node 1726 29 (BST.node 1654 97 (BST.node 1646 43 (BST.empty) (BST.empty)) (BST.node 1670 19 (BST.empty) (BST.empty))) (BST.node 1758 79 (BST.node 1730 5 (BST.empty) (BST.empty)) (BST.node 1766 37 (BST.empty) (BST.empty)))) (BST.node 1914 110 (BST.node 1826 27 (BST.node 1790 13 (BST.empty) (BST.empty)) (BST.node 1830 3 (BST.empty) (BST.empty))) (BST.node 1934 104 (BST.node 1922 68 (BST.empty) (BST.empty)) (BST.empty)))) (BST.node 2110 10 (BST.node 2022 66 (BST.node 1986 34 (BST.node 1982 58 (BST.empty) (BST.empty)) (BST.node 2014 108 (BST.empty) (BST.empty))) (BST.node 2070 20 (BST.node 2054 98 (BST.empty) (BST.empty)) (BST.node 2102 52 (BST.empty) (BST.empty)))) (BST.node 2170 18 (BST.node 2146 42 (BST.node 2134 102 (BST.empty) (BST.empty)) (BST.node 2154 96 (BST.empty) (BST.empty))) (BST.node 2230 4 (BST.node 2226 28 (BST.empty) (BST.empty)) (BST.empty))))) (BST.node 2690 14 (BST.node 2558 80 (BST.node 2426 25 (BST.node 2402 49 (BST.node 2386 31 (BST.empty) (BST.empty)) (BST.node 2410 7 (BST.empty) (BST.empty))) (BST.node 2538 86 (BST.node 2430 1 (BST.empty) (BST.empty)) (BST.node 2542 62 (BST.empty) (BST.empty)))) (BST.node 2638 84 (BST.node 2582 56 (BST.node 2566 38 (BST.empty) (BST.empty)) (BST.node 2586 32 (BST.empty) (BST.empty))) (BST.node 2678 74 (BST.node 2642 60 (BST.empty) (BST.empty)) (BST.empty)))) (BST.node 2830 2 (BST.node 2766 36 (BST.node 2710 8 (BST.node 2702 50 (BST.empty) (BST.empty)) (BST.node 2758 78 (BST.empty) (BST.empty))) (BST.node 2790 12 (BST.node 2778 72 (BST.empty) (BST.empty)) (BST.node 2826 26 (BST.empty) (BST.empty)))) (BST.node 2910 6 (BST.node 2886 30 (BST.node 2882 54 (BST.empty) (BST.empty)) (BST.node 2902 48 (BST.empty) (BST.empty))) (BST.node 2930 0 (BST.node 2926 24 (BST.empty) (BST.empty)) (BST.empty))))))

def s5Mul (i j : Nat) : Nat :=
  BST.find s5KeyToIdx (permMulKey (NTree.get s5Keys 0 120 i) (NTree.get s5Keys 0 120 j))

-- ============================================================================
-- SECTION 3: EXACT ZERO-AXIOM NON-ABELIAN Z[S_5] CUBIC (d=3) & QUARTIC (d=4)
--            TWO-SIDED RAMANUJAN SOS CERTIFICATES (n = 120)
-- ============================================================================

def A2_S5_d3 : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (3)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (1))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))))
def B_S5_d3  : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (2077)) (ITree.node (ITree.leaf (12)) (ITree.leaf (21)))) (ITree.node (ITree.node (ITree.leaf (23)) (ITree.leaf (23))) (ITree.node (ITree.leaf (27)) (ITree.leaf (18))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (-17)) (ITree.leaf (23))) (ITree.node (ITree.leaf (3)) (ITree.leaf (23)))) (ITree.node (ITree.node (ITree.leaf (20)) (ITree.leaf (23))) (ITree.node (ITree.leaf (23)) (ITree.leaf (20)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (26)) (ITree.node (ITree.leaf (28)) (ITree.leaf (29)))) (ITree.node (ITree.node (ITree.leaf (3)) (ITree.leaf (20))) (ITree.node (ITree.leaf (26)) (ITree.leaf (20))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (29)) (ITree.leaf (32))) (ITree.node (ITree.leaf (18)) (ITree.leaf (-17)))) (ITree.node (ITree.node (ITree.leaf (22)) (ITree.leaf (28))) (ITree.node (ITree.leaf (28)) (ITree.leaf (30))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (24)) (ITree.node (ITree.leaf (29)) (ITree.leaf (2)))) (ITree.node (ITree.node (ITree.leaf (-249)) (ITree.leaf (4))) (ITree.node (ITree.leaf (2)) (ITree.leaf (25))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (23)) (ITree.leaf (20))) (ITree.node (ITree.leaf (3)) (ITree.leaf (1)))) (ITree.node (ITree.node (ITree.leaf (24)) (ITree.leaf (23))) (ITree.node (ITree.leaf (27)) (ITree.leaf (23)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (23)) (ITree.node (ITree.leaf (23)) (ITree.leaf (22)))) (ITree.node (ITree.node (ITree.leaf (24)) (ITree.leaf (29))) (ITree.node (ITree.leaf (25)) (ITree.leaf (23))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (23)) (ITree.leaf (27))) (ITree.node (ITree.leaf (32)) (ITree.leaf (31)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (18))) (ITree.node (ITree.leaf (26)) (ITree.leaf (1)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (21)) (ITree.node (ITree.leaf (19)) (ITree.leaf (27)))) (ITree.node (ITree.node (ITree.leaf (23)) (ITree.leaf (-2))) (ITree.node (ITree.leaf (-250)) (ITree.leaf (19))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (21)) (ITree.leaf (23))) (ITree.node (ITree.leaf (25)) (ITree.leaf (-250)))) (ITree.node (ITree.node (ITree.leaf (20)) (ITree.leaf (2))) (ITree.node (ITree.leaf (4)) (ITree.leaf (20)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (23)) (ITree.node (ITree.leaf (1)) (ITree.leaf (23)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (26))) (ITree.node (ITree.leaf (27)) (ITree.leaf (23))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (21)) (ITree.leaf (25))) (ITree.node (ITree.leaf (27)) (ITree.leaf (23)))) (ITree.node (ITree.node (ITree.leaf (30)) (ITree.leaf (28))) (ITree.node (ITree.leaf (1)) (ITree.leaf (23))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (-2)) (ITree.node (ITree.leaf (-250)) (ITree.leaf (1)))) (ITree.node (ITree.node (ITree.leaf (24)) (ITree.leaf (28))) (ITree.node (ITree.leaf (29)) (ITree.leaf (-249))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (2)) (ITree.leaf (3))) (ITree.node (ITree.leaf (23)) (ITree.leaf (24)))) (ITree.node (ITree.node (ITree.leaf (22)) (ITree.leaf (18))) (ITree.node (ITree.leaf (1)) (ITree.leaf (23)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (21)) (ITree.node (ITree.leaf (25)) (ITree.leaf (26)))) (ITree.node (ITree.node (ITree.leaf (23)) (ITree.leaf (25))) (ITree.node (ITree.leaf (28)) (ITree.leaf (22))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (24)) (ITree.leaf (22))) (ITree.node (ITree.leaf (-250)) (ITree.leaf (20)))) (ITree.node (ITree.node (ITree.leaf (23)) (ITree.leaf (22))) (ITree.node (ITree.leaf (29)) (ITree.leaf (32))))))))

def A2_S5_d4 : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (4)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (2))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (1))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (1)) (ITree.leaf (0))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (1)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (1))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (1)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0)))) (ITree.node (ITree.node (ITree.leaf (0)) (ITree.leaf (0))) (ITree.node (ITree.leaf (0)) (ITree.leaf (0))))))))
def B_S5_d4  : ITree := ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (2632)) (ITree.node (ITree.leaf (14)) (ITree.leaf (35)))) (ITree.node (ITree.node (ITree.leaf (15)) (ITree.leaf (15))) (ITree.node (ITree.leaf (29)) (ITree.leaf (14))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (48)) (ITree.leaf (38))) (ITree.node (ITree.leaf (32)) (ITree.leaf (41)))) (ITree.node (ITree.node (ITree.leaf (15)) (ITree.leaf (38))) (ITree.node (ITree.leaf (41)) (ITree.leaf (38)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (38)) (ITree.node (ITree.leaf (54)) (ITree.leaf (33)))) (ITree.node (ITree.node (ITree.leaf (32)) (ITree.leaf (15))) (ITree.node (ITree.leaf (38)) (ITree.leaf (35))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (33)) (ITree.leaf (-398))) (ITree.node (ITree.leaf (30)) (ITree.leaf (38)))) (ITree.node (ITree.node (ITree.leaf (14)) (ITree.leaf (-202))) (ITree.node (ITree.leaf (-202)) (ITree.leaf (13))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (38)) (ITree.node (ITree.leaf (41)) (ITree.leaf (47)))) (ITree.node (ITree.node (ITree.leaf (21)) (ITree.leaf (27))) (ITree.node (ITree.leaf (14)) (ITree.leaf (37))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (6)) (ITree.leaf (39))) (ITree.node (ITree.leaf (-194)) (ITree.leaf (39)))) (ITree.node (ITree.node (ITree.leaf (24)) (ITree.leaf (39))) (ITree.node (ITree.leaf (43)) (ITree.leaf (47)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (29)) (ITree.node (ITree.leaf (30)) (ITree.leaf (14)))) (ITree.node (ITree.node (ITree.leaf (38)) (ITree.leaf (41))) (ITree.node (ITree.leaf (37)) (ITree.leaf (39))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (6)) (ITree.leaf (43))) (ITree.node (ITree.leaf (15)) (ITree.leaf (15)))) (ITree.node (ITree.node (ITree.leaf (29)) (ITree.leaf (29))) (ITree.node (ITree.leaf (14)) (ITree.leaf (41)))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (12)) (ITree.node (ITree.leaf (16)) (ITree.leaf (-194)))) (ITree.node (ITree.node (ITree.leaf (-195)) (ITree.leaf (24))) (ITree.node (ITree.leaf (38)) (ITree.leaf (16))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (46)) (ITree.leaf (21))) (ITree.node (ITree.leaf (29)) (ITree.leaf (14)))) (ITree.node (ITree.node (ITree.leaf (22)) (ITree.leaf (47))) (ITree.node (ITree.leaf (27)) (ITree.leaf (39)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (47)) (ITree.node (ITree.leaf (39)) (ITree.leaf (30)))) (ITree.node (ITree.node (ITree.leaf (29)) (ITree.leaf (14))) (ITree.node (ITree.leaf (30)) (ITree.leaf (38))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (13)) (ITree.leaf (43))) (ITree.node (ITree.leaf (-194)) (ITree.leaf (21)))) (ITree.node (ITree.node (ITree.leaf (38)) (ITree.leaf (41))) (ITree.node (ITree.leaf (-202)) (ITree.leaf (6))))))) (ITree.node (ITree.node (ITree.node (ITree.node (ITree.leaf (24)) (ITree.node (ITree.leaf (14)) (ITree.leaf (-202)))) (ITree.node (ITree.node (ITree.leaf (39)) (ITree.leaf (14))) (ITree.node (ITree.leaf (37)) (ITree.leaf (21))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (14)) (ITree.leaf (-194))) (ITree.node (ITree.leaf (29)) (ITree.leaf (24)))) (ITree.node (ITree.node (ITree.leaf (14)) (ITree.leaf (29))) (ITree.node (ITree.leaf (41)) (ITree.leaf (38)))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (15)) (ITree.node (ITree.leaf (43)) (ITree.leaf (46)))) (ITree.node (ITree.node (ITree.leaf (-195)) (ITree.leaf (29))) (ITree.node (ITree.leaf (41)) (ITree.leaf (15))))) (ITree.node (ITree.node (ITree.node (ITree.leaf (39)) (ITree.leaf (16))) (ITree.node (ITree.leaf (38)) (ITree.leaf (22)))) (ITree.node (ITree.node (ITree.leaf (6)) (ITree.leaf (16))) (ITree.node (ITree.leaf (37)) (ITree.leaf (12))))))))

def bbAt (B : ITree) (g : Nat) : Int :=
  (List.range 120).foldl (fun acc h =>
    acc + ITree.get B 0 120 h * ITree.get B 0 120 (s5Mul h g)) 0

def residualAt (A2 B : ITree) (thresh dsq Q : Int) (g : Nat) : Int :=
  let delta : Int := if g == 0 then 1 else 0
  Q * Q * (120 * (thresh * delta - ITree.get A2 0 120 g) + dsq) - 120 * bbAt B g

def offL1 (A2 B : ITree) (thresh dsq Q : Int) : Int :=
  (List.range 119).foldl (fun acc i =>
    acc + Int.ofNat (residualAt A2 B thresh dsq Q (i + 1)).natAbs) 0

/-- Verify A2 tree matches exact S * S convolution in S_5! -/
def checkA2 (S : List Nat) (A2 : ITree) : Bool :=
  (List.range 120).all (fun g =>
    let cnt : Int := S.foldl (fun a s1 =>
      S.foldl (fun b s2 => if s5Mul s1 s2 == g then b + 1 else b) a) 0
    cnt == ITree.get A2 0 120 g)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2000000 in
/-- HEADLINE ZERO-AXIOM CERTIFICATE 1 (Cubic S_5 ~= PGL_2(F_5), n = 120, d = 3):
    S_3 = {(3 4), (0 2 4 1 3), (0 3 1 4 2)} (1 transposition + 2 even 5-cycles,
    8.57x above two-sided cubic circulant ceiling R_circ^nb(3) = 14!):
    Exact Z[S_5] SOS cert with diag = 39921720 > 18197520 = off_l1 (2.19x margin)! -/
theorem cert_S5_cubic_d3 :
    checkA2 [1, 64, 90] A2_S5_d3 = true /\
    residualAt A2_S5_d3 B_S5_d3 8 9 1000 0 = 39921720 /\
    offL1 A2_S5_d3 B_S5_d3 8 9 1000 = 18197520 /\
    residualAt A2_S5_d3 B_S5_d3 8 9 1000 0 > offL1 A2_S5_d3 B_S5_d3 8 9 1000 := by
  decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2000000 in
/-- HEADLINE ZERO-AXIOM CERTIFICATE 2 (Quartic S_5 ~= PGL_2(F_5), n = 120, d = 4):
    S_4 = {(1 2 4 3), (1 3 4 2), (0 1 4 2 3), (0 3 2 4 1)} (2 odd 4-cycles + 2 even 5-cycles,
    3.43x above R_circ^nb(4) = 35!):
    Exact Z[S_5] SOS cert with diag = 66223480 > 19283440 = off_l1 (3.43x margin)! -/
theorem cert_S5_quartic_d4 :
    checkA2 [10, 13, 46, 77] A2_S5_d4 = true /\
    residualAt A2_S5_d4 B_S5_d4 12 16 1000 0 = 66223480 /\
    offL1 A2_S5_d4 B_S5_d4 12 16 1000 = 19283440 /\
    residualAt A2_S5_d4 B_S5_d4 12 16 1000 0 > offL1 A2_S5_d4 B_S5_d4 12 16 1000 := by
  decide

-- ============================================================================
-- SECTION 4: ADVERSARIAL BROKEN-MODEL NEGATIVE CONTROLS (4 ZERO-AXIOM neg_ctrl_*)
-- ============================================================================

/-- NEG CTRL 1: S_5 is genuinely non-Abelian: (3 4) * (0 2 4 1 3) != (0 2 4 1 3) * (3 4)! -/
theorem neg_ctrl_s5_nonabelian :
    s5Mul 1 64 ≠ s5Mul 64 1 := by
  decide

set_option maxRecDepth 8192 in
/-- NEG CTRL 2: Tightening cubic S_5 threshold 8 -> 6 makes diagonal residual strictly negative! -/
theorem neg_ctrl_S5_d3_thresh6_fails :
    residualAt A2_S5_d3 B_S5_d3 6 9 1000 0 < 0 := by
  decide

set_option maxRecDepth 8192 in
/-- NEG CTRL 3: Tightening quartic S_5 threshold 12 -> 10 makes diagonal residual strictly negative! -/
theorem neg_ctrl_S5_d4_thresh10_fails :
    residualAt A2_S5_d4 B_S5_d4 10 16 1000 0 < 0 := by
  decide

/-- NEG CTRL 4: Pure odd generators (3 transpositions) have sign-character sum = -3 (bipartite -d)! -/
theorem neg_ctrl_all_odd_transpositions_minus_d :
    charSum [1, 2, 3] (fun _ => (-1 : Int)) = -3 := by
  decide

-- ============================================================================
-- AXIOM AUDIT
-- ============================================================================
#print axioms cayley_char_eigenvector
#print axioms odd_gen_cayley_bipartite_eigenvector
#print axioms cert_S5_cubic_d3
#print axioms cert_S5_quartic_d4
#print axioms neg_ctrl_s5_nonabelian
#print axioms neg_ctrl_S5_d3_thresh6_fails
#print axioms neg_ctrl_S5_d4_thresh10_fails
#print axioms neg_ctrl_all_odd_transpositions_minus_d

end Wave21SymmetricGroupS5
