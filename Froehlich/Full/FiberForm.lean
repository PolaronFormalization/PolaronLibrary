module

public import Froehlich.Full.Fibered
public import MathPhys.Analysis.Forms.DirectIntegralOperator

/-!
# The integrated fiber energy form

The global energy coordinates are `L²(ℝ³; Fock)`. Their physical embedding
multiplies each total-momentum fiber by the reciprocal free energy weight.
Integrating the concrete singular fiber forms gives a genuine coercive
form on these coordinates. Its associated operator is proved to equal
the previously constructed full direct integral.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Full

/-- Reciprocal free-energy weights as a field of physical embeddings. -/
def fiberEmbeddingField : MathPhys.OperatorField (volume : Measure Momentum)
    Fock.Space Fock.Space where
  operator := Fiber.embeddingMap
  measurable := Fiber.embeddingMap_continuous.stronglyMeasurable.aestronglyMeasurable
  bound := 1
  bound_nonneg := zero_le_one
  norm_le := Filter.Eventually.of_forall (fun P => by
    apply (Fiber.embeddingMap P).opNorm_le_bound zero_le_one
    intro u
    change ‖Fiber.energyEmbedding P ((Fiber.energyCoordinates P).symm u)‖ ≤ 1 * ‖u‖
    simpa only [one_mul, LinearIsometryEquiv.norm_map] using
      Fiber.energyEmbedding_norm_le P ((Fiber.energyCoordinates P).symm u))

/-- The physical embedding of the global fiber energy coordinates. -/
def fiberEmbedding : HilbertSpace →L[ℂ] HilbertSpace := fiberEmbeddingField.toL2

theorem fiberEmbedding_ae (u : HilbertSpace) :
    fiberEmbedding u =ᵐ[volume] fun P => Fiber.embeddingMap P (u P) :=
  fiberEmbeddingField.toL2_apply u

theorem fiberEmbedding_norm_le : ‖fiberEmbedding‖ ≤ 1 := fiberEmbeddingField.toL2_norm_le

/-- The concrete singular fiber forms with their proved uniform data. -/
def fiberFormField (α : ℝ≥0) :
    MathPhys.FormField (volume : Measure Momentum) Fock.Space Fock.Space where
  fiber := Fiber.coordinateForm α
  embedding_measurable := by
    simpa only [Fiber.coordinateForm_embedding] using
      Fiber.embeddingMap_continuous.stronglyMeasurable.aestronglyMeasurable
  riesz_measurable := MathPhys.CoerciveForm.aestronglyMeasurable_riesz_of_operator
    (Fiber.coordinateForm α) (Fiber.shiftedOperator α)
    (Fiber.shiftedOperator_continuous α).stronglyMeasurable.aestronglyMeasurable
    (Fiber.shiftedOperator_pairing α)
  embeddingBound := 1
  embeddingBound_nonneg := zero_le_one
  embedding_norm_le P := by
    rw [Fiber.coordinateForm_embedding]
    apply (Fiber.embeddingMap P).opNorm_le_bound zero_le_one
    intro u
    change ‖Fiber.energyEmbedding P ((Fiber.energyCoordinates P).symm u)‖ ≤ 1 * ‖u‖
    simpa only [one_mul, LinearIsometryEquiv.norm_map] using
      Fiber.energyEmbedding_norm_le P ((Fiber.energyCoordinates P).symm u)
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

/-- The total-momentum energy form obtained by integrating the actual singular fibers. -/
def fiberForm (α : ℝ≥0) : MathPhys.CoerciveForm HilbertSpace HilbertSpace :=
  (fiberFormField α).integrated

@[simp] theorem fiberForm_embedding (α : ℝ≥0) :
    (fiberForm α).embedding = fiberEmbedding := by
  apply (fiberFormField α).embeddingField.toL2_congr fiberEmbeddingField
  exact Filter.Eventually.of_forall (fun _ => rfl)

@[simp] theorem fiberForm_shift (α : ℝ≥0) :
    (fiberForm α).shift = Interaction.remainder α + 1 := rfl

theorem fiberEmbedding_injective : Function.Injective fiberEmbedding := by
  rw [← fiberForm_embedding 0]
  exact (fiberForm 0).embedding_injective

theorem fiberEmbedding_dense : DenseRange fiberEmbedding := by
  rw [← fiberForm_embedding 0]
  exact (fiberForm 0).embedding_dense

/-- Exact integral pairing on the entire global energy space. -/
theorem fiberForm_apply (α : ℝ≥0) (u v : HilbertSpace) :
    (fiberForm α).form u v =
      ∫ P, (Fiber.coordinateForm α P).form (u P) (v P) :=
  (fiberFormField α).integrated_apply u v

theorem fiberForm_integrable (α : ℝ≥0) (u v : HilbertSpace) :
    Integrable (fun P => (Fiber.coordinateForm α P).form (u P) (v P)) :=
  (fiberFormField α).form_integrable u v

/-- The integrated form resolvent is the actual full fibered resolvent. -/
theorem fiberForm_resolvent (α : ℝ≥0) : (fiberForm α).resolvent = fiberedResolvent α := by
  rw [fiberForm, (fiberFormField α).integrated_resolvent]
  apply (fiberFormField α).resolventField.toL2_congr (Fiber.resolventField α)
  exact Filter.Eventually.of_forall (fun _ => rfl)

/-- The form construction and the direct-integral operator construction agree. -/
theorem fiberForm_associatedOperator (α : ℝ≥0) :
    (fiberForm α).associatedOperator = fiberedHamiltonian α := by
  unfold MathPhys.CoerciveForm.associatedOperator fiberedHamiltonian
    MathPhys.OperatorField.directIntegral
  simp only [fiberForm_resolvent, fiberForm_shift, fiberedResolvent]

end Froehlich.Full
