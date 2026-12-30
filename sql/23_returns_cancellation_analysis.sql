SELECT
    p.category,

    COUNT(oi.id) AS total_items,

    COUNTIF(oi.status = 'Complete')
        AS completed_items,

    COUNTIF(oi.status = 'Cancelled')
        AS cancelled_items,

    COUNTIF(oi.status = 'Returned')
        AS returned_items,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(oi.status = 'Cancelled'),
            COUNT(oi.id)
        ) * 100, 2
    ) AS cancellation_rate,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(oi.status = 'Returned'),
            COUNTIF(oi.status IN ('Complete', 'Returned'))
        ) * 100, 2
    ) AS return_rate,

    ROUND(
        SUM(
            CASE
                WHEN oi.status = 'Cancelled'
                THEN oi.sale_price
                ELSE 0
            END
        ), 2
    ) AS cancelled_value,

    ROUND(
        SUM(
            CASE
                WHEN oi.status = 'Returned'
                THEN oi.sale_price
                ELSE 0
            END
        ), 2
    ) AS returned_value

FROM `bigquery-public-data.thelook_ecommerce.order_items` oi

JOIN `bigquery-public-data.thelook_ecommerce.products` p
    ON oi.product_id = p.id

GROUP BY p.category

ORDER BY return_rate DESC;