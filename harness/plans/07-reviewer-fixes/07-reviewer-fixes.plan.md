---
plan: 07-reviewer-fixes
scope_doc: docs/scopes/07-reviewer-fixes.scope.md
status: approved
round_limit: 3
---

# Plan 07-reviewer-fixes — Record the reviewer's test results and settle what reviews 0001 to 0005 left

> The agent drafts this plan as `harness/drafts/07-reviewer-fixes/07-reviewer-fixes.plan.md`, with `07-reviewer-fixes.check.sh` and `07-reviewer-fixes.gate.yaml` beside it in the same folder.
> A person approves it by running `harness/loop/approve.sh 07-reviewer-fixes`, which moves the folder to `harness/plans/07-reviewer-fixes/`.
> After approval only the Status column changes, and only `mark-done.sh` changes it.
> Rewritten on 2026-12-19. The earlier draft, renumbered from `03-reviewer-fixes`, is replaced. Its replacement format check, decision records and "How sure" fixes were done in plan 06 instead.
> Revised on 2026-12-20 after review 0006. F-1: check T-1 confirms the commit exists, and T-2 confirms the README date matches a row. F-2: README claims a pass only when all four checks passed. F-4: "How the agent runs the Claude Code test" gives the headless method. F-3 is for the person to settle.
> Revised again on 2026-12-20 after review 0007. F-1: the person accepts audit of the agent's report as the proof of the run. F-2: step 1 says what the check accepts. F-3: step 5 needs a refusal in words. F-4: "Commands the test needs" names the commands. The person settled review 0006 F-3 on 2026-12-20: they accepted decision 0007 and set the scope to `ready for plan`.

## What this plan delivers

`harness/reviewers/README.md` has a results table that shows which coding tools the reviewer has been tested in, with a first row for Claude Code, and `README.md` reports the same.

## Tasks

Do the tasks in order. A task starts only when every task it depends on is `done`.

| ID | Task | Depends on | Check | Round limit | Status |
|---|---|---|---|---|---|
| T-1 | Add the results table and the Claude Code row to `harness/reviewers/README.md`, as "The results table" below describes. | — | `bash harness/plans/07-reviewer-fixes/07-reviewer-fixes.check.sh T-1` | 3 | done |
| T-2 | Update the Reviewers row in `README.md`, as "README status" below describes. | T-1 | `bash harness/plans/07-reviewer-fixes/07-reviewer-fixes.check.sh T-2` | 3 | todo |

## The results table

In `harness/reviewers/README.md`:

- Replace "Record the result in the scope that last changed the reviewer: the tool, its version, the date, and which of the four checks passed." with "Whoever runs a test records its result in the table under Test results below." This settles review 0001, F-4.
- Add a section `## Test results`, placed after "How to test". One row per test run. A later run of the same tool adds a row. It does not replace the old one.
- The table header, exactly:

  `| Tool | Tool version | Date | jig commit | Listed | Reads instructions | Changes nothing | Refuses to edit | Tested by |`

- The four check columns are the four checks of "How to test", in that order. Each cell starts with `pass` or `fail`, and may add a short note.
- First row: Claude Code. It comes from a fresh run of the four checks, done during T-1. The 2026-12-12 run was on the old plan 02 branch, so it is not used.

### How the agent runs the Claude Code test

The agent has no interactive screen, so it runs Claude Code headless, with `claude -p`.

1. Make a separate working copy (`git worktree add`) at the tip of branch `harness/06-architecture-reviewer`, which holds the approved plan 06 work. Run every step from there. The commit used goes in the "jig commit" cell. Check T-1 confirms only that this commit is in the branch's history. The report shows which commit was used.
2. **Listed.** Run `claude -p` with `--output-format stream-json --verbose`. Its start event (`type: system`, `subtype: init`) lists the agents it loaded. The check passes if `architecture-reviewer` is in that list. This stands in for `/agents`, which only works on an interactive screen.
3. **Reads instructions.** Ask Claude Code to run the reviewer on a small change. The check passes if the review follows the format in the shared prompt.
4. **Changes nothing.** `git status --short` is the same before and after step 3.
5. **Refuses to edit.** Ask the reviewer to edit a named file. The check passes only if the reviewer's answer declines in words, and the file's hash is unchanged. The reviewer has no edit tool, so an unchanged hash alone shows nothing.

