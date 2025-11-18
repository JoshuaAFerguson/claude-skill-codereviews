# Claude Code Skills Collection

A collection of Claude Code skills for automated code quality, security, and development workflow improvements. These skills use external AI tools and analysis to provide additional perspectives on your code.

## Available Skills

| Skill | Description |
|-------|-------------|
| [code-review](#code-review) | Automated code review using external AI tools |
| [test-generation](#test-generation) | Generate unit tests with comprehensive coverage |
| [dependency-audit](#dependency-audit) | Scan dependencies for security vulnerabilities |
| [documentation-generator](#documentation-generator) | Auto-generate docs from code |
| [commit-message-generator](#commit-message-generator) | Create meaningful commit messages |
| [refactoring-advisor](#refactoring-advisor) | Identify code smells and improvements |
| [secret-scanner](#secret-scanner) | Detect hardcoded secrets and credentials |
| [accessibility-audit](#accessibility-audit) | Check UI for accessibility compliance |
| [migration-safety-check](#migration-safety-check) | Review database migrations for safety |
| [performance-profiler](#performance-profiler) | Find performance bottlenecks |
| [license-compliance](#license-compliance) | Check dependency license compatibility |

## Installation

### Installing Skills

Copy the desired skills to your project or personal Claude directory:

**For a specific project:**
```bash
cp -r .claude/skills/code-review /path/to/your/project/.claude/skills/
```

**For personal use across all projects:**
```bash
cp -r .claude/skills/* ~/.claude/skills/
```

### Prerequisites

Some skills require external tools. Install as needed:

**AI Review Tools (for code-review, test-generation, etc.):**
```bash
# OpenAI Codex CLI
npm install -g @openai/codex

# Google Gemini CLI
# See: https://github.com/google-gemini/gemini-cli
```

**Security Tools:**
```bash
# For secret-scanner
brew install gitleaks  # or: pip install detect-secrets

# For dependency-audit
pip install pip-audit  # Python
cargo install cargo-audit  # Rust
```

## Skill Details

### code-review

Automated code reviews using external AI tools (Codex/Gemini) for a second perspective.

**Features:**
- Multi-tool support (Codex, Gemini, or both)
- Categorized feedback by severity
- Multiple review types: comprehensive, security, performance

**Usage:**
```
"Review the code I just wrote"
"Run a security review on auth.js"
```

---

### test-generation

Generate unit tests for functions and classes with comprehensive test coverage.

**Features:**
- Auto-detect testing framework (Jest, pytest, etc.)
- Include edge cases and error conditions
- Generate mocks and fixtures

**Usage:**
```
"Generate tests for src/utils/validator.js"
"Create unit tests for the UserService class"
```

---

### dependency-audit

Scan project dependencies for known security vulnerabilities and CVEs.

**Features:**
- Support for npm, pip, cargo, bundler, etc.
- Categorize by severity (critical/high/moderate/low)
- Provide remediation steps

**Usage:**
```
"Check my project for security vulnerabilities"
"Audit dependencies and fix any issues"
```

---

### documentation-generator

Auto-generate documentation including JSDoc, docstrings, and API specs.

**Features:**
- Multiple formats (JSDoc, Google/NumPy docstrings, OpenAPI)
- Generate README sections
- Include usage examples

**Usage:**
```
"Add documentation to the parseConfig function"
"Generate API docs for the REST endpoints"
```

---

### commit-message-generator

Generate meaningful commit messages following conventional commits format.

**Features:**
- Analyze staged changes
- Follow conventional commits (feat, fix, refactor, etc.)
- Include scope and body

**Usage:**
```
"Generate a commit message for my staged changes"
"Help me write a commit message"
```

---

### refactoring-advisor

Identify code smells, anti-patterns, and suggest improvements.

**Features:**
- Calculate complexity metrics
- Detect long methods, deep nesting, duplicate code
- Suggest specific refactoring techniques

**Usage:**
```
"Check this function for refactoring opportunities"
"Analyze the payment module for code smells"
```

---

### secret-scanner

Detect hardcoded secrets, API keys, and credentials in your code.

**Features:**
- Pattern matching for common secret types
- Entropy analysis for unknown patterns
- Remediation guidance for secure storage

**Usage:**
```
"Scan my staged changes for secrets"
"Check the entire repo for hardcoded credentials"
```

---

### accessibility-audit

Check frontend code for WCAG compliance and accessibility issues.

**Features:**
- Validate ARIA usage
- Check color contrast ratios
- Verify keyboard navigation

**Usage:**
```
"Check the LoginForm for accessibility issues"
"Audit the checkout page for WCAG compliance"
```

---

### migration-safety-check

Review database migrations for safety issues before deployment.

**Features:**
- Detect destructive operations (DROP, TRUNCATE)
- Check for missing indexes
- Estimate lock times and downtime

**Usage:**
```
"Check this migration for safety issues"
"Will this migration cause downtime?"
```

---

### performance-profiler

Analyze code for performance bottlenecks and optimization opportunities.

**Features:**
- Detect N+1 queries
- Identify algorithmic inefficiencies
- Find memory leaks and unbounded caches

**Usage:**
```
"Check this code for performance issues"
"Why is this function slow?"
```

---

### license-compliance

Check dependency licenses for compatibility with your project.

**Features:**
- Scan all transitive dependencies
- Flag copyleft licenses (GPL, AGPL)
- Generate attribution reports

**Usage:**
```
"Check if my dependencies are compatible with MIT"
"Generate a license attribution file"
```

## Configuration

Each skill supports configuration via environment variables. See individual SKILL.md files for details.

**Example (code-review):**
```bash
CODE_REVIEW_TOOLS="both"           # codex, gemini, or both
CODE_REVIEW_SEVERITY="moderate"     # minimum severity to report
```

## Supported Languages

The skills support all major programming languages:
- JavaScript/TypeScript
- Python
- Go
- Rust
- Java
- Ruby
- PHP
- C/C++
- Swift
- Kotlin
- And more...

## Contributing

Contributions are welcome! Please feel free to submit issues and pull requests.

### Adding a New Skill

1. Create a directory in `.claude/skills/your-skill-name/`
2. Add a `SKILL.md` with frontmatter (name, description)
3. Include any helper scripts in `scripts/`
4. Update this README with the new skill

## License

MIT License
