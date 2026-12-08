module

public import Froehlich.Fiber.ActionContinuity
public import Froehlich.Fiber.Hamiltonian
public import MathPhys.QFT.Fock.EnergyFieldContinuity
public import MathPhys.Analysis.Forms.CrossOperator
public import MathPhys.Analysis.Forms.Continuity
public import MathPhys.Analysis.Measure.OperatorField

/-!
# Norm continuity of the interacting fiber resolvent

The named energy spaces are copies of one fixed Fock coordinate space.
Their physical embeddings, momentum actions and number actions are
continuous in total momentum. The number estimates give the same
continuity for restricted fields. The shifted interacting form is then
represented by an explicit continuous polynomial in these bounded maps
and their adjoints. Inversion of the coercive representative proves norm
continuity of the actual fiber resolvent, whose norm is uniformly at most
two. This supplies a measurable bounded field for the full Hamiltonian.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace NNReal

namespace Froehlich.Fiber

/-- The literal kinetic-energy data in the common Fock coordinate carrier. -/
def coordinateEnergy (P : Momentum) : Fock.KineticEnergy Fock.Space (Fin 3) := by
  change Fock.KineticEnergy (EnergySpace P) (Fin 3)
  exact kineticEnergy P

/-- The same total form, written on a parameter-independent coordinate carrier. -/
def coordinateForm (α : ℝ≥0) (P : Momentum) : MathPhys.CoerciveForm Fock.Space Fock.Space := by
  change MathPhys.CoerciveForm (EnergySpace P) Fock.Space
  exact form α P

@[simp] theorem coordinateEnergy_embedding (P : Momentum) :
    (coordinateEnergy P).energy.embedding = embeddingMap P := rfl

@[simp] theorem coordinateEnergy_numberMap (P : Momentum) :
    (coordinateEnergy P).numberMap = numberMap P := by
  apply ContinuousLinearMap.ext
  intro u
  exact numberInput_action P u

@[simp] theorem coordinateForm_embedding (α : ℝ≥0) (P : Momentum) :
    (coordinateForm α P).embedding = embeddingMap P := rfl

@[simp] theorem coordinateForm_resolvent (α : ℝ≥0) (P : Momentum) :
    (coordinateForm α P).resolvent = resolvent α P := rfl

theorem annihilationMap_continuous (f : OneParticleSpace) :
    Continuous (fun P => (coordinateEnergy P).annihilationMap f) := by
  apply Fock.KineticEnergy.continuous_annihilationMap coordinateEnergy _ f
  simpa only [coordinateEnergy_numberMap] using numberMap_continuous

theorem creationMap_continuous (f : OneParticleSpace) :
    Continuous (fun P => (coordinateEnergy P).creationMap f) := by
  apply Fock.KineticEnergy.continuous_creationMap coordinateEnergy _ _ f
  · simpa only [coordinateEnergy_embedding] using embeddingMap_continuous
  · simpa only [coordinateEnergy_numberMap] using numberMap_continuous

theorem skewMap_continuous (f : OneParticleSpace) :
    Continuous (fun P => (coordinateEnergy P).skewMap f) :=
  (creationMap_continuous f).sub (annihilationMap_continuous f)

/-- The bounded energy-coordinate representative of the shifted interacting form. -/
def shiftedOperator (α : ℝ≥0) (P : Momentum) : Fock.Space →L[ℂ] Fock.Space :=
  ContinuousLinearMap.id ℂ Fock.Space +
    (Interaction.remainder α : ℂ) • ((embeddingMap P).adjoint.comp (embeddingMap P)) +
    MathPhys.Form.crossOperator (embeddingMap P)
      ((coordinateEnergy P).annihilationMap (cutoffL2 α (Interaction.splitRadius α))) +
    ∑ j : Fin 3, MathPhys.Form.crossOperator (momentumMap P j)
      ((coordinateEnergy P).skewMap
        (tailVector α (Interaction.splitRadius α) (Interaction.splitRadius_pos α) j))

