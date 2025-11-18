---
name: license-compliance
description: Check dependency licenses for compatibility and compliance requirements. Use this skill to identify copyleft licenses, generate attribution reports, and ensure your project meets licensing obligations.
---

# License Compliance Skill

This skill scans your project dependencies to check license compatibility, identify compliance requirements, and generate attribution reports.

## When to Use

- Before releasing commercial software
- When adding new dependencies
- During legal/compliance audits
- Before open-sourcing internal code
- When distributing compiled binaries

## Workflow Overview

1. Scan all dependencies and transitive dependencies
2. Identify licenses for each package
3. Check compatibility with project license
4. Flag problematic licenses
5. Generate compliance reports

## Step-by-Step Instructions

### Step 1: Define Compliance Requirements

Determine your project's constraints:
- Project license (MIT, Apache, proprietary, etc.)
- Distribution method (SaaS, binary, source)
- Commercial use requirements

### Step 2: Run License Scan

Execute the compliance check:

```bash
# Scan project dependencies
.claude/skills/license-compliance/scripts/scan.sh

# Check with specific project license
.claude/skills/license-compliance/scripts/scan.sh --project-license MIT

# Generate attribution report
.claude/skills/license-compliance/scripts/scan.sh --output attribution.md
```

### Step 3: Review Findings

Examine licenses by compatibility:
- Compatible: Safe to use
- Caution: May have requirements
- Incompatible: Cannot use as-is

### Step 4: Address Issues

For problematic licenses:
- Find alternative packages
- Isolate as separate service
- Obtain commercial license
- Comply with license terms

## License Categories

### Permissive Licenses (Generally Safe)

| License | Requirements |
|---------|--------------|
| MIT | Include license text |
| Apache-2.0 | Include license, state changes |
| BSD-2-Clause | Include license |
| BSD-3-Clause | Include license, no endorsement |
| ISC | Include license |
| Unlicense | None |

### Weak Copyleft (Use with Caution)

| License | Requirements |
|---------|--------------|
| LGPL-2.1 | Link dynamically, provide source for changes |
| LGPL-3.0 | Link dynamically, provide source for changes |
| MPL-2.0 | Provide source for modified files |
| EPL-1.0 | Provide source for modifications |

### Strong Copyleft (May be Incompatible)

| License | Requirements |
|---------|--------------|
| GPL-2.0 | Entire work must be GPL |
| GPL-3.0 | Entire work must be GPL-3.0 |
| AGPL-3.0 | Network use triggers copyleft |

### Proprietary/Restricted

| License | Issues |
|---------|--------|
| Commercial | Requires purchase |
| Commons Clause | No commercial SaaS |
| SSPL | Network use triggers full source release |

## Compatibility Matrix

### For MIT-Licensed Projects

| Dependency License | Compatible? |
|-------------------|-------------|
| MIT | Yes |
| Apache-2.0 | Yes |
| BSD-* | Yes |
| LGPL-* | Yes (dynamic linking) |
| GPL-* | No (viral) |

### For Apache-2.0 Projects

| Dependency License | Compatible? |
|-------------------|-------------|
| MIT | Yes |
| Apache-2.0 | Yes |
| BSD-* | Yes |
| LGPL-* | Yes (dynamic linking) |
| GPL-2.0 | No |
| GPL-3.0 | No |

### For GPL-3.0 Projects

| Dependency License | Compatible? |
|-------------------|-------------|
| MIT | Yes |
| Apache-2.0 | Yes |
| BSD-* | Yes |
| LGPL-* | Yes |
| GPL-3.0 | Yes |
| GPL-2.0 | Check "or later" |

## Configuration Options

```bash
LICENSE_PROJECT="MIT"              # Your project's license
LICENSE_DISTRIBUTION="binary"      # 'source', 'binary', 'saas'
LICENSE_ALLOW_UNKNOWN="false"      # Allow packages with unknown licenses
LICENSE_OUTPUT_FORMAT="markdown"   # 'markdown', 'json', 'csv'
LICENSE_INCLUDE_DEV="false"        # Include dev dependencies
```

## Error Handling

### Unknown License

```
Warning: Unknown license for package 'foo@1.2.3'

License field: "SEE LICENSE IN LICENSE.md"

Actions:
1. Check package repository for LICENSE file
2. Contact package maintainer
3. Exclude package or find alternative

Treating as restricted until verified.
```

