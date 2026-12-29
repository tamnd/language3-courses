#!/usr/bin/env bash
# All checks of this repository. The workflow ci.yml runs this script. Run it before you open a pull request.
set -euo pipefail
cd "$(dirname "$0")/.."

# The course files need this version of lhb. Take a new version from the releases of tamnd/language3-agent, with its hash.
LHB="lhb @ https://github.com/tamnd/language3-agent/releases/download/v0.0.3/lhb-0.0.3-py3-none-any.whl#sha256=d6668cf8650c509d0d4147c968f7ed4cdd5d2618bfbab3e8ac52090a352eafef"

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
