module

public import Froehlich.Fiber.Cutoff
public import Froehlich.Interaction.TailBound

/-!
# Identification with the ultraviolet cutoff limit

The singular interaction form is the limit of the original cutoff fields
`a†(vα,Λ) + a(vα,Λ)`. A bound uniform in total momentum and in both
energy-domain vectors controls the difference. This identifies the
commutator construction with the ultraviolet definition of the model.
-/

@[expose] public section

noncomputable section

open Filter
open scoped Topology NNReal

namespace Froehlich.Fiber

/-- Quantitative cutoff error on the complete free energy domain. -/
theorem interaction_sub_cutoff_bound (α : ℝ≥0) (Λ : ℝ)
    (hΛ : Interaction.splitRadius α ≤ Λ) (P : Momentum) (u v : EnergySpace P) :
    ‖interaction α P u v - cutoffInteraction α Λ P u v‖ ≤
      Interaction.tailError α Λ * ‖u‖ * ‖v‖ := by
  change ‖(interaction α P - cutoffInteraction α Λ P) u v‖ ≤ _
  rw [interaction_sub_cutoff α Λ hΛ P]
  exact Interaction.tail_mixed_bound (kineticEnergy P) α Λ
    ((Interaction.splitRadius_pos α).trans_le hΛ) u v

/-- The actual ultraviolet-cutoff field forms converge to the singular interaction. -/
theorem cutoffInteraction_tendsto (α : ℝ≥0) (P : Momentum) (u v : EnergySpace P) :
    Tendsto (fun Λ : ℝ => cutoffInteraction α Λ P u v) atTop
      (𝓝 (interaction α P u v)) := by
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  have hb : ∀ᶠ Λ : ℝ in atTop,
      ‖cutoffInteraction α Λ P u v - interaction α P u v‖ ≤
        Interaction.tailError α Λ * ‖u‖ * ‖v‖ := by
    filter_upwards [eventually_ge_atTop (Interaction.splitRadius α)] with Λ hΛ
    rw [norm_sub_rev]
    exact interaction_sub_cutoff_bound α Λ hΛ P u v
  have he := ((Interaction.tailError_tendsto α).mul_const ‖u‖).mul_const ‖v‖
  simp only [zero_mul] at he
  exact squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) hb he

end Froehlich.Fiber
