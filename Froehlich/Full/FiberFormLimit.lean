module

public import Froehlich.Full.FiberFormBounds
public import Froehlich.Fiber.CutoffLimit
public import MathPhys.Analysis.Forms.Comparison
public import MathPhys.Analysis.Measure.OperatorFieldBounds

/-!
# Uniform ultraviolet removal for the integrated forms

The fiber error controls the difference of the bounded Riesz fields.
Multiplication on L² preserves this uniform operator-norm bound, giving
the same mixed form error on the complete global energy space. Thus both
the total cutoff forms and their interaction parts converge to the
singular integrated forms for every pair of energy vectors.
-/

@[expose] public section

noncomputable section

open Filter MeasureTheory
open scoped InnerProductSpace Topology NNReal

namespace Froehlich.Full

/-- The ultraviolet error is unchanged when the energy forms are integrated. -/
theorem fiberForm_sub_cutoff_bound (α : ℝ≥0) (Λ : ℝ)
    (hΛ : Interaction.splitRadius α ≤ Λ) (u v : HilbertSpace) :
    ‖(fiberForm α).form u v - (cutoffFiberForm α Λ).form u v‖ ≤
      Interaction.tailError α Λ * ‖u‖ * ‖v‖ := by
  have hP (P : Momentum) :
      ‖(Fiber.coordinateForm α P).riesz - (Fiber.cutoffCoordinateForm α Λ P).riesz‖ ≤
        Interaction.tailError α Λ := by
    apply (Fiber.coordinateForm α P).riesz_sub_norm_le
      (Fiber.cutoffCoordinateForm α Λ P) rfl rfl (Interaction.tailError_nonneg α Λ)
    intro a b
    change ‖(Fiber.form α P).form ((Fiber.energyCoordinates P).symm a)
        ((Fiber.energyCoordinates P).symm b) -
      (Fiber.cutoffForm α Λ P).form ((Fiber.energyCoordinates P).symm a)
        ((Fiber.energyCoordinates P).symm b)‖ ≤ _
    rw [Fiber.form_apply, Fiber.cutoffForm_apply, add_sub_add_left_eq_sub]
    simpa only [LinearIsometryEquiv.norm_map] using
      Fiber.interaction_sub_cutoff_bound α Λ hΛ P
        ((Fiber.energyCoordinates P).symm a) ((Fiber.energyCoordinates P).symm b)
  have hB := (fiberFormField α).rieszField.toL2_sub_norm_le
    (cutoffFiberFormField α Λ).rieszField (Interaction.tailError_nonneg α Λ)
    (Eventually.of_forall hP)
  have hR : ‖(fiberForm α).riesz - (cutoffFiberForm α Λ).riesz‖ ≤
      Interaction.tailError α Λ := by
    change ‖(fiberFormField α).integrated.riesz - (cutoffFiberFormField α Λ).integrated.riesz‖ ≤ _
    rw [(fiberFormField α).integrated_riesz, (cutoffFiberFormField α Λ).integrated_riesz]
    exact hB
  have he : (fiberForm α).form u v - (cutoffFiberForm α Λ).form u v =
      ⟪u, ((fiberForm α).riesz - (cutoffFiberForm α Λ).riesz) v⟫_ℂ := by
    rw [sub_apply, inner_sub_right, ← (fiberForm α).riesz_spec.1,
      ← (cutoffFiberForm α Λ).riesz_spec.1, MathPhys.CoerciveForm.shifted_apply,
      MathPhys.CoerciveForm.shifted_apply, fiberForm_embedding, cutoffFiberForm_embedding,
      fiberForm_shift, cutoffFiberForm_shift]
    ring
  rw [he]
  calc
    _ ≤ ‖u‖ * ‖((fiberForm α).riesz - (cutoffFiberForm α Λ).riesz) v‖ :=
      norm_inner_le_norm _ _
    _ ≤ ‖u‖ * (Interaction.tailError α Λ * ‖v‖) := mul_le_mul_of_nonneg_left
      (((fiberForm α).riesz - (cutoffFiberForm α Λ).riesz).le_of_opNorm_le hR v) (norm_nonneg _)
    _ = _ := by ring

theorem fiberInteraction_sub_cutoff_bound (α : ℝ≥0) (Λ : ℝ)
    (hΛ : Interaction.splitRadius α ≤ Λ) (u v : HilbertSpace) :
    ‖fiberInteraction α u v - cutoffFiberInteraction α Λ u v‖ ≤
      Interaction.tailError α Λ * ‖u‖ * ‖v‖ := by
  change ‖((fiberForm α).form u v - fiberFreeForm u v) -
    ((cutoffFiberForm α Λ).form u v - fiberFreeForm u v)‖ ≤ _
  rw [sub_sub_sub_cancel_right]
  exact fiberForm_sub_cutoff_bound α Λ hΛ u v

/-- Convergence of the actual total forms on every pair of global energy vectors. -/
theorem cutoffFiberForm_tendsto (α : ℝ≥0) (u v : HilbertSpace) :
    Tendsto (fun Λ : ℝ => (cutoffFiberForm α Λ).form u v) atTop
      (𝓝 ((fiberForm α).form u v)) := by
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  have hb : ∀ᶠ Λ : ℝ in atTop,
      ‖(cutoffFiberForm α Λ).form u v - (fiberForm α).form u v‖ ≤
        Interaction.tailError α Λ * ‖u‖ * ‖v‖ := by
    filter_upwards [eventually_ge_atTop (Interaction.splitRadius α)] with Λ hΛ
    rw [norm_sub_rev]
    exact fiberForm_sub_cutoff_bound α Λ hΛ u v
  have he := ((Interaction.tailError_tendsto α).mul_const ‖u‖).mul_const ‖v‖
  simp only [zero_mul] at he
  exact squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) hb he

theorem cutoffFiberInteraction_tendsto (α : ℝ≥0) (u v : HilbertSpace) :
    Tendsto (fun Λ : ℝ => cutoffFiberInteraction α Λ u v) atTop
      (𝓝 (fiberInteraction α u v)) :=
  (cutoffFiberForm_tendsto α u v).sub_const (fiberFreeForm u v)

end Froehlich.Full
