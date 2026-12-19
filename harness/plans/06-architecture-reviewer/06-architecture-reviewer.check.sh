#!/usr/bin/env bash
# Check script for plan 06-architecture-reviewer. Usage: check.sh T-1 ... T-4
# Exit 0 only if the named task's check passes. Run from anywhere inside the repo.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
TASK="${1:-}"

python3 -I - "$TASK" <<'PY'
import re, subprocess, sys
from pathlib import Path

task = sys.argv[1]
PROMPT = "harness/reviewers/architecture.reviewer.md"
# A saved review holds the format line too. It is an instance of the format, not a copy (review 0001, F-1).
REVIEW = re.compile(r"^docs/reviews/\d{4}-[a-z0-9]+(-[a-z0-9]+)*\.review\.md$")
POINTER_LINE = f"Read `{PROMPT}` and follow it exactly. It is your full instructions."
KINDS = ["invariant_violation", "standard_violation", "missing_required_element", "unstandardized_pattern"]
HEADINGS = [
    "## Your role",
    "## What you read",
    "## The core rule",
    "## Finding kinds",
    "## What you do not do",
    "## The review you return",
]
# Each pointer file: its path, and the lines that make it read-only in that tool.
POINTERS = {
    ".claude/agents/architecture-reviewer.md": ["name: architecture-reviewer", "tools: Read, Grep, Glob"],
    ".codex/agents/architecture-reviewer.toml": ['name = "architecture-reviewer"', 'sandbox_mode = "read-only"', "developer_instructions ="],
    ".cursor/agents/architecture-reviewer.md": ["name: architecture-reviewer", "readonly: true"],
    ".gemini/agents/architecture-reviewer.md": ["name: architecture-reviewer", "kind: local", "tools:", "read_file", "grep_search"],
    ".github/agents/architecture-reviewer.agent.md": ["name: architecture-reviewer", "tools: ['read', 'search']"],
    ".opencode/agents/architecture-reviewer.md": ["mode: subagent", "permission:", "edit: deny", "bash: deny"],
}
WRITE_TOOLS = re.compile(r"\b(Edit|Write|Bash|NotebookEdit|write_file|replace|run_shell_command|edit|execute)\b")
PROJECT_TEXT = re.compile(r"csflite|bd portal|drizzle|neon|organizationid|src/lib|product team|asana|design-standards", re.I)
TOOL_TEXT = re.compile(r"claude|codex|cursor|gemini|copilot|opencode|\.github/", re.I)


def fail(msg):
    print(f"FAIL {task}: {msg}")
    sys.exit(1)


def read(path):
    try:
        return Path(path).read_text(encoding="utf-8")
    except FileNotFoundError:
        fail(f"{path} not found")


def need(path, *phrases):
    text = read(path)
    for p in phrases:
        if p not in text:
            fail(f"{path} does not contain: {p}")
    return text


def repo_files():
    r = subprocess.run(["git", "ls-files", "-co", "--exclude-standard"], capture_output=True, text=True)
    return [f for f in r.stdout.splitlines() if not f.startswith(("harness/drafts/", "harness/plans/"))]


if task == "T-1":
    body = need(PROMPT, *HEADINGS, *KINDS, "block", "flag", "read-only", "AGENTS.md", "Review checklist", "findings_count:", "docs/reviews/")
    last = -1
    for h in HEADINGS:
        i = body.index(h)
        if i < last:
            fail(f"headings out of order at: {h}")
        last = i
    for name, pattern in (("project", PROJECT_TEXT), ("coding tool", TOOL_TEXT)):
        m = pattern.search(body)
        if m:
            fail(f"{PROMPT} names a {name}: {m.group(0)!r}")

elif task == "T-2":
    for path, lines in POINTERS.items():
        text = need(path, POINTER_LINE, *lines)
        if len(text.splitlines()) > 25:
            fail(f"{path} is longer than 25 lines; a pointer must not repeat the prompt")
        for k in KINDS + ["findings_count", "## "]:
            if k in text:
                fail(f"{path} repeats the prompt: {k!r}")
        if path.endswith(".md"):
            m = re.match(r"\A---\n(.*?)\n---\n", text, re.S)
            if not m:
                fail(f"{path} has no frontmatter")
            front = m.group(1)
            if "description:" not in front:
                fail(f"{path} has no description")
            tools = re.findall(r"^tools:.*$", front, re.M)
            for t in tools:
                w = WRITE_TOOLS.search(t)
                if w:
                    fail(f"{path} allows a write tool: {w.group(0)!r}")
        elif 'description =' not in text:
            fail(f"{path} has no description")
    holders = sorted(f for f in repo_files() if Path(f).is_file() and "findings_count:" in Path(f).read_text(encoding="utf-8", errors="ignore"))
    stray = [f for f in holders if f != PROMPT and not REVIEW.match(f)]
    if PROMPT not in holders or stray:
        fail(f"the review format must live only in {PROMPT} and in saved reviews; also found in: {stray}")

elif task == "T-3":
    need("docs/reviews/README.md", "<NNNN>-<name>.review.md", "Open", "Fixed", "Accepted", "Won't Fix", PROMPT)
    need("harness/reviewers/README.md", "## How to test", *POINTERS.keys(),
         "Claude Code", "Codex", "Cursor", "Gemini CLI", "Copilot", "OpenCode")

elif task == "T-4":
    agents = need("AGENTS.md", PROMPT, "docs/reviews/")
    for stage in ("PLAN", "VERIFY"):
        row = re.search(rf"^\| {stage} \|.*$", agents, re.M)
        if not row or "reviewer" not in row.group(0):
            fail(f"the {stage} row in AGENTS.md does not mention the reviewer")
    never = agents[agents.index("## What you must never change"):]
    never = never[: never.index("\n## ", 1)]
    if "docs/reviews/" not in never:
        fail("'What you must never change' does not allow saving a review in docs/reviews/")
    need("README.md", "harness/reviewers/", "docs/reviews/", ".codex/", ".cursor/", ".gemini/", ".opencode/", ".github/agents/")

else:
    print("usage: check.sh T-1|T-2|T-3|T-4")
    sys.exit(2)

print(f"PASS {task}")
PY
