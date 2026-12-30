WITH monthly_sales AS (
    SELECT
        DATE_TRUNC(DATE(o.created_at), MONTH) AS order_month,
        SUM(oi.sale_price) AS revenue
    FROM `bigquery-public-data.thelook_ecommerce.orders` o

    JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
        ON o.order_id = oi.order_id

    WHERE o.status = 'Complete'
        AND oi.status = 'Complete'
        AND DATE(o.created_at) <
            DATE_TRUNC(CURRENT_DATE(), MONTH)

    GROUP BY order_month
),

growth_analysis AS (
    SELECT
        order_month,
        revenue,
        LAG(revenue) OVER(
            ORDER BY order_month
        ) AS previous_revenue
    FROM monthly_sales
)

SELECT
    order_month,
    ROUND(revenue, 2) AS current_revenue,
    ROUND(previous_revenue, 2) AS previous_revenue,

    ROUND(
        revenue - previous_revenue, 2
    ) AS revenue_difference,

    ROUND(
        SAFE_DIVIDE(
            revenue - previous_revenue,
            previous_revenue
        ) * 100, 2
    ) AS mom_growth_percentage

FROM growth_analysis

ORDER BY order_month;