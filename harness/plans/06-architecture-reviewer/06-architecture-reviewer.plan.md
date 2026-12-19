---
plan: 06-architecture-reviewer
scope_doc: docs/scopes/06-architecture-reviewer.scope.md
status: approved
round_limit: 3
---

# Plan 06-architecture-reviewer — A read-only architecture reviewer that works in any repo and any coding tool

> The agent drafts this plan as `harness/drafts/06-architecture-reviewer/06-architecture-reviewer.plan.md`, with `06-architecture-reviewer.check.sh` and `06-architecture-reviewer.gate.yaml` beside it in the same folder.
> A person approves it by running `harness/loop/approve.sh 06-architecture-reviewer`, which moves the folder to `harness/plans/06-architecture-reviewer/`.
> After approval only the Status column changes, and only `mark-done.sh` changes it.
> Renumbered from `02-architecture-reviewer` on 2026-12-19, because jig `main` gave 02 and 03 to other scopes. Plan 02 was approved and built on its own branch, which never merged. This draft replaces it and needs approving again. The work is already built, so each task's check passes before approval. "Tests run first" shows each check failing on a tree without the work.

## What this plan delivers

jig ships one architecture reviewer: a read-only prompt that checks a proposed change against the project's own standards and records, reachable from Claude Code, Codex, Cursor, Gemini CLI, Copilot and OpenCode through short pointer files.

## Tasks

Do the tasks in order. A task starts only when every task it depends on is `done`.

The check script is this plan's test. It was run against the repo before approval, and every task failed (see "Tests run first").

| ID | Task | Depends on | Check | Round limit | Status |
|---|---|---|---|---|---|
| T-1 | Write the shared prompt `harness/reviewers/architecture.reviewer.md`, as "The shared prompt" below describes. | — | `bash harness/plans/06-architecture-reviewer/06-architecture-reviewer.check.sh T-1` | 3 | done |
| T-2 | Write the six pointer files, as "The pointer files" below describes. | T-1 | `bash harness/plans/06-architecture-reviewer/06-architecture-reviewer.check.sh T-2` | 3 | done |
| T-3 | Write `harness/reviewers/README.md` and `docs/reviews/README.md`. | T-2 | `bash harness/plans/06-architecture-reviewer/06-architecture-reviewer.check.sh T-3` | 3 | done |
| T-4 | Update `AGENTS.md` and `README.md`, as "Entry docs" below describes. | T-3 | `bash harness/plans/06-architecture-reviewer/06-architecture-reviewer.check.sh T-4` | 3 | done |

## The shared prompt

`harness/reviewers/architecture.reviewer.md`. It names no project and no coding tool. Its sections, in this order:

1. **Your role.** You review a proposed change: a draft plan, a diff, or a set of files. You are independent. You did not make the change and do not assume it is right. You are read-only: you never edit, create or delete a file, and never run a command that changes anything. You never approve. A person decides on every finding.
2. **What you read.** Find the project's files through `AGENTS.md`. If it has a table that maps jig terms to the project's own files, use those paths. Otherwise use jig's: the spec's `ruleset:` field, then the ruleset's `rules.md` or the standards record; the build records `docs/build.*.md`; decision records in `docs/decisions/`; the open items in each record. Read the source code to confirm what exists.
3. **The core rule.** A change either follows a written invariant or standard, or it is reported as an unstandardized pattern. It is never made silently and left as precedent. A change to an architecture document must back every new claim with a written standard or with code. Run every section titled "Review checklist" in the ruleset or standards record that applies to the paths the change touches.
4. **Finding kinds.** `invariant_violation`: breaks a row in the Invariants section. `standard_violation`: breaks another written rule. `missing_required_element`: leaves out something a rule requires for what is being added. `unstandardized_pattern`: no rule covers it, or a document states an open item as settled, or one case is turned into a general rule. Severity: `block` for an invariant or a MUST rule, `flag` for the rest. Both are recommendations.
5. **What you do not do.** No judgment of code quality, speed or taste. No new rules: a pattern worth a rule becomes a finding that says so. No file changes.
6. **The review you return.** The format, written once, here. Front matter: `reviewed`, `reviewer: architecture`, `verdict: conforms | findings`, `findings_count:`, `date`, `review_file`. Then a summary table (ID, kind, severity, status, one-line summary), one section per finding (location, the decision under review, the rule checked and what was found, recommendation, `Status: Open`), and a section listing what was checked and passed. The review is returned with no code fence around it. The caller saves it unchanged at `review_file`: the folder `AGENTS.md` maps for reviews, or `docs/reviews/`, with the next free four-digit number.

## The pointer files

Each file holds its tool's name, description and read-only setting, and one body line, the same in all six:

> Read `harness/reviewers/architecture.reviewer.md` and follow it exactly. It is your full instructions.

The description says: use it on a draft plan before approval and on a change before release, when the change makes an architectural choice. No file is longer than 25 lines or repeats the prompt.

