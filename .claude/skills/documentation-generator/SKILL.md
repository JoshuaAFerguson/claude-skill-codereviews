---
name: documentation-generator
description: Auto-generate documentation from code including JSDoc/docstrings, README sections, and API documentation. Use this skill to create or update documentation for functions, classes, modules, or entire projects.
---

# Documentation Generator Skill

This skill automatically generates documentation from your code, including inline documentation (JSDoc, docstrings), README files, and API documentation.

## When to Use

- After writing new functions or classes without documentation
- When preparing a project for open-source release
- Before onboarding new team members
- When generating API documentation for consumers
- During documentation audits

## Workflow Overview

1. Analyze code structure and extract signatures
2. Determine documentation format based on language
3. Generate documentation using AI tools
4. Present documentation for review
5. Insert or update documentation with approval

## Step-by-Step Instructions

### Step 1: Identify Documentation Scope

Determine what needs documentation:
- Single function or method
- Class with all methods
- Entire module or file
- Project-wide README
- API endpoint documentation

### Step 2: Detect Documentation Format

Choose format based on language and target:

| Language | Inline Format | API Format |
|----------|--------------|------------|
| JavaScript/TypeScript | JSDoc | OpenAPI/Swagger |
| Python | Docstrings (Google/NumPy/Sphinx) | OpenAPI |
| Java | Javadoc | OpenAPI |
| Go | GoDoc comments | OpenAPI |
| Rust | Rustdoc (///) | - |
| Ruby | YARD/RDoc | OpenAPI |
| PHP | PHPDoc | OpenAPI |

### Step 3: Generate Documentation

Run the appropriate script:

```bash
# Generate inline documentation
.claude/skills/documentation-generator/scripts/generate-inline.sh <file> [format]

# Generate README section
.claude/skills/documentation-generator/scripts/generate-readme.sh <directory>

# Generate API documentation
.claude/skills/documentation-generator/scripts/generate-api-docs.sh <file> [format]
```

### Step 4: Review Generated Documentation

Present documentation with:
- Parameter descriptions
- Return value explanations
- Example usage
- Edge cases and exceptions

### Step 5: Apply Documentation

With user approval:
- Insert inline documentation above functions
- Update or create README sections
- Generate API spec files

## Configuration Options

```bash
DOC_GEN_STYLE="google"         # Docstring style: 'google', 'numpy', 'sphinx'
DOC_GEN_INCLUDE_EXAMPLES="true" # Include usage examples
DOC_GEN_INCLUDE_TYPES="true"   # Include type annotations
DOC_GEN_VERBOSITY="standard"   # 'minimal', 'standard', or 'detailed'
```

## Documentation Types

### Inline Documentation

Function and class documentation inserted directly in code:

```javascript
/**
 * Validates an email address format.
 *
 * @param {string} email - The email address to validate
 * @returns {boolean} True if email format is valid
 * @throws {TypeError} If email is not a string
 *
 * @example
 * validateEmail('user@example.com'); // returns true
 * validateEmail('invalid-email');     // returns false
 */
function validateEmail(email) { ... }
```

```python
def validate_email(email: str) -> bool:
    """Validate an email address format.

    Args:
        email: The email address to validate.

    Returns:
        True if the email format is valid, False otherwise.

    Raises:
        TypeError: If email is not a string.

    Example:
        >>> validate_email('user@example.com')
        True
        >>> validate_email('invalid-email')
        False
    """
```

### README Sections

Project documentation including:
- Installation instructions
- Quick start guide
- API overview
- Configuration options
- Contributing guidelines

### API Documentation

OpenAPI/Swagger specification:

```yaml
paths:
  /users:
    post:
      summary: Create a new user
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/CreateUserRequest'
      responses:
        '201':
          description: User created successfully
```

## Error Handling

### Cannot Parse Code

```
Error: Unable to parse file syntax.

The file may have syntax errors. Please fix them first:
  Line 45: Unexpected token '}'
```

### Unknown Documentation Format

```
Warning: Could not determine documentation format for .xyz files.

Please specify format explicitly:
  DOC_GEN_STYLE=jsdoc
```

## Example Usage

### Generate JSDoc for a Function

```
User: Add documentation to the parseConfig function

Claude: I'll analyze the parseConfig function and generate JSDoc documentation.

[Analyzes function signature and implementation]

Generated documentation:

/**
 * Parses a configuration file and returns a validated config object.
 *
 * @param {string} filePath - Path to the configuration file
 * @param {Object} [options] - Parsing options
 * @param {boolean} [options.strict=false] - Enable strict validation
 * @param {Object} [options.defaults] - Default values for missing keys
 * @returns {Promise<Config>} Parsed and validated configuration
 * @throws {ConfigError} If file not found or validation fails
 *
 * @example
 * const config = await parseConfig('./config.json', { strict: true });
 */

Should I add this documentation to the function?
```

### Generate README for Module

```
User: Create README documentation for the auth module

Claude: I'll analyze the auth module and generate comprehensive README documentation.

[Scans all files in auth directory]

Generated README section:

## Authentication Module

Handles user authentication, session management, and authorization.

### Installation

```bash
npm install @myapp/auth
```

### Quick Start

```javascript
import { AuthService } from '@myapp/auth';

const auth = new AuthService({ secret: process.env.JWT_SECRET });
const token = await auth.login(username, password);
```

### API Reference

#### `AuthService`
- `login(username, password)` - Authenticate user
- `logout(token)` - Invalidate session
- `verify(token)` - Verify token validity
- `refresh(token)` - Refresh expired token

Should I add this to the README?
```

### Generate API Documentation

```
User: Generate OpenAPI docs for the REST endpoints

Claude: I'll scan your route handlers and generate OpenAPI documentation.

[Analyzes Express/FastAPI/etc. routes]

Generated OpenAPI specification with:
- 12 endpoints documented
- Request/response schemas
- Authentication requirements
- Example requests

Saved to: docs/openapi.yaml

You can view this with Swagger UI or import into Postman.
```

## Best Practices

1. **Keep docs in sync** - Update documentation when code changes
2. **Include examples** - Real usage examples are more valuable than descriptions
3. **Document edge cases** - Note what happens with invalid inputs
4. **Be consistent** - Use the same style throughout the project
5. **Review generated docs** - AI may miss context-specific details
6. **Link related functions** - Use @see or cross-references
