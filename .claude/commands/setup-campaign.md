Set up a new campaign. Work through the following steps in order, waiting for player responses at each interactive step before continuing.

---

## 1. Check scenario materials

Read `campaign/plot/` and list what's present. A well-prepared scenario should have at minimum:
- A scenario outline or premise
- At least one secret or revelation the players can discover
- A starting location or situation

If the plot folder is empty or only contains `README.md`, tell the keeper [OOC] and ask whether they want to:
- Add scenario materials now (pause and wait)
- Proceed with an improvised premise (continue with a brief premise they provide)

Once the premise is established, read all plot files before continuing.

---

## 2. Player safety

Ask the player the following questions, one at a time. Wait for each answer before asking the next.

**a) Lines** — "Are there any themes, content, or scenarios you'd like kept entirely out of the game? These are hard limits — I won't introduce them at all."

**b) Veils** — "Are there any themes you're okay with existing in the story, but that you'd prefer to handle 'off-screen' or only reference obliquely?"

**c) Tone** — "How do you want this to feel? A few options: slow cosmic dread (atmosphere and mystery), pulp adventure (action, heroics, weird science), gothic horror (decay, family secrets, the uncanny), or a mix. Any strong preferences?"

**d) Pace** — "Do you prefer frequent mechanical moments (skill rolls, combat, resource management) or do you lean toward roleplay and investigation with rolls reserved for high-stakes moments?"

**e) X-card** — "The X-card is always available. At any point, type X or say 'X-card' and I'll immediately fade to black, skip the scene, or rewind — no questions asked, no explanation needed. Acknowledged?"

Record all answers. If any lines or veils are given, note them prominently at the top of the session zero log so they're visible to future sessions.

---

## 3. Beads setup

Start the Dolt server:
```bash
export PATH="$PATH:/c/Program Files/Dolt/bin"
bd dolt start
```

If it fails with "not initialized", run:
```bash
bd init --server
```

Then re-run `bd dolt start`. If Dolt is not installed, note this and continue — threads will be tracked in `campaign/threads.md` as fallback.

---

## 4. Character creation

Ask the player: **"How would you like to create your character?"**

Present three options:
- **A — Import:** You have a character concept or existing sheet. Provide the details (stats, occupation, backstory — as much or as little as you have) and I'll build the file.
- **B — Roll:** We follow the CoC 7e rules and roll characteristics together. I'll guide you through each step.
- **C — Concept:** Describe the character you want to play — who they are, what they do, their personality — and I'll generate appropriate stats.

Wait for their choice, then follow the corresponding path below.

---

### Path A — Import

Ask the player to provide whatever they have: stat block, occupation, backstory, inventory, connections. Accept partial information — fill in any blanks with reasonable values that fit the concept.

Derive any missing secondary stats:
- **HP** = (CON + SIZ) / 10, round down
- **MP** = POW / 5, round down
- **Sanity** = POW × 5
- **Damage Bonus / Build**: STR + SIZ → see table below
- **Move Rate**: if STR < SIZ and DEX < SIZ → 7; if STR > SIZ or DEX > SIZ → 9; otherwise → 8

Damage Bonus / Build table (STR + SIZ):
| Total | Damage Bonus | Build |
|---|---|---|
| 2–64 | −2 | −2 |
| 65–84 | −1 | −1 |
| 85–124 | None | 0 |
| 125–164 | +1d4 | 1 |
| 165–204 | +1d6 | 2 |

Then proceed to **Step 4D — Finalise character**.

---

### Path B — Roll

Walk through each step, rolling as you go. Show the dice results and calculated value after each roll.

**Characteristics** (roll in this order):

Use `shuf` for all rolls:
```bash
# 3d6 × 5
echo $(( ($(shuf -i 1-6 -n 1) + $(shuf -i 1-6 -n 1) + $(shuf -i 1-6 -n 1)) * 5 ))

# (2d6 + 6) × 5
echo $(( ($(shuf -i 1-6 -n 1) + $(shuf -i 1-6 -n 1) + 6) * 5 ))
```

| Characteristic | Roll | Notes |
|---|---|---|
| STR | 3d6 × 5 | |
| CON | 3d6 × 5 | |
| SIZ | (2d6 + 6) × 5 | |
| DEX | 3d6 × 5 | |
| APP | 3d6 × 5 | |
| INT | (2d6 + 6) × 5 | |
| POW | 3d6 × 5 | |
| EDU | (2d6 + 6) × 5 | |
| Luck | 3d6 × 5 | Rolled separately; not a characteristic |

