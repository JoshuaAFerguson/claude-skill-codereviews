---
name: test-generation
description: Generate unit tests for code using external AI tools (codex and/or gemini-cli). Use this skill to automatically create comprehensive test suites with edge cases, error conditions, and happy paths for your functions and classes.
---

# Test Generation Skill

This skill uses external AI tools to generate unit tests for your code. It analyzes functions, methods, and classes to create comprehensive test suites.

## When to Use

- After writing new functions or classes that need test coverage
- When expanding test coverage for existing code
- When you need to quickly scaffold tests for a module
- Before refactoring to ensure behavior is preserved

## Workflow Overview

1. Identify the code file or function to generate tests for
2. Detect the programming language and appropriate testing framework
3. Run the external AI tool to generate tests
4. Present generated tests to user for review
5. Save tests to appropriate location with user approval

## Step-by-Step Instructions

### Step 1: Identify Target Code

Determine what code needs tests:
- A specific function or method
- An entire file or module
- A class with its methods

### Step 2: Detect Language and Framework

Identify the appropriate testing framework based on language:

| Language | Default Framework | Alternatives |
|----------|------------------|--------------|
| JavaScript/TypeScript | Jest | Mocha, Vitest, AVA |
| Python | pytest | unittest, nose2 |
| Go | go test | testify |
| Rust | cargo test | - |
| Java | JUnit 5 | TestNG |
| Ruby | RSpec | Minitest |
| PHP | PHPUnit | Pest |
| C# | xUnit | NUnit, MSTest |

### Step 3: Run Test Generation

Use the appropriate script based on available tools:

```bash
# Using Codex
.claude/skills/test-generation/scripts/generate-with-codex.sh <file> [framework]

# Using Gemini
.claude/skills/test-generation/scripts/generate-with-gemini.sh <file> [framework]

# Using both tools (recommended for comprehensive coverage)
.claude/skills/test-generation/scripts/generate-combined.sh <file> [framework]
```

### Step 4: Review Generated Tests

Present the generated tests to the user, highlighting:
- Test coverage (which functions/methods are tested)
- Edge cases included
- Mock/stub requirements
- Any assumptions made

### Step 5: Save and Integrate

With user approval:
1. Save tests to the appropriate directory (e.g., `__tests__/`, `test/`, `spec/`)
2. Follow project naming conventions (e.g., `*.test.js`, `*_test.py`)
3. Add any required imports or dependencies

## Configuration Options

Environment variables for customization:

```bash
TEST_GEN_TOOLS="both"           # 'codex', 'gemini', or 'both'
TEST_GEN_FRAMEWORK=""           # Override auto-detected framework
TEST_GEN_COVERAGE="comprehensive" # 'basic', 'comprehensive', or 'exhaustive'
TEST_GEN_MOCKS="auto"           # 'auto', 'minimal', or 'none'
```

## Test Coverage Levels

### Basic
- Happy path tests
- Basic error conditions
- Simple input validation

### Comprehensive (Default)
- All basic tests plus:
- Edge cases (empty inputs, boundaries)
- Multiple error scenarios
- State transitions

### Exhaustive
- All comprehensive tests plus:
- Property-based tests where applicable
- Concurrency scenarios
- Performance assertions

## Error Handling

### Tool Not Installed

If neither Codex nor Gemini is available:

```
Error: No AI review tools found.

Please install at least one:

# OpenAI Codex
npm install -g @openai/codex

# Google Gemini CLI
See: https://github.com/google-gemini/gemini-cli
```

### Unsupported Language

If the language cannot be detected or isn't supported:

```
Warning: Could not detect testing framework for [extension].
Please specify the framework explicitly using TEST_GEN_FRAMEWORK.
```

## Example Usage

### Generate Tests for a JavaScript Function

```
User: Generate tests for src/utils/validator.js

Claude: I'll generate comprehensive tests for the validator module using Jest.

[Runs test generation]

Generated tests for validator.js:
- validateEmail: 8 tests (valid formats, invalid formats, edge cases)
- validatePhone: 6 tests (various formats, international)
- sanitizeInput: 5 tests (XSS prevention, special characters)

Would you like me to save these to src/utils/__tests__/validator.test.js?
```

### Generate Tests for a Python Class

```
User: Create tests for the UserService class

Claude: I'll analyze the UserService class and generate pytest tests.

[Runs test generation]

Generated test suite includes:
- test_create_user: 4 tests with fixtures
- test_get_user: 3 tests including not found case
- test_update_user: 5 tests with validation
- test_delete_user: 3 tests with cascade checks

Mocks required:
- database_session (fixture provided)
- email_service

Save to tests/test_user_service.py?
```

## Best Practices

1. **Review generated tests** - AI-generated tests should be reviewed for correctness
2. **Run tests immediately** - Verify generated tests pass before committing
3. **Customize assertions** - Adjust expected values based on actual requirements
4. **Add missing cases** - Use generated tests as a starting point, not final product
5. **Check mock behavior** - Ensure mocks accurately represent dependencies
