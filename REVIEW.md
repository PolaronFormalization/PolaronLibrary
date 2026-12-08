# Mathematical review guide

The two base layers contain actual definitions and proofs of the general
infrastructure and canonical model foundations. This guide focuses on the
small collection of mathematical choices and endpoint statements to inspect.
The build and axiom audit verify the proofs of those statements; the review
checks that the statements specify the intended mathematics.

All source links are relative to the repository. The complete file index is
[STRUCTURE.md](STRUCTURE.md), and recorded verification is [VERIFICATION.md](VERIFICATION.md).

## 1. Hilbert spaces and conventions

The one-particle space is `L²(ℝ³;ℂ)` with Lebesgue measure. The scalar vacuum is
`ℂ`; positive sectors are symmetric L² spaces; Fock space is their Hilbert sum,
with no factorial in the norm. Creation carries `√(n+1)`, and the initial field
on `D(N^(1/2))` is `φ(f)=a†(f)+a(f)`, without a `1/√2` factor. Creation and
annihilation themselves have maximal domains and are proved mutual adjoints.
The field is proved essentially self-adjoint on its stated initial domain;
`Fock.fieldClosure f` is its genuine graph closure, proved self-adjoint in
[FieldSelfAdjoint](MathPhys/QFT/Fock/FieldSelfAdjoint.lean). Its weak graph/domain
characterization is exact, and [FieldCore](MathPhys/QFT/Fock/FieldCore.lean) proves
finite-particle and exponential-vector cores.

[CCR](MathPhys/QFT/Fock/CCR.lean) proves, on the complete number-root domain,
`‖a†(f)u‖²=‖a(f)u‖²+‖f‖²‖u‖²` and the mixed weak commutation identity.
[CCRCommutation](MathPhys/QFT/Fock/CCRCommutation.lean) proves all three operator
commutation relations on `D(N)`, with actual witnesses for both product domains.

The inner product is conjugate-linear in its first argument. Throughout the
library `A.unitaryConj U` means `U A U⁻¹`, including the transformed domain.
The physical Fourier transform has normalization `(2π)^(-3/2)` and kernel
`exp(-i P·x)`.

| Review point | Source |
| --- | --- |
| Actual sectors and Fock carrier | [Sectors](MathPhys/QFT/Fock/Sectors.lean), [Basic](MathPhys/QFT/Fock/Basic.lean) |
| Maximal creation/annihilation and their adjoints | [Operators](MathPhys/QFT/Fock/Operators.lean), [Adjoints](MathPhys/QFT/Fock/Adjoints.lean) |
| Initial field and number bounds | [Field](MathPhys/QFT/Fock/Field.lean), [NumberRoot](MathPhys/QFT/Fock/NumberRoot.lean) |
| Unitary-conjugation orientation | [Unitary](MathPhys/Analysis/Operators/Unitary.lean) |
| Fourier convention | [Physical](MathPhys/Analysis/Fourier/Physical.lean) |

The Fock construction is concrete in three dimensions. Its independence from
the Fröhlich interaction does not assert a newly generalized Fock functor for
all one-particle Hilbert spaces.

## 2. Forms and their associated operators

`CoerciveForm Q H` separates complete energy coordinates `Q` from physical
vectors in `H`. Its embedding `J` is continuous, injective and dense, and a real
shift of the Hermitian form is bounded above and below by positive multiples
of the squared energy norm.

The construction proves the full graph formula

```lean
(x, y) ∈ q.associatedOperator.graph ↔
  ∃ u : Q, q.embedding u = x ∧
    ∀ v : Q, q.form v u = ⟪q.embedding v, y⟫_ℂ
```

Thus neither the operator nor self-adjointness is supplied as a premise to a
model construction. [Representation](MathPhys/Analysis/Forms/Representation.lean)
proves self-adjointness and uniqueness. [Equivalence](MathPhys/Analysis/Forms/Equivalence.lean)
identifies independently constructed forms under actual changes of energy
coordinates, including the entire operator domain.

The converse construction is in [Canonical](MathPhys/Analysis/Forms/Canonical.lean)
and [Semibounded](MathPhys/Analysis/Forms/Semibounded.lean): the completed canonical
energy form of a given semibounded self-adjoint operator recovers that original
operator exactly. [KatoRellich](MathPhys/Analysis/Operators/KatoRellich.lean) proves
the general operator perturbation theorem on the original domain.

## 3. Coefficient and free operators

The canonical parameter is `α : ℝ≥0`. With value zero at the origin,

