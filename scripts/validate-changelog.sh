#!/usr/bin/env bash
# validate-changelog.sh — Validates CHANGELOG.md against Keep a Changelog 1.1.0
# Exit codes: 0 = valid, 1 = errors found

set -euo pipefail

CHANGELOG="${1:-CHANGELOG.md}"
ERRORS=0

if [[ ! -f "$CHANGELOG" ]]; then
    echo "ERROR: $CHANGELOG not found"
    exit 1
fi

echo "Validating $CHANGELOG against Keep a Changelog 1.1.0..."
echo "========================================================="

# Check: File starts with "# Changelog"
if ! head -1 "$CHANGELOG" | grep -q "^# Changelog"; then
    echo "FAIL: File must start with '# Changelog'"
    ((++ERRORS))
fi

# Check: Keep a Changelog reference
if ! grep -q "Keep a Changelog" "$CHANGELOG"; then
    echo "FAIL: Missing reference to Keep a Changelog"
    ((++ERRORS))
fi

# Check: Semantic Versioning reference
if ! grep -q "Semantic Versioning" "$CHANGELOG"; then
    echo "FAIL: Missing reference to Semantic Versioning"
    ((++ERRORS))
fi

# Check: Unreleased section exists
if ! grep -q "## \[Unreleased\]" "$CHANGELOG"; then
    echo "FAIL: Missing [Unreleased] section"
    ((++ERRORS))
fi

# Check: Unreleased is the first version section
FIRST_SECTION=$(grep -n "^## \[" "$CHANGELOG" | head -1 || true)
if [[ "$FIRST_SECTION" != *"[Unreleased]"* ]]; then
    echo "FAIL: [Unreleased] must be the first version section"
    ((++ERRORS))
fi

# Check: Date format is ISO 8601 (YYYY-MM-DD)
BAD_DATES=$(grep -E "^## \[.+\] - " "$CHANGELOG" | grep -vE "^## \[.+\] - [0-9]{4}-[0-9]{2}-[0-9]{2}" || true)
if [[ -n "$BAD_DATES" ]]; then
    echo "FAIL: Non-ISO 8601 date format found:"
    echo "$BAD_DATES"
    ((++ERRORS))
fi

# Check: Only valid categories are used
VALID_CATEGORIES="Added|Changed|Deprecated|Removed|Fixed|Security"
INVALID_CATEGORIES=$(grep -E "^### " "$CHANGELOG" | grep -vE "^### ($VALID_CATEGORIES)$" || true)
if [[ -n "$INVALID_CATEGORIES" ]]; then
    echo "FAIL: Invalid categories found:"
    echo "$INVALID_CATEGORIES"
    ((++ERRORS))
fi

# Check: Versions are in reverse chronological order
DATES=$(grep -oE "^## \[.+\] - [0-9]{4}-[0-9]{2}-[0-9]{2}" "$CHANGELOG" | grep -oE "[0-9]{4}-[0-9]{2}-[0-9]{2}" || true)
if [[ -n "$DATES" ]]; then
    SORTED_DATES=$(echo "$DATES" | sort -r)
    if [[ "$DATES" != "$SORTED_DATES" ]]; then
        echo "FAIL: Versions are not in reverse chronological order"
        ((++ERRORS))
    fi
fi

# Check: No empty categories (### header followed immediately by another ### or ##)
EMPTY_CATS=$(awk '/^### /{header=$0; next} /^### |^## /{if(header){print header}; header=$0; next} /^- /{header=""} END{if(header) print header}' "$CHANGELOG" || true)
if [[ -n "$EMPTY_CATS" ]]; then
    echo "WARN: Possibly empty categories found:"
    echo "$EMPTY_CATS"
fi

# Check: Comparison links exist at the bottom
if ! grep -qE "^\[Unreleased\]: " "$CHANGELOG"; then
    echo "WARN: Missing comparison link for [Unreleased]"
fi

# Summary
echo "========================================================="
if [[ $ERRORS -eq 0 ]]; then
    echo "PASS: $CHANGELOG is valid"
    exit 0
else
    echo "FAIL: $ERRORS error(s) found"
    exit 1
fi
