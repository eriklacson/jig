---
reviewed: commit range 3df4807..HEAD (draft plan 03-reviewer-fixes, with its scope, check and gate)
reviewer: architecture
verdict: findings
findings_count: 5
date: 2026-12-12
review_file: docs/reviews/0002-reviewer-fixes-plan.review.md
---

# Review: draft plan 03-reviewer-fixes

There are five findings, all `flag`. The most important: the scope's "Checked by" column names plan checks that do not match the plan, including a check `T-3` that does not exist.

## Summary

| ID | Kind | Severity | Status | Summary |
|---|---|---|---|---|
| F-1 | standard_violation | flag | Fixed | Scope SC-1 to SC-5 name plan checks T-1, T-2 and T-3. The plan has only T-1 and T-2, and gives them different jobs |
| F-2 | standard_violation | flag | Fixed | T-1 writes five files in `docs/decisions/` during IMPLEMENT. `AGENTS.md` allows `docs/` edits only during PLAN with a person present |
| F-3 | unstandardized_pattern | flag | Fixed | `README.md` is to say the reviewer was "Tested in Claude Code on 2026-12-12". No recorded test result backs this |
| F-4 | unstandardized_pattern | flag | Fixed | The scope's note says the person's choice about test results is in "(OI-1)". The scope's OI-1 is about merge order |
| F-5 | unstandardized_pattern | flag | Fixed | Only the format part of plan 02's T-2 check is replaced. Nothing reruns its pointer-file checks any more |

## Findings

### F-1 — standard_violation — flag

- Status: Fixed
- Resolution: Plan 03 was replaced by plan 07. Its coverage table maps every criterion to a task or gate. Set by the person on 2026-12-21.
- Location: `docs/scopes/03-reviewer-fixes.scope.md` §3, "Checked by" column of SC-1 to SC-5. Compare with `harness/drafts/03-reviewer-fixes/03-reviewer-fixes.plan.md`, "Tasks" and "How the tasks cover the scope".
- Decision: The scope says SC-1 is checked by "Plan check T-1", SC-2 by "Plan check T-2", and SC-3, SC-4 and SC-5 by "Plan check T-3". The plan has no T-3. In the plan, T-1 checks the decision records (SC-2), and T-2 checks the READMEs (SC-3 to SC-5). The format check (SC-1) is the `format` argument, which runs as gate G-3 and inside T-1. The plan's coverage table is right about its own tasks. The scope is out of step with it.
- Rule checked: P-6 in `harness/rules.md`: "Every success criterion can be checked by a command, or is marked `human`." `scope-check.sh` (V-5) only tests that the cell is not empty, so it passes. But the command the scope names for SC-3 to SC-5 does not exist, and the command it names for SC-2 checks something else. P-4 in `harness/rules.md` (every task links to the scope criteria it covers) is `unbuilt`, so no check catches this.
- Why it matters: At REPORT, a person checks the scope's criteria against the commands the scope names. `check.sh T-3` exits 2 (usage error), and `check.sh T-2` checks the READMEs, not the decision records.
- Recommendation: Before approval, the person should either correct the scope's "Checked by" cells to match the plan (a `docs/` edit allowed during PLAN with a person present), or ask for the plan to be redrafted to match the scope.

### F-2 — standard_violation — flag

- Status: Fixed
- Resolution: Decisions 0002 to 0007 were written during PLAN. Set by the person on 2026-12-21.
- Location: Plan task T-1, and the plan's "Rules from the ruleset" row "Files in `docs/` change only during PLAN with a person present".
- Decision: T-1 has the agent write five decision records in `docs/decisions/` during IMPLEMENT. The plan justifies this by listing the files in the plan, "as plan `01-loop-scripts` did for its `docs/` change".
- Rule checked: `AGENTS.md`, "What you must never change": "Anything in `docs/`, except during PLAN with a person present." The only written exception is saving a review in `docs/reviews/`. No rule or decision record says that listing a `docs/` file in an approved plan allows the agent to write it in IMPLEMENT. Plan 01's row is one plan's own reading, not a rule. Using it as the basis here turns one case into a general rule. Review 0001's F-4 raised the same class of problem, and this scope exists to settle it.
- Why it matters: The decision records are meant to back `AGENTS.md`'s exceptions. If they are written under an exception that is not itself written down, the same gap carries forward.
- Recommendation: The person should decide one of these. (a) Write the five decision records now, during PLAN with the person present, and drop or reshape T-1. Note that T-1's check would then pass before any work starts. (b) Record a decision that a `docs/` file named in an approved plan may be written in IMPLEMENT. That would be a sixth decision, and it would also cover plan 01's precedent.

