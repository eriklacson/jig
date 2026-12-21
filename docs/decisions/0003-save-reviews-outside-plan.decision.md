# 0003 — An agent may save a review in docs/reviews/ at any stage

**Status:** Accepted
**Date:** 2026-12-12
**Context:** `AGENTS.md` lets an agent change `docs/` only during PLAN with a person present. The architecture reviewer also runs at VERIFY. It cannot save its own review, so the calling agent must save it, outside PLAN.
**Decision:** One exception to the `docs/` rule: an agent saves a reviewer's review, unchanged, in `docs/reviews/`, or in the folder `AGENTS.md` maps for reviews, at any stage. Nothing else in `docs/` is covered. Proposed by the agent in plan 06 (then plan 02). Approved by the person on 2026-12-12.
**Consequences:** Reviews are saved when they are made, at PLAN and at VERIFY. The agent may not edit or shorten a review. A person still sets each finding's status.
**Affects:** `AGENTS.md` "What you must never change"; `docs/reviews/README.md`