\[
v_\alpha(k)=\frac{\sqrt\alpha}{|k|},\qquad
v_{\alpha,\Lambda}(k)=\mathbf1_{\{|k|\leq\Lambda\}}v_\alpha(k).
\]

Cutoffs use closed balls and may have any real radius. The exact norm theorem
is `‖v_{α,Λ}‖²=4πα max Λ 0`. Review [Basic](Froehlich/FormFactor/Basic.lean),
[Cutoff](Froehlich/FormFactor/Cutoff.lean) and
[Integrability](Froehlich/FormFactor/Integrability.lean).

The free fiber symbol is

\[
h_0(P;n,k)=\left|P-\sum_{j=1}^{n}k_j\right|^2+n.
\]

`Fiber.freeHamiltonian_graph_iff` specifies the maximal multiplier by this
symbol. Having a Fock-space output includes global square summability.
`EnergySpace P` is a complete normalized coordinate space embedded by
`(1+h₀(P))^(-1/2)`. Its physical image is exactly the weighted free form domain,
also identified with `D(N^(1/2)) ∩ ⋂ⱼD(Pfⱼ)`.

The independent physical free symbol is `|p|²+n`, in particle momentum before
inverse Fourier transform. Its maximal operator is
`ParticleField.freeHamiltonian`. Review [Fiber/Free](Froehlich/Fiber/Free.lean),
[EnergyDomain](Froehlich/Fiber/EnergyDomain.lean),
[MomentumDomain](Froehlich/Fiber/MomentumDomain.lean), and
[ParticleField/Free](MathPhys/QFT/ParticleField/Free.lean).

## 4. Singular fiber Hamiltonian and ultraviolet specification

The fiber interaction is a concrete form obtained by a low/high split and a
momentum commutator representation of the high tail. The estimates prove that
it is the limit of the literal cutoff field forms on the complete free energy
domain. Every positive auxiliary split radius gives the same form.

The canonical definition is in [Fiber/Hamiltonian](Froehlich/Fiber/Hamiltonian.lean):

```lean
def hamiltonian (α : ℝ≥0) (P : Momentum) : Fock.Space →ₗ.[ℂ] Fock.Space :=
  (form α P).associatedOperator
```

Inspect `hamiltonian_graph_iff` for the exact weak specification, and
`hamiltonian_graph_iff_limit` in [Characterization](Froehlich/Fiber/Characterization.lean)
for the equivalent ultraviolet-limit specification. [Splitting](Froehlich/Fiber/Splitting.lean)
proves split independence. Self-adjointness, a uniform lower bound, a genuine
bounded resolvent and exact form-domain equality follow from the construction.
At `α=0`, the whole operator is the free operator.

For every finite `Λ`, [CutoffDomain](Froehlich/Fiber/CutoffDomain.lean) proves

\[
D(H_{\alpha,\Lambda}(P))=D(H_0(P)),\qquad
H_{\alpha,\Lambda}(P)=H_0(P)+\phi(v_{\alpha,\Lambda})
\]

on that domain, rather than only an equality of form domains.

## 5. Independently defined physical full Hamiltonian

On `L²(ℝ³_x;Fock)`, the cutoff interaction is the actual position-dependent field
with coefficient `exp(-ik·x)v_{α,Λ}(k)`. The complete physical energy domain comes
from the independent symbol `|p|²+n`.

[PositionInteraction](Froehlich/Full/PositionInteraction.lean) defines the physical
cutoff pairing. [PositionApproximation](Froehlich/Full/PositionApproximation.lean)
proves its bounded-form Cauchy property, and
[PositionForm](Froehlich/Full/PositionForm.lean) constructs the limit by completeness.
The full definition in [Hamiltonian](Froehlich/Full/Hamiltonian.lean) is

```lean
def hamiltonian (α : ℝ≥0) : HilbertSpace →ₗ.[ℂ] HilbertSpace :=
  (form α).associatedOperator
```

This definition is the associated operator of the physical ultraviolet-limit
form. The form's auxiliary positive shift is removed in the operator
construction; it does not add a constant to the chosen Hamiltonian convention.

`Full.hamiltonian_graph_iff_limit` in [Characterization](Froehlich/Full/Characterization.lean)
is the direct physical specification to review. The singular and cutoff forms
have the complete physical free form domain. [CutoffDomain](Froehlich/Full/CutoffDomain.lean)
also proves the exact finite-cutoff operator domain and literal free-plus-field
action on that domain. `Full.hamiltonian_zero` recovers the entire physical free
operator.

The existence estimates for the physical limit reuse proved fiber estimates
through exact energy and field identities. Its definition remains the physical
cutoff limit, and no interacting LLP identity is assumed in the definition.

