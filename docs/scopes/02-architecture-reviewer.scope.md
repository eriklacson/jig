---
doc: scope
scope: 02-architecture-reviewer
spec_outcomes: []
status: draft
version: 0.1
date: 2026-12-07
---

# Scope 02-architecture-reviewer — A read-only architecture reviewer that works in any repo and any coding tool

> Source: the `architecture-validator` agent from another project, given by a person on 2026-12-07. This scope keeps its method and drops everything tied to that project.
> CSFLite pilots it. Its own scope, `architecture-reviewer`, adopts these files.
> Drafted by the agent. A person edits it and sets `status: ready for plan`.

## 1. What this scope delivers

jig ships one architecture reviewer: a read-only prompt that checks a proposed change against the project's own standards and records, reachable from Claude Code, Codex, Cursor, Gemini CLI, Copilot and OpenCode through short pointer files.

## 2. Rows it covers

None. This scope adds harness files. It builds no row in a build record.

| Record | Row ID |
|---|---|
| | |

## 3. Success criteria

| ID | Criterion | Checked by |
|---|---|---|
| SC-1 | The shared reviewer prompt exists and names no project and no coding tool | Plan check T-1 |
| SC-2 | Each of the six pointer files exists at its tool's path, names the shared prompt, and makes the agent read-only where its tool allows it | Plan check T-2 |
| SC-3 | No pointer file repeats the prompt. The review format is written in one place only | Plan check T-2 |
| SC-4 | `AGENTS.md` says when to call the reviewer (PLAN and VERIFY) and where a review is saved | Plan check T-4 |
| SC-5 | The review folder has a README that sets the file name and the finding statuses | Plan check T-3 |
| SC-6 | The harness tests and the scope check still pass | `python3 -m pytest -q harness/loop/tests && bash harness/loop/scope-check.sh --all` |
| SC-7 | In Claude Code, the reviewer loads, reads the shared prompt, edits nothing and returns a review in the set format | human |
| SC-8 | In Codex, Cursor, Gemini CLI, Copilot and OpenCode, the reviewer loads and reaches the shared prompt | human |

## 4. Deliverables

| ID | Deliverable | Description |
|---|---|---|
| D-1 | Shared reviewer prompt | `harness/reviewers/architecture.reviewer.md`. The method: read the change, check it against the project's invariants, standards, records, open gaps and decisions, and report. Four finding kinds: invariant violation, standard violation, missing required element, unstandardized pattern. Two severities: block and flag. It is read-only, writes no new standard, and the caller saves its review. Holds the review format. |
| D-2 | Six pointer files | `.claude/agents/architecture-reviewer.md`, `.codex/agents/architecture-reviewer.toml`, `.cursor/agents/architecture-reviewer.md`, `.gemini/agents/architecture-reviewer.md`, `.github/agents/architecture-reviewer.agent.md`, `.opencode/agents/architecture-reviewer.md`. Each holds its tool's name, description and read-only setting, and one instruction: read the shared prompt and follow it. |
| D-3 | Reviewers README | `harness/reviewers/README.md`. What a reviewer is, how the pointers work, how to add a tool, and how to test the reviewer in each tool. |
| D-4 | Reviews folder | `docs/reviews/README.md`. A review is saved as `docs/reviews/<NNNN>-<name>.review.md`. Each finding carries a status: Open, Fixed, Accepted or Won't Fix. A project that already keeps reviews elsewhere maps the folder in `AGENTS.md`. |
| D-5 | Entry docs | `AGENTS.md`: call the reviewer on the draft plan at PLAN and on the change at VERIFY; save the review it returns. `README.md`: list `harness/reviewers/` and `docs/reviews/`. |

## 5. Not in this scope

| ID | Left out | Why |
|---|---|---|
| NG-1 | The "For Product Team" block of the source agent | The person dropped it on 2026-12-07 |
| NG-2 | The source project's invariants, migration checklist, paths and sign-off rules | Project content. A project puts its own checklists in its ruleset or standards record, and the reviewer runs them from there. |
| NG-3 | Generated per-tool copies of the prompt | The person chose pointer files on 2026-12-07 |
| NG-4 | A hook or gate that proves the reviewer ran | The Stop hook and gate runner are not built yet |
| NG-5 | Other reviewers, such as a security reviewer | One reviewer first. The folder allows more later. |
| NG-6 | Edits to `VOCABULARY.md` | Agents may not change it. A person adds the terms (OI-1). |

## 6. Open items

| ID | Item | Why it is still open | What it blocks |
|---|---|---|---|
| OI-1 | `VOCABULARY.md` needs two new terms, **reviewer** and **review**, and two file-name rows. Proposed text is below this table. | Only a person may edit `VOCABULARY.md` | Plan approval. The plan uses both terms. |
| OI-2 | `harness/plans/CURRENT` names `01-loop-scripts`, and its plan still has 7 tasks marked `todo`. Its files sit in the old flat layout, not in `harness/plans/01-loop-scripts/`. | `approve.sh` refuses a new plan while `CURRENT` names a plan with open tasks | Approving this scope's plan |
| OI-3 | The read-only settings for Cursor (`readonly`) and Copilot (the `tools` names) come from community examples. The official docs found so far do not confirm them. | Not yet checked against each tool's current docs | The wording of SC-2 for those two tools |
| OI-4 | OpenCode has an open bug report that custom subagents cannot be called. It names agents set in the JSON config, not Markdown files. | Not tested | SC-8 for OpenCode |
| OI-5 | The source agent is called `architecture-validator`. This scope renames it `architecture-reviewer`, to match the term review. | Needs the person's yes | All file names in D-1 and D-2 |

Proposed text for OI-1:

- Term row. **reviewer**: a read-only agent that checks a proposed change against the project's standards and records, and returns a review. It never edits files and never approves. Lives in `harness/reviewers/<name>.reviewer.md`, with one pointer file per coding tool.
- Term row. **review**: what one reviewer run found. One file per run. Each finding has its own status. Lives in `docs/reviews/<NNNN>-<name>.review.md`.
- File-name row. reviewer, `.md`, stub is the reviewer's name, example `architecture.reviewer.md`, folder `harness/reviewers/`.
- File-name row. review, `.md`, stub is a four-digit number and a name, example `0001-login-routes.review.md`, folder `docs/reviews/`.
