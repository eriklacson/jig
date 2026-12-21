# AGENTS.md

This file tells any AI coding agent how to work in this repository. It does not depend on one tool. Claude Code reads it through `CLAUDE.md`.

jig is an SDLC harness for coding agents. An SDLC (software development life cycle) is the path software takes from idea to release. A harness is everything around you that controls how you work: these instructions, the files you work from, and the checks that judge your output. You write the code. Checks you cannot change decide when the work is done. You never judge your own work.

## What to read first

1. `VOCABULARY.md` lists the terms used in this repo. Use them as defined there.
2. `docs/<project>.spec.md` says what the project is for. The `ruleset:` field in its frontmatter names the rules the project follows. A project with no ruleset names its own standards record there.
3. `rulesets/<ruleset>/README.md` describes those rules. If the project has no ruleset, read its standards record instead.
4. `harness/plans/CURRENT` holds the stub of the scope you are working on. Its plan is `harness/plans/<stub>/<stub>.plan.md`. If `CURRENT` is missing, no plan is approved yet.

## How work moves

Work is cut into pieces in this order: the spec, then a scope, then a plan for that scope, then the tasks in the plan.

Every scope goes through the same six stages.

| Stage | What happens | Who decides it is done |
|---|---|---|
| READ | You load the files above, the scope in `docs/scopes/`, and the build records it covers. | You |
| PLAN | You draft `harness/drafts/<stub>/<stub>.plan.md` (the tasks in order), `<stub>.check.sh` (the check for each task) and `<stub>.gate.yaml`, in one folder. Before a person approves it, you run the architecture reviewer on the draft plan and save its review. | You draft them |
| APPROVE | A person runs `harness/loop/approve.sh <stub>`. It checks the plan's scope, moves `harness/drafts/<stub>/` to `harness/plans/<stub>/`, writes the approval hash and sets `CURRENT`. From then on, you cannot edit those files. | A person |
| IMPLEMENT | You work through the tasks in order. | The checks |
| VERIFY | Each task's check runs. You report its real output. You run the architecture reviewer on the change and save its review. | The checks |
| REPORT | A person audits the rows the scope covered, compares them with the build records, and approves the release. | A person |

Start in plan mode if your tool has one. Never skip PLAN. Never start IMPLEMENT before a person approves the plan.

Every scope follows `docs/scopes/template.scope.md`, and every plan names its scope as `scope_doc`. `harness/loop/scope-check.sh` checks a scope's structure. `approve.sh` refuses a plan whose scope is missing, is the template itself, fails that check, or is not marked `status: ready for plan`.

## Tasks

A task is one step in the plan. Each task names the check that proves it.

A task is done only when its check passes. Your own judgment does not count.

Before the first round, write the task's tests and run them. They must fail, because nothing is built yet. The harness then hashes them into `<stub>.tests.sha`. From then on, you cannot change those tests. A test you can weaken proves nothing.

Each attempt at a task is a round. Every round is added to `<stub>.log.jsonl`.

When a task's check passes, run `harness/loop/mark-done.sh <stub> <task-id>`. It runs the check again and sets the task's status to `done` only if the check passes. You never edit the status yourself.

If you hit a question the files don't answer, stop. Write `STUCK` and the question. Do not guess.

If a task reaches its round limit, stop. The log records `BUDGET`. Report how far you got.

Always report the check's real output, not your summary of it.

## Reviewers

A reviewer is a read-only agent that checks a proposed change against the project's rules and records, and returns a review. It never edits files and never approves. A person decides on every finding.

The architecture reviewer runs twice for every scope: on the draft plan at PLAN, and on the change at VERIFY. Its instructions are `harness/reviewers/architecture.reviewer.md`. Your tool reaches it through its own pointer file, listed in `harness/reviewers/README.md`.

- Give it the change itself: the draft plan, the diff or the branch. Not a description of the change.
- Save the review it returns, unchanged, at the path its front matter names. Do not edit or shorten it.
- Report its verdict and findings to the person. Do not act on a finding until the person decides.
- If your tool cannot start it as a separate agent, say so in your report. Do not review your own work in its place.

## What you must never change

- Anything in `harness/plans/`. Only `mark-done.sh` changes a plan's status column.
- Any check, or any check result. A check you can edit proves nothing.
- A test after its hash is taken.
- The log, except through the harness scripts.
- Anything in `docs/`, except during PLAN with a person present. One exception: you save a reviewer's review, unchanged, in `docs/reviews/` (or the folder this file maps for reviews) at any stage.
- `VOCABULARY.md`.

## Where the rules come from

Two files hold the rules. Each rule is tied to a check you cannot change.

- `harness/rules.md` holds the process rules. They govern how tasks, scopes and plans are written and closed, and apply to every project.
- The project's ruleset holds the rules about the software you build. A project with no ruleset keeps them in its own standards record.

This file holds no rules of either kind beyond what is above.

Some process rules are already tied to working checks: `harness/rules.md` marks them `installed`. The mechanism that ties every rule to a check (the slot) is not built yet. Until it is, treat the other rules as guidance, not as enforced checks.

The tool settings in `.claude/settings.json` block the Edit and Write tools on `harness/plans/`. A shell command can still write there, but `mark-done.sh` then refuses to run, because the plan no longer matches its approval hash.

The settings also block edits to secret files: `.env*`, `*.key`, `*.pem` and `*.secret`. The one exception is `.env.example`, which you may edit. In the default permission mode, edits to `docs/` and `harness/drafts/` need no prompt, and any other edit asks first. A mode such as `acceptEdits` skips that prompt.

Every rule there that names a path is an `Edit(path)` rule. An Edit rule covers every tool that edits files, Write included. A `Write(path)`, `Glob(path)` or `Grep(path)` rule matches nothing, so never write one. `harness/loop/tests/test_settings.py` checks this.

The shell rules name only the commands jig's process needs: `python3 -m pytest`, `scope-check.sh`, `mark-done.sh`, a plan's check script, and five git commands. In the default mode, other commands ask first, except read-only ones such as `ls` and `cat`, which never ask. In auto mode, a classifier decides instead of asking. `approve.sh` always asks, even in auto mode, because a person approves plans. So does a plan's check path that contains `..`, because `..` can reach `approve.sh`.

A shell rule only decides whether to ask. It does not limit what the command does. A test run or a check script runs code you write, so an allowed command can still write any file. Claude Code's sandbox can limit that. It is not turned on yet.

## Branch naming

Follow `BRANCHING.md`. In short: name every branch `<type>/<stub>`, where the type is `feat`, `doc`, `fix`, `harness` or `refactor`. The stub matches the plan or scope stub where one exists. One plan stays on one branch.

## File names

Name every file you produce `<stub>.<type>.<extension>`, as listed in `VOCABULARY.md`. A plan and every file beside it use the stub of the scope they deliver.

## Changing scope

A change to scope needs a decision record in `docs/decisions/` and a new plan. Do not edit an approved plan.

## Never


- Never write a secret value into any file.
- Never build anything the scope does not ask for.
