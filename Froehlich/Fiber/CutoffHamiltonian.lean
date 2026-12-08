module

public import Froehlich.Fiber.Cutoff

/-!
# Ultraviolet cutoff Hamiltonians

The ordinary field with coefficient `1_{‖k‖ ≤ Λ} √α / ‖k‖` perturbs the
free fiber form on its unchanged energy domain. Splitting each cutoff at
the fixed interaction radius gives a relative bound of one half with a
remainder independent of the cutoff. Thus all cutoff Hamiltonians and
the singular Hamiltonian have a common real resolvent parameter.

The operator is constructed from the form. Its self-adjointness, exact
weak graph, domain, and field pairing follow from the representation
theorem, rather than being additional hypotheses.
-/

@[expose] public section

noncomputable section

open scoped InnerProductSpace NNReal

namespace Froehlich.Fiber

/-- Every cutoff has the same relative bound as the singular interaction. -/
theorem cutoffInteraction_relative_bound (α : ℝ≥0) (Λ : ℝ) (P : Momentum)
    (u : EnergySpace P) :
    ‖cutoffInteraction α Λ P u u‖ ≤
      (1 / 2 : ℝ) * (freeForm P).diagonal u +
        Interaction.remainder α * ‖energyEmbedding P u‖ ^ 2 := by
  by_cases hΛ : Λ ≤ Interaction.splitRadius α
  · have h := (kineticEnergy P).fieldForm_relative_bound (cutoffL2 α Λ)
      (by norm_num : (0 : ℝ) < 1 / 2) u
    have hm : max Λ 0 ≤ Interaction.splitRadius α :=
      max_le hΛ (Interaction.splitRadius_pos α).le
    have hn : 2 * ‖cutoffL2 α Λ‖ ^ 2 ≤ Interaction.remainder α := by
      rw [cutoffL2_norm_sq]
      have hmul := mul_le_mul_of_nonneg_left hm
        (by positivity : 0 ≤ 8 * Real.pi * (α : ℝ))
      have hp : 0 ≤ 8 * Real.pi * (α : ℝ) * Interaction.splitRadius α := by
        have hr := (Interaction.splitRadius_pos α).le
        positivity
      unfold Interaction.remainder
      nlinarith
    norm_num at h
    change ‖cutoffInteraction α Λ P u u‖ ≤
      (1 / 2 : ℝ) * (freeForm P).diagonal u +
        2 * ‖cutoffL2 α Λ‖ ^ 2 * ‖energyEmbedding P u‖ ^ 2 at h
    exact h.trans (add_le_add_right
      (mul_le_mul_of_nonneg_right hn (sq_nonneg _)) _)
  · have hRΛ := le_of_not_ge hΛ
    have hp := (Interaction.splitRadius_pos α).trans_le hRΛ
    have hs : (∑ j : Fin 3,
        ‖shellVector α (Interaction.splitRadius α) Λ
          (Interaction.splitRadius_pos α) hp j‖ ^ 2) ≤ 1 / 64 := by
      apply (shellVector_sum_norm_sq_le α _ Λ (Interaction.splitRadius_pos α) hp hRΛ).trans
      apply (div_le_iff₀ (Interaction.splitRadius_pos α)).mpr
      unfold Interaction.splitRadius
      linarith
    have hlo := (kineticEnergy P).fieldForm_relative_bound
      (cutoffL2 α (Interaction.splitRadius α)) (by norm_num : (0 : ℝ) < 1 / 4) u
    rw [cutoffL2_norm_sq, max_eq_left (Interaction.splitRadius_pos α).le] at hlo
    have hhi := (kineticEnergy P).momentumForm_small
      (shellVector α (Interaction.splitRadius α) Λ (Interaction.splitRadius_pos α) hp)
      hs u
    rw [(kineticEnergy P).energy.norm_sq] at hhi
    have he := cutoffInteraction_sub α (Interaction.splitRadius α) Λ
      (Interaction.splitRadius_pos α) hp hRΛ P
    rw [sub_eq_iff_eq_add] at he
    rw [he]
    apply (norm_add_le _ _).trans ((add_le_add hhi hlo).trans_eq ?_)
    change (1 / 4 : ℝ) * ((freeForm P).diagonal u + ‖energyEmbedding P u‖ ^ 2) +
      ((1 / 4 : ℝ) * (freeForm P).diagonal u +
        (1 / 4 : ℝ)⁻¹ * (4 * Real.pi * (α : ℝ) * Interaction.splitRadius α) *
          ‖energyEmbedding P u‖ ^ 2) = _
    unfold Interaction.remainder
    norm_num
    ring

