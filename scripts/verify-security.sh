#!/bin/bash
# verify-security.sh
# Scans the current directory for common credential patterns.
# Run this BEFORE every git commit to catch accidentally exposed secrets.

set -euo pipefail

echo "Security scan — checking for exposed credentials"
echo "================================================="
echo ""

ISSUES_FOUND=0

# Define patterns to search for
declare -a PATTERNS=(
    "sk-[a-zA-Z0-9]"
    "sk-ant-"
    "ELEVENLABS"
    "elevenlabs_api_key"
    "OPENAI_API_KEY"
    "ANTHROPIC_API_KEY"
    "GOOGLE_API_KEY"
    "TELEGRAM_BOT_TOKEN"
    "Bearer [a-zA-Z0-9]"
    "api[_-]?key.*=.*['\"][a-zA-Z0-9]"
    "password.*=.*['\"]"
    "secret.*=.*['\"]"
    "token.*=.*['\"][a-zA-Z0-9]"
)

declare -a PATTERN_NAMES=(
    "Anthropic API key (sk-)"
    "Anthropic API key (sk-ant-)"
    "ElevenLabs reference"
    "ElevenLabs API key"
    "OpenAI API key"
    "Anthropic API key (env var)"
    "Google API key"
    "Telegram bot token"
    "Bearer token"
    "Generic API key assignment"
    "Password assignment"
    "Secret assignment"
    "Token assignment"
)

# Files and directories to skip
EXCLUDE_DIRS=".git node_modules"
EXCLUDE_PATTERN=""
for dir in $EXCLUDE_DIRS; do
    EXCLUDE_PATTERN="$EXCLUDE_PATTERN --exclude-dir=$dir"
done

for i in "${!PATTERNS[@]}"; do
    PATTERN="${PATTERNS[$i]}"
    NAME="${PATTERN_NAMES[$i]}"

    # Search recursively, excluding safe directories
    # Also exclude this script itself and the security chapter (which discusses these patterns)
    MATCHES=$(grep -rn $EXCLUDE_PATTERN \
        --exclude="verify-security.sh" \
        --exclude="07-security-hardening.md" \
        --exclude="09-troubleshooting.md" \
        --exclude="*.sh" \
        -E "$PATTERN" . 2>/dev/null || true)

    if [ -n "$MATCHES" ]; then
        echo "FOUND: $NAME"
        echo "$MATCHES" | head -5
        echo ""
        ISSUES_FOUND=$((ISSUES_FOUND + 1))
    fi
done

# Check for sensitive files that shouldn't be committed
echo "Checking for sensitive files..."
SENSITIVE_FILES=(
    ".env"
    "openclaw.json"
    "credentials.json"
    "token.json"
    "client_secret.json"
)

for filename in "${SENSITIVE_FILES[@]}"; do
    if find . -name "$filename" -not -path "./.git/*" 2>/dev/null | grep -q .; then
        echo "FOUND: Sensitive file '$filename' exists in the repository"
        find . -name "$filename" -not -path "./.git/*"
        echo ""
        ISSUES_FOUND=$((ISSUES_FOUND + 1))
    fi
done

# Check that .gitignore exists and covers essentials
echo "Checking .gitignore..."
if [ -f ".gitignore" ]; then
    MISSING_RULES=()
    REQUIRED_RULES=(".env" "openclaw.json" "sessions/" "transcripts/")

    for rule in "${REQUIRED_RULES[@]}"; do
        if ! grep -qF "$rule" .gitignore; then
            MISSING_RULES+=("$rule")
        fi
    done

    if [ ${#MISSING_RULES[@]} -gt 0 ]; then
        echo "WARNING: .gitignore is missing rules for:"
        for rule in "${MISSING_RULES[@]}"; do
            echo "  - $rule"
        done
        echo ""
        ISSUES_FOUND=$((ISSUES_FOUND + 1))
    else
        echo "OK: .gitignore covers all required patterns."
    fi
else
    echo "WARNING: No .gitignore file found!"
    echo "Create one using the template in Chapter 07."
    ISSUES_FOUND=$((ISSUES_FOUND + 1))
fi

echo ""
echo "---"
if [ "$ISSUES_FOUND" -eq 0 ]; then
    echo "PASS: No credential patterns detected. Safe to commit."
else
    echo "FAIL: Found $ISSUES_FOUND potential issue(s)."
    echo "Review the findings above before committing."
    echo "See Chapter 07 (Security Hardening) for guidance."
    exit 1
fi