theorem shiftedOperator_continuous (α : ℝ≥0) : Continuous (shiftedOperator α) := by
  have hJ := embeddingMap_continuous
  have hJJ := (ContinuousLinearMap.adjoint.continuous.comp hJ).clm_comp hJ
  have hlo := MathPhys.Form.continuous_crossOperator hJ
    (annihilationMap_continuous (cutoffL2 α (Interaction.splitRadius α)))
  have hhi : Continuous (fun P => ∑ j : Fin 3,
      MathPhys.Form.crossOperator (momentumMap P j)
        ((coordinateEnergy P).skewMap
          (tailVector α (Interaction.splitRadius α) (Interaction.splitRadius_pos α) j))) :=
    continuous_finsetSum _ (fun j _ => MathPhys.Form.continuous_crossOperator
      (momentumMap_continuous j)
      (skewMap_continuous (tailVector α (Interaction.splitRadius α)
        (Interaction.splitRadius_pos α) j)))
  exact ((continuous_const.add (hJJ.const_smul (Interaction.remainder α : ℂ))).add hlo).add hhi

/-- The representative is identified with the concrete singular fiber form. -/
theorem shiftedOperator_pairing (α : ℝ≥0) (P : Momentum) (u v : Fock.Space) :
    (coordinateForm α P).shifted u v = ⟪u, shiftedOperator α P v⟫_ℂ := by
  change (form α P).shifted ((energyCoordinates P).symm u) ((energyCoordinates P).symm v) = _
  rw [MathPhys.CoerciveForm.shifted_apply, form_apply, form_embedding, freeForm_apply]
  have hc : (form α P).shift = Interaction.remainder α + 1 := rfl
  rw [hc]
  simp only [shiftedOperator, add_apply, smul_apply, sum_apply,
    ContinuousLinearMap.id_apply, ContinuousLinearMap.comp_apply, inner_add_right,
    inner_smul_right, inner_sum, ContinuousLinearMap.adjoint_inner_right,
    MathPhys.Form.crossOperator_pairing]
  simp only [interaction, Interaction.form, LinearMap.add_apply,
    Fock.KineticEnergy.fieldForm, Fock.KineticEnergy.momentumForm,
    MathPhys.Form.crossSum, LinearMap.sum_apply]
  change (⟪u, v⟫_ℂ - ⟪embeddingMap P u, embeddingMap P v⟫_ℂ) +
      (MathPhys.Form.cross (embeddingMap P).toLinearMap
        ((coordinateEnergy P).annihilationMap (cutoffL2 α (Interaction.splitRadius α))).toLinearMap u v +
      ∑ j : Fin 3, MathPhys.Form.cross (momentumMap P j).toLinearMap
        ((coordinateEnergy P).skewMap
          (tailVector α (Interaction.splitRadius α) (Interaction.splitRadius_pos α) j)).toLinearMap u v) +
      ((Interaction.remainder α + 1 : ℝ) : ℂ) * ⟪embeddingMap P u, embeddingMap P v⟫_ℂ = _
  rw [Complex.ofReal_add, Complex.ofReal_one]
  ring

/-- The actual fiber resolvent is continuous in total momentum in operator norm. -/
theorem resolvent_continuous (α : ℝ≥0) : Continuous (resolvent α) := by
  have h := MathPhys.CoerciveForm.continuous_resolvent_of_operator (coordinateForm α)
    (by simpa only [coordinateForm_embedding] using embeddingMap_continuous)
    (shiftedOperator α) (shiftedOperator_continuous α) (shiftedOperator_pairing α)
  simpa only [coordinateForm_resolvent] using h

theorem resolvent_norm_le (α : ℝ≥0) (P : Momentum) : ‖resolvent α P‖ ≤ 2 := by
  have hj : ‖(form α P).embedding‖ ≤ 1 := by
    rw [form_embedding]
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro u
    simpa only [one_mul] using energyEmbedding_norm_le P u
  have hlower : (1 / 2 : ℝ) ≤ (form α P).lower := by
    change (1 / 2 : ℝ) ≤ 1 - 1 / 2
    norm_num
  have h := (form α P).resolvent_norm_le_inv (by norm_num : (0 : ℝ) < 1 / 2) hj hlower
  norm_num only [one_div, inv_inv] at h
  exact h

/-- The bounded measurable resolvent field used to construct the full Hamiltonian. -/
def resolventField (α : ℝ≥0) : MathPhys.OperatorField (volume : Measure Momentum) Fock.Space Fock.Space where
  operator := resolvent α
  measurable := (resolvent_continuous α).stronglyMeasurable.aestronglyMeasurable
  bound := 2
  bound_nonneg := by norm_num
  norm_le := Filter.Eventually.of_forall (resolvent_norm_le α)

@[simp] theorem resolventField_apply (α : ℝ≥0) (P : Momentum) :
    resolventField α P = resolvent α P := rfl

end Froehlich.Fiber
