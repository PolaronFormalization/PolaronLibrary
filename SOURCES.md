# Mathematical provenance

This library adapts selected definitions and proof arguments from the two
read-only reference projects and develops additional general interfaces and
new proofs for the cleaned constructions.
The references were cloned at these exact revisions:

- [The-Froehlich-Hamiltonian — d9bc530](https://github.com/PolaronFormalization/The-Froehlich-Hamiltonian/tree/d9bc5305084d8ed4c0fbf507d6d44620e36629a9)
- [Absence-of-eigenvalues-at-weak-coupling — 3108f80](https://github.com/PolaronFormalization/Absence-of-eigenvalues-at-weak-coupling/tree/3108f80264a36b5b5ca04bb0beb1db113b9ecbe6)

The old repositories have not been edited. This library does not import them.
The initial source draft was recovered unchanged from the conversation's
starter archive before any changes were made.

[verification/references.json](verification/references.json) records the
full commit identifiers, the starter archive digest, and SHA-256 digests of
the selected reference files. The shared `GW/` files in that inventory were
checked to be byte-for-byte identical between the two recorded revisions.
The Apache-2.0 license from the second repository is preserved in [LICENSE](LICENSE).

## Source correspondence

All migrated modules have been renamed, reorganized, documented and adapted
to the new interfaces. This is a mathematical source map, not a proof of
whole-repository equivalence.

| Current mathematics | Reference source / change |
| --- | --- |
| Operators/Adjoint, SelfAdjoint | `GW/Operators/Adjoints.lean`, `GW/Conventions.lean`; reuse Mathlib's self-adjointness predicate, with an explicit equivalence theorem. |
| Operators/Inverse, Shift | Relevant parts of `GW/Operators/InverseOperator.lean` and `SelfadjointCriterion.lean`; use actual partially defined shifts and shortened namespaces. |
| Operators/Resolvent, Unitary | `GW/Operators/ResolventAlgebra.lean`; preserve full bounded two-sided inverse conditions; unitary conjugation generalized to distinct ambient spaces with orientation `U A U⁻¹`. |
| Spectral/Basic, Eigenvalues, GroundEnergy | `Froehlich/Nodes/DF01.lean`; extract model-independent concepts into `LinearPMap`. |
| Spectral/Unitary | Newly assembled general spectral/eigenvalue invariance proofs using the exact unitary and resolvent APIs. |
| Forms/Polarization, Riesz | `GW/Operators/Polarization.lean`; preserve the conjugate-linear first-slot convention. |
| Forms/CoerciveInverse | `GW/Operators/CoerciveBounded.lean`; bounded inverse via coercivity and orthogonal range. |
| Other Forms modules | Selected parts of `GW/Operators/FormRepresentation.lean`; separate coercive data, solution, energy space, operator construction and exact representation. |
| Forms/Unitary | New embedding-transport construction and graph-uniqueness proof, generalized to different ambient Hilbert spaces. |
| Forms/Equivalence | New identification theorem for separately defined forms with different complete energy coordinates. The proof compares both directions of the exact weak graphs and includes the operator domains. |
| Measure/L2 | `GW/Conventions.lean` and `GW/Analysis/L2Quotient.lean`, extending Mathlib's L² representation. |
| Fock/Configuration, Sectors, Basic, Vacuum | `GW/Fock/Sectors.lean`; preserve scalar vacuum, symmetric L² sectors and Hilbert direct-sum norm. |
| Fock/Permutation, Symmetrization | `GW/Fock/Coordinates.lean`, `GW/Fock/Symmetrization.lean`; normalized permutation average and its exact range. |
| Operators/Truncation, Diagonal, DiagonalCore | `GW/Fock/Sectors.lean`, `Number.lean`, `NumberCore.lean`; extract arbitrary Hilbert-sum results from the concrete Fock setting. |
| Fock/FiniteParticle, Number, NumberPower | Specializations of the general diagonal theory; real-power coefficient simplified using `Real.rpow_zero`. |
| Fock/Parity | Newly proved unitary involution on the canonical sectors and number-domain commutation. |
| ParticleField/Basic, Phase | `GW/Fock/Sectors.lean`, `GW/Analysis/BridgePhaseDerivative.lean`; preserve the negative plane-wave convention. |
| Fock/Momentum, Fiber/Symbol, Fiber/Weights | `Froehlich/Nodes/EN01.lean`; retain the symbol `‖Σ kᵢ - P‖² + n` and the corresponding weights. |
| FormFactor/Basic, Cutoff, Gross/Coefficient | `GW/Model/Coefficient.lean`; canonical nonnegative coupling, closed cutoff ball and negative dressing coefficient. |
| Measure/Radial, FormFactor/Integrability | New concise proofs using pinned Mathlib radial-power integration and ball volume; recover cutoff L² existence from `GW/Model/ModelFrohlichEstimates.lean` and strengthen its upper norm bound to an exact formula. |
| Full/FormFactor | The original position-dependent scalar coefficient with its negative phase convention. |
| Coupling/Coefficient, Sign, FiberForm, FullForm, Fiber, Full, Spectrum, Normalization | `Froehlich/Nodes/GW05.lean` supplies the convention. The new implementation proves the actual signed cutoff limit, constructs its associated operators, and proves parity/identity equivalence with exact domains, resolvents, spectra and eigenvalues. |
| Measure/Multiplier, Operators/Multiplier and its extensions | `GW/Analysis/L2Quotient.lean`, `GW/Analysis/RealMultiplier.lean`, and the range criterion from `GW/Operators/SelfadjointCriterion.lean`; maximal domains and the bounded multiplier interface are separated. |
| Spaces/WeightedL2, WeightedSubspace, WeightedEstimates | `GW/Spaces/WeightedL2.lean`, `WeightedCarrier.lean`; use complete normalized coordinates and bounded-Borel invariance for closed sector subspaces. |
| Operators/BlockShift, Fock/Coordinates, Creation, Operators, NumberRoot, Field | Adjacent-sector formulas and estimates from `GW/Fock/CreationSymmetrization.lean`, `FockFieldDefinition.lean`, and related Fock sources, reorganized through general block shifts and exact number-root-domain inputs. |
| Fock/Commutator, EnergyCommutator, EnergyField, MomentumForm | New proofs against the cleaned sector and energy-domain APIs; the mathematical momentum-commutator argument corresponds to the absence project's `FB01` low/high decomposition. No mixed momentum-number domain is silently required. |
| Forms/EnergyForm, RelativeBound, Bounded, Cross, CrossOperator, Continuity | New modular perturbation, comparison and continuity interfaces. They construct operators from concrete form data through the existing representation proof. |
| Forms/UniformLimit | The bounded-form Cauchy construction used in `GW/Operators/UniformFormLimit.lean`, extracted as a general `FormApproximation` interface with a directed index set, diagonal error, operator-norm limit, uniqueness and inherited bounds. |
| Measure/RadialTail, FormFactor/Tail, TailVector, Shell, ShellMomentum | New direct radial integration and coefficient proofs for the Lieb–Yamazaki tail; corresponding estimates occur in absence `FB01TailNorm`, `FB01FormFactors`, and `FB01LiebYamazaki`. |
| Fiber/Energy, Kinetic, EnergyIdentity | Absence `EN01`, `EN02Number`, `FB01KineticDomain`, `FB01KineticAssembly`; direct full-domain sector integration replaces the old bounded-core detour. |
| Fiber/EnergyDomain, Free, Zero | Exact physical weighted domain, a new reciprocal-adjoint proof of the free maximal graph, and associated-operator uniqueness at zero coupling. Same free symbol as absence `EN01Graph` and `FD02FreeForm`. |
| Fiber/Hamiltonian, Cutoff, CutoffLimit, Splitting, Characterization | Concrete singular commutator form construction, proof of its identification with the original cutoff fields, arbitrary split independence, and the complete ultraviolet-limit graph characterization. These are new definitions and proofs in the new interfaces, not imports of legacy constructors. |
| Fiber/WeightContinuity, ActionContinuity, Continuity | New uniform coefficient estimates and a continuous bounded representative of the shifted form; these prove norm continuity of the actual fiber resolvent. |
| Measure/OperatorField, Operators/DirectIntegral, Full/Fibered | New resolvent-based direct-integral construction. The measurability and uniform bound are proved for the model, and the graph/domain include global L² integrability of the action. |
| Measure/Dilation, Fourier/Physical | Generalize `GW/Analysis/Fourier.lean` to arbitrary finite-dimensional real inner-product spaces, retaining the physical `2π` normalization. |
| Measure/ProductSimple, ProductIsometry, IndicatorLimit, RectangleDensity, Product | Extract and reorganize the general iterated/product L² construction from `GW/Fock/FockAmplification.lean`: simple-function extension, finite-rectangle density, and a surjective linear isometry. |
| Measure/Dominated, ProductAE, ProductSwap | General dominated-convergence and product-space arguments, with new almost-everywhere slice interfaces and coordinate-swap formulas. The construction avoids assuming joint measurability of arbitrary nested L² representatives. |
| Fourier/Map, Modulation, Product, Shear; Measure/Shear | Generalize the Fourier modulation argument in `GW/Analysis/Fourier.lean` and add bounded-map naturality, partial Fourier on product L², and the measurable spectator-dependent Fourier–shear identity on the complete spaces. |
| Spaces/HilbertSum, Measure/MultiplierContinuity | Generalized dominated-convergence arguments corresponding to `GW/Analysis/SeriesDomination.lean` and `L2Domination.lean`. |
| Measure/UnitaryFamily, Fock/Translation, TranslationField, ParticleField/Gauge, Field, LLP | New strong-continuity, L² lifting, exact phase action and field-covariance proofs. They use the same negative physical smearing as `GW/Fock/FockGeneralizedBounds.lean`. |
| ParticleField/Coordinates, JointCoordinates, MomentumShift | New faithful joint-sector coordinate maps and proof that the actual LLP unitary, expressed in electron momentum, is the literal measure-preserving shear `p = P - Σkᵢ`. |
| ParticleField/EnergySymbol, EnergyMultiplier, Energy, EnergyAction, EnergyNumber, EnergyIdentity, EnergyDomain, Free | Independently construct the physical free form with weight `√(1+‖p‖²+n)`, its exact global weighted domain, and the maximal free graph. These preserve the physical free symbol and normalization of `GW/Operators/BasicFree.lean`. |
| Fock/NumberEnergy, NumberTranslation, SmearingContinuity; ParticleField/EnergyShifted, EnergyField, EnergyInteraction | New normalized number coordinates and actual position-dependent creation/annihilation actions. Their field form has the same negative-phase integral pairing as `uvFieldForm` in `GW/Gross/MainUvForm.lean` and its kernel in `GW/Fock/FockGeneralizedBounds.lean`. |
| Forms/DirectIntegralData, DirectIntegralEmbedding, DirectIntegralForm, DirectIntegralOperator; Full/FiberForm, FiberEnergyForm, CutoffFiberForm, FiberFormBounds, FiberFormLimit | New integration of the concrete forms and their embeddings, exact association with the independently assembled fiber operators, and global relative/ultraviolet bounds. |
| ParticleField/EnergyCoordinates, LLPMap, EnergyLLPField; Full/FreeLLP, FieldLLP | New full-domain intertwining proofs. The actual momentum shear identifies the independent free weights, and normalized field covariance identifies the physical cutoff pairing with its integrated fiber pairing. |
| Full/PositionInteraction, PositionError, PositionApproximation, PositionForm | Construct the limit of the literal physical cutoff forms by bounded-form completeness, following the mathematical specification in `GW/Gross/MainUvForm.lean`, `MainUniformFormBound.lean`, and `MainFormH.lean`. The new existence estimates reuse proved fiber bounds through LLP; equality of the separately defined limits follows from uniqueness. |
| Full/Hamiltonian, Cutoff | Canonical definitions as the associated operators of the physical singular and cutoff forms. Form equivalence proves their LLP decomposition, including complete graphs/domains, and identifies their genuine resolvents with the fiber resolvents. |
| Full/Characterization, Zero | Physical weak and ultraviolet-limit graph/domain descriptions, a literal cutoff-field integral graph, and zero-coupling equality with the independent maximal free operator. These expose the physical specification corresponding to `GW/Gross/MainFormH.lean` without legacy carrier imports. |
| Forms/Comparison, Fiber/CutoffHamiltonian, CutoffContinuity, CutoffConvergence | New common-shift perturbation and inverse comparison proofs give actual cutoff operators for every real cutoff and quantitative norm-resolvent convergence, uniform in momentum. |
| Measure/OperatorFieldBounds, Operators/UnitaryBounds, Full/CutoffLimit | The uniform fiber estimate is lifted to the genuine full cutoff resolvents in both total momentum and particle position, using the proved resolvent identification and preserving the bound under LLP. |

## Additional foundation constructions

The following additions complete the shared model foundations in the current
release. The proofs use the new carriers and domain APIs throughout.

| Current mathematics | Reference source / change |
| --- | --- |
| Forms/OperatorDomain, OperatorCompletion, Canonical, ScalarShift, Semibounded | Canonical energy completion argument in `GW/Operators/CanonicalForm.lean`, reorganized around Mathlib self-adjoint operators and exact recovery of the original operator. |
| Operators/NonrealBounds, NonrealRange, NonrealResolvent, Perturbation, RelativeResolvent, KatoRellich | `GW/Operators/KatoRellich.lean`; actual nonreal inverse construction, relative-resolvent factorization and self-adjointness on the full original domain. |
| Operators/Invertibility, LowerResolvent; Spectral/SelfAdjoint, LowerBound | New short consequences of the actual self-adjoint graph/range theory: bounded inverses from lower norm bounds, real-axis confinement, and resolvents below a quadratic lower bound. |
| Forms/EnergyRestriction, EnergyPerturbation; Fiber/CutoffDomain, Full/CutoffDomain | New common abstraction for bounded energy-space fields. It recovers the whole finite-cutoff free domain and literal operator-sum action corresponding to the cutoff conclusions in `GW/Gross/MainDomain.lean`. |
| Operators/BlockShiftAdjoint; Fock/Adjoints | Single-coordinate test argument from `GW/Fock/FockAdjoints.lean`, extracted for general maximal block shifts and then specialized to actual creation/annihilation. |
| Fock/Tensor*, Exponential*, WeylCore, Weyl, WeylContinuity | Exponential-vector construction and totality from `GW/Fock/FockExponential.lean`, `FockExponentialTotality.lean`, `FockWeyl.lean` and `FockWeylLipschitz.lean`, split into tensor density, totality, extension, group and continuity proofs. |
| Operators/SymmetricClosure; Fock/FieldCutoff, FieldSelfAdjoint, FieldCore | Prove the field essential self-adjointness conclusion of `GW/Fock/FockFieldSelfadjoint.lean` by a new short deficiency-vector argument: particle-cutoff boundary estimates and harmonic divergence, followed by the actual symmetric-closure range criterion. Exact weak graph/domain and finite-particle/exponential core characterizations are included. |
| Fock/NumberDomains, NumberGraph, ExponentialCore, WeylNumber*, WeylRoot*, WeylField | Actual number and number-root graph identities corresponding to `GW/Fock/FockNumberConjugation.lean` and `FockFieldConjugation.lean`; the new proof uses exponential graph cores and closed maximal operators. |
| Fock/RealMultiplier, SecondQuantization, MomentumCutoff, WeylSecondQuantization* | New maximal real-multiplier and second-quantization interface with literal Weyl graph identities. Bounded one-particle cutoffs and closed-graph limits preserve cancellations in total momentum. |
| Fock/SupportCutoff*, NumberCutoff; Measure/CutoffProjection, CutoffLimit | New exact configuration-indicator second quantization, contraction/projection identities and strong or graph convergence under almost-everywhere exhausting measurable cutoffs. |
| Fock/Convolution*, FieldNumberBounds, FieldSquare, FieldSquareContinuity | The singular-annihilation and double-field estimates of `GW/Gross/MainSingularAnnihilationLimit.lean`, `MainDressedSmall.lean` and adjacent sources, rebuilt on normalized graph coordinates with explicit operator-norm limits. |
| Gross/Coefficient, Integrability, Momentum, Convolution, Singular, Cutoff*, Energy*, Cancellation, Centering | The negative dressing specification in `GW/Model/Coefficient.lean` and estimates in `GW/Gross/MainTails.lean`, `MainDressedSmall.lean`, `MainGrossConvergence.lean`; the new common coefficient layer serves both physical and fiber constructions. |
| Fock/DressingForm, DressingBounds, WeylEnergy; Fiber/Gross/Transform, Cancellation, FormConjugation | New explicit abstract dressing form and actual Weyl energy identity. The concrete form conjugation follows by the fixed-dressing ultraviolet limit, using proved coefficient cancellation, rather than assuming the target identity. |
| Fiber/Gross/Graph*, Singular, MomentumGraph, FieldGraph, NumberGraph, Dressed*, Admissible, Hamiltonian | Actual dressed sum, singular action limit, form pairing, uniform Kato–Rellich estimates and exact free domain. They implement the mathematical Gross-domain foundation of `GW/Gross/MainDomain.lean` on the cleaned fiber carrier. |
| ParticleField/Weyl, WeylLLP; Fiber/Gross/Energy*, Full/Gross/Energy, FiberEnergy, Transform, Unitary | Literal position-dependent Weyl unitary and complete physical energy-domain transformation, with the proved LLP identification. Mathematical normalization agrees with `GW/Fock/FockFiberWeyl.lean`. |
| Full/Free; Full/Gross/FormField, Graph, GraphPairing, Form, FormConjugation, Hamiltonian | Integrate actual continuous dressed forms and graph maps with uniform constants. Prove the complete physical free domain, actual physical Gross form identity, interacting operator conjugation and full inverse-Gross domain formula. |
| Operators/Core, CoreUnitary, CorePerturbation; ParticleField/FiniteParticle, Core; Fiber/Core; Fiber/Gross/Core, Full/Gross/Core | Extend Mathlib’s existing `HasCore` with graph approximation and transport arguments from `GW/Operators/CoreInterface.lean`, `ClosureCore.lean` and `GW/Gross/MainDomain.lean`, retaining actual domains and canonical finite-sector approximation. |
| Fock/CCRCore, CCR, CCRCommutation | The actual vacuum-sector calculation and proved Weyl covariance yield the weak CCR on the entire number-root domain, the creation norm identity corresponding to absence `FC06.smeared_creation_norm_identity`, and all three operator CCR identities on `D(N)` with explicit product domains. |
| Fock/ParityNumber, ParityField; ParticleField/Parity*; Coupling/*Parity | Actual `(-1)^n` covariance, including number-root coordinates and physical fields, used to prove the negative signed-coupling case. |
| Fock/Reflection*, Conjugation*; FormFactor/Reflection; Fiber/Reflection*, Conjugation* | The independent symmetries in absence `Froehlich/Nodes/SY01SectorMaps.lean`, `SY01Creation.lean`, `SY01Annihilation.lean`, `SY01FieldReflection.lean`, `SY01FieldConjugation.lean`, and `SY01Hamiltonian.lean`, implemented on literal sector wave functions and complete operator graphs. |
| Operators/Schur; Forms/Schur | General bounded block elimination, inverse/kernel identities and Hermitian completion of the square, extracting the algebra used by the absence paper's Schur argument. Its physical low/high-sector compression is a later paper specialization. |

## The full-space comparison boundary

The legacy `GW/Gross/MainFormH.lean` and the new `Full.hamiltonian` both
specify the full operator through the ultraviolet limit of physical field
forms on the free form domain. The new library proves the full free-energy
and domain transport, global cutoff-field covariance, equality of the
ultraviolet limits, and exact operator decomposition under the actual LLP
unitary. The direct-integral form and physical form have separate definitions.

The physical cutoff bounds and Cauchy estimates reuse the already proved
fiber estimates through the energy and field identities. Thus the physical
definition is independent, while the proof of its existence benefits from
the fiber analysis. No decomposition identity is assumed to construct the
physical operator.

The current library also proves the finite-cutoff equality with the complete
free operator domain, the literal operator-sum action there, the actual Gross
conjugation, and the inverse-Gross formula for the complete interacting domain.
Signed-coupling equivalence is proved for actual form-associated operators.

Formal equality across every legacy and new carrier is not claimed. Such a
comparison would need explicit carrier identifications and matching old
definitions. The remaining paper work consists of the GW fractional/domain
regularity conclusions and the absence-of-eigenvalues argument, including its
specialized compressed operators and estimates.

## Changes requiring attention in later migration

- The library uses Mathlib's `IsSelfAdjoint`, not the old custom conjunction.
  The density-and-adjoint equivalence is proved in the new library.
- The general conjugation convention is `U A U⁻¹`. The old
  `unitaryTransport U A` uses the inverse orientation. The current LLP, Gross and parity identities
  use this orientation consistently; future comparisons must select `U` or
  `U.symm` according to their mathematical formula.
- The canonical coupling is nonnegative `α`, with `√α` in the coefficient.
  The signed `g` convention remains a compatibility result, not a second model.
- Number powers retain the original value at the vacuum for all real exponents.
  Removing the piecewise exponent-zero clause is justified by `Real.rpow_zero`.
- Three-dimensional concrete Fock sectors are retained. Independence of the
  Fröhlich interaction does not imply a newly generalized arbitrary-measure
  Fock construction.

The mathematical review and compilation apply to the completed two base layers.
They do not claim completion of either paper migration or formal equivalence of
the entire old and new repositories.