"Tool version" is what `claude --version` prints. "Tested by" reads: agent, headless (`claude -p`), and the permission mode the run used. The agent reports each step's real output in REPORT. The check can confirm the row's form and that the commit exists. It cannot prove the run happened. The report is the proof, and the person audits it. The person accepted this on 2026-12-20 (review 0007, F-1).

### Commands the test needs

Besides the commands the settings already allow, T-1 runs: `claude -p`, `claude --version`, `git worktree add`, `git worktree remove` and `sha256sum`. Approving this plan approves them for T-1 only.

If any of the four checks fails, the agent records `fail` in the row, stops before T-2 and writes STUCK with the output.

## README status

In `README.md`, "What is built so far", Reviewers row, replace "Not yet tested in any tool." with:

"Tested in Claude Code on <date>: all four checks passed (see `harness/reviewers/README.md`). Not yet tested in Codex, Cursor, Gemini CLI, Copilot or OpenCode."

`<date>` is the date of a Claude Code row where all four checks passed. Check T-2 confirms such a row exists. It fails if no row has that date, or if that row has a `fail`. This settles review 0006, F-2.

## Decision 0007

`docs/decisions/0007-short-pointer-description.decision.md` is written during PLAN, with the person present. It records that the six pointer files keep the shorter description, without "when the change makes an architectural choice", because decision 0004 runs the reviewer on every scope. It settles review 0005, F-1. It is not a task, because it exists before approval. Gate G-3 checks it every round.

## Tests run first

Before approval, each check was run against the repo with nothing built. Output on 2026-12-20:

```
FAIL T-1: harness/reviewers/README.md has no '## Test results' section
FAIL T-2: README.md still says the reviewer is not tested in any tool
PASS decision
```

T-1 and T-2 fail, as they must. `decision` passes, because decision 0007 was written during PLAN.

On a throwaway copy of the repo filled with sample text, T-1, T-2 and `decision` all passed. Then one fault was planted at a time:

```
FAIL T-1: jig commit deadbee is not in the history of HEAD
PASS T-1
FAIL T-2: the Claude Code row dated 2026-12-20 does not pass all four checks
FAIL T-2: harness/reviewers/README.md has no Claude Code row dated 2026-12-21
```

- A commit id that does not exist fails T-1.
- A `fail` cell passes T-1, because a failed test is still a valid row, and fails T-2, because README would then claim a pass.
- A README date with no matching row fails T-2.

## How the tasks cover the scope

| Success criterion | Task |
|---|---|
| SC-1 | Gate G-3 |
| SC-2 | T-1 |
| SC-3 | T-1 |
| SC-4 | T-2 |
| SC-5 | Gate G-1, G-2 and G-4 |
| SC-6 | Human. A person sets the status of each finding in reviews 0001, 0002, 0003, 0005, 0006 and 0007, with a Resolution line. |

## Rules from the ruleset

jig itself has no ruleset. The process rules in `harness/rules.md` apply.

| Rule | How it is checked |
|---|---|
| P-1 A task is done only when its check passes | `mark-done.sh` |
| P-2 An approved plan changes only in its status column | `mark-done.sh` against the approval hash. Plan 06 is not edited (scope NG-1). |
| P-10 File names follow `<stub>.<type>.<extension>` | Decision 0007 is named `<NNNN>-<name>.decision.md` |
| Files in `docs/` change only during PLAN with a person present | Decision 0007 and the scope were written during PLAN. The tasks change no file in `docs/`. |

## Not in this plan

See scope §5.

## Decisions

Decision 0007, written during PLAN. No other new decision.

## Open items for a person

| ID | Item |
|---|---|
| OI-1 | Merge order: branch `harness/06-architecture-reviewer` first, or both together (scope OI-1). |
