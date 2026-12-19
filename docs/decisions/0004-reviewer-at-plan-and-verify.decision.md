# 0004 — The architecture reviewer runs at PLAN and VERIFY for every scope

**Status:** Accepted
**Date:** 2026-12-12
**Context:** The source agent ran "proactively", whenever the coding tool chose to call it. Not every tool calls agents by itself, and those that do are not predictable.
**Decision:** The architecture reviewer runs twice for every scope: on the draft plan at PLAN, before a person approves it, and on the change at VERIFY. A scope with no architectural choice gets a short review with the verdict conforms. Proposed by the agent in plan 06 (then plan 02). Approved by the person on 2026-12-12.
**Consequences:** Every scope leaves at least two reviews in `docs/reviews/`. Small scopes pay for a short review run. If a tool cannot start the reviewer as a separate agent, the agent says so and does not review its own work in its place.
**Affects:** `AGENTS.md` stage table and "Reviewers"; `harness/reviewers/README.md` "When it runs"
