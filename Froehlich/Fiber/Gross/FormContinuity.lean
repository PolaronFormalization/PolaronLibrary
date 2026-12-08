module

public import Froehlich.Fiber.Gross.Hamiltonian
public import Froehlich.Fiber.Gross.GraphContinuity
public import MathPhys.Analysis.Forms.CrossOperator

/-!
# Measurable canonical dressed forms

The Gross forms use a common normalized Fock energy carrier. Their shifted
Riesz representatives are explicit continuous polynomials in the physical
embedding, kinetic components, and ordinary fields. Uniform constants are
independent of total momentum, so these actual forms can be integrated.
-/

@[expose] public section

noncomputable section

open scoped NNReal InnerProductSpace

namespace Froehlich.Fiber.Gross

def coordinateForm (α : ℝ≥0) (P : Momentum) : MathPhys.CoerciveForm Fock.Space Fock.Space := by
  change MathPhys.CoerciveForm (EnergySpace P) Fock.Space
  exact form α P

def formRemainder (α : ℝ≥0) : ℝ :=
  1 / 4 + 4 * ‖cutoffL2 α (cutoff α)‖ ^ 2 + |Froehlich.Gross.energyShift α (cutoff α)|

theorem formRemainder_nonneg (α : ℝ≥0) : 0 ≤ formRemainder α := by
  unfold formRemainder
  positivity

@[simp] theorem coordinateForm_embedding (α : ℝ≥0) (P : Momentum) :
    (coordinateForm α P).embedding = embeddingMap P := rfl

@[simp] theorem coordinateForm_shift (α : ℝ≥0) (P : Momentum) :
    (coordinateForm α P).shift = formRemainder α + 1 := rfl

@[simp] theorem coordinateForm_form (α : ℝ≥0) (P : Momentum) :
    (coordinateForm α P).form = (coordinateEnergy P).dressingForm (cutoffL2 α (cutoff α))
      (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α))
      (Froehlich.Gross.energyShift α (cutoff α)) :=
  Fock.KineticEnergy.closedDressing_form _ _ _ _ (cutoff_form_small α)

/-- The Riesz representative is a polynomial in the actual bounded energy actions. -/
def formOperator (α : ℝ≥0) (P : Momentum) : Fock.Space →L[ℂ] Fock.Space :=
  ContinuousLinearMap.id ℂ Fock.Space +
    ((formRemainder α + Froehlich.Gross.energyShift α (cutoff α) : ℝ) : ℂ) •
      ((embeddingMap P).adjoint.comp (embeddingMap P)) +
    MathPhys.Form.crossOperator (embeddingMap P)
      ((coordinateEnergy P).annihilationMap (cutoffL2 α (cutoff α))) +
    (2 : ℂ) • (∑ j : Fin 3, MathPhys.Form.crossOperator (momentumMap P j)
      ((coordinateEnergy P).annihilationMap
        (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j))) +
    ∑ j : Fin 3,
      ((coordinateEnergy P).fieldMap (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j)).adjoint.comp
        ((coordinateEnergy P).fieldMap (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j))

theorem formOperator_continuous (α : ℝ≥0) : Continuous (formOperator α) := by
  have hJ := embeddingMap_continuous
  have hJJ := (ContinuousLinearMap.adjoint.continuous.comp hJ).clm_comp hJ
  have hlo := MathPhys.Form.continuous_crossOperator hJ
    (annihilationMap_continuous (cutoffL2 α (cutoff α)))
  have hcross := continuous_finsetSum Finset.univ (fun j (_ : j ∈ Finset.univ) =>
    MathPhys.Form.continuous_crossOperator (momentumMap_continuous j)
      (annihilationMap_continuous (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j)))
  have hsquare := continuous_finsetSum Finset.univ (fun j (_ : j ∈ Finset.univ) => by
    have hf : Continuous (fun P => (coordinateEnergy P).fieldMap
        (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j)) :=
      (creationMap_continuous _).add (annihilationMap_continuous _)
    exact (ContinuousLinearMap.adjoint.continuous.comp hf).clm_comp hf)
  exact (((continuous_const.add (hJJ.const_smul
    ((formRemainder α + Froehlich.Gross.energyShift α (cutoff α) : ℝ) : ℂ))).add hlo).add
      (hcross.const_smul (2 : ℂ))).add hsquare

theorem formOperator_pairing (α : ℝ≥0) (P : Momentum) (u v : Fock.Space) :
    (coordinateForm α P).shifted u v = ⟪u, formOperator α P v⟫_ℂ := by
  rw [MathPhys.CoerciveForm.shifted_apply, coordinateForm_form, coordinateForm_embedding,
    coordinateForm_shift, Fock.KineticEnergy.dressingForm_apply,
    Fock.KineticEnergy.dressingCorrection_apply]
  change (freeForm P ((energyCoordinates P).symm u) ((energyCoordinates P).symm v) +
    (coordinateEnergy P).fieldForm (cutoffL2 α (cutoff α)) u v +
    (2 * (∑ j : Fin 3,
      (⟪momentumMap P j u, (coordinateEnergy P).annihilationMap
        (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j) v⟫_ℂ +
      ⟪(coordinateEnergy P).annihilationMap
        (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j) u,
        momentumMap P j v⟫_ℂ)) +
      ∑ j : Fin 3, ⟪(coordinateEnergy P).fieldMap (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j) u,
        (coordinateEnergy P).fieldMap (Froehlich.Gross.momentumCoefficient α (cutoff α) (cutoff_pos α) j) v⟫_ℂ) +
    (Froehlich.Gross.energyShift α (cutoff α) : ℂ) * ⟪embeddingMap P u, embeddingMap P v⟫_ℂ) +
    ((formRemainder α + 1 : ℝ) : ℂ) * ⟪embeddingMap P u, embeddingMap P v⟫_ℂ = _
  rw [freeForm_apply]
  rw [(energyCoordinates P).symm.inner_map_map]
  have hJ (w : Fock.Space) : energyEmbedding P ((energyCoordinates P).symm w) = embeddingMap P w := rfl
  rw [hJ u, hJ v]
  simp only [formOperator, add_apply, smul_apply, sum_apply, ContinuousLinearMap.id_apply,
    ContinuousLinearMap.comp_apply, inner_add_right, inner_smul_right, inner_sum,
    ContinuousLinearMap.adjoint_inner_right, MathPhys.Form.crossOperator_pairing,
    Fock.KineticEnergy.fieldForm, MathPhys.Form.cross_apply,
    coordinateEnergy_embedding, ContinuousLinearMap.coe_coe, Complex.ofReal_add, Complex.ofReal_one]
  ring

/-- The canonical form pairing in a parameter-independent graph coordinate carrier. -/
theorem coordinateForm_graph_pairing (α : ℝ≥0) (P : Momentum) (u v : Fock.Space) :
    (coordinateForm α P).form u ((embeddingMap P).adjoint v) =
      ⟪embeddingMap P u, freeHamiltonian P (graphInput P v) +
        dressingGraph α (cutoff α) (cutoff_pos α) P v⟫_ℂ := by
  rw [coordinateForm_form]
  have h := dressingForm_graph_pairing α (cutoff α) (cutoff_pos α) P
    ((energyCoordinates P).symm u) v
  rw [graphEnergyInput_eq_adjoint] at h
  exact h

end Froehlich.Fiber.Gross
