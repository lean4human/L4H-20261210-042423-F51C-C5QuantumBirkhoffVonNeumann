import Mathlib

open Matrix
open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

def laPianaC5IsQMS {n s : ℕ} (A : Fin n → Fin n → Matrix (Fin s) (Fin s) ℂ) : Prop :=
  (∀ i j, (A i j).PosSemidef) ∧
    (∀ i, ∑ k, A i k = 1) ∧
    (∀ j, ∑ k, A k j = 1)

def laPianaC5IsGraphQMS {n s : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (X : Fin n → Fin n → Matrix (Fin s) (Fin s) ℂ) : Prop :=
  laPianaC5IsQMS X ∧ ∀ i j,
    ∑ k ∈ Finset.univ.filter (G.Adj · j), X i k =
      ∑ k ∈ Finset.univ.filter (G.Adj · i), X k j

def laPianaC5MagicSquares {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (s : ℕ) : Set (Fin n → Fin n → Matrix (Fin s) (Fin s) ℂ) :=
  {X | laPianaC5IsGraphQMS G X}

def laPianaC5PermutationMatrices {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (s : ℕ) : Set (Fin n → Fin n → Matrix (Fin s) (Fin s) ℂ) :=
  {X | laPianaC5IsGraphQMS G X ∧ ∀ i j, X i j * X i j = X i j ∧ (X i j)ᴴ = X i j}

def laPianaC5IsMatrixConvex {n : ℕ}
    (R : (s : ℕ) → Set (Fin n → Fin n → Matrix (Fin s) (Fin s) ℂ)) : Prop :=
  ∀ (k : ℕ) (sz : Fin k → ℕ)
      (A : (l : Fin k) → Fin n → Fin n → Matrix (Fin (sz l)) (Fin (sz l)) ℂ),
    (∀ l, A l ∈ R (sz l)) →
      ∀ (t : ℕ) (V : (l : Fin k) → Matrix (Fin (sz l)) (Fin t) ℂ),
        ∑ l, (V l)ᴴ * V l = 1 →
          (fun i j => ∑ l, (V l)ᴴ * A l i j * V l) ∈ R t

def laPianaC5MatrixConvexHull {n : ℕ}
    (S : (s : ℕ) → Set (Fin n → Fin n → Matrix (Fin s) (Fin s) ℂ))
    (s : ℕ) : Set (Fin n → Fin n → Matrix (Fin s) (Fin s) ℂ) :=
  {X | ∀ R : (t : ℕ) → Set (Fin n → Fin n → Matrix (Fin t) (Fin t) ℂ),
    laPianaC5IsMatrixConvex R → (∀ t, S t ⊆ R t) → X ∈ R s}

def wishpool_target_prop : Prop :=
  (∀ s, laPianaC5MatrixConvexHull (laPianaC5PermutationMatrices (SimpleGraph.cycleGraph 5)) s ⊆
    laPianaC5MagicSquares (SimpleGraph.cycleGraph 5) s) ∧
  ∃ s, ∃ X ∈ laPianaC5MagicSquares (SimpleGraph.cycleGraph 5) s,
    X ∉ laPianaC5MatrixConvexHull (laPianaC5PermutationMatrices (SimpleGraph.cycleGraph 5)) s
