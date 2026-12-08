# Mathematical review guide

The main review endpoints are the two theorems named
`hamiltonian_graph_iff_field_limit` in
[Full/Characterization](Froehlich/Full/Characterization.lean) and
[Fiber/Characterization](Froehlich/Fiber/Characterization.lean).
They characterize the **entire operator graphs** using the free form and
ordinary cutoff fields. They include the physical input, the test domain,
the ultraviolet limit and a representing Hilbert-space output.

These statements make the definition inspectable. Their mathematical
faithfulness also depends on the coefficient, the physical energy embedding
and the field construction. This guide follows those dependencies to the
concrete L² spaces and normalized creation maps. The current build and axiom
audit are recorded separately in [VERIFICATION.md](VERIFICATION.md); the full
source index is [STRUCTURE.md](STRUCTURE.md).

## 1. The two primary definitions

The canonical full operator is in electron momentum. The canonical fiber
operator is at a fixed total momentum. Their definitions have the same shape:

```lean
-- Froehlich.Full
def hamiltonian (α : ℝ≥0) : Space →ₗ.[ℂ] Space :=
  (form α).associatedOperator

-- Froehlich.Fiber
def hamiltonian (α : ℝ≥0) (P : Fock.Momentum) : Fock.Space →ₗ.[ℂ] Fock.Space :=
  (form α P).associatedOperator
```

Here `Space` in the full file is `ParticleField.Space`. The notation
`→ₗ.[ℂ]` denotes a linear map with a specified submodule as domain. Both
`hamiltonian` definitions therefore specify an operator **and its domain**.

| Stage | Full electron-momentum construction | Fixed-total-momentum construction |
| --- | --- | --- |
| Free physical embedding and free form | [Momentum/Free](MathPhys/QFT/ParticleField/Momentum/Free.lean) | [Fiber/Energy](Froehlich/Fiber/Energy.lean) |
| Ordinary field on the energy domain | [Momentum/Field](MathPhys/QFT/ParticleField/Momentum/Field.lean) | [Fock/Field](MathPhys/QFT/Fock/Field.lean), [Fiber/Cutoff](Froehlich/Fiber/Cutoff.lean) |
| Cutoff family and ultraviolet limit | [Full/Interaction](Froehlich/Full/Interaction.lean) | [Fiber/Interaction](Froehlich/Fiber/Interaction.lean) |
| Closed free-plus-interaction form | [Full/Form](Froehlich/Full/Form.lean) | [Fiber/Form](Froehlich/Fiber/Form.lean) |
| Associated operator and its properties | [Full/Hamiltonian](Froehlich/Full/Hamiltonian.lean) | [Fiber/Hamiltonian](Froehlich/Fiber/Hamiltonian.lean) |
| Weak graph, including literal cutoff fields | [Full/Characterization](Froehlich/Full/Characterization.lean) | [Fiber/Characterization](Froehlich/Fiber/Characterization.lean) |

Neither primary Hamiltonian is defined as the unitary conjugate of the other.
The LLP equality is a separate theorem in
[Decomposition/Hamiltonian](Froehlich/Decomposition/Hamiltonian.lean).

## 2. State spaces, normalization and physical energy vectors

### The actual Hilbert spaces

`Fock.Momentum` is three-dimensional Euclidean space. The one-particle space
is `L²(ℝ³;ℂ)` with Lebesgue measure. `Fock.Configuration n` is `Fin n → Momentum`,
and `sectorMeasure n` is product Lebesgue measure. The vacuum sector is the
scalar field `ℂ`; positive sectors are the closed permutation-invariant
subspaces of the corresponding L² spaces. `Fock.Space := lp Sector 2` is their
Hilbert direct sum. There is no factorial factor in its norm.

The full Hilbert carrier is `L²(ℝ³; Fock.Space)`. Electron momentum `p`, total
momentum `P` and particle position `x` use the **same underlying Lean carrier**.
The definitions of embeddings and operators, together with the Fourier and
shear theorems, determine the representation. The physical interpretation is specified by those constructions and identities.

