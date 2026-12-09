#!/usr/bin/env python3
"""Regenerate complete umbrella imports for the mathematical library."""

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
        umbrella = "module\n\n" + "\n".join(imports)
        umbrella += f"\n\n/-!\n# {title}\n\n{description}\n-/\n"
        (ROOT / f"{layer}.lean").write_text(umbrella, encoding="utf-8")

    print("Updated the two library umbrella modules.")


if __name__ == "__main__":
    update()
