#!/usr/bin/env bash
# Check script for plan 04-bash-rules. Usage: check.sh T-1 | T-2 | T-3
# Exit 0 only if the named task's check passes. Run from anywhere inside the repo.
# Compares against a fixed base commit, so it still tests the real change after merge.
# Mutation runs happen in a temporary copy. The real repo is never touched.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
TASK="${1:-}"

python3 -I - "$TASK" <<'PY'
import json, re, subprocess, sys, tempfile
from pathlib import Path

task = sys.argv[1]
STUB = "04-bash-rules"
BASE = "7bdec6e156dfb3b1626f7092bfc73dcb7461564a"
SETTINGS = ".claude/settings.json"
TEST = "harness/loop/tests/test_settings.py"
SCOPE = f"docs/scopes/{STUB}.scope.md"
AGENTS, README = "AGENTS.md", "README.md"
CHANGEABLE = {SETTINGS, TEST, AGENTS, README, SCOPE, "harness/plans/CURRENT"}
CHANGEABLE_DIRS = (f"harness/drafts/{STUB}/", f"harness/plans/{STUB}/")
NEW_TESTS = ["test_no_broad_bash_allow_rules", "test_approve_asks_first", "test_allow_never_names_approve"]
REMOVED = ["Bash(poetry *)", "Bash(npm *)", "Bash(npx *)", "Bash(pytest *)", "Bash(python *)"]
ADDED = ["Bash(python3 -m pytest *)", "Bash(bash harness/loop/scope-check.sh *)", "Bash(harness/loop/scope-check.sh *)",
         "Bash(bash harness/loop/mark-done.sh *)", "Bash(harness/loop/mark-done.sh *)", "Bash(bash harness/plans/*)"]
ASK = ["Bash(bash harness/loop/approve.sh *)", "Bash(harness/loop/approve.sh *)", "Bash(./harness/loop/approve.sh *)",
       "Bash(python3 -I harness/loop/planlib.py approve *)"]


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


def at_base(path):
    r = run("git", "show", f"{BASE}:{path}")
    if r.returncode != 0:
        fail(f"cannot read {path} at base {BASE}: {r.stderr.strip()}")
    return r.stdout


def base_settings():
    return json.loads(at_base(SETTINGS))


def expected_settings():
    """The base settings with the plan's changes: removed rules out, new allow rules in their place, ask list added."""
    s = base_settings()
    p = s["permissions"]
    allow = p["allow"]
    at = allow.index(REMOVED[0])
    allow = [r for r in allow if r not in REMOVED]
    allow[at:at] = ADDED
    new = {}
    for key, value in p.items():
        if key == "deny":
            new["ask"] = list(ASK)
        new[key] = allow if key == "allow" else value
    s["permissions"] = new
    return s


def changed_files():
    names = run("git", "diff", "--name-only", BASE).stdout.split()
    names += run("git", "ls-files", "--others", "--exclude-standard").stdout.split()
    return sorted(set(names))


def only_allowed_changes():
    bad = [n for n in changed_files() if n not in CHANGEABLE and not n.startswith(CHANGEABLE_DIRS)]
    if bad:
        fail("files outside this plan changed: " + ", ".join(bad))


def functions(text):
    """Map each top-level test function name to its full text, decorators included."""
    out = {}
    for m in re.finditer(r"^((?:@[^\n]*\n)*)def (\w+)\(.*?(?=^@|^def |\Z)", text, re.M | re.S):
        out[m.group(2)] = m.group(0).rstrip()
    return out


def test_on(test_text, settings):
    """Run `test_text` against `settings` in a temporary copy. Returns (exit code, output)."""
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        (root / ".claude").mkdir()
        (root / SETTINGS).write_text(json.dumps(settings, indent=2), encoding="utf-8")
        (root / TEST).parent.mkdir(parents=True)
        (root / TEST).write_text(test_text, encoding="utf-8")
        r = run(sys.executable, "-m", "pytest", "-q", "-o", "addopts=", "-p", "no:cacheprovider",
                str(root / TEST), "--rootdir", str(root))
        return r.returncode, (r.stdout + r.stderr)[-1500:]


