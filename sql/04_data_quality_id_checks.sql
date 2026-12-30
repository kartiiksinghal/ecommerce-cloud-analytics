SELECT
    'users' AS table_name,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_ids,
    COUNT(id) - COUNT(DISTINCT id) AS duplicate_ids,
    COUNTIF(id IS NULL) AS missing_ids
FROM `bigquery-public-data.thelook_ecommerce.users`

UNION ALL

SELECT
    'orders',
    COUNT(*),
    COUNT(DISTINCT order_id),
    COUNT(order_id) - COUNT(DISTINCT order_id),
    COUNTIF(order_id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.orders`

UNION ALL

SELECT
    'order_items',
    COUNT(*),
    COUNT(DISTINCT id),
    COUNT(id) - COUNT(DISTINCT id),
    COUNTIF(id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.order_items`

UNION ALL

SELECT
    'products',
    COUNT(*),
    COUNT(DISTINCT id),
    COUNT(id) - COUNT(DISTINCT id),
    COUNTIF(id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.products`

UNION ALL

SELECT
    'inventory_items',
    COUNT(*),
    COUNT(DISTINCT id),
    COUNT(id) - COUNT(DISTINCT id),
    COUNTIF(id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.inventory_items`

UNION ALL

SELECT
    'events',
    COUNT(*),
    COUNT(DISTINCT id),
    COUNT(id) - COUNT(DISTINCT id),
    COUNTIF(id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.events`

UNION ALL

SELECT
    'distribution_centers',
    COUNT(*),
    COUNT(DISTINCT id),
    COUNT(id) - COUNT(DISTINCT id),
    COUNTIF(id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.distribution_centers`

ORDER BY total_rows DESC;