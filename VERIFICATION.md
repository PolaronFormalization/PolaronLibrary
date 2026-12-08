# Verification — PolaronLibrary 0.2.1

**Passed on 8 December 2026.** A clean project rebuild and exhaustive axiom audit
checked the delivered mathematical sources with the pinned Lean and Mathlib
versions.

## Results

| Check | Result |
| --- | --- |
| Fresh project build | Passed; project build outputs removed first |
| Library modules, including two umbrella roots | **412** |
| Mathematical source files | **410** |
| Project declarations audited | **5,772** |
| Build warnings / errors | **0 / 0**; warnings fail the build |
| Unfinished proofs or new library axioms | **None** |
| Permitted axiom dependencies | `propext`, `Classical.choice`, `Quot.sound` only |
| Private and generated declarations | Included in the audit |
| Exact dependency revisions | Checked before and after the build |
| General/model layer boundaries and import cycles | Passed |
| Complete umbrella imports | Passed |
| Source changes during verification | None |
| Mathematical source lines | 35,811 |
| Median / largest mathematical file | 84 / 226 lines |

The general layer contains 261 mathematical files; the model layer
contains 149. Each has one additional umbrella module. Every mathematical
file has a module docstring, and there are no empty planning modules.

## Reproduce the check

From the repository root, with the pinned toolchain available:

```sh
lake exe cache get
python3 scripts/verify.py --clean
```

The second command removes only this project's `.lake/build` and retains
pinned dependency caches. It builds **every source module**, using
`lake --wfail build`, then imports every project module with private declaration
data and audits all declarations owned by those modules. An unreferenced private
unfinished proof or library axiom also fails the check.

[verification/Axioms.lean](verification/Axioms.lean) rejects new library axioms,
unsafe mathematical declarations, and any recursively collected axiom outside
the permitted three. Its executable loader uses Lean's trusted compiler API;
that verification program is not imported by the mathematical libraries.
[check_sources.py](scripts/check_sources.py) separately checks module
organization, documentation, complete umbrellas, layer boundaries, import
cycles and prohibited proof/trust constructs.

The machine-readable [result.json](verification/result.json) records the exact
SHA-256 hashes of all mathematical sources, build pins and verification code,
alongside versions, dependency commits, actual counts and the build-log hash.
The script refuses a successful report if those inputs change during the run.
A failed new run replaces any previous success report.

The full output is [build.log](verification/build.log). Its final audit lines are:

```text
Axiom audit passed: 5772 declarations in 412 source modules.
Allowed axioms: propext, Classical.choice, Quot.sound.
```

The GitHub workflow in [.github/workflows/verify.yml](.github/workflows/verify.yml)
runs the same command after setup. The successful run recorded here was
performed locally in the build workspace. GitHub Actions will repeat the check
when this source is pushed.

## Toolchain and scope

- Lean: `leanprover/lean4:v4.36.0-rc2`; compiler commit
  `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`.
- Lake: `5.0.0-src+b35cb10`.
- Mathlib: `9bac2d0692944a775113f7c130fd5e5b4608a854`.
- All nine dependency repositories match [lake-manifest.json](lake-manifest.json).
- Verification started at `2026-12-08T14:20:18+00:00` and finished at
  `2026-12-08T14:23:45+00:00`.

The checked sources include the independently constructed full and fiber
Hamiltonians, their direct integral and position/Fourier/LLP comparisons,
cutoff limits and complete domains, Gross transforms and cores, spectra,
symmetries and signed coupling, together with the general mathematical layer.

Compilation and axiom auditing establish the formal proofs of the actual Lean
statements. Mathematical faithfulness is reviewed through the concrete spaces,
coefficients, fields and graph characterizations in [REVIEW.md](REVIEW.md).
The two paper conclusions belong in their downstream repositories.
