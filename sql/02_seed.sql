INSERT INTO commerce.categories (name)
VALUES ('Electronics'), ('Home'), ('Books'), ('Sports'), ('Office')
ON CONFLICT (name) DO NOTHING;

INSERT INTO commerce.customers (name, email)
SELECT
    'Customer ' || g,
    'customer' || g || '@example.com'
FROM generate_series(1, 5000) AS g
ON CONFLICT (email) DO NOTHING;

INSERT INTO commerce.products (category_id, name, price, stock)
SELECT
    ((g - 1) % 5) + 1,
    'Product ' || g,
    round((10 + random() * 990)::numeric, 2),
    10 + floor(random() * 500)::int
FROM generate_series(1, 1000) AS g;

INSERT INTO commerce.orders (customer_id, status, created_at, total_amount)
SELECT
    1 + floor(random() * 5000)::bigint,
    (ARRAY['pending','paid','shipped','cancelled'])[1 + floor(random() * 4)::int],
    now() - (floor(random() * 365 * 24 * 60) || ' minutes')::interval,
    round((20 + random() * 3000)::numeric, 2)
FROM generate_series(1, 50000);

INSERT INTO commerce.order_items (order_id, product_id, quantity, unit_price)
SELECT
    1 + floor(random() * 50000)::bigint,
    1 + floor(random() * 1000)::bigint,
    1 + floor(random() * 5)::int,
    round((10 + random() * 990)::numeric, 2)
FROM generate_series(1, 150000);

ANALYZE commerce.customers;
ANALYZE commerce.products;
ANALYZE commerce.orders;
ANALYZE commerce.order_items;
