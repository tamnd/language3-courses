#!/usr/bin/env python3
"""Test the schemas: each good example passes, and each bad example fails with the error that its first line names.

usage: uv run --no-project --with jsonschema==4.26.0 --with PyYAML==6.0.5 scripts/schema.py
"""

import json
import pathlib
import sys

import jsonschema
import yaml

FOLDER = pathlib.Path(__file__).resolve().parent.parent / "schema"
EXPECT = "# expect: "


def errors(schema, path):
    data = yaml.safe_load(path.read_text(encoding="utf-8"))
    return [e.message for e in jsonschema.Draft202012Validator(schema).iter_errors(data)]


def main():
    problems, bad_kinds, count = [], set(), 0
    schemas = {p.stem: json.loads(p.read_text(encoding="utf-8")) for p in sorted(FOLDER.glob("*.json"))}
    for kind, schema in schemas.items():
        jsonschema.Draft202012Validator.check_schema(schema)
        good = FOLDER / "examples/good" / f"{kind}.yaml"
        if not good.exists():
            problems.append(f"{kind}: no good example")
            continue
        problems += [f"{good.name}: {m}" for m in errors(schema, good)]
        count += 1
    for path in sorted((FOLDER / "examples/bad").glob("*.yaml")):
        # The longest name wins, because "pair-unit" and "unit" are both kinds.
        kind = max((k for k in schemas if path.stem.startswith(k + "-")), key=len, default=None)
        first = path.read_text(encoding="utf-8").splitlines()[0]
        if kind is None or not first.startswith(EXPECT):
            problems.append(f"{path.name}: the name starts with a kind, and the first line is \"{EXPECT}<text of the error>\"")
            continue
        found = errors(schemas[kind], path)
        if len(found) != 1 or first.removeprefix(EXPECT) not in found[0]:
            problems.append(f"{path.name}: expected one error with \"{first.removeprefix(EXPECT)}\", found {found}")
        bad_kinds.add(kind)
        count += 1
    problems += [f"{k}: no bad example" for k in schemas if k not in bad_kinds]
    for p in problems:
        print(p, file=sys.stderr)
    if not problems:
        print(f"schema: {len(schemas)} schemas, {count} examples")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
