module

public import Froehlich.Full.Free
public import Froehlich.Fiber.Gross.GraphBounds
public import Froehlich.Fiber.Gross.GraphContinuity
public import MathPhys.Analysis.Measure.L2Bounds

/-!
# The full dressed perturbation on the free graph domain

The exact full free resolvent gives complete graph coordinates. Multiplying
these coordinates by the actual continuous dressed graph field defines the
global perturbation. Its symmetry and relative bound follow by integrating
the proved fiber estimates, with the same constants. Kato–Rellich therefore
gives a self-adjoint sum on the entire global free operator domain.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Full.Gross

def graphCoordinates : fiberFreeHamiltonian.domain →ₗ[ℂ] HilbertSpace :=
  fiberEnergyForm.graphCoordinates

@[simp] theorem graphCoordinates_apply (u : fiberFreeHamiltonian.domain) :
    graphCoordinates u = fiberFreeHamiltonian u + (u : HilbertSpace) := rfl

theorem graphEmbedding_ae (u : HilbertSpace) : freeResolventField.toL2 u =ᵐ[volume]
    fun P => Fiber.Gross.graphEmbedding P (u P) := by
  filter_upwards [freeResolventField.toL2_apply u] with P hP
  rw [Fiber.Gross.graphEmbedding_eq]
  exact hP

theorem graphCoordinates_embedding (u : fiberFreeHamiltonian.domain) :
    freeResolventField.toL2 (graphCoordinates u) = (u : HilbertSpace) := by
  rw [freeResolventField_toL2]
  exact fiberEnergyForm.graphCoordinates_embedding u

theorem graphCoordinates_ae (u : fiberFreeHamiltonian.domain) :
    graphCoordinates u =ᵐ[volume] fun P => fiberFreeHamiltonian u P + (u : HilbertSpace) P :=
  Lp.coeFn_add _ _

/-- Global free graph coordinates recover the actual local free-domain vectors and actions. -/
theorem graphCoordinates_input_ae (u : fiberFreeHamiltonian.domain) :
    ∀ᵐ P ∂volume,
      (Fiber.Gross.graphInput P (graphCoordinates u P) : Fock.Space) = (u : HilbertSpace) P ∧
      Fiber.freeHamiltonian P (Fiber.Gross.graphInput P (graphCoordinates u P)) = fiberFreeHamiltonian u P := by
  have hJ := graphEmbedding_ae (graphCoordinates u)
  rw [graphCoordinates_embedding] at hJ
  filter_upwards [hJ, graphCoordinates_ae u] with P hJ hw
  refine ⟨hJ.symm, ?_⟩
  rw [Fiber.Gross.graphInput_action, ← hJ, hw, add_sub_cancel_right]

/-- Multiplication by the explicit fiber perturbation on complete free graph coordinates. -/
def dressingRestriction (α : ℝ≥0) : fiberFreeHamiltonian.domain →ₗ[ℂ] HilbertSpace :=
  (Fiber.Gross.dressingGraphField α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α)).toL2.toLinearMap.comp
    graphCoordinates

theorem dressingRestriction_ae (α : ℝ≥0) (u : fiberFreeHamiltonian.domain) :
    dressingRestriction α u =ᵐ[volume] fun P =>
      Fiber.Gross.dressingGraph α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) P (graphCoordinates u P) :=
  (Fiber.Gross.dressingGraphField α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α)).toL2_apply _

