#!/usr/bin/env bash
# Fail unless name, version, description, and license agree across the four
# plugin manifests, and each skills/*/SKILL.md metadata.version matches.
# Python 3 standard library only.
set -euo pipefail

cd "$(dirname "$0")/.."

python3 - << 'PY'
import json
import sys
from collections import Counter
from pathlib import Path

manifests = (
    "plugin.json",
    ".claude-plugin/plugin.json",
    ".cursor-plugin/plugin.json",
    ".codex-plugin/plugin.json",
)
fields = ("name", "version", "description", "license")


def fail(message):
    print(message)
    raise SystemExit(1)


def load(path):
    file = Path(path)
    try:
        data = json.loads(file.read_text(encoding="utf-8"))
    except FileNotFoundError:
        fail(f"{path}: file is missing")
    except json.JSONDecodeError as exc:
        fail(f"{path}: invalid JSON ({exc})")
    if not isinstance(data, dict):
        fail(f"{path}: manifest must be an object")
    values = {}
    for field in fields:
        value = data.get(field)
        if not isinstance(value, str) or not value.strip():
            fail(f"{path}: missing {field}")
        values[field] = value
    return values


loaded = {path: load(path) for path in manifests}
for field in fields:
    counts = Counter(item[field] for item in loaded.values())
    if len(counts) == 1:
        continue
    expected = counts.most_common(1)[0][0]
    for path, item in loaded.items():
        if item[field] != expected:
            print(f"{path}: {field} is {item[field]!r}, expected {expected!r}")
    raise SystemExit(1)

version = next(iter(loaded.values()))["version"]
skills = sorted(Path("skills").glob("*/SKILL.md"))
if not skills:
    fail("skills: no SKILL.md files")

for skill in skills:
    rel = skill.as_posix()
    lines = skill.read_text(encoding="utf-8").splitlines()
    if not lines or lines[0] != "---":
        fail(f"{rel}: missing frontmatter")
    found = None
    in_metadata = False
    for line in lines[1:]:
        if line.strip() == "---":
            break
        if line.startswith("metadata:"):
            in_metadata = True
            continue
        indented = line[:1] in (" ", "\t")
        if in_metadata and indented and line.strip().startswith("version:"):
            found = line.split(":", 1)[1].strip().strip("\"'")
        elif in_metadata and line and not indented:
            in_metadata = False
    if not found:
        fail(f"{rel}: missing metadata.version")
    if found != version:
        fail(f"{rel}: metadata.version is {found!r}, expected {version!r}")

label = "skill" if len(skills) == 1 else "skills"
print(f"manifests agree on {version} ({len(loaded)} files, {len(skills)} {label})")
PY
