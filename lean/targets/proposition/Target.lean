import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.Matrix.ColumnRowPartitioned

universe u

/-- The vertices in Definition 4.1 are the nonzero zero divisors. -/
def mekeraRankVertex {R : Type u} [Mul R] [Zero R] (x : R) : Prop :=
  x ≠ 0 ∧ ∃ t : R, t ≠ 0 ∧ (x * t = 0 ∨ t * x = 0)

/-- An ordered arc uses a witness on at least one side of the product. -/
def mekeraRankArc {R : Type u} [Mul R] [Zero R] (x y : R) : Prop :=
  mekeraRankVertex x ∧ mekeraRankVertex y ∧ x ≠ y ∧
    ((∃ t : R, t * (x * y) = 0 ∧ t * x ≠ 0 ∧ t * y ≠ 0) ∨
      (∃ t : R, (x * y) * t = 0 ∧ x * t ≠ 0 ∧ y * t ≠ 0))

/-- The block-rank criterion for distinct nonzero singular matrices. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type u) [Field F] (n : ℕ), 2 ≤ n →
    ∀ A B : Matrix (Fin n) (Fin n) F,
      A ≠ B → (A ≠ 0 ∧ A.det = 0) → (B ≠ 0 ∧ B.det = 0) →
      (mekeraRankArc A B ↔
        ((A * B).rank < A.rank ∧ (A * B).rank < (Matrix.fromCols (A * B) B).rank) ∨
        ((A * B).rank < B.rank ∧ (A * B).rank < (Matrix.fromRows (A * B) A).rank))
