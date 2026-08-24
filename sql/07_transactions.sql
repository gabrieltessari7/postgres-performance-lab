-- Transaction / inventory example.

BEGIN;

-- Reserve one unit only if stock is available.
UPDATE commerce.products
SET stock = stock - 1
WHERE id = 1
  AND stock > 0;

-- Inspect the affected row count in psql with:
-- GET DIAGNOSTICS ...
-- or check the result returned by UPDATE.

INSERT INTO commerce.orders (
    customer_id,
    status,
    total_amount
)
VALUES (1, 'pending', 100.00);

-- In a real application, the order_item would reference the new order id.
-- This script intentionally focuses on transaction semantics.

COMMIT;

-- To test rollback, replace COMMIT with ROLLBACK.
