#!/usr/bin/env bash
# All checks of this repository. The workflow ci.yml runs this script. Run it before you open a pull request.
set -euo pipefail
cd "$(dirname "$0")/.."

python3 scripts/changes.py check ${CHANGES_BASE:+--base "$CHANGES_BASE"}
python3 scripts/style.py
uv run -q --no-project --with jsonschema==4.26.0 --with PyYAML==6.0.5 scripts/schema.py
echo "ci: all checks passed"