theorem dressingRestriction_relative_bound (α : ℝ≥0) {a : ℝ} (ha : 0 < a)
    (u : fiberFreeHamiltonian.domain) :
    ‖dressingRestriction α u‖ ≤
      (a + Fiber.Gross.dressingGraphError α (Fiber.Gross.cutoff α)) * ‖fiberFreeHamiltonian u‖ +
      Fiber.Gross.dressingRemainder α (Fiber.Gross.cutoff α) a * ‖(u : HilbertSpace)‖ := by
  have hC := Fiber.Gross.dressingGraphError_nonneg α (Fiber.Gross.cutoff_pos α)
  apply MathPhys.L2.norm_le_add_mul_norm _ _ _ (by positivity)
    (Fiber.Gross.dressingRemainder_nonneg α (Fiber.Gross.cutoff_pos α) ha)
  filter_upwards [dressingRestriction_ae α u, graphCoordinates_input_ae u] with P hB hu
  rw [hB]
  have h := Fiber.Gross.dressingRestriction_relative_bound α (Fiber.Gross.cutoff α)
    (Fiber.Gross.cutoff_pos α) P ha (Fiber.Gross.graphInput P (graphCoordinates u P))
  change ‖Fiber.Gross.dressingGraph α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) P
    (Fiber.Gross.graphCoordinates P (Fiber.Gross.graphInput P (graphCoordinates u P)))‖ ≤ _ at h
  simpa only [Fiber.Gross.graphCoordinates_input, hu.1, hu.2] using h

theorem dressingRestriction_symmetric (α : ℝ≥0) (u v : fiberFreeHamiltonian.domain) :
    ⟪dressingRestriction α u, (v : HilbertSpace)⟫_ℂ =
      ⟪(u : HilbertSpace), dressingRestriction α v⟫_ℂ := by
  rw [MeasureTheory.L2.inner_def, MeasureTheory.L2.inner_def]
  apply integral_congr_ae
  filter_upwards [dressingRestriction_ae α u, dressingRestriction_ae α v,
    graphCoordinates_input_ae u, graphCoordinates_input_ae v] with P hBu hBv hu hv
  rw [hBu, hBv]
  have h := Fiber.Gross.dressingRestriction_symmetric α (Fiber.Gross.cutoff α)
    (Fiber.Gross.cutoff_pos α) P
    (Fiber.Gross.graphInput P (graphCoordinates u P)) (Fiber.Gross.graphInput P (graphCoordinates v P))
  change ⟪Fiber.Gross.dressingGraph α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) P
      (Fiber.Gross.graphCoordinates P (Fiber.Gross.graphInput P (graphCoordinates u P))),
      (Fiber.Gross.graphInput P (graphCoordinates v P) : Fock.Space)⟫_ℂ =
    ⟪(Fiber.Gross.graphInput P (graphCoordinates u P) : Fock.Space),
      Fiber.Gross.dressingGraph α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) P
        (Fiber.Gross.graphCoordinates P (Fiber.Gross.graphInput P (graphCoordinates v P)))⟫_ℂ at h
  simpa only [Fiber.Gross.graphCoordinates_input, hu.1, hv.1] using h

/-- The explicit integrated operator sum, on the full free domain. -/
def dressingOperator (α : ℝ≥0) : HilbertSpace →ₗ.[ℂ] HilbertSpace :=
  fiberFreeHamiltonian.perturb (dressingRestriction α)

@[simp] theorem dressingOperator_domain (α : ℝ≥0) :
    (dressingOperator α).domain = fiberFreeHamiltonian.domain := rfl

@[simp] theorem dressingOperator_apply (α : ℝ≥0) (u : fiberFreeHamiltonian.domain) :
    dressingOperator α u = fiberFreeHamiltonian u + dressingRestriction α u := rfl

theorem dressingOperator_isSelfAdjoint (α : ℝ≥0) : IsSelfAdjoint (dressingOperator α) := by
  apply fiberFreeHamiltonian.perturb_isSelfAdjoint fiberFreeHamiltonian_isSelfAdjoint
    (dressingRestriction α) (dressingRestriction_symmetric α)
    (a := 1 / 4 + Fiber.Gross.dressingGraphError α (Fiber.Gross.cutoff α))
    (b := Fiber.Gross.dressingRemainder α (Fiber.Gross.cutoff α) (1 / 4))
  · have h := Fiber.Gross.dressingGraphError_nonneg α (Fiber.Gross.cutoff_pos α)
    positivity
  · linarith [Fiber.Gross.cutoff_graph_small α]
  · exact Fiber.Gross.dressingRemainder_nonneg α (Fiber.Gross.cutoff_pos α) (by norm_num)
  · exact dressingRestriction_relative_bound α (by norm_num)

end Froehlich.Full.Gross
