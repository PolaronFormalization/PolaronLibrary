#!/usr/bin/env python3
"""Regenerate complete umbrella imports and the mathematical source index."""

from collections import defaultdict
from pathlib import Path
import re


ROOT = Path(__file__).resolve().parents[1]
LAYERS = {
    "MathPhys": (
        "General mathematical and QFT foundations",
        "Functional analysis, forms, operators, spectra, L² and Fourier constructions,\n"
        "and interaction-independent bosonic Fock and particle–field theory.\n"
        "This layer has no dependency on a particular Hamiltonian model.",
    ),
    "Froehlich": (
        "Canonical Fröhlich model foundations",
        "The canonical coefficients, full and fiber Hamiltonians, complete domains,\n"
        "ultraviolet limits, LLP and Gross representations, coupling conventions\n"
        "and basic symmetries. Paper-specific conclusions belong downstream.",
    ),
}


def update() -> None:
    groups = defaultdict(list)
    for layer, (title, description) in LAYERS.items():
        paths = sorted((ROOT / layer).rglob("*.lean"))
        if not paths:
            raise SystemExit(f"No mathematical sources in {layer}")
        imports = []
        for path in paths:
            relative = path.relative_to(ROOT)
            imports.append("public import " + ".".join(relative.with_suffix("").parts))
            source = path.read_text(encoding="utf-8")
            match = re.search(r"/-!\s*\n#\s+([^\n]+)", source)
            if not match:
                raise SystemExit(f"Missing mathematical module title: {relative}")
            groups[str(relative.parent)].append((relative, match.group(1).strip()))
        umbrella = "module\n\n" + "\n".join(imports)
        umbrella += f"\n\n/-!\n# {title}\n\n{description}\n-/\n"
        (ROOT / f"{layer}.lean").write_text(umbrella, encoding="utf-8")

    total = sum(map(len, groups.values()))
    lines = [
        "# Source hierarchy and mathematical index",
        "",
        f"This index covers all {total} mathematical source files in the two base layers.",
        "The two additional umbrella modules import every file in their layer.",
        "",
        "`MathPhys` contains reusable mathematics and QFT constructions; `Froehlich`",
        "specializes them to the canonical model. The general layer has no model imports.",
        "File titles below come from their mathematical module docstrings.",
        "",
        "The principal review endpoints are in [REVIEW.md](REVIEW.md).",
        "Run `python3 scripts/update_index.py` after adding or renaming modules.",
        "",
        "## Directory overview",
        "",
        "| Directory | Mathematical files |",
        "| --- | ---: |",
    ]
    directories = sorted(groups, key=lambda p: (0 if p.startswith("MathPhys") else 1, p))
    lines += [f"| `{directory}` | {len(groups[directory])} |" for directory in directories]
    for directory in directories:
        lines += ["", f"## {directory}", "", "| File | Mathematical content |", "| --- | --- |"]
        for path, title in groups[directory]:
            title = title.replace("|", r"\|")
            lines.append(f"| [{path.name}]({path.as_posix()}) | {title} |")
    (ROOT / "STRUCTURE.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Updated two umbrellas and the index of {total} mathematical files.")


if __name__ == "__main__":
    update()