Review [Configuration](MathPhys/QFT/Fock/Configuration.lean),
[Sectors](MathPhys/QFT/Fock/Sectors.lean),
[Basic](MathPhys/QFT/Fock/Basic.lean), and
[particle-field space](MathPhys/QFT/ParticleField/Basic.lean). `Fock.norm_sq_eq_tsum` explicitly identifies
the direct-sum norm.

### Normalized coordinates are not physical wave functions

The constructions use a complete Hilbert space `EnergySpace` of normalized
energy coordinates and a continuous injective embedding `J` into the physical
Hilbert space. For an energy coordinate `u`, the physical vector is **`J u`**.
This distinction is essential in every field and form formula.

| Quantity | Full system | Fiber at `P` |
| --- | --- | --- |
| Free symbol | `‖p‖² + n` | `‖Σ kᵢ − P‖² + n` |
| Energy weight | `√(1 + ‖p‖² + n)` | `√(1 + ‖Σ kᵢ − P‖² + n)` |
| Physical embedding `J` | Multiplication by the reciprocal weight | Multiplication by the reciprocal weight |
| Physical free form domain | Range of `ParticleField.Momentum.energyEmbedding` | Range of `Froehlich.Fiber.energyEmbedding P` |

The fiber symbol equals `‖P − Σ kᵢ‖² + n`. The kinetic coefficient is one and
the phonon energy per particle is one in this convention.

The free form on normalized coordinates is

$$
q_0(u,v)=\langle u,v\rangle-\langle Ju,Jv\rangle.
$$

The reciprocal embedding makes this precisely the physical kinetic-plus-number
form; it does not define a zero operator by subtracting identical inner
products. The coordinate inner product and the embedded physical inner
product have different weights.

The review statements are:

- `ParticleField.Momentum.energyEmbedding_ae`, `freeForm_apply`,
  `freeForm_energy` and `freeHamiltonian_graph_iff` in
  [Free](MathPhys/QFT/ParticleField/Momentum/Free.lean) and
  [Domain](MathPhys/QFT/ParticleField/Momentum/Domain.lean).
- `Froehlich.Fiber.energyEmbedding_weighted_ae`, `energyDomain_iff` and
  `freeHamiltonian_graph_iff` in
  [EnergyDomain](Froehlich/Fiber/EnergyDomain.lean) and
  [Free](Froehlich/Fiber/Free.lean).
- `Froehlich.Fiber.energyDomain_iff_momentum` in
  [MomentumDomain](Froehlich/Fiber/MomentumDomain.lean), identifying the fiber
  form domain with the joint maximal number-root and field-momentum domain.

Both weighted domain characterizations require **one global Hilbert-space
output**. In the full case it is one `Space` vector, so it includes integration
over momentum and summation over sectors. In the fiber case it is one
`Fock.Space` vector, so it includes sector summability. Separate integrability
in each sector would be a weaker condition.

## 3. Coefficient and field operators

### Coupling, cutoff and Fourier convention

The canonical coupling is `α : ℝ≥0`, with

$$
v_\alpha(k)=\frac{\sqrt\alpha}{\lVert k\rVert},\qquad
v_{\alpha,\Lambda}(k)=\mathbf1_{\{\lVert k\rVert\leq\Lambda\}}v_\alpha(k).
$$

`formFactor_at_origin` records value zero at `k=0`. Cutoffs use closed balls;
the exact squared L² norm is `4 * π * α * max Λ 0`. The coefficient contains no further
normalization constant. Review [Basic](Froehlich/FormFactor/Basic.lean),
[Cutoff](Froehlich/FormFactor/Cutoff.lean) and
[Integrability](Froehlich/FormFactor/Integrability.lean), especially
`cutoffL2_ae` and `cutoffL2_norm_sq`.

The position-dependent smearing phase is `exp(-i k·x)`. The physical Fourier
transform has kernel `exp(-i p·x)` and normalization `(2π)^(-3/2)`.
`MathPhys.L2.physicalFourier_schwartz_ae` proves its integral realization on
Schwartz functions. These choices are visible in
[Phase](MathPhys/QFT/ParticleField/Phase.lean),
[particle-field smearing](MathPhys/QFT/ParticleField/Field.lean) and
[Physical Fourier](MathPhys/Analysis/Fourier/Physical.lean).

