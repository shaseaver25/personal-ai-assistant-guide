#!/bin/bash
# check-openclaw-version.sh
# Checks that OpenClaw is installed and running a safe version (>= 2026.1.29).
# Version 2026.1.29 patches CVE-2026-25253 (CVSS 8.8).

set -euo pipefail

MINIMUM_VERSION="2026.1.29"

echo "Checking OpenClaw version..."

# Verify OpenClaw is installed
if ! command -v openclaw &> /dev/null; then
    echo "ERROR: OpenClaw is not installed or not in your PATH."
    echo "Install it first — see Chapter 03 of this guide."
    exit 1
fi

# Get the current version
CURRENT_VERSION=$(openclaw --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1)

if [ -z "$CURRENT_VERSION" ]; then
    echo "ERROR: Could not determine OpenClaw version."
    echo "Try running: openclaw --version"
    exit 1
fi

echo "Installed version: $CURRENT_VERSION"
echo "Minimum safe version: $MINIMUM_VERSION"

# Compare versions (sort -V does version-aware sorting)
OLDEST=$(printf '%s\n%s' "$MINIMUM_VERSION" "$CURRENT_VERSION" | sort -V | head -1)

if [ "$OLDEST" = "$MINIMUM_VERSION" ]; then
    echo "OK: Your version ($CURRENT_VERSION) meets the minimum requirement."
else
    echo ""
    echo "WARNING: Your version ($CURRENT_VERSION) is OLDER than $MINIMUM_VERSION."
    echo "This version is vulnerable to CVE-2026-25253 (CVSS 8.8)."
    echo ""
    echo "Update immediately:"
    echo "  openclaw update"
    echo ""
    echo "See Chapter 07 (Security Hardening) for details."
    exit 1
fi
