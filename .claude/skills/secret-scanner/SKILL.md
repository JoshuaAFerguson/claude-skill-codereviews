---
name: secret-scanner
description: Detect hardcoded secrets and credentials in your codebase. Use this skill to find API keys, passwords, tokens, and other sensitive data that should not be committed to version control.
---

# Secret Scanner Skill

This skill scans your codebase to detect hardcoded secrets, credentials, and sensitive data that should not be committed to version control.

## When to Use

- Before committing code to a repository
- During security audits and reviews
- When onboarding to check for existing secrets
- As part of CI/CD security gates
- After receiving alerts about exposed credentials

## Workflow Overview

1. Scan specified files or directories
2. Detect potential secrets using patterns and entropy analysis
3. Categorize findings by type and severity
4. Present findings with remediation guidance
5. Help migrate secrets to secure storage

## Step-by-Step Instructions

### Step 1: Define Scan Scope

Determine what to scan:
- Staged changes only (pre-commit)
- Specific files or directories
- Entire repository

### Step 2: Run Secret Scan

Execute the scanner:

```bash
# Scan staged changes
.claude/skills/secret-scanner/scripts/scan-staged.sh

# Scan specific directory
.claude/skills/secret-scanner/scripts/scan.sh <directory>

# Scan entire repository
.claude/skills/secret-scanner/scripts/scan.sh . --all
```

### Step 3: Review Findings

Examine detected secrets:
- Secret type (API key, password, token, etc.)
- File location and line number
- Confidence level (high/medium/low)
- Whether it appears to be a real secret or false positive

### Step 4: Remediate

For each confirmed secret:
1. Rotate/revoke the exposed credential
2. Remove from code
3. Add to environment variables or secret manager
4. Update .gitignore if needed

## Secret Types Detected

### High Confidence

| Type | Pattern Example |
|------|-----------------|
| AWS Access Key | AKIA[0-9A-Z]{16} |
| AWS Secret Key | 40 character base64 |
| GitHub Token | ghp_[a-zA-Z0-9]{36} |
| GitLab Token | glpat-[a-zA-Z0-9]{20} |
| Slack Token | xox[baprs]-[a-zA-Z0-9-]+ |
| Private Key | -----BEGIN RSA PRIVATE KEY----- |
| Google API Key | AIza[0-9A-Za-z-_]{35} |
| Stripe Key | sk_live_[0-9a-zA-Z]{24} |

### Medium Confidence

| Type | Pattern Example |
|------|-----------------|
| Generic API Key | api[_-]?key.*=.*['\"][a-zA-Z0-9]{20,} |
| Generic Secret | secret.*=.*['\"][a-zA-Z0-9]{20,} |
| Password in URL | ://[^:]+:[^@]+@[^/]+ |
| JWT Token | eyJ[a-zA-Z0-9_-]*\.eyJ[a-zA-Z0-9_-]* |
| Base64 Encoded | High entropy base64 strings |

### Low Confidence (Requires Review)

- High entropy strings
- Variables named 'password', 'secret', 'token'
- Configuration values that may be sensitive

## Configuration Options

```bash
SECRET_SCAN_SEVERITY="medium"      # 'high', 'medium', or 'low'
SECRET_SCAN_INCLUDE_TESTS="false"  # Scan test files
SECRET_SCAN_ENTROPY_THRESHOLD="4.5" # Entropy detection threshold
SECRET_SCAN_CUSTOM_PATTERNS=""      # Additional regex patterns
SECRET_SCAN_ALLOWLIST=""            # Path to allowlist file
```

## Allowlist Format

Create `.secret-allowlist` to ignore false positives:

```yaml
# Ignore specific strings
allowlist:
  - "EXAMPLE_API_KEY_12345"  # Used in documentation
  - "test-token-for-ci"       # CI test fixture

# Ignore patterns
patterns:
  - "^test_.*"               # Test fixtures
  - ".*_example$"            # Example values

# Ignore paths
paths:
  - "docs/examples/"         # Documentation examples
  - "**/*.test.js"           # Test files
```

## Error Handling

### Scanner Tool Not Found

```
Warning: No secret scanner tool found.

For enhanced detection, install one of:

# Gitleaks
brew install gitleaks

# TruffleHog
pip install truffleHog

# detect-secrets
pip install detect-secrets

Falling back to basic pattern matching...
```

### Too Many Results

```
Warning: Found 50+ potential secrets.

This may indicate:
1. Many false positives - review patterns
2. Actual security issue - prioritize high confidence
3. Test fixtures - exclude test directories

Use --severity high to see only high-confidence findings.
```

## Example Usage

### Pre-commit Scan

```
User: Scan my staged changes for secrets

Claude: I'll scan your staged changes for any hardcoded secrets.

[Runs scan on staged files]

Scan Results:
=============

CRITICAL - High Confidence:
---------------------------
1. AWS Secret Key detected
   File: src/config/aws.js:15
   Line: const secretKey = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"

   This appears to be a real AWS secret access key.

   Remediation:
   1. Immediately rotate this key in AWS Console
   2. Remove from code
   3. Use environment variable: process.env.AWS_SECRET_KEY

WARNING - Medium Confidence:
----------------------------
2. Generic API Key
   File: src/services/payment.js:8
   Line: const apiKey = "pk_test_51234567890abcdef"

   This appears to be a Stripe test key (safe to commit)
   but production keys should never be committed.

Would you like me to help remediate these findings?
```

### Full Repository Scan

```
User: Check the entire repo for secrets

Claude: I'll perform a comprehensive secret scan of the repository.

[Scans all files]

Repository Secret Scan
======================

Files scanned: 234
Secrets found: 5

High Confidence (2):
- .env.example:12 - Contains actual credentials (should be placeholders)
- scripts/deploy.sh:45 - Hardcoded database password

Medium Confidence (2):
- config/default.json:23 - API endpoint with embedded token
- test/fixtures/auth.js:8 - JWT token (likely test fixture)

Low Confidence (1):
- src/utils/crypto.js:67 - High entropy string (appears to be salt)

Priority Actions:
1. Rotate database password immediately
2. Check if .env.example has real values
3. Review remaining findings

Would you like detailed remediation steps for any of these?
```

### Migration to Environment Variables

```
User: Help me move these secrets to environment variables

Claude: I'll help migrate hardcoded secrets to environment variables.

For: const apiKey = "sk_live_abc123..."

1. Add to .env (don't commit this):
   STRIPE_API_KEY=sk_live_abc123...

2. Add placeholder to .env.example:
   STRIPE_API_KEY=sk_live_your_key_here

3. Update code:
   const apiKey = process.env.STRIPE_API_KEY;

4. Add validation:
   if (!process.env.STRIPE_API_KEY) {
     throw new Error('STRIPE_API_KEY is required');
   }

5. Update .gitignore:
   .env
   .env.local
   .env.*.local

Should I apply these changes?
```

## Best Practices

1. **Scan before every commit** - Use pre-commit hooks
2. **Never commit .env files** - Add to .gitignore immediately
3. **Use placeholder values** - In examples and documentation
4. **Rotate exposed secrets** - Assume any committed secret is compromised
5. **Use secret managers** - AWS Secrets Manager, HashiCorp Vault, etc.
6. **Regular audits** - Scan entire repo periodically
7. **Review git history** - Secrets in old commits are still exposed
