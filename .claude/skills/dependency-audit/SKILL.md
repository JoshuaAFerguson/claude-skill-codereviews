---
name: dependency-audit
description: Security vulnerability scanning for project dependencies. Use this skill to identify CVEs, outdated packages, and security issues in your project's dependencies with actionable remediation steps.
---

# Dependency Audit Skill

This skill scans your project dependencies for security vulnerabilities, outdated packages, and known CVEs, providing actionable remediation steps.

## When to Use

- Before deploying to production
- After adding new dependencies
- During regular security reviews
- When investigating potential vulnerabilities
- As part of CI/CD security checks

## Workflow Overview

1. Detect project type and package manager
2. Run appropriate audit tool
3. Parse and categorize vulnerabilities by severity
4. Present findings with remediation steps
5. Optionally auto-fix safe updates

## Step-by-Step Instructions

### Step 1: Detect Project Type

Identify the package manager from project files:

| File | Package Manager | Audit Tool |
|------|----------------|------------|
| package.json | npm/yarn/pnpm | npm audit / yarn audit |
| requirements.txt, Pipfile | pip | pip-audit, safety |
| Cargo.toml | cargo | cargo audit |
| go.mod | go | govulncheck |
| Gemfile | bundler | bundle audit |
| composer.json | composer | composer audit |
| pom.xml | maven | dependency-check |
| build.gradle | gradle | dependency-check |

### Step 2: Run Security Audit

Execute the appropriate audit script:

```bash
# Auto-detect and run appropriate audit
.claude/skills/dependency-audit/scripts/audit.sh [--fix]

# Run specific audit tool
.claude/skills/dependency-audit/scripts/audit-npm.sh
.claude/skills/dependency-audit/scripts/audit-python.sh
.claude/skills/dependency-audit/scripts/audit-cargo.sh
```

### Step 3: Categorize Findings

Group vulnerabilities by severity:

- **Critical**: Remote code execution, authentication bypass
- **High**: Data exposure, privilege escalation
- **Moderate**: DoS potential, information disclosure
- **Low**: Minor issues, theoretical attacks

### Step 4: Present Remediation Steps

For each vulnerability, provide:
- CVE identifier and description
- Affected package and versions
- Fixed version (if available)
- Upgrade command
- Breaking change warnings

### Step 5: Apply Fixes (with approval)

With user consent:
- Update packages to patched versions
- Run tests after updates
- Document any breaking changes

## Configuration Options

```bash
AUDIT_SEVERITY="moderate"      # Minimum severity: 'critical', 'high', 'moderate', 'low'
AUDIT_AUTO_FIX="none"          # 'none', 'patch', or 'minor'
AUDIT_INCLUDE_DEV="true"       # Include devDependencies
AUDIT_OUTPUT_FORMAT="table"    # 'table', 'json', or 'markdown'
```

## Audit Report Format

### Summary Section

```
Dependency Audit Report
=======================

Total dependencies scanned: 245
Vulnerabilities found: 12

  Critical: 1
  High: 3
  Moderate: 5
  Low: 3
```

### Detailed Findings

```
CRITICAL: Prototype Pollution in lodash
------------------------------------------
Package: lodash@4.17.15
CVE: CVE-2020-8203
CVSS: 9.8

Description: Prototype pollution vulnerability allows
attackers to modify Object.prototype.

Remediation:
  npm install lodash@4.17.21

Breaking changes: None expected
```

## Error Handling

### Audit Tool Not Installed

```
Error: pip-audit is not installed.

Install with:
  pip install pip-audit

Or use safety:
  pip install safety
```

### No Lock File Found

```
Warning: No package-lock.json found.

For accurate vulnerability detection, generate a lock file:
  npm install --package-lock-only

Proceeding with package.json analysis (less accurate)...
```

### Network Error

```
Error: Could not connect to vulnerability database.

Retrying in 5 seconds...
If the problem persists, check your network connection
or try using --offline mode with a cached database.
```

## Example Usage

### Basic Audit

```
User: Check my project for security vulnerabilities

Claude: I'll scan your dependencies for known vulnerabilities.

[Detects Node.js project, runs npm audit]

Audit Results:
--------------
Found 7 vulnerabilities (1 critical, 2 high, 4 moderate)

Critical:
- nth-check@1.0.2: Inefficient regex (CVE-2021-3803)
  Fix: npm update nth-check

High:
- minimatch@3.0.4: ReDoS vulnerability
  Fix: npm update minimatch
- json5@1.0.1: Prototype pollution
  Fix: npm update json5

Would you like me to apply the fixes?
```

### Audit with Auto-Fix

```
User: Audit and fix any security issues

Claude: I'll audit dependencies and apply safe fixes.

[Runs audit with --fix flag]

Applied fixes:
- Updated lodash 4.17.15 → 4.17.21
- Updated minimist 1.2.5 → 1.2.8
- Updated json5 1.0.1 → 1.0.2

Remaining issues (require manual review):
- webpack@4.x has moderate vulnerability
  Upgrading to webpack@5.x may have breaking changes

Running tests to verify fixes...
All tests passed!
```

## Supported Tools

### JavaScript/TypeScript
- `npm audit` - Built-in npm security audit
- `yarn audit` - Yarn's security audit
- `pnpm audit` - pnpm's security audit

### Python
- `pip-audit` - Official PyPI audit tool
- `safety` - Safety DB vulnerability checker

### Rust
- `cargo audit` - RustSec advisory database

### Go
- `govulncheck` - Official Go vulnerability checker

### Ruby
- `bundle audit` - Bundler audit gem

### PHP
- `composer audit` - Composer's security audit

## Best Practices

1. **Run audits regularly** - Schedule weekly or integrate into CI/CD
2. **Prioritize critical/high** - Address these before deployment
3. **Test after updates** - Ensure functionality isn't broken
4. **Review changelogs** - Check for breaking changes before major updates
5. **Use lock files** - Ensures reproducible and auditable builds
6. **Monitor advisories** - Subscribe to security advisories for key dependencies
