SELECT
    DATE_TRUNC(DATE(o.created_at), MONTH) AS order_month,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(DISTINCT o.user_id) AS total_customers,

    COUNT(oi.id) AS items_sold,

    ROUND(SUM(oi.sale_price), 2) AS monthly_revenue,

    ROUND(SUM(i.cost), 2) AS monthly_cost,

    ROUND(SUM(oi.sale_price - i.cost), 2)
        AS monthly_profit,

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
    ) AS average_order_value

FROM `bigquery-public-data.thelook_ecommerce.orders` o

JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
    ON o.order_id = oi.order_id

JOIN `bigquery-public-data.thelook_ecommerce.inventory_items` i
    ON oi.inventory_item_id = i.id

WHERE o.status = 'Complete'
    AND oi.status = 'Complete'

GROUP BY order_month

ORDER BY order_month;