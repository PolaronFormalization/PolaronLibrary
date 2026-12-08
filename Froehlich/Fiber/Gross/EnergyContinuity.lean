module

public import Froehlich.Fiber.Gross.EnergyBounds
public import Froehlich.Fiber.Continuity
public import MathPhys.QFT.Fock.NumberReconstruction

/-!
# Continuous Weyl transport in common fiber energy coordinates

The energy-coordinate Weyl equivalence depends continuously in operator
norm on the total momentum. Its formula uses bounded reconstruction from
the physical embedding, the transformed number-root action, and the
transformed momentum components. These maps share one fixed Fock carrier,
so the uniformly bounded equivalences can be integrated over momentum.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace

namespace Froehlich.Fiber

/-- Shifted number-root coordinates as a bounded map on the common energy carrier. -/
def numberCoordinatesMap (P : Momentum) : Fock.Space →L[ℂ] Fock.Space :=
  Fock.numberRootMap.comp (numberMap P) + Fock.numberEmbedding.comp (embeddingMap P)

theorem numberCoordinatesMap_apply (P : Momentum) (u : Fock.Space) :
    numberCoordinatesMap P u = Fock.numberRootCoordinates (numberInput P ((energyCoordinates P).symm u)) := by
  rw [Fock.numberRootCoordinates_reconstruction, numberInput_action, numberInput_coe]
  rfl

theorem numberCoordinatesMap_continuous : Continuous numberCoordinatesMap :=
  (continuous_const.clm_comp numberMap_continuous).add
    (continuous_const.clm_comp embeddingMap_continuous)

variable (P : Momentum) (f : OneParticleSpace) (mf : Fin 3 → OneParticleSpace)
  (hf : ∀ j, (fun k => (k j : ℂ) * f k) =ᵐ[volume] mf j)

/-- The actual Weyl energy equivalence on a parameter-independent coordinate carrier. -/
def weylEnergyMap : Fock.Space →L[ℂ] Fock.Space := by
  change EnergySpace P →L[ℂ] EnergySpace P
  exact (weylEnergy P f mf hf : EnergySpace P →L[ℂ] EnergySpace P)

theorem weylEnergyMap_apply (u : Fock.Space) :
    weylEnergyMap P f mf hf u =
      energyCoordinates P (weylEnergy P f mf hf ((energyCoordinates P).symm u)) := rfl

theorem weylEnergyMap_embedding (u : Fock.Space) :
    embeddingMap P (weylEnergyMap P f mf hf u) = Fock.weyl f (embeddingMap P u) :=
  weylEnergy_embedding P f mf hf ((energyCoordinates P).symm u)

theorem weylEnergyMap_number (u : Fock.Space) :
    numberMap P (weylEnergyMap P f mf hf u) =
      Fock.weylRootAction f (numberCoordinatesMap P u) := by
  rw [numberCoordinatesMap_apply]
  change numberAction P (weylEnergy P f mf hf ((energyCoordinates P).symm u)) = _
  rw [← numberInput_action, weylEnergy_numberInput, Fock.weylRootInput_action]

theorem weylEnergyMap_momentum (j : Fin 3) (u : Fock.Space) :
    momentumMap P j (weylEnergyMap P f mf hf u) = Fock.weyl f
      (momentumMap P j u + ((coordinateEnergy P).creationMap (mf j) u +
        (coordinateEnergy P).annihilationMap (mf j) u) + ⟪f, mf j⟫_ℂ • embeddingMap P u) :=
  weylEnergy_kinetic P f mf hf j ((energyCoordinates P).symm u)

/-- A formula for the equivalence involving only continuous bounded physical actions. -/
theorem weylEnergyMap_reconstruction : weylEnergyMap P f mf hf =
    (embeddingMap P).comp ((Fock.weyl f : Fock.Space →L[ℂ] Fock.Space).comp (embeddingMap P)) +
    (numberMap P).comp ((Fock.weylRootAction f).comp (numberCoordinatesMap P)) +
    ∑ j : Fin 3, (momentumMap P j).comp
      ((Fock.weyl f : Fock.Space →L[ℂ] Fock.Space).comp
        (momentumMap P j + ((coordinateEnergy P).creationMap (mf j) +
          (coordinateEnergy P).annihilationMap (mf j)) + ⟪f, mf j⟫_ℂ • embeddingMap P)) := by
  apply ContinuousLinearMap.ext
  intro u
  have h := congrArg (energyCoordinates P)
    (energyReconstruction_actions P (weylEnergy P f mf hf ((energyCoordinates P).symm u)))
  change embeddingMap P (embeddingMap P (weylEnergyMap P f mf hf u)) +
    numberMap P (numberMap P (weylEnergyMap P f mf hf u)) +
    ∑ j : Fin 3, momentumMap P j (momentumMap P j (weylEnergyMap P f mf hf u)) =
      weylEnergyMap P f mf hf u at h
  rw [weylEnergyMap_embedding, weylEnergyMap_number] at h
  simp_rw [weylEnergyMap_momentum] at h
  exact h.symm

/-- Operator-norm continuity of the normalized Weyl energy transport. -/
theorem weylEnergyMap_continuous : Continuous (fun P => weylEnergyMap P f mf hf) := by
  simp_rw [weylEnergyMap_reconstruction]
  have hJ := embeddingMap_continuous
  have hN := numberMap_continuous
  have hs : Continuous (fun P => ∑ j : Fin 3, (momentumMap P j).comp
      ((Fock.weyl f : Fock.Space →L[ℂ] Fock.Space).comp
        (momentumMap P j + ((coordinateEnergy P).creationMap (mf j) +
          (coordinateEnergy P).annihilationMap (mf j)) + ⟪f, mf j⟫_ℂ • embeddingMap P))) := by
    apply continuous_finsetSum
    intro j _
    exact (momentumMap_continuous j).clm_comp
      (continuous_const.clm_comp (((momentumMap_continuous j).add
        ((creationMap_continuous (mf j)).add (annihilationMap_continuous (mf j)))).add
          (hJ.const_smul ⟪f, mf j⟫_ℂ)))
  exact ((hJ.clm_comp (continuous_const.clm_comp hJ)).add
    (hN.clm_comp (continuous_const.clm_comp numberCoordinatesMap_continuous))).add hs

theorem weylEnergyMap_norm_le : ‖weylEnergyMap P f mf hf‖ ≤ weylEnergyBound f mf :=
  weylEnergy_opNorm_le P f mf hf

theorem weylEnergyMap_neg_apply (u : Fock.Space) :
    weylEnergyMap P (-f) (fun j => -mf j)
      (fun j => Fock.realProduct_neg (fun k => k j) f (mf j) (hf j))
        (weylEnergyMap P f mf hf u) = u := by
  apply energyEmbedding_injective P
  change embeddingMap P _ = embeddingMap P u
  rw [weylEnergyMap_embedding, weylEnergyMap_embedding, ← Fock.weyl_symm,
    LinearIsometryEquiv.symm_apply_apply]

theorem weylEnergyMap_apply_neg (u : Fock.Space) :
    weylEnergyMap P f mf hf (weylEnergyMap P (-f) (fun j => -mf j)
      (fun j => Fock.realProduct_neg (fun k => k j) f (mf j) (hf j)) u) = u := by
  apply energyEmbedding_injective P
  change embeddingMap P _ = embeddingMap P u
  rw [weylEnergyMap_embedding, weylEnergyMap_embedding, ← Fock.weyl_symm,
    LinearIsometryEquiv.apply_symm_apply]

end Froehlich.Fiber
