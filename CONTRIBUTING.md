# Library conventions

## Layers

`MathPhys` may import Mathlib and its own modules. It must not import or
refer to the Fröhlich model or a paper. `Froehlich` may import `MathPhys`
and its own modules. Paper-specific work belongs outside these libraries
until it has an independent reason to be promoted. Old repositories are
read-only references, never dependencies of a release.

## Names and mathematical notation

Follow Lean 4 / Mathlib conventions:

- Modules, namespaces, types, structures and predicates: `UpperCamelCase`.
- Functions and mathematical objects: `lowerCamelCase`.
- Theorems and lemmas: `snake_case`, retaining the casing of named concepts
  (`number_isSelfAdjoint`, `eq_of_le_of_isSelfAdjoint`, not an invented spelling).
- Use the uniform suffix `isSelfAdjoint` for the self-adjointness predicate
  and `isClosed` for closedness. Keep existing Mathlib namespaces and names
  in their upstream spelling.
- Use conventional variables (`A`, `H`, `q`, `u`, `ψ`, `α`, `P`, `Λ`, `K`).
- Prefer natural namespaces and dot notation; avoid encoding the module
  hierarchy twice in names. Avoid proof-plan identifiers and redundant
  prefixes. Reuse an existing Mathlib definition whenever it is adequate.
- Prefer a short, explicit theorem to a large conjunction or a proposition
  wrapper that hides the actual research statement.

## Files and documentation

Use the pinned Lean module system: `module`, explicit `public import`, and
public declarations. Use `@[expose]` where a definition must unfold for
downstream proofs; an opaque interface with public action lemmas can be
preferable for constructions with private helpers.

One coherent mathematical subject per file. Aim for roughly 100–300 lines
or fewer when natural; do not fragment a tightly connected argument just to
hit a limit. Use a short `/-! ... -/` mathematical module docstring in every
Lean file and `/-- ... -/` on every significant public definition and major
theorem. Explain mathematical meaning, normalization, domains and hypotheses,
not the development history. Minimize imports and keep proof-only helpers
private where possible. Do not create empty modules for planned results.

## Verification

Compile every increment with the pinned Lean and Mathlib versions. No
unfinished proof terms, user-added axioms, unsafe trust shortcuts, or
unproved domain claims. Run `bash scripts/check.sh` to build every module and inspect the axiom
dependencies of every project declaration, including private and generated
declarations (only `propext`, `Classical.choice`, `Quot.sound` are allowed). Compare definitions and
recover all clauses of the two prior target results before claiming parity.
In particular, do not claim a full-to-fiber decomposition before its domain
and measurability conditions have been established.

## Model conventions

Use `α : ℝ≥0`, `v_α(k) = √α/‖k‖`, point value zero at the origin, closed
UV cutoff balls and the phase `exp(-i k·x)`. Preserve the scalar vacuum
and the sectorwise Hilbert norm. For signed `g`, use `α = g²` and the proved parity/identity equivalence
in `Froehlich/Coupling`; preserve its exact domain and sign conventions.

The library is the canonical editable source. Completed paper repositories
will contain immutable copies of the required transitive modules and the
build pins, with a record of the originating library revision. Never edit
a published snapshot as part of ordinary library maintenance.
