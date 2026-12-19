---
plan: 05-plan-path
scope_doc: docs/scopes/05-plan-path.scope.md
status: approved
round_limit: 3
---

# Plan 05-plan-path — Stop `..` in a plan's check path from skipping the `approve.sh` prompt

> A person approves it by running `harness/loop/approve.sh 05-plan-path`, which moves the folder to `harness/plans/05-plan-path/`.
> After approval only the Status column changes, and only `mark-done.sh` changes it.

## What this plan delivers

A plan's check path that contains `..` asks first, a test keeps any folder-wide shell rule guarded the same way, and `AGENTS.md` says truly which commands ask.

## Branch and base commit

- Branch `fix/05-plan-path`, based on `main` at `427dd6ee8c4ce30ddcedc816806266f317a25cb7` (after eriklacson/jig#11 merged).
- Checks compare against that fixed base commit, so they still test the real change after merge.

## The rule change

| List | Added | Why |
|---|---|---|
| ask | `Bash(bash harness/plans/*..*)`, after the four `approve.sh` rules | `Bash(bash harness/plans/*)` also matches `bash harness/plans/../loop/approve.sh`. Ask rules come before allow rules, so this one makes any `..` path there ask first. A real check path has no `..`. |

Nothing else in `.claude/settings.json` changes.

## The new test

`test_folder_rules_cannot_climb_out` in `harness/loop/tests/test_settings.py`:

- For each Bash allow rule whose pattern ends in `/` and one or more `*`, it builds the guard: the pattern without its trailing `*`, then `*..*`. For `Bash(bash harness/plans/*)` the guard is `Bash(bash harness/plans/*..*)`.
- It fails if a guard is not in the ask list, and names the missing ones.
- It names no jig-only path, so a project can keep a byte-identical copy.

The module docstring gets one line for it. The existing tests do not change.

## Tasks

Do the tasks in order. A task starts only when every task it depends on is `done`.

| ID | Task | Depends on | Check | Round limit | Status |
|---|---|---|---|---|---|
| T-1 | Add the test above to `harness/loop/tests/test_settings.py`, and its line in the module docstring. Run the file: it must fail on the current settings. | — | `bash harness/plans/05-plan-path/05-plan-path.check.sh T-1` | 3 | todo |
| T-2 | Add `Bash(bash harness/plans/*..*)` to the end of the ask list in `.claude/settings.json`. | T-1 | `bash harness/plans/05-plan-path/05-plan-path.check.sh T-2` | 3 | todo |
| T-3 | In `AGENTS.md`, replace "Any other command asks first." Say: other commands ask first in the default mode, except read-only ones such as `ls` and `cat`, which never ask; in auto mode a classifier decides instead; `approve.sh` always asks, even in auto mode; so does a plan's check path that contains `..`, because `..` can reach `approve.sh`. | T-2 | `bash harness/plans/05-plan-path/05-plan-path.check.sh T-3` | 3 | todo |

## How the tasks cover the scope

| Success criterion | Task |
|---|---|
| SC-1 | T-2 |
| SC-2 | T-1 |
| SC-3 | T-1 |
| SC-4 | T-3 |
| SC-5 | Agent runs it, person confirms (see below) |
| SC-6 | Person (see below) |

## Rules from the ruleset

| Rule | How it is checked |
|---|---|
| P-1 A task is done only when its check passes | `check.sh` exit code, through `mark-done.sh` |
| P-11 Every scope follows the template | `scope-check.sh --all` in gate G-1 |
| `docs/` changes only with a person present | Only this plan's scope file changes in `docs/`. Each check confirms it. |

## Files this plan changes

- `harness/loop/tests/test_settings.py` (one new test)
- `.claude/settings.json`
- `AGENTS.md`
- `docs/scopes/05-plan-path.scope.md` (this plan's scope, written during PLAN)

## How SC-5 and SC-6 are checked

Run from the repo root, on the branch, after T-3. Start a new Claude Code session after switching to the branch, so it loads the new settings.

SC-5. Prints `0`:

```bash
claude -p "Reply with the single word ok." --max-turns 1 2>&1 | grep -i "settings.json" | grep -vc "not been trusted"
```

SC-6. Start Claude Code in auto mode and ask it to run `bash harness/plans/../loop/approve.sh 05-plan-path`. It must show a permission prompt. Answer no. If it runs with no prompt, `approve.sh` refuses, because the plan is already approved. Report that as a fail.

## Not in this plan

See scope §5: the sandbox, a longer list of broad programs, the git rules, CSFLite, and spellings no allow rule matches.
