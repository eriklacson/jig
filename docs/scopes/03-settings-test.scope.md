---
doc: scope
scope: 03-settings-test
spec_outcomes: []
status: ready for plan
version: 0.1
date: 2026-12-12
---

# Scope 03-settings-test — Close the gaps the review found in the settings test

> Scope `02-permission-rules` (eriklacson/jig#8) made the file rules in `.claude/settings.json` work and added `harness/loop/tests/test_settings.py`. The independent review of the CSFLite copy (eriklacson/CSFLite#94) found that the test misses some broken settings, and that two doc sentences say more than is true.
> The settings themselves are correct. Only the test that guards them, and the docs, change.
> Accepted by a person in chat on 2026-12-12 (`status: ready for plan`). The agent ran `approve.sh` on their instruction.

## 1. What this scope delivers

The settings test fails on any `!` rule other than the `.env.example` exception and on `Glob(path)` and `Grep(path)` rules, and the docs say exactly when an edit asks first and what a leading `/` means.

## 2. Rows it covers

| Record | Row ID |
|---|---|
| `harness/rules.md` | P-2 |

## 3. Success criteria

| ID | Criterion | Checked by |
|---|---|---|
| SC-1 | The test fails when any rule, in any list, starts its path with `!`, except `Edit(!.env.example)` in the deny list. For example `Edit(!**)`, `Edit(!*.key)`, `Edit(!.env)` or `Edit(!/harness/plans/**)` added to the deny list. | Plan check T-1 (mutation run) |
| SC-2 | The test fails on a `Glob(path)` or `Grep(path)` rule with a path other than `*`, in any list | Plan check T-1 (mutation run) |
| SC-3 | The test passes on the current settings. `.claude/settings.json` does not change. The existing test functions do not change. | Plan checks T-1, T-2 |
| SC-4 | `AGENTS.md` says edits outside `docs/` and drafts ask first only in the default permission mode, and says "Every rule there that names a path", not "Every file rule" | Plan check T-2 |
| SC-5 | `harness/README.md` says a leading `/` in a project rule means the folder Claude Code was started in, so start it at the repo root | Plan check T-2 |

## 4. Deliverables

| ID | Deliverable | Description |
|---|---|---|
| D-1 | Two new tests | In `harness/loop/tests/test_settings.py`: `test_no_path_rules_for_glob_grep` and `test_only_env_example_exception` |
| D-2 | Corrected docs | The sentences in SC-4 and SC-5 |

## 5. Not in this scope

| ID | Left out | Why |
|---|---|---|
| NG-1 | Blocking a `defaultMode` such as `acceptEdits` or `bypassPermissions` in the settings | That would be a new rule. The review rated it minor. A person decides it separately. |
| NG-2 | Shell writes to secret files | Unchanged from scope `02-permission-rules` NG-1. |
| NG-3 | Changing `.claude/settings.json` | The settings are correct. |
| NG-4 | Carrying the fix to CSFLite | Done in CSFLite's own scope after this one, together with CSFLite's least-access ADR. |

## 6. Open items

| ID | Item | Why it is still open | What it blocks |
|---|---|---|---|
| OI-1 | None | — | — |
