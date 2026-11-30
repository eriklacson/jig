---
doc: scope
scope: 01-loop-scripts
spec_outcomes: []
status: draft
version: 0.1
date: 2026-11-30
---

# Scope 01-loop-scripts — Loop scripts and per-scope folders, carried over from the CSFLite pilot

> CSFLite is jig's first project and its pilot. Three CSFLite plans built parts jig lists as unbuilt in eriklacson/jig#6. This scope carries them into jig, without CSFLite-specific content.
> Source: CSFLite `master`, `harness/`, `BRANCHING.md`, `AGENTS.md` and `docs/scopes/template.scope.md`.
> Drafted by the agent for a person to review. The person sets `status: ready for plan` when it is accepted.

## 1. What this scope delivers

jig ships working `approve.sh`, `mark-done.sh` and `scope-check.sh` with their tests, uses one folder per scope under `harness/drafts/` and `harness/plans/`, and its docs and rules say so.

## 2. Rows it covers

| Record | Row ID |
|---|---|
| `harness/rules.md` | P-1 |
| `harness/rules.md` | P-2 |
| `harness/rules.md` | P-5 |
| `harness/rules.md` | P-6 |

## 3. Success criteria

| ID | Criterion | Checked by |
|---|---|---|
| SC-1 | The harness tests pass in jig | `python3 -m pytest -q harness/loop/tests` |
| SC-2 | Every scope in jig passes the scope check | `bash harness/loop/scope-check.sh --all` |
| SC-3 | Docs, templates and hooks describe one folder per scope and approval by `approve.sh` | Plan check T-3 |
| SC-4 | P-1, P-2, P-5, P-6 and the new P-11 are marked installed, and the scope template has the `OI-1` example row | Plan check T-4 |
| SC-5 | `BRANCHING.md` exists, and `AGENTS.md` and `README.md` point to the new scripts and state the Python requirement | Plan check T-5 |
| SC-6 | Pre-commit and CI run the harness tests and the scope check | Plan check T-6 |
| SC-7 | No CSFLite-specific text arrives in the carried files | Plan check T-7 |
| SC-8 | Each carried file differs from CSFLite `master` only by the neutral wording this plan lists | human |

## 4. Deliverables

| ID | Deliverable | Description |
|---|---|---|
| D-1 | Loop scripts | `harness/loop/planlib.py`, `approve.sh`, `mark-done.sh`, `scope-check.sh` |
| D-2 | Harness tests | `harness/loop/tests/test_scope_check.py`, with neutral fixtures |
| D-3 | Per-scope folders | `VOCABULARY.md`, `harness/README.md`, `harness/loop/README.md`, `harness/plans/template.plan.md`, `.claude/hooks/README.md`, `.claude/loop.md` |
| D-4 | Rules and scope template | `harness/rules.md` P-1, P-2, P-5, P-6 installed and P-11 added; `docs/scopes/template.scope.md` gets the `OI-1` row |
| D-5 | Branch naming and entry docs | New `BRANCHING.md`; `AGENTS.md` and `README.md` updated |
| D-6 | Pre-commit and CI | A `scope-check` hook; CI steps for the harness tests and `scope-check.sh --all` |

## 5. Not in this scope

| ID | Left out | Why |
|---|---|---|
| NG-1 | `stop-check.sh`, `gate.sh`, the Stop hook, the tests hash, the log and the slot | Not built in CSFLite either. Still tracked in eriklacson/jig#6. |
| NG-2 | CSFLite's own docs: `docs/specs/`, its plans, its scope files, its `standards.md` rows | Project content, not harness |
| NG-3 | The three open findings from CSFLite PR #82 (two weak tests, one overstated `--all` line) | Fixed in CSFLite first, then carried over |
| NG-4 | New tests or behaviour beyond what CSFLite has | Carry-over only. Nothing new is built. |

## 6. Open items

| ID | Item | Why it is still open | What it blocks |
|---|---|---|---|
| OI-1 | Remove plan `00-restructure` and reset `CURRENT` | `CURRENT` names it and all its tasks read `todo`. Once `approve.sh` exists it refuses new plans while that is so. | Using `approve.sh` in jig |
| OI-2 | Branch name | `harness/01-loop-scripts` follows the carried `BRANCHING.md`. The session branch is `claude/vibrant-ptolemy-f6hmgf`. | Push and PR |
| OI-3 | Harness steps in jig's CI template | Projects replace `ci.yaml`. The harness steps would be the part they keep. | T-6 |
| OI-4 | Python requirement | The scripts need `python3` (standard library only). The tests need `pytest`. | T-5 wording |
