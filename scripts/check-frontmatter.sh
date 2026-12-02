#!/usr/bin/env bash
# Validate skills/*/SKILL.md against the Agent Skills frontmatter rules.
# https://agentskills.io/specification
# Requires Python 3 and PyYAML.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"

python3 - << 'PY'
import sys
from pathlib import Path

try:
    import yaml
except ImportError:
    print("PyYAML is required to validate skill frontmatter.")
    sys.exit(1)

NAME_MAX = 64
DESCRIPTION_MAX = 1024
COMPATIBILITY_MAX = 500
STRING_FIELDS = ("name", "description", "license", "compatibility", "allowed-tools")


class FrontmatterError(Exception):
    pass


class UniqueKeyLoader(yaml.SafeLoader):
    pass


def construct_unique_mapping(loader, node):
    loader.flatten_mapping(node)
    mapping = {}
    for key_node, value_node in node.value:
        key = loader.construct_object(key_node, deep=False)
        if key in mapping:
            raise FrontmatterError(f"duplicate key: {key}")
        mapping[key] = loader.construct_object(value_node, deep=False)
    return mapping


UniqueKeyLoader.add_constructor(
    yaml.resolver.BaseResolver.DEFAULT_MAPPING_TAG,
    construct_unique_mapping,
)


def load_frontmatter(text: str):
    if not text.startswith("---\n"):
        raise FrontmatterError("SKILL.md must start with ---")
    lines = text.splitlines()
    end = None
    for index in range(1, len(lines)):
        if lines[index] == "---":
            end = index
            break
    if end is None:
        raise FrontmatterError("frontmatter is missing its closing ---")
    raw = "\n".join(lines[1:end])
    try:
        data = yaml.load(raw, Loader=UniqueKeyLoader)
    except yaml.YAMLError as exc:
        raise FrontmatterError(f"invalid YAML: {exc}") from exc
    if not isinstance(data, dict):
        raise FrontmatterError("frontmatter must be a mapping")
    return data


def valid_name(name: str) -> bool:
    if not 1 <= len(name) <= NAME_MAX:
        return False
    if name.startswith("-") or name.endswith("-") or "--" in name:
        return False
    for char in name:
        if char == "-":
            continue
        if char.isdigit():
            continue
        if char.isalpha() and char.islower():
            continue
        return False
    return True


def require_string(field: str, value) -> None:
    if not isinstance(value, str):
        raise FrontmatterError(f"{field} must be a string")


def validate_skill(directory: Path) -> None:
    skill_md = directory / "SKILL.md"
    readme = directory / "README.md"
    if not skill_md.is_file():
        raise FrontmatterError("missing SKILL.md")
    if not readme.is_file():
        raise FrontmatterError("missing README.md")
    data = load_frontmatter(skill_md.read_text(encoding="utf-8"))
    for field in ("name", "description"):
        if field not in data:
            raise FrontmatterError(f"missing {field}")
    for field in STRING_FIELDS:
        if field in data:
            require_string(field, data[field])
    name = data["name"]
    if not valid_name(name):
        raise FrontmatterError(
            "name must be 1-64 lowercase letters, numbers, or hyphens, "
            "and must not start, end, or repeat a hyphen"
        )
    if name != directory.name:
        raise FrontmatterError(
            f"name {name!r} does not match the folder {directory.name!r}"
        )
    description = data["description"]
    if description.strip() == "" or not 1 <= len(description) <= DESCRIPTION_MAX:
        raise FrontmatterError("description must be 1-1024 characters")
    if "compatibility" in data:
        compatibility = data["compatibility"]
        if not 1 <= len(compatibility) <= COMPATIBILITY_MAX:
            raise FrontmatterError("compatibility must be 1-500 characters")
    if "license" in data and data["license"].strip() == "":
        raise FrontmatterError("license must not be empty")
    if "allowed-tools" in data and data["allowed-tools"].strip() == "":
        raise FrontmatterError("allowed-tools must not be empty")
    if "metadata" in data:
        metadata = data["metadata"]
        if not isinstance(metadata, dict):
            raise FrontmatterError("metadata must be a map of strings")
        for key, value in metadata.items():
            if not isinstance(key, str) or not isinstance(value, str) or value.strip() == "":
                raise FrontmatterError(f"metadata.{key} must be a non-empty string")


def main() -> int:
    skills = Path("skills")
    if not skills.is_dir():
        print("skills/ is missing")
        return 1
    failures = []
    skill_dirs = []
    for child in sorted(skills.iterdir(), key=lambda path: path.name):
        if child.name == ".gitkeep":
            continue
        if child.is_symlink() or not child.is_dir():
            failures.append(f"{child.as_posix()}: skills/ must contain one directory per skill")
            continue
        skill_dirs.append(child)
    if not skill_dirs and not failures:
        failures.append("skills/ has no skills")
    for directory in skill_dirs:
        try:
            validate_skill(directory)
        except FrontmatterError as exc:
            failures.append(f"{directory.as_posix()}: {exc}")
    if failures:
        print("\n".join(failures))
        return 1
    print(f"validated {len(skill_dirs)} skill{'s' if len(skill_dirs) != 1 else ''}")
    return 0


sys.exit(main())
PY
