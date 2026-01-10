#!/bin/bash

# RALPH v2 - Autonomous Loop Runner
# Tail the log: tail -f ralph.log

LOG="ralph.log"
LOOP_FILE="loop.txt"
ITERATION=0

# Clear log on fresh start
echo "🚀 RALPH v2 STARTED - $(date)" > "$LOG"
echo "════════════════════════════════════════════════════════════" >> "$LOG"
echo "" >> "$LOG"

while true; do
    ITERATION=$((ITERATION + 1))
    
    echo "" >> "$LOG"
    echo "┌─────────────────────────────────────────────────────────────" >> "$LOG"
    echo "│ ITERATION $ITERATION" >> "$LOG"
    echo "│ $(date '+%H:%M:%S')" >> "$LOG"
    echo "└─────────────────────────────────────────────────────────────" >> "$LOG"
    echo "" >> "$LOG"
    echo "📖 Reading loop.txt..." >> "$LOG"
    
    # Build the prompt with loop.txt contents
    PROMPT="You are RALPH, an autonomous loop. Here is your loop file:

--- BEGIN loop.txt ---
$(cat "$LOOP_FILE")
--- END loop.txt ---

Find the first task marked [ ] (incomplete). Execute that ONE task fully. Then:
1. Update loop.txt: mark the task [x] and add any new tasks you discovered
2. Output a COMMENTARY for the human watching (be concise, direct, like sports commentary):
   - What task you tackled
   - What you did  
   - What you learned
   - What's next

Keep commentary under 10 lines. Be punchy."

    # Run amp with prompt piped in
    RESULT=$(echo "$PROMPT" | timeout 300 amp --dangerously-allow-all 2>&1)
    
    # Log the result
    echo "$RESULT" >> "$LOG"
    echo "" >> "$LOG"
    echo "─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─" >> "$LOG"
    
    # Small delay between iterations
    sleep 2
done
