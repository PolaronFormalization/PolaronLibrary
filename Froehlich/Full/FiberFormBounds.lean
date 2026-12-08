module

public import Froehlich.Full.FiberEnergyForm
public import Froehlich.Full.CutoffFiberForm

/-!
# Uniform global interaction bounds

Subtracting the normalized free form defines the singular and cutoff
interactions on the global energy space. Their pairings are integrals of
the corresponding literal fiber interactions. Integrating the relative
fiber bounds proves the same relative bound `1/2` globally, with the
remainder independent of total momentum and ultraviolet cutoff.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Full

/-- The singular interaction on the complete global fiber energy space. -/
def fiberInteraction (α : ℝ≥0) : MathPhys.Form HilbertSpace :=
  (fiberForm α).form - fiberFreeForm

/-- The ordinary cutoff interaction on the same global energy space. -/
def cutoffFiberInteraction (α : ℝ≥0) (Λ : ℝ) : MathPhys.Form HilbertSpace :=
  (cutoffFiberForm α Λ).form - fiberFreeForm

theorem fiberInteraction_hermitian (α : ℝ≥0) : (fiberInteraction α).IsHermitian :=
  (fiberForm α).hermitian.sub fiberEnergyForm.hermitian

theorem cutoffFiberInteraction_hermitian (α : ℝ≥0) (Λ : ℝ) :
    (cutoffFiberInteraction α Λ).IsHermitian :=
  (cutoffFiberForm α Λ).hermitian.sub fiberEnergyForm.hermitian

private theorem coordinate_interaction (α : ℝ≥0) (P : Momentum) (u v : Fock.Space) :
    (Fiber.coordinateForm α P).form u v -
      (⟪u, v⟫_ℂ - ⟪Fiber.embeddingMap P u, Fiber.embeddingMap P v⟫_ℂ) =
        Interaction.form (Fiber.coordinateEnergy P) α u v := by
  change (⟪u, v⟫_ℂ - ⟪Fiber.embeddingMap P u, Fiber.embeddingMap P v⟫_ℂ) +
    Interaction.form (Fiber.coordinateEnergy P) α u v - _ = _
  ring

private theorem coordinate_cutoff_interaction (α : ℝ≥0) (Λ : ℝ) (P : Momentum)
    (u v : Fock.Space) :
    (Fiber.cutoffCoordinateForm α Λ P).form u v -
      (⟪u, v⟫_ℂ - ⟪Fiber.embeddingMap P u, Fiber.embeddingMap P v⟫_ℂ) =
        (Fiber.coordinateEnergy P).fieldForm (cutoffL2 α Λ) u v := by
  change (⟪u, v⟫_ℂ - ⟪Fiber.embeddingMap P u, Fiber.embeddingMap P v⟫_ℂ) +
    (Fiber.coordinateEnergy P).fieldForm (cutoffL2 α Λ) u v - _ = _
  ring

theorem fiberInteraction_integrable (α : ℝ≥0) (u v : HilbertSpace) :
    Integrable (fun P => Interaction.form (Fiber.coordinateEnergy P) α (u P) (v P)) :=
  ((fiberForm_integrable α u v).sub (fiberFreeForm_integrable u v)).congr
    (Filter.Eventually.of_forall (fun P => coordinate_interaction α P (u P) (v P)))

theorem cutoffFiberInteraction_integrable (α : ℝ≥0) (Λ : ℝ) (u v : HilbertSpace) :
    Integrable (fun P => (Fiber.coordinateEnergy P).fieldForm (cutoffL2 α Λ) (u P) (v P)) :=
  ((cutoffFiberForm_integrable α Λ u v).sub (fiberFreeForm_integrable u v)).congr
    (Filter.Eventually.of_forall (fun P => coordinate_cutoff_interaction α Λ P (u P) (v P)))

theorem fiberInteraction_integral (α : ℝ≥0) (u v : HilbertSpace) :
    fiberInteraction α u v =
      ∫ P, Interaction.form (Fiber.coordinateEnergy P) α (u P) (v P) := by
  change (fiberForm α).form u v - fiberFreeForm u v = _
  rw [fiberForm_apply, fiberFreeForm_integral,
    ← integral_sub (fiberForm_integrable α u v) (fiberFreeForm_integrable u v)]
  exact integral_congr_ae (Filter.Eventually.of_forall
    (fun P => coordinate_interaction α P (u P) (v P)))

theorem cutoffFiberInteraction_integral (α : ℝ≥0) (Λ : ℝ) (u v : HilbertSpace) :
    cutoffFiberInteraction α Λ u v =
      ∫ P, (Fiber.coordinateEnergy P).fieldForm (cutoffL2 α Λ) (u P) (v P) := by
  change (cutoffFiberForm α Λ).form u v - fiberFreeForm u v = _
  rw [cutoffFiberForm_apply, fiberFreeForm_integral,
    ← integral_sub (cutoffFiberForm_integrable α Λ u v) (fiberFreeForm_integrable u v)]
  exact integral_congr_ae (Filter.Eventually.of_forall
    (fun P => coordinate_cutoff_interaction α Λ P (u P) (v P)))

