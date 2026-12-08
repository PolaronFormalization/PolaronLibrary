# Verification — completed mathematical and Fröhlich foundations

**Status: passed.** Verified on 8 December 2026.

The release check rebuilt both library targets after `lake clean PolaronLibrary`,
using Lean `leanprover/lean4:v4.36.0-rc2` and Mathlib
`9bac2d0692944a775113f7c130fd5e5b4608a854`. The pinned dependency cache was
retained; every project module was regenerated from source. No source edits
were made after this clean build. Documentation and this report were then updated.

## Recorded results

| Check | Result |
| --- | --- |
| Structural source checks, import layers and acyclicity | Passed |
| Compilation of every source module | Passed |
| Build warnings / errors | 0 / 0 |
| Source modules including the two umbrellas | 376 |
| Mathematical files excluding umbrellas | 374 |
| MathPhys / Froehlich mathematical files | 251 / 123 |
| Mathematical source lines | 33,492 |
| Median / maximum mathematical file length | 87 / 226 lines |
| Exhaustively audited project kernel declarations | 5,474 |
| Permitted transitive axiom dependencies | `propext`, `Classical.choice`, `Quot.sound` only |
| New axiom declarations, unfinished proofs or unsafe mathematics | None |
| Original reference worktrees | Unmodified |

The complete output is [verification/build.log](verification/build.log).
[verification/result.json](verification/result.json) records the exact pins,
counts, source hashes, verification-program hashes and build-log digest.
[STRUCTURE.md](STRUCTURE.md) indexes every mathematical source file.

## Audit coverage

`scripts/check.sh` discovers and builds every Lean source module in both layers,
including a module accidentally omitted from an umbrella. The source check
rejects unfinished proofs, trust bypasses, new axioms, forbidden imports and
model references in the general layer. It also requires mathematical module
documentation and checks the local import graph.

`verification/Axioms.lean` imports the full private module data and inspects
ownership in Lean's environment. Every project-owned kernel declaration is
audited, including private helpers, generated declarations and declarations in
pre-existing namespaces. Unused new axioms are rejected as well. The audit fails
on unavailable modules or declaration data, an empty audit, unsafe mathematical
declarations, `sorryAx`, or any other axiom outside the three-name whitelist.

The audit's own environment-loading IO entry point is marked `unsafe`, as required
by Lean's loader. It is verification tooling outside the mathematical libraries,
not an imported mathematical declaration or a proof axiom. Ordinary Lean
compilation checks the mathematical proofs.

## Verified foundation scope

| Area | Principal verified content |
| --- | --- |
| General operator theory | Actual adjoints, scalar shifts, closed inverses, nonreal resolvents and bounds, resolvents below lower energy bounds, Kato–Rellich and exact core transport |
| Forms and operators | Construction and uniqueness of self-adjoint form-associated operators; canonical energy completion of a given semibounded self-adjoint operator, recovering that entire original operator |
| Spectra and block algebra | Real/complex resolvent sets and spectra, domain-sensitive eigenvalues, unitary invariance, reality and lower bounds; bounded Schur inverse/kernel identities and completion of the square |
| Fock creation and annihilation | Maximal domains, mutual adjoints, closedness, number bounds, weak CCR and exact norm identity on the entire number-root domain, all three operator CCR identities on `D(N)` |
| Ordinary field | Actual initial number-root-domain operator, essential self-adjointness, genuine self-adjoint graph closure, exact weak graph/domain, finite-particle and exponential-vector cores |
| Weyl and momentum | Actual exponential-vector construction, Weyl relation and continuity, number and momentum graph identities, support cutoffs and singular-annihilation convergence tools |
| Free Hamiltonians | Exact maximal fiber and independent physical multipliers, complete weighted form domains and literal finite-sector graph cores |
| Canonical interactions | Actual cutoff fields with coefficient `√α/‖k‖`; singular form limits, relative bounds and auxiliary-split independence |
| Full physical Hamiltonian | Definition from its own position-space ultraviolet-limit form, self-adjointness, complete weak and limit graph characterizations |
| LLP decomposition | Actual physical Fourier/gauge unitary and proved equality with the separately defined direct integral, including a single globally L² fiber action |
| Finite-cutoff domains | Exact free operator domains and literal free-plus-field action for both fibers and the full physical Hamiltonian |
| Ultraviolet convergence | Norm-resolvent convergence, with bound `48√(4πα/Λ)` for sufficiently large cutoff at the common coercive parameter, uniformly in momentum and for the full physical operator |
| Gross representation | Actual full and fiber Weyl unitaries, explicit dressed action and forms, singular annihilation limit, scalar shift, Kato–Rellich bounds and exact free dressed domains |
| Interacting domains and cores | Whole-operator conjugacy and `u ∈ D(H) ↔ Uu ∈ D(H₀)`; inverse Gross transport of actual free graph cores, for both fibers and the physical full Hamiltonian |
| Coupling conventions | Actual signed cutoff/singular forms, associated operators, proved identity/parity equivalence at `α=g²`, complete domains, resolvents, spectra and eigenvalue consequences |
| Real symmetries | Actual momentum reflection relating `P` and `-P`, and independent scalar conjugation at fixed `P`, including complete fiber operator graphs |

