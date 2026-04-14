{{ config(materialized='view') }}

SELECT DISTINCT
    product_id,
    product_name,
    category
FROM {{ ref('transactions') }}
WHERE product_id IS NOT NULL