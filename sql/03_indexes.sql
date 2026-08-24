-- Core indexes used by the application's access patterns.

CREATE INDEX IF NOT EXISTS idx_orders_customer_id
    ON commerce.orders(customer_id);

CREATE INDEX IF NOT EXISTS idx_orders_created_at
    ON commerce.orders(created_at DESC);

-- Composite index matching the common filter + ordering pattern.
CREATE INDEX IF NOT EXISTS idx_orders_customer_created_at
    ON commerce.orders(customer_id, created_at DESC);

-- Useful for joins and product-level reporting.
CREATE INDEX IF NOT EXISTS idx_order_items_product_order
    ON commerce.order_items(product_id, order_id);

-- Covering index example.
CREATE INDEX IF NOT EXISTS idx_orders_customer_covering
    ON commerce.orders(customer_id, created_at DESC)
    INCLUDE (status, total_amount);

ANALYZE commerce.orders;
ANALYZE commerce.order_items;

-- Inspect indexes:
-- SELECT schemaname, tablename, indexname, indexdef
-- FROM pg_indexes
-- WHERE schemaname = 'commerce'
-- ORDER BY tablename, indexname;
