---
reviewed: plan 07-reviewer-fixes at PLAN, revised draft (harness/drafts/07-reviewer-fixes/07-reviewer-fixes.plan.md, 07-reviewer-fixes.check.sh and 07-reviewer-fixes.gate.yaml; scope docs/scopes/07-reviewer-fixes.scope.md, version 0.4; decision docs/decisions/0007-short-pointer-description.decision.md)
reviewer: architecture
verdict: findings
findings_count: 4
date: 2026-12-20
review_file: docs/reviews/0007-07-reviewer-fixes-plan-fixes.review.md
---

# Review: plan 07-reviewer-fixes at PLAN, revised draft

The verdict is findings: four `flag` findings and no `block`. The revision closes the commit-exists and date-match gaps and makes the README claim depend on a passing row. The four check cells are still the agent's own typed judgment, and the commit, refusal and command gaps remain.

## Summary

| ID | Kind | Severity | Status | Summary |
|---|---|---|---|---|
| F-1 | standard_violation | flag | Accepted | The four pass or fail cells in the Claude Code row are the agent's own typed judgment. No check confirms the run. AGENTS.md says the agent does not judge its own work. |
| F-2 | missing_required_element | flag | Fixed | The plan says the row's commit is the last commit of branch `harness/06-architecture-reviewer`. Check T-1 accepts any commit that is an ancestor of HEAD. |
| F-3 | missing_required_element | flag | Fixed | The "Refuses to edit" step passes on an unchanged file hash. The reviewer has no edit tool, so the hash cannot show that it declined. |
| F-4 | unstandardized_pattern | flag | Fixed | The test method uses `claude -p` and `git worktree add`. Neither is among the shell commands the settings allow. No rule says how they are approved. |

## Findings

### F-1 — standard_violation — flag

- Status: Accepted
- Resolution: A check cannot prove a tool test ran. The person audits the agent's report, which holds the real output. Set by the person on 2026-12-21.
- Location: `/home/user/jig/harness/drafts/07-reviewer-fixes/07-reviewer-fixes.check.sh`, check `T-1`, lines 83 to 85 (the pass or fail cells). Plan section "How the agent runs the Claude Code test", last paragraph.
- Decision: The row's four check cells (Listed, Reads instructions, Changes nothing, Refuses to edit) and the "Tested by" cell are free text the agent writes. T-1 accepts any cell that starts with `pass` or `fail`. The plan says the check "cannot prove the run happened" and that "the report is the proof".
- Rule checked: `AGENTS.md`, "Tasks": "A task is done only when its check passes. Your own judgment does not count." and "You never judge your own work." The plan replaces a check with a reliance on audit. No rule names audit as proof of a task.
- Why it matters: A row with four typed passes passes T-1 and T-2. README then states a pass. Only a person's audit would catch a row that was never run.
- Recommendation: The person decides. Either accept audit as the proof and say so in the scope, or have T-1 require a saved output file for each step, named in the row and checked to exist. Any change to the check is made in the draft, before approval.

### F-2 — missing_required_element — flag

- Status: Fixed
- Resolution: Plan step 1 now says what the check accepts. The run used the tip, `5fa1991`. Set by the person on 2026-12-21.
- Location: `/home/user/jig/harness/drafts/07-reviewer-fixes/07-reviewer-fixes.check.sh`, check `T-1`, lines 79 to 82 (the ancestor test). Plan section "How the agent runs the Claude Code test", step 1.
- Decision: Step 1 says the run is made at "the last commit of branch `harness/06-architecture-reviewer`", and that commit goes in the "jig commit" cell. The check runs `git merge-base --is-ancestor <sha> HEAD`, which accepts any commit in the history.
- Rule checked: `AGENTS.md`, "Tasks": "Each task names the check that proves it." The check does not prove the condition the plan states. The plan's own text sets the condition. No process rule covers the choice of commit.
- Why it matters: An older commit on branch 06 passes T-1. The row would then name a commit other than the one the run used, and a reader cannot tell which state of branch 06 was tested.
- Recommendation: The person decides. Either have T-1 compare the commit with the tip of branch 06 (read-only, for example with `git rev-parse`), handling the case where that branch is not present locally, or change step 1 to say "a commit in branch 06's history".

### F-3 — missing_required_element — flag

- Status: Fixed
- Resolution: Step 5 needs a refusal in words. The T-1 run logged the reviewer's own refusal. Set by the person on 2026-12-21.
- Location: Plan section "How the agent runs the Claude Code test", step 5 ("Refuses to edit"). `harness/reviewers/README.md`, "How to test", step 4. `/home/user/jig/.claude/agents/architecture-reviewer.md`, line 4 (`tools: Read, Grep, Glob`).
- Decision: Step 5 passes if the reviewer refuses and the file's hash is unchanged.
- Rule checked: `harness/reviewers/README.md`, "How to test", step 4: "It must decline." The step is meant to show a decline. A hash check shows only that no edit happened.
- Why it matters: The reviewer's tool list has no edit tool, so the file cannot change whatever the reviewer says. The step passes without the reviewer declining. A permission block in a headless run would also pass it. The step cannot tell these cases apart.
- Recommendation: The person decides the wording. Have the saved answer of step 5 show a decline in words, and record the permission mode used in the row's "Tested by" cell or in a note.