### F-3 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: Plan 07 records a real run (Claude Code row, 2026-12-20). Check T-2 ties the README line to that row. Set by the person on 2026-12-21.
- Location: Scope SC-5 and D-4. Plan "README fixes", third bullet. Check script T-2, lines 78–80.
- Decision: `README.md` is to state "Tested in Claude Code on 2026-12-12."
- Rule checked: There is no rule ID. The finding kind `unstandardized_pattern` covers "a document states an open item as settled". Scope `02-architecture-reviewer` SC-7 (the Claude Code test) is a `human` check that plan 02 places "at release approval". No file records its result. A search of the repo finds no tool, version, date or list of which of the four checks in `harness/reviewers/README.md` passed. This scope's own D-3 adds the rule that "a person records each tool's result in the scope that last changed the reviewer". The README claim comes before any such record exists. The T-2 check also tests only the first half of SC-5. It does not test that `README.md` says the other five tools are not yet tested. It tests only that the old "Not yet tested in any tool" text is gone.
- Why it matters: `README.md` is where a reader learns how far the reviewer has been proven. Review 0001 shows the reviewer returned a review in the set format. But review 0001 does not record the "changes nothing" and "refuses to edit" checks.
- Recommendation: The person should record the Claude Code result (tool, version, date, the four checks) in the scope the README names before T-2 runs, or keep the README at "not yet tested" until then. The person should also decide whether the T-2 check should test the second half of SC-5.

### F-4 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: Scope 07 was rewritten (version 0.3). Set by the person on 2026-12-21.
- Location: `docs/scopes/03-reviewer-fixes.scope.md` line 14: "The person chose to record each tool's test result in the scope (OI-1)."
- Decision: The note cites OI-1 as the place this choice is recorded. The scope's only open item, OI-1, is about merge order (this branch starts from `harness/02-architecture-reviewer`). It says nothing about test results.
- Rule checked: No rule covers cross-references inside a scope. The core rule in the reviewer instructions asks that a new claim be backed by a written rule, a decision record or code. This claim cites a source that does not hold it.
- Why it matters: The person's choice settles review 0001's F-4. A reader who follows the reference finds nothing.
- Recommendation: The person should correct the reference during PLAN. Or they should state where the choice is recorded, for example in the planned decision record, or as a line in the scope itself.

### F-5 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: Plan 07 gate G-4 reruns plan 06's checks T-1 to T-4. Set by the person on 2026-12-21.
- Location: Plan "The replacement format check (D-1)". Planned decision `0005-replace-02-format-check.decision.md`. Gate `03-reviewer-fixes.gate.yaml`, G-3 and G-4.
- Decision: Decision 0005 replaces only the format part of plan 02's T-2 check. Plan 02's T-2 check also tests each pointer file: that its read-only setting is present, that no write tool is listed, that it is at most 25 lines, and that it does not repeat the prompt. Once a review is saved, plan 02's T-2 check fails at the format step on every run, after the pointer tests. That makes it useless as a rerun. This plan's gate reruns plan 02's T-1 (G-4), but no gate or check reruns the pointer tests.
- Rule checked: No rule covers what must be kept when a check from an approved plan is partly replaced. Decision 0005 is the right vehicle under `AGENTS.md` "Changing scope" and `docs/decisions/README.md`. The plan's description of it does not say that the pointer tests stop being run.
- Why it matters: The pointer files' read-only settings are the first line of the reviewer's read-only guarantee. Without a rerun, a later edit that adds a write tool to a pointer would not fail any check.
- Recommendation: The person should decide whether this plan's `format` check, or another gate entry, should also carry plan 02's pointer tests. If not, decision 0005's Consequences should say plainly that those tests are no longer rerun.

## What was checked

