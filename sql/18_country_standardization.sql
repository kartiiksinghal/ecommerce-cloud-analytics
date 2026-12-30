WITH cleaned_users AS (
    SELECT
        id,
        CASE
            WHEN country = 'España' THEN 'Spain'
            WHEN country = 'Deutschland' THEN 'Germany'
            WHEN country = 'Brasil' THEN 'Brazil'
            ELSE country
        END AS country
    FROM `bigquery-public-data.thelook_ecommerce.users`
)

SELECT
    u.country,

    COUNT(DISTINCT o.user_id) AS total_customers,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(oi.id) AS items_sold,

    ROUND(SUM(oi.sale_price), 2) AS total_revenue,

    ROUND(SUM(oi.sale_price - i.cost), 2)
        AS gross_profit,

    ROUND(
        SAFE_DIVIDE(
            SUM(oi.sale_price - i.cost),
            SUM(oi.sale_price)
        ) * 100, 2
    ) AS profit_margin,

    ROUND(
        SAFE_DIVIDE(
            SUM(oi.sale_price),
            COUNT(DISTINCT o.order_id)
        ), 2
    ) AS average_order_value,

    ROUND(
        SAFE_DIVIDE(
            SUM(oi.sale_price),
            SUM(SUM(oi.sale_price)) OVER()
        ) * 100, 2
    ) AS revenue_contribution

FROM `bigquery-public-data.thelook_ecommerce.orders` o

JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
    ON o.order_id = oi.order_id

JOIN `bigquery-public-data.thelook_ecommerce.inventory_items` i
    ON oi.inventory_item_id = i.id

LEFT JOIN cleaned_users u
    ON o.user_id = u.id

WHERE o.status = 'Complete'
    AND oi.status = 'Complete'

GROUP BY u.country

ORDER BY total_revenue DESC;