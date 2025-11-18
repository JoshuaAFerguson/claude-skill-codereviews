---
name: accessibility-audit
description: Check frontend code for accessibility issues and WCAG compliance. Use this skill to validate ARIA labels, color contrast, keyboard navigation, and other accessibility requirements for inclusive user interfaces.
---

# Accessibility Audit Skill

This skill analyzes your frontend code for accessibility issues, helping ensure your application is usable by people with disabilities and compliant with WCAG guidelines.

## When to Use

- Before releasing UI features
- During accessibility compliance audits
- When building forms and interactive components
- To check color contrast and visual accessibility
- When implementing keyboard navigation

## Workflow Overview

1. Analyze HTML/JSX/Vue templates
2. Check for WCAG 2.1 compliance issues
3. Validate ARIA usage and semantics
4. Test keyboard navigation patterns
5. Report issues with remediation guidance

## Step-by-Step Instructions

### Step 1: Define Audit Scope

Determine what to audit:
- Single component
- Page or route
- Entire application

### Step 2: Run Accessibility Audit

Execute the audit script:

```bash
# Audit single file
.claude/skills/accessibility-audit/scripts/audit.sh <file>

# Audit component directory
.claude/skills/accessibility-audit/scripts/audit.sh src/components/

# Audit with specific standard
.claude/skills/accessibility-audit/scripts/audit.sh <file> --standard wcag21aa
```

### Step 3: Review Findings

Examine issues by category:
- Perceivable (visual, audio)
- Operable (keyboard, timing)
- Understandable (readable, predictable)
- Robust (compatible)

### Step 4: Remediate Issues

Apply fixes based on WCAG guidelines and best practices.

## WCAG Compliance Levels

### Level A (Minimum)
Essential accessibility features that must be present.

### Level AA (Standard)
Addresses major barriers; most organizations target this level.

### Level AAA (Enhanced)
Highest level of accessibility; not always achievable for all content.

## Issues Detected

### Perceivable

| Issue | Description | Solution |
|-------|-------------|----------|
| Missing alt text | Images without alternative text | Add descriptive alt attribute |
| Poor color contrast | Text doesn't meet contrast ratio | Increase contrast (4.5:1 for normal text) |
| Missing captions | Videos without captions | Add captions or transcripts |
| Text in images | Information only available in images | Use real text or provide alt text |

### Operable

| Issue | Description | Solution |
|-------|-------------|----------|
| No keyboard access | Interactive elements not focusable | Add tabindex, use semantic elements |
| Missing focus indicator | No visible focus state | Add :focus styles |
| Keyboard trap | Cannot escape from component | Ensure proper focus management |
| No skip links | Cannot skip navigation | Add skip to main content link |

### Understandable

| Issue | Description | Solution |
|-------|-------------|----------|
| Missing form labels | Inputs without labels | Associate labels with inputs |
| Unclear error messages | Validation errors not descriptive | Provide specific error guidance |
| Missing language | No lang attribute | Add lang to html element |
| Inconsistent navigation | Navigation changes unexpectedly | Keep navigation consistent |

### Robust

| Issue | Description | Solution |
|-------|-------------|----------|
| Invalid HTML | Malformed markup | Fix HTML validation errors |
| Improper ARIA | Incorrect ARIA usage | Follow ARIA authoring practices |
| Missing ARIA live | Dynamic content not announced | Add aria-live regions |

## Configuration Options

```bash
A11Y_STANDARD="wcag21aa"        # 'wcag2a', 'wcag21aa', 'wcag21aaa'
A11Y_INCLUDE_BEST_PRACTICES="true" # Include non-WCAG recommendations
A11Y_FRAMEWORK="react"          # 'react', 'vue', 'angular', 'html'
A11Y_CHECK_COLORS="true"        # Run color contrast analysis
```

## Color Contrast Requirements

### WCAG AA (Recommended)
- Normal text: 4.5:1
- Large text (18pt+): 3:1
- UI components: 3:1

### WCAG AAA
- Normal text: 7:1
- Large text: 4.5:1

