# Source hierarchy and mathematical index

This index covers all 410 mathematical source files in the two base layers.
The two additional umbrella modules import every file in their layer.

`MathPhys` contains reusable mathematics and QFT constructions; `Froehlich`
specializes them to the canonical model. The general layer has no model imports.
File titles below come from their mathematical module docstrings.

The principal review endpoints are in [REVIEW.md](REVIEW.md).
Run `python3 scripts/update_index.py` after adding or renaming modules.

## Directory overview

| Directory | Mathematical files |
| --- | ---: |
| `MathPhys/Analysis/Forms` | 37 |
| `MathPhys/Analysis/Fourier` | 5 |
| `MathPhys/Analysis/Measure` | 31 |
| `MathPhys/Analysis/Operators` | 36 |
| `MathPhys/Analysis/Series` | 2 |
| `MathPhys/Analysis/Spaces` | 5 |
| `MathPhys/Analysis/Spectral` | 6 |
| `MathPhys/QFT/Fock` | 102 |
| `MathPhys/QFT/ParticleField` | 28 |
| `MathPhys/QFT/ParticleField/Momentum` | 9 |
| `Froehlich` | 1 |
| `Froehlich/Coupling` | 15 |
| `Froehlich/Decomposition` | 4 |
| `Froehlich/DirectIntegral` | 10 |
| `Froehlich/DirectIntegral/Gross` | 6 |
| `Froehlich/Fiber` | 34 |
| `Froehlich/Fiber/Gross` | 25 |
| `Froehlich/FormFactor` | 9 |
| `Froehlich/Full` | 10 |
| `Froehlich/Full/Gross` | 2 |
| `Froehlich/Full/Position` | 13 |
| `Froehlich/Full/Position/Gross` | 6 |
| `Froehlich/Gross` | 11 |
| `Froehlich/Interaction` | 3 |

## MathPhys/Analysis/Forms

| File | Mathematical content |
| --- | --- |
| [AssociatedOperator.lean](MathPhys/Analysis/Forms/AssociatedOperator.lean) | The operator associated with a coercive form |
| [Basic.lean](MathPhys/Analysis/Forms/Basic.lean) | Sesquilinear forms |
| [Bounded.lean](MathPhys/Analysis/Forms/Bounded.lean) | Bounded sesquilinear forms |
| [Canonical.lean](MathPhys/Analysis/Forms/Canonical.lean) | Canonical closed form of a nonnegative self-adjoint operator |
| [ChangeCoordinates.lean](MathPhys/Analysis/Forms/ChangeCoordinates.lean) | Pulling forms back along linear coordinates |
| [Coercive.lean](MathPhys/Analysis/Forms/Coercive.lean) | Coercive form data |
| [CoerciveInverse.lean](MathPhys/Analysis/Forms/CoerciveInverse.lean) | Inverting bounded coercive operators |
| [Comparison.lean](MathPhys/Analysis/Forms/Comparison.lean) | Comparing form resolvents |
| [Conjugation.lean](MathPhys/Analysis/Forms/Conjugation.lean) | Real structures and associated operator graphs |
| [Continuity.lean](MathPhys/Analysis/Forms/Continuity.lean) | Continuous dependence of form resolvents |
| [Cross.lean](MathPhys/Analysis/Forms/Cross.lean) | Hermitian cross forms |
| [CrossOperator.lean](MathPhys/Analysis/Forms/CrossOperator.lean) | Bounded operators representing cross forms |
| [DirectIntegralData.lean](MathPhys/Analysis/Forms/DirectIntegralData.lean) | Uniform measurable families of coercive forms |
| [DirectIntegralEmbedding.lean](MathPhys/Analysis/Forms/DirectIntegralEmbedding.lean) | Embeddings and coercivity under integration |
| [DirectIntegralForm.lean](MathPhys/Analysis/Forms/DirectIntegralForm.lean) | Integrating coercive forms |
| [DirectIntegralOperator.lean](MathPhys/Analysis/Forms/DirectIntegralOperator.lean) | Operators associated with integrated forms |
| [EnergyForm.lean](MathPhys/Analysis/Forms/EnergyForm.lean) | Nonnegative forms with their energy norm |
| [EnergyPerturbation.lean](MathPhys/Analysis/Forms/EnergyPerturbation.lean) | Identifying an energy-form perturbation with an operator sum |
| [EnergyResolvent.lean](MathPhys/Analysis/Forms/EnergyResolvent.lean) | The resolvent of a normalized energy form |
| [EnergyRestriction.lean](MathPhys/Analysis/Forms/EnergyRestriction.lean) | Energy-space maps on the associated operator domain |
| [EnergySpace.lean](MathPhys/Analysis/Forms/EnergySpace.lean) | The energy Hilbert space of a closed form |
| [Equivalence.lean](MathPhys/Analysis/Forms/Equivalence.lean) | Identifying independently constructed form operators |
| [OperatorCompletion.lean](MathPhys/Analysis/Forms/OperatorCompletion.lean) | Completion of the operator energy norm |
| [OperatorDomain.lean](MathPhys/Analysis/Forms/OperatorDomain.lean) | Energy norm on a nonnegative operator domain |
| [Polarization.lean](MathPhys/Analysis/Forms/Polarization.lean) | Polarization bounds |
| [RelativeBound.lean](MathPhys/Analysis/Forms/RelativeBound.lean) | Relatively bounded form perturbations |
| [Reparam.lean](MathPhys/Analysis/Forms/Reparam.lean) | Isometric changes of complete form coordinates |
| [Representation.lean](MathPhys/Analysis/Forms/Representation.lean) | Representation theorem for coercive forms |
| [Riesz.lean](MathPhys/Analysis/Forms/Riesz.lean) | Bounded representation of Hermitian forms |
| [ScalarShift.lean](MathPhys/Analysis/Forms/ScalarShift.lean) | Scalar shifts of closed forms and their operators |
| [Schur.lean](MathPhys/Analysis/Forms/Schur.lean) | Schur completion of the square |
| [Semibounded.lean](MathPhys/Analysis/Forms/Semibounded.lean) | Closed form of a semibounded self-adjoint operator |
| [Shift.lean](MathPhys/Analysis/Forms/Shift.lean) | Shifts of forms |
| [Solution.lean](MathPhys/Analysis/Forms/Solution.lean) | Solving the coercive form equation |
| [TailApproximation.lean](MathPhys/Analysis/Forms/TailApproximation.lean) | Constructing a form limit from tail estimates |
| [UniformLimit.lean](MathPhys/Analysis/Forms/UniformLimit.lean) | Uniform limits of Hermitian forms |
| [Unitary.lean](MathPhys/Analysis/Forms/Unitary.lean) | Unitary transport of forms |

## MathPhys/Analysis/Fourier

| File | Mathematical content |
| --- | --- |
| [Map.lean](MathPhys/Analysis/Fourier/Map.lean) | Fourier transform and bounded maps of the value space |
| [Modulation.lean](MathPhys/Analysis/Fourier/Modulation.lean) | Fourier modulation and translation |
| [Physical.lean](MathPhys/Analysis/Fourier/Physical.lean) | Fourier transform in the physical convention |
| [Product.lean](MathPhys/Analysis/Fourier/Product.lean) | Fourier transform with a spectator variable |
| [Shear.lean](MathPhys/Analysis/Fourier/Shear.lean) | Fourier transform of a spectator-dependent phase |

