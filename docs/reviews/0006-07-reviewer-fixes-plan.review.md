---
reviewed: plan 07-reviewer-fixes at PLAN (draft files: harness/drafts/07-reviewer-fixes/07-reviewer-fixes.plan.md, .check.sh and .gate.yaml; scope docs/scopes/07-reviewer-fixes.scope.md; decision docs/decisions/0007-short-pointer-description.decision.md)
reviewer: architecture
verdict: findings
findings_count: 4
date: 2026-12-19
review_file: docs/reviews/0006-07-reviewer-fixes-plan.review.md
---

# Review: plan 07-reviewer-fixes at PLAN

The verdict is findings: four `flag` findings and no `block`. The check script proves the file format of the Claude Code row, not that the four tests were run, so the checks alone do not prove the tasks.

Note on method: this session had no shell tool. I could not run the check scripts, the harness tests, `scope-check.sh`, `git` or any hash check. "Passed" below means I read the text and judged it. Plan 07's "Tests run first" output is not verified here.

## Summary

| ID | Kind | Severity | Status | Summary |
|---|---|---|---|---|
| F-1 | standard_violation | flag | Fixed | Check T-1 accepts any commit id, any date and any pass or fail text. It cannot show that the Claude Code row came from a real run. |
| F-2 | unstandardized_pattern | flag | Fixed | Check T-1 accepts a Claude Code row where every check says `fail`. Check T-2 then lets README say "Tested in Claude Code". No rule defines what counts as tested. |
| F-3 | standard_violation | flag | Accepted | Scope and decision 0007 were written in `docs/` during PLAN. Decision 0007 says the person accepted it. No file records that a person was present or accepted. |
| F-4 | missing_required_element | flag | Fixed | The plan's method for the Claude Code row (`claude -p`) does not say how "It is listed" is shown. How to test step 1 asks for `/agents`. The plan also does not say how a run on the branch 06 commit is made while T-1 edits sit on the plan 07 branch. |

## Findings

### F-1 — standard_violation — flag

- Status: Fixed
- Resolution: T-1 now checks that the commit is in the branch's history. T-2 checks that the README date matches a row. The rest is accepted in review 0007, F-1. Set by the person on 2026-12-21.
- Location: `harness/drafts/07-reviewer-fixes/07-reviewer-fixes.check.sh`, check `T-1` (cells 1 to 3 of the Claude Code row, and the commit regex). Plan task T-1 and section "The results table", last bullet.
- Decision: Task T-1 proves that the Claude Code row exists and is well formed. The plan says the row must come from a fresh run of the four checks, on the commit of branch `harness/06-architecture-reviewer`.
- Rule checked: `AGENTS.md`, "Tasks": "Each task names the check that proves it" and "A task is done only when its check passes." The check does not prove the run. It checks only that the commit is hex text (`[0-9a-f]{7,40}`), without checking that the commit exists. It does not check that the commit is on branch 06. It does not check that the date matches the one T-2 writes into README. The plan's own test on a throwaway copy with sample text passed all three checks, which shows the check accepts text, not a run.
- Why it matters: A row written without running the tests passes T-1. Only a person's audit would catch it.
- Recommendation: The person decides whether this is acceptable, with the run checked by audit, or whether T-1 should check more, for example that the commit exists in git and that the T-2 date matches the row. Any check change needs a new plan, since the check is part of this draft.

### F-2 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: README says "all four checks passed". T-2 fails unless a matching row passed all four. Set by the person on 2026-12-21.
- Location: Check `T-1`, the four check columns (`Listed`, `Reads instructions`, `Changes nothing`, `Refuses to edit`). Check `T-2` and plan section "README status".
- Decision: The check accepts `fail` in every check column. README's new sentence, "Tested in Claude Code on <date>", does not depend on any result. Scope SC-4 says the reviewer "was tested in Claude Code". It does not say it passed.
- Rule checked: No rule covers this. `harness/reviewers/README.md`, "How to test", says what to check. It does not say what result counts as "tested" or what README may claim. `AGENTS.md` says "Always report the check's real output," which is about the check, not the README wording.
- Why it matters: A reader of README would take "Tested in Claude Code" to mean the reviewer works in Claude Code. If the four checks failed, that is not what the sentence says.
- Recommendation: The person decides the rule for "tested" (for example, all four checks pass) and whether README says "tested" or "tested, with these results". Then the wording and check T-2 follow the decision.

### F-3 — standard_violation — flag

- Status: Accepted
- Resolution: The person was present when the scope and decision 0007 were written, and accepted decision 0007 on 2026-12-19. Set by the person on 2026-12-21.
- Location: `docs/scopes/07-reviewer-fixes.scope.md` (frontmatter `status: draft`, "Drafted by the agent"). `docs/decisions/0007-short-pointer-description.decision.md`, `**Status:** Accepted` and the sentence "The person accepted this on 2026-12-19." Plan section "Decision 0007" and "Rules from the ruleset", last row.
- Decision: The agent wrote the scope and decision 0007 in `docs/` during PLAN. The decision says a person accepted it. The plan says the decision was written "with the person present".
- Rule checked: `AGENTS.md`, "What you must never change": "Anything in `docs/`, except during PLAN with a person present." Nothing in the files shows that a person was present or accepted the decision. The decision's own claim is written by the agent.
- Why it matters: If no person was present, the decision and scope were written in breach of the rule, and the decision's "Accepted" status is not a real record of acceptance.
- Recommendation: The person confirms they were present and accepted decision 0007, and confirms the scope's content. They then set the scope to `status: ready for plan`, which `approve.sh` needs. The person may also change the decision's wording or status.

