module

public import Froehlich.Fiber.WeightContinuity

/-!
# Continuous fiber actions in common energy coordinates

Every fiber energy space is a named copy of the same Fock space. In these
common coordinates the physical embedding, shifted momentum components
and square-root number action vary in operator norm with the total
momentum. Uniform coefficient estimates lift first to each particle
sector and then to the full Hilbert sum.
-/

@[expose] public section

noncomputable section

namespace Froehlich.Fiber

/-- The physical inclusion written on the common Fock coordinate carrier. -/
def embeddingMap (P : Momentum) : Fock.Space →L[ℂ] Fock.Space := by
  change EnergySpace P →L[ℂ] Fock.Space
  exact energyEmbedding P

/-- The shifted momentum action written on the common coordinate carrier. -/
def momentumMap (P : Momentum) (j : Fin 3) : Fock.Space →L[ℂ] Fock.Space := by
  change EnergySpace P →L[ℂ] Fock.Space
  exact kinetic P j

/-- The square-root number action written on the common coordinate carrier. -/
def numberMap (P : Momentum) : Fock.Space →L[ℂ] Fock.Space := by
  change EnergySpace P →L[ℂ] Fock.Space
  exact numberAction P

theorem sectorEnergyEmbedding_sub_norm_le (P Q : Momentum) (n : ℕ) :
    ‖sectorEnergyEmbedding P n - sectorEnergyEmbedding Q n‖ ≤ ‖P - Q‖ :=
  Fock.sectorMultiplier_sub_norm_le n _ _ _ _ _ _ _ _ (norm_nonneg _)
    (reciprocalWeight_sub_le P Q n)

theorem embeddingMap_sub_norm_le (P Q : Momentum) :
    ‖embeddingMap P - embeddingMap Q‖ ≤ ‖P - Q‖ := by
  change ‖lp.diagonalMap (sectorEnergyEmbedding P) zero_le_one (sectorEnergyEmbedding_norm P) -
    lp.diagonalMap (sectorEnergyEmbedding Q) zero_le_one (sectorEnergyEmbedding_norm Q)‖ ≤ ‖P - Q‖
  exact lp.diagonalMap_sub_norm_le _ _ _ _ _ _ (norm_nonneg _)
    (sectorEnergyEmbedding_sub_norm_le P Q)

theorem embeddingMap_lipschitz : LipschitzWith 1 embeddingMap := by
  apply LipschitzWith.of_dist_le_mul
  intro P Q
  simpa only [dist_eq_norm, NNReal.coe_one, one_mul] using embeddingMap_sub_norm_le P Q

theorem embeddingMap_continuous : Continuous embeddingMap := embeddingMap_lipschitz.continuous

theorem kineticSector_sub_norm_le (P Q : Momentum) (j : Fin 3) (n : ℕ) :
    ‖kineticSector P j n - kineticSector Q j n‖ ≤ 2 * ‖P - Q‖ := by
  apply Fock.sectorMultiplier_sub_norm_le n _ _ _ _ _ _ _ _ (by positivity)
  intro k
  simpa only [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] using
    kineticRatio_sub_le P Q j n k

theorem momentumMap_sub_norm_le (P Q : Momentum) (j : Fin 3) :
    ‖momentumMap P j - momentumMap Q j‖ ≤ 2 * ‖P - Q‖ := by
  change ‖lp.diagonalMap (kineticSector P j) zero_le_one (kineticSector_norm P j) -
    lp.diagonalMap (kineticSector Q j) zero_le_one (kineticSector_norm Q j)‖ ≤ 2 * ‖P - Q‖
  exact lp.diagonalMap_sub_norm_le _ _ _ _ _ _ (by positivity)
    (kineticSector_sub_norm_le P Q j)

theorem momentumMap_lipschitz (j : Fin 3) : LipschitzWith 2 (fun P => momentumMap P j) := by
  apply LipschitzWith.of_dist_le_mul
  intro P Q
  simpa only [dist_eq_norm, NNReal.coe_ofNat] using momentumMap_sub_norm_le P Q j

theorem momentumMap_continuous (j : Fin 3) : Continuous (fun P => momentumMap P j) :=
  (momentumMap_lipschitz j).continuous

theorem numberSector_sub_norm_le (P Q : Momentum) (n : ℕ) :
    ‖numberSector P n - numberSector Q n‖ ≤ ‖P - Q‖ := by
  apply Fock.sectorMultiplier_sub_norm_le n _ _ _ _ _ _ _ _ (norm_nonneg _)
  intro k
  simpa only [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] using
    numberRatio_sub_le P Q n k

theorem numberMap_sub_norm_le (P Q : Momentum) : ‖numberMap P - numberMap Q‖ ≤ ‖P - Q‖ := by
  change ‖lp.diagonalMap (numberSector P) zero_le_one (numberSector_norm P) -
    lp.diagonalMap (numberSector Q) zero_le_one (numberSector_norm Q)‖ ≤ ‖P - Q‖
  exact lp.diagonalMap_sub_norm_le _ _ _ _ _ _ (norm_nonneg _)
    (numberSector_sub_norm_le P Q)

theorem numberMap_lipschitz : LipschitzWith 1 numberMap := by
  apply LipschitzWith.of_dist_le_mul
  intro P Q
  simpa only [dist_eq_norm, NNReal.coe_one, one_mul] using numberMap_sub_norm_le P Q

theorem numberMap_continuous : Continuous numberMap := numberMap_lipschitz.continuous

end Froehlich.Fiber
