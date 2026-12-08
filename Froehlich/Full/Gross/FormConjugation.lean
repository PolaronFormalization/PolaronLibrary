module

public import Froehlich.Full.Gross.Form
public import Froehlich.Full.Gross.Transform
public import Froehlich.Full.Hamiltonian

/-!
# Gross conjugation of the independently defined physical form

The proved fiber form identity is integrated on the complete energy
space. The independently constructed physical form is then identified
using the proved LLP equivalence of forms. The Gross transform is the
literal position-dependent Weyl unitary, with its actual action on the
physical energy domain; no conjugation identity is assumed.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped NNReal

namespace Froehlich.Full.Gross

/-- The full fiber form transforms into the integrated explicit dressed form. -/
theorem fiberForm_weyl (α : ℝ≥0) (u v : HilbertSpace) :
    (Froehlich.Full.fiberForm α).form
      (fiberEnergyEquiv α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) u)
      (fiberEnergyEquiv α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) v) =
      (fiberForm α).form u v := by
  rw [Froehlich.Full.fiberForm_apply, fiberForm_integral]
  apply integral_congr_ae
  filter_upwards [fiberEnergyEquiv_ae α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) u,
    fiberEnergyEquiv_ae α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) v] with P hu hv
  rw [hu, hv]
  change (Fiber.form α P).form
    (Fiber.Gross.energyEquiv α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) P
      ((Fiber.energyCoordinates P).symm (u P)))
    (Fiber.Gross.energyEquiv α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) P
      ((Fiber.energyCoordinates P).symm (v P))) =
    (Fiber.Gross.form α P).form ((Fiber.energyCoordinates P).symm (u P))
      ((Fiber.energyCoordinates P).symm (v P))
  rw [Fiber.Gross.form, Fock.KineticEnergy.closedDressing_form]
  exact Fiber.Gross.form_weyl α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) P _ _

/-- Exact Gross identity on the entire independently defined physical form domain. -/
theorem form_weyl (α : ℝ≥0) (u v : ParticleField.EnergySpace) :
    (Froehlich.Full.form α).form
      (energyEquiv α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) u)
      (energyEquiv α (Fiber.Gross.cutoff α) (Fiber.Gross.cutoff_pos α) v) =
      (form α).form u v := by
  rw [Froehlich.Full.form_llp, energyLLP_energyEquiv, energyLLP_energyEquiv,
    form_apply, fiberForm_weyl]

end Froehlich.Full.Gross
