#!/bin/bash
# review-with-gemini.sh - Run code review using Google Gemini CLI
# Usage: ./review-with-gemini.sh <file_path> [review_type]

set -e

FILE_PATH="$1"
REVIEW_TYPE="${2:-comprehensive}"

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

# Check if gemini is installed
if ! command -v gemini &> /dev/null; then
    echo "Error: gemini CLI is not installed"
    echo "Install Google's Gemini CLI from: https://github.com/google-gemini/gemini-cli"
    exit 1
fi

# Get file content
FILE_CONTENT=$(cat "$FILE_PATH")
FILE_NAME=$(basename "$FILE_PATH")
FILE_EXT="${FILE_NAME##*.}"

# Determine language from extension
case "$FILE_EXT" in
    js|jsx|mjs) LANGUAGE="JavaScript" ;;
    ts|tsx) LANGUAGE="TypeScript" ;;
    py) LANGUAGE="Python" ;;
    rb) LANGUAGE="Ruby" ;;
    go) LANGUAGE="Go" ;;
    rs) LANGUAGE="Rust" ;;
    java) LANGUAGE="Java" ;;
    cpp|cc|cxx) LANGUAGE="C++" ;;
    c) LANGUAGE="C" ;;
    php) LANGUAGE="PHP" ;;
    swift) LANGUAGE="Swift" ;;
    kt|kts) LANGUAGE="Kotlin" ;;
    *) LANGUAGE="Unknown" ;;
esac

# Build the review prompt based on type
case "$REVIEW_TYPE" in
    security)
        PROMPT="Perform a security audit of this $LANGUAGE code from file '$FILE_NAME'. Focus on:
- OWASP Top 10 vulnerabilities
- Injection attacks (SQL, XSS, command injection)
- Authentication and session management issues
- Sensitive data exposure
- Access control problems
- Cryptographic weaknesses

For each issue, provide:
1. Location (line number)
2. Severity (Critical/Important/Moderate/Minor)
3. Description
4. Specific fix with code example

Code to review:

$FILE_CONTENT"
        ;;

    performance)
        PROMPT="Analyze this $LANGUAGE code from file '$FILE_NAME' for performance issues:
- Algorithm complexity problems
- Memory leaks or excessive allocation
- I/O bottlenecks
- Inefficient data structures
- N+1 query problems
- Missing caching opportunities
- Unnecessary computations

For each issue, provide:
1. Location (line number)
2. Severity (Critical/Important/Moderate/Minor)
3. Description
4. Optimization with expected improvement

Code to review:

$FILE_CONTENT"
        ;;

    comprehensive|*)
        PROMPT="Review this $LANGUAGE code from file '$FILE_NAME' for:

1. **Security Issues** - Vulnerabilities, injection risks, auth problems
2. **Bugs** - Logic errors, edge cases, null handling
3. **Performance** - Inefficiencies, memory issues, slow operations
4. **Code Quality** - DRY, SOLID, readability, maintainability
5. **Best Practices** - Language idioms, framework conventions

For each issue found, provide:
- Location: Line number(s)
- Severity: Critical/Important/Moderate/Minor
- Category: Security/Bug/Performance/Quality/Practice
- Description: What's wrong
- Recommendation: Specific fix with code example

Code to review:

$FILE_CONTENT"
        ;;
esac

# Run the review
echo "Running Gemini review on $FILE_PATH ($REVIEW_TYPE)..."
echo "---"

gemini "$PROMPT"

echo "---"
echo "Gemini review complete."