def t1():
    only_allowed_changes()
    new = read(TEST)
    new_fns, old_fns = functions(new), functions(at_base(TEST))
    for name in NEW_TESTS:
        if name not in new_fns:
            fail(f"{name} not found in {TEST}")
    for name, body in old_fns.items():
        if new_fns.get(name) != body:
            fail(f"existing test {name} changed or was removed")
    code, out = test_on(new, base_settings())
    if code != 1:
        fail(f"{TEST} must fail (exit 1) on the base settings, got exit {code}:\n{out}")
    good = expected_settings()
    code, out = test_on(new, good)
    if code != 0:
        fail(f"{TEST} must pass on the planned settings, got exit {code}:\n{out}")

    def changed(key, add=None, remove=None):
        s = json.loads(json.dumps(good))
        lst = s["permissions"].setdefault(key, [])
        if remove:
            lst.remove(remove)
        if add:
            lst.append(add)
        return s

    broad = ["Bash", "Bash(*)", "Bash(python *)", "Bash(python3 *)", "Bash(python3:*)", "Bash(python3 -m *)",
             "Bash(npm *)", "Bash(npm run *)", "Bash(npx *)", "Bash(node *)", "Bash(poetry *)", "Bash(poetry run *)",
             "Bash(poetry run python *)", "Bash(pytest *)", "Bash(bash *)", "Bash(sh *)", "Bash(uv run *)",
             "Bash(git *)", "Bash(sudo *)", "Bash(env *)", "Bash(docker *)", "Bash(make *)", "Bash(pip *)"]
    for rule in broad:
        if test_on(new, changed("allow", add=rule))[0] == 0:
            fail(f"{TEST} passes with {rule} in the allow list")
    for rule in ASK:
        if test_on(new, changed("ask", remove=rule))[0] == 0:
            fail(f"{TEST} passes when the ask rule {rule} is missing")
    for rule in ["Bash(bash harness/loop/approve.sh *)", "Bash(python3 harness/loop/planlib.py *)"]:
        if test_on(new, changed("allow", add=rule))[0] == 0:
            fail(f"{TEST} passes when the allow list names {rule}")
    for rule in ["Bash(poetry run pytest *)", "Bash(poetry run python -m pytest *)", "Bash(npm test *)",
                 "Bash(poetry run ruff check *)", "Bash(git status -s)", "Bash(make test)"]:
        code, out = test_on(new, changed("allow", add=rule))
        if code != 0:
            fail(f"{TEST} fails on the narrow project rule {rule}:\n{out}")
    print(f"PASS {task}: the new tests fail on the base settings, pass on the planned ones, catch every broad or "
          "missing rule, allow narrow project rules, and the old tests are unchanged")


def t2():
    only_allowed_changes()
    try:
        real = json.loads(read(SETTINGS))
    except json.JSONDecodeError as e:
        fail(f"{SETTINGS} is not valid JSON: {e}")
    if real != expected_settings():
        fail(f"{SETTINGS} differs from the planned settings:\n" + json.dumps(real["permissions"], indent=2))
    if list(real["permissions"]) != ["allow", "ask", "deny"]:
        fail(f"{SETTINGS} lists must be in the order allow, ask, deny")
    r = run(sys.executable, "-m", "pytest", "-q", "-p", "no:cacheprovider", "harness/loop/tests")
    if r.returncode != 0:
        fail("harness tests fail:\n" + (r.stdout + r.stderr)[-1500:])
    print(f"PASS {task}: {SETTINGS} matches the plan and all harness tests pass")


def t3():
    only_allowed_changes()
    agents, readme = read(AGENTS), read(README)
    for n in ["only decides whether to ask", "`approve.sh` always asks", "can still write any file", "sandbox"]:
        if n not in agents:
            fail(f"{AGENTS} does not say '{n}'")
    step5 = [l for l in readme.splitlines() if l.startswith("5. Follow the jig template")]
    if len(step5) != 1:
        fail("README.md step 5 of 'Add jig to a repo you already have' not found")
    for n in ["`Bash(poetry run pytest *)`", "`Bash(python *)`"]:
        if n not in step5[0]:
            fail(f"README.md step 5 does not mention {n}")
    if json.loads(read(SETTINGS)) != expected_settings():
        fail(f"{SETTINGS} no longer matches the plan")
    print(f"PASS {task}: AGENTS.md says what shell rules can and cannot do, and README.md step 5 says to add narrow rules")


{"T-1": t1, "T-2": t2, "T-3": t3}.get(task, lambda: (print(f"unknown task '{task}'"), sys.exit(2)))()
PY