The main model endpoints are:

```lean
Froehlich.Full.llp_hamiltonian
Froehlich.Fiber.cutoffHamiltonian_domain_eq_free
Froehlich.Full.cutoffHamiltonian_domain_eq_free
Froehlich.Fiber.Gross.transform_hamiltonian
Froehlich.Fiber.Gross.mem_domain_iff
Froehlich.Full.Gross.transform_hamiltonian
Froehlich.Full.Gross.mem_domain_iff
Froehlich.Fiber.Gross.original_hasCore
Froehlich.Full.Gross.original_hasCore
Froehlich.Signed.Fiber.hamiltonian_eq
Froehlich.Signed.Full.hamiltonian_eq
```

## Mathematical review and its limits

Independent review checked coupling, scalar vacuum, sector normalization,
creation factors, physical phase, Fourier normalization, LLP shear, the Gross
sign and product order, energy shift, entire maximal domains, actual operator
construction and global L² conditions. It found no remaining semantic blocker
for the stated foundation scope. The physical Hamiltonian is associated with
its independently constructed physical form; neither its interacting LLP
identity nor its Gross identity is assumed as model input.

The full Gross domain is established using uniform integrated graph estimates
and an actual global Kato–Rellich argument. It is not inferred solely from
pointwise equality of the individual fiber domains. The field closure is proved
self-adjoint using actual adjoint deficiency equations and particle-cutoff
bounds, rather than assuming the desired self-adjoint generator.

The Fock carrier is concrete over `L²(ℝ³)`. The spectral infimum is `sInf`;
nonemptiness is explicit whenever a result interprets it as a finite bottom.
The Schur layer is bounded general block theory. Paper-specific physical
compressions and estimates are separate downstream developments.

This verification certifies the two base layers, not either completed paper
migration. The GW fractional/domain regularity conclusions and the absence of
eigenvalues argument remain paper work. A Lean equivalence between every legacy
and new carrier is not claimed. [REVIEW.md](REVIEW.md) identifies the principal
definitions and endpoint statements for the user's mathematical review.

Both original repositories were checked clean at their recorded revisions:

- The Fröhlich Hamiltonian: `d9bc5305084d8ed4c0fbf507d6d44620e36629a9`.
- Absence of eigenvalues: `3108f80264a36b5b5ca04bb0beb1db113b9ecbe6`.

## Reproduce

With Elan, Git and Python 3 installed:

```sh
lake exe cache get
lake clean PolaronLibrary
bash scripts/check.sh
```

When adding or renaming mathematical modules, regenerate the complete umbrellas
and file index with `python3 scripts/update_index.py` before the release check.
