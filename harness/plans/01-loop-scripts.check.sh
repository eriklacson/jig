#!/usr/bin/env bash
# Check script for plan 01-loop-scripts. Usage: check.sh T-1 ... T-7
# Exit 0 only if the named task's check passes. Run from anywhere inside the repo.
# Set PYTHON to a Python that has pytest if the system python3 does not.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
TASK="${1:-}"
export PY="${PYTHON:-python3}"

python3 -I - "$TASK" <<'PY'
import os, re, subprocess, sys
from pathlib import Path

task = sys.argv[1]
PYBIN = os.environ["PY"]
TESTS = Path("harness/loop/tests/test_scope_check.py")
SCRIPTS = ["harness/loop/planlib.py", "harness/loop/approve.sh", "harness/loop/mark-done.sh", "harness/loop/scope-check.sh"]
CARRIED = SCRIPTS + [
    str(TESTS),
    "VOCABULARY.md",
    "harness/README.md",
    "harness/loop/README.md",
    "harness/plans/template.plan.md",
    ".claude/hooks/README.md",
    ".claude/loop.md",
    "harness/rules.md",
    "docs/scopes/template.scope.md",
    "BRANCHING.md",
    "AGENTS.md",
]
FORBIDDEN = re.compile(r"csflite|phase.?4|\barchitect\b|poetry|docs/specs|scope-template-check|scope-check-fixes", re.I)


def fail(msg):
    print(f"FAIL {task}: {msg}")
    sys.exit(1)


def run(*cmd):
    return subprocess.run(list(cmd), capture_output=True, text=True)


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


def pytest():
    r = run(PYBIN, "-m", "pytest", "-q", "harness/loop/tests")
    if r.returncode != 0:
        fail(f"harness tests failed with {PYBIN}:\n" + (r.stdout + r.stderr)[-2000:])


if task == "T-1":
    body = read(TESTS)
    count = len(re.findall(r"^def test_", body, re.M))
    if count < 34:
        fail(f"expected at least 34 tests, found {count}")
    if "docs/build.standards.md" not in body:
        fail("the test record should be docs/build.standards.md")
    m = FORBIDDEN.search(body)
    if m:
        fail(f"CSFLite-specific text in the tests: {m.group(0)!r}")

elif task == "T-2":
    missing = [s for s in SCRIPTS if not Path(s).exists()]
    if missing:
        fail("missing: " + ", ".join(missing))
    pytest()

elif task == "T-3":
    need("VOCABULARY.md", "harness/plans/<stub>/<stub>.plan.md", "harness/loop/approve.sh")
    need("harness/README.md", "approve.sh", "drafts/<stub>/")
    need("harness/loop/README.md", "`approve.sh <stub>`", "`mark-done.sh <stub> <task-id>`", "`scope-check.sh <file>")
    need("harness/plans/template.plan.md", "harness/plans/01-name/01-name.check.sh")
    need(".claude/hooks/README.md", "harness/plans/<stub>/<stub>.plan.md")
    need(".claude/loop.md", "harness/plans/<stub>/<stub>.plan.md")

elif task == "T-4":
    rules = read("harness/rules.md")
    for rid in ("P-1", "P-2", "P-5", "P-6", "P-11"):
        row = next((l for l in rules.splitlines() if l.startswith(f"| {rid} |")), None)
        if row is None:
            fail(f"no {rid} row in harness/rules.md")
        if "| installed |" not in row:
            fail(f"{rid} is not marked installed")
    if not re.search(r"^\| OI-1 \|", read("docs/scopes/template.scope.md"), re.M):
        fail("the scope template has no OI-1 example row")

elif task == "T-5":
    need("BRANCHING.md", "<type>/<stub>", "harness/<stub>")
    need("AGENTS.md", "BRANCHING.md", "harness/loop/approve.sh", "harness/loop/scope-check.sh", "Edit and Write")
    need("README.md", "approve.sh", "python3", "3.10")

elif task == "T-6":
    pc = read(".pre-commit-config.yaml")
    if "id: scope-check" not in pc or "harness/loop/scope-check.sh --all" not in pc:
        fail("pre-commit has no scope-check hook running scope-check.sh --all")
    need(".github/workflows/harness.yaml", "pytest", "harness/loop/tests", "harness/loop/scope-check.sh --all")
    r = run("bash", "harness/loop/scope-check.sh", "--all")
    if r.returncode != 0:
        fail("scope-check.sh --all failed:\n" + r.stdout + r.stderr)

elif task == "T-7":
    hits = []
    for f in CARRIED:
        for n, line in enumerate(read(f).splitlines(), 1):
            m = FORBIDDEN.search(line)
            if m:
                hits.append(f"{f}:{n}: {m.group(0)}")
    if hits:
        fail("CSFLite-specific text found:\n  " + "\n  ".join(hits[:20]))

else:
    print("usage: check.sh T-1 ... T-7")
    sys.exit(2)

print(f"PASS {task}")
PY
