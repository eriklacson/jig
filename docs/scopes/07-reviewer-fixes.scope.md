---
doc: scope
scope: 07-reviewer-fixes
spec_outcomes: []
status: ready for plan
version: 0.5
date: 2026-12-20
---

# Scope 07-reviewer-fixes — Record the reviewer's test results and settle what reviews 0001 to 0005 left

> Scope 06 built the architecture reviewer. Reviews 0001 to 0005 found problems in it. Most were fixed in plan 06 before its approval (decision 0001, records 0002 to 0006). This scope does what is left.
> Version 0.3, 2026-12-19: rewritten after the renumbering from `03-reviewer-fixes` (decision 0001). The replacement format check, the decision records and the "How sure" fixes moved into plan 06. The person chose a results table in `harness/reviewers/README.md` for tool test results, and accepted the shorter pointer descriptions (decision 0007).
> Version 0.4, 2026-12-20: SC-3 and SC-4 tightened after review 0006 (F-1, F-2, F-4). The person approved the fixes.
> Version 0.5, 2026-12-20: after review 0007, the person accepted audit of the agent's report as the proof that the Claude Code test ran (SC-3). The person confirmed decision 0007 and set this scope to `ready for plan`.
> Drafted by the agent. A person edits it and sets `status: ready for plan`.

## 1. What this scope delivers

`harness/reviewers/README.md` has a results table that shows which coding tools the reviewer has been tested in, with a first row for Claude Code, and `README.md` reports the same.

## 2. Rows it covers

None. This scope changes harness files and adds a decision record. It builds no row in a build record.

| Record | Row ID |
|---|---|
| | |

## 3. Success criteria

| ID | Criterion | Checked by |
|---|---|---|
| SC-1 | Decision 0007 exists, in the format of `docs/decisions/README.md`, with `Status: Accepted` (settles review 0005, F-1) | Plan gate G-3 |
| SC-2 | `harness/reviewers/README.md` has a "Test results" table, and says whoever runs a test records its result there (settles review 0001, F-4) | Plan check T-1 |
| SC-3 | The table has a Claude Code row with every cell filled: version, date, jig commit, the four checks, and who tested and how. The commit is in the branch's history. | Plan check T-1 for the row's form. The person audits the run from the agent's report. |
| SC-4 | `README.md` says the reviewer passed all four checks in Claude Code, on the date of a Claude Code row where all four passed, and is not yet tested in Codex, Cursor, Gemini CLI, Copilot or OpenCode | Plan check T-2 |
| SC-5 | The harness tests and the scope check still pass, and plan 06's checks still pass | Plan gate G-1, G-2 and G-4 |
| SC-6 | A person sets the status of each finding in reviews 0001, 0002, 0003, 0005, 0006 and 0007, with a Resolution line | human |

## 4. Deliverables

| ID | Deliverable | Description |
|---|---|---|
| D-1 | Decision 0007 | `docs/decisions/0007-short-pointer-description.decision.md`. Written during PLAN, with the person present. |
| D-2 | Results table | `harness/reviewers/README.md`: a "Test results" section with one row per test run. Columns: tool, tool version, date, jig commit, the four checks, tested by. The sentence that told the reader to record results in a scope is replaced. |
| D-3 | Claude Code row | One row from a fresh run of the four checks in Claude Code, on the commit that holds plan 06's work |
| D-4 | README status | `README.md` "What is built so far", Reviewers row: tested in Claude Code, with the date; not yet tested in the other five tools |

## 5. Not in this scope

| ID | Left out | Why |
|---|---|---|
| NG-1 | Any edit to `harness/plans/06-architecture-reviewer/` | It is approved. Decision 0007 records where its text and the pointer files differ. |
| NG-2 | Setting the status of findings in reviews | A person decides on each finding (SC-6) |
| NG-3 | Testing the reviewer in Codex, Cursor, Gemini CLI, Copilot and OpenCode | It needs those tools, which this session does not have. Scope 06 SC-8 stays open for a person. Their rows go in the new table. |
| NG-4 | The CSFLite pilot | Its own scope in CSFLite. It waits for this scope. |

## 6. Open items

| ID | Item | Why it is still open | What it blocks |
|---|---|---|---|
| OI-1 | This branch starts from `harness/06-architecture-reviewer`, which is not merged into `main` yet | Plan 07 changes files that exist only on that branch | Merge order: branch 06 merges first, or both together |
