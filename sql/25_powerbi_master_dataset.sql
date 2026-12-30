SELECT
    -- Order information
    o.order_id,
    oi.id AS order_item_id,
    o.user_id,

    -- Date information
    DATE(o.created_at) AS order_date,
    EXTRACT(YEAR FROM o.created_at) AS order_year,
    FORMAT_TIMESTAMP('%B', o.created_at) AS order_month,
    EXTRACT(MONTH FROM o.created_at) AS month_number,

    -- Order status
    o.status AS order_status,
    oi.status AS item_status,

    -- Customer information
    u.gender,
    u.age,
    u.city,
    u.traffic_source,

    -- Country standardization
    CASE
        WHEN u.country = 'España' THEN 'Spain'
        WHEN u.country = 'Deutschland' THEN 'Germany'
        WHEN u.country = 'Brasil' THEN 'Brazil'
        ELSE u.country
    END AS country,

    -- Product information
    p.id AS product_id,
    p.name AS product_name,
    p.category,
    p.brand,
    p.department,

    -- Pricing information
    oi.sale_price,
    i.cost,

    -- Revenue from completed transactions
    CASE
        WHEN o.status = 'Complete'
         AND oi.status = 'Complete'
        THEN oi.sale_price
        ELSE 0
    END AS revenue,

    -- Product cost for completed transactions
    CASE
        WHEN o.status = 'Complete'
         AND oi.status = 'Complete'
        THEN i.cost
        ELSE 0
    END AS completed_cost,

    -- Gross profit
    CASE
        WHEN o.status = 'Complete'
         AND oi.status = 'Complete'
        THEN oi.sale_price - i.cost
        ELSE 0
    END AS gross_profit,

    -- Returned merchandise value
    CASE
        WHEN oi.status = 'Returned'
        THEN oi.sale_price
        ELSE 0
    END AS returned_value,

    -- Cancelled merchandise value
    CASE
        WHEN oi.status = 'Cancelled'
        THEN oi.sale_price
        ELSE 0
    END AS cancelled_value,

    -- Delivery information
    DATE(oi.shipped_at) AS shipped_date,
    DATE(oi.delivered_at) AS delivered_date,
    DATE(oi.returned_at) AS returned_date,

    DATE_DIFF(
        DATE(oi.delivered_at),
        DATE(o.created_at),
        DAY
    ) AS delivery_days

FROM `bigquery-public-data.thelook_ecommerce.orders` o

JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
    ON o.order_id = oi.order_id

LEFT JOIN `bigquery-public-data.thelook_ecommerce.products` p
    ON oi.product_id = p.id

LEFT JOIN `bigquery-public-data.thelook_ecommerce.inventory_items` i
    ON oi.inventory_item_id = i.id

LEFT JOIN `bigquery-public-data.thelook_ecommerce.users` u
    ON o.user_id = u.id;