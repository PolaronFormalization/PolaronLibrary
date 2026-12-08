# Mathematical sources and conventions

PolaronLibrary contains general operator and quantum-field mathematics in
`MathPhys`, and the concrete Fröhlich model in `Froehlich`. Its definitions
and proof arguments draw on the following formalization projects and the
pinned Mathlib dependency recorded in [lake-manifest.json](lake-manifest.json).

## Reference revisions and license

| Reference project | Recorded revision |
| --- | --- |
| [The Fröhlich Hamiltonian](https://github.com/PolaronFormalization/The-Froehlich-Hamiltonian) | [`d9bc5305084d8ed4c0fbf507d6d44620e36629a9`](https://github.com/PolaronFormalization/The-Froehlich-Hamiltonian/tree/d9bc5305084d8ed4c0fbf507d6d44620e36629a9) |
| [Absence of eigenvalues at weak coupling](https://github.com/PolaronFormalization/Absence-of-eigenvalues-at-weak-coupling) | [`3108f80264a36b5b5ca04bb0beb1db113b9ecbe6`](https://github.com/PolaronFormalization/Absence-of-eigenvalues-at-weak-coupling/tree/3108f80264a36b5b5ca04bb0beb1db113b9ecbe6) |

[verification/references.json](verification/references.json) records these
revisions and SHA-256 digests of the selected reference files. It also records
which `GW/` sources are identical in the two references.

The **Apache-2.0** license from the second repository is preserved in
[LICENSE](LICENSE). The released library builds from its own sources and
the pinned Mathlib packages.

## General mathematics

Paths beginning with `GW/` below refer to the recorded reference projects.
Paths in the first column are relative to `MathPhys/Analysis`.

| Library area | Mathematical content | Reference arguments |
| --- | --- | --- |
| `Operators/Adjoint`, `SelfAdjoint`, `Inverse`, `Shift`, `Resolvent`, `Unitary` | Partially defined operators, adjoints, self-adjointness, bounded resolvents and unitary conjugation of complete graphs. | `GW/Operators/Adjoints.lean`, `InverseOperator.lean`, `SelfadjointCriterion.lean`, `ResolventAlgebra.lean`. |
| `Operators/Nonreal*`, `Perturbation`, `RelativeResolvent`, `KatoRellich` | Nonreal inverses and self-adjoint relatively bounded perturbations on the operator domain. | `GW/Operators/KatoRellich.lean`. |
| `Operators/Core*`, `SymmetricClosure` | Graph approximation, core transport and closed symmetric operators. | `GW/Operators/CoreInterface.lean`, `ClosureCore.lean`; Mathlib's `HasCore`. |
| `Forms/Polarization`, `Riesz`, `Coercive*`, `AssociatedOperator`, `Representation` | Sesquilinear forms, coercive inverses and the exact form-to-operator representation. | `GW/Operators/Polarization.lean`, `CoerciveBounded.lean`, `FormRepresentation.lean`. |
| `Forms/OperatorDomain`, `OperatorCompletion`, `Canonical`, `ScalarShift`, `Semibounded` | Canonical energy completion and recovery of a semibounded self-adjoint operator from its form. | `GW/Operators/CanonicalForm.lean`. |
| `Forms/UniformLimit`, `TailApproximation`, `Comparison` | Bounded-form limits, inherited relative bounds, uniqueness and resolvent comparison. | `GW/Operators/UniformFormLimit.lean` and the cutoff-form estimates in `GW/Gross/`. |
| `Measure/L2`, `Multiplier*`, `Spaces/Weighted*` | L² representatives, maximal multiplier domains, weighted Hilbert spaces and normalized energy coordinates. | `GW/Analysis/L2Quotient.lean`, `RealMultiplier.lean`; `GW/Spaces/WeightedL2.lean`, `WeightedCarrier.lean`. |
| `Measure/Product*`, `RectangleDensity`, `Fourier/*` | Iterated/product L² isometries, physical Fourier transform, modulation and measurable shears. | `GW/Fock/FockAmplification.lean`; `GW/Analysis/Fourier.lean`. |
| `Measure/Dominated`, `MultiplierContinuity`, `Spaces/HilbertSum*` | Dominated convergence for L² maps, Hilbert sums and operator families. | `GW/Analysis/L2Domination.lean`, `SeriesDomination.lean`. |
| `Spectral/*`, `Operators/Schur`, `Forms/Schur` | Spectra, eigenvalues, lower bounds, unitary invariance and bounded Schur elimination. | The absence project's `Froehlich/Nodes/DF01.lean` and Schur arguments. |

## Fock and particle-field mathematics

Paths in the first column are relative to `MathPhys/QFT`.

| Library area | Mathematical content | Reference arguments |
| --- | --- | --- |
| `Fock/Configuration`, `Sectors`, `Permutation`, `Symmetrization`, `Basic`, `Vacuum` | Scalar vacuum, symmetric L² sectors, normalized permutation average and the Hilbert direct sum. | `GW/Fock/Sectors.lean`, `Coordinates.lean`, `Symmetrization.lean`. |
| `Fock/Creation`, `Operators`, `Adjoints`, `NumberRoot`, `Field` | Adjacent-sector creation and annihilation, their maximal domains and the field on the number-root domain. | `GW/Fock/CreationSymmetrization.lean`, `FockFieldDefinition.lean`, `FockAdjoints.lean`. |
| `Fock/Number*`, `Momentum*`, `SecondQuantization*`, `SupportCutoff*` | Number, total momentum and second-quantized multipliers, including exact graph domains and cutoffs. | `GW/Fock/Number.lean`, `NumberCore.lean`; the absence project's energy-sector constructions. |
| `Fock/Tensor*`, `Exponential*`, `Weyl*` | Exponential-vector density, Weyl unitaries, continuity and number/momentum covariance. | `GW/Fock/FockExponential.lean`, `FockExponentialTotality.lean`, `FockWeyl.lean`, `FockWeylLipschitz.lean`, `FockNumberConjugation.lean`, `FockFieldConjugation.lean`. |
| `Fock/FieldCutoff`, `FieldSelfAdjoint`, `FieldCore`, `CCR*` | Essential self-adjointness, field cores, weak CCR on the number-root domain and operator CCR on the number domain. | `GW/Fock/FockFieldSelfadjoint.lean`; the absence project's creation norm identity. |
| `Fock/Convolution*`, `FieldSquare*`, `Dressing*` | Singular-annihilation limits, double-field estimates and Weyl energy identities. | `GW/Gross/MainSingularAnnihilationLimit.lean`, `MainDressedSmall.lean` and related Gross estimates. |
| `ParticleField/Phase`, `Field`, `Energy*`, `Momentum/*`, `LLP*`, `MomentumShift`, `Weyl*` | Physical particle-field spaces, momentum and position actions, free form domains, momentum shear and Weyl covariance. | `GW/Fock/FockGeneralizedBounds.lean`, `FockFiberWeyl.lean`; `GW/Analysis/BridgePhaseDerivative.lean`; `GW/Operators/BasicFree.lean`. |

## Fröhlich model

Paths in the first column are relative to `Froehlich`.

| Library area | Mathematical content | Reference arguments |
| --- | --- | --- |
| `FormFactor/*`, `Gross/Coefficient`, `Integrability`, `Momentum` | Singular coefficient, cutoff L² functions, radial tail integrals and Gross dressing coefficients. | `GW/Model/Coefficient.lean`, `ModelFrohlichEstimates.lean`; the absence project's `FB01` form-factor and Lieb–Yamazaki estimates. |
| `Fiber/Symbol`, `Weights`, `Energy*`, `Kinetic`, `Free` | Free symbol `‖Σkᵢ − P‖² + n`, weighted form domain and maximal free operator graph. | The absence project's `EN01`, `EN02Number`, `FB01KineticDomain`, `FB01KineticAssembly`, `FD02FreeForm`. |
| `Fiber/Interaction`, `Form`, `Hamiltonian`, `Cutoff*`, `Splitting` | Cutoff fields, ultraviolet form limit, low/high commutator identity, self-adjoint Hamiltonian and norm-resolvent convergence. | The absence project's `FB01` decomposition and tail bounds; `GW/Gross/MainUvForm.lean`, `MainUniformFormBound.lean`, `MainFormH.lean`. |
| `Full/Interaction`, `Form`, `Hamiltonian`, `Cutoff*`, `Position/*` | Independently defined full forms, position and momentum Hamiltonians, exact operator domains and cutoff convergence. | `GW/Gross/MainUvForm.lean`, `MainUniformFormBound.lean`, `MainFormH.lean`. |
| `DirectIntegral/*`, `Decomposition/*` | Integration of the fiber forms and operators over total momentum, and exact free, field and Hamiltonian LLP identities. | The uniform fiber estimates above and the full-space form specifications in `GW/Gross/`. |
| `Fiber/Weyl*`, `DirectIntegral/Weyl`, `Full/Position/Weyl` | General Weyl transformations of fiber and full energy domains, with norm and continuity estimates. | `GW/Fock/FockFiberWeyl.lean` and the Weyl energy arguments in `GW/Gross/`. |
| `Gross/*`, `Fiber/Gross/*`, `DirectIntegral/Gross/*`, `Full/Gross/*` | Dressed operators, coefficient cancellation, relative bounds, free dressed domains, inverse-Gross interacting domains and cores. | `GW/Gross/MainTails.lean`, `MainDressedSmall.lean`, `MainGrossConvergence.lean`, `MainDomain.lean`. |
| `Coupling/*`, `Fiber/Reflection*`, `Conjugation*` | Signed-coupling normalization, parity, momentum reflection and scalar conjugation. | The absence project's `GW05` convention and `SY01` symmetry arguments. |

## Current conventions

- The concrete bosonic Fock space uses one-particle momentum space `ℝ³`,
  symmetric L² sectors and a scalar vacuum sector. Its canonical carrier
  names are `Fock.Momentum`, `Fock.OneParticleSpace` and `Fock.Space`;
  the particle-field carrier is `ParticleField.Space`.
- The canonical coupling is `α : ℝ≥0`, with coefficient
  `v_α(k) = √α / ‖k‖`. Its point value at `k = 0` is zero. Ultraviolet
  cutoffs use closed balls `‖k‖ ≤ Λ`.
- Inner products and sesquilinear forms are conjugate-linear in their first
  argument and linear in their second argument.
- The physical Fourier normalization is `(2π)^(-3/2)` with phase
  `exp(-i p·x)`. Position-dependent smearing has phase `exp(-i k·x)`.
- Unitary conjugation means `U A U⁻¹` and transports the complete operator
  graph and domain.
- The full Hamiltonian uses electron momentum `p`; the fiber Hamiltonian
  uses fixed total momentum `P`. The LLP map in momentum coordinates is
  the measure-preserving shear `p = P − Σkᵢ`.
- The signed coefficient `g/‖k‖` corresponds to `α = g²`, with the proved
  parity relation accounting for the sign of `g`.

## Mathematical identifications

The following equalities connect useful descriptions of the same model:

| Theorem | Identification |
| --- | --- |
| `Fiber.interaction_eq_splitForm` | The ultraviolet cutoff limit equals the low/high commutator form. |
| `Fiber.form_eq_splitForm` | The total fiber form equals the closed form supplied by the commutator bounds. |
| `Full.hamiltonian_eq_fourier` | The full momentum and position Hamiltonians are Fourier conjugates. |
| `Decomposition.llp_hamiltonian` | The full momentum Hamiltonian is conjugate to the direct integral of the fiber Hamiltonians. |

The full cutoff estimates use the proved free and cutoff LLP identities to
transfer uniform fiber bounds. The full and fiber interacting forms each
have their own cutoff-limit definition. Operator identifications include
the exact domains; the direct-integral domain requires one global L²
representative of the fiber action.

[REVIEW.md](REVIEW.md) gives the concrete definitions and theorem statements
for mathematical review. Sharp fractional-domain regularity and absence of
eigenvalues are paper-specific statements outside these two source layers.
