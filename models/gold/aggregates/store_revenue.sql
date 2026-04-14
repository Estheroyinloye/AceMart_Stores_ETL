{{ config(materialized='view', schema='GOLD') }}

SELECT
    store_id,
    TO_CHAR(transaction_timestamp, 'MM') AS month, 
    EXTRACT(YEAR FROM transaction_timestamp) AS year,
    SUM(total_amount) AS total_revenue
FROM {{ ref('transactions') }}
GROUP BY store_id, month, year
ORDER BY store_id