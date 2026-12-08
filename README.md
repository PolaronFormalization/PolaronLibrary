# PolaronLibrary

A Lean 4 library for the mathematical foundations of the Fröhlich polaron, organized into reusable analysis and QFT (`MathPhys`) and model foundations (`Froehlich`).

## What the library defines

The primary full Hamiltonian acts in **electron momentum**. The fibers are defined separately at fixed **total momentum**. Both follow the same construction:

$$
q_\alpha(v,u)=q_0(v,u)+\lim_{\Lambda\to\infty}
  \langle Jv,\Phi_{\alpha,\Lambda}u\rangle,
\qquad H_\alpha=\operatorname{Op}(q_\alpha).
$$

Here $J$ embeds the complete free form domain into the physical Hilbert space, and $\Phi_{\alpha,\Lambda}$ is the actual creation-plus-annihilation action with coefficient
$v_{\alpha,\Lambda}(k)=\mathbf1_{\{\lVert k\rVert\leq\Lambda\}}\sqrt\alpha/\lVert k\rVert$.
The existence of the form limit and its associated self-adjoint operator are proved in the library.

The principal definitions are deliberately short:

```lean
-- In namespace Froehlich.Full; Space is the full momentum Hilbert space.
def hamiltonian (α : ℝ≥0) : Space →ₗ.[ℂ] Space :=
  (form α).associatedOperator

-- In namespace Froehlich.Fiber.
def hamiltonian (α : ℝ≥0) (P : Fock.Momentum) : Fock.Space →ₗ.[ℂ] Fock.Space :=
  (form α P).associatedOperator
```

Their mathematical content is exposed by the construction below and by the proved complete-graph characterizations in [Full/Characterization.lean](Froehlich/Full/Characterization.lean) and [Fiber/Characterization.lean](Froehlich/Fiber/Characterization.lean). Those theorems identify both the domain and action directly through cutoff fields.

The LLP relation is a separate theorem in [Decomposition/Hamiltonian.lean](Froehlich/Decomposition/Hamiltonian.lean). A separately constructed position realization and its Fourier equivalence are available in [Full/Position](Froehlich/Full/Position) and [Full/Fourier.lean](Froehlich/Full/Fourier.lean).

**For mathematical review:** begin with [REVIEW.md](REVIEW.md), then follow the definition hierarchy in this README. [VERIFICATION.md](VERIFICATION.md) records the exact verification scope, checked inputs and counts. [STRUCTURE.md](STRUCTURE.md) indexes every mathematical source file.

## Build and verification

**Version 0.2.1 passed a clean build and exhaustive axiom audit:** 412 modules, 5,772 project declarations, no build warnings or errors, and only the three permitted foundational axioms. See [VERIFICATION.md](VERIFICATION.md) for the exact checked inputs and reproducible command.

