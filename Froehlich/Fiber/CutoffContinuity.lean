module

public import Froehlich.Fiber.Continuity
public import Froehlich.Fiber.CutoffHamiltonian

/-!
# Measurability of the cutoff resolvents

For every ultraviolet cutoff, the shifted form has a continuous bounded
representative on the common energy coordinates. Its inverse gives norm
continuity of the cutoff resolvent in total momentum. The common coercive
constants bound every cutoff resolvent by two, uniformly in momentum and
cutoff radius. These facts construct the operator field for the full
cutoff Hamiltonian.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Fiber

/-- The cutoff form on the parameter-independent energy coordinate carrier. -/
def cutoffCoordinateForm (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    MathPhys.CoerciveForm Fock.Space Fock.Space := by
  change MathPhys.CoerciveForm (EnergySpace P) Fock.Space
  exact cutoffForm α Λ P

@[simp] theorem cutoffCoordinateForm_embedding (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    (cutoffCoordinateForm α Λ P).embedding = embeddingMap P := rfl

@[simp] theorem cutoffCoordinateForm_resolvent (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    (cutoffCoordinateForm α Λ P).resolvent = cutoffResolvent α Λ P := rfl

/-- The shifted cutoff form represented by bounded maps on energy coordinates. -/
def cutoffShiftedOperator (α : ℝ≥0) (Λ : ℝ) (P : Momentum) : Fock.Space →L[ℂ] Fock.Space :=
  ContinuousLinearMap.id ℂ Fock.Space +
    (Interaction.remainder α : ℂ) • ((embeddingMap P).adjoint.comp (embeddingMap P)) +
    MathPhys.Form.crossOperator (embeddingMap P)
      ((coordinateEnergy P).annihilationMap (cutoffL2 α Λ))

theorem cutoffShiftedOperator_continuous (α : ℝ≥0) (Λ : ℝ) :
    Continuous (cutoffShiftedOperator α Λ) := by
  have hJ := embeddingMap_continuous
  have hJJ := (ContinuousLinearMap.adjoint.continuous.comp hJ).clm_comp hJ
  have hf := MathPhys.Form.continuous_crossOperator hJ
    (annihilationMap_continuous (cutoffL2 α Λ))
  exact (continuous_const.add (hJJ.const_smul (Interaction.remainder α : ℂ))).add hf

theorem cutoffShiftedOperator_pairing (α : ℝ≥0) (Λ : ℝ) (P : Momentum)
    (u v : Fock.Space) :
    (cutoffCoordinateForm α Λ P).shifted u v =
      ⟪u, cutoffShiftedOperator α Λ P v⟫_ℂ := by
  change (cutoffForm α Λ P).shifted ((energyCoordinates P).symm u)
    ((energyCoordinates P).symm v) = _
  rw [MathPhys.CoerciveForm.shifted_apply, cutoffForm_apply, cutoffForm_embedding,
    freeForm_apply, cutoffForm_shift]
  simp only [cutoffShiftedOperator, add_apply, smul_apply,
    ContinuousLinearMap.id_apply, ContinuousLinearMap.comp_apply, inner_add_right,
    inner_smul_right, ContinuousLinearMap.adjoint_inner_right,
    MathPhys.Form.crossOperator_pairing]
  change (⟪u, v⟫_ℂ - ⟪embeddingMap P u, embeddingMap P v⟫_ℂ) +
      MathPhys.Form.cross (embeddingMap P).toLinearMap
        ((coordinateEnergy P).annihilationMap (cutoffL2 α Λ)).toLinearMap u v +
      ((Interaction.remainder α + 1 : ℝ) : ℂ) *
        ⟪embeddingMap P u, embeddingMap P v⟫_ℂ = _
  rw [Complex.ofReal_add, Complex.ofReal_one]
  ring

/-- Cutoff resolvents are norm-continuous in total momentum. -/
theorem cutoffResolvent_continuous (α : ℝ≥0) (Λ : ℝ) :
    Continuous (cutoffResolvent α Λ) := by
  have h := MathPhys.CoerciveForm.continuous_resolvent_of_operator
    (cutoffCoordinateForm α Λ)
    (by simpa only [cutoffCoordinateForm_embedding] using embeddingMap_continuous)
    (cutoffShiftedOperator α Λ) (cutoffShiftedOperator_continuous α Λ)
    (cutoffShiftedOperator_pairing α Λ)
  simpa only [cutoffCoordinateForm_resolvent] using h

/-- The resolvent bound is independent of both cutoff and total momentum. -/
theorem cutoffResolvent_norm_le (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    ‖cutoffResolvent α Λ P‖ ≤ 2 := by
  have hj : ‖(cutoffForm α Λ P).embedding‖ ≤ 1 := by
    rw [cutoffForm_embedding]
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro u
    simpa only [one_mul] using energyEmbedding_norm_le P u
  have hlower : (1 / 2 : ℝ) ≤ (cutoffForm α Λ P).lower := by
    change (1 / 2 : ℝ) ≤ 1 - 1 / 2
    norm_num
  have h := (cutoffForm α Λ P).resolvent_norm_le_inv
    (by norm_num : (0 : ℝ) < 1 / 2) hj hlower
  norm_num only [one_div, inv_inv] at h
  exact h

/-- A bounded measurable field of the actual cutoff resolvents. -/
def cutoffResolventField (α : ℝ≥0) (Λ : ℝ) :
    MathPhys.OperatorField (volume : Measure Momentum) Fock.Space Fock.Space where
  operator := cutoffResolvent α Λ
  measurable := (cutoffResolvent_continuous α Λ).stronglyMeasurable.aestronglyMeasurable
  bound := 2
  bound_nonneg := by norm_num
  norm_le := Filter.Eventually.of_forall (cutoffResolvent_norm_le α Λ)

@[simp] theorem cutoffResolventField_apply (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    cutoffResolventField α Λ P = cutoffResolvent α Λ P := rfl

end Froehlich.Fiber
