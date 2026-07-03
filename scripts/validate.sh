#!/usr/bin/env bash
set -euo pipefail

xmllint --noout addon.xml resources/settings.xml .idea/*.xml .idea/inspectionProfiles/*.xml
python3 - <<'PY'
import ast
from pathlib import Path

for path in [Path("default.py"), Path("service.py"), *Path("resources/lib").glob("*.py")]:
    ast.parse(path.read_text(encoding="utf-8", errors="ignore"), filename=str(path))
print("PseudoTV XML and Python syntax checks passed")
PY