### F-4 — missing_required_element — flag

- Status: Fixed
- Resolution: Plan 07, "How the agent runs the Claude Code test". Set by the person on 2026-12-21.
- Location: Plan task T-1 and section "The results table", last bullet ("Tested by: the agent, through `claude -p`").
- Decision: The Claude Code row is produced with `claude -p`, a headless command.
- Rule checked: `harness/reviewers/README.md`, "How to test", step 1 ("It is listed") and "How to start it in each tool", which says for Claude Code: "Run `/agents` to see it listed." The plan does not say how step 1 is shown without the interactive `/agents` view. It also does not say how the run is made on the commit of branch `harness/06-architecture-reviewer` while the T-1 edits are on the plan 07 branch (for example, a separate worktree). No rule covers the method, but the plan leaves out the step the readme requires.
- Why it matters: The first row could be recorded without step 1 being tested, or on the wrong commit. A reader cannot tell from the row which method was used.
- Recommendation: The person or the plan states the method for step 1 and for running on the branch 06 commit. The row should say which method was used, in the "Tested by" cell or a note.

## What was checked

- `harness/reviewers/architecture.reviewer.md`: my own instructions. Read in full. The review format, kinds and severities used here follow it.
- `AGENTS.md` (via `CLAUDE.md`): stage table, "Tasks", "Reviewers", "What you must never change", "Never". Checked against F-1 and F-3. Passed on the rest: the reviewer runs at PLAN, the review is saved in `docs/reviews/`, the review folder is mapped by default.
- `harness/rules.md`: P-1 and P-2 are tied to `mark-done.sh` (not run here). P-5, P-6 and P-11 are tied to `scope-check.sh` (not run here). The scope was compared by reading with `docs/scopes/template.scope.md`: same frontmatter keys, six sections in order, same table columns, ID prefixes SC-, D-, NG-, OI- used. Passed on reading. P-3, P-4, P-7, P-8 and P-9 are unbuilt; no check covers them. P-10 passed on reading: plan, check, gate and decision file names follow `<stub>.<type>.<extension>`, and the decision uses `<NNNN>-<name>.decision.md`.
- `VOCABULARY.md`: terms and file-name table used as defined. Passed.
- `BRANCHING.md`: not verified. No shell tool. Review 0005 says the ref `harness/07-reviewer-fixes` exists. The plan does not name its branch.
- Ruleset and "Review checklist": jig has no spec file (only `docs/template.spec.md`) and no `ruleset:` field, and no ruleset is named. No "Review checklist" heading exists in `harness/rules.md` or `AGENTS.md`. No checklist applies. The plan's statement that jig has no ruleset is correct.
- `docs/decisions/README.md` format: decision 0007 has the title line and the fields Status, Date, Context, Decision, Consequences, Affects. Passed. Decision 0004 supports the "every scope" reasoning. Passed on reading.
- Decision 0007's claims, checked against files: plan 06's "The pointer files" section says the description holds "when the change makes an architectural choice" (plan 06, line 49). Review 0005 F-1 says the six descriptions drop that phrase. I read one pointer file (`.claude/agents/architecture-reviewer.md`): it lacks the phrase. I did not open the other five; I rely on review 0005 for them. Decision 0007's "No check tests the description" is consistent with plan 06's T-2, which tests only the body line, the read-only setting and the size. Passed on reading.
- Review 0001 F-4 (the "Record the result in the scope" sentence, `harness/reviewers/README.md` line 57) matches what the plan replaces. Passed.
- Plan 06's check (`06-architecture-reviewer.check.sh`, T-1 to T-4), which gate G-4 runs: its checks do not test the pointer description or the "Record the result" sentence, so the plan 07 edits do not break them on reading. Its T-2 checks that the review format appears only in the prompt and in files named `docs/reviews/NNNN-...review.md`. The plan 07 review file name `0006-07-reviewer-fixes-plan.review.md` matches that pattern. Passed.
- Review file name and number: the highest number in `docs/reviews/` is 0005, so 0006 is right. The name has the number `07` plus three words. Existing reviews use the same pattern (for example, `0002-reviewer-fixes-plan`). I raise no finding.
- Plan checks, content: the header line of `T-1` is identical to the plan's header. The four check columns are in the order of How to test. T-2's text matches the plan's README wording. Passed on reading, with the gaps in F-1 and F-2.
- Plan `check.sh` weakness, beyond F-1 and F-2: T-1 does not check that "## Test results" sits after "How to test" (the plan asks for this). T-2 does not check that the README date equals the Claude Code row date. Both are minor on their own; they are part of F-1.
- Tests hash (`<stub>.tests.sha`): AGENTS.md "Tasks" asks for one. No `tests.sha` exists in any approved plan here, and `stop-check.sh` is unbuilt (review 0005 reached the same conclusion for plan 06). Not a finding for this plan.
- Gate file `07-reviewer-fixes.gate.yaml`: G-1 to G-4 are the harness tests, the scope check, decision 0007's check, and plan 06's checks. All run by hand, as the file says. Passed on reading.
- Scope SC-6 says "with a Resolution line". `docs/reviews/README.md` says a person adds a Resolution line when status changes. Consistent. Passed.
- Not checked: the check scripts' real output, the harness tests, `scope-check.sh --all`, the approval hash of plan 06, the current git branch, and the five other pointer files' text.
