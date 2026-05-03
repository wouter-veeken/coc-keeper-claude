# Plot Threads

Active threads the keeper is tracking. This file replaces `bd` (Beads) when it's not installed.

## Open

| ID   | Thread | Priority | Blocked by | Introduced | Notes |
| ---- | ------ | -------- | ---------- | ---------- | ----- |
| *(none yet)* | | | | | |

## Resolved

| ID | Thread | Resolution | Session resolved |
|---|---|---|---|
| *(none yet)* | | | |

---

### How to use this file

- **ID**: Simple incrementing number (T001, T002, ...).
- **Priority**: 1 = urgent/time-pressure, 2 = active, 3 = background.
- **Blocked by**: Another thread ID if this can't resolve until that one does. Empty = ready to surface.
- To find **ready threads**: look for open rows where "Blocked by" is empty. Prioritize by priority number.
- When a thread resolves, move it from Open to Resolved with a brief note on how it was resolved.
