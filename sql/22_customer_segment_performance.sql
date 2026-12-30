WITH segmented_customers AS (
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
        DATE_DIFF(
            MAX(last_purchase_date) OVER(),
            last_purchase_date,
            DAY
        ) AS recency,
        frequency,
        monetary
    FROM customer_data
),

rfm_scores AS (
    SELECT
        *,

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
)

SELECT
    *,

    CASE
        WHEN r_score >= 4
            AND f_score >= 4
            AND m_score >= 4
            THEN 'Champions'

        WHEN r_score >= 3 AND f_score >= 3
            THEN 'Active Repeat Customers'

        WHEN f_score >= 3
            THEN 'At-Risk Repeat Customers'

        WHEN r_score >= 4 AND m_score >= 4
            THEN 'New High-Value Customers'

        WHEN r_score >= 4
            THEN 'New Customers'

        WHEN r_score >= 2
            THEN 'One-Time Customers'

        ELSE 'Inactive One-Time Customers'

    END AS customer_segment

FROM rfm_scores

)

SELECT
    customer_segment,

    COUNT(*) AS total_customers,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),
        2
    ) AS customer_percentage,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS avg_customer_spending,

    ROUND(AVG(frequency), 2) AS avg_purchase_frequency,

    ROUND(AVG(recency), 2) AS avg_recency_days,

    ROUND(
        SAFE_DIVIDE(
            SUM(monetary),
            SUM(SUM(monetary)) OVER()
        ) * 100, 2
    ) AS revenue_contribution

FROM segmented_customers

GROUP BY customer_segment

ORDER BY total_revenue DESC;