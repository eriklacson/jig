---
doc: scope
scope: 06-architecture-reviewer
spec_outcomes: []
status: ready for plan
version: 0.3
date: 2026-12-19
---

# Scope 06-architecture-reviewer — A read-only architecture reviewer that works in any repo and any coding tool

> Source: the `architecture-validator` agent from another project, given by a person on 2026-12-07. This scope keeps its method and drops everything tied to that project.
> CSFLite pilots it. Its own scope, `architecture-reviewer`, adopts these files.
> The source agent is called `architecture-validator`. The person approved renaming it `architecture-reviewer` on 2026-12-11, to match the term review.
> Drafted by the agent. Accepted by a person on 2026-12-11 (`status: ready for plan`).
> Version 0.2, 2026-12-12: the person approved the plan's three design decisions (saving reviews outside PLAN, running the reviewer at PLAN and VERIFY for every scope, and the "Review checklist" heading). D-1, D-5 and the open items now say so.
> Version 0.3, 2026-12-19: renumbered from `02-architecture-reviewer`, at the person's direction, because jig `main` gave 02 and 03 to other scopes. Nothing else in the scope changed. Decision record 0001 records it.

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
| D-1 | Shared reviewer prompt | `harness/reviewers/architecture.reviewer.md`. The method: read the change, check it against the project's invariants, standards, records, open gaps and decisions, and report. Four finding kinds: invariant violation, standard violation, missing required element, unstandardized pattern. Two severities: block and flag. It is read-only, writes no new standard, and the caller saves its review. It runs every section titled "Review checklist" in the project's ruleset or standards record. Holds the review format. |
| D-2 | Six pointer files | `.claude/agents/architecture-reviewer.md`, `.codex/agents/architecture-reviewer.toml`, `.cursor/agents/architecture-reviewer.md`, `.gemini/agents/architecture-reviewer.md`, `.github/agents/architecture-reviewer.agent.md`, `.opencode/agents/architecture-reviewer.md`. Each holds its tool's name, description and read-only setting, and one instruction: read the shared prompt and follow it. |
| D-3 | Reviewers README | `harness/reviewers/README.md`. What a reviewer is, how the pointers work, how to add a tool, and how to test the reviewer in each tool. |
| D-4 | Reviews folder | `docs/reviews/README.md`. A review is saved as `docs/reviews/<NNNN>-<name>.review.md`. Each finding carries a status: Open, Fixed, Accepted or Won't Fix. A project that already keeps reviews elsewhere maps the folder in `AGENTS.md`. |
| D-5 | Entry docs | `AGENTS.md`: for every scope, call the reviewer on the draft plan at PLAN and on the change at VERIFY, and save the review it returns. The rule that limits `docs/` changes to PLAN gains one exception: saving a review in `docs/reviews/`, or the folder `AGENTS.md` maps for reviews. `README.md`: list `harness/reviewers/`, `docs/reviews/` and the pointer folders. |

## 5. Not in this scope

| ID | Left out | Why |
|---|---|---|
| NG-1 | The "For Product Team" block of the source agent | The person dropped it on 2026-12-07 |
| NG-2 | The source project's invariants, migration checklist, paths and sign-off rules | Project content. A project puts its own checklists in its ruleset or standards record, and the reviewer runs them from there. |
| NG-3 | Generated per-tool copies of the prompt | The person chose pointer files on 2026-12-07 |
| NG-4 | A hook or gate that proves the reviewer ran | The Stop hook and gate runner are not built yet |
| NG-5 | Other reviewers, such as a security reviewer | One reviewer first. The folder allows more later. |
| NG-6 | Edits to `VOCABULARY.md` | Done before this scope. The terms reviewer and review were added on 2026-12-11, by the agent at the person's direction. |

## 6. Open items

| ID | Item | Why it is still open | What it blocks |
|---|---|---|---|
| OI-1 | The read-only settings for Codex (`sandbox_mode = "read-only"`) and Gemini CLI (`glob` and `list_directory` in `tools`) come from guides, not official docs. The official pages could not be opened from the agent's session. Cursor and Copilot were confirmed in their official docs during PLAN. | Not yet tested | SC-8 for Codex and Gemini CLI |
| OI-2 | OpenCode has two open bug reports. One says custom subagents set in the JSON config cannot be called. The other (anomalyco/opencode#45078) says a subagent reached through the task tool can still edit, despite `edit: deny`. | Not tested | SC-8 for OpenCode |

