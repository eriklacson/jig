---
reviewed: commit range bf8a1df..HEAD (draft plan 06-architecture-reviewer, with its check script, gate file, scope 06 and decision record 0001)
reviewer: architecture
verdict: findings
findings_count: 4
date: 2026-12-19
review_file: docs/reviews/0003-renumber-architecture-reviewer-plan.review.md
---

# Review: renumbered draft plan 06-architecture-reviewer

The verdict is findings: four `flag` findings and no `block`. The most important is that the plan's approved check for T-2 has never failed, which AGENTS.md "Tasks" requires before the first round.

## Summary

| ID | Kind | Severity | Status | Summary |
|---|---|---|---|---|
| F-1 | standard_violation | flag | Fixed | The plan says its checks pass at the first run. AGENTS.md requires the task's tests to fail first. The T-2 check changed after its only failing run. |
| F-2 | standard_violation | flag | Fixed | Plan Decisions 1 to 4 are kept in the plan, not in `docs/decisions/`. That folder is the only place decisions are kept. |
| F-3 | unstandardized_pattern | flag | Fixed | `harness/reviewers/README.md` gives OpenCode's setting as "Official docs". The plan says "Docs pattern, via search", and its open item says the setting is untested. |
| F-4 | unstandardized_pattern | flag | Fixed | Plan Decision 5 credits the person with the T-2 check change. Decision 0001 records only the renumber as the person's direction. |

## Findings

### F-1 — standard_violation — flag

- Status: Fixed
- Resolution: Plan 06's checks were run on `main` (`bf8a1df`). All four failed. The output is in plan 06 "Tests run first". Set by the person on 2026-12-21.
- Location: `harness/drafts/06-architecture-reviewer/06-architecture-reviewer.plan.md`, lines 13, 23 and 80 to 82. Decision record `docs/decisions/0001-renumber-architecture-reviewer.decision.md`, Consequences.
- Decision: The plan says the checks "should pass at [their] first run" and that the run that shows they can fail is plan 02's run of 2026-12-12. That run used the old T-2 check. Plan line 82 says the T-2 format check was changed after that run. So the approved T-2 check has never been run in a failing state.
- Rule checked: `AGENTS.md`, "Tasks": "Before the first round, write the task's tests and run them. They must fail, because nothing is built yet." The plan's rebuilt-work reason is not in that rule. No decision record sets an exception. The plan admits the deviation ("That is expected").
- Why it matters: A check that has never failed does not show that it tests anything. The T-2 pointer tests could pass for the wrong reason.
- Recommendation: Before approval, run the T-1 to T-4 checks against a tree without the reviewer files, such as a clean worktree at `bf8a1df`. Record the failing output in the plan. If the person accepts the rebuilt-work exception instead, record that exception in a decision record.

### F-2 — standard_violation — flag

- Status: Fixed
- Resolution: Moved to decisions 0002 to 0006. Set by the person on 2026-12-21.
- Location: `harness/drafts/06-architecture-reviewer/06-architecture-reviewer.plan.md`, "Decisions", items 1 to 4 (lines 113 to 116). Rule record: `docs/decisions/README.md`, line 3.
- Decision: Decisions 1 to 4 are recorded only in the plan. They include one body line in every pointer file, saving reviews outside PLAN, running the reviewer at PLAN and VERIFY, and the "Review checklist" heading.
- Rule checked: `docs/decisions/README.md`: "Every project decision is recorded here ... This folder is the only place decisions are kept." Review 0001 F-2 raised the same gap on 2026-12-12. The files show no record that it was closed.
- Why it matters: Decisions 2 and 4 change what `AGENTS.md` allows. A later reader looking in `docs/decisions/` would not find them.
- Recommendation: Before approval, the person decides whether to write records for Decisions 1 to 4 in `docs/decisions/`, starting at `0002`, and link them from the plan. Writing `docs/decisions/` is allowed during PLAN with a person present. Alternatively the person amends the README rule in a decision record.

