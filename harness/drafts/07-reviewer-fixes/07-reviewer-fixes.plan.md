---
plan: 07-reviewer-fixes
scope_doc: docs/scopes/07-reviewer-fixes.scope.md
status: draft
round_limit: 3
---

# Plan 07-reviewer-fixes — Settle the five findings of review 0001

> The agent drafts this plan as `harness/drafts/07-reviewer-fixes/07-reviewer-fixes.plan.md`, with `07-reviewer-fixes.check.sh` and `07-reviewer-fixes.gate.yaml` beside it in the same folder.
> A person approves it by running `harness/loop/approve.sh 07-reviewer-fixes`, which moves the folder to `harness/plans/07-reviewer-fixes/`.
> After approval only the Status column changes, and only `mark-done.sh` changes it.
> Renumbered from `03-reviewer-fixes` on 2026-12-19 (decision 0001). Not yet revised for the five fixes approved after review 0002. Do not approve this version.

## What this plan delivers

Saving a review no longer fails a check, every decision behind the reviewer is in `docs/decisions/`, and the reviewer's READMEs match the rules and the scope that built them.

## Tasks

Do the tasks in order. A task starts only when every task it depends on is `done`.

| ID | Task | Depends on | Check | Round limit | Status |
|---|---|---|---|---|---|
| T-1 | Write the five decision records, as "Decision records" below describes. | — | `bash harness/plans/07-reviewer-fixes/07-reviewer-fixes.check.sh T-1` | 3 | todo |
| T-2 | Fix `harness/reviewers/README.md` and `README.md`, as "README fixes" below describes. | T-1 | `bash harness/plans/07-reviewer-fixes/07-reviewer-fixes.check.sh T-2` | 3 | todo |

## The replacement format check (D-1)

The check script's `format` argument replaces the format part of plan 02's T-2 check. It finds every file that holds the review format's front-matter line, `findings_count:`. It passes only if those files are the shared prompt and saved reviews named `docs/reviews/<NNNN>-<name>.review.md`. Anything else is a copy of the format and fails.

It is not a task of its own: there is nothing to build for it, so it would pass before any work starts. It runs instead as gate G-3, every round, and inside T-1's check.

## Decision records

Five files in `docs/decisions/`, each in the format of `docs/decisions/README.md`: a `# NNNN — Title` heading, then `Status`, `Date`, `Context`, `Decision`, `Consequences` and `Affects`. Each is `Accepted`.

| File | Decision | Date approved | Affects |
|---|---|---|---|
| `0001-save-reviews-outside-plan.decision.md` | An agent may save a reviewer's review, unchanged, in `docs/reviews/` at any stage. The only exception to the `docs/` rule. | 2026-12-12 | `AGENTS.md` "What you must never change" |
| `0002-reviewer-at-plan-and-verify.decision.md` | The architecture reviewer runs for every scope, at PLAN on the draft plan and at VERIFY on the change. Fixed points, not left to each tool. | 2026-12-12 | `AGENTS.md` stage table and "Reviewers" |
| `0003-review-checklist-heading.decision.md` | A project's own review checklists sit under a heading titled "Review checklist" in its ruleset or standards record. | 2026-12-12 | `harness/reviewers/architecture.reviewer.md` |
| `0004-vocabulary-reviewer-terms.decision.md` | The agent added the terms reviewer and review to `VOCABULARY.md` at the person's direction. A one-time exception to "never change `VOCABULARY.md`". | 2026-12-11 | `VOCABULARY.md`, `AGENTS.md` "What you must never change" |
| `0005-replace-02-format-check.decision.md` | Plan 02's T-2 check also failed on saved reviews (review 0001, F-1). Its format part is replaced by `07-reviewer-fixes.check.sh format`. Plan 02 stays as approved. Its T-2 status stays `done`, because the check passed when `mark-done.sh` ran it. | 2026-12-12 | Plan `06-architecture-reviewer` T-2; scope 02 SC-3 |

## README fixes

- `harness/reviewers/README.md`, test section: "A person records each tool's result in the scope that last changed the reviewer: the tool, its version, the date, and which of the four checks passed." It replaces the sentence that said "Record the result" without saying who (F-4).
- `harness/reviewers/README.md`, OpenCode row, "How sure" cell: "Docs pattern, via search. Not yet confirmed." Keep the note on anomalyco/opencode#45078 (F-5).
- `README.md`, "What is built so far", Reviewers row: "Tested in Claude Code on 2026-12-12. Not yet tested in Codex, Cursor, Gemini CLI, Copilot or OpenCode."

## Tests run first

Before approval, each check was run against the repo with nothing built. Output on 2026-12-12:

```
FAIL T-1: docs/decisions/0001-save-reviews-outside-plan.decision.md not found
FAIL T-2: harness/reviewers/README.md does not say that a person records the test result
PASS format
```

T-1 and T-2 fail, as they must. `format` passes already, because it is the fixed check, not a task: review 0001 is a saved review, which it allows. A planted file `docs/reviews/notes.md` holding the format line made it fail.

On a throwaway copy of the repo filled with minimal sample files, T-1, T-2 and `format` all passed.

## How the tasks cover the scope

| Success criterion | Task |
|---|---|
| SC-1 | Gate G-3, and T-1's check |
| SC-2 | T-1 |
| SC-3 | T-2 |
| SC-4 | T-2 |
| SC-5 | T-2 |
| SC-6 | Gate G-1 and G-2 |
| SC-7 | Human. A person sets the status of F-1 to F-5 in review 0001 and adds a Resolution line to each. |

## Rules from the ruleset

jig itself has no ruleset. The process rules in `harness/rules.md` apply.

| Rule | How it is checked |
|---|---|
| P-1 A task is done only when its check passes | `mark-done.sh` |
| P-2 An approved plan changes only in its status column | `mark-done.sh` against the approval hash. Plan 02 is not edited (scope NG-1). |
| P-9 Every scope change has an accepted decision record | Decision 0005 records the change to plan 02's check |
| P-10 File names follow `<stub>.<type>.<extension>` | Decision records are named `<NNNN>-<name>.decision.md` |
| Files in `docs/` change only during PLAN with a person present | The decision records are written in T-1. This plan lists them, as plan `01-loop-scripts` did for its `docs/` change. |

## Not in this plan

See scope §5.

## Decisions

None new. The five decisions recorded in T-1 were made by the person before this plan.

## Open items for a person

| ID | Item |
|---|---|
| OI-1 | Merge order: plan 02's branch first, or both together (scope OI-1). |
