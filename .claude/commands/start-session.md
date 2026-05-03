Read `campaign/index.md` to get an overview of all entities in the campaign.

Read the most recent session log in `campaign/sessions/` (the file with the highest number).

Read all PC files in `campaign/characters/pcs/` (skip `_template.md`).

Read the location file matching the "Ended at" section of the last session log. If multiple locations are relevant, load them all.

Start the Dolt server and load campaign state from Beads:
```bash
export PATH="$PATH:/c/Program Files/Dolt/bin"
bd dolt start
```
- If `bd dolt start` fails, try `bd init --prefix cthulhu-campaign --server` first.
- If Dolt is not installed at all, fall back to `campaign/threads.md` and note this to the player.

Load active state:
- `bd ready` — open threads and conditions with no blockers (what's live right now).
- `bd list --type condition` — all active conditions (NPC states, ongoing effects).
- For each NPC/location that appears in the "Ended at" section, run `bd search "<name>"` to load relevant conditions and recent events.

Then:

1. **Recap.** Give a "previously on..." recap in 3–5 sentences. Atmospheric, second person, present tense. Focus on the emotional beats and unresolved tension, not mechanics or stats. End on the unanswered question or looming threat.

2. **Set the scene.** Describe where the PCs are right now — sensory details, time of day, weather, who's nearby. Ground the player in the moment.

3. **Prompt.** Ask the player what they want to do. Keep it open-ended.

If this is the very first session (no session logs exist), skip the recap. Instead, read any files in `campaign/plot/` for scenario setup, then narrate the opening scene and introduce the PCs to the situation.
