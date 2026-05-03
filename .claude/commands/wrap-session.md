End the current session. Follow these steps in order:

## 1. Confirm with the player

Ask the player if they have any final actions before we close. Wait for their response. If they do, resolve those actions first, then proceed.

## 2. Write the session log

Check `campaign/sessions/` for the highest-numbered session file. Create the next one (e.g., if `0003.md` exists, create `0004.md`).

**Idempotency check:** Before writing, verify a log for this session doesn't already exist (e.g., from a failed earlier attempt). If it does, update it in place rather than creating a duplicate.

Use the template from `campaign/sessions/_template.md`. Fill in all sections:
- Summary (narrative, atmospheric, 2–3 paragraphs)
- Key events (bulleted)
- Clues found
- State changes (all mechanical changes)
- Open threads (reference Beads IDs where available)
- Keeper reflections (what went well, what the player engaged with, pacing notes, observations about player theories and misconceptions)
- Ended at (physical location, in-game time, what they're about to do)

## 3. Update PC files

Update all PC files in `campaign/characters/pcs/` with any changes from this session:
- HP, MP, Sanity changes
- Inventory gained or lost
- New skills used or improved
- New notes (relationships, phobias, madness episodes)

## 4. Update NPC files

For any NPC whose status, knowledge, or relationship changed this session, update their file. If an NPC was introduced this session and doesn't have a file, create one from the template.

## 5. Update location files

For any location where new information was discovered, update the file. Move entries from "Hidden" to "Points of interest" as appropriate. If a new location was visited and doesn't have a file, create one from the template.

## 6. Update the index

Add any new entities (NPCs, locations, items, factions) to `campaign/index.md`. Update the sessions table with this session's number, date, and a one-line summary.

## 7. Sync Beads — review and catch up

Most events and conditions should already be recorded in Beads from mid-session scene boundaries. This step is for review and cleanup.

```bash
export PATH="$PATH:/c/Program Files/Dolt/bin"
```

**Review what was already recorded this session:**
- `bd list --type event --all` — check event coverage.
- `bd list --type condition` — check condition accuracy.

**Catch anything missed:**
- For each key event in the session log, verify a corresponding `event` issue exists. If not, create one:
  ```bash
  bd create --title="<what happened> (session N)" --type=event --priority=<1|2|3>
  bd close <id>
  bd label add <id> <entity-labels>
  ```
- For each lasting consequence, verify a `condition` issue exists and is linked:
  ```bash
  bd create --title="<ongoing state>" --type=condition --priority=<1|2|3>
  bd label add <id> <entity-labels>
  bd dep add <condition-id> <event-id>
  ```

**Update existing issues:**
- Close any conditions that were resolved in play.
- Close any threads that were resolved.
- Update notes on conditions that evolved: `bd note <id> "session N: <update>"`.
- If a condition changed significantly, close the old one and open a new one rather than editing.

**If `bd` is unavailable**, fall back to `campaign/threads.md`:
- Move resolved threads to the Resolved table.
- Add new threads to the Open table.

## 8. Keeper's closing note

Give a brief keeper's note to the player (in `[OOC]`): what threads are ripest for next session, and a teaser for what might be coming — without spoiling anything from `campaign/plot/`.
