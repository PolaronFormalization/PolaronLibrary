module

public import Froehlich.Full.FreeLLP
public import Froehlich.Fiber.Free
public import MathPhys.QFT.ParticleField.Free
public import MathPhys.Analysis.Forms.EnergyResolvent
public import MathPhys.Analysis.Forms.Equivalence

/-!
# The full free Hamiltonian and its LLP decomposition

The operator associated with the integrated free energy has exactly the
almost-everywhere maximal free fiber graph. Its resolvent is the product
of the physical free-energy embedding and its adjoint. The independently
constructed physical operator `p²+N` is identified with it by the actual
free-energy LLP equivalence, including the complete domains.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace

namespace Froehlich.Full

def fiberFreeHamiltonian : HilbertSpace →ₗ.[ℂ] HilbertSpace :=
  fiberEnergyForm.toCoerciveForm.associatedOperator

theorem fiberFreeHamiltonian_isSelfAdjoint : IsSelfAdjoint fiberFreeHamiltonian :=
  fiberEnergyForm.toCoerciveForm.associatedOperator_isSelfAdjoint

/-- The pointwise free resolvent at `-1`, in common energy coordinates. -/
def freeResolventField : MathPhys.OperatorField (volume : Measure Momentum) Fock.Space Fock.Space where
  operator P := (Fiber.embeddingMap P).comp (Fiber.embeddingMap P).adjoint
  measurable := (Fiber.embeddingMap_continuous.clm_comp
    (ContinuousLinearMap.adjoint.continuous.comp Fiber.embeddingMap_continuous)).aestronglyMeasurable
  bound := 1
  bound_nonneg := zero_le_one
  norm_le := Filter.Eventually.of_forall (fun P => by
    have hJ : ‖Fiber.embeddingMap P‖ ≤ 1 := by
      apply (Fiber.embeddingMap P).opNorm_le_bound zero_le_one
      intro u
      change ‖Fiber.energyEmbedding P ((Fiber.energyCoordinates P).symm u)‖ ≤ 1 * ‖u‖
      simpa only [one_mul, LinearIsometryEquiv.norm_map] using
        Fiber.energyEmbedding_norm_le P ((Fiber.energyCoordinates P).symm u)
    calc
      _ ≤ ‖Fiber.embeddingMap P‖ * ‖(Fiber.embeddingMap P).adjoint‖ := ContinuousLinearMap.opNorm_comp_le _ _
      _ ≤ 1 * 1 := mul_le_mul hJ (by rwa [ContinuousLinearMap.adjoint.norm_map]) (norm_nonneg _) zero_le_one
      _ = _ := one_mul _)

theorem freeResolventField_toL2 : freeResolventField.toL2 = fiberEmbedding.comp fiberEmbedding.adjoint := by
  apply ContinuousLinearMap.ext
  intro u
  apply Lp.ext
  have ha := fiberEmbeddingField.adjoint.toL2_apply u
  rw [← fiberEmbeddingField.toL2_adjoint] at ha
  change fiberEmbedding.adjoint u =ᵐ[volume] fun P => (Fiber.embeddingMap P).adjoint (u P) at ha
  filter_upwards [freeResolventField.toL2_apply u,
    fiberEmbedding_ae (fiberEmbedding.adjoint u), ha] with P hR hJ ha
  change freeResolventField.toL2 u P = fiberEmbedding (fiberEmbedding.adjoint u) P
  rw [hR, hJ, ha]
  rfl

theorem freeResolventField_isResolvent : fiberFreeHamiltonian.IsResolvent (-1) freeResolventField.toL2 := by
  rw [freeResolventField_toL2]
  exact fiberEnergyForm.isResolvent

/-- The maximal global free graph is exactly the square-integrable family of free fiber graphs. -/
theorem fiberFreeHamiltonian_graph_iff (u v : HilbertSpace) :
    (u, v) ∈ fiberFreeHamiltonian.graph ↔
      ∀ᵐ P ∂volume, (u P, v P) ∈ (Fiber.freeHamiltonian P).graph := by
  rw [freeResolventField_isResolvent.graph_iff, neg_one_smul, sub_neg_eq_add,
    freeResolventField.toL2_eq_iff]
  apply Filter.eventually_congr
  filter_upwards [Lp.coeFn_add v u] with P hP
  rw [hP, Pi.add_apply]
  have h := (Fiber.freeEnergyForm P).isResolvent.graph_iff (u P) (v P)
  change (u P, v P) ∈ (Fiber.freeHamiltonian P).graph ↔
    (Fiber.embeddingMap P) ((Fiber.embeddingMap P).adjoint (v P - (-1 : ℂ) • u P)) = u P at h
  change (Fiber.embeddingMap P) ((Fiber.embeddingMap P).adjoint (v P + u P)) = u P ↔ _
  simpa only [neg_one_smul, sub_neg_eq_add, ContinuousLinearMap.comp_apply] using h.symm

/-- LLP identifies the independently constructed physical and integrated free operators. -/
theorem llp_freeHamiltonian : ParticleField.freeHamiltonian.unitaryConj ParticleField.llp =
    fiberFreeHamiltonian := by
  apply MathPhys.CoerciveForm.associatedOperator_unitaryConj_eq
    ParticleField.freeEnergyForm.toCoerciveForm fiberEnergyForm.toCoerciveForm
    energyLLP.toLinearEquiv ParticleField.llp
  · exact energyLLP_embedding
  · exact energyLLP_freeForm

end Froehlich.Full
