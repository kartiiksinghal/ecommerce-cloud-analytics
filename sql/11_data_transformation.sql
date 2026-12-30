SELECT
    o.order_id,
    o.user_id,
    o.created_at AS order_date,
    o.status AS order_status,
    oi.id AS order_item_id,
    p.name AS product_name,
    p.category,
    p.brand,
    oi.sale_price,
    i.cost,
    ROUND(oi.sale_price - i.cost, 2) AS gross_profit,
    u.country,
    u.city
FROM `bigquery-public-data.thelook_ecommerce.orders` o
JOIN `bigquery-public-data.thelook_ecommerce.order_items` oi
    ON o.order_id = oi.order_id
JOIN `bigquery-public-data.thelook_ecommerce.products` p
    ON oi.product_id = p.id
JOIN `bigquery-public-data.thelook_ecommerce.inventory_items` i
    ON oi.inventory_item_id = i.id
JOIN `bigquery-public-data.thelook_ecommerce.users` u
    ON o.user_id = u.id
LIMIT 100;