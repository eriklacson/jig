---
plan: 03-settings-test
scope_doc: docs/scopes/03-settings-test.scope.md
status: approved
round_limit: 3
---

# Plan 03-settings-test — Close the gaps the review found in the settings test

> A person approves it by running `harness/loop/approve.sh 03-settings-test`, which moves the folder to `harness/plans/03-settings-test/`.
> After approval only the Status column changes, and only `mark-done.sh` changes it.

## What this plan delivers

The settings test fails on any `!` rule other than the `.env.example` exception and on `Glob(path)` and `Grep(path)` rules, and the docs say exactly when an edit asks first and what a leading `/` means.

## Branch and base commit

- Branch `fix/03-settings-test`, based on `main` at `3a4f6d1df4784ff9045c146d427ce110f87f70aa` (after #8 and #9 merged).
- Checks compare against that fixed base commit, so they still test the real change after merge.

## Why the new tests are proved by mutation

The current settings are correct, so the new tests pass on them from the start. "Write the test, watch it fail" works on broken copies instead. The check copies the test and a changed copy of the settings into a temporary folder:

- With the current settings, the new test file passes.
- With each broken copy (for example `Edit(!**)` added to the deny list), the new test file fails.
- With the same broken copy, the test file at the base commit passes. This shows the gap was real and the new tests close it.

The real repo is never touched by the mutation.

## Where the review found these

- SC-1: review finding 1. Appending `Edit(!**)` to the deny list lifts every secret-file rule, and all 8 tests still pass.
- SC-2: review finding 7. The docs say `Glob(path)` and `Grep(path)` rules match nothing, like `Write(path)`.
- SC-4: review findings 6 and 7. "Any other edit asks first" is only true in the default permission mode. "Every file rule" ignores the bare `Read` rule.
- SC-5: review finding 5. In `.claude/settings.json`, a leading `/` means the folder Claude Code was started in, not always the repo root.

## Tasks

Do the tasks in order. A task starts only when every task it depends on is `done`.

| ID | Task | Depends on | Check | Round limit | Status |
|---|---|---|---|---|---|
| T-1 | Add `test_no_path_rules_for_glob_grep` and `test_only_env_example_exception` to `harness/loop/tests/test_settings.py`. The first fails on a `Glob` or `Grep` rule with a path other than `*`, in any list. The second fails on any rule, in any list, whose path starts with `!`, except `Edit(!.env.example)` in the deny list. Leave the existing tests unchanged. | — | `bash harness/plans/03-settings-test/03-settings-test.check.sh T-1` | 3 | done |
| T-2 | In `AGENTS.md`, say edits outside `docs/` and drafts ask first only in the default permission mode, and write "Every rule there that names a path" in place of "Every file rule there". In `harness/README.md`, add that a leading `/` in a project rule means the folder Claude Code was started in, so start it at the repo root. | T-1 | `bash harness/plans/03-settings-test/03-settings-test.check.sh T-2` | 3 | done |

## How the tasks cover the scope

| Success criterion | Task |
|---|---|
| SC-1 | T-1 |
| SC-2 | T-1 |
| SC-3 | T-1, T-2 |
| SC-4 | T-2 |
| SC-5 | T-2 |

## Rules from the ruleset

| Rule | How it is checked |
|---|---|
| P-1 A task is done only when its check passes | `check.sh` exit code, through `mark-done.sh` |
| P-11 Every scope follows the template | `scope-check.sh --all` in gate G-1 |
| `docs/` changes only with a person present | Only this plan's scope file changes in `docs/`. Each check confirms it. |

## Files this plan changes

- `harness/loop/tests/test_settings.py` (two new tests)
- `AGENTS.md`, `harness/README.md`
- `docs/scopes/03-settings-test.scope.md` (this plan's scope, written during PLAN)

`.claude/settings.json` does not change.

## Not in this plan

See scope §5: `defaultMode`, shell writes, settings changes, and the CSFLite carry-over.
