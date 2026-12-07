---
name: database-engineering
description: Schema design, migrations, indexing and query performance for relational and document databases (PostgreSQL, MySQL, MongoDB). Use when adding tables/collections, writing migrations, investigating slow queries or reviewing data-access code.
---

# Database engineering

## Schema design

- Model the access patterns first: list the queries the feature needs, then design tables/collections to serve them.
- Every table: primary key, `created_at`, `updated_at` (UTC, timestamptz). Use constraints — `NOT NULL`, `UNIQUE`, `CHECK`, foreign keys — they are free correctness.
- Money as integer minor units or `NUMERIC`, never float. Status fields as constrained enums/text with a `CHECK`.
- MongoDB: embed what is read together and bounded in size; reference what is shared or unbounded. Enforce a schema validator on the collection.

## Migrations

- Versioned, forward-only tool (Flyway, Liquibase, Prisma, Alembic, etc.). Never edit an applied migration.
- Zero-downtime pattern for breaking changes — **expand → migrate → contract**:
  1. Add new column/table (nullable or with default); deploy code that writes both.
  2. Backfill in batches; switch reads.
  3. Remove the old column in a later release.
- Avoid long locks: create indexes concurrently (`CREATE INDEX CONCURRENTLY` in Postgres), add `NOT NULL` via a validated `CHECK` first, backfill in small batches.
- Test the migration against a production-sized copy when tables are large.

## Indexing

- Index for the `WHERE`, `JOIN` and `ORDER BY` columns of real queries. Composite index column order: equality columns first, then range, then sort.
- Every foreign key column usually needs an index.
- Each index costs writes and storage; remove unused ones (`pg_stat_user_indexes`).

## Query performance

- Read the plan: `EXPLAIN (ANALYZE, BUFFERS)` (Postgres) / `.explain("executionStats")` (Mongo). Look for sequential scans on large tables, bad row estimates, sorts spilling to disk.
- Kill N+1 queries: batch fetch or join. Select only needed columns.
- Paginate with keyset (`WHERE id > :last ORDER BY id LIMIT n`) instead of large `OFFSET`.
- Set statement timeouts; size connection pools to the database's capacity, not the app's thread count.

## Review checklist

- [ ] Constraints enforce the business rules the code assumes
- [ ] Migration is safe under live traffic and has a rollback story
- [ ] New queries have supporting indexes (plan checked)
- [ ] No unbounded queries; pagination in place
- [ ] Transactions scoped correctly (see `transactions-concurrency`)
