CREATE OR REPLACE VIEW commerce.customer_360 AS
SELECT
    c.id AS customer_id,
    c.name,
    c.email,
    COUNT(o.id) FILTER (WHERE o.status <> 'cancelled') AS total_orders,
    COALESCE(
        SUM(o.total_amount) FILTER (WHERE o.status <> 'cancelled'),
        0
    ) AS total_spent,
    ROUND(
        COALESCE(
            AVG(o.total_amount) FILTER (WHERE o.status <> 'cancelled'),
            0
        ),
        2
    ) AS average_order_value,
    MAX(o.created_at) FILTER (WHERE o.status <> 'cancelled') AS last_order_at
FROM commerce.customers c
LEFT JOIN commerce.orders o
    ON o.customer_id = c.id
GROUP BY c.id, c.name, c.email;

-- Example:
-- SELECT * FROM commerce.customer_360
-- ORDER BY total_spent DESC
-- LIMIT 20;
