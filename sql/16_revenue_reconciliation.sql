WITH sales AS (
    SELECT
        oi.id,
        oi.product_id,
        oi.sale_price

    FROM `bigquery-public-data.thelook_ecommerce.orders` o

    JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
        ON o.order_id = oi.order_id

    JOIN `bigquery-public-data.thelook_ecommerce.inventory_items` i
        ON oi.inventory_item_id = i.id

    WHERE o.status = 'Complete'
        AND oi.status = 'Complete'
)

SELECT
    'Before Product Join' AS validation_stage,
    COUNT(*) AS total_items,
    COUNT(DISTINCT id) AS unique_items,
    ROUND(SUM(sale_price), 2) AS revenue
FROM sales

UNION ALL

SELECT
    'After Product Join',
    COUNT(*),
    COUNT(DISTINCT s.id),
    ROUND(SUM(s.sale_price), 2)
FROM sales s

JOIN `bigquery-public-data.thelook_ecommerce.products` p
    ON s.product_id = p.id;