The inner product is conjugate-linear in its first argument. Creation is
linear in its coefficient; annihilation is conjugate-linear in its coefficient.

### Ordinary Fock creation and annihilation

The sector definition in [Creation](MathPhys/QFT/Fock/Creation.lean) is

$$
a_n^\dagger(f)\psi_n=\sqrt{n+1}\,S_{n+1}(f\otimes\psi_n),
\qquad a_n(f)=(a_n^\dagger(f))^*.
$$

`creationSector_coe`, `prepend_ae` and
`creationSector_pairing_integral` expose the symmetrization, inserted
coefficient and normalization. The scalar vacuum is included in these
statements. [Operators](MathPhys/QFT/Fock/Operators.lean) assembles the adjacent
sector maps into maximal creation and annihilation operators, with exact
square-summable-output domains. [Adjoints](MathPhys/QFT/Fock/Adjoints.lean)
proves their mutual adjoint relations.

`Fock.field f` is creation plus annihilation on `Fock.NumberRoot`, the actual
`D(N^(1/2))` domain. There is no `1/√2` factor. Its genuine graph closure is
`Fock.fieldClosure f`, proved self-adjoint in
[FieldSelfAdjoint](MathPhys/QFT/Fock/FieldSelfAdjoint.lean). This distinction
between the initial field and its closure is part of the interface.

### The full field in electron momentum

`ParticleField.Momentum.creation`, `annihilation` and `field` are bounded maps
**from energy coordinates to the physical full Hilbert space**. They are the
physical Fourier transforms of the position-dependent actions with coefficient
`exp(-i k·x) f(k)`. `field_apply` proves their sum, and `fieldForm_apply` proves

$$
b_f(u,v)=\langle Ju,\operatorname{field}(f)v\rangle.
$$

These definitions are in [Momentum/Field](MathPhys/QFT/ParticleField/Momentum/Field.lean).
They specify the action on the free form domain. They do not assert that this
bounded energy-domain action is a bounded operator on the ambient Hilbert
space, or define a maximal full-space field operator.

The action can also be audited entirely in momentum coordinates. Let
`S := ParticleField.momentumShift`. The theorem `momentumShift_ae` in
[MomentumShift](MathPhys/QFT/ParticleField/MomentumShift.lean) proves the literal
joint-sector shear

$$
(S\psi)_n(P,k)=\psi_n\!\left(P-\sum_jk_j,k\right)
\quad\text{almost everywhere}.
$$

[Momentum/Shift](MathPhys/QFT/ParticleField/Momentum/Shift.lean),
[Graph](MathPhys/QFT/ParticleField/Momentum/Graph.lean) and
[Sector](MathPhys/QFT/ParticleField/Momentum/Sector.lean) then give these exact
review endpoints:

| Declaration | What it specifies |
| --- | --- |
| `numberInput_ae` | The number-domain input has underlying physical vector `S (J u)` almost everywhere. |
| `creation_eq_iff` | A global full L² vector is the creation output exactly when its sheared values lie in the actual Fock creation graph. |
| `annihilation_eq_iff` | The corresponding exact statement for annihilation. |
| `field_eq_iff` | The complete global field output, using the initial Fock field graph. |
| `creation_shift_succ` | `(S (creation f u)) (P) (n+1)` equals `creationSector f n ((S (J u)) P n)` almost everywhere. |
| `annihilation_shift_apply` | The analogous adjacent-sector annihilation formula. |
| `creation_shift_pairing`, `annihilation_shift_pairing` | The integral pairings display `√(n+1)`, `f(k 0)` and the remaining `n` momentum coordinates. |
| `fieldForm_shift_integral` | The full pairing is the integral of the ordinary Fock field pairing after the shear. |

Together the literal shear and these operator/sector identities determine the
electron-momentum action, including its normalization and global output
condition. The displayed source theorems use the sheared coordinates and exact
integral pairings; the review does not substitute an informal distributional
operator formula for them.

## 4. Ultraviolet removal and the closed forms

The singular coefficient is not supplied to `Fock.field` as an assumed L²
vector. Only `cutoffL2 α Λ` enters the ordinary cutoff fields. In both
canonical namespaces the interaction is defined by

```lean
def interaction ... := (cutoffApproximation ...).limit.toForm
```