/-- The cutoff total form, with coercivity constants uniform in the cutoff radius. -/
def cutoffForm (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    MathPhys.CoerciveForm (EnergySpace P) Fock.Space :=
  (freeEnergyForm P).perturb (cutoffInteraction α Λ P)
    ((kineticEnergy P).fieldForm_hermitian _) (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (1 / 2 : ℝ) < 1) (Interaction.remainder_nonneg α)
    (cutoffInteraction_relative_bound α Λ P)

@[simp] theorem cutoffForm_embedding (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    (cutoffForm α Λ P).embedding = energyEmbedding P := rfl

@[simp] theorem cutoffForm_apply (α : ℝ≥0) (Λ : ℝ) (P : Momentum)
    (u v : EnergySpace P) :
    (cutoffForm α Λ P).form u v = freeForm P u v + cutoffInteraction α Λ P u v := rfl

@[simp] theorem cutoffForm_shift (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    (cutoffForm α Λ P).shift = Interaction.remainder α + 1 := rfl

/-- The actual self-adjoint operator associated with the ordinary cutoff field. -/
def cutoffHamiltonian (α : ℝ≥0) (Λ : ℝ) (P : Momentum) : Fock.Space →ₗ.[ℂ] Fock.Space :=
  (cutoffForm α Λ P).associatedOperator

theorem cutoffHamiltonian_isSelfAdjoint (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    IsSelfAdjoint (cutoffHamiltonian α Λ P) :=
  (cutoffForm α Λ P).associatedOperator_isSelfAdjoint

theorem cutoffHamiltonian_isClosed (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    (cutoffHamiltonian α Λ P).IsClosed := (cutoffForm α Λ P).associatedOperator_isClosed

/-- Exact graph, written using the actual creation-plus-annihilation field. -/
theorem cutoffHamiltonian_graph_iff (α : ℝ≥0) (Λ : ℝ) (P : Momentum)
    (x y : Fock.Space) :
    (x, y) ∈ (cutoffHamiltonian α Λ P).graph ↔
      ∃ u : EnergySpace P, energyEmbedding P u = x ∧
        ∀ v : EnergySpace P,
          freeForm P v u +
            ⟪energyEmbedding P v, Fock.field (cutoffL2 α Λ) (numberInput P u)⟫_ℂ =
              ⟪energyEmbedding P v, y⟫_ℂ := by
  simpa only [cutoffHamiltonian, cutoffForm_embedding, cutoffForm_apply, cutoffInteraction_apply] using
    (cutoffForm α Λ P).associatedOperator_isAssociatedWith x y

theorem cutoffHamiltonian_domain_iff (α : ℝ≥0) (Λ : ℝ) (P : Momentum) (x : Fock.Space) :
    x ∈ (cutoffHamiltonian α Λ P).domain ↔
      ∃ u : EnergySpace P, energyEmbedding P u = x ∧
        ∃ y : Fock.Space, ∀ v : EnergySpace P,
          freeForm P v u +
            ⟪energyEmbedding P v, Fock.field (cutoffL2 α Λ) (numberInput P u)⟫_ℂ =
              ⟪energyEmbedding P v, y⟫_ℂ := by
  simpa only [cutoffHamiltonian, cutoffForm_embedding, cutoffForm_apply, cutoffInteraction_apply] using
    (cutoffForm α Λ P).associatedOperator_domain_iff x

theorem cutoffHamiltonian_form_identity (α : ℝ≥0) (Λ : ℝ) (P : Momentum)
    (u : (cutoffHamiltonian α Λ P).domain) (v : EnergySpace P) :
    freeForm P v ((cutoffForm α Λ P).formCoordinate u) +
      ⟪energyEmbedding P v,
        Fock.field (cutoffL2 α Λ) (numberInput P ((cutoffForm α Λ P).formCoordinate u))⟫_ℂ =
          ⟪energyEmbedding P v, cutoffHamiltonian α Λ P u⟫_ℂ := by
  simpa only [cutoffHamiltonian, cutoffForm_embedding, cutoffForm_apply, cutoffInteraction_apply] using
    (cutoffForm α Λ P).associatedOperator_form_identity u v

theorem cutoffHamiltonian_lower_bound (α : ℝ≥0) (Λ : ℝ) (P : Momentum)
    (u : (cutoffHamiltonian α Λ P).domain) :
    -(Interaction.remainder α + 1) * ‖(u : Fock.Space)‖ ^ 2 ≤
      (⟪(u : Fock.Space), cutoffHamiltonian α Λ P u⟫_ℂ).re :=
  (cutoffForm α Λ P).associatedOperator_lower_bound u

/-- The cutoff resolvent at the same spectral parameter as the singular resolvent. -/
def cutoffResolvent (α : ℝ≥0) (Λ : ℝ) (P : Momentum) : Fock.Space →L[ℂ] Fock.Space :=
  (cutoffForm α Λ P).resolvent

theorem cutoff_isResolvent (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    (cutoffHamiltonian α Λ P).IsResolvent (-(Interaction.remainder α + 1 : ℝ) : ℂ)
      (cutoffResolvent α Λ P) := (cutoffForm α Λ P).isResolvent

/-- Every cutoff and the singular interaction use exactly the free form domain. -/
theorem cutoffForm_domain (α : ℝ≥0) (Λ : ℝ) (P : Momentum) :
    (cutoffForm α Λ P).domain = (freeEnergyForm P).toCoerciveForm.domain := rfl

end Froehlich.Fiber
