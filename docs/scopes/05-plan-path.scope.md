---
doc: scope
scope: 05-plan-path
spec_outcomes: []
status: ready for plan
version: 0.1
date: 2026-12-19
---

# Scope 05-plan-path — Stop `..` in a plan's check path from skipping the `approve.sh` prompt

> Scope `04-bash-rules` made `approve.sh` always ask. An independent review of eriklacson/CSFLite#96, which carried that change to CSFLite, found a gap.
> The allow rule `Bash(bash harness/plans/*)` lets plan check scripts run with no prompt. Its `*` matches any text, so it also matches `bash harness/plans/../loop/approve.sh <stub>`. No ask rule matches that text, so `approve.sh` runs with no prompt.
> The finding rests on the documented matching rules. It was not confirmed in a live run.
> The same review found that `AGENTS.md` says "Any other command asks first". That is too strong: read-only commands never ask, and in auto mode a classifier decides.
> Accepted by a person in chat on 2026-12-19 (`status: ready for plan`). The agent ran `approve.sh` on their instruction.

## 1. What this scope delivers

A plan's check path that contains `..` asks first, a test keeps any folder-wide shell rule guarded the same way, and `AGENTS.md` says truly which commands ask.

## 2. Rows it covers

| Record | Row ID |
|---|---|
| `harness/rules.md` | P-2 |

## 3. Success criteria

| ID | Criterion | Checked by |
|---|---|---|
| SC-1 | The ask list holds the four `approve.sh` rules and, after them, `Bash(bash harness/plans/*..*)`. The allow and deny lists do not change. | Plan check T-2 |
| SC-2 | The settings test fails when a Bash allow rule ends in a folder and `*`, such as `Bash(bash harness/plans/*)`, and the ask list has no matching `..` rule, such as `Bash(bash harness/plans/*..*)`. It passes when the rule is there. The existing tests do not change. | Plan check T-1 (mutation run) |
| SC-3 | The test names no tool that only jig uses, so a project can keep a byte-identical copy | Plan check T-1 |
| SC-4 | `AGENTS.md` no longer says "Any other command asks first". It says read-only commands such as `ls` and `cat` never ask, that in auto mode a classifier decides, and that a plan's check path with `..` asks first. | Plan check T-3 |
| SC-5 | Claude Code starts in the repo with no permission-rule warning | human |
| SC-6 | In auto mode, Claude Code asks before running `bash harness/plans/../loop/approve.sh 05-plan-path` | human |

## 4. Deliverables

| ID | Deliverable | Description |
|---|---|---|
| D-1 | Settings test | One new test in `harness/loop/tests/test_settings.py`. The existing tests do not change. |
| D-2 | Settings | `.claude/settings.json` as in SC-1 |
| D-3 | Updated docs | `AGENTS.md` as in SC-4 |

## 5. Not in this scope

| ID | Left out | Why |
|---|---|---|
| NG-1 | The sandbox | Still waits for its own scope, as decided on 2026-12-19 in `04-bash-rules`. |
| NG-2 | A longer list of broad programs in the test, such as `python3 -c`, `bash -c` or `perl` | The test checks a fixed list. No list can name every program. The person's review stays the guard. |
| NG-3 | The git rules | `git diff` and `git log` can write a file with `--output`. Those rules were there before `04-bash-rules`. |
| NG-4 | CSFLite | Carried in CSFLite's own scope after this one, with the ADR-0012 wording fix. |
| NG-5 | Other spellings that no allow rule matches, such as `bash ./harness/plans/../loop/approve.sh` | In the default mode they ask anyway. `04-bash-rules` OI-1 already records this. |

## 6. Open items

| ID | Item | Why it is still open | What it blocks |
|---|---|---|---|
| OI-1 | The new test covers only allow rules that end in a folder and `*`. A rule with `*` in the middle of a path is not checked. | jig has no such rule. The test can grow when one is added. | Nothing |
