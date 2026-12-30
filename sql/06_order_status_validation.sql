SELECT
    status,
    COUNT(*) AS total_orders,

    COUNTIF(shipped_at IS NULL)
        AS missing_shipping_date,

    COUNTIF(delivered_at IS NULL)
        AS missing_delivery_date,

    COUNTIF(returned_at IS NULL)
        AS missing_return_date,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),
        2
    ) AS percentage_of_orders

FROM `bigquery-public-data.thelook_ecommerce.orders`

GROUP BY status

ORDER BY total_orders DESC;