`MathPhys.FormApproximation` records a uniformly bounded Hermitian family and
a diagonal Cauchy estimate in the complete energy norm. Polarization yields
operator-norm Cauchy convergence of bounded forms.
[UniformLimit](MathPhys/Analysis/Forms/UniformLimit.lean) constructs `limit`
by completeness and proves `pairing_tendsto`, `limit_hermitian`,
`limit_diagonal_bound` and uniqueness. This is a **form limit**, not a claim
that the unbounded cutoff fields converge as ambient bounded operators.

The total forms use `EnergyForm.perturb`, from
[RelativeBound](MathPhys/Analysis/Forms/RelativeBound.lean):

$$
q_\alpha=q_0+b_\alpha,
\qquad
|b_\alpha(u,u)|\leq\tfrac12 q_0(u,u)+C_\alpha\lVert Ju\rVert^2.
$$

The actual constant is `Interaction.remainder α`. `form_apply` exposes the
sum; `form_embedding` exposes the unchanged physical embedding; `form_domain`
proves that the physical form domain is the full free form domain. The
coercive shift supplies the representation theorem and the common resolvent
parameter. It is removed in the associated-operator construction, so it does
not add an energy constant to the defined Hamiltonian.

### What is independent, and which estimates are shared

The full and fiber cutoff pairings and their limits are separately defined on
their respective physical energy spaces. The full Hamiltonian is not defined
from the direct integral or from an interacting LLP equality.

The full existence estimates reuse the position cutoff estimates. Those proofs
reuse exact free and cutoff LLP identities and uniform fiber estimates. This
is a dependency of the estimates used to prove existence, rather than a
hypothesis identifying the final interacting operators. The full momentum
field itself is defined by physical Fourier transport of the position field.
These facts should be retained when describing the construction's independence.

The auxiliary low/high commutator form remains useful for fiber estimates.
The following proved equalities in [Interaction](Froehlich/Fiber/Interaction.lean)
and [Form](Froehlich/Fiber/Form.lean) identify the ultraviolet limit with the explicit commutator form:

```lean
Froehlich.Fiber.interaction_eq_splitForm :
  interaction α P = Interaction.form (kineticEnergy P) α

Froehlich.Fiber.form_eq_splitForm :
  form α P = Interaction.closedForm (kineticEnergy P) α
```

The second equality identifies the entire coercive form. Applying
`associatedOperator` therefore gives equality of the associated operators,
including their complete domains.
[Splitting](Froehlich/Fiber/Splitting.lean) proves that any positive auxiliary
splitting radius gives the same singular interaction.

## 5. The associated operator and the principal graph statements

[AssociatedOperator](MathPhys/Analysis/Forms/AssociatedOperator.lean) constructs
the operator from the form's bounded resolvent. The definition of
`CoerciveForm.IsAssociatedWith` and the proof
`associatedOperator_isAssociatedWith` in
[Representation](MathPhys/Analysis/Forms/Representation.lean) give

```lean
(x, y) ∈ q.associatedOperator.graph ↔
  ∃ u : Q, q.embedding u = x ∧
    ∀ v : Q, q.form v u = ⟪q.embedding v, y⟫_ℂ
```

Self-adjointness, closedness and uniqueness are proved consequences. Thus a
short proof such as

```lean
(form α).associatedOperator_isSelfAdjoint
```

is an application of an already proved representation theorem. It does not
assume self-adjointness of the desired model.

The two model `hamiltonian_graph_iff_field_limit` statements instantiate this
criterion with the actual cutoff fields. For example, the fiber theorem is

```lean
(x, y) ∈ (hamiltonian α P).graph ↔
  ∃ u : EnergySpace P, energyEmbedding P u = x ∧
    ∀ v : EnergySpace P,
      Tendsto (fun Λ : ℝ => freeForm P v u +
        ⟪energyEmbedding P v,
          Fock.field (cutoffL2 α Λ) (numberInput P u)⟫_ℂ)
        atTop (𝓝 ⟪energyEmbedding P v, y⟫_ℂ)
```

