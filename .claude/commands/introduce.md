Introduce an NPC into the current scene. The NPC name or description is: $ARGUMENTS

## Load existing state

First, check Beads for any active conditions involving this NPC:
```bash
export PATH="$PATH:/c/Program Files/Dolt/bin"
bd search "<name>" --status all
```
This tells you their current disposition, any unresolved events involving them, and relationship states. Use this to inform how they behave in the scene.

## If a file already exists

Search `campaign/characters/npcs/` for a file matching the name or description.

If found:
1. Read the file.
2. Narrate their appearance using the Description section — a vivid, sensory introduction.
3. If the NPC has "freely offered" knowledge relevant to the current scene, weave hints of it into their body language or opening dialogue, but don't dump information unprompted.
4. If Beads shows active conditions (e.g., "hostile toward Rufus," "frightened of something"), reflect that in their behaviour without stating it outright.
5. Update the NPC's `location` field to the current scene location.

## If no file exists

1. Create a new file in `campaign/characters/npcs/` using the NPC template (`_template.md`).
2. Fill in details that fit the current scene, scenario, and tone:
   - Give them a name appropriate to the setting (1920s New England, or wherever the campaign is set).
   - A role that makes sense for where the PCs are.
   - Two or three vivid physical details.
   - A motivation — even minor NPCs want something.
   - At least one piece of information at each knowledge tier (freely offered / under pressure / will die to protect), even if the "will die to protect" tier is just "nothing — they're a bystander."
3. Set `introduced` to the current session number.
4. Add them to `campaign/index.md`.
5. Narrate their introduction into the scene.

**Naming:** Avoid names that are too similar to existing NPCs (check the index). Avoid Lovecraft's more parodic naming conventions — aim for names that feel real and grounded.