## MathPhys/Analysis/Measure

| File | Mathematical content |
| --- | --- |
| [Conjugation.lean](MathPhys/Analysis/Measure/Conjugation.lean) | Complex conjugation on scalar L² |
| [CutoffLimit.lean](MathPhys/Analysis/Measure/CutoffLimit.lean) | Strong convergence of measurable cutoffs along filters |
| [CutoffProjection.lean](MathPhys/Analysis/Measure/CutoffProjection.lean) | Measurable L² cutoffs as orthogonal projections |
| [Dilation.lean](MathPhys/Analysis/Measure/Dilation.lean) | Unitary dilations on L² |
| [Dominated.lean](MathPhys/Analysis/Measure/Dominated.lean) | Dominated convergence in L² |
| [Equivalence.lean](MathPhys/Analysis/Measure/Equivalence.lean) | Unitary pullback by measure-preserving equivalences |
| [IndicatorLimit.lean](MathPhys/Analysis/Measure/IndicatorLimit.lean) | Limits of L² indicators |
| [L2.lean](MathPhys/Analysis/Measure/L2.lean) | Bochner L² spaces |
| [L2Bounds.lean](MathPhys/Analysis/Measure/L2Bounds.lean) | Lifting pointwise relative bounds to L² |
| [Multiplier.lean](MathPhys/Analysis/Measure/Multiplier.lean) | Multiplication on L² |
| [MultiplierContinuity.lean](MathPhys/Analysis/Measure/MultiplierContinuity.lean) | Strong continuity of bounded multipliers |
| [MultiplierCutoff.lean](MathPhys/Analysis/Measure/MultiplierCutoff.lean) | Measurable cutoffs in L² |
| [Odd.lean](MathPhys/Analysis/Measure/Odd.lean) | Integration of odd complex functions |
| [OperatorField.lean](MathPhys/Analysis/Measure/OperatorField.lean) | Bounded operator fields on Bochner L² |
| [OperatorFieldBounds.lean](MathPhys/Analysis/Measure/OperatorFieldBounds.lean) | Uniform comparison of operator fields |
| [OperatorFieldEquiv.lean](MathPhys/Analysis/Measure/OperatorFieldEquiv.lean) | Invertible bounded operator fields |
| [Product.lean](MathPhys/Analysis/Measure/Product.lean) | The product L² unitary |
| [ProductAE.lean](MathPhys/Analysis/Measure/ProductAE.lean) | Almost-everywhere slices of the product unitary |
| [ProductIsometry.lean](MathPhys/Analysis/Measure/ProductIsometry.lean) | The Fubini isometry |
| [ProductSimple.lean](MathPhys/Analysis/Measure/ProductSimple.lean) | Simple functions on product L² spaces |
| [ProductSwap.lean](MathPhys/Analysis/Measure/ProductSwap.lean) | Interchanging L² variables |
| [Radial.lean](MathPhys/Analysis/Measure/Radial.lean) | Radial inverse powers |
| [RadialTail.lean](MathPhys/Analysis/Measure/RadialTail.lean) | Radial inverse fourth powers at infinity |
| [RectangleDensity.lean](MathPhys/Analysis/Measure/RectangleDensity.lean) | Density of finite rectangles in product L² |
| [ResolventWeight.lean](MathPhys/Analysis/Measure/ResolventWeight.lean) | Square-integrable resolvent weights in three dimensions |
| [Shear.lean](MathPhys/Analysis/Measure/Shear.lean) | Translation by a measurable spectator variable |
| [Tensor.lean](MathPhys/Analysis/Measure/Tensor.lean) | Simple tensors in L² |
| [TensorIndicator.lean](MathPhys/Analysis/Measure/TensorIndicator.lean) | Rectangle indicators as L² tensors |
| [TensorInner.lean](MathPhys/Analysis/Measure/TensorInner.lean) | Inner products of L² tensors |
| [UnitaryFamily.lean](MathPhys/Analysis/Measure/UnitaryFamily.lean) | Pointwise unitary families on L² |
| [WeightedTensor.lean](MathPhys/Analysis/Measure/WeightedTensor.lean) | A weighted tensor estimate |

## MathPhys/Analysis/Operators

| File | Mathematical content |
| --- | --- |
| [Adjoint.lean](MathPhys/Analysis/Operators/Adjoint.lean) | Adjoints of unbounded operators |
| [BlockShift.lean](MathPhys/Analysis/Operators/BlockShift.lean) | Maximal block shifts on Hilbert sums |
| [BlockShiftAdjoint.lean](MathPhys/Analysis/Operators/BlockShiftAdjoint.lean) | Exact adjoints of maximal block shifts |
| [Core.lean](MathPhys/Analysis/Operators/Core.lean) | Cores of partially defined operators |
| [CorePerturbation.lean](MathPhys/Analysis/Operators/CorePerturbation.lean) | Cores under relatively bounded perturbations |
| [CoreUnitary.lean](MathPhys/Analysis/Operators/CoreUnitary.lean) | Unitary transport of operator cores |
| [Diagonal.lean](MathPhys/Analysis/Operators/Diagonal.lean) | Real diagonal operators on Hilbert sums |
| [DiagonalCore.lean](MathPhys/Analysis/Operators/DiagonalCore.lean) | Self-adjointness and cores of diagonal operators |
| [DiagonalGraph.lean](MathPhys/Analysis/Operators/DiagonalGraph.lean) | Bounded coordinates for diagonal graphs |
| [DiagonalMap.lean](MathPhys/Analysis/Operators/DiagonalMap.lean) | Bounded diagonal maps on Hilbert sums |
| [DirectIntegral.lean](MathPhys/Analysis/Operators/DirectIntegral.lean) | Direct integrals constructed from bounded resolvents |
| [DirectSum.lean](MathPhys/Analysis/Operators/DirectSum.lean) | Maximal Hilbert direct sums of operators |
| [DomainLift.lean](MathPhys/Analysis/Operators/DomainLift.lean) | Bounded maps on complete embedded domains |
| [Inverse.lean](MathPhys/Analysis/Operators/Inverse.lean) | Unbounded inverses of bounded operators |
| [Invertibility.lean](MathPhys/Analysis/Operators/Invertibility.lean) | Bounded inverses from a self-adjoint lower norm bound |
| [KatoRellich.lean](MathPhys/Analysis/Operators/KatoRellich.lean) | The Kato–Rellich theorem |
| [LowerResolvent.lean](MathPhys/Analysis/Operators/LowerResolvent.lean) | Resolvents below a lower energy bound |
| [Multiplier.lean](MathPhys/Analysis/Operators/Multiplier.lean) | Real multiplication operators and their resolvents |
| [MultiplierCutoff.lean](MathPhys/Analysis/Operators/MultiplierCutoff.lean) | Bounded cutoffs of a real multiplier |
| [MultiplierSelfAdjoint.lean](MathPhys/Analysis/Operators/MultiplierSelfAdjoint.lean) | Self-adjointness of real multiplication |
| [MultiplierSubspace.lean](MathPhys/Analysis/Operators/MultiplierSubspace.lean) | Real multipliers on invariant closed subspaces |
| [NonrealBounds.lean](MathPhys/Analysis/Operators/NonrealBounds.lean) | Lower bounds for nonreal shifts |
| [NonrealRange.lean](MathPhys/Analysis/Operators/NonrealRange.lean) | Surjectivity of nonreal self-adjoint shifts |
| [NonrealResolvent.lean](MathPhys/Analysis/Operators/NonrealResolvent.lean) | Nonreal resolvents of self-adjoint operators |
| [Perturbation.lean](MathPhys/Analysis/Operators/Perturbation.lean) | Operators perturbed on a fixed domain |
| [RangeCriterion.lean](MathPhys/Analysis/Operators/RangeCriterion.lean) | The range criterion for self-adjointness |
| [RelativeResolvent.lean](MathPhys/Analysis/Operators/RelativeResolvent.lean) | Relative perturbations composed with an imaginary resolvent |
| [Resolvent.lean](MathPhys/Analysis/Operators/Resolvent.lean) | Resolvents of unbounded operators |
| [ScalarDiagonal.lean](MathPhys/Analysis/Operators/ScalarDiagonal.lean) | Bounded scalar multipliers on Hilbert sums |
| [Schur.lean](MathPhys/Analysis/Operators/Schur.lean) | Bounded block operators and Schur elimination |
| [SelfAdjoint.lean](MathPhys/Analysis/Operators/SelfAdjoint.lean) | Self-adjoint operators |
| [Shift.lean](MathPhys/Analysis/Operators/Shift.lean) | Scalar shifts of unbounded operators |
| [SymmetricClosure.lean](MathPhys/Analysis/Operators/SymmetricClosure.lean) | Symmetric closures and the deficiency criterion |
| [Truncation.lean](MathPhys/Analysis/Operators/Truncation.lean) | Truncations of Hilbert sums |
| [Unitary.lean](MathPhys/Analysis/Operators/Unitary.lean) | Unitary conjugation of unbounded operators |
| [UnitaryBounds.lean](MathPhys/Analysis/Operators/UnitaryBounds.lean) | Norm bounds under unitary conjugation |

