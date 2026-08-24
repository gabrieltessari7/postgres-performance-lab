# PostgreSQL Performance Lab

Hands-on PostgreSQL project demonstrating local database administration, relational modeling, indexing, query optimization, transactions, views, `EXPLAIN ANALYZE`, `psql`, and backup/restore.

## Stack

- PostgreSQL 16
- Docker / Docker Compose
- psql
- SQL
- Bash

## Run

```bash
make up
```

Connect:

```bash
make psql
```

Useful psql commands:

```text
\dt
\d orders
\di
\x
\timing
```

## Project structure

- `sql/01_schema.sql` - schema, tables, constraints
- `sql/02_seed.sql` - deterministic sample data
- `sql/03_indexes.sql` - indexes and index strategy
- `sql/04_queries.sql` - analytical SQL examples
- `sql/05_performance.sql` - EXPLAIN/EXPLAIN ANALYZE exercises
- `sql/06_views.sql` - reporting views
- `sql/07_transactions.sql` - transaction and concurrency examples
- `scripts/backup.sh` - pg_dump backup
- `scripts/restore.sh` - pg_restore restore

## Performance exercise

The main example investigates a query that retrieves a customer's latest orders:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, customer_id, status, created_at, total_amount
FROM orders
WHERE customer_id = 100
ORDER BY created_at DESC
LIMIT 20;
```

The project then adds:

```sql
CREATE INDEX idx_orders_customer_created_at
ON orders(customer_id, created_at DESC);
```

Run `EXPLAIN ANALYZE` before and after the index and compare the execution plan, scan type, execution time, and buffer activity.

## Reset

To remove the database volume and recreate everything:

```bash
make reset
```

## Backup

```bash
make backup
```

The backup is written to `backups/` and is intentionally gitignored.

## What this project demonstrates

- PostgreSQL schema design
- Primary/foreign keys and constraints
- Composite indexes
- Index-only/covering index concepts
- Query planning and `EXPLAIN ANALYZE`
- Window functions
- CTEs
- Aggregations
- Views
- Transactions and rollback
- PostgreSQL CLI (`psql`)
- Logical backup and restore
