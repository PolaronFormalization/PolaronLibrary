# PolaronLibrary — Lean 4 formalization of the Fröhlich Hamiltonian

A Lean 4 library for the mathematical definition and analysis of the Fröhlich polaron Hamiltonian. It provides reusable functional analysis, mathematical quantum field theory, and the construction and basic properties of the full and fiber Hamiltonians.

Much of the mathematics is based on M. Griesemer and A. Wünsch, [*Self-Adjointness and Domain of the Fröhlich Hamiltonian*](https://arxiv.org/abs/1508.02533) (2016).

The full and fiber Fröhlich Hamiltonians are formally given by

$$
\begin{aligned}
H_\alpha &= -\Delta_x+N+\phi(G_{\alpha,x}),\qquad
H_\alpha(P) =(P-P_f)^2+N+\phi(v_\alpha), \qquad P\in \mathbb R^3,
\end{aligned}
$$

where

$$
v_\alpha(k)=\frac{\sqrt\alpha}{|k|},\qquad
G_{\alpha,x}(k)=e^{-ik\cdot x}v_\alpha(k),\qquad \alpha\geq 0.
$$

Here, $N$ and $P_f$ are the phonon number and momentum operators acting on the bosonic Fock space, and $\phi(f)=a^\dagger(f)+a(f)$. The full operator acts on $\mathcal H=L^2(\mathbb R^3;\mathcal F)$, while the fibers act on $\mathcal F$ at fixed total momentum $P$. The singular interactions are defined as ultraviolet limits of regularized quadratic forms.

## Main results

We denote the free Hamiltonians by $H_0=-\Delta_x+N$ and
$H_0(P)=(P-P_f)^2+N$. The following results are formalized for
every coupling $\alpha\geq0$ and total momentum $P\in\mathbb R^3$.

| Result | Lean declarations |
| --- | --- |
| **Construction and self-adjointness of the Hamiltonian.** <br> The full and fiber Hamiltonians are defined as the unique self-adjoimt, semi-bounded operators, associated with the quadratic forms obtained from the limits of the regularized quadratic forms with ultraviolet cutoff $\Lambda$. | Form convergence: [`full`](Froehlich/Full/Position/Form.lean#L37), [`fiber`](Froehlich/Fiber/Interaction.lean#L50). <br> Self-adjointness: [`full`](Froehlich/Full/Position/Hamiltonian.lean#L34), [`fiber`](Froehlich/Fiber/Hamiltonian.lean#L30). <br> Lower bounds: [`full`](Froehlich/Full/Position/Hamiltonian.lean#L84), [`fiber`](Froehlich/Fiber/Hamiltonian.lean#L60). |
| **Form domains.** <br> The Hamiltonians have the same form domains as their free counterparts: $Q(H_\alpha)=Q(H_0)$ and $Q(H_\alpha(P))=Q(H_0(P))$. | [`Full.Position.form_domain`](Froehlich/Full/Position/Form.lean#L103), [`Fiber.form_domain`](Froehlich/Fiber/Form.lean#L34). |
| **Cutoff Hamiltonians.** <br> For finite ultraviolet cutoffs, the Hamiltonians are given by the operator sums of the free Hamiltonians and the regularized fields, with operator domains $D(H_{\alpha,\Lambda})=D(H_0)$ and $D(H_{\alpha,\Lambda}(P))=D(H_0(P))$. | Operator sums: [`full`](Froehlich/Full/Position/CutoffDomain.lean#L63), [`fiber`](Froehlich/Fiber/CutoffDomain.lean#L60). <br> Operator domains: [`full`](Froehlich/Full/Position/CutoffDomain.lean#L71), [`fiber`](Froehlich/Fiber/CutoffDomain.lean#L68). |
| **Norm-resolvent convergence.** <br> As $\Lambda\to\infty$, the cutoff Hamiltonians converge to the singular Hamiltonians in the norm-resolvent sense. Quantitative error estimates are established at a common negative resolvent parameter, uniformly in the total momentum $P$. | Convergence: [`full`](Froehlich/Full/Position/CutoffLimit.lean#L39), [`fiber`](Froehlich/Fiber/CutoffConvergence.lean#L53). <br> Error estimates: [`full`](Froehlich/Full/Position/CutoffLimit.lean#L31), [`fiber`](Froehlich/Fiber/CutoffConvergence.lean#L30). |
| **Lee–Low–Pines decomposition.** <br> The LLP unitary $\mathcal L$ identifies the full Hamiltonian with the direct integral of the fibers: $\mathcal L H_\alpha\mathcal L^*=\int_{\mathbb R^3}^{\oplus}H_\alpha(P)\,dP$. The equality includes the complete operator domains. | [`Full.Position.llp_hamiltonian`](Froehlich/Full/Position/Hamiltonian.lean#L41), [`Decomposition.llp_hamiltonian`](Froehlich/Decomposition/Hamiltonian.lean#L30). <br> [`Direct-integral domain characterization`](Froehlich/Decomposition/Hamiltonian.lean#L56). |
| **Gross representation and operator domains.** <br> For a suitable dressing cutoff, the unitary Gross transformations $\mathcal U_\alpha$ and $U_\alpha$ conjugate the Hamiltonians to explicit dressed self-adjoint operators on the free operator domains.| Conjugation identities: [`full`](Froehlich/Full/Position/Gross/Hamiltonian.lean#L57), [`fiber`](Froehlich/Fiber/Gross/Hamiltonian.lean#L71). <br> Operator domains: [`full`](Froehlich/Full/Position/Gross/Hamiltonian.lean#L73), [`fiber`](Froehlich/Fiber/Gross/Hamiltonian.lean#L77). |
| **Coupling conventions and symmetries.** <br> At zero coupling, the Hamiltonians reduce to the free operators. The signed coupling convention $v_g(k)=g/\lVert k\rVert$, with $g\in\mathbb R$, is unitarily equivalent to the canonical convention at $\alpha=g^2$. Momentum reflection and complex conjugation symmetries of the fibers are also established. | Zero coupling: [`full`](Froehlich/Full/Position/Zero.lean#L48), [`fiber`](Froehlich/Fiber/Zero.lean#L30). <br> Signed coupling: [`full`](Froehlich/Coupling/Position.lean#L69), [`fiber`](Froehlich/Coupling/Fiber.lean#L74). <br> Symmetries: [`reflection`](Froehlich/Fiber/ReflectionOperator.lean#L41), [`conjugation`](Froehlich/Fiber/ConjugationOperator.lean#L73). |

The construction of the full Hamiltonian, its form domain and its
norm-resolvent approximation correspond to Theorem 2.2 of
[Griesemer and Wünsch](https://arxiv.org/abs/1508.02533).
The Gross representation and the characterization of the operator
domain correspond to their Theorems 3.4 and 3.7. In the present formalization, 
we prove these results only for the Fröhlich polaron model. Additionally, we prove the analogous results for the
indicidual fiber Hamiltonians and establish their relation to the full
Hamiltonian through the Lee–Low–Pines transformation.

## Library structure

The library consists of two layers: `MathPhys` for model-independent
mathematics and `Froehlich` for the concrete polaron model.

The conceptual dependency hierarchy is

```text
Mathlib
  ↓
MathPhys/   (Analysis and QFT)
  ↓
Froehlich/  (Full and fiber Hamiltonians and their properties)
```

<details>
<summary><strong>Selected source files</strong></summary>

```text
Mathlib
  │
  ▼
MathPhys/
├── Analysis/
│   ├── Operators/            Unbounded operator theory
│   │   ├── Adjoint.lean
│   │   ├── SelfAdjoint.lean
│   │   ├── Core.lean
│   │   ├── Resolvent.lean
│   │   └── KatoRellich.lean
│   │
│   ├── Forms/                Quadratic form theory
│   │   ├── Basic.lean
│   │   ├── EnergySpace.lean
│   │   ├── RelativeBound.lean
│   │   ├── AssociatedOperator.lean
│   │   ├── Representation.lean
│   │   └── UniformLimit.lean
│   │
│   ├── Spectral/             Spectral theory
│   ├── Measure/              L² spaces and integration
│   ├── Spaces/               Weighted spaces and Hilbert sums
│   ├── Fourier/              Fourier analysis
│   └── Series/               Convergence estimates
│
└── QFT/
    ├── Fock/                 Bosonic Fock space
    │   ├── Basic.lean
    │   ├── Sectors.lean
    │   ├── Number.lean
    │   ├── Momentum.lean
    │   ├── Creation.lean
    │   ├── Operators.lean
    │   ├── Field.lean
    │   ├── CCR.lean
    │   ├── SecondQuantization.lean
    │   └── Weyl.lean
    │
    └── ParticleField/        Particle–field systems
        ├── Basic.lean
        ├── Energy.lean
        ├── Free.lean
        ├── Field.lean
        ├── EnergyInteraction.lean
        ├── Momentum/
        └── LLP.lean
  │
  ▼
Froehlich/
├── FormFactor/               Fröhlich coefficient and cutoffs
├── Interaction/              Interaction estimates
│
├── Full/                     Full Hamiltonian
│   ├── Interaction.lean
│   ├── Form.lean
│   ├── Hamiltonian.lean
│   ├── Characterization.lean
│   ├── CutoffDomain.lean
│   ├── CutoffLimit.lean
│   ├── Position/
│   ├── Fourier.lean
│   └── Gross/
│
├── Fiber/                    Fiber Hamiltonians
│   ├── Free.lean
│   ├── Interaction.lean
│   ├── Form.lean
│   ├── Hamiltonian.lean
│   ├── Characterization.lean
│   ├── CutoffDomain.lean
│   ├── CutoffLimit.lean
│   └── Gross/
│
├── DirectIntegral/           Integrated fiber operators
├── Decomposition/            LLP identification
├── Gross/                    Dressing coefficients and estimates
└── Coupling/                 Signed-coupling equivalence
```

The tree shows selected source files, rather than an exhaustive import graph.

</details>

<details>
<summary><strong>Source overview — general mathematics and QFT</strong></summary>

| Directory | Mathematical content |
| --- | --- |
| [`Analysis/Operators`](MathPhys/Analysis/Operators) | Unbounded operators, adjoints, self-adjointness, cores, resolvents and perturbation theory |
| [`Analysis/Forms`](MathPhys/Analysis/Forms) | Sesquilinear forms, energy spaces, representation by self-adjoint operators, perturbations and limits |
| [`Analysis/Spectral`](MathPhys/Analysis/Spectral) | Spectra, eigenvalues, spectral bounds and unitary invariance |
| [`Analysis/Measure`](MathPhys/Analysis/Measure), [`Spaces`](MathPhys/Analysis/Spaces), [`Series`](MathPhys/Analysis/Series) | Product and weighted L² spaces, multipliers, Hilbert sums and convergence estimates |
| [`Analysis/Fourier`](MathPhys/Analysis/Fourier) | Fourier transforms, modulation and momentum transformations |
| [`QFT/Fock`](MathPhys/QFT/Fock) | Symmetric sectors, vacuum, creation and annihilation, number and field momentum, CCR, exponential vectors, Weyl operators and field closures |
| [`QFT/ParticleField`](MathPhys/QFT/ParticleField) | Particle–field spaces, free energy domains, position and momentum fields, and transformations between representations |

</details>

<details>
<summary><strong>Source overview — Fröhlich model</strong></summary>

| Directory | Mathematical content |
| --- | --- |
| [`FormFactor`](Froehlich/FormFactor), [`Interaction`](Froehlich/Interaction) | Fröhlich coefficient, cutoffs, integrability and relative form estimates |
| [`Full`](Froehlich/Full), [`Full/Position`](Froehlich/Full/Position) | Full Hamiltonian in electron momentum and position, forms, resolvents and domains |
| [`Fiber`](Froehlich/Fiber) | Fixed-momentum Hamiltonians, forms, resolvents, domains and symmetries |
| [`DirectIntegral`](Froehlich/DirectIntegral), [`Decomposition`](Froehlich/Decomposition) | Integrated fiber forms and operators, and LLP identification |
| [`Gross`](Froehlich/Gross), [`Full/Gross`](Froehlich/Full/Gross), [`Fiber/Gross`](Froehlich/Fiber/Gross) | Dressing coefficients, Gross unitaries, dressed Hamiltonians and exact operator domains |
| [`Coupling`](Froehlich/Coupling) | Equivalence of nonnegative and signed coupling conventions |

</details>

Selected general results include [`form representation theorem`](MathPhys/Analysis/Forms/Representation.lean#L110), [`Kato–Rellich theorem`](MathPhys/Analysis/Operators/KatoRellich.lean#L34), [`creation–annihilation adjoint identity`](MathPhys/QFT/Fock/Adjoints.lean#L21), [`canonical commutation relation`](MathPhys/QFT/Fock/CCR.lean#L63), [`Weyl relations`](MathPhys/QFT/Fock/Weyl.lean#L116) and [`essential self-adjointness of the field`](MathPhys/QFT/Fock/FieldSelfAdjoint.lean#L114).

The main operator definitions are [`Full.Position.hamiltonian`](Froehlich/Full/Position/Hamiltonian.lean#L31) (electron in position space), [`Full.hamiltonian`](Froehlich/Full/Hamiltonian.lean#L28) (electron in momentum space) and [`Fiber.hamiltonian`](Froehlich/Fiber/Hamiltonian.lean#L27) (fixed total momentum).

## Construction of the Hamiltonian in Lean

We trace the definition of the full Fröhlich Hamiltonian back to its constituent mathematical objects. For readability, namespace qualifications are shortened in the displayed Lean declarations.

### Hamiltonian

The definition of [`Full.Position.hamiltonian`](Froehlich/Full/Position/Hamiltonian.lean#L31)
in electron position space is

```lean
def hamiltonian (α : ℝ≥0) : Space →ₗ.[ℂ] Space :=
  (form α).associatedOperator
```

Here `Space` is the [particle–field Hilbert space](MathPhys/QFT/ParticleField/Basic.lean)
$L^2(\mathbb R^3;\mathcal F)$, and `→ₗ.[ℂ]` denotes a partially
defined complex-linear operator (`LinearPMap`). The density of the
Hamiltonian's domain follows from its proved self-adjointness.

The right-hand side applies the function
[`associatedOperator`](MathPhys/Analysis/Forms/AssociatedOperator.lean#L48)
to the form `form α`. This function belongs to the general analysis
library. It constructs the operator by inverting the resolvent of the
shifted form and removing the scalar shift. The
[representation theorem](MathPhys/Analysis/Forms/Representation.lean#L110)
proves that this is the unique self-adjoint operator associated with
the form.

It remains to identify the form `form α`.

### Quadratic form

The definition of [`form`](Froehlich/Full/Position/Form.lean#L67) is

```lean
def form (α : ℝ≥0) : CoerciveForm EnergySpace Space :=
  freeEnergyForm.perturb (interaction α) (interaction_hermitian α)
    (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (1 / 2 : ℝ) < 1)
    (Interaction.remainder_nonneg α)
    (interaction_relative_bound α)
```

The type [`CoerciveForm EnergySpace Space`](MathPhys/Analysis/Forms/Coercive.lean)
is a structure containing a continuous Hermitian sesquilinear form on
`EnergySpace`, a continuous and injective embedding of this space into
the physical Hilbert space `Space` with dense range, and the constants
and estimates making the shifted form equivalent to the squared norm
on `EnergySpace`. Together with completeness of both spaces, these
are the hypotheses used in the representation theorem.

The right-hand side applies the general form perturbation construction
[`perturb`](MathPhys/Analysis/Forms/RelativeBound.lean).
The resulting closed semibounded form is

$$
q_\alpha=q_0+b_\alpha,
$$

as established by [`form_apply`](Froehlich/Full/Position/Form.lean#L86).

The two principal ingredients are:

- **Free form $q_0$:** [`freeEnergyForm`](MathPhys/QFT/ParticleField/Energy.lean#L93)
  contains the form of the free operator $-\Delta_x+N$, its complete
  form space and its embedding into the physical Hilbert space.
- **Interaction form $b_\alpha$:** [`interaction`](Froehlich/Full/Position/Form.lean#L30)
  is the singular Fröhlich interaction, obtained as the ultraviolet
  limit of regularized interaction forms.

To apply the perturbation theorem, one proves that $b_\alpha$ is
Hermitian and satisfies the estimate

$$
|b_\alpha[\psi]|
\leq \frac12 q_0[\psi]+C_\alpha\|\psi\|^2
$$

on the free form domain, with $C_\alpha\geq 0$. The declarations
[`interaction_hermitian`](Froehlich/Full/Position/Form.lean#L33),
[`interaction_relative_bound`](Froehlich/Full/Position/Form.lean#L42)
and `Interaction.remainder_nonneg` supply these proofs. The coefficient
$1/2$ is a convenient relative bound strictly below one, not necessarily
the optimal relative bound.

#### Free form

The free form domain is

$$
Q(H_0)=D(|p|)\cap D(N^{1/2}),
\qquad H_0=-\Delta_x+N,
$$

equipped with the norm

$$
\|\psi\|_{Q(H_0)}^2
=\|\psi\|^2+\|p\psi\|^2+\|N^{1/2}\psi\|^2.
$$

In Lean, this form Hilbert space is represented by the type `EnergySpace`.
Rather than equipping a subspace of the physical Hilbert space with
a new norm, the library represents the form domain by a separate
Hilbert space and an embedding

$$
J:\mathrm{EnergySpace}\longrightarrow\mathcal H.
$$

The declaration [`energyEmbedding`](MathPhys/QFT/ParticleField/Energy.lean#L40)
defines $J$ by multiplication with

$$
(1+|p|^2+n)^{-1/2}
$$

in the $n$-phonon sector of the electron momentum representation,
followed by the inverse Fourier transform.

We use the same symbols for forms on the physical form domain and
their pullbacks along $J$. The declaration
[`freeForm`](MathPhys/QFT/ParticleField/Energy.lean#L73) is then

```lean
def freeForm : Form EnergySpace :=
  innerₛₗ ℂ - Form.pullbackInner energyEmbedding
```

In other words, for $u,v$ in `EnergySpace`,

$$
q_0(v,u)=\langle v,u\rangle-\langle Jv,Ju\rangle.
$$

The theorem [`energyDomain_iff`](MathPhys/QFT/ParticleField/EnergyDomain.lean#L37)
characterizes the range of $J$ by the exact weighted square-integrability
condition defining the free form domain.
Furthermore,
[`freeForm_physical_energy`](MathPhys/QFT/ParticleField/EnergyIdentity.lean#L101)
identifies the free form with the physical kinetic and number energy,

$$
q_0[u]=\|pJu\|^2+\|N^{1/2}Ju\|^2.
$$

#### Singular interaction

The definition of [`interaction`](Froehlich/Full/Position/Form.lean#L30)
is

```lean
def interaction (α : ℝ≥0) : Form EnergySpace :=
  (cutoffApproximation α).limit.toForm
```

The declaration
[`cutoffApproximation`](Froehlich/Full/Position/Approximation.lean#L81)
contains the family of cutoff interaction forms together with
their boundedness and convergence estimates. The limit is constructed
using the general [bounded-form convergence theory](MathPhys/Analysis/Forms/UniformLimit.lean).

Thus the singular interaction is defined by

$$
b_\alpha=\lim_{\Lambda\to\infty}b_{\alpha,\Lambda}.
$$

### Cutoff interaction and field operators

The definition of
[`cutoffInteraction`](Froehlich/Full/Position/Interaction.lean#L25)
is

```lean
def cutoffInteraction (α : ℝ≥0) (Λ : ℝ) : Form EnergySpace :=
  fieldForm (cutoffL2 α Λ)
```

The two ingredients are the particle–field interaction form
`fieldForm` and the ultraviolet-regularized Fröhlich coefficient
`cutoffL2`.

#### Form factor

The coefficient is defined in
[`formFactor`](Froehlich/FormFactor/Basic.lean#L25):

```lean
def formFactor (α : ℝ≥0) (k : Momentum) : ℝ :=
  Real.sqrt (α : ℝ) / ‖k‖
```

Its restriction to the closed ball of radius $\Lambda$ is
[`cutoffFormFactor`](Froehlich/FormFactor/Cutoff.lean#L22):

```lean
def cutoffFormFactor (α : ℝ≥0) (Λ : ℝ) (k : Momentum) : ℝ :=
  if ‖k‖ ≤ Λ then formFactor α k else 0
```

The declaration
[`cutoffL2`](Froehlich/FormFactor/Integrability.lean#L61)
realizes this coefficient as an element of the one-phonon Hilbert
space, using its proved square-integrability.

#### Field operator

The general Fock field
[`Fock.field`](MathPhys/QFT/Fock/Field.lean#L71)
is defined by

```lean
def field (f : OneParticleSpace) : Space →ₗ.[ℂ] Space where
  domain := (numberPower (1 / 2)).domain
  toFun := creationOnRoot f + annihilationOnRoot f
```

Here `Space` denotes the bosonic Fock space. The field is the
operator $\phi(f)=a^\dagger(f)+a(f)$ on $D(N^{1/2})$.

The underlying [creation and annihilation operators](MathPhys/QFT/Fock/Operators.lean)
are assembled from their
[normalized sector maps](MathPhys/QFT/Fock/Creation.lean)
on the [bosonic Fock space](MathPhys/QFT/Fock/Basic.lean).

The electron position enters through
[`smearing`](MathPhys/QFT/ParticleField/Field.lean#L28),
which multiplies the one-phonon function by $e^{-ik\cdot x}$.

The declaration
[`fieldForm`](MathPhys/QFT/ParticleField/EnergyInteraction.lean#L26)
constructs the Hermitian interaction form from the annihilation action.
Its equality with the creation-plus-annihilation pairing is proved in
[`fieldForm_apply`](MathPhys/QFT/ParticleField/EnergyInteraction.lean#L42).

In particular,
[`cutoffInteraction_apply`](Froehlich/Full/Position/Interaction.lean#L33)
establishes the physical expression

$$
b_{\alpha,\Lambda}(v,u)=
\int_{\mathbb R^3}
\langle (Jv)(x),
\phi(G_{\alpha,\Lambda,x})(Ju)(x)
\rangle_{\mathcal F}\,dx,
$$

where

$$
G_{\alpha,\Lambda,x}(k)=
e^{-ik\cdot x}
\frac{\sqrt\alpha}{|k|}
\mathbf{1}_{\{|k|\leq\Lambda\}}.
$$

### Characterization of the Hamiltonian

The preceding construction is brought together in the theorem
[`hamiltonian_graph_iff_limit`](Froehlich/Full/Position/Characterization.lean#L49):

```lean
theorem hamiltonian_graph_iff_limit (α : ℝ≥0) (x y : Space) :
    (x, y) ∈ (hamiltonian α).graph ↔
      ∃ u : EnergySpace, energyEmbedding u = x ∧
        ∀ v : EnergySpace,
          Tendsto
            (fun Λ : ℝ => freeForm v u + cutoffInteraction α Λ v u)
            atTop (𝓝 ⟪energyEmbedding v, y⟫_ℂ)
```

In mathematical terms, the pair $(\psi,\eta)$ belongs to the graph
of $H_\alpha$ if and only if $\psi=Ju$ for some $u$ in the form space
and

$$
\lim_{\Lambda\to\infty}
\big(q_0(v,u)+b_{\alpha,\Lambda}(v,u)\big)
=\langle Jv,\eta\rangle
$$

for every $v$ in the form space.

This characterizes the complete operator domain and action of the
Fröhlich Hamiltonian through its physical cutoff forms.

The analogous constructions in electron momentum space and at fixed
total momentum are characterized by the theorems
[`Full.hamiltonian_graph_iff_field_limit`](Froehlich/Full/Characterization.lean#L101)
and
[`Fiber.hamiltonian_graph_iff_field_limit`](Froehlich/Fiber/Characterization.lean#L45).


## Verification

The entire library is compiled with the pinned Lean and Mathlib versions, without `sorry` or additional axioms. The verification checks every source module and audits every project declaration for its transitive axiom dependencies. Only `propext`, `Classical.choice` and `Quot.sound` are permitted.

```sh
lake exe cache get
python3 scripts/verify.py --clean
```

See [GitHub Actions](https://github.com/PolaronFormalization/PolaronLibrary/actions).

The verification report (including source hashes and axiom dependencies) and the build log are available as artifacts of each verification run in [GitHub Actions](https://github.com/PolaronFormalization/PolaronLibrary/actions).

## Development conventions

`MathPhys` is model-independent; `Froehlich` may import it, not conversely. Follow Mathlib naming conventions, use focused modules with mathematical docstrings, and run the complete verification after changes. Exact reference revisions and source provenance are recorded in [verification/references.json](verification/references.json).

## License

[Apache 2.0](LICENSE).
