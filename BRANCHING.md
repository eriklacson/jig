# Branch naming

Every branch in this repo follows these rules, whoever creates it: a person or an agent. `AGENTS.md` points here.

## The rule

Name every branch `<type>/<stub>`.

- The stub is lowercase letters, digits and hyphens.
- Where a plan or scope exists, the stub matches its stub. Plan `01-login` works on a branch ending in `/01-login`.

## Types

| Prefix | Use for |
|---|---|
| `feat/<stub>` | Features |
| `doc/<stub>` | Documentation |
| `fix/<stub>` | Fixes for bugs, security issues and similar |
| `harness/<stub>` | Agent harness changes: plans, drafts, loop scripts, hooks |
| `refactor/<stub>` | Restructuring or descoping existing work, with no new features |

## One plan, one branch

- All tasks of one plan stay on one branch. `approve.sh` and `mark-done.sh` expect the whole plan in one place.
- Pick the prefix from most of the plan's work. A harness plan with one docs task stays on `harness/<stub>`.

## Examples

| Branch | Why |
|---|---|
| `feat/01-login` | Plan `01-login`. A feature. |
| `harness/02-stop-hook` | Plan `02-stop-hook`. Mostly harness work, even if one task touches a doc. |
| `doc/branch-naming` | A docs change with no plan stub. |