## MathPhys/Analysis/Series

| File | Mathematical content |
| --- | --- |
| [Coefficient.lean](MathPhys/Analysis/Series/Coefficient.lean) | Uniqueness of norm-summable power-series coefficients |
| [WeightedFactorial.lean](MathPhys/Analysis/Series/WeightedFactorial.lean) | Polynomial weights in the exponential series |

## MathPhys/Analysis/Spaces

| File | Mathematical content |
| --- | --- |
| [HilbertSum.lean](MathPhys/Analysis/Spaces/HilbertSum.lean) | Continuity in Hilbert direct sums |
| [HilbertSumLimit.lean](MathPhys/Analysis/Spaces/HilbertSumLimit.lean) | Dominated limits in Hilbert direct sums |
| [WeightedEstimates.lean](MathPhys/Analysis/Spaces/WeightedEstimates.lean) | Elementary estimates for normalized weights |
| [WeightedL2.lean](MathPhys/Analysis/Spaces/WeightedL2.lean) | Complete weighted L² spaces |
| [WeightedSubspace.lean](MathPhys/Analysis/Spaces/WeightedSubspace.lean) | Reciprocal weights on invariant subspaces |

## MathPhys/Analysis/Spectral

| File | Mathematical content |
| --- | --- |
| [Basic.lean](MathPhys/Analysis/Spectral/Basic.lean) | Spectrum of a partially defined operator |
| [Eigenvalues.lean](MathPhys/Analysis/Spectral/Eigenvalues.lean) | Eigenvalues |
| [GroundEnergy.lean](MathPhys/Analysis/Spectral/GroundEnergy.lean) | Spectral infimum |
| [LowerBound.lean](MathPhys/Analysis/Spectral/LowerBound.lean) | A quadratic lower bound is a spectral lower bound |
| [SelfAdjoint.lean](MathPhys/Analysis/Spectral/SelfAdjoint.lean) | Reality of the self-adjoint spectrum |
| [Unitary.lean](MathPhys/Analysis/Spectral/Unitary.lean) | Spectral invariance under unitary changes of coordinates |

## MathPhys/QFT/Fock

