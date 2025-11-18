---
name: performance-profiler
description: Analyze code for performance bottlenecks using AI-assisted analysis. Use this skill to identify N+1 queries, memory leaks, inefficient algorithms, and optimization opportunities.
---

# Performance Profiler Skill

This skill analyzes your code to identify performance bottlenecks, inefficient patterns, and optimization opportunities using AI-assisted static analysis.

## When to Use

- When application feels slow
- Before performance-critical releases
- When profiling identifies hot paths
- During code review of data-heavy features
- When investigating memory issues

## Workflow Overview

1. Analyze code for performance patterns
2. Identify algorithmic inefficiencies
3. Detect common performance anti-patterns
4. Estimate performance impact
5. Provide optimization recommendations

## Step-by-Step Instructions

### Step 1: Define Analysis Scope

Determine what to analyze:
- Specific function or method
- Module or file
- Critical path (request handler, etc.)

### Step 2: Run Performance Analysis

Execute the profiler script:

```bash
# Analyze single file
.claude/skills/performance-profiler/scripts/analyze.sh <file>

# Analyze with AI assistance
.claude/skills/performance-profiler/scripts/analyze-with-ai.sh <file>

# Focus on specific issue type
.claude/skills/performance-profiler/scripts/analyze.sh <file> --focus database
```

### Step 3: Review Findings

Examine issues by category:
- Database queries
- Algorithm complexity
- Memory usage
- I/O operations
- Concurrency issues

### Step 4: Apply Optimizations

Implement fixes based on recommendations and measure improvement.

## Performance Issues Detected

### Database Performance

| Issue | Impact | Solution |
|-------|--------|----------|
| N+1 Queries | Multiple DB roundtrips | Eager loading, joins |
| Missing Index | Full table scans | Add appropriate indexes |
| SELECT * | Excess data transfer | Select specific columns |
| Unbounded queries | Memory exhaustion | Add LIMIT, pagination |
| Repeated queries | Unnecessary DB calls | Cache results |

### Algorithm Complexity

| Issue | Impact | Solution |
|-------|--------|----------|
| Nested loops O(n²) | Slow on large datasets | Use hash maps, better algorithms |
| Linear search | Slow lookups | Use Set/Map/index |
| Repeated calculations | Wasted CPU | Memoization |
| String concatenation in loop | O(n²) for strings | Use StringBuilder/join |
| Sorting in loop | Repeated O(n log n) | Sort once outside loop |

### Memory Issues

| Issue | Impact | Solution |
|-------|--------|----------|
| Large array copies | Memory spikes | Use iterators/generators |
| Closure memory leaks | Growing memory | Clean up references |
| Unbounded caches | Memory exhaustion | Add size limits, LRU |
| Large object graphs | GC pressure | Lazy loading, streaming |
| Buffer accumulation | Memory growth | Stream processing |

### I/O Performance

| Issue | Impact | Solution |
|-------|--------|----------|
| Synchronous I/O | Thread blocking | Use async/await |
| Sequential requests | High latency | Parallelize requests |
| No connection pooling | Connection overhead | Use connection pools |
| Large file loading | Memory spikes | Stream file content |
| Repeated file reads | Disk I/O | Cache file content |

## Configuration Options

```bash
PERF_FOCUS="all"               # 'all', 'database', 'memory', 'algorithm', 'io'
PERF_COMPLEXITY_WARN="n^2"     # Warn for O(n²) or worse
PERF_INCLUDE_SUGGESTIONS="true" # Include optimization code
PERF_ESTIMATE_IMPACT="true"    # Estimate performance gain
```

## Complexity Analysis

### Time Complexity Warnings

- O(1) - Constant: Optimal
- O(log n) - Logarithmic: Good
- O(n) - Linear: Acceptable
- O(n log n) - Log-linear: Watch for large n
- O(n²) - Quadratic: **Warning**
- O(n³) - Cubic: **Critical**
- O(2ⁿ) - Exponential: **Critical**

### Space Complexity

- In-place: No extra memory
- O(n): Linear memory growth
- O(n²): Quadratic memory - **Warning**