The full theorem has the same pattern with `cutoffField α Λ u`, defined as
`ParticleField.Momentum.field (cutoffL2 α Λ) u`, and the full momentum embedding.
Both quantify over every energy-domain test vector, and the output `y` is an
actual Hilbert-space vector. These are exact graph equivalences, not merely
formal matrix-element identities on a small core.

The corresponding `hamiltonian_domain_iff_limit` theorems existentially quantify
the output. They provide a direct domain review before using the Gross or LLP
characterizations.

## 6. Position equivalence and the separate LLP theorem

### Position realization

The position form and its associated operator are defined in
[Full/Position](Froehlich/Full/Position/Hamiltonian.lean).
[Full/Fourier](Froehlich/Full/Fourier.lean) proves

```lean
Froehlich.Full.hamiltonian_eq_fourier :
  hamiltonian α = (Position.hamiltonian α).unitaryConj
    (MathPhys.L2.physicalFourier Fock.Momentum Fock.Space)
```

Here `A.unitaryConj U` means `U A U⁻¹`, including the domain. The theorem follows
from equality of free and cutoff forms under Fourier and uniqueness of the
ultraviolet limit. It identifies two independently defined associated
operators. `position_eq_fourier` states the inverse relation;
`cutoffHamiltonian_eq_fourier` gives the finite-cutoff relation; the resolvent
relations use the same common spectral parameter.

### LLP and the global action condition

The physical LLP unitary is multiplication by `exp(i x·Pf)` followed by physical
Fourier transform. Between electron and total momentum its realization is the
literal shear `ParticleField.momentumShift` described above.

[DirectIntegral](Froehlich/DirectIntegral/Hamiltonian.lean) constructs
`DirectIntegral.hamiltonian` from the norm-continuous, uniformly bounded fiber
resolvent field. Its graph is exactly the almost-everywhere family of fiber
graphs. [Decomposition/Hamiltonian](Froehlich/Decomposition/Hamiltonian.lean)
proves `Froehlich.Decomposition.llp_hamiltonian`,
`hamiltonian_graph_iff` and `hamiltonian_domain_iff` for the canonical full
momentum operator.

`DirectIntegral` contains the integrated mathematical objects, with names such
as `embedding`, `form`, `hamiltonian` and `resolvent`. `Decomposition` contains
the comparison theorems between representations. The integrated dressed forms
and operators are in [DirectIntegral/Gross/Form](Froehlich/DirectIntegral/Gross/Form.lean),
[Operator](Froehlich/DirectIntegral/Gross/Operator.lean) and
[Representation](Froehlich/DirectIntegral/Gross/Representation.lean).

The domain theorem requires

```lean
u ∈ (Full.hamiltonian α).domain ↔
  ∃ v : ParticleField.Space, ∀ᵐ P ∂volume,
    ((ParticleField.momentumShift u) P, v P) ∈
      (Fiber.hamiltonian α P).graph
```

The existential witness is **one global L² vector**. It supplies the
square-integrable representative of the fiber action. Almost-everywhere
membership in the fiber operator domains alone would omit this necessary
condition. The graph theorem also identifies the output, not just its domain.

## 7. Further foundation results

These declarations should be reviewed when using their stronger conclusions:

