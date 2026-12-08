module

public import Froehlich.FormFactor.Basic
public import MathPhys.QFT.ParticleField.Phase

/-!
# Position-dependent Fröhlich form factor

The full Hamiltonian uses `G_{α,x}(k) = exp(-i k ⋅ x) v_α(k)`.
This defines the unregularized scalar coefficient, not a purported L² vector.
-/

@[expose] public section

noncomputable section

open scoped NNReal

namespace Froehlich.Full

/-- The position-dependent interaction coefficient of the full model. -/
def formFactor (α : ℝ≥0) (x k : Momentum) : ℂ :=
  ParticleField.phase k x * (Froehlich.formFactor α k : ℂ)

@[simp] theorem formFactor_zero (x k : Momentum) : formFactor 0 x k = 0 := by
  simp [formFactor]

@[simp] theorem formFactor_at_zero_position (α : ℝ≥0) (k : Momentum) :
    formFactor α 0 k = (Froehlich.formFactor α k : ℂ) := by simp [formFactor]

end Froehlich.Full