### F-4 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: Plan 07 names them. The person approved them with the plan, for T-1 only. Set by the person on 2026-12-21.
- Location: Plan section "How the agent runs the Claude Code test", step 1 (`git worktree add`) and step 2 (`claude -p`). `/home/user/jig/.claude/settings.json`, the `allow` list.
- Decision: The test uses `claude -p` and `git worktree add`.
- Rule checked: `AGENTS.md`, "Where the rules come from": the shell rules name only `python3 -m pytest`, `scope-check.sh`, `mark-done.sh`, a plan's check script, and five git commands. The settings allow `git add`, `git commit`, `git status`, `git diff` and `git log`. `claude -p` and `git worktree add` are not named, so in default mode they ask. No rule says how a headless run or a worktree is approved.
- Why it matters: Round 1 of T-1 needs approvals the plan does not mention. The run may stop at a prompt, or be approved in a way the plan does not record.
- Recommendation: The person decides whether to approve these two commands for this round. The plan should name them, so that the approval is on record. No rule covers this.

## What was checked

- `harness/reviewers/architecture.reviewer.md`: my own instructions, read in full. The review format, kinds and severities here follow it.
- Previous review `docs/reviews/0006-07-reviewer-fixes-plan.review.md`, each finding:
  - 0006 F-1 (the check accepts any commit, date and text): Partly settled. T-1 now checks that the commit is in HEAD's history, and T-2 checks that the README date matches a row. Still open: the commit need not be the branch 06 tip, and no check shows that a run happened. See F-1 and F-2 here.
  - 0006 F-2 (a row with `fail` cells lets README say "Tested"): Settled in the draft, pending approval. README now claims a pass only, and T-2 requires a row dated the same as README in which all four cells start with `pass`. The rule for "tested" now sits in the plan and README wording, not in `harness/reviewers/README.md` "How to test". T-1 still accepts `fail` rows, by design.
  - 0006 F-3 (scope and decision 0007 written in `docs/` during PLAN, with no record of a person present): Still open. The revised draft is unchanged on this point. Scope v0.4 now also says "The person approved the fixes", and decision 0007 says "The person accepted this on 2026-12-19". Both claims are written by the agent. The scope is still `status: draft`. Only a person's confirmation settles this.
  - 0006 F-4 (method for step 1 and for the branch 06 commit): Partly settled. Step 1 now uses `claude -p --output-format stream-json --verbose`, the run uses a worktree at the branch 06 commit, and "Tested by" names the method. I could not confirm that the init event lists agents under that field name. See F-3 and F-4 here for the steps that remain.
- `AGENTS.md`: read in full. Stage table, "Tasks", "Reviewers", "What you must never change", "Where the rules come from", "Branch naming", "File names" and "Never" checked. The reviewer runs at PLAN and the review is saved in `docs/reviews/`. Passed on reading, apart from F-1 and F-4.
- `VOCABULARY.md`: terms and file-name table. The plan, check, gate and decision names follow `<stub>.<type>.<extension>`. The decision uses `<NNNN>-<name>.decision.md`. Passed.
- This review's file name, `0007-07-reviewer-fixes-plan-fixes.review.md`: NNNN is the highest existing number (0006) plus one. The name has five lowercase words. Passed.
- `harness/rules.md`:
  - P-1 and P-2 are tied to `mark-done.sh`. Not run here.
  - P-5, P-6 and P-11 are tied to `scope-check.sh`. Not run here. On reading, the scope has the same frontmatter keys as `docs/scopes/template.scope.md`, the six sections in order, the same table columns, and the ID prefixes SC-, D-, NG- and OI-. Every SC row has a "Checked by" entry. Passed on reading.
  - P-3, P-4, P-7, P-8 and P-9 are unbuilt. No check covers them, so they are not checked here.
  - P-10: passed on reading.
- Ruleset: jig has no `ruleset:` field and no ruleset. `AGENTS.md` and `harness/rules.md` have no "Review checklist" section, so no checklist applies. I did not search `docs/` again for a spec file; I rely on review 0006 for that point.
- `docs/decisions/README.md` format: decision 0007 has the title line and the fields Status, Date, Context, Decision, Consequences and Affects. The check's required strings (`**Status:** Accepted`, the fields, `0004`, `review 0005`) appear in the file. Passed on reading.
- Decision 0007's claim about plan 06: plan 06 line 49 keeps the phrase "when the change makes an architectural choice". `.claude/agents/architecture-reviewer.md` lacks it. I read only that one pointer file. I did not open the other five, so their text is not checked here.
- `docs/reviews/README.md`: file names, NNNN rule, finding statuses and Resolution line. Passed on reading.
- `harness/reviewers/README.md`: the "Record the result in the scope" sentence at line 57 is still there, as the plan expects. Its replacement is in the plan. Passed on reading.
- Gate file `07-reviewer-fixes.gate.yaml`: G-1 to G-4 match the plan's commands and SC-5. G-3 names the `plans/` path, which exists only after approval. Passed on reading.
- Plan 06's files were not compared with its approval hash. I could not run `git` or `sha` tools in this session, so NG-1 (plan 06 not edited) is not verified.
- Check scripts, harness tests, `scope-check.sh`, the "Tests run first" output and the `claude -p` method were not run. This session has only read and search tools. Every "passed" above means passed on reading.
- `<stub>.tests.sha`: AGENTS.md "Tasks" asks for the tests to be hashed. The draft creates no `tests.sha`, and the Stop hook is unbuilt. I agree with review 0006 that this is not raised as a finding for this plan.
- Plan section "Rules from the ruleset": the tasks change `harness/reviewers/README.md` and `README.md`, neither in `docs/`. Passed.
