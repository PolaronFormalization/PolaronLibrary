#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

python3 scripts/check_sources.py
command -v lake >/dev/null || {
  echo "Lake is required; build and axiom checks not run." >&2
  exit 1
}

# Build every source module, including a module not yet in an umbrella.
# Python propagates a failed build or audit; no parsing of human output is used.
python3 - <<'PY'
from pathlib import Path
import os
import subprocess

modules = ["MathPhys", "Froehlich"]
for root in (Path("MathPhys"), Path("Froehlich")):
    if not root.is_dir():
        raise SystemExit(f"Missing source directory: {root}")
    modules.extend(".".join(path.with_suffix("").parts)
                   for path in sorted(root.rglob("*.lean")))
subprocess.run(["lake", "--wfail", "build", *modules], check=True)
audit = ["lake", "env", "lean", "--run", "verification/Axioms.lean"]
if output := os.environ.get("POLARON_AUDIT_OUTPUT"):
    audit.append(output)
subprocess.run(audit, check=True)
PY
