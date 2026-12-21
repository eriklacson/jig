---
reviewed: commit range 2e8778f..HEAD (branch for scope 02-architecture-reviewer)
reviewer: architecture
verdict: findings
findings_count: 5
date: 2026-12-12
review_file: docs/reviews/0001-architecture-reviewer-change.review.md
---

# Review: the architecture reviewer change, 2e8778f..HEAD

There are five findings, all `flag`. The most important is that check T-2 will fail once the first review is saved, and `AGENTS.md` now requires saving one.

## Summary

| ID | Kind | Severity | Status | Summary |
|---|---|---|---|---|
| F-1 | standard_violation | flag | Fixed | Check T-2 fails as soon as a review is saved in `docs/reviews/`, but task T-2 is already marked `done` |
| F-2 | standard_violation | flag | Fixed | The plan's Decisions 2 to 4 change `AGENTS.md` process rules, but they are only in the plan and scope. None is in `docs/decisions/` |
| F-3 | standard_violation | flag | Fixed | `VOCABULARY.md` was edited, and `AGENTS.md` forbids that. The only record is a note in the scope |
| F-4 | standard_violation | flag | Fixed | `harness/reviewers/README.md` says to write test results into a scope at release. `AGENTS.md` forbids `docs/` edits outside PLAN |
| F-5 | unstandardized_pattern | flag | Fixed | `harness/reviewers/README.md` says OpenCode's read-only setting comes from "Official docs". The scope and plan say it is unconfirmed |

## Findings

### F-1 — standard_violation — flag

- Status: Fixed
- Resolution: Plan 06's T-2 check allows saved reviews in `docs/reviews/`. A planted stray file still fails it. Set by the person on 2026-12-21.
- Location: `harness/plans/02-architecture-reviewer/02-architecture-reviewer.check.sh`, task T-2, lines 58–60 and 98–100. The rule that causes it is in `AGENTS.md`, the "VERIFY" row and the "Reviewers" section.
- Decision: T-2 searches every tracked and untracked file outside `harness/drafts/` and `harness/plans/` for the text `findings_count:`. It passes only if the prompt is the only file that contains it. Every saved review must contain that line in its front matter. `docs/reviews/` is not in `.gitignore`. So the first review saved under the new `AGENTS.md` rule makes T-2 fail. That includes this review.
- Rule checked: P-1 in `harness/rules.md`: "A task is done only when its check passes." T-2 is marked `done`. Once this review is saved, a rerun of T-2 fails. The plan's status column then contradicts its own check. SC-3 in the scope asks that the review *format* be written in one place. Saved reviews are instances of that format, not copies of it. The check cannot tell the two apart.
- Why it matters: A check that fails for following the process proves nothing. It will also break any later rerun of T-2, such as `mark-done.sh` or a future gate runner.
- Recommendation: The person should decide how to settle this. The plan is approved and cannot be edited. A fix needs a decision record and a new plan, under "Changing scope" in `AGENTS.md`. One option is to leave `docs/reviews/` out of the T-2 search.

### F-2 — standard_violation — flag

- Status: Fixed
- Resolution: Recorded as decisions 0002 to 0006 in `docs/decisions/`. Set by the person on 2026-12-21.
- Location: `harness/plans/02-architecture-reviewer/02-architecture-reviewer.plan.md`, "Decisions", items 2–4 (lines 111–113). Also `docs/scopes/02-architecture-reviewer.scope.md`, the version 0.2 note.
- Decision: Three process decisions are recorded only in the plan and the scope. They are: saving reviews in `docs/` outside PLAN, running the reviewer at PLAN and VERIFY for every scope, and the "Review checklist" heading. Each was approved by the person on 2026-12-12. Each one adds a new claim to `AGENTS.md` or to the reviewer prompt.
- Rule checked: `docs/decisions/README.md` says: "Every project decision is recorded here... This folder is the only place decisions are kept." It lists "You choose an architecture pattern" as a reason to write a decision record. `docs/decisions/` holds no decision records. The core rule asks that a change to `AGENTS.md` back each new claim with a written rule, a decision record, or code. Here the backing is the plan text and the person's approval noted there, with no decision record.
- Why it matters: Plans are per scope. A later reader of `AGENTS.md` who looks in `docs/decisions/` for the reason behind the new rules will find nothing.
- Recommendation: The person should decide whether plan-level decisions are enough for jig's own process changes. If not, record Decisions 2–4 in `docs/decisions/`.

### F-3 — standard_violation — flag

- Status: Fixed
- Resolution: The person directed the edit. Decision 0006 records it. Set by the person on 2026-12-21.
- Location: `VOCABULARY.md` lines 25–26, 50–51 and 64 (commit ce5f72c). Also `docs/scopes/02-architecture-reviewer.scope.md`, NG-6.
- Decision: The agent added the terms reviewer and review, two file-name rows, and a line about "check" versus "review".
- Rule checked: The list "What you must never change" in `AGENTS.md` includes `VOCABULARY.md`, with no exception. Scope NG-6 says the edit was made "by the agent at the person's direction" on 2026-12-11. No decision record backs it.
- Why it matters: A person may direct an exception to a "never" rule. But the only record of that exception is a "Not in this scope" row. A later reader of the history cannot find it where exceptions are expected.
- Recommendation: The person should confirm the exception. They should also decide whether it needs a decision record, or whether the scope note is enough.

