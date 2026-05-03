#!/usr/bin/env bash
# Pre-compaction hook: dumps current campaign state into context
# so the keeper retains full awareness after context compression.

export PATH="$PATH:/c/Program Files/Dolt/bin"

echo "=== PRE-COMPACTION CHECKPOINT ==="
echo ""
echo "Context is about to be compressed. BEFORE CONTINUING PLAY:"
echo "1. Save any unsaved PC stat changes to campaign/characters/pcs/ files."
echo "2. Record any unrecorded events/conditions to beads."
echo "3. Update any NPC/location files with new information discovered this scene."
echo ""
echo "=== CURRENT CAMPAIGN STATE (from beads) ==="
echo ""

# Start dolt server if needed (suppress stderr)
bd dolt start 2>/dev/null

echo "--- Ready (open, unblocked) ---"
bd ready 2>/dev/null || echo "(beads unavailable)"
echo ""
echo "--- Active conditions ---"
bd list --type condition 2>/dev/null || echo "(beads unavailable)"
echo ""
echo "--- Active threads ---"
bd list --type thread 2>/dev/null || echo "(beads unavailable)"
echo ""
echo "=== END CAMPAIGN STATE ==="
