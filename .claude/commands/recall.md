The player wants to remember something. The topic is: $ARGUMENTS

First, search Beads for relevant events and conditions:
```bash
export PATH="$PATH:/c/Program Files/Dolt/bin"
bd search "<topic>" --status all
```
If results are found, `bd show <id>` on the most relevant ones to get details and causal chains.

Then search the `campaign/` folder:
- Search file names: `find campaign/ -name "*keyword*" -not -path "*/plot/*"`
- Search file contents: `grep -rl "keyword" campaign/ --include="*.md" | grep -v "plot/"`

**Do not search `campaign/plot/`** — that's keeper-only information. Only surface things the PCs have actually learned in play (things documented in session logs, clue sections, PC notes, or NPC "freely offered" knowledge).

Read any matching files.

Then present the information as an **in-world memory or recollection**, staying in character:
- "You recall that when you spoke with Professor Armitage, he mentioned..."
- "The newspaper clipping you found in session three noted that..."
- "You remember the smell of that basement — wet stone and something chemical..."

Keep it atmospheric. If the PCs don't know anything about the topic, say so honestly in character: "You wrack your memory, but nothing comes to mind about that." Don't fabricate connections.
