-- Performance lab
-- Run the first query, inspect the plan, then compare with the indexed version.

DROP INDEX IF EXISTS commerce.idx_orders_customer_created_at;
DROP INDEX IF EXISTS commerce.idx_orders_customer_covering;

ANALYZE commerce.orders;

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, customer_id, status, created_at, total_amount
FROM commerce.orders
WHERE customer_id = 100
ORDER BY created_at DESC
LIMIT 20;

-- Add the composite index.
CREATE INDEX idx_orders_customer_created_at
    ON commerce.orders(customer_id, created_at DESC);

ANALYZE commerce.orders;

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, customer_id, status, created_at, total_amount
FROM commerce.orders
WHERE customer_id = 100
ORDER BY created_at DESC
LIMIT 20;

-- Covering index experiment.
CREATE INDEX idx_orders_customer_covering
    ON commerce.orders(customer_id, created_at DESC)
    INCLUDE (status, total_amount);

ANALYZE commerce.orders;

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, customer_id, status, created_at, total_amount
FROM commerce.orders
WHERE customer_id = 100
ORDER BY created_at DESC
LIMIT 20;

-- Inspect table/index sizes.
SELECT
    pg_size_pretty(pg_table_size('commerce.orders')) AS table_size,
    pg_size_pretty(pg_indexes_size('commerce.orders')) AS indexes_size,
    pg_size_pretty(pg_total_relation_size('commerce.orders')) AS total_size;
