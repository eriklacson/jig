---
doc: scope
scope: 07-reviewer-fixes
spec_outcomes: []
status: draft
version: 0.2
date: 2026-12-19
---

# Scope 07-reviewer-fixes — Settle the five findings of review 0001

> Review `docs/reviews/0001-architecture-reviewer-change.review.md` is the architecture reviewer's review of its own build (plan `06-architecture-reviewer`). It has five findings, all `flag`, all Open. This scope settles them.
> Plan `06-architecture-reviewer` is approved and cannot change. Where a fix touches it, this scope records a decision instead, as `AGENTS.md` "Changing scope" requires.
> Drafted by the agent. Accepted by a person on 2026-12-12 (`status: ready for plan`). The person chose to record each tool's test result in the scope (OI-1).
> Version 0.2, 2026-12-19: renumbered from `03-reviewer-fixes` (decision 0001). Set back to `draft` until the five fixes the person approved for review 0002 are applied. Plan 06's redraft already fixes the format check, so D-1, SC-1 and the planned decision on replacing the check drop out in that revision. The planned decision records also need new numbers, because 0001 is now taken.

## 1. What this scope delivers

Saving a review no longer fails a check, every decision behind the reviewer is in `docs/decisions/`, and the reviewer's READMEs match the rules and the scope that built them.

## 2. Rows it covers

None. This scope fixes harness files and adds decision records. It builds no row in a build record.

| Record | Row ID |
|---|---|
| | |

## 3. Success criteria

| ID | Criterion | Checked by |
|---|---|---|
| SC-1 | The "review format written once" check passes with review 0001 saved. It allows the format in the shared prompt and in saved reviews under `docs/reviews/`, and nowhere else (fixes F-1) | Plan check T-1 |
| SC-2 | Five decision records exist in `docs/decisions/`, each in the README's format, with `Status: Accepted` and an `Affects` line: saving reviews outside PLAN; running the reviewer at PLAN and VERIFY; the "Review checklist" heading; the `VOCABULARY.md` exception; and plan 02's T-2 check being replaced by this scope's check (fixes F-1, F-2, F-3) | Plan check T-2 |
| SC-3 | `harness/reviewers/README.md` says a person records each tool's test result, not the agent (fixes F-4) | Plan check T-3 |
| SC-4 | `harness/reviewers/README.md` gives OpenCode's read-only setting the same certainty as the plan: a docs pattern found via search, not confirmed (fixes F-5) | Plan check T-3 |
| SC-5 | `README.md` says the reviewer was tested in Claude Code on 2026-12-12, and not yet in the other five tools | Plan check T-3 |
| SC-6 | The harness tests and the scope check still pass | `python3 -m pytest -q harness/loop/tests && bash harness/loop/scope-check.sh --all` |
| SC-7 | A person sets the status of F-1 to F-5 in review 0001 and adds a Resolution line to each | human |

## 4. Deliverables

| ID | Deliverable | Description |
|---|---|---|
| D-1 | Replacement format check | A check in this scope's plan that does what plan 02's T-2 format check meant: the review format lives in the shared prompt only, and saved reviews in `docs/reviews/` are instances of it, not copies. Plan 02's check script stays as approved. |
| D-2 | Decision records | `docs/decisions/0001-save-reviews-outside-plan.decision.md`, `0002-reviewer-at-plan-and-verify.decision.md`, `0003-review-checklist-heading.decision.md`, `0004-vocabulary-reviewer-terms.decision.md`, `0005-replace-02-format-check.decision.md`. The first four record what the person approved on 2026-12-11 and 2026-12-12. The fifth records that plan 02's T-2 check is replaced by D-1, and why. |
| D-3 | Reviewers README fixes | `harness/reviewers/README.md`: the test section says a person records each tool's result in the scope that last changed the reviewer (F-4); the OpenCode row's "How sure" cell matches the plan (F-5) |
| D-4 | README status | `README.md` "What is built so far": tested in Claude Code on 2026-12-12; the other five tools not yet tested |

## 5. Not in this scope

| ID | Left out | Why |
|---|---|---|
| NG-1 | Any edit to `harness/plans/06-architecture-reviewer/` | It is approved. Its T-2 status stays `done`: the check passed when `mark-done.sh` ran it. Decision 0005 records why that check now fails. |
| NG-2 | Changing a finding's status in review 0001 | A person decides on each finding (SC-7) |
| NG-3 | The `Write(...)` deny rules in `.claude/settings.json` that Claude Code ignores | A separate problem, raised as its own task |
| NG-4 | Testing the reviewer in Codex, Cursor, Gemini CLI, Copilot and OpenCode | Still SC-8 of scope `06-architecture-reviewer` |
| NG-5 | The CSFLite pilot | Its own scope in CSFLite. It waits for this scope, so it pins to a jig commit where every check passes. |

## 6. Open items

| ID | Item | Why it is still open | What it blocks |
|---|---|---|---|
| OI-1 | This branch starts from `harness/06-architecture-reviewer`, which is not merged into `main` yet | The fixes change files that exist only on that branch | Merge order: plan 02's branch merges first, or both merge together |
