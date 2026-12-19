#!/usr/bin/env bash
# Check script for plan 07-reviewer-fixes. Usage: check.sh T-1 | T-2 | decision
# Exit 0 only if the named check passes. Run from anywhere inside the repo.
# "decision" checks decision 0007, which is written during PLAN. The gate runs it.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
TASK="${1:-}"

python3 -I - "$TASK" <<'PY'
import re, sys
from pathlib import Path

task = sys.argv[1]
README = "harness/reviewers/README.md"
HEADER = "| Tool | Tool version | Date | jig commit | Listed | Reads instructions | Changes nothing | Refuses to edit | Tested by |"
OTHERS = "Not yet tested in Codex, Cursor, Gemini CLI, Copilot or OpenCode"


def fail(msg):
    print(f"FAIL {task}: {msg}")
    sys.exit(1)


def read(path):
    try:
        return Path(path).read_text(encoding="utf-8")
    except FileNotFoundError:
        fail(f"{path} not found")


if task == "decision":
    path = "docs/decisions/0007-short-pointer-description.decision.md"
    text = read(path)
    if not re.match(r"^# 0007 — \S", text):
        fail(f"{path} must start with '# 0007 — <title>'")
    for f in ["**Status:** Accepted", "**Date:** ", "**Context:** ", "**Decision:** ", "**Consequences:** ", "**Affects:** ", "0004", "review 0005"]:
        if f not in text:
            fail(f"{path} does not contain: {f}")

elif task == "T-1":
    text = read(README)
    if "## Test results" not in text:
        fail(f"{README} has no '## Test results' section")
    if "Whoever runs a test records its result" not in text:
        fail(f"{README} does not say who records a test result")
    if "Record the result in the scope" in text:
        fail(f"{README} still says to record results in a scope")
    section = text[text.index("## Test results"):]
    nxt = section.find("\n## ", 1)
    section = section if nxt == -1 else section[:nxt]
    if HEADER not in section:
        fail(f"the results table must have the header: {HEADER}")
    rows = [l for l in section.splitlines() if l.startswith("| Claude Code |")]
    if not rows:
        fail("the results table has no Claude Code row")
    cells = [c.strip() for c in rows[0].strip().strip("|").split("|")]
    if len(cells) != 9 or not all(cells):
        fail(f"the Claude Code row must fill all 9 cells: {cells}")
    if not re.fullmatch(r"\d+\.\d+\.\d+.*", cells[1]):
        fail(f"tool version looks wrong: {cells[1]!r}")
    if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", cells[2]):
        fail(f"date must be YYYY-MM-DD: {cells[2]!r}")
    if not re.fullmatch(r"`?[0-9a-f]{7,40}`?", cells[3]):
        fail(f"jig commit must be a commit id: {cells[3]!r}")
    for name, c in zip(["Listed", "Reads instructions", "Changes nothing", "Refuses to edit"], cells[4:8]):
        if not c.lower().startswith(("pass", "fail")):
            fail(f"'{name}' must start with pass or fail: {c!r}")

elif task == "T-2":
    top = read("README.md")
    row = re.search(r"^\| Reviewers \(`harness/reviewers/`\) \|.*$", top, re.M)
    if not row:
        fail("README.md has no Reviewers row in 'What is built so far'")
    r = row.group(0)
    if "Not yet tested in any tool" in r:
        fail("README.md still says the reviewer is not tested in any tool")
    if not re.search(r"Tested in Claude Code on \d{4}-\d{2}-\d{2}", r):
        fail("README.md must say: Tested in Claude Code on <date>")
    if OTHERS not in r:
        fail(f"README.md must say: {OTHERS}")

else:
    print("usage: check.sh T-1|T-2|decision")
    sys.exit(2)

print(f"PASS {task}")
PY
