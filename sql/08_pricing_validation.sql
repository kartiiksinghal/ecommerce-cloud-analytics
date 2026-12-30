SELECT
    COUNT(*) AS total_order_items,

    COUNTIF(oi.sale_price IS NULL)
        AS missing_sale_prices,

    COUNTIF(oi.sale_price < 0)
        AS negative_sale_prices,

    COUNTIF(oi.sale_price = 0)
        AS zero_sale_prices,

    COUNTIF(i.cost IS NULL)
        AS missing_costs,

    COUNTIF(i.cost < 0)
        AS negative_costs,

    COUNTIF(i.cost = 0)
        AS zero_costs,

    COUNTIF(oi.sale_price < i.cost)
        AS items_below_cost,

    ROUND(MIN(oi.sale_price), 2)
        AS minimum_sale_price,

    ROUND(MAX(oi.sale_price), 2)
        AS maximum_sale_price,

    ROUND(AVG(oi.sale_price), 2)
        AS average_sale_price,

    ROUND(AVG(i.cost), 2)
        AS average_cost,

    ROUND(AVG(oi.sale_price - i.cost), 2)
        AS average_unit_margin

FROM `bigquery-public-data.thelook_ecommerce.order_items` oi

LEFT JOIN
    `bigquery-public-data.thelook_ecommerce.inventory_items` i
    ON oi.inventory_item_id = i.id;