## 6. LLP, direct integrals and cutoff convergence

`ParticleField.llp` is multiplication by `exp(i x·Pf)` followed by physical
Fourier transform. On joint momentum sectors its action is the actual shear
`uₙ(P,k) ↦ uₙ(P-Σkᵢ,k)`. Review
[MomentumShift](MathPhys/QFT/ParticleField/MomentumShift.lean) and
[FreeLLP](Froehlich/Full/FreeLLP.lean).

The fiber resolvent is norm-continuous in `P` and uniformly bounded. Its
L² multiplication operator defines the self-adjoint direct integral. The
principal theorem is

```lean
theorem Full.llp_hamiltonian (α : ℝ≥0) :
  (Full.hamiltonian α).unitaryConj ParticleField.llp = Full.fiberedHamiltonian α
```

The exact domain statement requires a global L² representative of the action:

```lean
u ∈ (Full.hamiltonian α).domain ↔
  ∃ v : Froehlich.HilbertSpace, ∀ᵐ P ∂volume,
    ((ParticleField.llp u) P, v P) ∈ (Fiber.hamiltonian α P).graph
```

The global L² condition is part of `Full.hamiltonian_domain_iff` and cannot be
replaced by fiberwise domain membership alone.

[CutoffConvergence](Froehlich/Fiber/CutoffConvergence.lean) and
[Full/CutoffLimit](Froehlich/Full/CutoffLimit.lean) prove norm-resolvent convergence
at the common parameter `-(Interaction.remainder α+1)`. For sufficiently large
cutoff, the norm error is at most `48√(4πα/Λ)`, uniformly in momentum and for
the full physical resolvent.

## 7. Gross coefficient, unitary and explicit dressed operator

For `K>0`, the common negative dressing function is

\[
b(k)=-\mathbf1_{\{|k|>K\}}\frac{v_\alpha(k)}{1+|k|^2}.
\]

Its L² realization, the moments `kⱼb`, cancellation identities, singular
convolution estimates and scalar shift are in [Gross](Froehlich/Gross/Coefficient.lean)
and the adjacent files. The scalar is

\[
E_{\alpha,K}=\int \bigl(b(k)^2+2v_\alpha(k)b(k)\bigr)\,dk.
\]

Weyl operators are constructed with
`W(f)E(g)=exp(-‖f‖²/2-⟨f,g⟩)E(g+f)`. Thus the fiber Gross unitary is `U=W(-b)`.
The physical Gross unitary acts at `x` by `W(-exp(-ik·x)b)`, and its LLP image is
the constant fiber unitary. Review [Fock/Weyl](MathPhys/QFT/Fock/Weyl.lean),
[Fiber/Unitary](Froehlich/Fiber/Gross/Unitary.lean) and
[Full/Unitary](Froehlich/Full/Gross/Unitary.lean).

For sufficiently large `K`, the actual dressed fiber operator is

\[
H_d(P)=H_0(P)+\phi(v_{\alpha,K})
-2\sum_j\phi(k_jb)(P_j-P_{f,j})
-2a(|k|^2b)+\sum_j\phi(k_jb)^2+E_{\alpha,K}.
\]

The singular annihilation term is constructed as the norm limit of its
cutoff actions on normalized free graph coordinates, using proved convolution
estimates. It is not treated as smearing by an L² vector. The order of the
mixed product is the one displayed. The field squares are not normal ordered;
their vacuum contributions are already included, explaining the scalar above.

[DressedGraph](Froehlich/Fiber/Gross/DressedGraph.lean),
[DressedPairing](Froehlich/Fiber/Gross/DressedPairing.lean) and
[DressedOperator](Froehlich/Fiber/Gross/DressedOperator.lean) prove the action,
form pairing, relative bound, self-adjointness and exact free operator domain.
[Admissible](Froehlich/Fiber/Gross/Admissible.lean) chooses a cutoff from proved
estimates, uniformly in `P`. `transform α` fixes that choice; callers need not
provide a smallness certificate.

The actual transformed form identity is proved in
[FormConjugation](Froehlich/Fiber/Gross/FormConjugation.lean). It uses the proved
Weyl energy and field identities, followed by ultraviolet limits. The main
endpoint in [Fiber/Gross/Hamiltonian](Froehlich/Fiber/Gross/Hamiltonian.lean) is

```lean
theorem transform_hamiltonian (α : ℝ≥0) (P : Momentum) :
  (Froehlich.Fiber.hamiltonian α P).unitaryConj (transform α) = hamiltonian α P

theorem mem_domain_iff (α : ℝ≥0) (P : Momentum) (u : Fock.Space) :
  u ∈ (Froehlich.Fiber.hamiltonian α P).domain ↔
    transform α u ∈ (freeHamiltonian P).domain
```