### F-3 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: Corrected in plan 06. Set by the person on 2026-12-21.
- Location: `harness/reviewers/README.md`, the "How sure" column of the table, OpenCode row. Compare plan 06, "The pointer files" table, OpenCode row.
- Decision: The reviewers README says OpenCode's read-only setting is "Official docs". Plan 06 says the source is "Docs pattern, via search", and that open issue anomalyco/opencode#45078 says a subagent can still edit. Plan 06 OI-1 says the setting is not tested. The Cursor and Copilot rows also say "Official docs" in the README, but the plan says "via search" for both.
- Rule checked: `architecture.reviewer.md`, "The core rule" and the finding kind `unstandardized_pattern`, which covers "a document states an open item as settled." No rule in jig says how a source is labelled.
- Why it matters: A reader would take the OpenCode setting as confirmed, when the plan says it is not.
- Recommendation: The person decides whether the README's "How sure" cells should match the plan's wording for OpenCode, Cursor and Copilot. The README should also name the open bug report for OpenCode.

### F-4 — unstandardized_pattern — flag

- Status: Fixed
- Resolution: Plan 06 now says the agent proposed the change and the person accepted it. Set by the person on 2026-12-21.
- Location: `harness/drafts/06-architecture-reviewer/06-architecture-reviewer.plan.md`, Decision 5 (line 117). Decision record `docs/decisions/0001-renumber-architecture-reviewer.decision.md`, Decision paragraph.
- Decision: Plan Decision 5 reads "Renumber to 06 and fix the T-2 format check before re-approval (person, 2026-12-19)". Decision 0001 says the person directed the renumber. It then describes the T-2 change as a redraft detail, with no direction from the person.
- Rule checked: The core rule in `architecture.reviewer.md`: a new claim in a record needs a written rule, a decision record or code behind it. The attribution to the person is not backed by either record. The T-2 change is backed by decision 0001 as a change, but not as a person's decision.
- Why it matters: The T-2 change makes the format check pass. A reader needs to know whether the person chose it or the agent proposed it.
- Recommendation: The person confirms whether they directed the T-2 change. If not, correct the attribution in plan Decision 5 and in decision 0001, so each says the agent proposed it and the person accepted it.

## What was checked

- Method and limits. My tools could not run a shell, so I could not run `git diff bf8a1df..HEAD` or any check. I read the working-tree copies of the changed files, and I assumed they match HEAD. "Passed" below means I read the file and judged it. It does not mean a check exited 0.
- Ruleset and standards. jig has no spec with a `ruleset:` field and no `docs/build.*.md` records, so no "Review checklist" applies. The process rules apply: `harness/rules.md` P-1, P-2, P-5, P-6, P-9, P-10 and P-11 passed on reading. P-3, P-4, P-7 and P-8 are `unbuilt`, so no check covers them.
- `AGENTS.md`. The PLAN and VERIFY rows mention the reviewer. The "What you must never change" section names `docs/reviews/` as the one exception. Passed.
- Decision 0001. Its title, Status, Date, Context, Decision, Consequences and Affects fields follow `docs/decisions/README.md`. The renumber is recorded, which meets P-9 and the "Changing scope" rule. Passed, apart from F-4.
- Scope 06. Its frontmatter is `status: ready for plan`, and its name matches the plan. The scope's own text matches the plan's outline. Passed on reading.
- Pointer files. All six exist at the paths the plan names. Each has the shared body line, its tool's read-only setting, a description, no write tool in `tools:`, and no format keyword. Each is far under 25 lines. Passed on reading.
- Prompt `harness/reviewers/architecture.reviewer.md`. It has the six headings in order, the four kinds, `block` and `flag`, `read-only`, `AGENTS.md`, "Review checklist", `findings_count:` and `docs/reviews/`. I found no project term or tool name in it. Passed on reading.
- `findings_count:` holders outside the drafts and plans folders are the prompt and reviews 0001 and 0002. Each of those review names matches the regex in the T-2 check. Passed on reading.
- `docs/reviews/README.md` has the naming pattern, the four statuses, and the path to the prompt. Passed.
- `harness/reviewers/README.md` has the `## How to test` heading, all six tool names and the pointer paths. Passed, apart from F-3.
- `README.md` lists `harness/reviewers/`, `docs/reviews/` and the five pointer folders, and says "Not yet tested in any tool". Passed.
- `VOCABULARY.md` lists the `architecture.reviewer.md` type. Passed.
- `harness/loop/scope-check.sh` accepts `--all`. I did not run it.
- `harness/loop/` tests and the gate G-1 to G-3 were not run.
- `CURRENT` names `05-plan-path`. Plan 06 is not approved, so that is correct.
- Not checked: `BRANCHING.md`, the rest of the repo's `docs/`, and whether the T-1 to T-4 checks exit 0 today.