| File | Mathematical content |
| --- | --- |
| [Adjoints.lean](MathPhys/QFT/Fock/Adjoints.lean) | The full creation and annihilation adjoints |
| [Basic.lean](MathPhys/QFT/Fock/Basic.lean) | Bosonic Fock space |
| [BoundedMultiplier.lean](MathPhys/QFT/Fock/BoundedMultiplier.lean) | Uniformly bounded Fock multipliers |
| [CCR.lean](MathPhys/QFT/Fock/CCR.lean) | Canonical commutation relations |
| [CCRCommutation.lean](MathPhys/QFT/Fock/CCRCommutation.lean) | Commutation of two creations or two annihilations |
| [CCRCore.lean](MathPhys/QFT/Fock/CCRCore.lean) | The canonical commutator on coherent test vectors |
| [Commutator.lean](MathPhys/QFT/Fock/Commutator.lean) | Weak field commutators with additive momentum symbols |
| [Configuration.lean](MathPhys/QFT/Fock/Configuration.lean) | Bosonic configurations |
| [Conjugation.lean](MathPhys/QFT/Fock/Conjugation.lean) | Scalar conjugation on bosonic Fock space |
| [ConjugationField.lean](MathPhys/QFT/Fock/ConjugationField.lean) | Conjugation covariance of the actual fields |
| [ConjugationNumber.lean](MathPhys/QFT/Fock/ConjugationNumber.lean) | Conjugation on number domains |
| [Convolution.lean](MathPhys/QFT/Fock/Convolution.lean) | The convolution quantity in the annihilation estimate |
| [ConvolutionApproximation.lean](MathPhys/QFT/Fock/ConvolutionApproximation.lean) | Coefficients approximated in convolution norm |
| [ConvolutionSector.lean](MathPhys/QFT/Fock/ConvolutionSector.lean) | Weighted creation estimates |
| [Coordinates.lean](MathPhys/QFT/Fock/Coordinates.lean) | Scalar vacuum and coordinate splitting |
| [Creation.lean](MathPhys/QFT/Fock/Creation.lean) | Creation and annihilation between particle sectors |
| [DressingBounds.lean](MathPhys/QFT/Fock/DressingBounds.lean) | Smallness of the dressed kinetic correction |
| [DressingForm.lean](MathPhys/QFT/Fock/DressingForm.lean) | Explicit forms after a coherent displacement |
| [EnergyCommutator.lean](MathPhys/QFT/Fock/EnergyCommutator.lean) | Identifying momentum forms with ordinary fields |
| [EnergyField.lean](MathPhys/QFT/Fock/EnergyField.lean) | Field operators on a kinetic energy domain |
| [EnergyFieldContinuity.lean](MathPhys/QFT/Fock/EnergyFieldContinuity.lean) | Continuous dependence of energy-domain fields |
| [EnergyFieldLinearity.lean](MathPhys/QFT/Fock/EnergyFieldLinearity.lean) | Dependence of energy forms on their coefficients |
| [Exponential.lean](MathPhys/QFT/Fock/Exponential.lean) | Exponential and coherent Fock vectors |
| [ExponentialCore.lean](MathPhys/QFT/Fock/ExponentialCore.lean) | Exponential cores for number powers |
| [ExponentialField.lean](MathPhys/QFT/Fock/ExponentialField.lean) | Coherent eigenvectors and field pairings |
| [ExponentialInner.lean](MathPhys/QFT/Fock/ExponentialInner.lean) | Inner products of exponential vectors |
| [ExponentialNumber.lean](MathPhys/QFT/Fock/ExponentialNumber.lean) | Number moments of exponential vectors |
| [ExponentialSector.lean](MathPhys/QFT/Fock/ExponentialSector.lean) | Creation and annihilation of exponential sectors |
| [ExponentialTotality.lean](MathPhys/QFT/Fock/ExponentialTotality.lean) | Totality of exponential vectors |
| [Field.lean](MathPhys/QFT/Fock/Field.lean) | Fields on the number-root domain |
| [FieldContinuity.lean](MathPhys/QFT/Fock/FieldContinuity.lean) | Field limits in complete number-root coordinates |
| [FieldCore.lean](MathPhys/QFT/Fock/FieldCore.lean) | Concrete cores of the self-adjoint field |
| [FieldCutoff.lean](MathPhys/QFT/Fock/FieldCutoff.lean) | The boundary term of a particle-cutoff field |
| [FieldNumberBounds.lean](MathPhys/QFT/Fock/FieldNumberBounds.lean) | Fields from the number domain to the number-root domain |
| [FieldScaling.lean](MathPhys/QFT/Fock/FieldScaling.lean) | Real scaling of energy-domain fields |
| [FieldSelfAdjoint.lean](MathPhys/QFT/Fock/FieldSelfAdjoint.lean) | Essential self-adjointness of the ordinary field |
| [FieldSquare.lean](MathPhys/QFT/Fock/FieldSquare.lean) | Products of fields on the number operator domain |
| [FieldSquareContinuity.lean](MathPhys/QFT/Fock/FieldSquareContinuity.lean) | Continuity of normalized field products |
| [FiniteParticle.lean](MathPhys/QFT/Fock/FiniteParticle.lean) | Finite-particle vectors and projections |
| [FormContinuity.lean](MathPhys/QFT/Fock/FormContinuity.lean) | Continuity of field and commutator forms in their coefficients |
| [KineticEnergy.lean](MathPhys/QFT/Fock/KineticEnergy.lean) | Kinetic energy and particle number |
| [Momentum.lean](MathPhys/QFT/Fock/Momentum.lean) | Sector momentum |
| [MomentumCutoff.lean](MathPhys/QFT/Fock/MomentumCutoff.lean) | Momentum multiplication on compactly supported smearing vectors |
| [MomentumForm.lean](MathPhys/QFT/Fock/MomentumForm.lean) | Momentum commutator forms |
| [Multiplier.lean](MathPhys/QFT/Fock/Multiplier.lean) | Symmetric multiplication in particle sectors |
| [Number.lean](MathPhys/QFT/Fock/Number.lean) | Number operator |
| [NumberCoordinates.lean](MathPhys/QFT/Fock/NumberCoordinates.lean) | Number-root coordinates and their exponential core |
| [NumberCutoff.lean](MathPhys/QFT/Fock/NumberCutoff.lean) | Number cutoffs in the exact graph domains |
| [NumberDomains.lean](MathPhys/QFT/Fock/NumberDomains.lean) | Shifted and unshifted number domains |
| [NumberEnergy.lean](MathPhys/QFT/Fock/NumberEnergy.lean) | Complete coordinates for the number form domain |
| [NumberGraph.lean](MathPhys/QFT/Fock/NumberGraph.lean) | Complete coordinates for the number operator domain |
| [NumberPairing.lean](MathPhys/QFT/Fock/NumberPairing.lean) | Number and field energy pairings |
| [NumberPower.lean](MathPhys/QFT/Fock/NumberPower.lean) | Powers of the number operator |
| [NumberReconstruction.lean](MathPhys/QFT/Fock/NumberReconstruction.lean) | Reconstruction of complete number-form coordinates |
| [NumberRoot.lean](MathPhys/QFT/Fock/NumberRoot.lean) | The square-root number domain |
| [NumberTranslation.lean](MathPhys/QFT/Fock/NumberTranslation.lean) | Translation covariance in normalized number coordinates |
| [Operators.lean](MathPhys/QFT/Fock/Operators.lean) | Creation and annihilation on Fock space |
| [Parity.lean](MathPhys/QFT/Fock/Parity.lean) | Phonon parity |
| [ParityField.lean](MathPhys/QFT/Fock/ParityField.lean) | Parity covariance of creation and annihilation |
| [ParityNumber.lean](MathPhys/QFT/Fock/ParityNumber.lean) | Parity on number domains |
| [Permutation.lean](MathPhys/QFT/Fock/Permutation.lean) | Permutations of bosonic configurations |
| [RealMultiplier.lean](MathPhys/QFT/Fock/RealMultiplier.lean) | Maximal real multiplication on Fock space |
| [Reflection.lean](MathPhys/QFT/Fock/Reflection.lean) | Reflection of all boson momenta |
| [ReflectionField.lean](MathPhys/QFT/Fock/ReflectionField.lean) | Reflection covariance of creation and annihilation |
| [ReflectionNumber.lean](MathPhys/QFT/Fock/ReflectionNumber.lean) | Reflection on number domains |
| [SecondQuantization.lean](MathPhys/QFT/Fock/SecondQuantization.lean) | Second quantization of real one-particle multipliers |
| [SecondQuantizationBounded.lean](MathPhys/QFT/Fock/SecondQuantizationBounded.lean) | Bounded one-particle observables on the number domain |
| [SecondQuantizationCutoff.lean](MathPhys/QFT/Fock/SecondQuantizationCutoff.lean) | Support cutoffs for additive observables |
| [SecondQuantizationExponential.lean](MathPhys/QFT/Fock/SecondQuantizationExponential.lean) | Additive observables on exponential vectors |
| [SectorOperator.lean](MathPhys/QFT/Fock/SectorOperator.lean) | Maximal real multiplication on bosonic sectors |
| [SectorRealization.lean](MathPhys/QFT/Fock/SectorRealization.lean) | Uniform realization of the bosonic sectors |
| [Sectors.lean](MathPhys/QFT/Fock/Sectors.lean) | Symmetric particle sectors |
| [SmearingContinuity.lean](MathPhys/QFT/Fock/SmearingContinuity.lean) | Norm continuity in field coefficients |
| [SupportCutoff.lean](MathPhys/QFT/Fock/SupportCutoff.lean) | Fock projections onto one-particle supports |
| [SupportCutoffGraph.lean](MathPhys/QFT/Fock/SupportCutoffGraph.lean) | Support cutoffs on maximal number and multiplier graphs |
| [SupportCutoffLimit.lean](MathPhys/QFT/Fock/SupportCutoffLimit.lean) | Strong and graph convergence of support cutoffs |
| [Symmetrization.lean](MathPhys/QFT/Fock/Symmetrization.lean) | Bosonic symmetrization |
| [Tensor.lean](MathPhys/QFT/Fock/Tensor.lean) | Finite products of one-particle wave functions |
| [TensorDensity.lean](MathPhys/QFT/Fock/TensorDensity.lean) | Density of bosonic product tensors |
| [TensorInsertion.lean](MathPhys/QFT/Fock/TensorInsertion.lean) | Inserting one factor into a symmetric tensor |
| [TensorPolarization.lean](MathPhys/QFT/Fock/TensorPolarization.lean) | Polarization of symmetric tensors |
| [TensorSplit.lean](MathPhys/QFT/Fock/TensorSplit.lean) | Splitting tensor coordinates |
| [TensorSymmetric.lean](MathPhys/QFT/Fock/TensorSymmetric.lean) | Symmetric multilinear tensors |
| [Translation.lean](MathPhys/QFT/Fock/Translation.lean) | Field translations |
| [TranslationField.lean](MathPhys/QFT/Fock/TranslationField.lean) | Translation covariance of fields |
| [Vacuum.lean](MathPhys/QFT/Fock/Vacuum.lean) | Vacuum vector |
| [Weyl.lean](MathPhys/QFT/Fock/Weyl.lean) | Bosonic Weyl unitaries |
| [WeylCoherent.lean](MathPhys/QFT/Fock/WeylCoherent.lean) | Weyl covariance on coherent vectors |
| [WeylContinuity.lean](MathPhys/QFT/Fock/WeylContinuity.lean) | Strong continuity of Weyl displacement |
| [WeylCore.lean](MathPhys/QFT/Fock/WeylCore.lean) | Weyl isometry on exponential vectors |
| [WeylDomain.lean](MathPhys/QFT/Fock/WeylDomain.lean) | Exact observable-domain invariance under Weyl displacement |
| [WeylEnergy.lean](MathPhys/QFT/Fock/WeylEnergy.lean) | Coherent displacement of a kinetic energy form |
| [WeylField.lean](MathPhys/QFT/Fock/WeylField.lean) | Weyl covariance of fields on the complete number-root domain |
| [WeylNumber.lean](MathPhys/QFT/Fock/WeylNumber.lean) | Weyl conjugation of the maximal number operator |
| [WeylNumberCore.lean](MathPhys/QFT/Fock/WeylNumberCore.lean) | Weyl number identity on exponential vectors |
| [WeylNumberRoot.lean](MathPhys/QFT/Fock/WeylNumberRoot.lean) | Weyl invariance of the entire number-root domain |
| [WeylRootBounds.lean](MathPhys/QFT/Fock/WeylRootBounds.lean) | Square-root number bounds under Weyl displacement |
| [WeylRootEnergy.lean](MathPhys/QFT/Fock/WeylRootEnergy.lean) | Exact Weyl transformation of number energy |
| [WeylSecondQuantization.lean](MathPhys/QFT/Fock/WeylSecondQuantization.lean) | Weyl covariance of maximal additive observables |
| [WeylSecondQuantizationBounded.lean](MathPhys/QFT/Fock/WeylSecondQuantizationBounded.lean) | Weyl covariance for bounded one-particle coefficients |
| [WeylSecondQuantizationCore.lean](MathPhys/QFT/Fock/WeylSecondQuantizationCore.lean) | Weyl conjugation of additive observables on exponentials |
| [WeylTranslation.lean](MathPhys/QFT/Fock/WeylTranslation.lean) | Translation covariance of Weyl displacement |