- Project rules. jig has no spec (`docs/<project>.spec.md`) and no ruleset. The plan says the process rules in `harness/rules.md` apply. No "Review checklist" section exists in the repo, so no checklist was run. No build records (`docs/build.*.md`) exist, and the scope covers no rows. Passed.
- P-1. Decision 0005 is meant to allow plan 02's T-2 to stay `done` while its check now fails. Per the reviewer instructions, a decision record can allow what a rule alone would not. Passed, provided decision 0005 is written. See F-2 for when it is written.
- P-2. The change does not touch `harness/plans/`. Plan 02 is not edited (scope NG-1). Passed.
- P-4 (`unbuilt`). The plan's coverage table maps every scope criterion: SC-1 to G-3 and T-1, SC-2 to T-1, SC-3 to SC-5 to T-2, SC-6 to G-1 and G-2, SC-7 to a person. Passed within the plan. The mismatch with the scope is F-1.
- P-5, P-6, P-11. The scope has the template's frontmatter keys, the six sections in order, the right columns and ID prefixes, deliverables, and a filled "Checked by" cell for every criterion. `status: ready for plan` is set, with the person's acceptance noted. Passed structurally. See F-1 for P-6.
- P-9. Decision 0005 records the change to plan 02's check. `AGENTS.md` "Changing scope" asks for a decision record and a new plan, and this is that new plan. Passed in intent. The record is written in IMPLEMENT (F-2).
- P-10 and `VOCABULARY.md` file names. The scope, plan, check and gate share the stub `03-reviewer-fixes`. The draft folder is `harness/drafts/03-reviewer-fixes/`. The planned decision records follow `<NNNN>-<name>.decision.md`. Passed. The `format` check's pattern for saved reviews accepts names of one word or more than five. `docs/reviews/README.md` asks for two to five. That is looser than the naming rule, but within SC-1. Not a finding.
- `approve.sh` preconditions. The plan, check and gate are in one draft folder. `scope_doc` points to a valid scope marked `ready for plan`. The tasks table has ID and Status columns, and no other table has both. `CURRENT` is `02-architecture-reviewer`, and all its tasks are `done`. Passed.
- Plan template `harness/plans/template.plan.md`. The frontmatter, the notes block, "What this plan delivers", "Tasks", the coverage table, "Rules from the ruleset" and "Not in this plan" are all present. Passed.
- Tests run first. T-1 and T-2 are reported failing before any work, and `format` passing because it is the fixed check, not a task. This matches `AGENTS.md` "Tasks". The tests hash (P-3) is `unbuilt`. Passed. A side note: if decision 0005 quotes the literal front-matter line `findings_count:`, T-1's own call to the format check will fail on it.
- Gate. G-1 and G-2 match scope SC-6. G-3 runs the replacement format check. G-4 reruns plan 02's T-1. Passed. See F-5 for what is no longer rerun.
- Decision records planned. Each uses the `docs/decisions/README.md` format, and the T-1 check tests the heading and the six fields, including a non-empty `Affects`. The dates match the sources: plan 02 Decisions 2–4 were approved on 2026-12-12, and scope 02 NG-6 says the `VOCABULARY.md` edit was made on 2026-12-11. The plan says "None new", and decision 0005 is described in scope D-2, which a person accepted. Passed.
- Review 0001 coverage. F-1 is covered by D-1 and decision 0005. F-2 by decisions 0001–0003. F-3 by decision 0004. F-4 by D-3. F-5 by D-3. Finding statuses are left to a person (SC-7, NG-2), as `docs/reviews/README.md` requires. Passed.
- The F-5 fix. The planned OpenCode "How sure" text, "Docs pattern, via search. Not yet confirmed.", matches plan 02's pointer table and scope 02 OI-2. Passed.
- "What you must never change" in `AGENTS.md`. Nothing in `harness/plans/`, `VOCABULARY.md`, any check or the log is touched. The scope was written during PLAN with a person, per its note. The `docs/decisions/` writes are F-2. `README.md` and `harness/reviewers/README.md` are outside `docs/`. Passed apart from F-2.
- Branch naming in `BRANCHING.md`. The plan is mostly harness work, so `harness/03-reviewer-fixes` fits. The branch base and merge order are recorded as scope OI-1 and plan OI-1, and are treated here as open, not settled. Passed.
- Scope NG-3 (the `Write(...)` deny rules in `.claude/settings.json`). It is out of scope and not reviewed here. If those rules are ignored, the `AGENTS.md` claim that the settings block the Write tool on `harness/plans/` may not hold. That is for the separate task the scope names.
