module

public import Froehlich.Full.Gross.Graph
public import Froehlich.Full.Gross.FormField

/-!
# The integrated dressed form and the full free domain

The actual fiber graph pairing integrates to the global weak equation on
the entire free operator domain. The explicit global sum is self-adjoint
by its proved relative bound, so the representation theorem identifies
it with the integrated form operator. This establishes equality of the
complete global domains, including square-integrability of the actions.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Full.Gross

/-- The normalized energy coordinate of an actual global free-domain vector. -/
def graphEnergyInput (u : fiberFreeHamiltonian.domain) : HilbertSpace :=
  fiberEmbedding.adjoint (graphCoordinates u)

theorem graphEnergyInput_embedding (u : fiberFreeHamiltonian.domain) :
    fiberEmbedding (graphEnergyInput u) = (u : HilbertSpace) :=
  fiberEnergyForm.graphCoordinates_embedding u

theorem graphEnergyInput_ae (u : fiberFreeHamiltonian.domain) :
    graphEnergyInput u =ᵐ[volume] fun P => (Fiber.embeddingMap P).adjoint (graphCoordinates u P) := by
  have h := fiberEmbeddingField.adjoint.toL2_apply (graphCoordinates u)
  rw [← fiberEmbeddingField.toL2_adjoint] at h
  exact h

/-- The literal integrated form represents the global explicit operator action. -/
theorem fiberForm_graph_pairing (α : ℝ≥0) (u : HilbertSpace) (v : fiberFreeHamiltonian.domain) :
    (fiberForm α).form u (graphEnergyInput v) =
      ⟪fiberEmbedding u, dressingOperator α v⟫_ℂ := by
  rw [fiberForm_integral, MeasureTheory.L2.inner_def]
  apply integral_congr_ae
  filter_upwards [graphEnergyInput_ae v, fiberEmbedding_ae u, dressingRestriction_ae α v,
    Lp.coeFn_add (fiberFreeHamiltonian v) (dressingRestriction α v), graphCoordinates_input_ae v]
    with P he hJ hB hsum hv
  change (Fiber.Gross.coordinateForm α P).form (u P) (graphEnergyInput v P) =
    ⟪fiberEmbedding u P, (fiberFreeHamiltonian v + dressingRestriction α v) P⟫_ℂ
  rw [he, hJ, hsum, Pi.add_apply, hB]
  have h := Fiber.Gross.coordinateForm_graph_pairing α P (u P) (graphCoordinates v P)
  rw [hv.2] at h
  exact h

/-- The complete associated operator equals the explicit sum on the full free domain. -/
theorem fiberForm_associatedOperator (α : ℝ≥0) :
    (fiberForm α).associatedOperator = dressingOperator α := by
  symm
  apply (fiberForm α).associatedOperator_eq_of_form_identity _ (dressingOperator_isSelfAdjoint α)
  intro u
  change fiberFreeHamiltonian.domain at u
  refine ⟨graphEnergyInput u, ?_, ?_⟩
  · rw [fiberForm_embedding]
    exact graphEnergyInput_embedding u
  · intro v
    rw [fiberForm_embedding]
    exact fiberForm_graph_pairing α v u

theorem fiberForm_domain (α : ℝ≥0) :
    (fiberForm α).associatedOperator.domain = fiberFreeHamiltonian.domain := by
  rw [fiberForm_associatedOperator, dressingOperator_domain]

end Froehlich.Full.Gross
