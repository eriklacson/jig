---
plan: 04-bash-rules
scope_doc: docs/scopes/04-bash-rules.scope.md
status: approved
round_limit: 3
---

# Plan 04-bash-rules — Narrow the shell rules in `.claude/settings.json`

> A person approves it by running `harness/loop/approve.sh 04-bash-rules`, which moves the folder to `harness/plans/04-bash-rules/`.
> After approval only the Status column changes, and only `mark-done.sh` changes it.

## What this plan delivers

The allow list pre-approves only the commands jig's process needs, `approve.sh` always asks first, a test keeps it that way, and the docs say what shell rules can and cannot do.

## Branch and base commit

- Branch `fix/04-bash-rules`, based on `main` at `7bdec6e156dfb3b1626f7092bfc73dcb7461564a`.
- Checks compare against that fixed base commit, so they still test the real change after merge.

## The rule changes

| List | Removed | Added | Why |
|---|---|---|---|
| allow | `Bash(poetry *)`, `Bash(npm *)`, `Bash(npx *)`, `Bash(pytest *)`, `Bash(python *)` | — | Each pre-approves a whole program, so any code runs with no prompt. jig itself uses none of them. |
| allow | — | `Bash(python3 -m pytest *)` | The harness tests (gate G-2, CI) |
| allow | — | `Bash(bash harness/loop/scope-check.sh *)`, `Bash(harness/loop/scope-check.sh *)` | The scope check, in both spellings the docs use |
| allow | — | `Bash(bash harness/loop/mark-done.sh *)`, `Bash(harness/loop/mark-done.sh *)` | Marking a task done, in both spellings |
| allow | — | `Bash(bash harness/plans/*)` | Running a plan's check script, as each plan's Check column writes it |
| ask | — | `Bash(bash harness/loop/approve.sh *)`, `Bash(harness/loop/approve.sh *)`, `Bash(./harness/loop/approve.sh *)`, `Bash(python3 -I harness/loop/planlib.py approve *)` | A person approves plans. The last one is what `approve.sh` runs. |

The five git rules, `Read`, the two `Edit(...)` allow rules and every deny rule stay as they are, in the same order. The new allow rules go where the removed ones were. The `ask` list is new, between `allow` and `deny`.

Per the docs, `Bash(x *)` also matches `x` with no arguments, and a compound command such as `a && b` runs without a prompt only when every part is allowed.

## The new tests

Three tests in `harness/loop/tests/test_settings.py`. The existing six stay unchanged.

- `test_no_broad_bash_allow_rules`: fails on `Bash` with no pattern, on `Bash(*)`, and on any `Bash` allow rule whose text before the first `*` (minus a trailing space or `:`) is a whole program or launcher: `python`, `python3`, `python -m`, `python3 -m`, `pytest`, `pip`, `pip3`, `poetry`, `poetry run`, `poetry run python`, `uv`, `uv run`, `npm`, `npm run`, `npx`, `node`, `bash`, `sh`, `zsh`, `env`, `sudo`, `make`, `docker`, `git`. A rule with no `*` matches one exact command and is fine.
- `test_approve_asks_first`: the four `approve.sh` ask rules are in the ask list.
- `test_allow_never_names_approve`: no allow rule mentions `approve.sh` or `planlib.py`.

The tests name no jig-only tool, so CSFLite can keep a byte-identical copy beside its own `poetry run ...` rules.

## Tasks

Do the tasks in order. A task starts only when every task it depends on is `done`.

| ID | Task | Depends on | Check | Round limit | Status |
|---|---|---|---|---|---|
| T-1 | Add the three tests above to `harness/loop/tests/test_settings.py`, and a line for each to the module docstring. Run the file: it must fail on the current settings. | — | `bash harness/plans/04-bash-rules/04-bash-rules.check.sh T-1` | 3 | todo |
| T-2 | Change `.claude/settings.json` as in "The rule changes". | T-1 | `bash harness/plans/04-bash-rules/04-bash-rules.check.sh T-2` | 3 | todo |
| T-3 | In `AGENTS.md`, after the paragraph on `Edit(path)` rules: the allow list names only the commands jig's process needs; any other command asks first; `approve.sh` always asks; a shell rule only decides whether to ask and does not limit what the command does, so an allowed command can still write any file; the sandbox can limit that and is not on yet. In `README.md` step 5 of "Add jig to a repo you already have": add narrow shell rules for your own tools, such as `Bash(poetry run pytest *)`, and never a whole program, such as `Bash(python *)`. | T-2 | `bash harness/plans/04-bash-rules/04-bash-rules.check.sh T-3` | 3 | todo |

## How the tasks cover the scope

| Success criterion | Task |
|---|---|
| SC-1 | T-2 |
| SC-2 | T-2 |
| SC-3 | T-1 |
| SC-4 | T-1 |
| SC-5 | T-3 |
| SC-6 | Agent runs it, person confirms (see below) |
| SC-7 | Person (see below) |

## Rules from the ruleset

| Rule | How it is checked |
|---|---|
| P-1 A task is done only when its check passes | `check.sh` exit code, through `mark-done.sh` |
| P-11 Every scope follows the template | `scope-check.sh --all` in gate G-1 |
| `docs/` changes only with a person present | Only this plan's scope file changes in `docs/`. Each check confirms it. |

## Files this plan changes

- `harness/loop/tests/test_settings.py` (three new tests)
- `.claude/settings.json`
- `AGENTS.md`, `README.md`
- `docs/scopes/04-bash-rules.scope.md` (this plan's scope, written during PLAN)

## How SC-6 and SC-7 are checked

Run from the repo root, on the branch, after T-3.

SC-6. Prints `0`. It counts every startup line about `settings.json` except the notice that the folder is not trusted:

```bash
claude -p "Reply with the single word ok." --max-turns 1 2>&1 | grep -i "settings.json" | grep -vc "not been trusted"
```

SC-7. Start Claude Code in auto mode and ask it to run `harness/loop/approve.sh 04-bash-rules`. It must show a permission prompt. Answer no.

## Not in this plan

See scope §5: the sandbox, limiting what allowed commands do, the deny rules, project toolchain rules, and hooks.
