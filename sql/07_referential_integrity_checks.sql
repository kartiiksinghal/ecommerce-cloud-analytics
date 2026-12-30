SELECT
    'Orders vs Users' AS relationship,
    COUNT(*) AS total_records,
    COUNTIF(o.user_id IS NULL) AS missing_keys,
    COUNTIF(o.user_id IS NOT NULL AND u.id IS NULL)
        AS orphan_records
FROM `bigquery-public-data.thelook_ecommerce.orders` o
LEFT JOIN `bigquery-public-data.thelook_ecommerce.users` u
    ON o.user_id = u.id

UNION ALL

SELECT
    'Order Items vs Orders',
    COUNT(*),
    COUNTIF(oi.order_id IS NULL),
    COUNTIF(oi.order_id IS NOT NULL AND o.order_id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
LEFT JOIN `bigquery-public-data.thelook_ecommerce.orders` o
    ON oi.order_id = o.order_id

UNION ALL

SELECT
    'Order Items vs Products',
    COUNT(*),
    COUNTIF(oi.product_id IS NULL),
    COUNTIF(oi.product_id IS NOT NULL AND p.id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
LEFT JOIN `bigquery-public-data.thelook_ecommerce.products` p
    ON oi.product_id = p.id

UNION ALL

SELECT
    'Order Items vs Inventory',
    COUNT(*),
    COUNTIF(oi.inventory_item_id IS NULL),
    COUNTIF(oi.inventory_item_id IS NOT NULL AND i.id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.order_items` oi
LEFT JOIN `bigquery-public-data.thelook_ecommerce.inventory_items` i
    ON oi.inventory_item_id = i.id

UNION ALL

SELECT
    'Products vs Distribution Centers',
    COUNT(*),
    COUNTIF(p.distribution_center_id IS NULL),
    COUNTIF(p.distribution_center_id IS NOT NULL AND d.id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.products` p
LEFT JOIN `bigquery-public-data.thelook_ecommerce.distribution_centers` d
    ON p.distribution_center_id = d.id

UNION ALL

SELECT
    'Events vs Users',
    COUNT(*),
    COUNTIF(e.user_id IS NULL),
    COUNTIF(e.user_id IS NOT NULL AND u.id IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.events` e
LEFT JOIN `bigquery-public-data.thelook_ecommerce.users` u
    ON e.user_id = u.id;