SELECT
    'orders' AS table_name,
    COUNT(*) AS total_records,
    COUNTIF(user_id IS NULL) AS missing_user_ids,
    COUNTIF(status IS NULL) AS missing_status,
    COUNTIF(created_at IS NULL) AS missing_created_at,
    COUNTIF(shipped_at IS NULL) AS missing_shipped_at,
    COUNTIF(delivered_at IS NULL) AS missing_delivered_at,
    COUNTIF(returned_at IS NULL) AS missing_returned_at
FROM `bigquery-public-data.thelook_ecommerce.orders`

UNION ALL

SELECT
    'order_items',
    COUNT(*),
    COUNTIF(user_id IS NULL),
    COUNTIF(status IS NULL),
    COUNTIF(created_at IS NULL),
    COUNTIF(shipped_at IS NULL),
    COUNTIF(delivered_at IS NULL),
    COUNTIF(returned_at IS NULL)
FROM `bigquery-public-data.thelook_ecommerce.order_items`;