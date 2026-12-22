---
reviewed: commit range 5fa1991..HEAD on plan 07-reviewer-fixes. The diff was not read (see What was checked). The files were read in the working tree, plus the draft plan, check, gate, scope, decision 0007 and reviews 0006 and 0007.
reviewer: architecture
verdict: findings
findings_count: 3
date: 2026-12-20
review_file: docs/reviews/0008-07-reviewer-fixes-branch.review.md
---

# Review: plan 07-reviewer-fixes at VERIFY, branch change

The verdict is findings: three `flag` findings and no `block`. The most important one is that the person's acceptances recorded in the scope and decision 0007 have no record in the review files, which still show every finding as Open.

## Summary

| ID | Kind | Severity | Status | Summary |
|---|---|---|---|---|
| F-1 | standard_violation | flag | Fixed | Reviews 0006 and 0007 still show every finding Open, with no Resolution line. The person's acceptances appear only in agent-written text in the scope and decision 0007. |
| F-2 | standard_violation | flag | Accepted | `docs/` was changed during PLAN (scope v0.5, decision 0007). Nothing in the change records that a person was present, as `AGENTS.md` requires. |
| F-3 | unstandardized_pattern | flag | Fixed | The Claude Code row lists the reviewer by a `claude -p` start event. The shared "How to test" section still says to use `/agents`, and no rule covers the stand-in. |

## Findings

### F-1 — standard_violation — flag

