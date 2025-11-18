# Claude Code Review Skill

A Claude Code skill that performs automated code reviews using external AI tools (OpenAI Codex CLI and/or Google Gemini CLI) to provide a second perspective on your code.

## Features

- **Multi-tool support**: Uses Codex, Gemini, or both for comprehensive reviews
- **Categorized feedback**: Issues sorted by severity (Critical, Important, Moderate, Minor)
- **User approval workflow**: Recommendations presented for approval before implementation
- **Multiple review types**: Comprehensive, security-focused, or performance-focused reviews
- **Language detection**: Automatically identifies programming language from file extension

## Installation

### Prerequisites

Install at least one of the review CLI tools:

**OpenAI Codex CLI:**
```bash
npm install -g @openai/codex
```

**Google Gemini CLI:**
```bash
# See: https://github.com/google-gemini/gemini-cli
```

### Installing the Skill

1. Copy the `.claude/skills/code-review` directory to your project:

```bash
cp -r .claude/skills/code-review /path/to/your/project/.claude/skills/
```

Or for personal use across all projects:

```bash
cp -r .claude/skills/code-review ~/.claude/skills/
```

2. The skill will be automatically available in Claude Code.

## Usage

### Automatic Invocation

Claude will automatically invoke this skill when appropriate based on the description. After writing or editing code, you can ask:

- "Review the code I just wrote"
- "Get a second opinion on this implementation"
- "Run a security review on these files"

### Manual Invocation

You can also explicitly request a code review:

```
Please use the code-review skill to review auth.js
```

### Using the Scripts Directly

The skill includes helper scripts you can use directly:

```bash
# Review with Codex
.claude/skills/code-review/scripts/review-with-codex.sh myfile.js comprehensive

# Review with Gemini
.claude/skills/code-review/scripts/review-with-gemini.sh myfile.py security

# Review with both
.claude/skills/code-review/scripts/review-combined.sh myfile.ts performance
```

Review types:
- `comprehensive` (default): Full review of all aspects
- `security`: Focus on security vulnerabilities
- `performance`: Focus on performance issues

## Workflow

1. **Code is written** - Claude creates or edits files
2. **Review initiated** - Skill is invoked
3. **External tools run** - Codex and/or Gemini analyze the code
4. **Results organized** - Feedback categorized by severity
5. **User reviews** - Recommendations presented for approval
6. **Implementation** - Approved changes are made

## Configuration

### Environment Variables

- `CODE_REVIEW_TOOLS`: Which tools to use (`codex`, `gemini`, or `both`)
- `CODE_REVIEW_SEVERITY`: Minimum severity to report
- `CODE_REVIEW_AUTO_IMPLEMENT`: Auto-implement certain severities

### Tool Configuration

Each CLI tool has its own configuration:

- **Codex**: Uses `OPENAI_API_KEY` environment variable
- **Gemini**: Uses Google Cloud authentication

## Example Output

```markdown
## Code Review Results

### Files Reviewed
- `src/auth/login.js`

### Recommendations

#### Critical Issues (Must Fix)
1. **[Security] SQL Injection Vulnerability** (line 42)
   - Issue: User input directly concatenated into SQL query
   - Recommendation: Use parameterized queries
   - Suggested by: Codex, Gemini

#### Important Issues
1. **[Performance] Synchronous File Read** (line 78)
   - Issue: Using sync file operations in async context
   - Recommendation: Use fs.promises.readFile
   - Suggested by: Codex

### Summary
- Critical: 1
- Important: 1
- Moderate: 2
- Minor: 3

Would you like me to implement these recommendations?
```

## Supported Languages

The skill supports all major programming languages:

- JavaScript/TypeScript
- Python
- Ruby
- Go
- Rust
- Java
- C/C++
- PHP
- Swift
- Kotlin
- And more...

## Limitations

- External tools have their own rate limits and API quotas
- Some proprietary code may not be suitable for external review
- Review quality depends on the external tool's capabilities
- Large files may need to be reviewed in chunks

## Contributing

Contributions are welcome! Please feel free to submit issues and pull requests.

## License

MIT License