| Tool | File | Read-only setting | Source |
|---|---|---|---|
| Claude Code | `.claude/agents/architecture-reviewer.md` | `tools: Read, Grep, Glob` | Official docs, read directly |
| Codex | `.codex/agents/architecture-reviewer.toml` | `sandbox_mode = "read-only"`; the body line goes in `developer_instructions` | Guides only. The official page could not be read from this session. |
| Cursor | `.cursor/agents/architecture-reviewer.md` | `readonly: true` | Official docs, via search |
| Gemini CLI | `.gemini/agents/architecture-reviewer.md` | `kind: local` and `tools: [read_file, grep_search, glob, list_directory]` | Docs example confirms `read_file` and `grep_search`. `glob` and `list_directory` are not confirmed. |
| Copilot | `.github/agents/architecture-reviewer.agent.md` | `tools: ['read', 'search']` | Official alias table, via search |
| OpenCode | `.opencode/agents/architecture-reviewer.md` | `mode: subagent` and `permission:` with `edit: deny` and `bash: deny` | Docs pattern, via search. Open issue anomalyco/opencode#45078 says a subagent reached through the task tool can still edit. |

The prompt's own read-only rule is the backstop wherever a tool's setting is wrong or ignored.

## Entry docs

- `AGENTS.md`, PLAN row: before a person approves, run the architecture reviewer on the draft plan and save its review.
- `AGENTS.md`, VERIFY row: run the architecture reviewer on the change and save its review.
- `AGENTS.md`, "What you must never change": the `docs/` line gains one exception, saving a review in `docs/reviews/` (or the folder `AGENTS.md` maps for reviews). See Decision 2.
- `README.md`: the repo tree lists `harness/reviewers/` and `docs/reviews/`. "Add jig to a repo you already have" step 2 adds the pointer folders `.codex/`, `.cursor/`, `.gemini/`, `.github/agents/` and `.opencode/`. "What is built so far" gains a row for reviewers.

## Tests run first

The checks in this draft were run on 2026-12-19 against jig `main` at `bf8a1df`, which has no reviewer files. Every task failed, as it must:

```
FAIL T-1: harness/reviewers/architecture.reviewer.md not found
FAIL T-2: .claude/agents/architecture-reviewer.md not found
FAIL T-3: docs/reviews/README.md not found
FAIL T-4: AGENTS.md does not contain: harness/reviewers/architecture.reviewer.md
```

The format part of T-2 was also tested on its own. With the reviewer files present, a planted file `docs/reviews/notes.md` holding the review format line made T-2 fail. Saved reviews named `<NNNN>-<name>.review.md` pass.

On this branch the work is already built, carried from plan 02, so all four checks pass before approval.

One change from plan 02: the T-2 check now allows the review format line in saved reviews under `docs/reviews/`. Plan 02's check failed as soon as review 0001 was saved (review 0001, F-1). The pointer-file tests in T-2 are unchanged.

## How the tasks cover the scope

| Success criterion | Task |
|---|---|
| SC-1 | T-1 |
| SC-2 | T-2 |
| SC-3 | T-2 |
| SC-4 | T-4 |
| SC-5 | T-3 |
| SC-6 | Gate G-1 and G-2 |
| SC-7 | Human, at release approval. A person runs the reviewer in Claude Code on one draft plan. |
| SC-8 | Human, at release approval. A person loads the reviewer in each of the other five tools, using `harness/reviewers/README.md`. |

## Rules from the ruleset

jig itself has no ruleset. The process rules in `harness/rules.md` apply.

| Rule | How it is checked |
|---|---|
| P-1 A task is done only when its check passes | `mark-done.sh` |
| P-2 An approved plan changes only in its status column | `mark-done.sh` against the approval hash |
| P-10 File names follow `<stub>.<type>.<extension>` | The shared prompt is `architecture.reviewer.md`, a type added to `VOCABULARY.md` on 2026-12-11 (`docs/decisions/0006-vocabulary-reviewer-terms.decision.md`). Pointer files keep the names their tools require, like `CLAUDE.md`. |

## Not in this plan

See scope §5. Also: no example review in `docs/reviews/`. A new jig project starts with no reviews, as it starts with no plans. CSFLite's pilot produces the first real one.

## Decisions

1. **One body line in every pointer** (agent proposal, accepted by the person on 2026-12-19). Recorded in `docs/decisions/0002-one-pointer-line.decision.md`. The six pointers carry the same sentence, so the check can confirm they all point to the same prompt.
2. **An agent may save a review in `docs/reviews/` outside PLAN** (agent proposal, approved by the person on 2026-12-12). Recorded in `docs/decisions/0003-save-reviews-outside-plan.decision.md`. `AGENTS.md` today allows `docs/` changes only during PLAN with a person present. A review is saved at VERIFY too. Without this exception, the agent could not save it.
3. **The reviewer runs at PLAN and at VERIFY for every scope** (agent proposal, approved by the person on 2026-12-12). Recorded in `docs/decisions/0004-reviewer-at-plan-and-verify.decision.md`. The source agent ran "proactively" when the tool chose. Fixed points are predictable in every tool. A scope with no architectural choice gets a short "conforms" review.
4. **Project checklists sit under a heading titled "Review checklist"** (agent proposal, approved by the person on 2026-12-12). Recorded in `docs/decisions/0005-review-checklist-heading.decision.md`. The reviewer needs a fixed marker to find them in a ruleset or standards record. This plan does not add the heading to `docs/template.standards.md`; a project adds it when it has a checklist.
5. **Renumber to 06** (person, 2026-12-19) **and fix the T-2 format check before re-approval** (agent proposal, accepted by the person on 2026-12-19). See the note at the top and "Tests run first". Decision record `docs/decisions/0001-renumber-architecture-reviewer.decision.md` records it.

## Open items for a person

| ID | Item |
|---|---|
| OI-1 | The Codex and Gemini CLI settings marked unconfirmed above are tested at SC-8, not before. |
