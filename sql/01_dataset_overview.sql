SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT user_id) AS unique_customers,
    MIN(created_at) AS earliest_order,
    MAX(created_at) AS latest_order
FROM `bigquery-public-data.thelook_ecommerce.orders`;