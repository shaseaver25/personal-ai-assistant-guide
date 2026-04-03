#!/bin/bash
# trim-context-files.sh
# Reports the size of your SOUL.md and other context files.
# Keeping total context under 1KB saves tokens and money.

set -euo pipefail

OPENCLAW_DIR="${OPENCLAW_DIR:-$HOME/.openclaw}"
TOTAL_BYTES=0
MAX_BYTES=1024  # 1KB recommended limit

echo "Context file size report"
echo "========================"
echo ""

# Check common context file locations
FILES_TO_CHECK=(
    "$OPENCLAW_DIR/SOUL.md"
    "$OPENCLAW_DIR/rules.md"
    "$OPENCLAW_DIR/context.md"
    "./SOUL.md"
    "./rules.md"
)

FOUND_ANY=false

for filepath in "${FILES_TO_CHECK[@]}"; do
    if [ -f "$filepath" ]; then
        FOUND_ANY=true
        SIZE=$(wc -c < "$filepath" | tr -d ' ')
        TOTAL_BYTES=$((TOTAL_BYTES + SIZE))

        if [ "$SIZE" -gt "$MAX_BYTES" ]; then
            echo "  WARNING  $filepath — ${SIZE} bytes (over ${MAX_BYTES}B limit)"
        else
            echo "  OK       $filepath — ${SIZE} bytes"
        fi
    fi
done

if [ "$FOUND_ANY" = false ]; then
    echo "  No context files found in expected locations."
    echo ""
    echo "  Checked:"
    for filepath in "${FILES_TO_CHECK[@]}"; do
        echo "    $filepath"
    done
    exit 0
fi

echo ""
echo "---"
echo "Total context size: ${TOTAL_BYTES} bytes"

if [ "$TOTAL_BYTES" -gt "$MAX_BYTES" ]; then
    echo ""
    echo "WARNING: Total context exceeds ${MAX_BYTES} bytes."
    echo "Every byte in your context files is sent with every message."
    echo "This costs tokens and slows responses."
    echo ""
    echo "Tips to reduce size:"
    echo "  - Remove blank lines and comments"
    echo "  - Use short, direct sentences"
    echo "  - Only list tools you've actually installed"
    echo "  - See Chapter 08 (Cost Control) for more"
else
    echo "OK: Total context is within the recommended ${MAX_BYTES}-byte limit."
fi
