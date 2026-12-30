SELECT
    'orders' AS table_name,

    COUNT(*) AS total_records,

    COUNTIF(shipped_at < created_at)
        AS shipped_before_order,

    COUNTIF(delivered_at < shipped_at)
        AS delivered_before_shipping,

    COUNTIF(delivered_at < created_at)
        AS delivered_before_order,

    COUNTIF(returned_at < delivered_at)
        AS returned_before_delivery,

    COUNTIF(returned_at < created_at)
        AS returned_before_order,

    COUNTIF(created_at > CURRENT_TIMESTAMP())
        AS future_orders,

    COUNTIF(
        shipped_at < created_at
        OR delivered_at < shipped_at
        OR delivered_at < created_at
        OR returned_at < delivered_at
        OR returned_at < created_at
        OR created_at > CURRENT_TIMESTAMP()
    ) AS total_flagged_records

FROM `bigquery-public-data.thelook_ecommerce.orders`

UNION ALL

SELECT
    'order_items',

    COUNT(*),

    COUNTIF(shipped_at < created_at),

    COUNTIF(delivered_at < shipped_at),

    COUNTIF(delivered_at < created_at),

    COUNTIF(returned_at < delivered_at),

    COUNTIF(returned_at < created_at),

    COUNTIF(created_at > CURRENT_TIMESTAMP()),

    COUNTIF(
        shipped_at < created_at
        OR delivered_at < shipped_at
        OR delivered_at < created_at
        OR returned_at < delivered_at
        OR returned_at < created_at
        OR created_at > CURRENT_TIMESTAMP()
    )

FROM `bigquery-public-data.thelook_ecommerce.order_items`;