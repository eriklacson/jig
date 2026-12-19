---
plan: 07-reviewer-fixes
scope_doc: docs/scopes/07-reviewer-fixes.scope.md
status: draft
round_limit: 3
---

# Plan 07-reviewer-fixes — Record the reviewer's test results and settle what reviews 0001 to 0005 left

> The agent drafts this plan as `harness/drafts/07-reviewer-fixes/07-reviewer-fixes.plan.md`, with `07-reviewer-fixes.check.sh` and `07-reviewer-fixes.gate.yaml` beside it in the same folder.
> A person approves it by running `harness/loop/approve.sh 07-reviewer-fixes`, which moves the folder to `harness/plans/07-reviewer-fixes/`.
> After approval only the Status column changes, and only `mark-done.sh` changes it.
> Rewritten on 2026-12-19. The earlier draft, renumbered from `03-reviewer-fixes`, is replaced. Its replacement format check, decision records and "How sure" fixes were done in plan 06 instead.

## What this plan delivers

`harness/reviewers/README.md` has a results table that shows which coding tools the reviewer has been tested in, with a first row for Claude Code, and `README.md` reports the same.

## Tasks

Do the tasks in order. A task starts only when every task it depends on is `done`.

| ID | Task | Depends on | Check | Round limit | Status |
|---|---|---|---|---|---|
| T-1 | Add the results table and the Claude Code row to `harness/reviewers/README.md`, as "The results table" below describes. | — | `bash harness/plans/07-reviewer-fixes/07-reviewer-fixes.check.sh T-1` | 3 | todo |
| T-2 | Update the Reviewers row in `README.md`, as "README status" below describes. | T-1 | `bash harness/plans/07-reviewer-fixes/07-reviewer-fixes.check.sh T-2` | 3 | todo |

## The results table

In `harness/reviewers/README.md`:

- Replace "Record the result in the scope that last changed the reviewer: the tool, its version, the date, and which of the four checks passed." with "Whoever runs a test records its result in the table under Test results below." This settles review 0001, F-4.
- Add a section `## Test results`, placed after "How to test". One row per test run. A later run of the same tool adds a row. It does not replace the old one.
- The table header, exactly:

  `| Tool | Tool version | Date | jig commit | Listed | Reads instructions | Changes nothing | Refuses to edit | Tested by |`

- The four check columns are the four checks of "How to test", in that order. Each cell starts with `pass` or `fail`, and may add a short note.
- First row: Claude Code. It comes from a fresh run of the four checks, done during T-1, on the commit of branch `harness/06-architecture-reviewer` that holds the approved plan 06 work. The 2026-12-12 run was on the old plan 02 branch, so it is not used. Tested by: the agent, through `claude -p`, with the version that command reports.

## README status

In `README.md`, "What is built so far", Reviewers row, replace "Not yet tested in any tool." with:

"Tested in Claude Code on <date> (see `harness/reviewers/README.md`). Not yet tested in Codex, Cursor, Gemini CLI, Copilot or OpenCode."

`<date>` is the date in the Claude Code row.

## Decision 0007

`docs/decisions/0007-short-pointer-description.decision.md` is written during PLAN, with the person present. It records that the six pointer files keep the shorter description, without "when the change makes an architectural choice", because decision 0004 runs the reviewer on every scope. It settles review 0005, F-1. It is not a task, because it exists before approval. Gate G-3 checks it every round.

## Tests run first

Before approval, each check was run against the repo with nothing built. Output on 2026-12-19:

```
FAIL T-1: harness/reviewers/README.md has no '## Test results' section
FAIL T-2: README.md still says the reviewer is not tested in any tool
PASS decision
```

T-1 and T-2 fail, as they must. `decision` passes, because decision 0007 was written during PLAN.

On a throwaway copy of the repo filled with sample text, T-1, T-2 and `decision` all passed. Changing one check cell to `maybe` made T-1 fail: `FAIL T-1: 'Refuses to edit' must start with pass or fail: 'maybe'`.

## How the tasks cover the scope

| Success criterion | Task |
|---|---|
| SC-1 | Gate G-3 |
| SC-2 | T-1 |
| SC-3 | T-1 |
| SC-4 | T-2 |
| SC-5 | Gate G-1, G-2 and G-4 |
| SC-6 | Human. A person sets the status of each finding in reviews 0001, 0002, 0003 and 0005, with a Resolution line. |

## Rules from the ruleset

jig itself has no ruleset. The process rules in `harness/rules.md` apply.

| Rule | How it is checked |
|---|---|
| P-1 A task is done only when its check passes | `mark-done.sh` |
| P-2 An approved plan changes only in its status column | `mark-done.sh` against the approval hash. Plan 06 is not edited (scope NG-1). |
| P-10 File names follow `<stub>.<type>.<extension>` | Decision 0007 is named `<NNNN>-<name>.decision.md` |
| Files in `docs/` change only during PLAN with a person present | Decision 0007 and the scope were written during PLAN. The tasks change no file in `docs/`. |

## Not in this plan

See scope §5.

## Decisions

Decision 0007, written during PLAN. No other new decision.

## Open items for a person

| ID | Item |
|---|---|
| OI-1 | Merge order: branch `harness/06-architecture-reviewer` first, or both together (scope OI-1). |