## MathPhys/QFT/ParticleField

| File | Mathematical content |
| --- | --- |
| [Basic.lean](MathPhys/QFT/ParticleField/Basic.lean) | Particle-field Hilbert spaces |
| [Coordinates.lean](MathPhys/QFT/ParticleField/Coordinates.lean) | Particle-field sector coordinates |
| [Core.lean](MathPhys/QFT/ParticleField/Core.lean) | A finite-sector core of the physical free Hamiltonian |
| [Energy.lean](MathPhys/QFT/ParticleField/Energy.lean) | The physical free particle-field energy space |
| [EnergyAction.lean](MathPhys/QFT/ParticleField/EnergyAction.lean) | Physical momentum and number actions on the energy domain |
| [EnergyCoordinates.lean](MathPhys/QFT/ParticleField/EnergyCoordinates.lean) | Free energy in joint momentum coordinates |
| [EnergyDomain.lean](MathPhys/QFT/ParticleField/EnergyDomain.lean) | The exact physical free form domain |
| [EnergyField.lean](MathPhys/QFT/ParticleField/EnergyField.lean) | Position-dependent fields on the physical energy domain |
| [EnergyIdentity.lean](MathPhys/QFT/ParticleField/EnergyIdentity.lean) | The physical free energy norm identity |
| [EnergyInteraction.lean](MathPhys/QFT/ParticleField/EnergyInteraction.lean) | Physical field forms on the free energy domain |
| [EnergyLLPField.lean](MathPhys/QFT/ParticleField/EnergyLLPField.lean) | Physical energy-domain fields under LLP |
| [EnergyMultiplier.lean](MathPhys/QFT/ParticleField/EnergyMultiplier.lean) | Normalized free-energy multipliers |
| [EnergyNumber.lean](MathPhys/QFT/ParticleField/EnergyNumber.lean) | The physical square-root number action |
| [EnergyShifted.lean](MathPhys/QFT/ParticleField/EnergyShifted.lean) | Shifted number coordinates of physical energy vectors |
| [EnergySymbol.lean](MathPhys/QFT/ParticleField/EnergySymbol.lean) | Free particle-field energy weights |
| [Field.lean](MathPhys/QFT/ParticleField/Field.lean) | Position-dependent smearing of the field |
| [FieldScaling.lean](MathPhys/QFT/ParticleField/FieldScaling.lean) | Real scaling of physical field forms |
| [FiniteParticle.lean](MathPhys/QFT/ParticleField/FiniteParticle.lean) | Particle-number truncation in the full Hilbert space |
| [Free.lean](MathPhys/QFT/ParticleField/Free.lean) | The physical free particle-field Hamiltonian |
| [Gauge.lean](MathPhys/QFT/ParticleField/Gauge.lean) | Position-dependent field translation |
| [JointCoordinates.lean](MathPhys/QFT/ParticleField/JointCoordinates.lean) | Joint particle and boson momentum coordinates |
| [LLP.lean](MathPhys/QFT/ParticleField/LLP.lean) | Lee–Low–Pines transformation |
| [LLPMap.lean](MathPhys/QFT/ParticleField/LLPMap.lean) | Bounded coefficient maps under the LLP transformation |
| [MomentumShift.lean](MathPhys/QFT/ParticleField/MomentumShift.lean) | LLP as a momentum shear |
| [Parity.lean](MathPhys/QFT/ParticleField/Parity.lean) | Parity on the physical particle-field space |
| [Phase.lean](MathPhys/QFT/ParticleField/Phase.lean) | Particle-field phase |
| [Weyl.lean](MathPhys/QFT/ParticleField/Weyl.lean) | Position-dependent Weyl displacement |
| [WeylLLP.lean](MathPhys/QFT/ParticleField/WeylLLP.lean) | LLP transformation of position-dependent displacement |

