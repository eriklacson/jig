# 0002 — Every pointer file carries the same one body line

**Status:** Accepted
**Date:** 2026-12-19
**Context:** The architecture reviewer must work in six coding tools. Each tool reads agents from its own folder and format. Copying the instructions into each format would let the copies drift apart.
**Decision:** The instructions live in one file, `harness/reviewers/architecture.reviewer.md`. Each tool gets a short pointer file with its own name, description and read-only setting, and one body line, the same in all six: read the shared file and follow it exactly. Proposed by the agent in plan 06 (then plan 02). Accepted by the person on 2026-12-19, with the fixes for review 0003.
**Consequences:** A change to the instructions reaches every tool at once. Plan 06's T-2 check confirms each pointer holds the line and repeats nothing else. A tool that does not follow the pointer line would not get the instructions; the per-tool tests in `harness/reviewers/README.md` catch that.
**Affects:** `harness/reviewers/architecture.reviewer.md`; the six pointer files listed in `harness/reviewers/README.md`; plan 06 T-2
