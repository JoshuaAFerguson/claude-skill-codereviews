---
name: migration-safety-check
description: Review database migrations for safety issues before deployment. Use this skill to detect destructive operations, missing indexes, data loss risks, and long-running queries that could cause downtime.
---

# Migration Safety Check Skill

This skill reviews database migrations to identify safety issues, potential data loss, performance problems, and deployment risks before they reach production.

## When to Use

- Before merging PRs with migrations
- Before deploying to staging/production
- When reviewing migration scripts
- After generating migrations automatically
- When modifying existing tables with data

## Workflow Overview

1. Parse migration files
2. Identify dangerous operations
3. Check for missing indexes and constraints
4. Estimate lock times and impact
5. Provide safety recommendations

## Step-by-Step Instructions

### Step 1: Identify Migrations

Find migration files to review:
- New migrations in current branch
- Specific migration file
- All pending migrations

### Step 2: Run Safety Check

Execute the check script:

```bash
# Check specific migration
.claude/skills/migration-safety-check/scripts/check.sh <migration-file>

# Check all new migrations in branch
.claude/skills/migration-safety-check/scripts/check-branch.sh

# Check with database size estimates
.claude/skills/migration-safety-check/scripts/check.sh <migration-file> --estimate-impact
```

### Step 3: Review Findings

Examine issues by risk level:
- Critical: Will cause data loss or extended downtime
- High: May cause significant issues
- Medium: Should be addressed
- Low: Best practice suggestions

### Step 4: Apply Recommendations

Fix issues or add safeguards based on findings.

## Dangerous Operations Detected

### Critical - Data Loss

| Operation | Risk | Mitigation |
|-----------|------|------------|
| DROP TABLE | Permanent data loss | Create backup first, use soft delete |
| DROP COLUMN | Column data lost | Back up data, migrate in stages |
| TRUNCATE | All rows deleted | Verify intention, back up data |
| DELETE without WHERE | All rows deleted | Add WHERE clause |

### High - Potential Downtime

| Operation | Risk | Mitigation |
|-----------|------|------------|
| ALTER TABLE on large table | Long lock time | Use pt-online-schema-change or gh-ost |
| ADD INDEX on large table | Table lock | Use CONCURRENTLY (PostgreSQL) |
| Rename column | Breaking change | Add new column, migrate, drop old |
| Change column type | Data conversion lock | Create new column, migrate data |

### Medium - Performance Issues

| Operation | Risk | Mitigation |
|-----------|------|------------|
| Missing index on FK | Slow joins | Add index to foreign key |
| Full table scan in migration | Slow migration | Batch the operation |
| No default for NOT NULL | Will fail if data exists | Add default or handle existing rows |

### Low - Best Practices

| Issue | Recommendation |
|-------|----------------|
| No down migration | Add reversible migration |
| UUID without index | Consider indexing strategy |
| TEXT column without limit | Add application validation |

## Configuration Options

```bash
MIGRATION_DB_TYPE="postgresql"      # 'postgresql', 'mysql', 'sqlite'
MIGRATION_TABLE_SIZE_WARN="100000"  # Warn if table has more rows
MIGRATION_LOCK_TIMEOUT="5000"       # Max acceptable lock time (ms)
MIGRATION_REQUIRE_DOWN="true"       # Require reversible migrations
```

## Database-Specific Considerations

### PostgreSQL
- Use CONCURRENTLY for index creation
- ALTER TABLE can be slow on large tables
- Consider using pg_repack for table rewrites

### MySQL
- InnoDB locks entire table for many ALTERs
- Use pt-online-schema-change for large tables
- ALGORITHM=INPLACE when possible

### SQLite
- Cannot modify columns in place
- Requires table recreation for many changes
- Limited concurrent access during migration

## Error Handling

### Cannot Parse Migration

```
Error: Unable to parse migration syntax.

Supported formats:
- Raw SQL (.sql)
- ActiveRecord/Rails
- Django
- Sequelize
- Knex
- Prisma

Please specify the ORM if auto-detection fails:
  MIGRATION_ORM=rails
```

### Unknown Table Size