| Result | Main source and endpoints |
| --- | --- |
| Exact finite-cutoff operator sum and free domain | [Full/CutoffDomain](Froehlich/Full/CutoffDomain.lean), [Fiber/CutoffDomain](Froehlich/Fiber/CutoffDomain.lean): `cutoffHamiltonian_eq_sum`, `cutoffHamiltonian_domain_eq_free`, `cutoffHamiltonian_apply` |
| Norm-resolvent ultraviolet convergence | [Full/CutoffLimit](Froehlich/Full/CutoffLimit.lean), [Fiber/CutoffConvergence](Froehlich/Fiber/CutoffConvergence.lean): `cutoffResolvent_sub_norm_le`, `cutoffResolvent_tendsto` |
| Exact zero-coupling operator | [Full/Zero](Froehlich/Full/Zero.lean), [Fiber/Zero](Froehlich/Fiber/Zero.lean): `hamiltonian_zero` |
| Weyl covariance on complete form domains | [Fiber/Weyl](Froehlich/Fiber/Weyl.lean), [WeylBounds](Froehlich/Fiber/WeylBounds.lean), [WeylContinuity](Froehlich/Fiber/WeylContinuity.lean), [DirectIntegral/Weyl](Froehlich/DirectIntegral/Weyl.lean), [Full/Position/Weyl](Froehlich/Full/Position/Weyl.lean) |
| Gross conjugation and full interacting domain | [Full/Gross/Hamiltonian](Froehlich/Full/Gross/Hamiltonian.lean), [Fiber/Gross/Hamiltonian](Froehlich/Fiber/Gross/Hamiltonian.lean): `transform_hamiltonian`, `hamiltonian_domain`, `domain_eq`, `mem_domain_iff` |
| Explicit dressed fiber action and its free domain | [DressedGraph](Froehlich/Fiber/Gross/DressedGraph.lean), [DressedPairing](Froehlich/Fiber/Gross/DressedPairing.lean), [DressedOperator](Froehlich/Fiber/Gross/DressedOperator.lean) |
| Actual graph cores | [Full/Gross/Core](Froehlich/Full/Gross/Core.lean), [Fiber/Gross/Core](Froehlich/Fiber/Gross/Core.lean): `hamiltonian_hasCore_iff`, `interacting_hasCore` |
| Signed coupling `g` versus `α=g²` | [Coupling/Full](Froehlich/Coupling/Full.lean), [Coupling/Fiber](Froehlich/Coupling/Fiber.lean), [Coupling/Spectrum](Froehlich/Coupling/Spectrum.lean) |
| Reflection and real structure | [ReflectionOperator](Froehlich/Fiber/ReflectionOperator.lean), [ConjugationOperator](Froehlich/Fiber/ConjugationOperator.lean) |

The Gross coefficient is the negative high-momentum coefficient
`b(k) = -1_{‖k‖>K} vα(k)/(1+‖k‖²)`, and the fiber Gross unitary is `W(-b)`.
Its singular annihilation term is obtained by a proved cutoff limit on free
operator-domain coordinates. It is not smearing by an assumed L² coefficient.
The exact dressed formula, scalar shift and mixed-product order can be checked
in the three dressed-operator files above and
[Gross/Coefficient](Froehlich/Gross/Coefficient.lean).

The full Gross realization is Fourier transport of the position Gross
realization; its conjugation theorem concerns the full momentum Hamiltonian. Its domain statement uses
`ParticleField.Momentum.freeHamiltonian.domain`.

The free core is finite particle number **intersected with the maximal free
operator domain**. It retains the required momentum integrability. Its inverse
Gross image is a core for the singular interacting operator. The core API uses
Mathlib's `LinearPMap.HasCore`.

For signed coupling the comparison is identity for `g≥0` and phonon parity for
`g<0`. The comparison includes operator domains, resolvents, spectra and
eigenvalues. Reflection of momentum and scalar conjugation are separate
symmetries with separate theorems.

## 8. Scope and final review questions

The library supplies general analysis and QFT constructions and the canonical
Fröhlich foundations. The GW fractional/domain regularity conclusions and the
absence-of-eigenvalues argument belong to subsequent paper developments.
A real spectral infimum named `groundEnergy` by itself asserts neither a ground
state nor attainment of that infimum.

The fiber split-form identity and the position–momentum operator equivalence
concern the constructions in this library. Formal equivalence across every
carrier and declaration of the external paper repositories is not asserted.
Their mathematical source correspondence is recorded in [SOURCES.md](SOURCES.md).

For mathematical sign-off, the essential questions are:

1. Do the Hilbert spaces, sector normalization, coefficient, kinetic coefficient,
   Fourier convention and phase match the intended model?
2. Do the free weights describe the intended full and fiber form domains, with
   the physical vector consistently written as `J u`?
3. Do the actual cutoff field pairings and their normalized sector actions match
   the interaction convention?
4. Do the two complete weak-graph equivalences give the intended ultraviolet
   definition, without losing the global output condition?
5. Do the Fourier, LLP, Gross and signed-coupling theorems connect the intended
   representations, with exact domains?

The kernel build and exhaustive axiom audit answer whether the stated results
follow from the formal definitions under the recorded trust assumptions. The
questions above address whether those definitions and statements are the
mathematics intended for subsequent papers.
