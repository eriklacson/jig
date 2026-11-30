---
plan: 01-loop-scripts
scope_doc: docs/scopes/01-loop-scripts.scope.md
status: approved
round_limit: 3
---

# Plan 01-loop-scripts — Carry the CSFLite loop scripts and per-scope folders into jig

> Draft. Not approved. A person approves it by moving the three files from `harness/drafts/` to `harness/plans/`, as jig works today. This plan uses the old flat layout because jig has no per-scope folders or `approve.sh` yet.
> `mark-done.sh` cannot run on this plan: it was not approved by `approve.sh`, so it has no approval hash. A person records each task's status at release approval, as plan `00-restructure` does.

## What this plan delivers

jig ships working `approve.sh`, `mark-done.sh` and `scope-check.sh` with their tests, uses one folder per scope, and its docs and rules say so.

## Source

CSFLite `master`. Every carried file is copied from there, then changed only as the "Neutral wording" table says.

## Tasks

Do the tasks in order. A task starts only when every task it depends on is `done`. Run each check by hand. Set `PYTHON` to a Python that has `pytest` if the system `python3` does not.

| ID | Task | Depends on | Check | Round limit | Status |
|---|---|---|---|---|---|
| T-1 | Copy `harness/loop/tests/test_scope_check.py` and make its fixtures neutral. Run the tests: they must fail, because the scripts are not there yet. | — | `bash harness/plans/01-loop-scripts.check.sh T-1` | 3 | todo |
| T-2 | Copy `harness/loop/planlib.py`, `approve.sh`, `mark-done.sh` and `scope-check.sh`, with the neutral wording. The tests now pass. | T-1 | `bash harness/plans/01-loop-scripts.check.sh T-2` | 3 | todo |
| T-3 | Move the docs to one folder per scope and approval by `approve.sh`: `VOCABULARY.md`, `harness/README.md`, `harness/loop/README.md`, `harness/plans/template.plan.md`, `.claude/hooks/README.md`, `.claude/loop.md`. | T-2 | `bash harness/plans/01-loop-scripts.check.sh T-3` | 3 | todo |
| T-4 | In `harness/rules.md`, mark P-1, P-2, P-5 and P-6 installed and add P-11. Add the `OI-1` example row to `docs/scopes/template.scope.md`. | T-2 | `bash harness/plans/01-loop-scripts.check.sh T-4` | 3 | todo |
| T-5 | Add `BRANCHING.md`. In `AGENTS.md`: branch naming, the APPROVE stage with `approve.sh`, the scope rule, and the note that the settings block only the Edit and Write tools. In `README.md`: the built-parts table, and one line in "Start a project" and in "Add jig to a repo you already have": `python3` 3.10 or later (standard library only) is required, and `pytest` only to run the harness tests. | T-3, T-4 | `bash harness/plans/01-loop-scripts.check.sh T-5` | 3 | todo |
| T-6 | Add a `scope-check` hook to `.pre-commit-config.yaml`. Add a separate workflow `.github/workflows/harness.yaml` that installs `pytest`, runs the harness tests and runs `scope-check.sh --all`. Leave `ci.yaml` as the project's own template. | T-5 | `bash harness/plans/01-loop-scripts.check.sh T-6` | 3 | todo |
| T-7 | Confirm that no CSFLite-specific text arrived in the carried files. | T-6 | `bash harness/plans/01-loop-scripts.check.sh T-7` | 3 | todo |

## Neutral wording

| In CSFLite | In jig |
|---|---|
| "the architect" | "a person" |
| Test record `docs/specs/standards.md` | `docs/build.standards.md` (jig's record naming) |
| `poetry run pytest` in test fixtures | `pytest` |
| Test docstring naming CSFLite plans | A plain description of what the tests cover |
| `planlib.py` comment "decision 3, scope-check-fixes" | Dropped |
| `harness/loop/README.md` limit naming the CSFLite re-hash | The general lesson: a parsing change alters old hashes |
| `BRANCHING.md` examples with CSFLite plans | Examples with `01-login` |

## How the tasks cover the scope

| Success criterion | Task |
|---|---|
| SC-1 | T-1, T-2 |
| SC-2 | T-2, T-6 |
| SC-3 | T-3 |
| SC-4 | T-4 |
| SC-5 | T-5 |
| SC-6 | T-6 |
| SC-7 | T-7 |
| SC-8 | Independent review before the PR |

## Rules from the ruleset

jig itself has no ruleset. The process rules in `harness/rules.md` apply.

| Rule | How it is checked |
|---|---|
| P-1 A task is done only when its check passes | Each check by hand. A person records status, because `mark-done.sh` cannot run on this plan. |
| Files in `docs/` change only during PLAN with a person present | The scope file is written during PLAN. `docs/scopes/template.scope.md` changes in T-4, which this plan lists. |

## Not in this plan

See scope §5. Nothing new is built: no `stop-check.sh`, `gate.sh`, Stop hook, tests hash, log or slot.

## Decisions

1. **Remove plan `00-restructure` at this plan's approval** (person, 2026-11-30). When approving, the person deletes `harness/plans/00-restructure.plan.md` and `harness/plans/00-restructure.check.sh`, and changes `harness/plans/CURRENT` from `00-restructure` to `01-loop-scripts`. jig's README already says that plan is removed at its release approval. It also removes the last CSFLite mentions and the failing check C-3.
2. **Branch `harness/01-loop-scripts`** (person, 2026-11-30). It follows the `<type>/<stub>` pattern of the `BRANCHING.md` this plan carries over.
3. **Harness checks get their own workflow, `.github/workflows/harness.yaml`** (person, 2026-11-30). Projects replace `ci.yaml` with their own checks. A separate file means they cannot delete the harness checks by accident, and jig's own repo is checked too.
4. **State the Python requirement in the README only** (person, 2026-11-30). `python3` 3.10 or later, standard library only. `pytest` only for the harness tests. No change to `setup.sh`, because this plan builds nothing new.

## Open items for a person

None.
