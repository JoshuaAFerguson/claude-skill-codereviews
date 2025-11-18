---
name: refactoring-advisor
description: Suggest code improvements and refactoring opportunities using external AI tools. Use this skill to identify code smells, suggest design patterns, and calculate complexity metrics for cleaner, more maintainable code.
---

# Refactoring Advisor Skill

This skill analyzes your code to identify refactoring opportunities, code smells, and suggests improvements for better maintainability and readability.

## When to Use

- During code review to identify improvement areas
- Before adding features to legacy code
- When code feels "messy" but you're unsure why
- To reduce technical debt systematically
- When onboarding to understand code quality

## Workflow Overview

1. Analyze code file or module
2. Calculate complexity metrics
3. Identify code smells and anti-patterns
4. Suggest specific refactoring techniques
5. Present prioritized recommendations

## Step-by-Step Instructions

### Step 1: Select Analysis Scope

Determine what to analyze:
- Single function (quick analysis)
- Single file (standard analysis)
- Module/directory (comprehensive analysis)

### Step 2: Run Analysis

Execute the analysis script:

```bash
# Analyze single file
.claude/skills/refactoring-advisor/scripts/analyze.sh <file>

# Analyze directory
.claude/skills/refactoring-advisor/scripts/analyze.sh <directory> --recursive

# Using external AI tools for deeper analysis
.claude/skills/refactoring-advisor/scripts/analyze-with-ai.sh <file>
```

### Step 3: Calculate Metrics

Compute code quality metrics:
- Cyclomatic complexity
- Cognitive complexity
- Lines of code (LOC)
- Function/method length
- Nesting depth
- Parameter count

### Step 4: Identify Issues

Detect code smells and anti-patterns:
- Long methods
- Large classes
- Deep nesting
- Duplicate code
- Feature envy
- Data clumps

### Step 5: Generate Recommendations

Provide actionable refactoring suggestions with:
- Specific technique to apply
- Before/after examples
- Expected benefits
- Risk assessment

## Code Smells Detected

### Structural Smells

| Smell | Description | Refactoring |
|-------|-------------|-------------|
| Long Method | Method > 20 lines | Extract Method |
| Large Class | Class with too many responsibilities | Extract Class |
| Long Parameter List | > 3 parameters | Introduce Parameter Object |
| Deep Nesting | > 3 levels of nesting | Extract Method, Guard Clauses |
| Duplicate Code | Similar code blocks | Extract Method, Template Method |

### Object-Oriented Smells

| Smell | Description | Refactoring |
|-------|-------------|-------------|
| Feature Envy | Method uses other class's data extensively | Move Method |
| Data Clumps | Same data groups appear together | Extract Class |
| Primitive Obsession | Overuse of primitives | Replace with Value Object |
| Switch Statements | Complex conditionals | Replace with Polymorphism |
| Parallel Inheritance | Matching class hierarchies | Collapse Hierarchy |

### Maintainability Smells

| Smell | Description | Refactoring |
|-------|-------------|-------------|
| Dead Code | Unused code | Remove Dead Code |
| Speculative Generality | Unused abstractions | Collapse Hierarchy |
| Comments | Comments explaining bad code | Extract Method, Rename |
| Magic Numbers | Unnamed constants | Replace with Named Constant |

## Complexity Thresholds

### Cyclomatic Complexity

- 1-10: Simple, low risk
- 11-20: Moderate complexity
- 21-50: High complexity, consider refactoring
- 50+: Very high risk, refactor urgently

### Cognitive Complexity

- 0-5: Easy to understand
- 6-10: Slightly difficult
- 11-20: Difficult to understand
- 20+: Very difficult, needs simplification

## Configuration Options

```bash
REFACTOR_COMPLEXITY_THRESHOLD="15"   # Flag functions above this
REFACTOR_METHOD_LENGTH="20"          # Max lines per method
REFACTOR_PARAM_COUNT="4"             # Max parameters
REFACTOR_NESTING_DEPTH="3"           # Max nesting levels
REFACTOR_INCLUDE_METRICS="true"      # Show detailed metrics
```

## Error Handling

### Parse Error

```
Error: Unable to parse file.

The file may have syntax errors:
  Line 45: Unexpected token

Fix syntax errors before running analysis.
```

### Unsupported Language

```
Warning: Limited analysis available for .xyz files.

Basic metrics will be calculated, but language-specific
code smell detection is not available.
```

## Example Usage

### Analyze a Complex Function

```
User: Review the processOrder function for refactoring opportunities

Claude: I'll analyze the processOrder function for code smells and improvement opportunities.

[Runs analysis]

Analysis Results for processOrder():
=====================================

Metrics:
- Lines of code: 85
- Cyclomatic complexity: 23 (HIGH)
- Cognitive complexity: 31 (VERY HIGH)
- Nesting depth: 5
- Parameters: 6

Issues Found:

1. CRITICAL: Deep Nesting (5 levels)
   Lines 34-67 have deeply nested conditionals

   Recommendation: Extract nested logic into separate methods
   and use guard clauses for early returns

   Before:
   if (order.items) {
     if (order.items.length > 0) {
       for (const item of order.items) {
         if (item.inStock) {
           // ... more nesting
         }
       }
     }
   }

   After:
   if (!order.items?.length) return;

   for (const item of order.items) {
     processItem(item);
   }

2. HIGH: Long Parameter List (6 params)
   Consider using an options object

   Before:
   processOrder(id, items, customer, shipping, discount, options)

   After:
   processOrder({ id, items, customer, shipping, discount, ...options })

3. MODERATE: Duplicate Code
   Lines 45-52 and 78-85 have similar validation logic

   Recommendation: Extract to validateOrderItem() function

Would you like me to apply these refactorings?
```

### Analyze an Entire Module

```
User: Check the payment module for refactoring opportunities

Claude: I'll analyze all files in the payment module.

[Analyzes src/payment/*.ts]

Payment Module Analysis
=======================

Files analyzed: 8
Total issues: 23

Summary by severity:
- Critical: 2
- High: 7
- Moderate: 10
- Low: 4

Top Issues:

1. PaymentProcessor.ts - Large Class (450 lines)
   This class handles payment processing, validation,
   logging, and notification.

   Recommendation: Extract into:
   - PaymentValidator
   - PaymentLogger
   - PaymentNotifier

2. refund.ts - Duplicate Code
   70% similarity with payment.ts

   Recommendation: Extract shared logic to
   TransactionBase class

3. stripe-adapter.ts - Feature Envy
   Multiple methods access PaymentConfig extensively

   Recommendation: Move methods to PaymentConfig
   or pass required data as parameters

Would you like a detailed report for any of these?
```

## Best Practices

1. **Refactor incrementally** - Make small, focused changes
2. **Test before and after** - Ensure behavior is preserved
3. **Commit frequently** - One refactoring per commit
4. **Prioritize by impact** - Fix critical issues first
5. **Document decisions** - Explain why you didn't fix certain items
6. **Review metrics over time** - Track improvement progress
