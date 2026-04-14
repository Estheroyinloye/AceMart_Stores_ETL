{{ config(materialized='view', schema='GOLD') }}

SELECT
    payment_method,
    store_id,
    COUNT(*) AS total_transactions,
    SUM(total_amount) AS total_revenue
FROM {{ ref('transactions') }}
GROUP BY payment_method, store_id
ORDER BY store_id, payment_method