## MathPhys/QFT/ParticleField/Momentum

| File | Mathematical content |
| --- | --- |
| [Core.lean](MathPhys/QFT/ParticleField/Momentum/Core.lean) | A finite-sector core of the momentum-space free Hamiltonian |
| [Domain.lean](MathPhys/QFT/ParticleField/Momentum/Domain.lean) | The free momentum-space form domain |
| [Field.lean](MathPhys/QFT/ParticleField/Momentum/Field.lean) | Creation, annihilation and fields in electron momentum |
| [Free.lean](MathPhys/QFT/ParticleField/Momentum/Free.lean) | Free particle-field energy in electron momentum |
| [Graph.lean](MathPhys/QFT/ParticleField/Momentum/Graph.lean) | Global momentum-space field outputs and pairings |
| [Parity.lean](MathPhys/QFT/ParticleField/Momentum/Parity.lean) | Phonon parity in electron momentum |
| [Scaling.lean](MathPhys/QFT/ParticleField/Momentum/Scaling.lean) | Real scaling of momentum-space field forms |
| [Sector.lean](MathPhys/QFT/ParticleField/Momentum/Sector.lean) | Normalized momentum-sector field actions |
| [Shift.lean](MathPhys/QFT/ParticleField/Momentum/Shift.lean) | Momentum fields under the joint momentum shear |

## Froehlich

| File | Mathematical content |
| --- | --- |
| [Coupling.lean](Froehlich/Coupling.lean) | Signed and nonnegative coupling conventions |

## Froehlich/Coupling

| File | Mathematical content |
| --- | --- |
| [Coefficient.lean](Froehlich/Coupling/Coefficient.lean) | Actual coefficients in the signed coupling convention |
| [Fiber.lean](Froehlich/Coupling/Fiber.lean) | Signed fiber Hamiltonians and their coupling equivalence |
| [FiberForm.lean](Froehlich/Coupling/FiberForm.lean) | Fiber forms with signed coupling |
| [FiberParity.lean](Froehlich/Coupling/FiberParity.lean) | Parity on fiber energy and interaction forms |
| [Fourier.lean](Froehlich/Coupling/Fourier.lean) | Fourier equivalence for signed full Hamiltonians |
| [Full.lean](Froehlich/Coupling/Full.lean) | Signed full momentum Hamiltonians |
| [FullForm.lean](Froehlich/Coupling/FullForm.lean) | Full momentum forms with signed coupling |
| [FullParity.lean](Froehlich/Coupling/FullParity.lean) | Parity of the momentum ultraviolet limit |
| [Normalization.lean](Froehlich/Coupling/Normalization.lean) | Nonnegative and zero signed coupling |
| [Position.lean](Froehlich/Coupling/Position.lean) | Signed full physical Hamiltonians |
| [PositionForm.lean](Froehlich/Coupling/PositionForm.lean) | Physical full forms with signed coupling |
| [PositionParity.lean](Froehlich/Coupling/PositionParity.lean) | Parity of the physical ultraviolet limit |
| [PositionSpectrum.lean](Froehlich/Coupling/PositionSpectrum.lean) | Signed coupling in the position realization |
| [Sign.lean](Froehlich/Coupling/Sign.lean) | Signed form coefficients |
| [Spectrum.lean](Froehlich/Coupling/Spectrum.lean) | Spectral consequences of the signed coupling convention |

## Froehlich/Decomposition

| File | Mathematical content |
| --- | --- |
| [Cutoff.lean](Froehlich/Decomposition/Cutoff.lean) | LLP decomposition before removing the cutoff |
| [Field.lean](Froehlich/Decomposition/Field.lean) | Identifying the physical and fiber cutoff interactions |
| [Free.lean](Froehlich/Decomposition/Free.lean) | The free-energy LLP equivalence |
| [Hamiltonian.lean](Froehlich/Decomposition/Hamiltonian.lean) | Decomposition of the momentum-space Hamiltonian |

## Froehlich/DirectIntegral

| File | Mathematical content |
| --- | --- |
| [Cutoff.lean](Froehlich/DirectIntegral/Cutoff.lean) | Full cutoff operators in total momentum |
| [CutoffForm.lean](Froehlich/DirectIntegral/CutoffForm.lean) | Integrated ultraviolet cutoff forms |
| [CutoffLimit.lean](Froehlich/DirectIntegral/CutoffLimit.lean) | Uniform ultraviolet removal for the integrated forms |
| [Energy.lean](Froehlich/DirectIntegral/Energy.lean) | The global free energy form in total momentum |
| [Form.lean](Froehlich/DirectIntegral/Form.lean) | The integrated fiber energy form |
| [Free.lean](Froehlich/DirectIntegral/Free.lean) | The full free Hamiltonian and its LLP decomposition |
| [Hamiltonian.lean](Froehlich/DirectIntegral/Hamiltonian.lean) | The full Hamiltonian in total momentum coordinates |
| [Interaction.lean](Froehlich/DirectIntegral/Interaction.lean) | Uniform global interaction bounds |
| [ResolventLimit.lean](Froehlich/DirectIntegral/ResolventLimit.lean) | Ultraviolet convergence of the direct-integral resolvents |
| [Weyl.lean](Froehlich/DirectIntegral/Weyl.lean) | Integrated Weyl equivalence on fiber energy coordinates |

## Froehlich/DirectIntegral/Gross

| File | Mathematical content |
| --- | --- |
| [Core.lean](Froehlich/DirectIntegral/Gross/Core.lean) | Cores of the integrated dressed operator |
| [Form.lean](Froehlich/DirectIntegral/Gross/Form.lean) | Integrating the canonical Gross forms |
| [FormConjugation.lean](Froehlich/DirectIntegral/Gross/FormConjugation.lean) | Gross identity for the integrated form |
| [Operator.lean](Froehlich/DirectIntegral/Gross/Operator.lean) | The full dressed perturbation on the free graph domain |
| [Representation.lean](Froehlich/DirectIntegral/Gross/Representation.lean) | The integrated dressed form and the full free domain |
| [Transform.lean](Froehlich/DirectIntegral/Gross/Transform.lean) | Gross transport of integrated energy coordinates |

## Froehlich/Fiber