Here the unqualified `hamiltonian` is the explicit dressed operator in namespace
`Froehlich.Fiber.Gross`, whose domain is proved equal to the free domain.

## 8. The full Gross domain theorem

The explicit dressed forms and graph actions have proved measurable dependence
on momentum and uniform estimates. They are integrated and transported to the
independent physical energy coordinates. The resulting dressed operator has
exactly `D(p²+N)`.

[Full/Gross/Form](Froehlich/Full/Gross/Form.lean) proves the explicit physical
embedding and free-domain equality. [FormConjugation](Froehlich/Full/Gross/FormConjugation.lean)
identifies the independently defined physical form under the actual physical
Gross energy transformation. The endpoint is in
[Full/Gross/Hamiltonian](Froehlich/Full/Gross/Hamiltonian.lean):

```lean
theorem transform_hamiltonian (α : ℝ≥0) :
  (Froehlich.Full.hamiltonian α).unitaryConj (transform α) = hamiltonian α

theorem mem_domain_iff (α : ℝ≥0) (u : ParticleField.Space) :
  u ∈ (Froehlich.Full.hamiltonian α).domain ↔
    transform α u ∈ ParticleField.freeHamiltonian.domain
```

`domain_eq` states the corresponding submodule equality
`D(Hα)=Uα⁻¹D(H₀)`. `hamiltonian_eq_sum` specifies the full action via the explicit
integrated perturbation. `llp_transform` and `llp_hamiltonian` identify the
actual full and fiber Gross representations.

## 9. Operator cores

The core API reuses Mathlib's `LinearPMap.HasCore`. It characterizes density in
the actual operator graph and proves transport under unitaries and relative
operator perturbations of bound below one.

The canonical free fiber core is the finite-particle subspace intersected with
`D(H₀(P))`. The physical free core is the uniform finite-sector subspace
intersected with `D(p²+N)`; its sector bound holds almost everywhere in position.
Number truncations preserve these maximal domains and converge in graph norm.
These statements retain the required momentum integrability; they do not assert
that arbitrary finite-particle L² vectors lie in the free operator domain.

The dressed and free Hamiltonians have exactly the same cores. Applying the
inverse Gross unitary to the free core gives an actual core of the original
interacting operator. Review [Fiber/Core](Froehlich/Fiber/Core.lean),
[ParticleField/Core](MathPhys/QFT/ParticleField/Core.lean),
[Fiber/Gross/Core](Froehlich/Fiber/Gross/Core.lean) and
[Full/Gross/Core](Froehlich/Full/Gross/Core.lean). Both Gross namespaces expose
`hamiltonian_hasCore_iff`, `hamiltonian_hasCore`, `core` and `original_hasCore`.

## 10. Signed coupling and real symmetries

The signed coefficient is `g/|k|`, and `coupling g` is the nonnegative real
`g²`. The signed cutoff forms are literal field forms; their singular limit
is proved equal to the corresponding real multiple of the canonical form.
The signed Hamiltonian is then defined as its form-associated operator.

[Fiber](Froehlich/Coupling/Fiber.lean) and [Full](Froehlich/Coupling/Full.lean) prove
operator equality with the canonical model at `α=g²`: the intertwining unitary
is identity for `g≥0` and phonon parity for `g<0`. Thus the negative-coupling
case is included, with exact domains and resolvents.
[Spectrum](Froehlich/Coupling/Spectrum.lean) gives the spectral, eigenvalue and
spectral-infimum consequences.

The literal reflection `k↦-k` relates `Hα(P)` and `Hα(-P)`, including full graphs,
domains and spectra. Complex conjugation of sector wave functions preserves
the real fiber Hamiltonian at fixed `P`. These are distinct transformations.

## 11. Scope of the completed foundations

The shared operators, forms, Fock constructions, full/fiber Hamiltonians,
LLP, finite-cutoff domains, Gross representation and complete interacting
domains belong to these base layers. General spectral definitions and bounds
are present; no separate assertion of a ground state is hidden in the
`sInf` definition of `groundEnergy`. The generic Schur API concerns actual
bounded block operators; the second paper must supply its physical compression.

The remaining paper developments are the GW fractional/domain regularity
conclusions and the absence-of-eigenvalues argument, with their specialized
estimates. Their completion is not claimed by this foundations release.
A Lean equivalence between every legacy carrier and the new carrier has also
not been constructed. The original repositories remain untouched; the
principal definitions and statements above are the intended mathematical
review surface before migrating those paper conclusions.
