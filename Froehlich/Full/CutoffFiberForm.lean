module

public import Froehlich.Full.FiberForm
public import Froehlich.Full.FiberedCutoff

/-!
# Integrated ultraviolet cutoff forms

Integrating the ordinary cutoff fiber forms gives a genuine global form
on the same energy coordinates as the singular interaction. The pairing
is the integral of free energy plus the literal creation-and-annihilation
field. Its associated operator equals the existing full cutoff direct
integral, proved by equality of the constructed resolvents.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Full

/-- The uniformly coercive family of the ordinary cutoff fiber forms. -/
def cutoffFiberFormField (α : ℝ≥0) (Λ : ℝ) :
    MathPhys.FormField (volume : Measure Momentum) Fock.Space Fock.Space where
  fiber := Fiber.cutoffCoordinateForm α Λ
  embedding_measurable := by
    simpa only [Fiber.cutoffCoordinateForm_embedding] using
      Fiber.embeddingMap_continuous.stronglyMeasurable.aestronglyMeasurable
  riesz_measurable := MathPhys.CoerciveForm.aestronglyMeasurable_riesz_of_operator
    (Fiber.cutoffCoordinateForm α Λ) (Fiber.cutoffShiftedOperator α Λ)
    (Fiber.cutoffShiftedOperator_continuous α Λ).stronglyMeasurable.aestronglyMeasurable
    (Fiber.cutoffShiftedOperator_pairing α Λ)
  embeddingBound := 1
  embeddingBound_nonneg := zero_le_one
  embedding_norm_le P := by
    rw [Fiber.cutoffCoordinateForm_embedding]
    exact (fiberFormField α).embedding_norm_le P
  shift := Interaction.remainder α + 1
  shift_eq _ := rfl
  lower := 1 / 2
  upper := 2 + 1 / 2 + 2 * Interaction.remainder α
  lower_pos := by norm_num
  lower_le_upper := by linarith [Interaction.remainder_nonneg α]
  lower_le P := by
    change (1 / 2 : ℝ) ≤ 1 - 1 / 2
    norm_num
  upper_le _ := le_rfl

/-- The global cutoff form obtained by integration on the fixed energy carrier. -/
def cutoffFiberForm (α : ℝ≥0) (Λ : ℝ) : MathPhys.CoerciveForm HilbertSpace HilbertSpace :=
  (cutoffFiberFormField α Λ).integrated

@[simp] theorem cutoffFiberForm_embedding (α : ℝ≥0) (Λ : ℝ) :
    (cutoffFiberForm α Λ).embedding = fiberEmbedding := by
  apply (cutoffFiberFormField α Λ).embeddingField.toL2_congr fiberEmbeddingField
  exact Filter.Eventually.of_forall (fun _ => rfl)

@[simp] theorem cutoffFiberForm_shift (α : ℝ≥0) (Λ : ℝ) :
    (cutoffFiberForm α Λ).shift = Interaction.remainder α + 1 := rfl

theorem cutoffFiberForm_apply (α : ℝ≥0) (Λ : ℝ) (u v : HilbertSpace) :
    (cutoffFiberForm α Λ).form u v =
      ∫ P, (Fiber.cutoffCoordinateForm α Λ P).form (u P) (v P) :=
  (cutoffFiberFormField α Λ).integrated_apply u v

theorem cutoffFiberForm_integrable (α : ℝ≥0) (Λ : ℝ) (u v : HilbertSpace) :
    Integrable (fun P => (Fiber.cutoffCoordinateForm α Λ P).form (u P) (v P)) :=
  (cutoffFiberFormField α Λ).form_integrable u v

/-- The integrated cutoff pairing contains the actual ordinary Fock field. -/
theorem cutoffFiberForm_field_pairing (α : ℝ≥0) (Λ : ℝ) (u v : HilbertSpace) :
    (cutoffFiberForm α Λ).form u v = ∫ P,
      (⟪u P, v P⟫_ℂ - ⟪Fiber.embeddingMap P (u P), Fiber.embeddingMap P (v P)⟫_ℂ) +
        ⟪Fiber.embeddingMap P (u P),
          Fock.field (cutoffL2 α Λ) ((Fiber.coordinateEnergy P).numberInput (v P))⟫_ℂ := by
  rw [cutoffFiberForm_apply]
  apply integral_congr_ae
  apply Filter.Eventually.of_forall
  intro P
  change (Fiber.cutoffForm α Λ P).form ((Fiber.energyCoordinates P).symm (u P))
    ((Fiber.energyCoordinates P).symm (v P)) = _
  rw [Fiber.cutoffForm_apply, Fiber.freeForm_apply, Fiber.cutoffInteraction_apply]
  rfl

theorem cutoffFiberForm_resolvent (α : ℝ≥0) (Λ : ℝ) :
    (cutoffFiberForm α Λ).resolvent = fiberedCutoffResolvent α Λ := by
  rw [cutoffFiberForm, (cutoffFiberFormField α Λ).integrated_resolvent]
  apply (cutoffFiberFormField α Λ).resolventField.toL2_congr (Fiber.cutoffResolventField α Λ)
  exact Filter.Eventually.of_forall (fun _ => rfl)

/-- The global cutoff form represents exactly the full cutoff direct-integral operator. -/
theorem cutoffFiberForm_associatedOperator (α : ℝ≥0) (Λ : ℝ) :
    (cutoffFiberForm α Λ).associatedOperator = fiberedCutoffHamiltonian α Λ := by
  unfold MathPhys.CoerciveForm.associatedOperator fiberedCutoffHamiltonian
    MathPhys.OperatorField.directIntegral
  simp only [cutoffFiberForm_resolvent, cutoffFiberForm_shift, fiberedCutoffResolvent]

end Froehlich.Full
