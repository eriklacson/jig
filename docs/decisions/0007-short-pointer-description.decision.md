# 0007 — The pointer descriptions keep the shorter wording

**Status:** Accepted
**Date:** 2026-12-19
**Context:** Plan 06 says each pointer file's description reads: use it on a draft plan before approval and on a change before release, "when the change makes an architectural choice". The six pointer files leave out that last phrase. Review 0005 (F-1) found the gap. No check tests the description. The phrase was written before decision 0004, which says the reviewer runs for every scope at PLAN and at VERIFY, whatever the change.
**Decision:** The pointer files keep the shorter wording, without the phrase. The person accepted this on 2026-12-19. Plan 06 is approved and is not edited; this record states where its text and the files differ, and which one holds.
**Consequences:** The descriptions match decision 0004: the reviewer is called for every scope, not only for architectural choices. The reviewer itself still decides how much to check, and gives a short conforms review when a change makes no architectural choice. Plan 06's sentence about the description is superseded by this record.
**Affects:** plan 06 "The pointer files"; the six pointer files listed in `harness/reviewers/README.md`; review 0005 F-1