- Status: Fixed
- Resolution: The person set the statuses in reviews 0001 to 0008 on 2026-12-21. Set by the person on 2026-12-21.
- Location: `/home/user/jig/docs/reviews/0007-07-reviewer-fixes-plan-fixes.review.md` lines 27, 36, 45 and 54 (each finding's Status line). `/home/user/jig/docs/reviews/0006-07-reviewer-fixes-plan.review.md` lines 29, 38, 47 and 56. `/home/user/jig/docs/scopes/07-reviewer-fixes.scope.md` lines 15 and 39. `/home/user/jig/harness/plans/07-reviewer-fixes/07-reviewer-fixes.plan.md` line 15.
- Decision: The scope's version 0.5 note and the plan's revision note say the person accepted review 0007 F-1 (audit of the agent's report as proof) and settled review 0006 F-3. Both review files still show `Status: Open` and have no Resolution line.
- Rule checked: `docs/reviews/README.md`, "Who writes what", row "Decide": a person sets each finding's status and adds a Resolution line. "Finding status": a finding is settled by its own status, not by a statement elsewhere. Scope SC-6 (line 39) says the same. The rule is not marked MUST.
- Why it matters: A reader of the review files cannot see that these findings were settled. The only record is text the agent wrote in a `docs/` file.
- Recommendation: The person decides. Either the person sets the status and adds a Resolution line to review 0006 F-3 and review 0007 F-1, or the scope and plan stop describing the findings as settled.

### F-2 — standard_violation — flag

- Status: Accepted
- Resolution: The person was present when the scope and decision 0007 were written. Same confirmation as review 0006, F-3. Set by the person on 2026-12-21.
- Location: `/home/user/jig/docs/scopes/07-reviewer-fixes.scope.md` lines 14 to 16 (version 0.4 and 0.5 notes, and "Drafted by the agent"). `/home/user/jig/docs/decisions/0007-short-pointer-description.decision.md` line 6 ("The person accepted this on 2026-12-19"). `/home/user/jig/harness/plans/07-reviewer-fixes/07-reviewer-fixes.plan.md` line 71 ("written during PLAN, with the person present").
- Decision: The scope and decision 0007 are `docs/` files written during PLAN. Their text says a person was present and agreed. The record does not show that presence beyond the agent's own statements.
- Rule checked: `AGENTS.md`, "What you must never change": `docs/` may change only during PLAN with a person present. The rule is not marked MUST. Review 0006 F-3 raised the same point. The scope still reads `status: ready for plan` in its frontmatter, which a person set. Nothing else in the change records the presence.
- Why it matters: If no person was present, the `docs/` edits break the process rule, and the records claim approvals that did not happen.
- Recommendation: The person decides. Either confirm in a note the person can sign that the PLAN edits were made with them present, or record that the statements in these files are the agent's account only.

### F-3 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: `harness/reviewers/README.md`, "How to test", now gives the headless method for Claude Code. Fixed at the person's direction without a plan. Set by the person on 2026-12-21.
- Location: `/home/user/jig/harness/reviewers/README.md` line 50 (Claude Code: "Run `/agents` to see it listed."), and line 65 (Claude Code row, "Listed" cell: "listed in the start event of `claude -p`"). `/home/user/jig/harness/plans/07-reviewer-fixes/07-reviewer-fixes.plan.md` lines 45 to 48 ("This stands in for `/agents`").
- Decision: The Claude Code row was tested with a headless `claude -p` start event, not with `/agents`. The shared "How to test" section still gives `/agents` as the method, so the two records disagree.
- Rule checked: `harness/reviewers/README.md`, "How to test", step 1 and the Claude Code bullet (line 50). No rule covers a headless stand-in for a documented test step. The plan describes the stand-in, but the shared section does not.
- Why it matters: A later tester who follows "How to test" will get a different result from the row, and the table will not show why.
- Recommendation: The person decides whether "How to test" should name the headless method as an alternative, or keep `/agents` only. Either way the choice should be written in the shared section.

## What was checked

- `harness/reviewers/architecture.reviewer.md`: read in full. The review format, kinds, severities and file path rules in this review follow it.
- The diff `git diff 5fa1991..HEAD` was not read. This session had no shell, so git could not run. The review reads the working-tree files instead. If HEAD differs from the working tree, the findings may be out of date. Every "passed" below means passed on reading the working-tree file.
- Scope `docs/scopes/07-reviewer-fixes.scope.md`: frontmatter keys, six sections in order, table columns, ID prefixes SC, D, NG and OI, and a "Checked by" entry for each SC row. Passed on reading (P-5, P-6, P-11).
- Plan `harness/plans/07-reviewer-fixes/07-reviewer-fixes.plan.md`: tasks T-1 and T-2 with their checks, and the coverage table. Passed on reading.
- Check `07-reviewer-fixes.check.sh`: the T-1 header string matches the table header in `harness/reviewers/README.md` line 63 exactly. The Claude Code row has nine cells, all filled, a date in the right form, and commit `5fa1991` in backticks. The T-2 text matches README line 114, and its date matches the row. Passed on reading. The check was not run.
- Gate `07-reviewer-fixes.gate.yaml`: G-1 to G-4 match the plan and SC-5. Passed on reading. Not run.
- Decision `0007-short-pointer-description.decision.md`: title line and fields present, and the strings the check requires appear. Passed on reading. The claim that the pointer files lack "when the change makes an architectural choice" is confirmed by a repo-wide search: the phrase appears in plan 06 line 49 and in decision 0007, and in no pointer file. Plan 06 itself was not edited (scope NG-1), but the hash was not checked (see below).
- `harness/reviewers/README.md`: "## Test results" follows "## How to test" (check T-1 order). The sentence "Whoever runs a test records its result" is present (line 57). The sentence "Record the result in the scope" is absent. The Claude Code row fills all nine cells. Passed on reading, except F-3.
- `README.md` line 114: says "Tested in Claude Code on 2026-12-20: all four checks passed" and "Not yet tested in Codex, Cursor, Gemini CLI, Copilot or OpenCode". Passed on reading.
- `.claude/settings.json`: no allow rule covers `claude -p` or `git worktree add`. The plan's "Commands the test needs" section names them and asks for approval for T-1 only. Passed on reading. A person's approval is still needed.
- `harness/plans/07-reviewer-fixes/07-reviewer-fixes.approved.sha`: the hashes are on file. They were not recomputed, so P-2 (approved plan changes only its status column) is not verified here. Plan 06's folder was not hashed either, so NG-1 is not verified.
- `harness/rules.md` (P-1 to P-11): P-10 file names passed on reading. P-1, P-2, P-5, P-6 and P-11 are tied to scripts that were not run. P-3, P-4, P-7, P-8 and P-9 are unbuilt, so they are not checked.
- `docs/reviews/README.md`: the new file name `0008-07-reviewer-fixes-branch.review.md` follows the NNNN rule (highest existing number 0007, plus one), has three lowercase words, and names what was reviewed. Passed.
- `VOCABULARY.md`: the names used in the plan, check, gate, scope and decision match it. Passed on reading. Whether the file changed in the branch is not known, because the diff was not read.
- Ruleset: jig has no `ruleset:` field, and `AGENTS.md` and `harness/rules.md` have no "Review checklist" section, so no checklist applies.
- Scope check for "builds what the scope does not ask for" and "touches files it must not": not verified, because the diff was not read. The working tree shows changes only to `harness/reviewers/README.md`, `README.md`, the scope, decision 0007 and the plan folder, which is consistent with the scope.
- Nothing was run: no check, no pytest, no scope-check, no mark-done, no hash, no git.
