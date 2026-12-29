#!/usr/bin/env bash
# All checks of this repository. The workflow ci.yml runs this script. Run it before you open a pull request.
set -euo pipefail
cd "$(dirname "$0")/.."

# The course files need this version of lhb. Take a new version from the releases of tamnd/language3-agent, with its hash.
LHB="lhb @ https://github.com/tamnd/language3-agent/releases/download/v0.1.1/lhb-0.1.1-py3-none-any.whl#sha256=76d8c9a1db6ca53e00382ca3a6b1527f6e46347c613475f279c76eeef5e933a8"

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