/-- The cutoff interaction is the integrated pairing with the actual Fock field. -/
theorem cutoffFiberInteraction_field_pairing (α : ℝ≥0) (Λ : ℝ) (u v : HilbertSpace) :
    cutoffFiberInteraction α Λ u v = ∫ P,
      ⟪Fiber.embeddingMap P (u P),
        Fock.field (cutoffL2 α Λ) ((Fiber.coordinateEnergy P).numberInput (v P))⟫_ℂ := by
  rw [cutoffFiberInteraction_integral]
  exact integral_congr_ae (Filter.Eventually.of_forall (fun P =>
    (Fiber.coordinateEnergy P).fieldForm_eq_pairing _ _ _))

private theorem integral_relative_bound (u : HilbertSpace) (c : ℝ)
    (b : Momentum → ℂ) (hb : Integrable b)
    (h : ∀ P, ‖b P‖ ≤ (1 / 2 : ℝ) * (‖u P‖ ^ 2 - ‖Fiber.embeddingMap P (u P)‖ ^ 2) +
      c * ‖Fiber.embeddingMap P (u P)‖ ^ 2) :
    ‖∫ P, b P‖ ≤ (1 / 2 : ℝ) * fiberFreeForm.diagonal u + c * ‖fiberEmbedding u‖ ^ 2 := by
  have hu : Integrable (fun P => ‖u P‖ ^ 2) :=
    (memLp_two_iff_integrable_sq_norm (Lp.aestronglyMeasurable u)).mp (Lp.memLp u)
  have hJ := fiberEmbedding_sq_integrable u
  calc
    _ ≤ ∫ P, ‖b P‖ := norm_integral_le_integral_norm b
    _ ≤ ∫ P, (1 / 2 : ℝ) * (‖u P‖ ^ 2 - ‖Fiber.embeddingMap P (u P)‖ ^ 2) +
        c * ‖Fiber.embeddingMap P (u P)‖ ^ 2 :=
      integral_mono_ae hb.norm (((hu.sub hJ).const_mul (1 / 2 : ℝ)).add (hJ.const_mul c))
        (Filter.Eventually.of_forall h)
    _ = _ := by
      rw [integral_add
        (f := fun P => (1 / 2 : ℝ) * (‖u P‖ ^ 2 - ‖Fiber.embeddingMap P (u P)‖ ^ 2))
        (g := fun P => c * ‖Fiber.embeddingMap P (u P)‖ ^ 2)
        ((hu.sub hJ).const_mul (1 / 2 : ℝ)) (hJ.const_mul c),
        integral_const_mul, integral_sub hu hJ, integral_const_mul,
        ← MathPhys.L2.norm_sq (𝕜 := ℂ), ← fiberEmbedding_norm_sq, fiberFreeForm_diagonal]

private theorem coordinate_free_diagonal (P : Momentum) (u : Fock.Space) :
    (Fiber.coordinateEnergy P).energy.form.diagonal u =
      ‖u‖ ^ 2 - ‖Fiber.embeddingMap P u‖ ^ 2 := by
  have h := (Fiber.coordinateEnergy P).energy.norm_sq u
  rw [Fiber.coordinateEnergy_embedding] at h
  linarith

/-- The singular interaction has uniform relative free-energy bound one half globally. -/
theorem fiberInteraction_relative_bound (α : ℝ≥0) (u : HilbertSpace) :
    ‖fiberInteraction α u u‖ ≤ (1 / 2 : ℝ) * fiberFreeForm.diagonal u +
      Interaction.remainder α * ‖fiberEmbedding u‖ ^ 2 := by
  rw [fiberInteraction_integral]
  apply integral_relative_bound u _ _ (fiberInteraction_integrable α u u)
  intro P
  simpa only [coordinate_free_diagonal, Fiber.coordinateEnergy_embedding] using
    Interaction.form_relative_bound (Fiber.coordinateEnergy P) α (u P)

/-- The same relative bound holds uniformly for every ultraviolet cutoff. -/
theorem cutoffFiberInteraction_relative_bound (α : ℝ≥0) (Λ : ℝ) (u : HilbertSpace) :
    ‖cutoffFiberInteraction α Λ u u‖ ≤ (1 / 2 : ℝ) * fiberFreeForm.diagonal u +
      Interaction.remainder α * ‖fiberEmbedding u‖ ^ 2 := by
  rw [cutoffFiberInteraction_integral]
  apply integral_relative_bound u _ _ (cutoffFiberInteraction_integrable α Λ u u)
  intro P
  have h := Fiber.cutoffInteraction_relative_bound α Λ P
    ((Fiber.energyCoordinates P).symm (u P))
  change ‖(Fiber.coordinateEnergy P).fieldForm (cutoffL2 α Λ) (u P) (u P)‖ ≤
    (1 / 2 : ℝ) * (Fiber.coordinateEnergy P).energy.form.diagonal (u P) +
      Interaction.remainder α * ‖(Fiber.coordinateEnergy P).energy.embedding (u P)‖ ^ 2 at h
  simpa only [coordinate_free_diagonal, Fiber.coordinateEnergy_embedding] using h

end Froehlich.Full
