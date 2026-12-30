SELECT
    table_name,
    column_name,
    data_type,
    is_nullable
FROM
    `bigquery-public-data.thelook_ecommerce.INFORMATION_SCHEMA.COLUMNS`
ORDER BY
    table_name,
    ordinal_position;