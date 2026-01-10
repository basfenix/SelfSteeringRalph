#!/bin/bash
cd /home/bas/Work/bastest/v2
ITERATION=0

echo "🚀 RALPH v2 - Press Ctrl+C to stop"
echo "════════════════════════════════════════════════════════════"

while true; do
    ITERATION=$((ITERATION + 1))
    echo ""
    echo "┌─────────────────────────────────────────────────────────────"
    echo "│ ITERATION $ITERATION — $(date '+%H:%M:%S')"
    echo "└─────────────────────────────────────────────────────────────"
    
    PROMPT="You are RALPH, an autonomous loop. Here is your loop file:

--- BEGIN loop.txt ---
$(cat loop.txt)
--- END loop.txt ---

Find the first task marked [ ] (incomplete). Execute that ONE task fully. Then:
1. Update loop.txt: mark the task [x] and add any new tasks you discovered
2. Output a short COMMENTARY (max 5 lines): what you did, what you learned, what's next."

    echo "$PROMPT" | amp --dangerously-allow-all 2>&1
    
    echo ""
    echo "─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─"
    sleep 2
done
