module

public import Froehlich.Full.Hamiltonian
public import Froehlich.Full.FiberedCutoff

/-!
# Full ultraviolet cutoff Hamiltonians

The physical cutoff form defines the full cutoff Hamiltonian independently
of the fibers. Equality of the physical and integrated forms proves its
LLP decomposition, including the exact operator graph and domain with a
global L² action. All cutoffs have the same real resolvent parameter as
the singular model. Convergence is proved in `Full.CutoffLimit`.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Full

/-- The full cutoff Hamiltonian in the particle-position representation. -/
def cutoffHamiltonian (α : ℝ≥0) (Λ : ℝ) : HilbertSpace →ₗ.[ℂ] HilbertSpace :=
  (cutoffForm α Λ).associatedOperator

theorem cutoffHamiltonian_isSelfAdjoint (α : ℝ≥0) (Λ : ℝ) :
    IsSelfAdjoint (cutoffHamiltonian α Λ) :=
  (cutoffForm α Λ).associatedOperator_isSelfAdjoint

theorem cutoffHamiltonian_isClosed (α : ℝ≥0) (Λ : ℝ) :
    (cutoffHamiltonian α Λ).IsClosed :=
  (cutoffForm α Λ).associatedOperator_isClosed

theorem llp_cutoffHamiltonian (α : ℝ≥0) (Λ : ℝ) :
    (cutoffHamiltonian α Λ).unitaryConj ParticleField.llp =
      fiberedCutoffHamiltonian α Λ := by
  rw [← cutoffFiberForm_associatedOperator]
  exact (cutoffForm α Λ).associatedOperator_unitaryConj_eq (cutoffFiberForm α Λ)
    energyLLP.toLinearEquiv ParticleField.llp
    (fun u => energyLLP_embedding u) (fun u v => (cutoffForm_llp α Λ u v).symm)

theorem cutoffHamiltonian_eq_llp (α : ℝ≥0) (Λ : ℝ) :
    cutoffHamiltonian α Λ =
      (fiberedCutoffHamiltonian α Λ).unitaryConj ParticleField.llp.symm := by
  rw [← llp_cutoffHamiltonian, LinearPMap.unitaryConj_symm]

/-- The full cutoff graph includes the exact action and both L² conditions. -/
theorem cutoffHamiltonian_graph_iff (α : ℝ≥0) (Λ : ℝ) (u v : HilbertSpace) :
    (u, v) ∈ (cutoffHamiltonian α Λ).graph ↔
      ∀ᵐ P ∂volume, ((ParticleField.llp u) P, (ParticleField.llp v) P) ∈
        (Fiber.cutoffHamiltonian α Λ P).graph := by
  rw [cutoffHamiltonian_eq_llp, LinearPMap.unitaryConj_graph_iff]
  exact fiberedCutoffHamiltonian_graph_iff α Λ _ _

theorem cutoffHamiltonian_domain (α : ℝ≥0) (Λ : ℝ) :
    (cutoffHamiltonian α Λ).domain =
      (fiberedCutoffHamiltonian α Λ).domain.comap ParticleField.llp.toLinearMap := by
  rw [cutoffHamiltonian_eq_llp]
  rfl

theorem cutoffHamiltonian_domain_iff (α : ℝ≥0) (Λ : ℝ) (u : HilbertSpace) :
    u ∈ (cutoffHamiltonian α Λ).domain ↔
      ∃ v : HilbertSpace, ∀ᵐ P ∂volume,
        ((ParticleField.llp u) P, v P) ∈ (Fiber.cutoffHamiltonian α Λ P).graph := by
  rw [cutoffHamiltonian_domain]
  change ParticleField.llp u ∈ (fiberedCutoffHamiltonian α Λ).domain ↔ _
  exact fiberedCutoffHamiltonian_domain_iff α Λ _

/-- The full cutoff resolvent in particle position. -/
def cutoffResolvent (α : ℝ≥0) (Λ : ℝ) : HilbertSpace →L[ℂ] HilbertSpace :=
  (cutoffForm α Λ).resolvent

theorem cutoff_isResolvent (α : ℝ≥0) (Λ : ℝ) :
    (cutoffHamiltonian α Λ).IsResolvent
      (-((Interaction.remainder α + 1 : ℝ) : ℂ)) (cutoffResolvent α Λ) :=
  (cutoffForm α Λ).isResolvent

theorem cutoffResolvent_eq_llp (α : ℝ≥0) (Λ : ℝ) :
    cutoffResolvent α Λ =
      (fiberedCutoffResolvent α Λ).unitaryConj ParticleField.llp.symm := by
  apply (cutoff_isResolvent α Λ).unique
  rw [cutoffHamiltonian_eq_llp]
  exact (fiberedCutoff_isResolvent α Λ).unitaryConj ParticleField.llp.symm

end Froehlich.Full
