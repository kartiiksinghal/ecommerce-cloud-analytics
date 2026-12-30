SELECT
    o.order_id,
    o.num_of_item AS expected_quantity,
    COUNT(i.id) AS actual_quantity
FROM `bigquery-public-data.thelook_ecommerce.orders` o
LEFT JOIN `bigquery-public-data.thelook_ecommerce.order_items` i
    ON o.order_id = i.order_id
GROUP BY o.order_id, o.num_of_item
HAVING COUNT(i.id) != o.num_of_item;