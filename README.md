# PolaronLibrary

A reusable Lean 4 library for the mathematical foundations of the Fröhlich polaron.

The aim of this project is to develop a common body of formally verified mathematics for the study of the Fröhlich Hamiltonian. Rather than reconstructing the underlying functional analysis and quantum field theory for each research paper, the library provides a single mathematical realization of the model on which subsequent formalizations can build.

The project is organized into two layers: **`MathPhys`**, containing model-independent mathematics and mathematical physics, and **`Froehlich`**, containing the foundations of the Fröhlich model. Paper-specific research results are developed separately.

## Mathematical setting

We consider the three-dimensional Fröhlich polaron. The one-phonon Hilbert space, bosonic Fock space and full particle–field Hilbert space are

$$
\mathfrak h=L^2(\mathbb R^3),\qquad
\mathcal F=\bigoplus_{n=0}^{\infty}L^2_{\mathrm{sym}}((\mathbb R^3)^n),\qquad
\mathcal H=L^2(\mathbb R^3;\mathcal F).
$$

The vacuum sector is $\mathbb C$. We use Lebesgue measure, the usual Hilbert direct-sum norm, creation normalization $\sqrt{n+1}$, and the field convention $\phi(f)=a^\dagger(f)+a(f)$. Inner products are conjugate-linear in their first argument.

The canonical coupling parameter is $\alpha\geq0$. The form factor and its position-dependent version are

$$
v_\alpha(k)=\frac{\sqrt\alpha}{|k|},\qquad
G_{\alpha,x}(k)=e^{-ik\cdot x}v_\alpha(k).
$$

The coefficient is set to zero at the origin. Ultraviolet cutoffs are defined by $v_{\alpha,\Lambda}=\mathbf 1_{\{|k|\leq\Lambda\}}v_\alpha$.

The two principal operators are the full Hamiltonian on $\mathcal H$ and the fiber Hamiltonians on $\mathcal F$:

$$
H_\alpha=p^2+N+\phi(G_{\alpha,x}),\qquad
H_\alpha(P)=(P-P_f)^2+N+\phi(v_\alpha).
$$

Here $p=-i\nabla_x$, $N$ is the number operator, $P_f$ is the field momentum and $P\in\mathbb R^3$ is the total momentum. The displayed expressions are formal operator expressions: the singular interactions are defined rigorously through quadratic forms and ultraviolet limits, not by treating $v_\alpha$ as an ordinary square-integrable smearing function.

## 1. General mathematics (`MathPhys`)

The first layer develops the mathematics required by the model, without introducing any Fröhlich-specific definitions or imports.

| Area | Formalized mathematics |
| --- | --- |
| Unbounded operators | Domains and graphs, adjoints, closedness, self-adjointness, resolvents, Kato–Rellich, operator cores, multiplication operators and direct integrals |
| Quadratic forms | Hermitian and semibounded forms, energy spaces, representation by self-adjoint operators, canonical forms, perturbations, convergence and unitary transport |
| Spectral theory | Real and complex spectra, resolvent sets, eigenvalues, spectral infima, spectral lower bounds and unitary invariance |
| Analysis | Weighted Hilbert spaces, $L^2$ products, integration, Fourier transforms, multipliers and convergence estimates |
| Bosonic Fock theory | Symmetric sectors, vacuum, exponential vectors, number and field momentum, creation and annihilation, their maximal domains and adjoints, CCR, self-adjoint field closures and Weyl unitaries |
| Particle–field theory | Full particle–field space, free kinetic and number energy, position-dependent fields, Weyl transformations and the Lee–Low–Pines transformation |

Unbounded operators are represented using Mathlib's `LinearPMap`. The representation theorem for forms constructs the associated operator with its entire graph, rather than only prescribing its action on a core. The Fock construction is concrete over $L^2(\mathbb R^3)$; it does not depend on the choice of interaction.

## 2. Foundations of the Fröhlich model (`Froehlich`)

### Construction and ultraviolet limit

The full Hamiltonian and the fiber Hamiltonians are constructed separately as the unique self-adjoint operators associated with their closed, semibounded forms. In particular, the physical full Hamiltonian is defined from its own position-space cutoff forms, not by inverse transport of the fiber family.

