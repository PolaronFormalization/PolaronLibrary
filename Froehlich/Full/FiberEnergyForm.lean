module

public import Froehlich.Full.FiberForm

/-!
# The global free energy form in total momentum

The reciprocal energy weights normalize the free energy norm: the free
form is the energy-coordinate inner product minus the physical inner
product. Its nonnegativity follows from the contraction property of the
embedding. The integral formulas retain the exact fiber free energies.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped InnerProductSpace

namespace Froehlich.Full

/-- The free energy on the common global fiber energy coordinates. -/
def fiberFreeForm : MathPhys.Form HilbertSpace :=
  innerₛₗ ℂ - MathPhys.Form.pullbackInner fiberEmbedding

@[simp] theorem fiberFreeForm_apply (u v : HilbertSpace) :
    fiberFreeForm u v = ⟪u, v⟫_ℂ - ⟪fiberEmbedding u, fiberEmbedding v⟫_ℂ := rfl

theorem fiberFreeForm_diagonal (u : HilbertSpace) :
    fiberFreeForm.diagonal u = ‖u‖ ^ 2 - ‖fiberEmbedding u‖ ^ 2 := by
  change (⟪u, u⟫_ℂ - ⟪fiberEmbedding u, fiberEmbedding u⟫_ℂ).re = _
  rw [Complex.sub_re]
  exact congrArg₂ (· - ·) (norm_sq_eq_re_inner (𝕜 := ℂ) u).symm
    (norm_sq_eq_re_inner (𝕜 := ℂ) (fiberEmbedding u)).symm

/-- The normalized complete free-energy structure in total momentum coordinates. -/
def fiberEnergyForm : MathPhys.EnergyForm HilbertSpace HilbertSpace where
  embedding := fiberEmbedding
  embedding_injective := fiberEmbedding_injective
  embedding_dense := fiberEmbedding_dense
  form := fiberFreeForm
  hermitian u v := by
    simp only [fiberFreeForm_apply, star_sub, Complex.star_def, inner_conj_symm]
  nonnegative u := by
    rw [fiberFreeForm_diagonal]
    have h := fiberEmbedding.le_of_opNorm_le fiberEmbedding_norm_le u
    simp only [one_mul] at h
    nlinarith [norm_nonneg u, norm_nonneg (fiberEmbedding u)]
  norm_sq u := by rw [fiberFreeForm_diagonal]; ring

theorem fiberEmbedding_pairing_integrable (u v : HilbertSpace) :
    Integrable (fun P => ⟪Fiber.embeddingMap P (u P), Fiber.embeddingMap P (v P)⟫_ℂ) := by
  apply (MeasureTheory.L2.integrable_inner (𝕜 := ℂ) (fiberEmbedding u) (fiberEmbedding v)).congr
  filter_upwards [fiberEmbedding_ae u, fiberEmbedding_ae v] with P hu hv
  rw [hu, hv]

theorem fiberEmbedding_inner (u v : HilbertSpace) :
    ⟪fiberEmbedding u, fiberEmbedding v⟫_ℂ =
      ∫ P, ⟪Fiber.embeddingMap P (u P), Fiber.embeddingMap P (v P)⟫_ℂ := by
  rw [MeasureTheory.L2.inner_def]
  apply integral_congr_ae
  filter_upwards [fiberEmbedding_ae u, fiberEmbedding_ae v] with P hu hv
  rw [hu, hv]

theorem fiberFreeForm_integrable (u v : HilbertSpace) :
    Integrable (fun P => ⟪u P, v P⟫_ℂ -
      ⟪Fiber.embeddingMap P (u P), Fiber.embeddingMap P (v P)⟫_ℂ) :=
  (MeasureTheory.L2.integrable_inner (𝕜 := ℂ) u v).sub (fiberEmbedding_pairing_integrable u v)

theorem fiberFreeForm_integral (u v : HilbertSpace) :
    fiberFreeForm u v = ∫ P, ⟪u P, v P⟫_ℂ -
      ⟪Fiber.embeddingMap P (u P), Fiber.embeddingMap P (v P)⟫_ℂ := by
  rw [fiberFreeForm_apply, fiberEmbedding_inner, MeasureTheory.L2.inner_def,
    integral_sub (MeasureTheory.L2.integrable_inner (𝕜 := ℂ) u v)
      (fiberEmbedding_pairing_integrable u v)]

theorem fiberEmbedding_sq_integrable (u : HilbertSpace) :
    Integrable (fun P => ‖Fiber.embeddingMap P (u P)‖ ^ 2) := by
  apply ((memLp_two_iff_integrable_sq_norm (Lp.aestronglyMeasurable (fiberEmbedding u))).mp
    (Lp.memLp (fiberEmbedding u))).congr
  exact (fiberEmbedding_ae u).mono (fun P hP => congrArg (fun w : Fock.Space => ‖w‖ ^ 2) hP)

theorem fiberEmbedding_norm_sq (u : HilbertSpace) :
    ‖fiberEmbedding u‖ ^ 2 = ∫ P, ‖Fiber.embeddingMap P (u P)‖ ^ 2 := by
  rw [MathPhys.L2.norm_sq (𝕜 := ℂ)]
  exact integral_congr_ae ((fiberEmbedding_ae u).mono
    (fun P hP => congrArg (fun w : Fock.Space => ‖w‖ ^ 2) hP))

end Froehlich.Full
