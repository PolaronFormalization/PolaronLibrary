module

public import Froehlich.Fiber.Gross.FormContinuity
public import Froehlich.Full.FiberEnergyForm

/-!
# Integrating the canonical Gross forms

The explicit dressed forms have continuous Riesz representatives and
common coercivity constants. They therefore define a closed global form
on `L²(P; Fock)` with the same physical free-energy embedding. Its exact
graph is the almost-everywhere graph of the genuine dressed fiber
operators, including square-integrability of their action.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped NNReal InnerProductSpace

namespace Froehlich.Full.Gross

/-- The uniformly coercive family of independently explicit dressed forms. -/
def formField (α : ℝ≥0) : MathPhys.FormField (volume : Measure Momentum) Fock.Space Fock.Space where
  fiber := Fiber.Gross.coordinateForm α
  embedding_measurable := by
    simpa only [Fiber.Gross.coordinateForm_embedding] using
      Fiber.embeddingMap_continuous.aestronglyMeasurable
  riesz_measurable := MathPhys.CoerciveForm.aestronglyMeasurable_riesz_of_operator
    (Fiber.Gross.coordinateForm α) (Fiber.Gross.formOperator α)
    (Fiber.Gross.formOperator_continuous α).aestronglyMeasurable (Fiber.Gross.formOperator_pairing α)
  embeddingBound := 1
  embeddingBound_nonneg := zero_le_one
  embedding_norm_le P := by
    rw [Fiber.Gross.coordinateForm_embedding]
    apply (Fiber.embeddingMap P).opNorm_le_bound zero_le_one
    intro u
    change ‖Fiber.energyEmbedding P ((Fiber.energyCoordinates P).symm u)‖ ≤ 1 * ‖u‖
    simpa only [one_mul, LinearIsometryEquiv.norm_map] using
      Fiber.energyEmbedding_norm_le P ((Fiber.energyCoordinates P).symm u)
  shift := Fiber.Gross.formRemainder α + 1
  shift_eq := Fiber.Gross.coordinateForm_shift α
  lower := 1 / 2
  upper := 2 + 1 / 2 + 2 * Fiber.Gross.formRemainder α
  lower_pos := by norm_num
  lower_le_upper := by linarith [Fiber.Gross.formRemainder_nonneg α]
  lower_le _ := by change (1 / 2 : ℝ) ≤ 1 - 1 / 2; norm_num
  upper_le _ := le_rfl

/-- The integrated explicit Gross form in total momentum coordinates. -/
def fiberForm (α : ℝ≥0) : MathPhys.CoerciveForm HilbertSpace HilbertSpace :=
  (formField α).integrated

@[simp] theorem fiberForm_embedding (α : ℝ≥0) : (fiberForm α).embedding = fiberEmbedding := by
  apply (formField α).embeddingField.toL2_congr fiberEmbeddingField
  exact Filter.Eventually.of_forall (fun _ => rfl)

theorem fiberForm_integral (α : ℝ≥0) (u v : HilbertSpace) :
    (fiberForm α).form u v =
      ∫ P, (Fiber.Gross.coordinateForm α P).form (u P) (v P) :=
  (formField α).integrated_apply u v

theorem fiberForm_integrable (α : ℝ≥0) (u v : HilbertSpace) :
    Integrable (fun P => (Fiber.Gross.coordinateForm α P).form (u P) (v P)) :=
  (formField α).form_integrable u v

/-- The global graph is exactly the square-integrable family of actual dressed fiber graphs. -/
theorem fiberForm_graph_iff (α : ℝ≥0) (u v : HilbertSpace) :
    (u, v) ∈ (fiberForm α).associatedOperator.graph ↔
      ∀ᵐ P ∂volume, (u P, v P) ∈ (Fiber.Gross.hamiltonian α P).graph :=
  (formField α).integrated_graph_iff u v

end Froehlich.Full.Gross
