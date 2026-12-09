#!/usr/bin/env python3
"""Check source organization before Lean builds and audits the declarations.

This is a structural preflight. The Lean program in verification/Axioms.lean
checks logical dependencies, including private and generated declarations.
"""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
LAYERS = ("MathPhys", "Froehlich")


def mask_non_code(source: str) -> str:
    """Mask nested Lean comments and strings, preserving token boundaries."""
    result = list(source)
    i = 0
    while i < len(source):
        start = i
        if source.startswith("--", i):
            end = source.find("\n", i)
            i = len(source) if end < 0 else end
        elif source.startswith("/-", i):
            depth = 1
            i += 2
            while i < len(source) and depth:
                if source.startswith("/-", i):
                    depth += 1
                    i += 2
                elif source.startswith("-/", i):
                    depth -= 1
                    i += 2
                else:
                    i += 1
            if depth:
                raise ValueError("Unclosed block comment")
        elif source[i] == '"':
            i += 1
            while i < len(source):
                if source[i] == "\\":
                    i += 2
                elif source[i] == '"':
                    i += 1
                    break
                else:
                    i += 1
            else:
                raise ValueError("Unclosed string")
        else:
            i += 1
            continue
        for j in range(start, min(i, len(source))):
            if result[j] != "\n":
                result[j] = " "
    return "".join(result)


def check() -> None:
    paths = []
    errors = []
    for layer in LAYERS:
        if not (ROOT / layer).is_dir() or not (ROOT / f"{layer}.lean").is_file():
            errors.append(f"Missing library root: {layer}")
        paths.extend(sorted((ROOT / layer).rglob("*.lean")))
        if (ROOT / f"{layer}.lean").is_file():
            paths.append(ROOT / f"{layer}.lean")
    modules = {".".join(p.relative_to(ROOT).with_suffix("").parts): p for p in paths}
    graph = {}
    for name, path in modules.items():
        src = path.read_text(encoding="utf-8")
        if "/-!" not in src:
            errors.append(f"{name}: missing mathematical module documentation")
        try:
            code = mask_non_code(src)
        except ValueError as exc:
            errors.append(f"{name}: {exc}")
            code = ""
        if not re.match(r"\s*module\b", code):
            errors.append(f"{name}: use the pinned Lean module system consistently")
        if re.search(r"\b(sorry|admit|axiom|unsafe|implemented_by|extern|native_decide)\b", code):
            errors.append(f"{name}: unfinished proof or prohibited trust declaration")
        if re.search(r"debug\s*\.\s*skipKernelTC", code):
            errors.append(f"{name}: kernel checking must not be disabled")
        imports = re.findall(r"^[ \t]*(?:public\s+)?import\s+([\w.]+)[ \t]*$", code, re.M)
        graph[name] = [imp for imp in imports if imp in modules]
        for imp in imports:
            if imp.split(".")[0] in LAYERS and imp not in modules:
                errors.append(f"{name}: missing local import {imp}")
            if imp == "GW" or imp.startswith(("GW.", "Froehlich.Nodes.")):
                errors.append(f"{name}: imports an old paper module: {imp}")
            if name.split(".")[0] == "MathPhys" and imp.split(".")[0] == "Froehlich":
                errors.append(f"{name}: general mathematics imports the model layer")
        if name.split(".")[0] == "MathPhys" and re.search(r"\bFroehlich\b", code):
            errors.append(f"{name}: model-specific declaration in general mathematics")

    active, visited = set(), set()

    def visit(name):
        if name in active:
            errors.append(f"Local import cycle through {name}")
            return
        if name in visited:
            return
        active.add(name)
        for child in graph[name]:
            visit(child)
        active.remove(name)
        visited.add(name)

    for name in graph:
        visit(name)
    # A user importing either public root must receive the complete layer.
    # The build and audit also enumerate files independently of these roots.
    for layer in LAYERS:
        expected = {name for name in modules if name.startswith(layer + ".")}
        actual = set(graph.get(layer, []))
        missing = sorted(expected - actual)
        extra = sorted(actual - expected)
        if missing or extra:
            errors.append(
                f"{layer}: umbrella is out of date; run python3 scripts/update_index.py "
                f"(missing: {', '.join(missing) or 'none'}; "
                f"extra: {', '.join(extra) or 'none'})"
            )
    if errors:
        sys.exit("\n".join(errors))
    print(f"Source checks passed: {len(paths)} library modules; no forbidden layer imports or cycles.")


if __name__ == "__main__":
    check()

