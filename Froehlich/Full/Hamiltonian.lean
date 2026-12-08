module

public import Froehlich.Full.PositionForm
public import MathPhys.Analysis.Forms.Equivalence
public import MathPhys.Analysis.Spectral.Unitary

/-!
# The full Fröhlich Hamiltonian in particle position

The full operator is associated with the independently constructed
position-space form: physical kinetic energy plus the ultraviolet limit
of the position-dependent field. Self-adjointness and the lower bound
follow from that form construction.

Equality of the physical and integrated fiber forms then proves the LLP
decomposition. This identifies the complete operator graphs and domains,
including the square-integrability of the fiber action. The LLP transform
is the physical Fourier transform after `exp(i x · Pf)`.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Full

/-- The interacting Hamiltonian on the particle-position Hilbert space. -/
def hamiltonian (α : ℝ≥0) : HilbertSpace →ₗ.[ℂ] HilbertSpace :=
  (form α).associatedOperator

theorem hamiltonian_isSelfAdjoint (α : ℝ≥0) : IsSelfAdjoint (hamiltonian α) :=
  (form α).associatedOperator_isSelfAdjoint

theorem hamiltonian_isClosed (α : ℝ≥0) : (hamiltonian α).IsClosed :=
  (form α).associatedOperator_isClosed

/-- The full Hamiltonian decomposes into the concrete interacting fibers. -/
theorem llp_hamiltonian (α : ℝ≥0) :
    (hamiltonian α).unitaryConj ParticleField.llp = fiberedHamiltonian α := by
  rw [← fiberForm_associatedOperator]
  exact (form α).associatedOperator_unitaryConj_eq (fiberForm α)
    energyLLP.toLinearEquiv ParticleField.llp
    (fun u => energyLLP_embedding u) (fun u v => (form_llp α u v).symm)

/-- Inverse LLP transport agrees with the independently defined full operator. -/
theorem hamiltonian_eq_llp (α : ℝ≥0) :
    hamiltonian α = (fiberedHamiltonian α).unitaryConj ParticleField.llp.symm := by
  rw [← llp_hamiltonian, LinearPMap.unitaryConj_symm]

/-- The exact full graph in the total momentum representation. -/
theorem hamiltonian_graph_iff (α : ℝ≥0) (u v : HilbertSpace) :
    (u, v) ∈ (hamiltonian α).graph ↔
      ∀ᵐ P ∂volume, ((ParticleField.llp u) P, (ParticleField.llp v) P) ∈
        (Fiber.hamiltonian α P).graph := by
  rw [hamiltonian_eq_llp, LinearPMap.unitaryConj_graph_iff]
  exact fiberedHamiltonian_graph_iff α _ _

/-- Operator-domain membership is transported by the actual LLP unitary. -/
theorem hamiltonian_domain (α : ℝ≥0) :
    (hamiltonian α).domain =
      (fiberedHamiltonian α).domain.comap ParticleField.llp.toLinearMap := by
  rw [hamiltonian_eq_llp]
  rfl

/-- The fiber action of the transformed vector must have a global L² representative. -/
theorem hamiltonian_domain_iff (α : ℝ≥0) (u : HilbertSpace) :
    u ∈ (hamiltonian α).domain ↔
      ∃ v : HilbertSpace, ∀ᵐ P ∂volume,
        ((ParticleField.llp u) P, v P) ∈ (Fiber.hamiltonian α P).graph := by
  rw [hamiltonian_domain]
  change ParticleField.llp u ∈ (fiberedHamiltonian α).domain ↔ _
  exact fiberedHamiltonian_domain_iff α _

/-- The action of the full operator agrees with the fiber action almost everywhere. -/
theorem hamiltonian_ae (α : ℝ≥0) (u : (hamiltonian α).domain) :
    ∀ᵐ P ∂volume,
      ((ParticleField.llp (u : HilbertSpace)) P,
        (ParticleField.llp (hamiltonian α u)) P) ∈ (Fiber.hamiltonian α P).graph :=
  (hamiltonian_graph_iff α _ _).mp ((hamiltonian α).mem_graph u)

theorem hamiltonian_lower_bound (α : ℝ≥0) (u : (hamiltonian α).domain) :
    -(Interaction.remainder α + 1) * ‖(u : HilbertSpace)‖ ^ 2 ≤
      (⟪(u : HilbertSpace), hamiltonian α u⟫_ℂ).re :=
  (form α).associatedOperator_lower_bound u

/-- The bounded resolvent constructed from the physical full form. -/
def resolvent (α : ℝ≥0) : HilbertSpace →L[ℂ] HilbertSpace :=
  (form α).resolvent

theorem isResolvent (α : ℝ≥0) :
    (hamiltonian α).IsResolvent
      (-((Interaction.remainder α + 1 : ℝ) : ℂ)) (resolvent α) :=
  (form α).isResolvent

/-- The physical resolvent equals the LLP transport of the fiber resolvents. -/
theorem resolvent_eq_llp (α : ℝ≥0) :
    resolvent α = (fiberedResolvent α).unitaryConj ParticleField.llp.symm := by
  apply (isResolvent α).unique
  rw [hamiltonian_eq_llp]
  exact (fibered_isResolvent α).unitaryConj ParticleField.llp.symm

end Froehlich.Full
