WITH customer_orders AS (
    SELECT DISTINCT
        user_id,
        DATE_TRUNC(DATE(created_at), MONTH) AS order_month

    FROM `bigquery-public-data.thelook_ecommerce.orders`

    WHERE status = 'Complete'
        AND DATE(created_at) <
            DATE_TRUNC(CURRENT_DATE(), MONTH)
),

first_purchase AS (
    SELECT
        user_id,
        MIN(order_month) AS cohort_month

    FROM customer_orders

    GROUP BY user_id
),

retention AS (
    SELECT
        f.cohort_month,

        COUNT(DISTINCT f.user_id)
            AS new_customers,

        COUNT(DISTINCT c.user_id)
            AS retained_customers

    FROM first_purchase f

    LEFT JOIN customer_orders c
        ON f.user_id = c.user_id
        AND c.order_month =
            DATE_ADD(f.cohort_month, INTERVAL 1 MONTH)

    WHERE f.cohort_month <
        DATE_SUB(
            DATE_TRUNC(CURRENT_DATE(), MONTH),
            INTERVAL 1 MONTH
        )

    GROUP BY f.cohort_month
)

SELECT
    cohort_month,

    new_customers,

    retained_customers,

    new_customers - retained_customers
        AS not_retained_next_month,

    ROUND(
        SAFE_DIVIDE(
            retained_customers,
            new_customers
        ) * 100, 2
    ) AS retention_rate

FROM retention

ORDER BY cohort_month;