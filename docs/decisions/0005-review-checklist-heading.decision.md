# 0005 — Project review checklists sit under a "Review checklist" heading

**Status:** Accepted
**Date:** 2026-12-12
**Context:** The source agent carried one project's own checklist, for database migrations. jig's reviewer names no project, so a project needs a place for its own checklists that the reviewer can find.
**Decision:** A project puts each of its review checklists in its ruleset or standards record, under a heading titled "Review checklist". The reviewer runs every such section that applies to the paths a change touches. jig's standards template is not changed; a project adds the heading when it has a checklist. Proposed by the agent in plan 06 (then plan 02). Approved by the person on 2026-12-12.
**Consequences:** Project-only checks stay in the project's own rules, not in the shared instructions. A checklist under any other heading is not run.
**Affects:** `harness/reviewers/architecture.reviewer.md` "What you read" and "The core rule"
