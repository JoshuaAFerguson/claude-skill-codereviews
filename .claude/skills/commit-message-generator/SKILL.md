---
name: commit-message-generator
description: Generate meaningful commit messages from staged changes following conventional commits format. Use this skill to create clear, descriptive commit messages that explain the what and why of your changes.
---

# Commit Message Generator Skill

This skill analyzes your staged Git changes and generates meaningful commit messages following best practices and conventional commits format.

## When to Use

- Before committing changes when you want a well-crafted message
- When working on complex changes that need clear documentation
- To maintain consistent commit message format across a team
- When you need to describe multiple related changes concisely

## Workflow Overview

1. Analyze staged changes (git diff --staged)
2. Identify the type and scope of changes
3. Generate commit message following conventional commits
4. Present message for review and editing
5. Execute commit with approved message

## Step-by-Step Instructions

### Step 1: Check Staged Changes

Verify there are staged changes to commit:

```bash
git diff --staged --stat
```

If no changes are staged, help the user stage appropriate files.

### Step 2: Analyze Changes

Examine the diff to understand:
- What files were modified
- What type of change (feature, fix, refactor, etc.)
- The scope/module affected
- The impact of the changes

### Step 3: Generate Commit Message

Run the generation script:

```bash
.claude/skills/commit-message-generator/scripts/generate-message.sh
```

### Step 4: Format Message

Structure the message following conventional commits:

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Step 5: Review and Commit

Present the message for user approval, then commit:

```bash
git commit -m "<message>"
```

## Conventional Commits Format

### Types

| Type | Description |
|------|-------------|
| feat | New feature |
| fix | Bug fix |
| docs | Documentation only |
| style | Formatting, no code change |
| refactor | Code change that neither fixes nor adds |
| perf | Performance improvement |
| test | Adding or correcting tests |
| build | Build system or dependencies |
| ci | CI configuration |
| chore | Other changes (e.g., .gitignore) |
| revert | Reverts a previous commit |

### Scope

The scope is optional and indicates the module/component affected:

- `feat(auth): add OAuth2 support`
- `fix(api): handle null response`
- `docs(readme): update installation steps`

### Subject Line Rules

- Use imperative mood ("add" not "added")
- Don't capitalize first letter
- No period at the end
- Maximum 50 characters

### Body Guidelines

- Explain the "what" and "why", not the "how"
- Wrap at 72 characters
- Use bullet points for multiple items
- Reference issues and PRs

### Footer

- Breaking changes: `BREAKING CHANGE: <description>`
- Issue references: `Fixes #123`, `Closes #456`

## Configuration Options

```bash
COMMIT_MSG_FORMAT="conventional"  # 'conventional', 'simple', or 'detailed'
COMMIT_MSG_SCOPE="auto"          # 'auto', 'ask', or 'none'
COMMIT_MSG_EMOJI="false"         # Include gitmoji
COMMIT_MSG_MAX_LENGTH="72"       # Body line wrap length
```

## Error Handling

### No Staged Changes

```
Error: No changes staged for commit.

Stage your changes first:
  git add <files>

Or stage all changes:
  git add -A
```

### Unable to Determine Type

```
Warning: Could not determine commit type automatically.

The changes span multiple categories. Please specify:
1. feat - New feature
2. fix - Bug fix
3. refactor - Code restructuring
4. mixed - Multiple types (will create detailed body)
```

## Example Usage

### Simple Feature Commit

```
User: Generate a commit message for my staged changes

Claude: I'll analyze your staged changes and generate a commit message.

[Analyzes git diff --staged]

Changes detected:
- New file: src/components/SearchBar.tsx
- Modified: src/App.tsx (added SearchBar import)
- New file: src/components/SearchBar.test.tsx

Generated commit message:

feat(components): add SearchBar component

- Create SearchBar with autocomplete support
- Add keyboard navigation for suggestions
- Include unit tests for core functionality

Would you like to commit with this message?
```

### Bug Fix Commit

```
User: Help me write a commit message

Claude: I'll analyze your staged changes.

[Analyzes git diff --staged]

Changes detected:
- Modified: src/utils/date.ts (fixed timezone handling)
- Modified: tests/utils/date.test.ts (added regression test)

Generated commit message:

fix(utils): correct timezone offset in date formatting

The formatDate function was not accounting for DST transitions,
causing times to be off by one hour during certain periods.

- Add timezone offset calculation
- Handle DST edge cases
- Add regression test for reported issue

Fixes #234

Commit with this message?
```

### Refactoring Commit

```
User: Generate commit message for my refactoring

Claude: I'll analyze your refactoring changes.

[Analyzes git diff --staged]

Changes detected:
- Multiple files in src/services/ modified
- Extracted common logic to new utility files
- No functional changes

Generated commit message:

refactor(services): extract common API error handling

- Create shared ApiError class
- Move retry logic to utils/retry.ts
- Standardize error response format across services

No breaking changes. All existing tests pass.

Would you like to commit with this message?
```

### Breaking Change Commit

```
User: Commit my API changes

Claude: I'll analyze your staged changes.

[Analyzes git diff --staged]

Warning: These changes appear to modify the public API.

Changes detected:
- Modified: src/api/users.ts (changed response format)
- Modified: docs/api.md (updated documentation)

Generated commit message:

feat(api)!: change user endpoint response format

Restructure user API responses to follow JSON:API specification.

- Wrap user data in 'data' field
- Add 'meta' field for pagination
- Include 'links' for HATEOAS support

BREAKING CHANGE: User endpoint responses now follow JSON:API format.
Clients must update to handle the new response structure.

Migration guide: docs/migration-v2.md

This is a breaking change. Commit with this message?
```

## Best Practices

1. **Commit related changes** - Don't mix unrelated changes in one commit
2. **Commit often** - Smaller commits are easier to understand and revert
3. **Be specific** - Avoid vague messages like "fix bug" or "update code"
4. **Reference issues** - Link to relevant issues or tickets
5. **Explain why** - The diff shows what changed; explain why it changed
6. **Review before committing** - Always review the generated message for accuracy
