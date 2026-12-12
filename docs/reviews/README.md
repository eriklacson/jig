# docs/reviews/

One reviewer run, one file. A **review** records what a reviewer found when it checked one change. `VOCABULARY.md` defines the term. `harness/reviewers/README.md` explains the reviewers.

A review is not a check. A check is a command that passes or fails. A review is advice, and a person decides on each finding.

## File names

```
<NNNN>-<name>.review.md
```

- `NNNN` is four digits, given in order, never reused. Start at `0001`.
- The name is two to five lowercase words joined by hyphens. It says what was reviewed, not what was found. For example: `0003-login-routes-plan.review.md`.

A project that already keeps reviews somewhere else maps that folder in `AGENTS.md`, with its own naming. The reviewer follows the mapping.

## Who writes what

| Step | Who | What |
|---|---|---|
| Review | The reviewer | Returns the review as text. It cannot save files. |
| Save | The agent that called it | Saves the text unchanged at the path the review gives in its front matter. `AGENTS.md` allows this outside PLAN. |
| Decide | A person | Sets each finding's status, and adds a Resolution line when it changes. |

The format of a review is written once, in `harness/reviewers/architecture.reviewer.md`. It is not repeated here.

## Finding status

Each finding has its own status. The review as a whole has none. It is never "closed", because its findings are settled one by one.

| Status | Meaning |
|---|---|
| `Open` | Found, not yet dealt with. Every finding starts here. |
| `Fixed` | The change was corrected. The Resolution line says how. |
| `Accepted` | It is as intended. The reason is recorded, and the finding stays as the answer. |
| `Won't Fix` | It is real, but not worth fixing. The reason is recorded. |

Findings are never deleted. The file is the record.

A finding settled by a real design decision links to the decision record that settles it.