Install Lean through [elan](https://github.com/leanprover/elan), then run these commands from the repository directory:

```sh
lake exe cache get
python3 scripts/verify.py --clean
```

The project pins:

| Component | Pinned version |
| --- | --- |
| PolaronLibrary | `0.2.1` |
| Lean | `leanprover/lean4:v4.36.0-rc2` |
| Mathlib | `9bac2d0692944a775113f7c130fd5e5b4608a854` |
| Transitive packages | Exact revisions in [lake-manifest.json](lake-manifest.json) |

`verify.py --clean` removes this project's build outputs, retains dependency caches, builds every library module, and audits every project declaration, including private and generated declarations. It checks dependency revisions and records source hashes. The axiom audit allows only `propext`, `Classical.choice` and `Quot.sound`; source checks also reject unfinished proofs and prohibited trust shortcuts. The result and full output are written to [verification/result.json](verification/result.json) and [verification/build.log](verification/build.log).

For ordinary development, `lake build` builds the two complete umbrella modules. Use narrow imports in downstream developments, for example:

```lean
import Froehlich.Fiber.Hamiltonian
import Froehlich.Full.Characterization
import Froehlich.Decomposition.Hamiltonian
```

See [UPLOADING.md](UPLOADING.md) for installing this version in the existing Git repository, and [CONTRIBUTING.md](CONTRIBUTING.md) for naming, documentation and verification conventions.

## 1. Spaces and normalization

The concrete model uses three-dimensional momentum space, Lebesgue measure, and complex inner products conjugate-linear in the first argument:

$$
\mathfrak h=L^2(\mathbb R^3;\mathbb C),\qquad
\mathcal F=\bigoplus_{n=0}^{\infty}L^2_{\mathrm{sym}}((\mathbb R^3)^n),
\qquad
\mathcal H=L^2(\mathbb R^3;\mathcal F).
$$

The vacuum sector is $\mathbb C$, and the direct-sum norm has no factorial weight. In the actual source:

```lean
-- namespace Fock
abbrev Momentum := EuclideanSpace ℝ (Fin 3)
abbrev Configuration (n : ℕ) := Fin n → Momentum

def Sector : ℕ → Type
  | 0 => ℂ
  | n + 1 => symmetricSector (n + 1)

abbrev Space : Type := lp Sector 2

-- namespace ParticleField
abbrev Space : Type := MathPhys.L2 Fock.Momentum Fock.Space volume
```

The symmetric sectors are actual closed subspaces of L², with invariance under coordinate permutations. See [Configuration.lean](MathPhys/QFT/Fock/Configuration.lean), [Sectors.lean](MathPhys/QFT/Fock/Sectors.lean), [Fock/Basic.lean](MathPhys/QFT/Fock/Basic.lean), and [ParticleField/Basic.lean](MathPhys/QFT/ParticleField/Basic.lean).

| Symbol | Meaning |
| --- | --- |
| $x$ | Electron position |
| $p$ | Electron momentum |
| $k_j$ | Boson momenta |
| $P$ | Total momentum labeling a fiber |
| $P_f$ | Field momentum, with sector symbol $\sum_jk_j$ |
| $N$ | Number operator, with sector symbol $n$ |
| $\alpha\geq0$ | Canonical coupling |
| $\Lambda$ | Ultraviolet cutoff radius |

Position, electron momentum, and total momentum use the same underlying full L² type. Their meanings are distinguished by named constructions and proved unitary transformations. A reader must track those representations; Lean does not distinguish them by three separate ambient types.

The coupling coefficient is exactly

```lean
def formFactor (α : ℝ≥0) (k : Fock.Momentum) : ℝ :=
  Real.sqrt (α : ℝ) / ‖k‖

def cutoffFormFactor (α : ℝ≥0) (Λ : ℝ) (k : Fock.Momentum) : ℝ :=
  if ‖k‖ ≤ Λ then formFactor α k else 0
```

There is no additional $2\pi$ factor in this coefficient. Lean's totalized division sets its value at $k=0$ to zero. The cutoff is a closed ball, and `cutoffL2` is the proved L² realization of this function. Its exact squared norm is $4\pi\alpha\max(\Lambda,0)$. See [FormFactor/Basic.lean](Froehlich/FormFactor/Basic.lean), [Cutoff.lean](Froehlich/FormFactor/Cutoff.lean), and [Integrability.lean](Froehlich/FormFactor/Integrability.lean).

The physical Fourier transform uses the unitary convention $(2\pi)^{-3/2}\int e^{-ip\cdot x}\psi(x)\,dx$, and the position-dependent smearing is $e^{-ik\cdot x}f(k)$. These conventions are specified and proved in [Fourier/Physical.lean](MathPhys/Analysis/Fourier/Physical.lean) and [ParticleField/Field.lean](MathPhys/QFT/ParticleField/Field.lean).

## 2. The definition hierarchy

The two principal constructions have parallel stages:

| Stage | Full electron-momentum operator | Fixed-total-momentum fiber |
| --- | --- | --- |
| Hilbert space | `ParticleField.Space` | `Fock.Space` |
| Free form coordinates and embedding | [Momentum/Free.lean](MathPhys/QFT/ParticleField/Momentum/Free.lean), [Domain.lean](MathPhys/QFT/ParticleField/Momentum/Domain.lean) | [Fiber/Energy.lean](Froehlich/Fiber/Energy.lean), [EnergyDomain.lean](Froehlich/Fiber/EnergyDomain.lean) |
| Actual field action | [Momentum/Field.lean](MathPhys/QFT/ParticleField/Momentum/Field.lean) | [Fock/Field.lean](MathPhys/QFT/Fock/Field.lean), [EnergyField.lean](MathPhys/QFT/Fock/EnergyField.lean) |
| Cutoff pairing | `Full.cutoffInteraction` in [Full/Interaction.lean](Froehlich/Full/Interaction.lean) | `Fiber.cutoffInteraction` in [Fiber/Cutoff.lean](Froehlich/Fiber/Cutoff.lean) |
| Ultraviolet form limit | [Full/Interaction.lean](Froehlich/Full/Interaction.lean) | [Fiber/Interaction.lean](Froehlich/Fiber/Interaction.lean) |
| Closed total form | [Full/Form.lean](Froehlich/Full/Form.lean) | [Fiber/Form.lean](Froehlich/Fiber/Form.lean) |
| Associated Hamiltonian | [Full/Hamiltonian.lean](Froehlich/Full/Hamiltonian.lean) | [Fiber/Hamiltonian.lean](Froehlich/Fiber/Hamiltonian.lean) |
| Complete graph in terms of cutoff fields | [Full/Characterization.lean](Froehlich/Full/Characterization.lean) | [Fiber/Characterization.lean](Froehlich/Fiber/Characterization.lean) |

The next sections explain what each stage contributes. The separation keeps the principal definitions small while exposing their mathematical meaning through proved equations and domain statements.

### Free energy coordinates and their physical embedding

The free symbols are

$$
h_0^{(n)}(p,k)=\lVert p\rVert^2+n,
\qquad
h_0^{(n)}(P,k)=\left\lVert P-\sum_j k_j\right\rVert^2+n.
$$

The fiber source writes $\lVert\sum_jk_j-P\rVert^2$, which is the same symbol. Both free forms use complete normalized energy coordinates. The physical vector represented by a coordinate $u$ is $Ju$, with

$$
(Ju)_n(p,k)=\frac{u_n(p,k)}{\sqrt{1+\lVert p\rVert^2+n}},
\qquad
(J_Pu)_n(k)=\frac{u_n(k)}{\sqrt{1+\lVert P-\sum_jk_j\rVert^2+n}}.
$$

Thus the simple coordinate formula

$$
q_0(v,u)=\langle v,u\rangle-\langle Jv,Ju\rangle
$$

is the physical kinetic-plus-number form evaluated on the embedded vectors. It is not the free form on the unembedded coordinate vectors. The embedding is injective with dense range, and its range is exactly the physical free form domain.

[Momentum/Domain.lean](MathPhys/QFT/ParticleField/Momentum/Domain.lean) proves the full weighted-domain characterization and kinetic-plus-number energy identity. [Fiber/EnergyIdentity.lean](Froehlich/Fiber/EnergyIdentity.lean) proves the fiber energy identity. [Fiber/MomentumDomain.lean](Froehlich/Fiber/MomentumDomain.lean) identifies the fiber form domain with

$$
D(N^{1/2})\cap\bigcap_{j=1}^3D(P_{f,j})
$$

and proves that it is independent of $P$ as a set of physical Fock vectors.

The free Hamiltonians are then proved to be the **maximal multiplication operators** for the displayed symbols. Their graph characterizations require one global Hilbert-space output. They include integrability across all momenta and summability across all boson sectors; sectorwise formulas alone do not define their domains. See `freeHamiltonian_graph_iff` in [Momentum/Free.lean](MathPhys/QFT/ParticleField/Momentum/Free.lean) and [Fiber/Free.lean](Froehlich/Fiber/Free.lean).

### Actual creation, annihilation and fields

The Fock sector definitions are

$$
a^\dagger(f):\psi_n\longmapsto\sqrt{n+1}\,S_{n+1}(f\otimes\psi_n),
\qquad a(f)_{n+1\to n}=a^\dagger(f)_{n\to n+1}^{\,*}.
$$

Here $S_n$ is the normalized permutation average. These are concrete bounded maps between actual L² sectors, including the scalar vacuum. The source definitions, almost-everywhere insertion formula and integral pairing appear in [Creation.lean](MathPhys/QFT/Fock/Creation.lean); the symmetrizer is in [Symmetrization.lean](MathPhys/QFT/Fock/Symmetrization.lean).

It is useful to distinguish four interfaces:

| Declaration | Exact meaning |
| --- | --- |
| `Fock.creation f`, `Fock.annihilation f` | Maximal unbounded operators; their output sectors must be square summable. They are mutual adjoints. |
| `Fock.field f` | Creation plus annihilation on the specified common domain `D(N^(1/2))`. |
| `Fock.fieldClosure f` | The proved self-adjoint closure of that initial field. |
| `ParticleField.Momentum.field f` | A bounded map from the complete full free form coordinates to the physical momentum Hilbert space. Its input represents a vector in the free form domain. |

The full momentum action is defined by physical Fourier transport of the position-dependent creation and annihilation actions:

```lean
-- namespace ParticleField.Momentum
def creation (f : Fock.OneParticleSpace) : EnergySpace →L[ℂ] Space :=
  (MathPhys.L2.physicalFourier Fock.Momentum Fock.Space).toContinuousLinearEquiv.toContinuousLinearMap.comp
    (ParticleField.creationAction f)

def annihilation (f : Fock.OneParticleSpace) : EnergySpace →L[ℂ] Space :=
  (MathPhys.L2.physicalFourier Fock.Momentum Fock.Space).toContinuousLinearEquiv.toContinuousLinearMap.comp
    (ParticleField.annihilationAction f)

def field (f : Fock.OneParticleSpace) : EnergySpace →L[ℂ] Space :=
  creation f + annihilation f
```

The position actions already have the exact negative-phase smearing and canonical number-domain inputs, as proved in [EnergyField.lean](MathPhys/QFT/ParticleField/EnergyField.lean). Consequently this construction fixes the momentum-transfer convention. It does not use a conjugation of an interacting Hamiltonian.

For a direct formal check of the momentum action, [Momentum/Shift.lean](MathPhys/QFT/ParticleField/Momentum/Shift.lean), [Sector.lean](MathPhys/QFT/ParticleField/Momentum/Sector.lean), and [Graph.lean](MathPhys/QFT/ParticleField/Momentum/Graph.lean) prove:

- The literal shear is $(S\psi)_n(P,k)=\psi_n(P-\sum_jk_j,k)$.
- After this shear, creation and annihilation act by the ordinary Fock sector maps at almost every $P$, on the sheared **physical input** $SJu$.
- Their normalized insertion and adjoint integral pairings display the coefficient $f(k_0)$ and the factor $\sqrt{n+1}$.
- A proposed full L² output is the field output exactly when its sheared values lie in the appropriate Fock operator graphs almost everywhere.

These are proved action characterizations, not comments attached to an abstract field. The library states the momentum-transfer formulas through this exact shear and the sector pairings; it does not claim an additional standalone unsheared pointwise integral theorem. The full `field` interface is a free-form-domain action, rather than a claim about a maximal full-space field operator.

### Cutoff forms and the ultraviolet limit

For the full model the cutoff pairing is

```lean
-- namespace Froehlich.Full
def cutoffField (α : ℝ≥0) (Λ : ℝ) : EnergySpace →L[ℂ] Space :=
  ParticleField.Momentum.field (cutoffL2 α Λ)

def cutoffInteraction (α : ℝ≥0) (Λ : ℝ) : MathPhys.Form EnergySpace :=
  ParticleField.Momentum.fieldForm (cutoffL2 α Λ)
```

`cutoffInteraction_apply` proves

$$
b_{\alpha,\Lambda}(v,u)=\langle Jv,\Phi_{\alpha,\Lambda}u\rangle.
$$

The fiber pairing has the same meaning, using `Fock.field (cutoffL2 α Λ)` and the actual `numberInput P u`; its physical input is `energyEmbedding P u`.

The singular interactions are defined in both cases by the limit of their cutoff families:

```lean
-- namespace Froehlich.Full
def interaction (α : ℝ≥0) : MathPhys.Form EnergySpace :=
  (cutoffApproximation α).limit.toForm

-- namespace Froehlich.Fiber
def interaction (α : ℝ≥0) (P : Fock.Momentum) : MathPhys.Form (EnergySpace P) :=
  (cutoffApproximation α P).limit.toForm
```

`cutoffApproximation` includes uniform bounds and Cauchy estimates. The general construction in [Forms/UniformLimit.lean](MathPhys/Analysis/Forms/UniformLimit.lean) takes the limit in the complete space of bounded forms on the energy space. `cutoffInteraction_tendsto` identifies every pairing with the actual cutoff limit. This procedure does not assume that the singular coefficient belongs to one-particle L² or that the cutoff fields have a strong operator limit.

The interaction obeys a relative free-form bound

$$
|b_\alpha(u,u)|\leq\tfrac12q_0(u,u)
 + C_\alpha\lVert Ju\rVert^2,
\qquad C_\alpha=\texttt{Interaction.remainder α}.
$$

`form` is the closed semibounded perturbation $q_0+b_\alpha$, on the unchanged free form domain. `form_apply`, `form_embedding` and `form_domain` expose those facts directly.

**Where the estimates come from.** The fiber bounds use a low/high momentum split and commutator estimates. `Fiber.interaction_eq_splitForm` proves that this auxiliary formula equals the cutoff-limit interaction. The full bounds reuse the proved free and cutoff LLP identities and the fiber estimates. Thus the full and fiber Hamiltonians have separate form definitions, while some existence proofs share the decomposition analysis. No final interacting LLP operator identity is assumed in either definition.

### Associated operator and the decisive graph statements

`→ₗ.[ℂ]` denotes a partially defined linear map: its domain is part of the object. The generic [form representation theorem](MathPhys/Analysis/Forms/Representation.lean) proves that the constructed operator has precisely the weak graph

$$
(\psi,\eta)\in\operatorname{graph}(H_\alpha)
\iff
\exists u:\ Ju=\psi\ \land\
\forall v:\ q_\alpha(v,u)=\langle Jv,\eta\rangle.
$$

The construction, self-adjointness, lower bound and uniqueness are proved from the form data. The short model proofs such as `(form α).associatedOperator_isSelfAdjoint` apply those proved general results.

For faithfulness review, the strongest short entry points are:

| Declaration | What it exposes |
| --- | --- |
| `Full.hamiltonian_graph_iff_field_limit` | The full graph through the free momentum form and the actual cutoff creation-plus-annihilation fields. |
| `Fiber.hamiltonian_graph_iff_field_limit` | The same specification at fixed $P$, using the ordinary Fock fields. |
| `Full.hamiltonian_domain_iff_limit` | A full physical vector is in the domain exactly when one Hilbert vector represents all cutoff-limit pairings. |
| `Fiber.hamiltonian_domain_iff_limit` | The corresponding exact fiber-domain statement. |

For example, the full theorem states, with the momentum namespace opened,

```lean
(ψ, η) ∈ (hamiltonian α).graph ↔
  ∃ u : EnergySpace, energyEmbedding u = ψ ∧
    ∀ v : EnergySpace,
      Tendsto (fun Λ : ℝ => freeForm v u +
        ⟪energyEmbedding v, cutoffField α Λ u⟫_ℂ)
        atTop (𝓝 ⟪energyEmbedding v, η⟫_ℂ)
```

This displayed expression is the theorem statement with shorter local names. Its complete declaration and proof are in [Full/Characterization.lean](Froehlich/Full/Characterization.lean). The fiber statement in [Fiber/Characterization.lean](Froehlich/Fiber/Characterization.lean) replaces `cutoffField` by `Fock.field (cutoffL2 α Λ) (numberInput P u)`.

These equivalences give a reader a finite review route: inspect the physical space, the embedding/free form, the cutoff coefficient, and the actual field action. The theorem then fixes the complete singular operator graph.

## 3. LLP and position representations

Let $S$ be `ParticleField.momentumShift`. Its actual action on the joint sector representative is proved in [MomentumShift.lean](MathPhys/QFT/ParticleField/MomentumShift.lean):

$$
(S\psi)_n(P,k)=\psi_n\left(P-\sum_jk_j,k\right).
$$

[Decomposition/Hamiltonian.lean](Froehlich/Decomposition/Hamiltonian.lean) proves

$$
S H_\alpha S^{-1}=\int_{\mathbb R^3}^{\oplus}H_\alpha(P)\,dP.
$$

Its Lean statements include `llp_hamiltonian`, `hamiltonian_graph_iff`, `hamiltonian_domain_iff`, and `resolvent_eq_llp`. The right-hand side is the concrete operator `DirectIntegral.hamiltonian`, defined in [DirectIntegral/Hamiltonian.lean](Froehlich/DirectIntegral/Hamiltonian.lean). Its graph is proved to be the almost-everywhere family of the independently defined fiber graphs.

The source hierarchy separates the objects from the theorems connecting representations:

| Directory | Mathematical role |
| --- | --- |
| [DirectIntegral](Froehlich/DirectIntegral) | Integrated embeddings, free and interacting forms, Hamiltonians, cutoff operators and resolvents in total momentum. The principal names are `embedding`, `form`, `hamiltonian`, `resolvent`, `freeHamiltonian` and `cutoffHamiltonian`. |
| [Decomposition](Froehlich/Decomposition) | The free, field, interacting and cutoff LLP comparison theorems. |
| [DirectIntegral/Gross](Froehlich/DirectIntegral/Gross) | Integrated dressed forms and operators, their form representation and energy-domain transformations. |

The domain theorem requires a **single global L² representative of the fiber action**:

```lean
u ∈ (Full.hamiltonian α).domain ↔
  ∃ v : Space, ∀ᵐ P ∂volume,
    ((ParticleField.momentumShift u) P, v P) ∈
      (Fiber.hamiltonian α P).graph
```

This records the square-integrability condition that would be missing from pointwise fiber-domain membership alone. [Decomposition/Cutoff.lean](Froehlich/Decomposition/Cutoff.lean) provides the corresponding cutoff decomposition.

The position-space Hamiltonian `Full.Position.hamiltonian` is independently constructed from the position free form and the ultraviolet limit of fields with coefficient $e^{-ik\cdot x}v_{\alpha,\Lambda}(k)$. [Full/Fourier.lean](Froehlich/Full/Fourier.lean) proves equality of the complete momentum and position operators under the physical Fourier transform, as well as equality of their cutoff operators and resolvents. The position LLP unitary is $\mathcal F_x e^{ix\cdot P_f}$. The generic conjugation convention throughout is `A.unitaryConj U = U A U⁻¹`.

## 4. Domains, convergence and further model foundations

The two base layers include the following results about the concrete constructions:

| Topic | Main source entries |
| --- | --- |
| Self-adjointness, closedness, lower bounds and resolvents | [Full/Hamiltonian.lean](Froehlich/Full/Hamiltonian.lean), [Fiber/Hamiltonian.lean](Froehlich/Fiber/Hamiltonian.lean) |
| Finite-cutoff operators equal the actual free-plus-field sum on the complete free operator domain | [Full/CutoffDomain.lean](Froehlich/Full/CutoffDomain.lean), [Fiber/CutoffDomain.lean](Froehlich/Fiber/CutoffDomain.lean) |
| Norm-resolvent convergence as the ultraviolet cutoff is removed, with explicit error bounds uniform in fiber momentum | [Full/CutoffLimit.lean](Froehlich/Full/CutoffLimit.lean), [Fiber/CutoffConvergence.lean](Froehlich/Fiber/CutoffConvergence.lean) |
| Weyl covariance on complete form domains | [Fiber/Weyl.lean](Froehlich/Fiber/Weyl.lean), [WeylBounds.lean](Froehlich/Fiber/WeylBounds.lean), [WeylContinuity.lean](Froehlich/Fiber/WeylContinuity.lean), [DirectIntegral/Weyl.lean](Froehlich/DirectIntegral/Weyl.lean), [Full/Position/Weyl.lean](Froehlich/Full/Position/Weyl.lean) |
| Gross unitary, dressed operators and complete interacting domains | [Full/Gross/Hamiltonian.lean](Froehlich/Full/Gross/Hamiltonian.lean), [Fiber/Gross/Hamiltonian.lean](Froehlich/Fiber/Gross/Hamiltonian.lean) |
| Concrete operator cores and their inverse Gross images | [Full/Gross/Core.lean](Froehlich/Full/Gross/Core.lean), [Fiber/Gross/Core.lean](Froehlich/Fiber/Gross/Core.lean) |
| Zero coupling recovers the independent maximal free operators | [Full/Zero.lean](Froehlich/Full/Zero.lean), [Fiber/Zero.lean](Froehlich/Fiber/Zero.lean) |
| Spectral consequences and fiber symmetries | [Full/Spectrum.lean](Froehlich/Full/Spectrum.lean), [Fiber/Spectrum.lean](Froehlich/Fiber/Spectrum.lean), [ReflectionOperator.lean](Froehlich/Fiber/ReflectionOperator.lean), [ConjugationOperator.lean](Froehlich/Fiber/ConjugationOperator.lean) |

The finite-cutoff operator domain agrees with the free operator domain. For the singular Hamiltonian, the Gross theorems instead give the exact inverse-Gross image of the free domain. The form domain and operator domain are separate notions throughout.

### Signed coupling conventions

The canonical model uses `α : ℝ≥0` and coefficient $\sqrt\alpha/\lVert k\rVert$. For a real signed coefficient $g/\lVert k\rVert$, [Coupling](Froehlich/Coupling) constructs the actual signed forms and associated operators, with $\alpha=g^2$.

For $g\geq0$, the operators equal the canonical operators. For negative $g$, phonon parity $(-1)^N$ gives the unitary equivalence. The proofs preserve whole domains, resolvents, spectra and operator-domain eigenvalues. [Coupling/Fourier.lean](Froehlich/Coupling/Fourier.lean) also relates the independently constructed signed momentum and position realizations. A later paper can therefore choose its coupling convention through proved conversion results.

## 5. Reusable mathematics and project scope

`MathPhys` imports Mathlib and its own modules, and does not import the Fröhlich model. Its existing content includes:

| Area | Reusable material |
| --- | --- |
| Operator theory | Partially defined operators, adjoints, closedness, self-adjointness, shifts, resolvents, unitary transport, relative perturbations, Kato–Rellich, graph cores and maximal multiplication/direct-sum constructions. |
| Forms | Hermitian and bounded forms, complete energy spaces, coercive representation, exact weak graphs, relative form perturbations, limits, form equivalence, direct-integral forms, and canonical forms associated with semibounded operators. |
| Spectra | Real and complex spectra and resolvent sets, genuine operator-domain eigenvalues, lower bounds, ground-energy infima and unitary invariance. |
| L² and Fourier analysis | Product and iterated L², tensor maps, measurable operator fields, physical Fourier transform, bounded-map naturality, modulation and momentum shears. |
| Bosonic QFT | Symmetric sectors, maximal creation and annihilation, number and field momentum, second quantization, Weyl operators, field closure and cores, number-domain covariance, weak CCR and operator CCR on their stated domains. |
| Auxiliary analysis | Weighted spaces and domains, approximation by cutoffs, and bounded block/Schur identities. |

The Fock implementation currently uses concrete three-dimensional boson momentum sectors. Its independence from a particular interaction does not mean that every construction has already been generalized to an arbitrary one-particle measure space.

`Froehlich` supplies the coefficients, full and fiber Hamiltonians, their forms and domains, representation changes, cutoff convergence, Gross foundations, basic symmetries and coupling conversions. The paper-specific conclusions remain downstream work: the sharp GW regularity conclusions and the absence-of-eigenvalues argument are not asserted as theorems of this foundational library. The source correspondence does not assert formal equivalence between every carrier and declaration of the reference paper repositories.

### Names, files and future papers

The naming follows Mathlib conventions: `UpperCamelCase` for modules, namespaces and types; `lowerCamelCase` for mathematical objects; and `snake_case` for theorem names, retaining the spelling of established concepts such as `isSelfAdjoint`. Namespaces carry the context: `Fock.field`, `Fiber.hamiltonian`, and `Full.hamiltonian` remain short. Each source file has a mathematical module introduction, with related results kept together in comparatively short modules.

The development library can continue growing. A completed paper repository will contain a **frozen copy of the required transitive library sources**, together with dependency pins, verification records and the originating library revision. Later library changes will not modify an existing paper snapshot. The contribution and snapshot rules are described in [CONTRIBUTING.md](CONTRIBUTING.md).

## Provenance and license

The library reorganizes and extends mathematical foundations from these reference formalizations:

- [The Fröhlich Hamiltonian](https://github.com/PolaronFormalization/The-Froehlich-Hamiltonian).
- [Absence of eigenvalues at weak coupling](https://github.com/PolaronFormalization/Absence-of-eigenvalues-at-weak-coupling).

The paper repositories are reference sources, not build dependencies. [SOURCES.md](SOURCES.md) records exact reference revisions, mathematical correspondence and comparison boundaries. The verification record describes the checked library itself.

Licensed under [Apache-2.0](LICENSE).