### F-4 — standard_violation — flag

- Status: Fixed
- Resolution: Plan 07 T-1 replaced it with a results table in `harness/reviewers/README.md`. Set by the person on 2026-12-21.
- Location: `harness/reviewers/README.md` line 65: "Record the result in the scope that last changed the reviewer: the tool, its version, the date, and which of the four checks passed."
- Decision: Tool test results (SC-7 and SC-8) are to be written into a scope file in `docs/scopes/`. Those tests run at release approval.
- Rule checked: `AGENTS.md`, "What you must never change": "Anything in `docs/`, except during PLAN with a person present." The only new exception is for saving reviews in `docs/reviews/`. A scope edit at release is not covered. If the person makes the edit, it is allowed. The README does not say who records the result.
- Why it matters: An agent that follows this README would edit `docs/` outside PLAN. That breaks a rule this same change kept in place.
- Recommendation: The person should decide who records the test results, and where. Either the README says a person records them, or the results go somewhere the rules allow.

### F-5 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: The cell now says "Docs pattern, via search. Not yet confirmed." (plan 06). Set by the person on 2026-12-21.
- Location: `harness/reviewers/README.md` line 33, the OpenCode row, "How sure" column.
- Decision: The README says OpenCode's `permission` setting comes from "Official docs".
- Rule checked: The finding kind `unstandardized_pattern` includes "a document states an open item as settled". Scope OI-1 says only Cursor and Copilot were confirmed in official docs during PLAN. Scope OI-2 lists OpenCode as not tested. The plan's pointer table gives OpenCode's source as "Docs pattern, via search".
- Why it matters: The README is where a person looks to see how far to trust each tool's read-only setting. It says OpenCode's setting is more certain than the scope and plan say it is.
- Recommendation: Make the README match the scope. For example: "Docs pattern, via search. Not yet confirmed."

## What was checked

- `harness/rules.md`, process rules P-1 to P-11. The project has no spec (`docs/<project>.spec.md`) and no ruleset. The plan says the process rules are the rules that apply. P-1 failed (F-1). P-2 passed. The approved plan's status column holds the only changes after approval, as far as the diff shows. P-5, P-6 and P-11 passed. The scope has deliverables and criteria, every criterion has a command or `human`, and the six sections and ID prefixes match `docs/scopes/template.scope.md`. P-10 passed for process files. `architecture.reviewer.md` and the planned `<NNNN>-<name>.review.md` follow `<stub>.<type>.<extension>`, and the READMEs fall under the `README.md` rule. The pointer files are outside the folders P-10 checks.
- No "Review checklist" section exists anywhere in the repo, so no checklist was run.
- Build records (`docs/build.*.md`): none exist. The scope covers no rows. Passed.
- Decision records (`docs/decisions/`): only the README exists. See F-2.
- Open items: scope OI-1 and OI-2, and plan OI-1. `harness/reviewers/README.md` keeps Codex and Gemini CLI marked unconfirmed, which matches. OpenCode does not match (F-5). `README.md` "What is built so far" says the reviewer is "Not yet tested in any tool", which matches SC-7 and SC-8 being human checks still to be done.
- `AGENTS.md` changes. The PLAN and VERIFY rows and the "Reviewers" section are backed by plan Decision 3. The `docs/` exception is backed by plan Decision 2. Both are covered by F-2 only. The phrase "the folder this file maps for reviews" follows the mapping idea that P-10 and `VOCABULARY.md` already set out. Passed.
- The "What you must never change" list in `AGENTS.md`. Plan files appear in the diff only as created by approval. `CURRENT` changed to `02-architecture-reviewer`, which is consistent with `approve.sh`. `VOCABULARY.md`: see F-3. `docs/`: the scope edits are recorded as made during PLAN with the person (scope version 0.2 note). Passed apart from F-3.
- Pointer files. Each of the six has the same body line and no copy of the prompt. Each sets its tool's read-only setting as listed in the plan. The Claude Code tool list is `Read, Grep, Glob`. Passed.
- Shared prompt `harness/reviewers/architecture.reviewer.md`. It has the six sections in the plan's order. It names no project and no coding tool. It holds the only copy of the review format. Passed.
- Gate `02-architecture-reviewer.gate.yaml`. G-1 to G-3 match the scope's SC-6 and the T-1 check. Passed. The gate does not run T-2, so F-1 will not show up there.
- PLAN-stage review. `docs/reviews/` holds only its README, so no PLAN-stage review was saved. This is not a finding. The rule that requires one arrives in this change (commit 792bf20, after approval), so it did not apply at this scope's PLAN. That is also why this review is number `0001`.
