# coc-keeper-claude

A [Claude Code](https://claude.ai/code) template for running **Call of Cthulhu 7th Edition** campaigns, with Claude as your Keeper.

## Why this exists

Finding people with the time, interest, and schedule alignment to run a proper CoC campaign is hard. Finding a Keeper willing to run one for a single player is harder still. This is a workaround for that problem.

It won't replace a table full of friends and a good human Keeper. But on a quiet evening when the mood strikes, it's something.

## What's in the box

- **`CLAUDE.md`** — the Keeper's brain: narration style, player agency rules, dice mechanics, sanity handling
- **`.claude/commands/`** — six slash commands covering the full session lifecycle (`/setup-campaign`, `/start-session`, `/checkpoint`, `/introduce`, `/recall`, `/wrap-session`)
- **`campaign/`** — a structured vault of markdown templates for PCs, NPCs, locations, factions, items, session logs, and plot material
- **[Beads](https://github.com/BeadsDev/beads)** integration — an AI-native issue tracker used to maintain continuity across sessions, tracking events, conditions, and plot threads as a causal graph

## Caveats

This is experimental. AI context windows are finite, long-term recall is unreliable, and no amount of clever tooling fully solves the problem of a model that doesn't actually *remember* your campaign. Beads and the structured vault help, but I'm still finding out how much. Don't go in expecting robust continuity across a 20-session campaign.

That said, it's been interesting to see how far you can push it. Your mileage will vary.

## Requirements

- [Claude Code](https://claude.ai/code)
- [Beads (`bd`)](https://github.com/BeadsDev/beads) — for campaign state tracking
- [Dolt](https://github.com/dolthub/dolt) — the database Beads runs on

## Getting started

1. Clone or fork this repo
2. Make sure Beads and Dolt are installed
3. Open the folder in Claude Code
4. Run `/setup-campaign` to begin Session Zero

> **Note:** This template is Claude Code-specific. The `.claude/` harness (hooks, slash commands, settings) won't work out of the box with other AI tools.

## License

MIT