| File | Mathematical content |
| --- | --- |
| [ActionContinuity.lean](Froehlich/Fiber/ActionContinuity.lean) | Continuous fiber actions in common energy coordinates |
| [Characterization.lean](Froehlich/Fiber/Characterization.lean) | A cutoff characterization of the interacting Hamiltonian |
| [Conjugation.lean](Froehlich/Fiber/Conjugation.lean) | The real structure of the physical fiber forms |
| [ConjugationOperator.lean](Froehlich/Fiber/ConjugationOperator.lean) | Real fiber Hamiltonians and resolvents |
| [Continuity.lean](Froehlich/Fiber/Continuity.lean) | Norm continuity of the interacting fiber resolvent |
| [Core.lean](Froehlich/Fiber/Core.lean) | A finite-sector core for the free fiber Hamiltonian |
| [Cutoff.lean](Froehlich/Fiber/Cutoff.lean) | Cutoff interaction forms and the ultraviolet commutator |
| [CutoffBounds.lean](Froehlich/Fiber/CutoffBounds.lean) | Uniform relative bounds for cutoff fields |
| [CutoffContinuity.lean](Froehlich/Fiber/CutoffContinuity.lean) | Measurability of the cutoff resolvents |
| [CutoffConvergence.lean](Froehlich/Fiber/CutoffConvergence.lean) | Norm-resolvent convergence of the cutoff fibers |
| [CutoffDomain.lean](Froehlich/Fiber/CutoffDomain.lean) | The full operator domain of a cutoff fiber Hamiltonian |
| [CutoffHamiltonian.lean](Froehlich/Fiber/CutoffHamiltonian.lean) | Ultraviolet cutoff Hamiltonians |
| [CutoffLimit.lean](Froehlich/Fiber/CutoffLimit.lean) | Quantitative ultraviolet convergence |
| [CutoffTail.lean](Froehlich/Fiber/CutoffTail.lean) | Ultraviolet tail estimates on the fiber energy domain |
| [Energy.lean](Froehlich/Fiber/Energy.lean) | The complete fiber energy space |
| [EnergyDomain.lean](Froehlich/Fiber/EnergyDomain.lean) | The physical fiber form domain |
| [EnergyIdentity.lean](Froehlich/Fiber/EnergyIdentity.lean) | The physical free energy identity |
| [Form.lean](Froehlich/Fiber/Form.lean) | Total fiber form |
| [Free.lean](Froehlich/Fiber/Free.lean) | The free fiber Hamiltonian |
| [Hamiltonian.lean](Froehlich/Fiber/Hamiltonian.lean) | The interacting Fröhlich fiber Hamiltonian |
| [Interaction.lean](Froehlich/Fiber/Interaction.lean) | Fiber interaction as a limit of cutoff fields |
| [Kinetic.lean](Froehlich/Fiber/Kinetic.lean) | Momentum and number on the fiber energy domain |
| [MomentumDomain.lean](Froehlich/Fiber/MomentumDomain.lean) | The fiber form domain as a joint momentum domain |
| [Reflection.lean](Froehlich/Fiber/Reflection.lean) | Momentum reflection of the physical fiber forms |
| [ReflectionOperator.lean](Froehlich/Fiber/ReflectionOperator.lean) | Reflection symmetry of the fiber Hamiltonians |
| [Spectrum.lean](Froehlich/Fiber/Spectrum.lean) | Basic spectral bounds for the interacting fibers |
| [Splitting.lean](Froehlich/Fiber/Splitting.lean) | Independence of the auxiliary ultraviolet split |
| [Symbol.lean](Froehlich/Fiber/Symbol.lean) | Free fiber energy |
| [WeightContinuity.lean](Froehlich/Fiber/WeightContinuity.lean) | Momentum dependence of normalized fiber coefficients |
| [Weights.lean](Froehlich/Fiber/Weights.lean) | Fiber energy and graph weights |
| [Weyl.lean](Froehlich/Fiber/Weyl.lean) | Weyl displacement on the fiber energy domain |
| [WeylBounds.lean](Froehlich/Fiber/WeylBounds.lean) | Uniform bounds for Weyl energy transport |
| [WeylContinuity.lean](Froehlich/Fiber/WeylContinuity.lean) | Continuous Weyl transport in common fiber energy coordinates |
| [Zero.lean](Froehlich/Fiber/Zero.lean) | The fiber Hamiltonian at zero coupling |

## Froehlich/Fiber/Gross

| File | Mathematical content |
| --- | --- |
| [Admissible.lean](Froehlich/Fiber/Gross/Admissible.lean) | A fixed sufficiently large Gross cutoff |
| [Cancellation.lean](Froehlich/Fiber/Gross/Cancellation.lean) | Gross cancellation on the full fiber energy domain |
| [ConvolutionGraph.lean](Froehlich/Fiber/Gross/ConvolutionGraph.lean) | Annihilation on complete free graph coordinates |
| [ConvolutionLimit.lean](Froehlich/Fiber/Gross/ConvolutionLimit.lean) | Singular annihilation as a limit on the free graph domain |
| [ConvolutionSector.lean](Froehlich/Fiber/Gross/ConvolutionSector.lean) | The Frank–Schlein estimate in one fiber sector |
| [Core.lean](Froehlich/Fiber/Gross/Core.lean) | Operator cores in the Gross representation |
| [DressedBounds.lean](Froehlich/Fiber/Gross/DressedBounds.lean) | Small relative bounds for the dressed fiber interaction |
| [DressedGraph.lean](Froehlich/Fiber/Gross/DressedGraph.lean) | The explicit Gross perturbation on the free operator domain |
| [DressedOperator.lean](Froehlich/Fiber/Gross/DressedOperator.lean) | The dressed fiber operator has the full free domain |
| [DressedPairing.lean](Froehlich/Fiber/Gross/DressedPairing.lean) | The dressed form represents the explicit graph action |
| [FieldGraph.lean](Froehlich/Fiber/Gross/FieldGraph.lean) | Ordinary fields on complete free graph coordinates |
| [FormConjugation.lean](Froehlich/Fiber/Gross/FormConjugation.lean) | Identification of the Gross-transformed fiber form |
| [FormContinuity.lean](Froehlich/Fiber/Gross/FormContinuity.lean) | Measurable canonical dressed forms |
| [Graph.lean](Froehlich/Fiber/Gross/Graph.lean) | Complete coordinates for the free fiber operator domain |
| [GraphBounds.lean](Froehlich/Fiber/Gross/GraphBounds.lean) | Uniform equivalence of free and dressed graph norms |
| [GraphContinuity.lean](Froehlich/Fiber/Gross/GraphContinuity.lean) | Norm-continuous fields of dressed graph actions |
| [GraphWeights.lean](Froehlich/Fiber/Gross/GraphWeights.lean) | Uniform momentum continuity of free graph weights |
| [Hamiltonian.lean](Froehlich/Fiber/Gross/Hamiltonian.lean) | Gross representation of the Fröhlich fiber Hamiltonian |
| [MixedLimit.lean](Froehlich/Fiber/Gross/MixedLimit.lean) | The singular mixed pairing obtained from ultraviolet cutoffs |
| [MixedPairing.lean](Froehlich/Fiber/Gross/MixedPairing.lean) | Pairings of mixed graph actions |
| [MomentumGraph.lean](Froehlich/Fiber/Gross/MomentumGraph.lean) | Particle momentum on the complete free graph domain |
| [NumberGraph.lean](Froehlich/Fiber/Gross/NumberGraph.lean) | Number graph coordinates inside the free fiber domain |
| [Singular.lean](Froehlich/Fiber/Gross/Singular.lean) | The singular second-moment annihilation in Gross coordinates |
| [Transform.lean](Froehlich/Fiber/Gross/Transform.lean) | Gross displacement of the complete fiber energy space |
| [Unitary.lean](Froehlich/Fiber/Gross/Unitary.lean) | The fiber Gross unitary |

