module

public import Froehlich.Full.Gross.Hamiltonian
public import MathPhys.QFT.ParticleField.Core
public import MathPhys.Analysis.Operators.CorePerturbation
public import MathPhys.Analysis.Operators.CoreUnitary

/-!
# Cores of the physical dressed and interacting Hamiltonians

The integrated relative bound preserves all free graph cores. LLP transfers
this statement to the independently defined physical free operator. Hence
the finite-particle part of `D(p²+N)` is a core of the physical dressed
Hamiltonian. Its inverse Gross image is a core of the singular full
Hamiltonian, with graph closure equal to the entire interacting graph.
-/

@[expose] public section

noncomputable section

open scoped NNReal

namespace Froehlich.Full.Gross

theorem dressingOperator_hasCore_iff (α : ℝ≥0) (C : Submodule ℂ HilbertSpace) :
    (dressingOperator α).HasCore C ↔ fiberFreeHamiltonian.HasCore C := by
  apply LinearPMap.hasCore_perturb_iff fiberFreeHamiltonian
    fiberFreeHamiltonian_isSelfAdjoint.isClosed (dressingRestriction α)
    (dressingOperator_isSelfAdjoint α).isClosed
    (a := 1 / 4 + Fiber.Gross.dressingGraphError α (Fiber.Gross.cutoff α))
    (b := Fiber.Gross.dressingRemainder α (Fiber.Gross.cutoff α) (1 / 4))
  · linarith [Fiber.Gross.cutoff_graph_small α]
  · exact Fiber.Gross.dressingRemainder_nonneg α (Fiber.Gross.cutoff_pos α) (by norm_num)
  · exact dressingRestriction_relative_bound α (by norm_num)

/-- The physical free and dressed Hamiltonians have exactly the same graph cores. -/
theorem hamiltonian_hasCore_iff (α : ℝ≥0) (C : Submodule ℂ ParticleField.Space) :
    (hamiltonian α).HasCore C ↔ ParticleField.freeHamiltonian.HasCore C := by
  calc
    _ ↔ ((hamiltonian α).unitaryConj ParticleField.llp).HasCore
        (C.map ParticleField.llp.toLinearMap) :=
      (LinearPMap.hasCore_unitaryConj_iff _ (hamiltonian_isSelfAdjoint α).isClosed _ _).symm
    _ ↔ (dressingOperator α).HasCore (C.map ParticleField.llp.toLinearMap) := by
      rw [hamiltonian_eq_sum]
      have he : ((dressingOperator α).unitaryConj ParticleField.llp.symm).unitaryConj
          ParticleField.llp = dressingOperator α :=
        LinearPMap.unitaryConj_symm _ ParticleField.llp.symm
      rw [he]
    _ ↔ fiberFreeHamiltonian.HasCore (C.map ParticleField.llp.toLinearMap) :=
      dressingOperator_hasCore_iff α _
    _ ↔ ParticleField.freeHamiltonian.HasCore C := by
      rw [← llp_freeHamiltonian]
      exact LinearPMap.hasCore_unitaryConj_iff _ ParticleField.freeHamiltonian_isClosed _ _

theorem hamiltonian_hasCore (α : ℝ≥0) : (hamiltonian α).HasCore ParticleField.freeCore :=
  (hamiltonian_hasCore_iff α ParticleField.freeCore).mpr ParticleField.freeHamiltonian_hasCore

/-- The inverse physical Gross image of the finite-sector free operator core. -/
def core (α : ℝ≥0) : Submodule ℂ ParticleField.Space :=
  ParticleField.freeCore.map (transform α).symm.toLinearMap

/-- The transported finite-sector subspace determines the full singular operator. -/
theorem original_hasCore (α : ℝ≥0) : (Froehlich.Full.hamiltonian α).HasCore (core α) := by
  have hc := (hamiltonian_hasCore α).unitaryConj (hamiltonian_isSelfAdjoint α).isClosed
    (transform α).symm
  rw [← transform_hamiltonian, LinearPMap.unitaryConj_symm] at hc
  exact hc

end Froehlich.Full.Gross
