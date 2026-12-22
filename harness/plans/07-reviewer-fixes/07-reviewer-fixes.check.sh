#!/usr/bin/env bash
# Check script for plan 07-reviewer-fixes. Usage: check.sh T-1 | T-2 | decision
# Exit 0 only if the named check passes. Run from anywhere inside the repo.
# "decision" checks decision 0007, which is written during PLAN. The gate runs it.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
TASK="${1:-}"

python3 -I - "$TASK" <<'PY'
import re, subprocess, sys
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


def claude_rows(text):
    """The cells of every Claude Code row in the Test results section."""
    if "## Test results" not in text:
        return []
    section = text[text.index("## Test results"):]
    nxt = section.find("\n## ", 1)
    section = section if nxt == -1 else section[:nxt]
    rows = [l for l in section.splitlines() if l.startswith("| Claude Code |")]
    return [[c.strip() for c in r.strip().strip("|").split("|")] for r in rows]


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
    if "## How to test" not in text or text.index("## How to test") > text.index("## Test results"):
        fail("'## Test results' must come after '## How to test'")
    section = text[text.index("## Test results"):]
    nxt = section.find("\n## ", 1)
    section = section if nxt == -1 else section[:nxt]
    if HEADER not in section:
        fail(f"the results table must have the header: {HEADER}")
    rows = claude_rows(text)
    if not rows:
        fail("the results table has no Claude Code row")
    for cells in rows:
        if len(cells) != 9 or not all(cells):
            fail(f"a Claude Code row must fill all 9 cells: {cells}")
        if not re.fullmatch(r"\d+\.\d+\.\d+.*", cells[1]):
            fail(f"tool version looks wrong: {cells[1]!r}")
        if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", cells[2]):
            fail(f"date must be YYYY-MM-DD: {cells[2]!r}")
        sha = cells[3].strip("`")
        if not re.fullmatch(r"[0-9a-f]{7,40}", sha):
            fail(f"jig commit must be a commit id: {cells[3]!r}")
        # The commit must exist and be in this branch's history.
        known = subprocess.run(["git", "merge-base", "--is-ancestor", sha, "HEAD"], capture_output=True)
        if known.returncode != 0:
            fail(f"jig commit {sha} is not in the history of HEAD")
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
    m = re.search(r"Tested in Claude Code on (\d{4}-\d{2}-\d{2}): all four checks passed", r)
    if not m:
        fail("README.md must say: Tested in Claude Code on <date>: all four checks passed")
    if OTHERS not in r:
        fail(f"README.md must say: {OTHERS}")
    # The claim must match a Claude Code row with that date where all four checks passed.
    match = [c for c in claude_rows(read(README)) if len(c) == 9 and c[2] == m.group(1)]
    if not match:
        fail(f"{README} has no Claude Code row dated {m.group(1)}")
    if not any(all(x.lower().startswith("pass") for x in c[4:8]) for c in match):
        fail(f"the Claude Code row dated {m.group(1)} does not pass all four checks")

else:
    print("usage: check.sh T-1|T-2|decision")
    sys.exit(2)

print(f"PASS {task}")
PY