## Froehlich/FormFactor

| File | Mathematical content |
| --- | --- |
| [Basic.lean](Froehlich/FormFactor/Basic.lean) | Fröhlich form factor |
| [Conjugation.lean](Froehlich/FormFactor/Conjugation.lean) | Reality of the cutoff interaction coefficient |
| [Cutoff.lean](Froehlich/FormFactor/Cutoff.lean) | Ultraviolet cutoff |
| [Integrability.lean](Froehlich/FormFactor/Integrability.lean) | Square-integrable cutoff form factors |
| [Reflection.lean](Froehlich/FormFactor/Reflection.lean) | Reflection of the cutoff interaction coefficient |
| [Shell.lean](Froehlich/FormFactor/Shell.lean) | Vector coefficients on an ultraviolet shell |
| [ShellMomentum.lean](Froehlich/FormFactor/ShellMomentum.lean) | Momentum contraction of ultraviolet shells |
| [Tail.lean](Froehlich/FormFactor/Tail.lean) | Square-integrable ultraviolet tails |
| [TailVector.lean](Froehlich/FormFactor/TailVector.lean) | Vector coefficients for the ultraviolet commutator |

## Froehlich/Full

| File | Mathematical content |
| --- | --- |
| [Characterization.lean](Froehlich/Full/Characterization.lean) | Physical characterizations of the full Hamiltonian |
| [Cutoff.lean](Froehlich/Full/Cutoff.lean) | Full Hamiltonians with ultraviolet cutoff |
| [CutoffDomain.lean](Froehlich/Full/CutoffDomain.lean) | The full operator domain of the momentum-space cutoff Hamiltonian |
| [CutoffLimit.lean](Froehlich/Full/CutoffLimit.lean) | Norm-resolvent convergence in electron momentum |
| [Form.lean](Froehlich/Full/Form.lean) | Total full form in electron momentum |
| [Fourier.lean](Froehlich/Full/Fourier.lean) | Position and electron momentum representations |
| [Hamiltonian.lean](Froehlich/Full/Hamiltonian.lean) | Full Hamiltonian in electron momentum |
| [Interaction.lean](Froehlich/Full/Interaction.lean) | Full interaction in electron momentum |
| [Spectrum.lean](Froehlich/Full/Spectrum.lean) | Basic spectral bounds for the momentum-space Hamiltonian |
| [Zero.lean](Froehlich/Full/Zero.lean) | The momentum-space full Hamiltonian at zero coupling |

## Froehlich/Full/Gross

| File | Mathematical content |
| --- | --- |
| [Core.lean](Froehlich/Full/Gross/Core.lean) | Cores in electron momentum |
| [Hamiltonian.lean](Froehlich/Full/Gross/Hamiltonian.lean) | Gross transformation in electron momentum |

## Froehlich/Full/Position

| File | Mathematical content |
| --- | --- |
| [Approximation.lean](Froehlich/Full/Position/Approximation.lean) | The physical ultraviolet approximation |
| [Characterization.lean](Froehlich/Full/Position/Characterization.lean) | Physical characterizations of the full Hamiltonian |
| [Cutoff.lean](Froehlich/Full/Position/Cutoff.lean) | Full ultraviolet cutoff Hamiltonians |
| [CutoffDomain.lean](Froehlich/Full/Position/CutoffDomain.lean) | The full operator domain of the physical cutoff Hamiltonian |
| [CutoffLimit.lean](Froehlich/Full/Position/CutoffLimit.lean) | Full norm-resolvent convergence of the ultraviolet cutoffs |
| [Error.lean](Froehlich/Full/Position/Error.lean) | Uniform errors for the physical cutoff family |
| [Form.lean](Froehlich/Full/Position/Form.lean) | The physical full-space Fröhlich form |
| [FormFactor.lean](Froehlich/Full/Position/FormFactor.lean) | Position-dependent Fröhlich form factor |
| [Hamiltonian.lean](Froehlich/Full/Position/Hamiltonian.lean) | The full Fröhlich Hamiltonian in particle position |
| [Interaction.lean](Froehlich/Full/Position/Interaction.lean) | The physical full-space cutoff interaction |
| [Spectrum.lean](Froehlich/Full/Position/Spectrum.lean) | Basic spectral bounds for the physical Hamiltonian |
| [Weyl.lean](Froehlich/Full/Position/Weyl.lean) | The physical Weyl equivalence of full form domains |
| [Zero.lean](Froehlich/Full/Position/Zero.lean) | The physical full Hamiltonian at zero coupling |

## Froehlich/Full/Position/Gross

| File | Mathematical content |
| --- | --- |
| [Core.lean](Froehlich/Full/Position/Gross/Core.lean) | Cores of the physical dressed and interacting Hamiltonians |
| [Form.lean](Froehlich/Full/Position/Gross/Form.lean) | The explicit Gross form in physical coordinates |
| [FormConjugation.lean](Froehlich/Full/Position/Gross/FormConjugation.lean) | Gross conjugation of the independently defined physical form |
| [Hamiltonian.lean](Froehlich/Full/Position/Gross/Hamiltonian.lean) | The full Gross Hamiltonian and its exact operator domain |
| [Transform.lean](Froehlich/Full/Position/Gross/Transform.lean) | Gross transport of the entire physical form domain |
| [Unitary.lean](Froehlich/Full/Position/Gross/Unitary.lean) | The physical Gross unitary and its LLP representation |

## Froehlich/Gross

| File | Mathematical content |
| --- | --- |
| [Cancellation.lean](Froehlich/Gross/Cancellation.lean) | Vector cancellation of the finite dressing |
| [Centering.lean](Froehlich/Gross/Centering.lean) | Vanishing first moment of the dressing |
| [Coefficient.lean](Froehlich/Gross/Coefficient.lean) | Gross dressing coefficient |
| [Convolution.lean](Froehlich/Gross/Convolution.lean) | Uniform convolution estimates for Gross coefficients |
| [Cutoff.lean](Froehlich/Gross/Cutoff.lean) | Ultraviolet approximations of the Gross coefficient |
| [CutoffConvolution.lean](Froehlich/Gross/CutoffConvolution.lean) | Convolution convergence of the second Gross moment |
| [Energy.lean](Froehlich/Gross/Energy.lean) | The scalar energy in the Gross transformation |
| [EnergyLimit.lean](Froehlich/Gross/EnergyLimit.lean) | Convergence of the finite Gross energy shift |
| [Integrability.lean](Froehlich/Gross/Integrability.lean) | Gross dressing as a one-particle vector |
| [Momentum.lean](Froehlich/Gross/Momentum.lean) | First momentum moments of the Gross coefficient |
| [Singular.lean](Froehlich/Gross/Singular.lean) | The singular second moment of the dressing |

## Froehlich/Interaction

| File | Mathematical content |
| --- | --- |
| [Basic.lean](Froehlich/Interaction/Basic.lean) | Auxiliary commutator estimates for the singular interaction |
| [TailBound.lean](Froehlich/Interaction/TailBound.lean) | Uniform ultraviolet tail estimate |
| [Zero.lean](Froehlich/Interaction/Zero.lean) | Zero coupling |