### Multiple Licenses

```
Info: Package 'bar@2.0.0' has multiple licenses: MIT OR Apache-2.0

This is an OR expression - you may choose either license.
Recommendation: Choose MIT for simplicity.
```

### License Changed

```
Warning: License changed in newer version

Package: react-something
Old (1.x): MIT
New (2.x): Apache-2.0

This is generally compatible. Review if Apache-2.0 patent
grant is relevant to your use case.
```

## Example Usage

### Basic Compliance Check

```
User: Check if my dependencies are compatible with MIT license

Claude: I'll scan your dependencies for license compliance.

[Scans package.json and lock file]

License Compliance Report
=========================

Project License: MIT
Dependencies Scanned: 127 (including transitive)

COMPATIBLE (125):
- MIT: 89 packages
- Apache-2.0: 23 packages
- BSD-3-Clause: 8 packages
- ISC: 5 packages

NEEDS REVIEW (2):
-----------------
1. pdf-generator@1.5.0
   License: GPL-3.0

   Issue: GPL-3.0 is incompatible with MIT distribution.
   Your entire project would need to be GPL-3.0.

   Alternatives:
   - pdfkit (MIT)
   - jspdf (MIT)
   - puppeteer (Apache-2.0)

2. image-processor@2.1.0
   License: LGPL-3.0

   Issue: LGPL requires dynamic linking for proprietary use.

   For Node.js: Generally OK (dynamic require)
   For bundled: May need to provide rebuild capability

   Recommendation: Verify your distribution method.

Actions needed before release:
1. Replace pdf-generator with MIT-licensed alternative
2. Document LGPL compliance for image-processor
```

### Generate Attribution File

```
User: Generate a license attribution file for my project

Claude: I'll generate a comprehensive attribution report.

[Scans all dependencies]

Generated: THIRD_PARTY_LICENSES.md

# Third-Party Licenses

This project includes the following third-party packages:

## MIT License

### lodash
- Version: 4.17.21
- Copyright: JS Foundation and other contributors
- Repository: https://github.com/lodash/lodash

### express
- Version: 4.18.2
- Copyright: TJ Holowaychuk
- Repository: https://github.com/expressjs/express

[Full license text included]

## Apache-2.0 License

### typescript
- Version: 5.0.4
- Copyright: Microsoft Corporation
- Repository: https://github.com/microsoft/TypeScript

[Full license text included]

---

Total packages: 127
File size: 45KB

Include this file in your distribution to comply with
attribution requirements.
```

### Check for Problematic Patterns

```
User: Are there any licensing red flags I should know about?

Claude: I'll perform a detailed license risk analysis.

[Deep scan of dependencies and sub-dependencies]

License Risk Analysis
=====================

HIGH RISK:
----------
1. Transitive GPL Dependency
   Path: your-project → data-viz → chart-engine (GPL-2.0)

   Issue: chart-engine is GPL, making data-viz effectively GPL.
   Impact: Your project would need to be GPL.

   Solutions:
   - Use different data visualization library
   - Check if chart-engine offers commercial license
   - Isolate into separate GPL-licensed service

2. Commons Clause License
   Package: cache-service@3.0.0
   License: Apache-2.0 WITH Commons-Clause

   Issue: Cannot be used in commercial SaaS offerings.

   Solutions:
   - Use redis directly
   - Use memcached
   - Purchase commercial license

MEDIUM RISK:
------------
3. License Change in Major Version
   Package: auth-library@1.0 → 2.0
   License: MIT → BSL-1.1 (Business Source License)

   Issue: BSL restricts production use until change date.

   Solution: Stay on v1.x or review BSL terms.

INFORMATIONAL:
--------------
4. Patent Grant Differences
   Some Apache-2.0 dependencies include patent grants.
   Some MIT dependencies do not.

   Recommendation: Review patent clauses if your project
   involves patentable technology.

Priority: Address high-risk items before any distribution.
```

## Best Practices

1. **Check early and often** - Scan when adding dependencies
2. **Include transitive deps** - Issues often in indirect dependencies
3. **Document decisions** - Record why certain licenses are acceptable
4. **Automate in CI** - Block builds with incompatible licenses
5. **Keep attributions current** - Update with each release
6. **Consider distribution method** - SaaS vs binary vs source
7. **Consult legal if unsure** - License interpretation can be complex