## Error Handling

### Cannot Analyze

```
Error: Unable to analyze file.

Ensure file has valid syntax.
Supported languages: JavaScript, TypeScript, Python, Go, Java, Ruby
```

### External Dependencies

```
Warning: Cannot analyze external library calls.

Analysis limited to your code. For full analysis:
1. Review library documentation
2. Use runtime profiling
3. Check library benchmarks
```

## Example Usage

### Detect N+1 Queries

```
User: Check this code for performance issues

Claude: I'll analyze the code for performance bottlenecks.

[Analyzes code]

Performance Analysis
====================

CRITICAL: N+1 Query Pattern Detected
------------------------------------
File: src/controllers/orders.js
Lines: 23-28

const orders = await Order.findAll();
for (const order of orders) {
  const customer = await Customer.findById(order.customerId);
  order.customer = customer;
}

Issue: For 100 orders, this executes 101 database queries.

Impact: Response time increases linearly with order count.
Estimated: 100ms → 5000ms for 100 orders

Solution - Eager Loading:

const orders = await Order.findAll({
  include: [{ model: Customer, as: 'customer' }]
});

Or - Batch Loading:

const orders = await Order.findAll();
const customerIds = orders.map(o => o.customerId);
const customers = await Customer.findAll({
  where: { id: customerIds }
});
const customerMap = new Map(customers.map(c => [c.id, c]));
orders.forEach(o => o.customer = customerMap.get(o.customerId));

Expected improvement: 5000ms → 150ms (97% reduction)
```

### Algorithm Optimization

```
User: Why is this function slow?

Claude: I'll analyze the function for performance issues.

[Analyzes code]

Performance Analysis
====================

HIGH: Quadratic Complexity O(n²)
--------------------------------
File: src/utils/dedup.js
Lines: 5-12

function removeDuplicates(items) {
  const result = [];
  for (const item of items) {
    if (!result.includes(item)) {  // O(n) lookup
      result.push(item);
    }
  }
  return result;
}

Issue: Array.includes() is O(n), making total O(n²)

For 10,000 items: ~100 million operations
For 100,000 items: ~10 billion operations

Solution - Use Set O(n):

function removeDuplicates(items) {
  return [...new Set(items)];
}

Or for objects:

function removeDuplicates(items, keyFn) {
  const seen = new Set();
  return items.filter(item => {
    const key = keyFn(item);
    if (seen.has(key)) return false;
    seen.add(key);
    return true;
  });
}

Expected improvement: 10000ms → 5ms (99.95% reduction)
```

### Memory Leak Detection

```
User: Check for memory issues in this module

Claude: I'll analyze the module for memory-related performance issues.

[Analyzes code]

Memory Analysis
===============

WARNING: Potential Memory Leak
------------------------------
File: src/services/cache.js
Lines: 15-25

const cache = {};

function getCached(key, compute) {
  if (!cache[key]) {
    cache[key] = compute();
  }
  return cache[key];
}

Issue: Cache grows unbounded over application lifetime.

Impact: Memory usage increases until OOM or GC thrashing.

Solutions:

1. Add LRU eviction:

const LRU = require('lru-cache');
const cache = new LRU({ max: 1000 });

2. Add TTL:

const cache = new Map();
function getCached(key, compute, ttl = 60000) {
  const entry = cache.get(key);
  if (entry && Date.now() < entry.expiry) {
    return entry.value;
  }
  const value = compute();
  cache.set(key, { value, expiry: Date.now() + ttl });
  return value;
}

3. Use WeakMap for object keys:

const cache = new WeakMap();  // Auto GC when key is unreachable

Recommendation: Implement LRU with size limit of 1000 entries.
```

## Best Practices

1. **Measure before optimizing** - Use actual profiling data
2. **Focus on hot paths** - Optimize code that runs frequently
3. **Consider trade-offs** - Time vs. memory vs. complexity
4. **Test with realistic data** - Small datasets hide O(n²) issues
5. **Benchmark changes** - Verify improvements with measurements
6. **Document optimizations** - Explain non-obvious performance code
