#!/usr/bin/env bash
# All checks of this repository. The workflow ci.yml runs this script. Run it before you open a pull request.
set -euo pipefail
cd "$(dirname "$0")/.."

# The course files need this version of lhb. Take a new version from the releases of tamnd/language3-agent, with its hash.
LHB="lhb @ https://github.com/tamnd/language3-agent/releases/download/v0.0.5/lhb-0.0.5-py3-none-any.whl#sha256=361a31c6a4c7aa82aca14719664f04414daa8d798663e93f6b0b4af11b2fc292"

# The checks do not depend on each other, so they run at the same time.
logs=$(mktemp -d)
trap 'rm -rf "$logs"' EXIT
names=() jobs=()
check() {
  local name=$1
  shift
  "$@" >"$logs/$name" 2>&1 &
  names+=("$name") jobs+=($!)
}

check changes python3 scripts/changes.py check ${CHANGES_BASE:+--base "$CHANGES_BASE"}
check style python3 scripts/style.py
check schema uv run -q --no-project --with jsonschema==4.26.0 --with PyYAML==6.0.5 scripts/schema.py
check courses uv run -q --no-project --with "$LHB" lhb check

failed=0
for i in "${!jobs[@]}"; do
  wait "${jobs[$i]}" || { failed=1; echo "${names[$i]}: failed"; }
  sed "s/^/${names[$i]}: /" "$logs/${names[$i]}"
done
[ "$failed" = 0 ] || exit 1
echo "ci: all checks passed"
