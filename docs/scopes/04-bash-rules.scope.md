---
doc: scope
scope: 04-bash-rules
spec_outcomes: []
status: ready for plan
version: 0.1
date: 2026-12-19
---

# Scope 04-bash-rules — Narrow the shell rules in `.claude/settings.json`

> Scopes `02-permission-rules` and `03-settings-test` applied least access to the file rules. The shell rules still pre-approve whole programs: `Bash(poetry *)`, `Bash(npm *)`, `Bash(npx *)`, `Bash(pytest *)` and `Bash(python *)`. With those, the agent can run any Python or Node code, and write any file, with no prompt.
> Per the permissions docs, a shell rule only decides whether Claude Code asks first. It does not limit what the command does. The docs name the sandbox for real enforcement.
> Three decisions by a person on 2026-12-19: jig's allow list holds only jig's own commands; `approve.sh` gets an `ask` rule; the sandbox waits for its own scope.
> Accepted by a person in chat on 2026-12-19 (`status: ready for plan`). The agent ran `approve.sh` on their instruction.

## 1. What this scope delivers

The allow list pre-approves only the commands jig's process needs, `approve.sh` always asks first, a test keeps it that way, and the docs say what shell rules can and cannot do.

## 2. Rows it covers

| Record | Row ID |
|---|---|
| `harness/rules.md` | P-2 |

## 3. Success criteria

| ID | Criterion | Checked by |
|---|---|---|
| SC-1 | The allow list holds exactly: `Read`, `Edit(docs/**)`, `Edit(/harness/drafts/**)`, `Bash(python3 -m pytest *)`, `Bash(bash harness/loop/scope-check.sh *)`, `Bash(harness/loop/scope-check.sh *)`, `Bash(bash harness/loop/mark-done.sh *)`, `Bash(harness/loop/mark-done.sh *)`, `Bash(bash harness/plans/*)` and the five git rules already there. The deny list does not change. | Plan check T-2 |
| SC-2 | The ask list holds `Bash(bash harness/loop/approve.sh *)`, `Bash(harness/loop/approve.sh *)`, `Bash(./harness/loop/approve.sh *)` and `Bash(python3 -I harness/loop/planlib.py approve *)` | Plan check T-2 |
| SC-3 | The settings test fails on the old settings, on any allow rule that pre-approves a whole program (such as `Bash(python *)`, `Bash(npm *)`, `Bash(poetry run *)`, `Bash`, `Bash(*)`), on a missing `approve.sh` ask rule, and on an allow rule that names `approve.sh` or `planlib.py` | Plan check T-1 (mutation run) |
| SC-4 | The test names no tool that only jig uses, so a project can keep a byte-identical copy: it passes with narrow project rules such as `Bash(poetry run pytest *)` added | Plan check T-1 |
| SC-5 | `AGENTS.md` says a shell rule only decides whether to ask, that an allowed command can still write any file, that `approve.sh` always asks, and that the sandbox is not on yet. `README.md` step 5 of "Add jig to a repo you already have" says to add narrow rules for a project's own tools and never a whole program. | Plan check T-3 |
| SC-6 | Claude Code starts in the repo with no permission-rule warning | human |
| SC-7 | Claude Code asks before running `harness/loop/approve.sh`, also in auto mode | human |

## 4. Deliverables

| ID | Deliverable | Description |
|---|---|---|
| D-1 | Settings test | Three new tests in `harness/loop/tests/test_settings.py`. The existing tests do not change. |
| D-2 | Narrowed settings | `.claude/settings.json` as in SC-1 and SC-2 |
| D-3 | Updated docs | `AGENTS.md` and `README.md` as in SC-5 |

## 5. Not in this scope

| ID | Left out | Why |
|---|---|---|
| NG-1 | The sandbox | Decided by a person on 2026-12-19: its own scope, after testing it on the machines that run jig. It needs `bubblewrap` and `socat` on Linux, and cannot block writes to `.env` inside the repo. |
| NG-2 | Stopping an allowed command from writing files | A test run or a check script runs code the agent writes. No shell rule can limit that. Only the sandbox or a container can. |
| NG-3 | Changing the deny rules | `Bash(rm -rf *)`, `Bash(curl *)` and `Bash(wget *)` stay. Like every shell rule, they match the command text only. |
| NG-4 | Toolchain rules for projects | Each project adds its own narrow rules. CSFLite does so in its own scope after this one. |
| NG-5 | A PreToolUse hook to check commands | jig's hooks are not built yet. |

## 6. Open items

| ID | Item | Why it is still open | What it blocks |
|---|---|---|---|
| OI-1 | The `ask` rules match the command text only. Another spelling, such as `bash ./harness/loop/approve.sh`, slips past them. | The docs say shell rules are not a security boundary. The approval hash and a person's review stay the real guard. | Nothing |
