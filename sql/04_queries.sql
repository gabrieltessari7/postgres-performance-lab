-- 1. Latest order for every customer
SELECT customer_id, id AS order_id, created_at, total_amount
FROM (
    SELECT
        o.*,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY created_at DESC
        ) AS rn
    FROM commerce.orders o
) x
WHERE rn = 1
ORDER BY customer_id;

-- 2. Top customers by revenue
SELECT
    c.id,
    c.name,
    COUNT(o.id) AS orders,
    COALESCE(SUM(o.total_amount), 0) AS revenue,
    ROUND(COALESCE(AVG(o.total_amount), 0), 2) AS avg_order_value
FROM commerce.customers c
LEFT JOIN commerce.orders o
    ON o.customer_id = c.id
   AND o.status <> 'cancelled'
GROUP BY c.id, c.name
ORDER BY revenue DESC
LIMIT 20;

-- 3. Daily revenue
SELECT
    date_trunc('day', created_at)::date AS order_date,
    COUNT(*) AS orders,
    SUM(total_amount) AS revenue
FROM commerce.orders
WHERE status <> 'cancelled'
GROUP BY 1
ORDER BY 1;

-- 4. Most sold products
SELECT
    p.id,
    p.name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS gross_sales
FROM commerce.order_items oi
JOIN commerce.products p ON p.id = oi.product_id
JOIN commerce.orders o ON o.id = oi.order_id
WHERE o.status <> 'cancelled'
GROUP BY p.id, p.name
ORDER BY units_sold DESC
LIMIT 20;

-- 5. Customers with no orders
SELECT c.id, c.name, c.email
FROM commerce.customers c
LEFT JOIN commerce.orders o ON o.customer_id = c.id
WHERE o.id IS NULL;
