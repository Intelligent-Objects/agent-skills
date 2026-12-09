#!/usr/bin/env bash
# Fail when the tree contains an email address, a machine nickname,
# a hosted-backend name, or an agent or ticket identifier.
# Pattern pieces are split so this file can be scanned with the same rules.
# A clean run does not prove the tree is free of secrets. Read the diff.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"

mode=${1:-scan}

python3 - "$mode" << 'PY'
import re
import sys
from pathlib import Path

mode = sys.argv[1]

email = re.compile(
    r"[A-Za-z0-9._%+\-]+"
    + "@"
    + r"[A-Za-z0-9.\-]+"
    + r"\."
    + r"[A-Za-z]{2,}"
)
# Published community contact. Any other address still fails.
published_contact = "hello" + "@" + "intelligentobjects.io"
machine = re.compile("mac" + r"\s+" + "mini", re.IGNORECASE)
hosted = re.compile("fire" + "base", re.IGNORECASE)
tracker_name = "lin" + "ear"
tracker = re.compile(
    r"(?:" + tracker_name + r"\.app" + r"|\b" + tracker_name + r"\b)",
    re.IGNORECASE,
)
agent = re.compile(r"\b" + "bc" + r"-" + r"[0-9a-fA-F]{8,}\b")
ticket = re.compile(r"\b[A-Z]{2,6}-\d{2,6}\b")

rules = (
    ("email", email),
    ("machine", machine),
    ("hosted-backend", hosted),
    ("tracker", tracker),
    ("agent-id", agent),
    ("ticket-id", ticket),
)

binary_suffixes = {
    ".png",
    ".jpg",
    ".jpeg",
    ".gif",
    ".webp",
    ".ico",
    ".pdf",
    ".zip",
    ".gz",
    ".woff",
    ".woff2",
    ".ttf",
    ".otf",
}


def email_hit(line):
    return any(match != published_contact for match in email.findall(line))


def scan_text(label, text):
    hits = []
    for number, line in enumerate(text.splitlines(), 1):
        for name, pattern in rules:
            if name == "email":
                matched = email_hit(line)
            else:
                matched = pattern.search(line)
            if matched:
                hits.append(f"{label}:{number}: {name}")
                break
    return hits


def scan_tree():
    failures = []
    root = Path(".")
    for path in sorted(root.rglob("*")):
        if ".git" in path.parts or not path.is_file() or path.is_symlink():
            continue
        rel = path.relative_to(root).as_posix()
        if path.suffix.lower() in binary_suffixes:
            continue
        data = path.read_bytes()
        if b"\0" in data:
            continue
        try:
            text = data.decode("utf-8")
        except UnicodeDecodeError:
            failures.append(f"{rel}: file is not UTF-8 text")
            continue
        failures.extend(scan_text(rel, text))
    return failures


def self_test():
    samples = [
        ("email", "user" + "@" + "example.com", True),
        ("public-contact", published_contact, False),
        (
            "public-contact-plus-other",
            published_contact + " " + "user" + "@" + "example.com",
            True,
        ),
        ("machine", "Mac" + " mini", True),
        ("hosted-backend", "fire" + "base", True),
        ("tracker", "lin" + "ear.app/team", True),
        ("agent-id", "bc" + "-" + "a1b2c3d4e5f67890", True),
        ("ticket-id", "IOC" + "-54", True),
        ("clean", "The answer is yes.", False),
    ]
    problems = []
    for name, text, should_fail in samples:
        hits = scan_text(name, text)
        if should_fail and not hits:
            problems.append(f"{name}: expected a hit")
        if not should_fail and hits:
            problems.append(f"{name}: expected a clean line")
    return problems


if mode == "--self-test":
    problems = self_test()
    if problems:
        print("\n".join(problems))
        print("Guardrail self-test failed.")
        sys.exit(1)
    print("Guardrail self-test passed.")
    sys.exit(0)

if mode != "scan":
    print(f"Unknown mode: {mode}")
    sys.exit(2)

failures = scan_tree()
if failures:
    print("\n".join(failures))
    print("Public guardrail failed.")
    print("A grep does not prove the tree is free of secrets. Review the diff.")
    sys.exit(1)

print("Public guardrail matched no email addresses, machine nicknames, hosted-backend names, or agent or ticket identifiers.")
print("This scan does not prove the tree is free of secrets. Review the diff before publishing.")
PY