```
Warning: Cannot estimate impact without table statistics.

For accurate estimates, provide table sizes:
  --table-sizes users:1000000,orders:5000000

Or connect to database for live stats:
  --database-url postgresql://...
```

## Example Usage

### Review a Migration

```
User: Check this migration for safety issues

Claude: I'll analyze the migration for safety concerns.

[Analyzes migration file]

Migration Safety Check
======================

File: 20240115_add_user_status.sql

CRITICAL ISSUES:
----------------
1. Dropping column with data (Line 5)

   ALTER TABLE users DROP COLUMN legacy_status;

   Risk: All data in 'legacy_status' will be permanently lost.
   Affected rows: ~50,000 (estimated)

   Recommendation:
   1. Verify no code references this column
   2. Create backup:
      CREATE TABLE legacy_status_backup AS
      SELECT id, legacy_status FROM users;
   3. Or use soft delete - rename to _deprecated

HIGH RISK:
----------
2. Adding NOT NULL column without default (Line 12)

   ALTER TABLE users ADD COLUMN status VARCHAR(20) NOT NULL;

   Risk: Migration will fail if users table has existing rows.

   Fix: Add default value
   ALTER TABLE users ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'active';

WARNINGS:
---------
3. Large table modification (Line 8)
   Adding index to 'users' table (~50,000 rows)

   Recommendation for PostgreSQL:
   CREATE INDEX CONCURRENTLY idx_users_status ON users(status);

Do not deploy until critical issues are resolved.
```

### Check for Missing Down Migration

```
User: Review my Rails migration

Claude: I'll check the Rails migration for safety and best practices.

[Analyzes migration]

Migration Safety Check
======================

File: 20240120_create_orders.rb

ISSUES:
-------
1. Missing down migration

   class CreateOrders < ActiveRecord::Migration[7.0]
     def up
       create_table :orders do |t|
         # ...
       end
     end
     # No `down` method defined
   end

   Risk: Cannot rollback if deployment fails.

   Fix: Add reversible migration
   def down
     drop_table :orders
   end

   Or use `change` for automatic reversibility.

2. Foreign key without index (Line 15)

   t.references :user, foreign_key: true, index: false

   Risk: Slow queries when joining orders to users.

   Fix: Add index
   t.references :user, foreign_key: true, index: true

PASSED:
-------
- Primary key present
- Timestamps included
- Table name follows conventions

Safe to deploy after fixes.
```

### Estimate Lock Time

```
User: Will this migration cause downtime?

Claude: I'll analyze the migration's impact on database availability.

[Analyzes with table size estimates]

Migration Impact Analysis
=========================

Operations and estimated lock times:

1. ALTER TABLE orders ADD COLUMN tracking_id VARCHAR(100)
   Table size: 2,500,000 rows
   Estimated lock time: 45-120 seconds

   RISK: Extended exclusive lock will block all reads/writes

   Recommendations:
   a. Schedule during maintenance window
   b. Use online schema change tool:
      - MySQL: pt-online-schema-change
      - PostgreSQL: pg_repack or CREATE INDEX CONCURRENTLY

2. CREATE INDEX idx_orders_tracking ON orders(tracking_id)
   Estimated time: 60-180 seconds
   Lock type: Share lock (blocks writes only)

   For PostgreSQL, use CONCURRENTLY:
   CREATE INDEX CONCURRENTLY idx_orders_tracking ON orders(tracking_id);

Total estimated downtime: 2-5 minutes

Alternative zero-downtime approach:
1. Add column with NULL allowed
2. Backfill in batches
3. Add NOT NULL constraint
4. Add index concurrently

Would you like me to rewrite this migration for zero downtime?
```

## Best Practices

1. **Always have a rollback plan** - Include down migrations
2. **Test on production-like data** - Size and patterns matter
3. **Deploy during low traffic** - Schedule maintenance windows
4. **Use online schema change tools** - For large tables
5. **Back up before destructive changes** - DROP, TRUNCATE, DELETE
6. **Review lock duration** - Minimize exclusive locks
7. **Batch large data operations** - Don't process millions of rows at once
