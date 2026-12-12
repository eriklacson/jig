#!/usr/bin/env bash
# Check script for plan 03-reviewer-fixes. Usage: check.sh T-1 | T-2 | format
# Exit 0 only if the named check passes. Run from anywhere inside the repo.
# "format" replaces the format part of plan 02's T-2 check (decision 0005). The gate runs it.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
TASK="${1:-}"

python3 -I - "$TASK" <<'PY'
import re, subprocess, sys
from pathlib import Path

task = sys.argv[1]
PROMPT = "harness/reviewers/architecture.reviewer.md"
REVIEW = re.compile(r"^docs/reviews/\d{4}-[a-z0-9]+(-[a-z0-9]+)*\.review\.md$")
DECISIONS = {
    "docs/decisions/0001-save-reviews-outside-plan.decision.md": ["docs/reviews/"],
    "docs/decisions/0002-reviewer-at-plan-and-verify.decision.md": ["PLAN", "VERIFY"],
    "docs/decisions/0003-review-checklist-heading.decision.md": ["Review checklist"],
    "docs/decisions/0004-vocabulary-reviewer-terms.decision.md": ["VOCABULARY.md"],
    "docs/decisions/0005-replace-02-format-check.decision.md": ["02-architecture-reviewer", "T-2", "check.sh format"],
}
FIELDS = ["**Status:** Accepted", "**Date:** ", "**Context:** ", "**Decision:** ", "**Consequences:** ", "**Affects:** "]


def fail(msg):
    print(f"FAIL {task}: {msg}")
    sys.exit(1)


def read(path):
    try:
        return Path(path).read_text(encoding="utf-8")
    except FileNotFoundError:
        fail(f"{path} not found")


def format_once():
    r = subprocess.run(["git", "ls-files", "-co", "--exclude-standard"], capture_output=True, text=True)
    files = [f for f in r.stdout.splitlines() if not f.startswith(("harness/drafts/", "harness/plans/"))]
    holders = [f for f in files if Path(f).is_file() and "findings_count:" in Path(f).read_text(encoding="utf-8", errors="ignore")]
    if PROMPT not in holders:
        fail(f"the review format is missing from {PROMPT}")
    stray = sorted(f for f in holders if f != PROMPT and not REVIEW.match(f))
    if stray:
        fail(f"the review format must live only in {PROMPT} and saved reviews; also found in: {stray}")


if task == "format":
    format_once()

elif task == "T-1":
    for path, phrases in DECISIONS.items():
        text = read(path)
        num = Path(path).name[:4]
        if not re.match(rf"^# {num} — \S", text):
            fail(f"{path} must start with '# {num} — <title>'")
        for f in FIELDS + phrases:
            if f not in text:
                fail(f"{path} does not contain: {f}")
        affects = re.search(r"^\*\*Affects:\*\* (.+)$", text, re.M)
        if not affects or not affects.group(1).strip():
            fail(f"{path} has an empty Affects line")
    format_once()

elif task == "T-2":
    readme = read("harness/reviewers/README.md")
    if "A person records" not in readme:
        fail("harness/reviewers/README.md does not say that a person records the test result")
    if "\nRecord the result in the scope" in readme:
        fail("harness/reviewers/README.md still tells the reader to record the result, without saying who")
    row = re.search(r"^\| OpenCode \|.*$", readme, re.M)
    if not row:
        fail("harness/reviewers/README.md has no OpenCode row")
    sure = row.group(0).rstrip(" |").split("|")[-1]
    if "Official docs" in sure or "via search" not in sure or "Not yet confirmed" not in sure:
        fail(f"the OpenCode 'How sure' cell must say 'via search' and 'Not yet confirmed', not 'Official docs': {sure.strip()!r}")
    top = read("README.md")
    if "Tested in Claude Code on 2026-12-12" not in top or "Not yet tested in any tool" in top:
        fail("README.md must say the reviewer was tested in Claude Code on 2026-12-12")

else:
    print("usage: check.sh T-1|T-2|format")
    sys.exit(2)

print(f"PASS {task}")
PY