Their form domains are the corresponding free form domains:

$$
Q(H_\alpha)=D(|p|)\cap D(N^{1/2}),\qquad
Q(H_\alpha(P))=D(|P-P_f|)\cap D(N^{1/2}).
$$

For every finite ultraviolet cutoff, the operator domain is exactly the free operator domain and the action is the literal free-plus-field sum on that domain. At zero coupling, the complete operators reduce to their free counterparts. Norm-resolvent convergence as the cutoff is removed is proved, with a quantitative estimate uniform in total momentum.

### Full-to-fiber decomposition

The Lee–Low–Pines unitary is constructed using the physical Fourier transform with normalization $(2\pi)^{-3/2}$ and the gauge transformation $e^{ix\cdot P_f}$. Writing $\mathcal L=\mathcal F_x e^{ix\cdot P_f}$, the library proves

$$
\mathcal L H_\alpha\mathcal L^{-1}
=\int_{\mathbb R^3}^{\oplus}H_\alpha(P)\,dP.
$$

This is an equality of unbounded operators, including their domains. The direct-integral domain requires almost-everywhere membership in the fiber domains and a globally square-integrable representative of the fiber action.

### Gross transformation and operator domains

For sufficiently large dressing cutoff $K$, let

$$
b_{\alpha,K}(k)=-\mathbf 1_{\{|k|>K\}}
\frac{\sqrt\alpha}{|k|(1+|k|^2)}.
$$

The Gross unitaries are constructed from $W(-b_{\alpha,K})$ in the fibers and the corresponding position-dependent Weyl operator in the full space. The library chooses an admissible cutoff from proved estimates, uniformly in total momentum. Write $U_\alpha$ and $\mathcal U_\alpha$ for the resulting fiber and full unitaries.

The dressed Hamiltonians are constructed explicitly, including the singular annihilation term obtained as a cutoff limit, and proved self-adjoint on the free operator domains. The library proves the Gross conjugation identities and the domain formulas

$$
\begin{aligned}
D(H_\alpha(P))&=U_\alpha^{-1}D\bigl((P-P_f)^2+N\bigr),\\
D(H_\alpha)&=\mathcal U_\alpha^{-1}D(p^2+N).
\end{aligned}
$$

Concrete operator cores are also transported by the inverse Gross unitaries.

### Coupling conventions and symmetries

The signed convention $g/|k|$, $g\in\mathbb R$, is implemented through its own cutoff-limit forms. The corresponding Hamiltonians are proved unitarily equivalent to the canonical ones at $\alpha=g^2$, using the identity for $g\geq0$ and phonon parity $(-1)^N$ for $g<0$. These equivalences include the entire operator domains, resolvents, spectra and eigenvalue consequences. Momentum reflection and scalar conjugation symmetries of the fibers are also proved.

## Principal Lean declarations

The following definitions and theorems are direct entry points into the formalization. Each link points to its actual Lean source file.

| Mathematical object or result | Lean declaration |
| --- | --- |
| Associated self-adjoint operator | [`MathPhys.CoerciveForm.associatedOperator`](MathPhys/Analysis/Forms/AssociatedOperator.lean) |
| Bosonic Fock space | [`Fock.Space`](MathPhys/QFT/Fock/Basic.lean) |
| Creation and annihilation | [`Fock.creation`, `Fock.annihilation`](MathPhys/QFT/Fock/Operators.lean) |
| Self-adjoint field closure | [`Fock.fieldClosure`](MathPhys/QFT/Fock/FieldSelfAdjoint.lean) |
| Full Hamiltonian | [`Froehlich.Full.hamiltonian`](Froehlich/Full/Hamiltonian.lean) |
| Fiber Hamiltonian | [`Froehlich.Fiber.hamiltonian`](Froehlich/Fiber/Hamiltonian.lean) |
| Physical cutoff-limit graph | [`Froehlich.Full.hamiltonian_graph_iff_limit`](Froehlich/Full/Characterization.lean) |
| Fiber cutoff-limit graph | [`Froehlich.Fiber.hamiltonian_graph_iff_limit`](Froehlich/Fiber/Characterization.lean) |
| LLP operator identity | [`Froehlich.Full.llp_hamiltonian`](Froehlich/Full/Hamiltonian.lean) |
| Full Gross identity and domain | [`Froehlich.Full.Gross.transform_hamiltonian`, `domain_eq`](Froehlich/Full/Gross/Hamiltonian.lean) |
| Fiber Gross identity and domain | [`Froehlich.Fiber.Gross.transform_hamiltonian`, `domain_eq`](Froehlich/Fiber/Gross/Hamiltonian.lean) |
| Signed-coupling equivalence | [`Froehlich.Signed.Fiber.hamiltonian_eq`](Froehlich/Coupling/Fiber.lean), [`Froehlich.Signed.Full.hamiltonian_eq`](Froehlich/Coupling/Full.lean) |

