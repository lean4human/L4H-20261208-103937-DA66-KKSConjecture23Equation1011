import Mathlib.RingTheory.PowerSeries.Binomial
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- Generalized binomial coefficient with the negative-index convention of (1.2). -/
noncomputable def KKSShiftedDet.binom (x : ℚ) (p : ℤ) : ℚ :=
  if p < 0 then 0 else Ring.choose x p.toNat

/-- The shifted determinant from §10, with zero-based row and column indices. -/
noncomputable def KKSShiftedDet.G (α β γ δ : ℤ) (n : ℕ) : ℚ :=
  (Matrix.of fun i j : Fin n =>
    (2 : ℚ) ^ ((i : ℤ) + β) *
      KKSShiftedDet.binom ((i : ℚ) + 4 * (j : ℚ) + γ) (4 * (j : ℤ) + α)
    + KKSShiftedDet.binom (-(i : ℚ) + 4 * (j : ℚ) + δ) (4 * (j : ℤ) + α)).det

open KKSShiftedDet

/-- Conjecture 23, equation (10.11), in arXiv:2401.08481v1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    G 1 1 0 (-2) n = -(1 / 49) * G 2 3 0 (-6) n ∧
    -(1 / 49) * G 2 3 0 (-6) n = -(2 / 7) * G 6 4 5 (-3) (n - 1) ∧
    -(2 / 7) * G 6 4 5 (-3) (n - 1) = -(4 / 5577) * G 7 6 5 (-7) (n - 1)
