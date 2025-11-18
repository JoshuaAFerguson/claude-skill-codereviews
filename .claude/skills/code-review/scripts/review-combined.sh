#!/bin/bash
# review-combined.sh - Run code review using both Codex and Gemini CLI
# Usage: ./review-combined.sh <file_path> [review_type]

set -e

FILE_PATH="$1"
REVIEW_TYPE="${2:-comprehensive}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -z "$FILE_PATH" ]; then
    echo "Error: No file path provided"
    echo "Usage: $0 <file_path> [review_type]"
    echo "Review types: comprehensive, security, performance"
    exit 1
fi

if [ ! -f "$FILE_PATH" ]; then
    echo "Error: File not found: $FILE_PATH"
    exit 1
fi

# Check available tools
HAS_CODEX=false
HAS_GEMINI=false

if command -v codex &> /dev/null; then
    HAS_CODEX=true
fi

if command -v gemini &> /dev/null; then
    HAS_GEMINI=true
fi

if [ "$HAS_CODEX" = false ] && [ "$HAS_GEMINI" = false ]; then
    echo "Error: Neither codex nor gemini CLI is installed"
    echo ""
    echo "Install at least one:"
    echo "  Codex: npm install -g @openai/codex"
    echo "  Gemini: https://github.com/google-gemini/gemini-cli"
    exit 1
fi

# Create temp files for output
CODEX_OUTPUT=$(mktemp)
GEMINI_OUTPUT=$(mktemp)

# Cleanup on exit
trap "rm -f $CODEX_OUTPUT $GEMINI_OUTPUT" EXIT

echo "Starting combined code review for: $FILE_PATH"
echo "Review type: $REVIEW_TYPE"
echo "=========================================="
echo ""

# Run reviews in parallel
PIDS=""

if [ "$HAS_CODEX" = true ]; then
    echo "Starting Codex review..."
    "$SCRIPT_DIR/review-with-codex.sh" "$FILE_PATH" "$REVIEW_TYPE" > "$CODEX_OUTPUT" 2>&1 &
    PIDS="$PIDS $!"
fi

if [ "$HAS_GEMINI" = true ]; then
    echo "Starting Gemini review..."
    "$SCRIPT_DIR/review-with-gemini.sh" "$FILE_PATH" "$REVIEW_TYPE" > "$GEMINI_OUTPUT" 2>&1 &
    PIDS="$PIDS $!"
fi

echo "Waiting for reviews to complete..."
echo ""

# Wait for all reviews to finish
for PID in $PIDS; do
    wait $PID || true
done

# Output results
if [ "$HAS_CODEX" = true ]; then
    echo "=========================================="
    echo "CODEX REVIEW RESULTS"
    echo "=========================================="
    cat "$CODEX_OUTPUT"
    echo ""
fi

if [ "$HAS_GEMINI" = true ]; then
    echo "=========================================="
    echo "GEMINI REVIEW RESULTS"
    echo "=========================================="
    cat "$GEMINI_OUTPUT"
    echo ""
fi

echo "=========================================="
echo "Combined review complete."
echo "=========================================="