## Error Handling

### Parser Error

```
Error: Unable to parse JSX syntax.

Ensure file uses valid JSX/TSX syntax.
If using Vue or Angular, specify the framework:
  A11Y_FRAMEWORK=vue
```

### Tool Not Available

```
Warning: axe-core not available for automated testing.

Install for enhanced detection:
  npm install -D @axe-core/cli

Running static analysis only...
```

## Example Usage

### Audit a Component

```
User: Check the LoginForm component for accessibility issues

Claude: I'll audit the LoginForm component for accessibility compliance.

[Analyzes component]

Accessibility Audit: LoginForm
==============================

WCAG Level: AA
Issues Found: 6

CRITICAL (Must Fix):
--------------------
1. Missing form labels (WCAG 1.3.1)
   Line 15: <input type="email" placeholder="Email">

   Problem: Input has no associated label
   Impact: Screen readers cannot identify the field

   Fix:
   <label htmlFor="email">Email</label>
   <input id="email" type="email" placeholder="Email">

2. Insufficient color contrast (WCAG 1.4.3)
   Line 34: className="text-gray-400"

   Problem: Contrast ratio 2.5:1 (requires 4.5:1)
   Impact: Text difficult to read for low vision users

   Fix: Use text-gray-600 or darker (#6B7280)

SERIOUS (Should Fix):
---------------------
3. Missing error announcement (WCAG 4.1.3)
   Line 45: {error && <span className="error">{error}</span>}

   Problem: Error not announced to screen readers
   Impact: Blind users won't know validation failed

   Fix:
   <span role="alert" className="error">{error}</span>

MODERATE:
---------
4. No autocomplete attribute (WCAG 1.3.5)
5. Missing focus styles (WCAG 2.4.7)
6. Form lacks accessible name (WCAG 4.1.2)

Would you like me to fix these issues?
```

### Audit Color Palette

```
User: Check if my color scheme is accessible

Claude: I'll analyze your color palette for accessibility.

[Analyzes CSS/design tokens]

Color Contrast Analysis
=======================

Testing against: White background (#FFFFFF)

Passing:
- Primary (#1E40AF): 8.59:1 - AAA
- Text (#1F2937): 14.72:1 - AAA
- Link (#1D4ED8): 7.21:1 - AAA

Failing:
- Secondary (#60A5FA): 2.46:1 - Fails AA
  Suggestion: Use #2563EB (4.54:1)

- Muted (#9CA3AF): 2.85:1 - Fails AA
  Suggestion: Use #6B7280 (5.03:1)

- Warning (#FBBF24): 1.87:1 - Fails AA
  Suggestion: Use #D97706 (4.69:1)

Updated palette with accessible alternatives available.
Apply changes?
```

### Full Page Audit

```
User: Run accessibility audit on the checkout page

Claude: I'll perform a comprehensive accessibility audit of the checkout page.

[Analyzes all components in checkout flow]

Checkout Page Accessibility Report
===================================

Overall Score: 67/100

By Category:
- Perceivable: 7 issues
- Operable: 4 issues
- Understandable: 3 issues
- Robust: 2 issues

Priority Fixes:

1. Payment form missing fieldset/legend
   Group related fields for screen readers

2. Card number input missing autocomplete
   Add autocomplete="cc-number"

3. Error summary not at top of form
   Move errors above form for easy discovery

4. Order summary table missing headers
   Add <th> elements for table structure

5. Submit button disabled without explanation
   Explain why button is disabled

Estimated remediation time: 2-3 hours

Generate detailed fix guide?
```

## Best Practices

1. **Use semantic HTML** - Choose correct elements (button, nav, main)
2. **Test with screen readers** - NVDA, VoiceOver, JAWS
3. **Keyboard test everything** - Tab through all interactions
4. **Don't rely on color alone** - Use icons, text, patterns
5. **Provide text alternatives** - Alt text, captions, transcripts
6. **Maintain focus management** - Especially in modals and SPAs
7. **Test with real users** - Include people with disabilities