See [REVIEW.md](REVIEW.md) for a more detailed guide to the mathematical conventions, actual definitions and main theorem statements.

## Repository structure

```text
MathPhys/
├── Analysis/
│   ├── Operators/
│   ├── Forms/
│   ├── Spectral/
│   ├── Measure/
│   ├── Spaces/
│   ├── Fourier/
│   └── Series/
└── QFT/
    ├── Fock/
    └── ParticleField/
Froehlich/
├── FormFactor/
├── Interaction/
├── Gross/
├── Full/
│   └── Gross/
├── Fiber/
│   └── Gross/
└── Coupling/
```

The dependency direction is `Mathlib → MathPhys → Froehlich → paper-specific mathematics`. Neither library imports any paper repository. The umbrella modules `MathPhys.lean` and `Froehlich.lean` import their respective layers; focused imports are preferred for new development. For the complete source-file index, see [STRUCTURE.md](STRUCTURE.md).

The library uses consistent mathematical naming, short and focused source files, and a module docstring explaining the content of each mathematical file. Development conventions are described in [CONTRIBUTING.md](CONTRIBUTING.md).

## Building and verification

The project pins Lean `v4.36.0-rc2` and Mathlib revision `9bac2d0692944a775113f7c130fd5e5b4608a854`, with transitive dependencies recorded in `lake-manifest.json`.

With Git, [Elan](https://github.com/leanprover/elan) and Python 3 installed, run from the repository root:

```sh
lake exe cache get
lake clean PolaronLibrary
bash scripts/check.sh
```

The first build requires network access. The verification script checks the source hierarchy, builds every library module and audits every project-owned kernel declaration, including private helpers and generated declarations.

The foundations snapshot was verified on 8 December 2026:

| Check | Recorded result |
| --- | ---: |
| Lean source modules (including umbrella imports) | 376 |
| Audited project declarations | 5,474 |
| Build warnings / errors | 0 / 0 |
| Unfinished proofs or additional axioms | None |
| Median / maximum mathematical file length | 87 / 226 lines |

Only Lean's three standard foundational axioms are permitted: `propext`, `Classical.choice` and `Quot.sound`. The complete recorded results, build log and source hashes are in [VERIFICATION.md](VERIFICATION.md) and [verification/](verification/). Compilation and the axiom audit verify the formal statements; mathematical fidelity is a separate review of the definitions and theorem statements.

## Relation to the paper formalizations

The library builds on and reorganizes mathematics from two existing formalizations:

- [The Fröhlich Hamiltonian: self-adjointness and domain](https://github.com/PolaronFormalization/The-Froehlich-Hamiltonian).
- [Absence of excited eigenvalues at weak coupling](https://github.com/PolaronFormalization/Absence-of-eigenvalues-at-weak-coupling).

The original repositories are independent of this library and have not been modified in its development. Exact reference revisions and source correspondence are documented in [SOURCES.md](SOURCES.md).

The present version establishes the common model foundations. It does **not** yet include the migrated sharp fractional/domain regularity conclusions of the first paper or the weak-coupling spectral exclusion theorem of the second. Nor does it claim a formal equivalence between every old and new Hilbert-space representation. Reusable results discovered during later paper developments may be incorporated into the canonical library.

Each completed paper formalization will contain a frozen copy of its required library modules, together with the original library revision, pinned dependencies and its own verification record. This preserves independent reproducibility while allowing the common library to evolve.

## License

[Apache License 2.0](LICENSE).
