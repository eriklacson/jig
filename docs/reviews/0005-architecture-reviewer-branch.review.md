---
reviewed: commit range bf8a1df..HEAD (branch harness/06-architecture-reviewer: plan 06-architecture-reviewer with its check, gate and approval hash, scope 06, decision records 0001 to 0006, the shared prompt, six pointer files, the reviewers and reviews READMEs, AGENTS.md, README.md, VOCABULARY.md and reviews 0001 to 0004)
reviewer: architecture
verdict: findings
findings_count: 1
date: 2026-12-19
review_file: docs/reviews/0005-architecture-reviewer-branch.review.md

---

# Review: architecture reviewer branch at VERIFY

The verdict is findings: one `flag` and no `block`. The pointer files do not say what the approved plan says their description holds, and no check catches it.

## Summary

| ID | Kind | Severity | Status | Summary |
|---|---|---|---|---|
| F-1 | standard_violation | flag | Accepted | The six pointer descriptions drop the qualifier "when the change makes an architectural choice" that plan 06 says they carry. |

## Findings

### F-1 — standard_violation — flag

- Status: Accepted
- Resolution: The shorter wording stays. See decision 0007. Set by the person on 2026-12-21.
- Location: the `description:` line (or `description =` in the Codex file) in `/home/user/jig/.claude/agents/architecture-reviewer.md` (line 3), `/home/user/jig/.cursor/agents/architecture-reviewer.md` (line 3), `/home/user/jig/.gemini/agents/architecture-reviewer.md` (line 3), `/home/user/jig/.github/agents/architecture-reviewer.agent.md` (line 3), `/home/user/jig/.opencode/agents/architecture-reviewer.md` (line 2) and `/home/user/jig/.codex/agents/architecture-reviewer.toml` (line 2). Plan 06, section "The pointer files", paragraph beginning "The description says:".
- Decision: Each pointer's description reads "Use it on a draft plan before a person approves it, and on the change before release." The plan says the description should read "use it on a draft plan before approval and on a change before release, when the change makes an architectural choice." The phrase "when the change makes an architectural choice" is missing from all six.
- Rule checked: Plan 06, "The pointer files", which is approved. Scope `docs/scopes/06-architecture-reviewer.scope.md` D-2 requires each pointer to hold "its tool's name, description and read-only setting", and does not spell out the description. So the scope is met and the plan's wording is not. No rule in `harness/rules.md`, `AGENTS.md` or `docs/decisions/` covers pointer wording. The plan's own check T-2 tests only the body line, the read-only setting and the absence of repeated text, so no check fails on this.
- Why it matters: Without the qualifier, a tool may ask for the reviewer on every small change, where the plan meant it only for architectural choices. The mismatch is small, but the approved plan and the files disagree.
- Recommendation: The person decides. Either accept the shorter wording and record that in a decision record (`docs/decisions/`), or restore the qualifier in all six files through a new change that a person approves. AGENTS.md says an approved plan cannot be edited, so the plan text itself should not be changed to match the files.

## What was checked

- Method and limits. This session had no shell tool. I could not run `git diff bf8a1df..HEAD`, `git log`, `git status`, the approval hash check (`sha256` of the plan and check script against `06-architecture-reviewer.approved.sha`), `scope-check.sh --all`, the harness tests, gate G-1 to G-3, or the T-1 to T-4 checks. I read the working-tree files and assumed they match HEAD. "Passed" below means I read the text and judged it. It does not mean a command exited 0. The earlier reviews 0003 and 0004 were run the same way, so their results were not repeated here.
- Approval and plan state. `harness/plans/CURRENT` names `06-architecture-reviewer`. The approved folder holds the plan, check, gate and `approved.sha`. All four task rows in the plan read `done`. I could not confirm the hashes. Passed on reading, not verified.
- No `.tests.sha` or `.log.jsonl` exists in the plan folder. This is expected. `harness/loop/README.md` says `stop-check.sh`, which writes both, is unbuilt, and no approved plan in the repo has them. Not a finding.
- Tests-first and rebuilt work. AGENTS.md "Tasks" requires failing tests first. Plan 06 and decision 0001 explain why the work was rebuilt and record the failing output against `bf8a1df`, and the record is in the approved plan. Passed, as a recorded decision. I could not repeat the run.
- `AGENTS.md`. The PLAN row and the VERIFY row name the reviewer. "What you must never change" allows saving a review in `docs/reviews/` at any stage, which matches decision 0003. The "Reviewers" section matches the prompt. Passed.
- `harness/reviewers/architecture.reviewer.md`. It has the six headings in the order T-1 requires. It names the four kinds, `block` and `flag`, the "Review checklist" heading and `docs/reviews/`. I found no project term and no tool name. The review format is written only in its "The review you return" section. Passed on reading.
- Review format placement. A search for `findings_count:`, `verdict:` and `review_file` matches only the prompt, the plan, its check script and reviews 0001 to 0004. Each review file name matches the T-2 regex. Passed on reading.
- The six pointer files. Each exists at its plan path, has the shared body line, its tool's read-only setting, a description, and no write tool. Each is under 25 lines and repeats no review format. Passed on reading, except F-1.
- `harness/reviewers/README.md`. It has the `## How to test` heading, all six tool names, the six pointer paths, and "How sure" cells that match plan 06's source wording. OpenCode names the open bug report anomalyco/opencode#45078. Passed. The second OpenCode report in scope OI-2 is not named there. No rule requires it, so I raise no finding.
- `docs/reviews/README.md`. File names, the four statuses, and the who-writes-what table match the prompt. Passed.
- `docs/decisions/README.md` format and decisions 0001 to 0006. Each follows the README format. Decision 0001 records the renumber and the agent's T-2 change, with the person's acceptance. Decisions 0002 to 0005 back plan 06's Decisions 1 to 4. Passed. Decision 0001 cites scope `07-reviewer-fixes`. That scope is not in this branch, but its branch ref exists (`.git/refs/heads/harness/07-reviewer-fixes`), so I raise no finding.
- `README.md`. It lists `harness/reviewers/`, `docs/reviews/` and the five pointer folders. Add-to-existing-repo step 2 copies the pointer folders. "What is built so far" has a reviewers row. Passed.
- `VOCABULARY.md`. It defines `reviewer`, `review`, and the `&lt;name&gt;.reviewer.md` and `&lt;NNNN&gt;-&lt;name&gt;.review.md` file names. Passed.
- `docs/scopes/06-architecture-reviewer.scope.md`. It follows `docs/scopes/template.scope.md` in its six sections and its table columns. Its status is `ready for plan`, and its deliverables and criteria match the plan. Passed on reading.
- Rules in `harness/rules.md`. P-1, P-2, P-5, P-6, P-9, P-10 and P-11 passed on reading. P-3, P-4, P-7 and P-8 are unbuilt, so no check covers them.
- Ruleset and build records. jig has no spec with a `ruleset:` field, no `docs/build.*.md` records and no ruleset `Review checklist`, so no checklist applies. The only "Review checklist" text found is in decision 0005, the reviews and the plan, and in `docs/template.standards.md`, which has no such heading. Not applicable.
- Not checked: the `git` range itself, the approval hashes, `scope-check.sh --all`, the harness tests, the gate, the six tools themselves (SC-7 and SC-8 are human checks), and whether the check scripts exit 0 today.