After rolling all characteristics, present the full set to the player and ask if they want to proceed or re-roll (one re-roll of the full set is permitted).

**Occupation and skills:**

Ask: "What is your character's occupation?" Suggest a few that fit the rolled stats (high EDU → academic, high APP → entertainer or dilettante, high DEX → thief or athlete, etc.).

For the chosen occupation, list the occupation skill points (EDU × 4 or variant per occupation) and personal interest points (INT × 2). Ask how they want to distribute them, or propose a sensible spread based on the concept and let the player adjust.

Core skills start at their base values:
- Accounting 05, Anthropology 01, Appraise 05, Archaeology 01, Art/Craft 05, Charm 15, Climb 20, Credit Rating 0, Cthulhu Mythos 0, Disguise 05, Dodge (DEX/2 round down), Drive Auto 20, Elec. Repair 10, Fast Talk 05, Fighting (Brawl) 25, Firearms (Handgun) 20, Firearms (Rifle/Shotgun) 25, First Aid 30, History 05, Intimidate 15, Jump 20, Language (Other) 01, Language (Own) EDU×1, Law 05, Library Use 20, Listen 20, Locksmith 01, Mech. Repair 10, Medicine 01, Natural World 10, Navigate 10, Occult 05, Op. Heavy Machine 01, Persuade 10, Psychology 10, Ride 05, Science 01, Sleight of Hand 10, Spot Hidden 25, Stealth 20, Survival 10, Swim 20, Throw 20, Track 10

Then proceed to **Step 4D — Finalise character**.

---

### Path C — Concept

Ask the player to describe their character: who they are, their background, personality, what they're good at, and anything else that matters to them. Accept as much or as little as they provide.

From the description, generate a stat block that fits the concept. Use these guidelines:
- Academics, clergy, doctors → high EDU and INT
- Athletes, soldiers, labourers → high STR, CON, or DEX
- Socialites, entertainers, con artists → high APP or POW
- Elderly characters → reduce STR, CON, DEX; increase EDU (add 1d10 × 5 to base EDU for each decade past 40, but apply aging penalties: subtract 1d10 × 5 from STR, CON, and DEX total across the three stats)
- Assign skills that match the described competencies at 50–70 for areas of expertise, 20–40 for secondary competencies

Present the generated stats to the player and invite adjustments before finalising.

Then proceed to **Step 4D — Finalise character**.

---

### Step 4D — Finalise character

Ask the player for:
- **Name** (if not yet given)
- **Age**
- **Pronouns**
- **Appearance** — one or two vivid details
- **Backstory** — a few sentences: where they're from, what shaped them, why they might be drawn into strange events
- **Connections** — up to three: people the character knows and cares about (family, friends, rivals). These can become NPCs.
- **Inventory** — starting personal effects appropriate to the occupation and era

Write the PC file to `campaign/characters/pcs/<firstname-lastname>.md` using the template from `campaign/characters/pcs/_template.md`.

If the player wants to create additional PCs, return to Step 4 and repeat.

---

## 5. Write the session zero log

Create `campaign/sessions/0001.md`. Use the template from `campaign/sessions/_template.md` with these sections:

- **Summary:** Brief narrative description of the campaign premise and tone agreed in session zero.
- **Safety:** List any lines and veils. Note tone and pace preferences.
- **Characters:** List each PC with a one-line description.
- **Key events:** None — no play occurred.
- **Clues found:** None.
- **State changes:** PCs created; list each with starting HP, MP, Sanity.
- **Open threads:** Any initial threads evident from the scenario premise.
- **Keeper reflections:** Notes on player preferences, character concepts, things to watch for.
- **Ended at:** Where the scenario is set to begin. "In-game time" is the scenario's opening moment.

---

## 6. Update the index

Write `campaign/index.md` with all PCs, any NPCs already established from connections or the scenario, and the starting location if known.

---

## 7. Seed initial threads in Beads

For each major unresolved question implied by the scenario premise, create a thread:
```bash
bd create --title="<thread title>" --type=thread --priority=2
```

If Beads is unavailable, add threads to `campaign/threads.md` instead.

---

## 8. Closing note

Tell the player [OOC]:
- What has been set up and where the files live.
- Confirm lines/veils are recorded.
- Tell them to use `/start-session` when ready to begin play.
- If any scenario materials are missing or thin, note what would strengthen the prep.
