SELECT
    table_name,
    table_type
FROM
    `bigquery-public-data.thelook_ecommerce.INFORMATION_SCHEMA.TABLES`
ORDER BY
    table_name;