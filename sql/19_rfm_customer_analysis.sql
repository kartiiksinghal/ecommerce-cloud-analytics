WITH customer_data AS (
    SELECT
        o.user_id,

        MAX(DATE(o.created_at)) AS last_purchase_date,

        COUNT(DISTINCT o.order_id) AS frequency,

        ROUND(SUM(oi.sale_price), 2) AS monetary

    FROM `bigquery-public-data.thelook_ecommerce.orders` o

    JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
        ON o.order_id = oi.order_id

    WHERE o.status = 'Complete'
        AND oi.status = 'Complete'

    GROUP BY o.user_id
)

SELECT
    user_id,

    last_purchase_date,

    DATE_DIFF(
        MAX(last_purchase_date) OVER(),
        last_purchase_date,
        DAY
    ) AS recency,

    frequency,

    monetary

FROM customer_data

ORDER BY monetary DESC;