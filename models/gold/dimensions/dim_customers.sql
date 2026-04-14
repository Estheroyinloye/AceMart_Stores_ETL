{{ config(materialized='view') }}

SELECT DISTINCT
    customer_id
FROM {{ ref('transactions') }}
WHERE customer_id IS NOT NULL

