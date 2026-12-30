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
),

rfm_values AS (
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
)

SELECT
    user_id,
    recency,
    frequency,
    monetary,

    CASE
        WHEN recency <= 30 THEN 5
        WHEN recency <= 90 THEN 4
        WHEN recency <= 180 THEN 3
        WHEN recency <= 365 THEN 2
        ELSE 1
    END AS r_score,

    CASE
        WHEN frequency >= 4 THEN 5
        WHEN frequency = 3 THEN 4
        WHEN frequency = 2 THEN 3
        ELSE 1
    END AS f_score,

    CASE
        WHEN monetary >= 150 THEN 5
        WHEN monetary >= 100 THEN 4
        WHEN monetary >= 65 THEN 3
        WHEN monetary >= 30 THEN 2
        ELSE 1
    END AS m_score

FROM rfm_values

ORDER BY monetary DESC;