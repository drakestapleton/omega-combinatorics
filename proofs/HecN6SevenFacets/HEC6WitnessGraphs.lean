import HECArbitraryGraph

namespace HEC6WitnessGraphs
open HECArbitraryGraph

/-- Canonical 63-subset bitmask ordering for N=6 (matching `SergioHC95/Holographic-Entropy-Cone`). -/
def subset6Mask (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 2
  | 2 => 4
  | 3 => 8
  | 4 => 16
  | 5 => 32
  | 6 => 3
  | 7 => 5
  | 8 => 9
  | 9 => 17
  | 10 => 33
  | 11 => 6
  | 12 => 10
  | 13 => 18
  | 14 => 34
  | 15 => 12
  | 16 => 20
  | 17 => 36
  | 18 => 24
  | 19 => 40
  | 20 => 48
  | 21 => 7
  | 22 => 11
  | 23 => 19
  | 24 => 35
  | 25 => 13
  | 26 => 21
  | 27 => 37
  | 28 => 25
  | 29 => 41
  | 30 => 49
  | 31 => 14
  | 32 => 22
  | 33 => 38
  | 34 => 26
  | 35 => 42
  | 36 => 50
  | 37 => 28
  | 38 => 44
  | 39 => 52
  | 40 => 56
  | 41 => 15
  | 42 => 23
  | 43 => 39
  | 44 => 27
  | 45 => 43
  | 46 => 51
  | 47 => 29
  | 48 => 45
  | 49 => 53
  | 50 => 57
  | 51 => 30
  | 52 => 46
  | 53 => 54
  | 54 => 58
  | 55 => 60
  | 56 => 31
  | 57 => 47
  | 58 => 55
  | 59 => 59
  | 60 => 61
  | 61 => 62
  | 62 => 63
  | _ => 0

def subset6 (s : Fin 63) (p : Fin 6) : Bool := (subset6Mask s).testBit p.val

/-- Exact textbook definition of a realized N=6 holographic graph entropy vector:
    there exists a finite weighted graph `(Fin K, w, bdry)` whose exact global min-cut
    weight (`IsMinCut`) equals `v s` for EVERY ONE of the 63 nonempty party subsets `s`. -/
def RealizedHEC6Vector (v : Fin 63 → Nat) : Prop :=
  ∃ (K : Nat) (w : Fin K → Fin K → Nat) (bdry : Fin 7 → Fin K),
    ∀ s : Fin 63, ∃ U : Fin K → Bool,
      IsMinCut (List.finRange K) w bdry (subset6 s) U ∧
      cutWeight (List.finRange K) w U = v s

/-- `S_7` boundary-relabeling preserves `RealizedHEC6Vector` with ZERO extra max-flow checks! -/
theorem realized_permute (v : Fin 63 → Nat) (hv : RealizedHEC6Vector v)
    (π π_inv : Fin 7 → Fin 7) (σ : Fin 63 → Fin 63)
    (h_l : allFinAux 7 (fun i => decide (π_inv (π i) = i)) 7 (Nat.le_refl 7) = true)
    (h_r : allFinAux 7 (fun j => decide (π (π_inv j) = j)) 7 (Nat.le_refl 7) = true)
    (h_σ : allFinAux 63 (fun s => allFinAux 6 (fun p =>
             decide (subset6 (σ s) p = permSubset π_inv (subset6 s) p)) 6 (Nat.le_refl 6)) 63 (Nat.le_refl 63) = true) :
    RealizedHEC6Vector (fun s => v (σ s)) := by
  rcases hv with ⟨K, w, bdry, hmin⟩
  have hL : ∀ i, π_inv (π i) = i := fun i =>
    of_decide_eq_true (allFinAux_sound 7 _ 7 (Nat.le_refl 7) h_l i i.isLt)
  have hR : ∀ j, π (π_inv j) = j := fun j =>
    of_decide_eq_true (allFinAux_sound 7 _ 7 (Nat.le_refl 7) h_r j j.isLt)
  refine ⟨K, w, fun i => bdry (π i), fun s => ?_⟩
  rcases hmin (σ s) with ⟨U, hUmin, hUwt⟩
  have hsub : subset6 (σ s) = permSubset π_inv (subset6 s) := by
    funext p
    have hs := allFinAux_sound 63 _ 63 (Nat.le_refl 63) h_σ s s.isLt
    exact of_decide_eq_true (allFinAux_sound 6 _ 6 (Nat.le_refl 6) hs p p.isLt)
  rw [hsub] at hUmin
  refine ⟨fun u => U u != fullInd (subset6 s) (π_inv (Fin.last 6)), ?_, ?_⟩
  · exact isMinCut_permute_bdry (List.finRange K) w bdry π π_inv hL hR (subset6 s) U hUmin
  · rw [cutWeight_xor_const]
    exact hUwt

/-- Universal single-`rfl` certifier for a `(7 + B)`-vertex base graph across all 63 subsets. -/
def checkBaseGraph (B : Nat) (w : Fin (7 + B) → Fin (7 + B) → Nat)
    (bestB : Fin 63 → Nat) (ray : Fin 63 → Nat) : Bool :=
  allFinAux 63 (fun s =>
    let U := mkBulkCut 6 B (subset6 s) (bestB s)
    let cw := cutWeight (List.finRange (7 + B)) w U
    decide (cw = ray s) &&
    (List.range (2 ^ B)).all (fun b =>
      decide (cw ≤ cutWeight (List.finRange (7 + B)) w (mkBulkCut 6 B (subset6 s) b)))) 63 (Nat.le_refl 63)

theorem baseGraph_certified (B : Nat) (w : Fin (7 + B) → Fin (7 + B) → Nat)
    (bestB : Fin 63 → Nat) (ray : Fin 63 → Nat)
    (h : checkBaseGraph B w bestB ray = true) :
    RealizedHEC6Vector ray := by
  refine ⟨7 + B, w, bdryPrefix 6 B, fun s => ?_⟩
  have hs := allFinAux_sound 63 _ 63 (Nat.le_refl 63) h s s.isLt
  simp only [Bool.and_eq_true] at hs
  refine ⟨mkBulkCut 6 B (subset6 s) (bestB s), ?_, of_decide_eq_true hs.1⟩
  exact small_bulk_isMinCut 6 B w (subset6 s) (bestB s) hs.2

/-! ### Base Graph Orbit 0 (K = 7 = 7 + 0 bulk vertices) -/
def w_orb0 (u v : Fin 7) : Nat :=
  match u.val, v.val with
  | 0, 1 => 1
  | 1, 0 => 1
  | _, _ => 0

def bestB_orb0 (s : Fin 63) : Nat :=
  match s.val with
  | _ => 0

def ray_orb0 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 0
  | 3 => 0
  | 4 => 0
  | 5 => 0
  | 6 => 0
  | 7 => 1
  | 8 => 1
  | 9 => 1
  | 10 => 1
  | 11 => 1
  | 12 => 1
  | 13 => 1
  | 14 => 1
  | 15 => 0
  | 16 => 0
  | 17 => 0
  | 18 => 0
  | 19 => 0
  | 20 => 0
  | 21 => 0
  | 22 => 0
  | 23 => 0
  | 24 => 0
  | 25 => 1
  | 26 => 1
  | 27 => 1
  | 28 => 1
  | 29 => 1
  | 30 => 1
  | 31 => 1
  | 32 => 1
  | 33 => 1
  | 34 => 1
  | 35 => 1
  | 36 => 1
  | 37 => 0
  | 38 => 0
  | 39 => 0
  | 40 => 0
  | 41 => 0
  | 42 => 0
  | 43 => 0
  | 44 => 0
  | 45 => 0
  | 46 => 0
  | 47 => 1
  | 48 => 1
  | 49 => 1
  | 50 => 1
  | 51 => 1
  | 52 => 1
  | 53 => 1
  | 54 => 1
  | 55 => 0
  | 56 => 0
  | 57 => 0
  | 58 => 0
  | 59 => 0
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb0 : RealizedHEC6Vector ray_orb0 :=
  baseGraph_certified 0 w_orb0 bestB_orb0 ray_orb0 rfl

/-! ### Base Graph Orbit 1 (K = 8 = 7 + 1 bulk vertices) -/
def w_orb1 (u v : Fin 8) : Nat :=
  match u.val, v.val with
  | 0, 7 => 1
  | 1, 7 => 1
  | 2, 7 => 1
  | 3, 7 => 1
  | 7, 0 => 1
  | 7, 1 => 1
  | 7, 2 => 1
  | 7, 3 => 1
  | _, _ => 0

def bestB_orb1 (s : Fin 63) : Nat :=
  match s.val with
  | 21 => 1
  | 22 => 1
  | 25 => 1
  | 31 => 1
  | 41 => 1
  | 42 => 1
  | 43 => 1
  | 44 => 1
  | 45 => 1
  | 47 => 1
  | 48 => 1
  | 51 => 1
  | 52 => 1
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 1
  | _ => 0

def ray_orb1 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 0
  | 5 => 0
  | 6 => 2
  | 7 => 2
  | 8 => 2
  | 9 => 1
  | 10 => 1
  | 11 => 2
  | 12 => 2
  | 13 => 1
  | 14 => 1
  | 15 => 2
  | 16 => 1
  | 17 => 1
  | 18 => 1
  | 19 => 1
  | 20 => 0
  | 21 => 1
  | 22 => 1
  | 23 => 2
  | 24 => 2
  | 25 => 1
  | 26 => 2
  | 27 => 2
  | 28 => 2
  | 29 => 2
  | 30 => 1
  | 31 => 1
  | 32 => 2
  | 33 => 2
  | 34 => 2
  | 35 => 2
  | 36 => 1
  | 37 => 2
  | 38 => 2
  | 39 => 1
  | 40 => 1
  | 41 => 0
  | 42 => 1
  | 43 => 1
  | 44 => 1
  | 45 => 1
  | 46 => 2
  | 47 => 1
  | 48 => 1
  | 49 => 2
  | 50 => 2
  | 51 => 1
  | 52 => 1
  | 53 => 2
  | 54 => 2
  | 55 => 2
  | 56 => 0
  | 57 => 0
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb1 : RealizedHEC6Vector ray_orb1 :=
  baseGraph_certified 1 w_orb1 bestB_orb1 ray_orb1 rfl

/-! ### Base Graph Orbit 2 (K = 8 = 7 + 1 bulk vertices) -/
def w_orb2 (u v : Fin 8) : Nat :=
  match u.val, v.val with
  | 0, 7 => 1
  | 1, 7 => 1
  | 2, 7 => 1
  | 3, 7 => 1
  | 4, 7 => 2
  | 7, 0 => 1
  | 7, 1 => 1
  | 7, 2 => 1
  | 7, 3 => 1
  | 7, 4 => 2
  | _, _ => 0

def bestB_orb2 (s : Fin 63) : Nat :=
  match s.val with
  | 23 => 1
  | 26 => 1
  | 28 => 1
  | 32 => 1
  | 34 => 1
  | 37 => 1
  | 41 => 1
  | 42 => 1
  | 44 => 1
  | 46 => 1
  | 47 => 1
  | 49 => 1
  | 50 => 1
  | 51 => 1
  | 53 => 1
  | 54 => 1
  | 55 => 1
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 1
  | _ => 0

def ray_orb2 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 2
  | 5 => 0
  | 6 => 2
  | 7 => 2
  | 8 => 2
  | 9 => 3
  | 10 => 1
  | 11 => 2
  | 12 => 2
  | 13 => 3
  | 14 => 1
  | 15 => 2
  | 16 => 3
  | 17 => 1
  | 18 => 3
  | 19 => 1
  | 20 => 2
  | 21 => 3
  | 22 => 3
  | 23 => 2
  | 24 => 2
  | 25 => 3
  | 26 => 2
  | 27 => 2
  | 28 => 2
  | 29 => 2
  | 30 => 3
  | 31 => 3
  | 32 => 2
  | 33 => 2
  | 34 => 2
  | 35 => 2
  | 36 => 3
  | 37 => 2
  | 38 => 2
  | 39 => 3
  | 40 => 3
  | 41 => 2
  | 42 => 1
  | 43 => 3
  | 44 => 1
  | 45 => 3
  | 46 => 2
  | 47 => 1
  | 48 => 3
  | 49 => 2
  | 50 => 2
  | 51 => 1
  | 52 => 3
  | 53 => 2
  | 54 => 2
  | 55 => 2
  | 56 => 0
  | 57 => 2
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb2 : RealizedHEC6Vector ray_orb2 :=
  baseGraph_certified 1 w_orb2 bestB_orb2 ray_orb2 rfl

/-! ### Base Graph Orbit 3 (K = 9 = 7 + 2 bulk vertices) -/
def w_orb3 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 7 => 1
  | 1, 7 => 1
  | 2, 7 => 1
  | 3, 8 => 1
  | 4, 8 => 1
  | 5, 8 => 1
  | 7, 0 => 1
  | 7, 1 => 1
  | 7, 2 => 1
  | 7, 8 => 1
  | 8, 3 => 1
  | 8, 4 => 1
  | 8, 5 => 1
  | 8, 7 => 1
  | _, _ => 0

def bestB_orb3 (s : Fin 63) : Nat :=
  match s.val with
  | 21 => 1
  | 40 => 2
  | 41 => 1
  | 42 => 1
  | 43 => 1
  | 44 => 3
  | 45 => 3
  | 46 => 3
  | 47 => 3
  | 48 => 3
  | 49 => 3
  | 50 => 2
  | 51 => 3
  | 52 => 3
  | 53 => 3
  | 54 => 2
  | 55 => 2
  | 56 => 3
  | 57 => 3
  | 58 => 3
  | 59 => 3
  | 60 => 3
  | 61 => 3
  | 62 => 3
  | _ => 0

def ray_orb3 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 1
  | 5 => 1
  | 6 => 2
  | 7 => 2
  | 8 => 2
  | 9 => 2
  | 10 => 2
  | 11 => 2
  | 12 => 2
  | 13 => 2
  | 14 => 2
  | 15 => 2
  | 16 => 2
  | 17 => 2
  | 18 => 2
  | 19 => 2
  | 20 => 2
  | 21 => 1
  | 22 => 3
  | 23 => 3
  | 24 => 3
  | 25 => 3
  | 26 => 3
  | 27 => 3
  | 28 => 3
  | 29 => 3
  | 30 => 3
  | 31 => 3
  | 32 => 3
  | 33 => 3
  | 34 => 3
  | 35 => 3
  | 36 => 3
  | 37 => 3
  | 38 => 3
  | 39 => 3
  | 40 => 1
  | 41 => 2
  | 42 => 2
  | 43 => 2
  | 44 => 2
  | 45 => 2
  | 46 => 2
  | 47 => 2
  | 48 => 2
  | 49 => 2
  | 50 => 2
  | 51 => 2
  | 52 => 2
  | 53 => 2
  | 54 => 2
  | 55 => 2
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb3 : RealizedHEC6Vector ray_orb3 :=
  baseGraph_certified 2 w_orb3 bestB_orb3 ray_orb3 rfl

/-! ### Base Graph Orbit 8 (K = 8 = 7 + 1 bulk vertices) -/
def w_orb8 (u v : Fin 8) : Nat :=
  match u.val, v.val with
  | 0, 7 => 1
  | 1, 7 => 1
  | 2, 7 => 1
  | 3, 7 => 1
  | 4, 7 => 1
  | 5, 7 => 1
  | 7, 0 => 1
  | 7, 1 => 1
  | 7, 2 => 1
  | 7, 3 => 1
  | 7, 4 => 1
  | 7, 5 => 1
  | _, _ => 0

def bestB_orb8 (s : Fin 63) : Nat :=
  match s.val with
  | 41 => 1
  | 42 => 1
  | 43 => 1
  | 44 => 1
  | 45 => 1
  | 46 => 1
  | 47 => 1
  | 48 => 1
  | 49 => 1
  | 50 => 1
  | 51 => 1
  | 52 => 1
  | 53 => 1
  | 54 => 1
  | 55 => 1
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 1
  | _ => 0

def ray_orb8 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 1
  | 5 => 1
  | 6 => 2
  | 7 => 2
  | 8 => 2
  | 9 => 2
  | 10 => 2
  | 11 => 2
  | 12 => 2
  | 13 => 2
  | 14 => 2
  | 15 => 2
  | 16 => 2
  | 17 => 2
  | 18 => 2
  | 19 => 2
  | 20 => 2
  | 21 => 3
  | 22 => 3
  | 23 => 3
  | 24 => 3
  | 25 => 3
  | 26 => 3
  | 27 => 3
  | 28 => 3
  | 29 => 3
  | 30 => 3
  | 31 => 3
  | 32 => 3
  | 33 => 3
  | 34 => 3
  | 35 => 3
  | 36 => 3
  | 37 => 3
  | 38 => 3
  | 39 => 3
  | 40 => 3
  | 41 => 2
  | 42 => 2
  | 43 => 2
  | 44 => 2
  | 45 => 2
  | 46 => 2
  | 47 => 2
  | 48 => 2
  | 49 => 2
  | 50 => 2
  | 51 => 2
  | 52 => 2
  | 53 => 2
  | 54 => 2
  | 55 => 2
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb8 : RealizedHEC6Vector ray_orb8 :=
  baseGraph_certified 1 w_orb8 bestB_orb8 ray_orb8 rfl

/-! ### Base Graph Orbit 9 (K = 8 = 7 + 1 bulk vertices) -/
def w_orb9 (u v : Fin 8) : Nat :=
  match u.val, v.val with
  | 0, 7 => 1
  | 1, 7 => 1
  | 2, 7 => 1
  | 3, 7 => 1
  | 4, 7 => 1
  | 5, 7 => 3
  | 7, 0 => 1
  | 7, 1 => 1
  | 7, 2 => 1
  | 7, 3 => 1
  | 7, 4 => 1
  | 7, 5 => 3
  | _, _ => 0

def bestB_orb9 (s : Fin 63) : Nat :=
  match s.val with
  | 24 => 1
  | 27 => 1
  | 29 => 1
  | 30 => 1
  | 33 => 1
  | 35 => 1
  | 36 => 1
  | 38 => 1
  | 39 => 1
  | 40 => 1
  | 43 => 1
  | 45 => 1
  | 46 => 1
  | 48 => 1
  | 49 => 1
  | 50 => 1
  | 52 => 1
  | 53 => 1
  | 54 => 1
  | 55 => 1
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 1
  | _ => 0

def ray_orb9 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 1
  | 5 => 3
  | 6 => 2
  | 7 => 2
  | 8 => 2
  | 9 => 2
  | 10 => 4
  | 11 => 2
  | 12 => 2
  | 13 => 2
  | 14 => 4
  | 15 => 2
  | 16 => 2
  | 17 => 4
  | 18 => 2
  | 19 => 4
  | 20 => 4
  | 21 => 3
  | 22 => 3
  | 23 => 3
  | 24 => 3
  | 25 => 3
  | 26 => 3
  | 27 => 3
  | 28 => 3
  | 29 => 3
  | 30 => 3
  | 31 => 3
  | 32 => 3
  | 33 => 3
  | 34 => 3
  | 35 => 3
  | 36 => 3
  | 37 => 3
  | 38 => 3
  | 39 => 3
  | 40 => 3
  | 41 => 4
  | 42 => 4
  | 43 => 2
  | 44 => 4
  | 45 => 2
  | 46 => 2
  | 47 => 4
  | 48 => 2
  | 49 => 2
  | 50 => 2
  | 51 => 4
  | 52 => 2
  | 53 => 2
  | 54 => 2
  | 55 => 2
  | 56 => 3
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb9 : RealizedHEC6Vector ray_orb9 :=
  baseGraph_certified 1 w_orb9 bestB_orb9 ray_orb9 rfl

/-! ### Base Graph Orbit 10 (K = 9 = 7 + 2 bulk vertices) -/
def w_orb10 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 8 => 1
  | 1, 8 => 1
  | 2, 7 => 1
  | 3, 7 => 1
  | 4, 8 => 2
  | 5, 7 => 2
  | 7, 2 => 1
  | 7, 3 => 1
  | 7, 5 => 2
  | 7, 8 => 2
  | 8, 0 => 1
  | 8, 1 => 1
  | 8, 4 => 2
  | 8, 7 => 2
  | _, _ => 0

def bestB_orb10 (s : Fin 63) : Nat :=
  match s.val with
  | 23 => 2
  | 30 => 3
  | 36 => 3
  | 38 => 1
  | 39 => 3
  | 40 => 3
  | 42 => 2
  | 43 => 3
  | 44 => 2
  | 45 => 3
  | 46 => 3
  | 47 => 3
  | 48 => 1
  | 49 => 3
  | 50 => 3
  | 51 => 3
  | 52 => 1
  | 53 => 3
  | 54 => 3
  | 55 => 3
  | 56 => 3
  | 57 => 3
  | 58 => 3
  | 59 => 3
  | 60 => 3
  | 61 => 3
  | 62 => 3
  | _ => 0

def ray_orb10 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 2
  | 5 => 2
  | 6 => 2
  | 7 => 2
  | 8 => 2
  | 9 => 3
  | 10 => 3
  | 11 => 2
  | 12 => 2
  | 13 => 3
  | 14 => 3
  | 15 => 2
  | 16 => 3
  | 17 => 3
  | 18 => 3
  | 19 => 3
  | 20 => 4
  | 21 => 3
  | 22 => 3
  | 23 => 2
  | 24 => 4
  | 25 => 3
  | 26 => 4
  | 27 => 4
  | 28 => 4
  | 29 => 4
  | 30 => 3
  | 31 => 3
  | 32 => 4
  | 33 => 4
  | 34 => 4
  | 35 => 4
  | 36 => 3
  | 37 => 4
  | 38 => 2
  | 39 => 3
  | 40 => 3
  | 41 => 4
  | 42 => 3
  | 43 => 3
  | 44 => 3
  | 45 => 3
  | 46 => 2
  | 47 => 3
  | 48 => 3
  | 49 => 2
  | 50 => 2
  | 51 => 3
  | 52 => 3
  | 53 => 2
  | 54 => 2
  | 55 => 2
  | 56 => 2
  | 57 => 2
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb10 : RealizedHEC6Vector ray_orb10 :=
  baseGraph_certified 2 w_orb10 bestB_orb10 ray_orb10 rfl

/-! ### Base Graph Orbit 11 (K = 8 = 7 + 1 bulk vertices) -/
def w_orb11 (u v : Fin 8) : Nat :=
  match u.val, v.val with
  | 0, 7 => 1
  | 1, 7 => 1
  | 2, 7 => 1
  | 3, 7 => 1
  | 4, 7 => 2
  | 5, 7 => 2
  | 7, 0 => 1
  | 7, 1 => 1
  | 7, 2 => 1
  | 7, 3 => 1
  | 7, 4 => 2
  | 7, 5 => 2
  | _, _ => 0

def bestB_orb11 (s : Fin 63) : Nat :=
  match s.val with
  | 30 => 1
  | 36 => 1
  | 39 => 1
  | 40 => 1
  | 42 => 1
  | 43 => 1
  | 44 => 1
  | 45 => 1
  | 46 => 1
  | 47 => 1
  | 48 => 1
  | 49 => 1
  | 50 => 1
  | 51 => 1
  | 52 => 1
  | 53 => 1
  | 54 => 1
  | 55 => 1
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 1
  | _ => 0

def ray_orb11 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 2
  | 5 => 2
  | 6 => 2
  | 7 => 2
  | 8 => 2
  | 9 => 3
  | 10 => 3
  | 11 => 2
  | 12 => 2
  | 13 => 3
  | 14 => 3
  | 15 => 2
  | 16 => 3
  | 17 => 3
  | 18 => 3
  | 19 => 3
  | 20 => 4
  | 21 => 3
  | 22 => 3
  | 23 => 4
  | 24 => 4
  | 25 => 3
  | 26 => 4
  | 27 => 4
  | 28 => 4
  | 29 => 4
  | 30 => 3
  | 31 => 3
  | 32 => 4
  | 33 => 4
  | 34 => 4
  | 35 => 4
  | 36 => 3
  | 37 => 4
  | 38 => 4
  | 39 => 3
  | 40 => 3
  | 41 => 4
  | 42 => 3
  | 43 => 3
  | 44 => 3
  | 45 => 3
  | 46 => 2
  | 47 => 3
  | 48 => 3
  | 49 => 2
  | 50 => 2
  | 51 => 3
  | 52 => 3
  | 53 => 2
  | 54 => 2
  | 55 => 2
  | 56 => 2
  | 57 => 2
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb11 : RealizedHEC6Vector ray_orb11 :=
  baseGraph_certified 1 w_orb11 bestB_orb11 ray_orb11 rfl

/-! ### Base Graph Orbit 12 (K = 8 = 7 + 1 bulk vertices) -/
def w_orb12 (u v : Fin 8) : Nat :=
  match u.val, v.val with
  | 0, 7 => 1
  | 1, 7 => 1
  | 2, 7 => 1
  | 3, 7 => 2
  | 4, 7 => 2
  | 5, 7 => 3
  | 7, 0 => 1
  | 7, 1 => 1
  | 7, 2 => 1
  | 7, 3 => 2
  | 7, 4 => 2
  | 7, 5 => 3
  | _, _ => 0

def bestB_orb12 (s : Fin 63) : Nat :=
  match s.val with
  | 29 => 1
  | 30 => 1
  | 35 => 1
  | 36 => 1
  | 38 => 1
  | 39 => 1
  | 40 => 1
  | 43 => 1
  | 44 => 1
  | 45 => 1
  | 46 => 1
  | 47 => 1
  | 48 => 1
  | 49 => 1
  | 50 => 1
  | 51 => 1
  | 52 => 1
  | 53 => 1
  | 54 => 1
  | 55 => 1
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 1
  | _ => 0

def ray_orb12 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 2
  | 4 => 2
  | 5 => 3
  | 6 => 2
  | 7 => 2
  | 8 => 3
  | 9 => 3
  | 10 => 4
  | 11 => 2
  | 12 => 3
  | 13 => 3
  | 14 => 4
  | 15 => 3
  | 16 => 3
  | 17 => 4
  | 18 => 4
  | 19 => 5
  | 20 => 5
  | 21 => 3
  | 22 => 4
  | 23 => 4
  | 24 => 5
  | 25 => 4
  | 26 => 4
  | 27 => 5
  | 28 => 5
  | 29 => 4
  | 30 => 4
  | 31 => 4
  | 32 => 4
  | 33 => 5
  | 34 => 5
  | 35 => 4
  | 36 => 4
  | 37 => 5
  | 38 => 4
  | 39 => 4
  | 40 => 3
  | 41 => 5
  | 42 => 5
  | 43 => 4
  | 44 => 4
  | 45 => 3
  | 46 => 3
  | 47 => 4
  | 48 => 3
  | 49 => 3
  | 50 => 2
  | 51 => 4
  | 52 => 3
  | 53 => 3
  | 54 => 2
  | 55 => 2
  | 56 => 3
  | 57 => 2
  | 58 => 2
  | 59 => 1
  | 60 => 1
  | 61 => 1
  | 62 => 0
  | _ => 0

theorem realized_orb12 : RealizedHEC6Vector ray_orb12 :=
  baseGraph_certified 1 w_orb12 bestB_orb12 ray_orb12 rfl

/-! ### Base Graph Orbit 19 (K = 9 = 7 + 2 bulk vertices) -/
def w_orb19 (u v : Fin 9) : Nat :=
  match u.val, v.val with
  | 0, 7 => 1
  | 1, 7 => 1
  | 2, 7 => 1
  | 3, 8 => 1
  | 4, 8 => 1
  | 5, 8 => 1
  | 6, 8 => 2
  | 7, 0 => 1
  | 7, 1 => 1
  | 7, 2 => 1
  | 7, 8 => 1
  | 8, 3 => 1
  | 8, 4 => 1
  | 8, 5 => 1
  | 8, 6 => 2
  | 8, 7 => 1
  | _, _ => 0

def bestB_orb19 (s : Fin 63) : Nat :=
  match s.val with
  | 21 => 1
  | 41 => 1
  | 42 => 1
  | 43 => 1
  | 56 => 1
  | 57 => 1
  | 58 => 1
  | 59 => 3
  | 60 => 3
  | 61 => 3
  | 62 => 3
  | _ => 0

def ray_orb19 (s : Fin 63) : Nat :=
  match s.val with
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 1
  | 4 => 1
  | 5 => 1
  | 6 => 2
  | 7 => 2
  | 8 => 2
  | 9 => 2
  | 10 => 2
  | 11 => 2
  | 12 => 2
  | 13 => 2
  | 14 => 2
  | 15 => 2
  | 16 => 2
  | 17 => 2
  | 18 => 2
  | 19 => 2
  | 20 => 2
  | 21 => 1
  | 22 => 3
  | 23 => 3
  | 24 => 3
  | 25 => 3
  | 26 => 3
  | 27 => 3
  | 28 => 3
  | 29 => 3
  | 30 => 3
  | 31 => 3
  | 32 => 3
  | 33 => 3
  | 34 => 3
  | 35 => 3
  | 36 => 3
  | 37 => 3
  | 38 => 3
  | 39 => 3
  | 40 => 3
  | 41 => 2
  | 42 => 2
  | 43 => 2
  | 44 => 4
  | 45 => 4
  | 46 => 4
  | 47 => 4
  | 48 => 4
  | 49 => 4
  | 50 => 4
  | 51 => 4
  | 52 => 4
  | 53 => 4
  | 54 => 4
  | 55 => 4
  | 56 => 3
  | 57 => 3
  | 58 => 3
  | 59 => 3
  | 60 => 3
  | 61 => 3
  | 62 => 2
  | _ => 0

theorem realized_orb19 : RealizedHEC6Vector ray_orb19 :=
  baseGraph_certified 2 w_orb19 bestB_orb19 ray_orb19 rfl

def baseRay (g : Fin 10) : Fin 63 → Nat :=
  match g.val with
  | 0 => ray_orb0
  | 1 => ray_orb1
  | 2 => ray_orb2
  | 3 => ray_orb3
  | 4 => ray_orb8
  | 5 => ray_orb9
  | 6 => ray_orb10
  | 7 => ray_orb11
  | 8 => ray_orb12
  | 9 => ray_orb19
  | _ => ray_orb0

theorem baseRay_realized (g : Fin 10) : RealizedHEC6Vector (baseRay g) := by
  rcases g with ⟨gv, hlt⟩
  match gv with
  | 0 => exact realized_orb0
  | 1 => exact realized_orb1
  | 2 => exact realized_orb2
  | 3 => exact realized_orb3
  | 4 => exact realized_orb8
  | 5 => exact realized_orb9
  | 6 => exact realized_orb10
  | 7 => exact realized_orb11
  | 8 => exact realized_orb12
  | 9 => exact realized_orb19
  | _ + 10 => omega

/-! ### Exact Bridge Between 63-Vector `facetVec` and Split Contraction Form `(I_idx, α, J_idx)` -/

def checkFacetSplit {m n : Nat}
    (facetVec : Fin 63 → Int) (I_idx : Fin m → Fin 63) (α : Fin m → Nat) (J_idx : Fin n → Fin 63) : Bool :=
  allFinAux 63 (fun s =>
    decide (facetVec s =
      (natSumFin (fun i : Fin m => if I_idx i = s then α i else 0) : Int) -
      (natSumFin (fun j : Fin n => if J_idx j = s then 1 else 0) : Int))) 63 (Nat.le_refl 63)

theorem intListSum_sub {α : Type v} (f g : α → Int) :
    ∀ (l : List α), intListSum (fun x => f x - g x) l = intListSum f l - intListSum g l
  | [] => rfl
  | a :: l => by
    simp only [intListSum, intListSum_sub f g l]
    omega

theorem facetVec_split_eq {m n : Nat}
    (facetVec : Fin 63 → Int) (I_idx : Fin m → Fin 63) (α : Fin m → Nat) (J_idx : Fin n → Fin 63)
    (h_eq : checkFacetSplit facetVec I_idx α J_idx = true)
    (S : Fin 63 → Int) :
    intListSum (fun s : Fin 63 => facetVec s * S s) (List.finRange 63) =
    intListSum (fun i : Fin m => (α i : Int) * S (I_idx i)) (List.finRange m) -
    intListSum (fun j : Fin n => S (J_idx j)) (List.finRange n) := by
  have hcoord : ∀ s : Fin 63,
      facetVec s =
      intListSum (fun i : Fin m => if I_idx i = s then (α i : Int) else 0) (List.finRange m) -
      intListSum (fun j : Fin n => if J_idx j = s then (1 : Int) else 0) (List.finRange n) := by
    intro s
    have hs := of_decide_eq_true (allFinAux_sound 63 _ 63 (Nat.le_refl 63) h_eq s s.isLt)
    rw [hs, natSumFin_eq_natListSum, natSumFin_eq_natListSum, ← intListSum_ofNat, ← intListSum_ofNat]
    congr 1
    · apply intListSum_congr; intro i _; by_cases h : I_idx i = s <;> simp [h]
    · apply intListSum_congr; intro j _; by_cases h : J_idx j = s <;> simp [h]
  have h1 :
      intListSum (fun s : Fin 63 => facetVec s * S s) (List.finRange 63) =
      intListSum (fun s : Fin 63 =>
        intListSum (fun i : Fin m => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange m)) (List.finRange 63) -
      intListSum (fun s : Fin 63 =>
        intListSum (fun j : Fin n => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange n)) (List.finRange 63) := by
    rw [← intListSum_sub]
    apply intListSum_congr
    intro s _
    rw [hcoord s, Int.sub_mul, ← intListSum_mul_right, ← intListSum_mul_right]
  rw [h1]
  congr 1
  · rw [intListSum_swap]
    apply intListSum_congr; intro i _
    have hcon :
        intListSum (fun s : Fin 63 => (if I_idx i = s then (α i : Int) else 0) * S s) (List.finRange 63) =
        intListSum (fun s : Fin 63 => if s = I_idx i then (α i : Int) * S (I_idx i) else 0) (List.finRange 63) := by
      apply intListSum_congr; intro s _
      by_cases h : s = I_idx i
      · subst h; simp
      · have h' : I_idx i ≠ s := Ne.symm h
        simp [h, h']
    rw [hcon]
    exact intListSum_single_fin (I_idx i) ((α i : Int) * S (I_idx i))
  · rw [intListSum_swap]
    apply intListSum_congr; intro j _
    have hcon :
        intListSum (fun s : Fin 63 => (if J_idx j = s then (1 : Int) else 0) * S s) (List.finRange 63) =
        intListSum (fun s : Fin 63 => if s = J_idx j then S (J_idx j) else 0) (List.finRange 63) := by
      apply intListSum_congr; intro s _
      by_cases h : s = J_idx j
      · subst h; simp
      · have h' : J_idx j ≠ s := Ne.symm h
        simp [h, h']
    rw [hcon]
    exact intListSum_single_fin (J_idx j) (S (J_idx j))

theorem nsmul_nat_eq (k x : Nat) : nsmul k x = k * x := by
  induction k with
  | zero => simp [nsmul]; rfl
  | succ k ih =>
    simp only [nsmul, ih]
    change x + k * x = (k + 1) * x
    rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]

theorem listSum_nat_eq {α : Type v} (f : α → Nat) :
    ∀ (l : List α), listSum f l = natListSum f l
  | [] => rfl
  | a :: l => by
    simp only [listSum, natListSum, listSum_nat_eq f l]
    rfl

/-- **ZERO-GAP UNIVERSAL GRAPH VALIDITY DIRECTLY ON THE 63-VECTOR `facetVec`:**
    For EVERY finite vertex type `V`, finite vertex list `verts`, nonnegative integer edge weights `w`,
    7-party boundary assignment `bdry`, and global min-cuts `M s` (`s : Fin 63`),
    `0 ≤ ∑_{s < 63} facetVec s * cutWeight(M s)`! -/
theorem facetVec_valid_all_finite_graphs_nat {m n nibs : Nat} (hn : n ≤ 4 * nibs)
    (facetVec : Fin 63 → Int) (I_idx : Fin m → Fin 63) (α : Fin m → Nat) (J_idx : Fin n → Fin 63)
    (h_split : checkFacetSplit facetVec I_idx α J_idx = true)
    (t : BTree m)
    (h_bnd : t.checkBound (2 ^ n) = true)
    (h_edges : t.checkAllEdges nibs (fun i => if hi : i < m then α ⟨i, hi⟩ else 0) = true)
    (h_zero : t.get 0 = 0)
    (h_bdry : allFinAux 6 (fun p =>
      decide (t.get (occBitVec (fun i => subset6 (I_idx i)) p) =
              (occBitVec (fun j => subset6 (J_idx j)) p).toNat)) 6 (Nat.le_refl 6) = true) :
    ∀ {V : Type u} (verts : List V) (w : V → V → Nat) (bdry : Fin 7 → V)
      (M : Fin 63 → (V → Bool)),
      (∀ s : Fin 63, IsMinCut verts w bdry (subset6 s) (M s)) →
      0 ≤ intListSum (fun s : Fin 63 => facetVec s * Int.ofNat (cutWeight verts w (M s))) (List.finRange 63) := by
  intro V verts w bdry M hM
  have hb : ∀ p : Fin 6,
      t.get (occBitVec (fun i => subset6 (I_idx i)) p) =
      (occBitVec (fun j => subset6 (J_idx j)) p).toNat := fun p =>
    of_decide_eq_true (allFinAux_sound 6 _ 6 (Nat.le_refl 6) h_bdry p p.isLt)
  have hcontr := btree_contraction_soundness hn verts w (fun _ _ => Nat.zero_le _) bdry
    (fun i => subset6 (I_idx i)) α (fun j => subset6 (J_idx j)) t h_bnd h_edges h_zero hb
    (fun i => M (I_idx i)) (fun i => (hM (I_idx i)).1)
    (fun j => M (J_idx j)) (fun j => hM (J_idx j))
  have hle : natListSum (fun j : Fin n => cutWeight verts w (M (J_idx j))) (List.finRange n) ≤
             natListSum (fun i : Fin m => α i * cutWeight verts w (M (I_idx i))) (List.finRange m) := by
    change listSum (fun j : Fin n => nsmul 1 (cutWeight verts w (M (J_idx j)))) (List.finRange n) ≤
           listSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (M (I_idx i)))) (List.finRange m) at hcontr
    rw [listSum_nat_eq, listSum_nat_eq] at hcontr
    have hl : natListSum (fun j : Fin n => nsmul 1 (cutWeight verts w (M (J_idx j)))) (List.finRange n) =
              natListSum (fun j : Fin n => cutWeight verts w (M (J_idx j))) (List.finRange n) := by
      apply congrArg (fun fn => natListSum fn (List.finRange n))
      funext j; rw [nsmul_nat_eq, Nat.one_mul]
    have hr : natListSum (fun i : Fin m => nsmul (α i) (cutWeight verts w (M (I_idx i)))) (List.finRange m) =
              natListSum (fun i : Fin m => α i * cutWeight verts w (M (I_idx i))) (List.finRange m) := by
      apply congrArg (fun fn => natListSum fn (List.finRange m))
      funext i; rw [nsmul_nat_eq]
    rw [hl, hr] at hcontr
    exact hcontr
  rw [facetVec_split_eq facetVec I_idx α J_idx h_split (fun s => Int.ofNat (cutWeight verts w (M s)))]
  have hiL : intListSum (fun i : Fin m => (α i : Int) * Int.ofNat (cutWeight verts w (M (I_idx i)))) (List.finRange m) =
             Int.ofNat (natListSum (fun i : Fin m => α i * cutWeight verts w (M (I_idx i))) (List.finRange m)) := by
    change intListSum (fun i : Fin m => (α i : Int) * ((cutWeight verts w (M (I_idx i)) : Nat) : Int)) (List.finRange m) =
           ((natListSum (fun i : Fin m => α i * cutWeight verts w (M (I_idx i))) (List.finRange m) : Nat) : Int)
    rw [← intListSum_ofNat]
    apply intListSum_congr; intro i _; exact (Int.natCast_mul _ _).symm
  have hiR : intListSum (fun j : Fin n => Int.ofNat (cutWeight verts w (M (J_idx j)))) (List.finRange n) =
             Int.ofNat (natListSum (fun j : Fin n => cutWeight verts w (M (J_idx j))) (List.finRange n)) :=
    intListSum_ofNat _ _
  rw [hiL, hiR]
  exact Int.sub_nonneg_of_le (Int.ofNat_le.mpr hle)

end HEC6WitnessGraphs

#print axioms HEC6WitnessGraphs.baseRay_realized
#print axioms HEC6WitnessGraphs.realized_permute
#print axioms HEC6WitnessGraphs.facetVec_valid_all_finite_graphs_nat
